import json, re, html, csv, sys, time, urllib.request, os
OUT = sys.argv[1]
BASE = 'https://kornfieldonline.com'
UA = {'User-Agent': 'Mozilla/5.0 (catalog export)'}
def get(url, raw=False):
    for i in range(3):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as r:
                b = r.read(); return b.decode('utf-8', 'replace') if raw else json.loads(b)
        except Exception as e:
            err = e; time.sleep(2)
    raise err
def text(h):
    h = re.sub(r'<(br|/p|/li|/h\d)[^>]*>', '\n', h or '')
    h = html.unescape(re.sub(r'<[^>]+>', '', h))
    return re.sub(r'\n\s*\n+', '\n\n', re.sub(r'[ \t]+', ' ', h)).strip()
U = lambda s: html.unescape(s or '')
money = lambda c: round(int(c) / 100, 2) if c not in (None, '') else None

prods = json.load(open(sys.argv[2]))
cats = get(BASE + '/wp-json/wc/store/v1/products/categories?per_page=100')
PF = 550
cat_out = [{'id': c['id'], 'parent': c['parent'], 'name': U(c['name']), 'slug': c['slug'], 'description': text(c.get('description')),
            'count': c['count'], 'image': (c.get('image') or {}).get('src')} for c in cats if c['id'] != PF]

out, skipped = [], 0
for p in prods:
    if any(c['id'] == PF for c in p['categories']): skipped += 1; continue
    pr = p['prices']
    item = {
        'id': p['id'], 'name': U(p['name']), 'slug': p['slug'], 'sku': p.get('sku') or '', 'type': p['type'],
        'woo_url': p['permalink'], 'categories': [U(c['name']) for c in p['categories']],
        'category_slugs': [c['slug'] for c in p['categories']], 'tags': [U(t['name']) for t in p.get('tags', [])],
        'price': money(pr['price']), 'regular_price': money(pr['regular_price']), 'sale_price': money(pr['sale_price']) if p.get('on_sale') else None,
        'price_range': {k: money(v) for k, v in (pr.get('price_range') or {}).items()} or None,
        'in_stock': p.get('is_in_stock'), 'short_description': text(p.get('short_description')), 'description': text(p.get('description')),
        'description_html': p.get('description') or '', 'images': [{'src': i['src'], 'alt': U(i.get('alt'))} for i in p.get('images', [])],
        'attributes': [{'name': U(a['name']).rstrip(':'), 'values': [U(t['name']) for t in a['terms']]} for a in p.get('attributes', [])],
    }
    if p.get('variations'):
        vs = []
        for v in p['variations']:
            d = get(f"{BASE}/wp-json/wc/store/v1/products/{v['id']}")
            vs.append({'id': v['id'], 'options': {U(a['name']).rstrip(':'): a['value'] for a in v['attributes']}, 'price': money(d['prices']['price']), 'sku': d.get('sku') or ''})
        item['variations'] = vs
    out.append(item)

# product add-on forms (wcpa): option lists with their prices, used by sign, banner and apparel products
def addons(page):
    fields = []
    for blk in re.split(r'(?=<div class="wcpa_form_item )', page)[1:]:
        lab = re.search(r'<label[^>]*>(.*?)</label>', blk, re.S)
        if not lab: continue
        name = text(lab.group(1)).replace('*', '').strip()
        ftype = (re.search(r'data-type="([^"]+)"', blk) or [None, ''])[1]
        opts = []
        for m in re.finditer(r"<(?:option|input)[^>]*data-price='([^']*)'[^>]*value=\"([^\"]*)\"", blk):
            try: d = json.loads(html.unescape(m.group(1)))
            except Exception: d = {}
            opts.append({'value': U(m.group(2)), 'price': d.get('value'), 'pricing': d.get('pricingType')})
        if not opts:
            opts = [{'value': U(v), 'price': None, 'pricing': None} for v in re.findall(r'<option[^>]*value="([^"]*)"', blk) if v]
        fields.append({'field': name, 'type': ftype, 'required': 'required' in blk[:blk.find('</label>') + 400], 'options': opts})
    return fields
addon_rows = []
raw = {p['id']: p for p in prods}
for item in out:
    rp = raw[item['id']]
    if item['type'] in ('fixed', 'area') or not (rp.get('has_options') or not item['price']): continue
    f = addons(get(item['woo_url'], raw=True))
    if f:
        item['addons'] = f
        for fl in f:
            for o in fl['options']: addon_rows.append([item['name'], item['id'], fl['field'], fl['type'], o['value'], o['price'] if o['price'] is not None else '', o['pricing'] or ''])

