# kornfieldonline.com catalog export (2026-12-23)

This was pulled from the live WooCommerce store's public API and product pages. Nothing on the site was changed. The Platinum Federal client store (26 items) is left out on purpose.

| File | What's in it |
|---|---|
| products.json / products.csv | 814 products: name, SKU, type, categories, price, options, descriptions (text and HTML), image URLs (1,016), variations with prices |
| categories.json | 64 categories with their parent links |
| print-pricing.json / .csv | 18 print products (business cards, flyers, brochures, banners, ...): options and the full price tables by quantity (474 rows), plus finishing add-ons such as coating, die-cut and folding (200 rows) |
| addon-pricing.csv | 28 sign, banner and display products whose prices come from option forms: size, material, grommets, etc. (421 option rows with prices) |
| pages.json | 28 site pages (about, contact, FAQs, policies, quote form). Note: About Us and Conditions of Sale are still placeholder text |
| export.py | the script that made this export (`python3 export.py OUTDIR all-products.json`) |

Notes:
- Prices are in dollars. Print prices are the totals for each quantity break. Finishing is added on top.
- "Custom Shirts" (product 584) is priced by size only, from $5 (XS) upward. Type (tee, polo, hoodie, sweatshirt) and color don't change the price today.
- Images are linked, not downloaded.