# print products: wp2print price matrices live in the product page script
print_rows, finish_rows, print_meta = [], [], []
for item in out:
    if item['type'] not in ('fixed', 'area'): continue
    s = get(item['woo_url'], raw=True)
    labels = {}
    for m in re.finditer(r'<label>([^<]+)</label>\s*(?:<[^>]+>\s*)*?<select name="([sf])attribute\[(\d+)\]"[^>]*>(.*?)</select>', s, re.S):
        opts = dict(re.findall(r'<option value="([^"]*)"[^>]*>([^<]*)</option>', m.group(4)))
        labels[m.group(3)] = (U(m.group(1)).rstrip(':'), {k: U(v) for k, v in opts.items()}, m.group(2))
    def decode(key):
        parts = key.split('-'); qty = parts[-1]; opts = {}
        for kv in parts[:-1]:
            a, o = kv.split(':'); name, vals, _ = labels.get(a, ('attr ' + a, {}, ''))
            opts[name] = vals.get(o, o)
        return qty, opts
    for kind, rows in (('smatrix', print_rows), ('fmatrix', finish_rows)):
        for key, val in re.findall(kind + r"\['([^']+)'\]\s*=\s*([0-9.]+)", s):
            qty, opts = decode(key)
            rows.append({'product': item['name'], 'product_id': item['id'], 'quantity': qty, **{'options': opts}, 'price': float(val)})
    nums = re.findall(r"numbers_array\[\d+\]\s*=\s*'([^']*)'", s)
    area = 'area' if item['type'] == 'area' else 'quantity'
    print_meta.append({'product': item['name'], 'product_id': item['id'], 'pricing': area, 'quantity_breaks': nums[0].split(',') if nums else [],
                       'options': {v[0]: list(v[1].values()) for v in labels.values() if v[2] == 's'},
                       'finishing': {v[0]: list(v[1].values()) for v in labels.values() if v[2] == 'f'}})
    item['print_pricing'] = True

pages = []
for pg in range(1, 5):
    try: d = get(f'{BASE}/wp-json/wp/v2/pages?per_page=100&page={pg}&_fields=id,slug,title,content,link,status,modified')
    except Exception: break
    if not d: break
    pages += [{'id': x['id'], 'slug': x['slug'], 'title': U(x['title']['rendered']), 'url': x['link'], 'modified': x['modified'],
               'text': text(x['content']['rendered']), 'html': x['content']['rendered']} for x in d]
    if len(d) < 100: break

os.makedirs(OUT, exist_ok=True)
W = lambda n, o: json.dump(o, open(os.path.join(OUT, n), 'w'), indent=1, ensure_ascii=False)
W('products.json', out); W('categories.json', cat_out); W('print-pricing.json', {'products': print_meta, 'prices': print_rows, 'finishing_prices': finish_rows}); W('pages.json', pages)
with open(os.path.join(OUT, 'addon-pricing.csv'), 'w', newline='') as f:
    w = csv.writer(f); w.writerow(['product', 'product_id', 'field', 'type', 'option', 'price', 'pricing']); w.writerows(addon_rows)
with open(os.path.join(OUT, 'products.csv'), 'w', newline='') as f:
    w = csv.writer(f); w.writerow(['id', 'name', 'sku', 'type', 'categories', 'price', 'regular_price', 'sale_price', 'options', 'image_count', 'first_image', 'short_description', 'woo_url'])
    for i in out:
        w.writerow([i['id'], i['name'], i['sku'], i['type'], ' | '.join(i['categories']), i['price'], i['regular_price'], i['sale_price'] or '',
                    '; '.join(f"{a['name']}: {', '.join(a['values'])}" for a in i['attributes']), len(i['images']), i['images'][0]['src'] if i['images'] else '', i['short_description'][:300], i['woo_url']])
with open(os.path.join(OUT, 'print-pricing.csv'), 'w', newline='') as f:
    keys = sorted({k for r in print_rows for k in r['options']})
    w = csv.writer(f); w.writerow(['product', 'quantity', *keys, 'price'])
    for r in print_rows: w.writerow([r['product'], r['quantity'], *[r['options'].get(k, '') for k in keys], r['price']])
print(json.dumps({'products': len(out), 'skipped_client_store': skipped, 'categories': len(cat_out), 'print_products': len(print_meta),
                  'print_price_rows': len(print_rows), 'finishing_rows': len(finish_rows), 'pages': len(pages), 'products_with_addons': sum(1 for i in out if i.get('addons')), 'addon_rows': len(addon_rows),
                  'variations': sum(len(i.get('variations', [])) for i in out)}))
