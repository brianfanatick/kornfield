// Apparel designer engine: three.js scene, print canvases and panel wiring. Ported from previews/designer-src/app.js.
import * as THREE from 'three';
import { OrbitControls } from 'three/examples/jsm/controls/OrbitControls.js';
import { GLTFLoader } from 'three/examples/jsm/loaders/GLTFLoader.js';
import { MeshoptDecoder } from 'three/examples/jsm/libs/meshopt_decoder.module.js';

// Units: inches. Texture square covers S x S inches; x from shirt centre, y down from the top.
const S = 36, TEX = 2048, PPI = TEX / S;

const COLORS = [
  ['White', '#f4f4f1'], ['Black', '#1c1e21'], ['Navy', '#1f2b4d'], ['Royal blue', '#2353a8'],
  ['Red', '#b52330'], ['Heather gray', '#a9abae'], ['Forest green', '#25472f'], ['Gold', '#dba62a'],
];
// Print areas are measured down from the collar (dy) and turned into absolute inches once a model loads.
const TEE_PRESETS = {
  'full-front': { side: 'front', label: 'Full front', area: { x: -6, dy: 3, w: 12, h: 14 }, width: 10, cx: 0, cdy: 8 },
  'center-chest': { side: 'front', label: 'Center chest', area: { x: -5.5, dy: 3, w: 11, h: 6 }, width: 8, cx: 0, cdy: 5.75 },
  'left-chest': { side: 'front', label: 'Left chest', area: { x: 2.5, dy: 2.5, w: 4.5, h: 4.5 }, width: 3.5, cx: 4.75, cdy: 4.75 },
  'full-back': { side: 'back', label: 'Full back', area: { x: -6, dy: 3, w: 12, h: 15 }, width: 11, cx: 0, cdy: 9 },
  'upper-back': { side: 'back', label: 'Upper back', area: { x: -5, dy: 1.25, w: 10, h: 3.5 }, width: 7, cx: 0, cdy: 3 },
};
const PRODUCTS = {
  tee: { label: 'T-shirt', file: 'tshirt.glb', licensed: true, chest: 20, length: 30.5, straighten: true, presets: TEE_PRESETS,
    credit: '3D T-shirt: <a href="https://sketchfab.com/3d-models/t-shirt-c1a3e5eb9b5445f4b7d4be82f1127eba">"T Shirt"</a> by <a href="https://sketchfab.com/funlab117">funlab117</a>, licensed <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>, resized.' },
  polo: { label: 'Polo', file: 'polo.glb', height: 30.5, trim: /button|Material115145|PT_FABRIC/i, presets: {
    'right-chest': { side: 'front', label: 'Right chest', area: { x: -7, dy: 2.75, w: 4.5, h: 4.5 }, width: 3.5, cx: -4.75, cdy: 5 },
    'full-back': { side: 'back', label: 'Full back', area: { x: -6, dy: 3.5, w: 12, h: 14 }, width: 11, cx: 0, cdy: 9.5 },
    'upper-back': { side: 'back', label: 'Upper back', area: { x: -5, dy: 1.5, w: 10, h: 3.5 }, width: 7, cx: 0, cdy: 3.25 },
  } },
  hoodie: { label: 'Hoodie', file: 'hoodie.glb', chest: 22, collarBack: 12, presets: {
    'full-front': { side: 'front', label: 'Front (above pocket)', area: { x: -6, dy: 2.5, w: 12, h: 9 }, width: 10, cx: 0, cdy: 6.5 },
    'left-chest': { side: 'front', label: 'Left chest', area: { x: 2.5, dy: 2.5, w: 4.5, h: 4.5 }, width: 3.5, cx: 4.75, cdy: 4.75 },
    'full-back': { side: 'back', label: 'Full back', area: { x: -6, dy: 2, w: 12, h: 14 }, width: 11, cx: 0, cdy: 8 },
  } },
  sweat: { label: 'Crewneck', file: 'sweatshirt.glb', height: 28.5, presets: TEE_PRESETS },
};

/**
 * Mounts the designer into `root`, which holds the panel markup (elements tagged with data-k).
 * Returns a cleanup function.
 */
export function mount(root, opts = {}) {
  const base = opts.base || '/designer/';
  const $ = (id) => root.querySelector(`[data-k="${id}"]`);
  const allowed = (opts.garments || Object.keys(PRODUCTS).filter((k) => PRODUCTS[k].licensed)).filter((k) => PRODUCTS[k]);
  const PRODUCTS_ON = Object.fromEntries(allowed.map((k) => [k, PRODUCTS[k]]));
  const start = allowed.includes(opts.garment) ? opts.garment : allowed[0];
  const urls = [];
let PRESETS = {};
const COLLAR = { front: 4, back: 1.5 };
function buildPresets(prod) {
  PRESETS = {};
  for (const [id, d] of Object.entries(PRODUCTS[prod].presets)) {
    const c = COLLAR[d.side];
    PRESETS[id] = { ...d, area: { x: d.area.x, y: c + d.area.dy, w: d.area.w, h: d.area.h }, cy: c + d.cdy };
  }
}
buildPresets('tee');

const state = {
  product: start, color: COLORS[0][1], colorName: COLORS[0][0], preset: 'full-front',
  art: null, cx: 0, cy: PRESETS['full-front'].cy, width: 10, rot: 0, guides: true,
};

// ---------- textures ----------
function makeTex() {
  const c = document.createElement('canvas'); c.width = c.height = TEX;
  const t = new THREE.CanvasTexture(c); t.colorSpace = THREE.SRGBColorSpace; t.anisotropy = 8;
  return { c, x: c.getContext('2d'), t };
}
const tex = { front: makeTex(), back: makeTex() };

function shade(hex, f) {
  const n = parseInt(hex.slice(1), 16), ch = [n >> 16, (n >> 8) & 255, n & 255].map((v) => Math.round(f < 0 ? v * (1 + f) : v + (255 - v) * f));
  return `rgb(${ch.join(',')})`;
}
function light(hex) { const n = parseInt(hex.slice(1), 16); return ((n >> 16) * 299 + ((n >> 8) & 255) * 587 + (n & 255) * 114) / 1000 > 150; }

function artSize() {
  if (!state.art) return { w: 0, h: 0 };
  return { w: state.width, h: state.width * state.art.h / state.art.w };
}

function drawSide(side) {
  const { x, t } = tex[side], back = side === 'back';
  x.setTransform(1, 0, 0, 1, 0, 0); x.clearRect(0, 0, TEX, TEX);
  // mirror the back so it reads correctly when seen from behind
  x.fillStyle = state.color; x.fillRect(0, 0, TEX, TEX);
  x.setTransform(back ? -PPI : PPI, 0, 0, PPI, TEX / 2, 0);
  x.save();
  const p = PRESETS[state.preset];
  if (state.art && p.side === side) {
    const { w, h } = artSize();
    x.save(); x.translate(state.cx, state.cy); x.rotate(state.rot * Math.PI / 180);
    x.drawImage(state.art.img, -w / 2, -h / 2, w, h);
    x.restore();
  }
  if (state.guides && p.side === side) {
    const a = p.area;
    x.strokeStyle = light(state.color) ? 'rgba(0,131,192,.85)' : 'rgba(255,255,255,.8)';
    x.lineWidth = 0.07; x.setLineDash([0.35, 0.22]);
    x.strokeRect(a.x, a.y, a.w, a.h); x.setLineDash([]);
  }
  x.restore();
  t.needsUpdate = true;
}
function redraw() {
  drawSide('front'); drawSide('back');
  updatePanel();
}

// ---------- scene ----------
const host = $('stage');
const renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
renderer.toneMapping = THREE.NeutralToneMapping;
host.appendChild(renderer.domElement);
const scene = new THREE.Scene();
const camera = new THREE.PerspectiveCamera(30, 1, 1, 500);
camera.position.set(0, 0, 92);

scene.add(new THREE.HemisphereLight(0xffffff, 0x9aa3ad, 1.7));
const key = new THREE.DirectionalLight(0xffffff, 1.9); key.position.set(30, 45, 70); scene.add(key);
const rim = new THREE.DirectionalLight(0xffffff, 1.1); rim.position.set(-40, 20, -70); scene.add(rim);

const shirt = new THREE.Group(); scene.add(shirt);
const trimMat = new THREE.MeshStandardMaterial({ color: 0xf2f2f0, roughness: 0.5, side: THREE.DoubleSide });
const models = {}; // product -> { group, zMid, box, collar }
let shadow;

// One material prints everything: surfaces facing forward read the front canvas, those facing back read the back one.
function printMaterial(zMid) {
  const m = new THREE.MeshStandardMaterial({ roughness: 0.92, metalness: 0, side: THREE.DoubleSide });
  m.onBeforeCompile = (sh) => {
    Object.assign(sh.uniforms, { frontMap: { value: tex.front.t }, backMap: { value: tex.back.t }, zMid: { value: zMid } });
    sh.vertexShader = 'varying vec3 vPP; varying vec3 vPN;\n' + sh.vertexShader.replace('#include <begin_vertex>', '#include <begin_vertex>\nvPP = position; vPN = normal;');
    sh.fragmentShader = 'uniform sampler2D frontMap; uniform sampler2D backMap; uniform float zMid; varying vec3 vPP; varying vec3 vPN;\n' +
      sh.fragmentShader.replace('#include <map_fragment>', `
        vec2 puv = vec2(0.5 + vPP.x / ${S.toFixed(1)}, 1.0 - (1.0 - vPP.y) / ${S.toFixed(1)});
        bool isBack = vPN.z < 0.0 && vPP.z < zMid;
        vec4 tc = isBack ? texture2D(backMap, puv) : texture2D(frontMap, puv);
        diffuseColor *= sRGBTransferEOTF(tc);`);
  };
  return m;
}

const toFloat = (a) => { const f = new Float32Array(a.count * a.itemSize); for (let i = 0; i < a.count; i++) for (let k = 0; k < a.itemSize; k++) f[i * a.itemSize + k] = a.getComponent(i, k); return new THREE.BufferAttribute(f, a.itemSize); };
function loadProduct(id) {
  const cfg = PRODUCTS[id];
  if (models[id]) return Promise.resolve(models[id]);
  return new Promise((ok, fail) => new GLTFLoader().setMeshoptDecoder(MeshoptDecoder).load(base + cfg.file, (g) => {
    g.scene.updateMatrixWorld(true);
    const parts = [];
    g.scene.traverse((o) => {
      if (!o.isMesh) return;
      const geo = o.geometry.clone();
      for (const k of Object.keys(geo.attributes)) geo.setAttribute(k, toFloat(geo.attributes[k]));
      geo.applyMatrix4(o.matrixWorld);
      const mats = [].concat(o.material).map((x) => x.name || '').join(' ');
      parts.push({ geo, trim: !!cfg.trim && cfg.trim.test(o.name + ' ' + mats) });
    });
    const each = (fn) => { for (const { geo } of parts) { const p = geo.attributes.position; for (let i = 0; i < p.count; i++) fn(p.getX(i), p.getY(i), p.getZ(i)); } };
    const all = new THREE.Box3(); parts.forEach(({ geo }) => { geo.computeBoundingBox(); all.union(geo.boundingBox); });
    if (cfg.straighten) { // turn so the line between the sleeves runs left to right
      const w = all.max.x - all.min.x, mx = (all.max.x + all.min.x) / 2, L = [0, 0, 0], R = [0, 0, 0];
      each((x, y, z) => { if (x < mx - w * 0.3) { L[0] += x; L[1] += z; L[2]++; } else if (x > mx + w * 0.3) { R[0] += x; R[1] += z; R[2]++; } });
      const t = new THREE.Matrix4().makeRotationY(Math.atan2(R[1] / R[2] - L[1] / L[2], R[0] / R[2] - L[0] / L[2]));
      all.makeEmpty(); parts.forEach(({ geo }) => { geo.applyMatrix4(t); geo.computeBoundingBox(); all.union(geo.boundingBox); });
    }
    // chest width from a band just above the hem (below where sleeves reach)
    const H = all.max.y - all.min.y, y0 = all.min.y + H * 0.03, y1 = all.min.y + H * 0.13;
    let bx0 = Infinity, bx1 = -Infinity, bz0 = Infinity, bz1 = -Infinity;
    each((x, y, z) => { if (y > y0 && y < y1) { bx0 = Math.min(bx0, x); bx1 = Math.max(bx1, x); bz0 = Math.min(bz0, z); bz1 = Math.max(bz1, z); } });
    const k = cfg.height ? cfg.height / (all.max.y - all.min.y) : cfg.chest / (bx1 - bx0), ky = cfg.length ? cfg.length / (all.max.y - all.min.y) * 0.98 : k, kz = (k + ky) / 2;
    const m = new THREE.Matrix4().makeScale(k, ky, kz).multiply(new THREE.Matrix4().makeTranslation(-(bx0 + bx1) / 2, -all.max.y, -(bz0 + bz1) / 2));
    const group = new THREE.Group(), box = new THREE.Box3();
    let cf = -Infinity, cb = -Infinity;
    for (const pt of parts) { pt.geo.applyMatrix4(m); pt.geo.computeBoundingBox(); box.union(pt.geo.boundingBox); }
    const zMid = 0;
    for (const { geo, trim } of parts) {
      if (!geo.attributes.normal) geo.computeVertexNormals();
      const p = geo.attributes.position, n = geo.attributes.normal;
      if (!trim) for (let i = 0; i < p.count; i++) if (Math.abs(p.getX(i)) < 0.75) {
        if (n.getZ(i) > 0.3 && p.getZ(i) > zMid) cf = Math.max(cf, p.getY(i));
        if (n.getZ(i) < -0.3 && p.getZ(i) < zMid) cb = Math.max(cb, p.getY(i));
      }
      group.add(new THREE.Mesh(geo, trim ? trimMat : null));
    }
    const mat = printMaterial(zMid);
    group.children.forEach((c) => { if (!c.material || c.material.type === 'MeshBasicMaterial') c.material = mat; });
    const collar = { front: Math.round((1 - cf) * 4) / 4, back: cfg.collarBack ?? Math.round((1 - cb) * 4) / 4 };
    models[id] = { group, zMid, box, collar };
    group.visible = false; shirt.add(group);
    ok(models[id]);
  }, undefined, fail));
}

function frame() {
  const md = models[state.product]; if (!md) return;
  const b = md.box, h = b.max.y - b.min.y, w = b.max.x - b.min.x;
  shirt.position.y = -(b.max.y + b.min.y) / 2;
  if (shadow) shadow.position.y = b.min.y + shirt.position.y - 1.5;
  const fit = Math.max(h, w / camera.aspect) * 0.62 / Math.tan(camera.fov * Math.PI / 360);
  controls.minDistance = fit * 0.55; controls.maxDistance = fit * 1.7;
  camera.position.setLength(fit); controls.update();
}

async function setProduct(id) {
  const prevSide = PRESETS[state.preset]?.side || 'front';
  state.product = id;
  $('loading').hidden = false; $('loading').textContent = `Loading the 3D ${PRODUCTS[id].label.toLowerCase()}…`;
  updatePanel();
  let md;
  try { md = await loadProduct(id); } catch { $('loading').textContent = 'The 3D model could not load. Please refresh the page.'; return; }
  if (state.product !== id) return;
  for (const [k, v] of Object.entries(models)) v.group.visible = k === id;
  Object.assign(COLLAR, md.collar); buildPresets(id);
  $('credit').innerHTML = PRODUCTS[id].credit || '';
  $('presets').innerHTML = Object.entries(PRESETS).map(([pid, p]) => `<button type="button" data-p="${pid}">${p.label}</button>`).join('');
  const keep = PRESETS[state.preset] ? state.preset : Object.keys(PRESETS).find((k) => PRESETS[k].side === prevSide) || Object.keys(PRESETS)[0];
  $('loading').hidden = true;
  frame();
  applyPreset(keep, true);
}

{ // soft floor shadow
  const c = document.createElement('canvas'); c.width = c.height = 128; const g = c.getContext('2d');
  const r = g.createRadialGradient(64, 64, 4, 64, 64, 64); r.addColorStop(0, 'rgba(20,30,45,.35)'); r.addColorStop(1, 'rgba(20,30,45,0)');
  g.fillStyle = r; g.fillRect(0, 0, 128, 128);
  const sh = new THREE.Mesh(new THREE.PlaneGeometry(30, 9), new THREE.MeshBasicMaterial({ map: new THREE.CanvasTexture(c), transparent: true, depthWrite: false }));
  sh.rotation.x = -Math.PI / 2; sh.position.y = -16.5; scene.add(sh); shadow = sh;
}

// ---------- dragging the artwork ----------
const ray = new THREE.Raycaster(), ptr = new THREE.Vector2();
let drag = null;
function hit(e) {
  const r = renderer.domElement.getBoundingClientRect();
  ptr.set(((e.clientX - r.left) / r.width) * 2 - 1, -((e.clientY - r.top) / r.height) * 2 + 1);
  ray.setFromCamera(ptr, camera);
  const md = models[state.product]; if (!md || !md.group.visible) return null;
  const h = ray.intersectObject(md.group, true)[0];
  if (!h || !h.face) return null;
  const p = shirt.worldToLocal(h.point.clone());
  const side = h.face.normal.z < 0 && p.z < md.zMid ? 'back' : 'front';
  return { side, x: p.x, y: 1 - p.y };
}
renderer.domElement.addEventListener('pointerdown', (e) => {
  if (!state.art) return;
  const h = hit(e);
  if (!h || h.side !== PRESETS[state.preset].side) return;
  // only facing side counts: make sure the camera is on that side
  const facing = (camera.position.z - shirt.position.z) >= 0 ? 'front' : 'back';
  if (facing !== h.side) return;
  drag = { dx: state.cx - h.x, dy: state.cy - h.y, id: e.pointerId };
  controls.enabled = false;
  renderer.domElement.setPointerCapture(e.pointerId);
  host.classList.add('dragging');
}, { capture: true });
renderer.domElement.addEventListener('pointermove', (e) => {
  if (!drag) { const h = state.art && hit(e); host.classList.toggle('grab', !!h && h.side === PRESETS[state.preset].side); return; }
  const h = hit(e); if (!h) return;
  state.cx = h.x + drag.dx; state.cy = h.y + drag.dy; clampArt(); redraw();
});
const endDrag = () => { if (drag) { drag = null; controls.enabled = true; host.classList.remove('dragging'); } };
renderer.domElement.addEventListener('pointerup', endDrag);
renderer.domElement.addEventListener('pointercancel', endDrag);

const controls = new OrbitControls(camera, renderer.domElement);
controls.enablePan = false; controls.enableDamping = true; controls.minDistance = 55; controls.maxDistance = 150;
controls.minPolarAngle = Math.PI * 0.32; controls.maxPolarAngle = Math.PI * 0.62;

let turn = null;
function faceSide(side) {
  const r = Math.hypot(camera.position.x, camera.position.z);
  const from = Math.atan2(camera.position.x, camera.position.z);
  let to = side === 'back' ? Math.PI : 0;
  let diff = ((to - from + Math.PI * 3) % (Math.PI * 2)) - Math.PI;
  turn = { from, diff, r, y: camera.position.y, t0: performance.now(), dur: matchMedia('(prefers-reduced-motion: reduce)').matches ? 1 : 650 };
}

function resize() {
  const w = host.clientWidth, h = host.clientHeight;
  renderer.setSize(w, h, false); camera.aspect = w / h;
  camera.fov = w / h < 0.8 ? 40 : 30; camera.updateProjectionMatrix();
  frame();
}
const ro = new ResizeObserver(resize); ro.observe(host);

renderer.setAnimationLoop((now) => {
  if (turn) {
    const k = Math.min(1, (now - turn.t0) / turn.dur), e = 1 - (1 - k) ** 3, a = turn.from + turn.diff * e;
    camera.position.set(Math.sin(a) * turn.r, turn.y + (0 - turn.y) * e, Math.cos(a) * turn.r);
    camera.lookAt(controls.target);
    if (k === 1) turn = null;
  }
  controls.update();
  renderer.render(scene, camera);
});

// ---------- placement logic ----------
function fitWidth() {
  const p = PRESETS[state.preset], a = state.art;
  if (!a) return;
  const maxW = Math.min(p.area.w, p.area.h * a.w / a.h);
  state.width = Math.min(state.width, maxW);
}
function clampArt() {
  const a = PRESETS[state.preset].area, { w, h } = artSize();
  state.cx = Math.min(a.x + a.w - w / 2, Math.max(a.x + w / 2, state.cx));
  state.cy = Math.min(a.y + a.h - h / 2, Math.max(a.y + h / 2, state.cy));
}
function applyPreset(id) {
  const p = PRESETS[id];
  state.preset = id; state.width = p.width; state.cx = p.cx; state.cy = p.cy; state.rot = 0;
  fitWidth(); clampArt(); redraw();
  faceSide(p.side);
}

function loadArt(src, name, vector) {
  const img = new Image();
  img.onload = () => {
    const w = img.naturalWidth || 1000, h = img.naturalHeight || 1000;
    state.art = { img, name, w, h, vector };
    $('artname').textContent = name;
    $('empty').hidden = true;
    const p = PRESETS[state.preset]; state.width = p.width; state.cx = p.cx; state.cy = p.cy; state.rot = 0;
    fitWidth(); clampArt(); redraw();
  };
  img.onerror = () => toast('That file could not be read. Try a PNG, JPG or SVG.');
  img.src = src;
}
function useFile(f) {
  if (!f) return;
  if (!/^image\/(png|jpe?g|svg\+xml|webp|gif)$/.test(f.type)) { toast('Please upload a PNG, JPG, SVG or WebP image.'); return; }
  const u = URL.createObjectURL(f); urls.push(u); loadArt(u, f.name, f.type === 'image/svg+xml');
}

// ---------- panel ----------
const fmt = (n) => (Math.round(n * 4) / 4).toFixed(2).replace(/\.?0+$/, '') + '″';
function updatePanel() {
  const p = PRESETS[state.preset], { w, h } = artSize();
  root.querySelectorAll('[data-k="sides"] button').forEach((b) => b.setAttribute('aria-pressed', b.dataset.side === p.side));
  root.querySelectorAll('[data-k="presets"] button').forEach((b) => { b.hidden = PRESETS[b.dataset.p].side !== p.side; b.setAttribute('aria-pressed', b.dataset.p === state.preset); });
  root.querySelectorAll('[data-k="products"] button').forEach((b) => b.setAttribute('aria-pressed', b.dataset.prod === state.product));
  root.querySelectorAll('[data-k="swatches"] button').forEach((b) => b.setAttribute('aria-pressed', b.dataset.c === state.color));
  $('colorname').textContent = state.colorName;
  const sz = $('size'); sz.max = Math.min(p.area.w, state.art ? p.area.h * state.art.w / state.art.h : p.area.w).toFixed(2); sz.value = state.width;
  $('rot').value = state.rot; $('rotv').textContent = state.rot + '°';
  $('areav').textContent = `Max print area ${p.area.w}″ × ${p.area.h}″`;
  const ok = !!state.art;
  for (const id of ['size', 'rot', 'center', 'reset', 'quote']) $(id).disabled = !ok;
  if (!ok) { $('sizev').textContent = '–'; $('dpi').className = 'kd-dpi'; $('dpi').textContent = 'Upload artwork to check print quality.'; $('summary').innerHTML = '<p class="muted">Your placement details will show here.</p>'; return; }
  $('sizev').textContent = `${fmt(w)} wide × ${fmt(h)} tall`;
  const a = state.art;
  let cls, msg;
  if (a.vector) { cls = 'good'; msg = 'Vector artwork: prints sharp at any size.'; }
  else {
    const dpi = Math.round(a.w / w);
    if (dpi >= 250) { cls = 'good'; msg = `${dpi} DPI at this size: great print quality.`; }
    else if (dpi >= 150) { cls = 'ok'; msg = `${dpi} DPI at this size: good. 250+ is ideal.`; }
    else { cls = 'bad'; msg = `${dpi} DPI at this size: may print blurry. Upload a larger file or make it smaller.`; }
  }
  $('dpi').className = 'kd-dpi ' + cls; $('dpi').textContent = msg;
  const top = state.cy - h / 2 - COLLAR[p.side];
  const off = Math.abs(state.cx) < 0.13 ? 'centered' : `${fmt(Math.abs(state.cx))} ${(state.cx > 0) === (p.side === 'front') ? "toward the wearer's left" : "toward the wearer's right"}`;
  const rows = [
    ['Garment', `${state.colorName} ${PRODUCTS[state.product].label.toLowerCase()}`], ['Placement', `${p.side === 'front' ? 'Front' : 'Back'}, ${p.label.toLowerCase()}`],
    ['Print size', `${fmt(w)} × ${fmt(h)}`], ['From collar', `${fmt(Math.max(0, top))} below`], ['Horizontal', off],
    ['Rotation', state.rot ? state.rot + '°' : 'None'], ['Artwork', a.name],
  ];
  $('summary').innerHTML = '<dl>' + rows.map(([k, v]) => `<dt>${k}</dt><dd>${esc(v)}</dd>`).join('') + '</dl>';
}
const esc = (s) => String(s).replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
let tt;
function toast(m) { const t = $('toast'); t.textContent = m; t.classList.add('on'); clearTimeout(tt); tt = setTimeout(() => t.classList.remove('on'), 4200); }

$('swatches').innerHTML = COLORS.map(([n, c]) => `<button type="button" data-c="${c}" data-n="${n}" title="${n}" aria-label="${n}" style="--c:${c}"></button>`).join('');
$('swatches').addEventListener('click', (e) => { const b = e.target.closest('button'); if (!b) return; state.color = b.dataset.c; state.colorName = b.dataset.n; redraw(); });
if ($('garment-step')) $('garment-step').hidden = allowed.length < 2;
$('products').innerHTML = Object.entries(PRODUCTS_ON).map(([id, p]) => `<button type="button" data-prod="${id}">${p.label}</button>`).join('');
$('products').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b && b.dataset.prod !== state.product) setProduct(b.dataset.prod); });
$('presets').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) applyPreset(b.dataset.p); });
$('sides').addEventListener('click', (e) => { const b = e.target.closest('button'); if (!b) return; const id = Object.keys(PRESETS).find((k) => PRESETS[k].side === b.dataset.side); if (id) applyPreset(id); });
$('view').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) faceSide(b.dataset.v); });
$('size').addEventListener('input', (e) => { state.width = +e.target.value; clampArt(); redraw(); });
$('rot').addEventListener('input', (e) => { state.rot = +e.target.value; redraw(); });
$('center').addEventListener('click', () => { state.cx = 0; clampArt(); redraw(); });
$('reset').addEventListener('click', () => applyPreset(state.preset));
$('guides').addEventListener('change', (e) => { state.guides = e.target.checked; redraw(); });
$('file').addEventListener('change', (e) => useFile(e.target.files[0]));
$('sample').addEventListener('click', () => loadArt(base + 'sample-art.svg', 'Sample: Kornfield badge (vector)', true));
$('quote').addEventListener('click', () => toast('Demo only. In the app, this saves the placement with the order and becomes the proof the customer approves.'));
for (const el of [host, $('drop')]) {
  el.addEventListener('dragover', (e) => { e.preventDefault(); $('drop').classList.add('over'); });
  el.addEventListener('dragleave', () => $('drop').classList.remove('over'));
  el.addEventListener('drop', (e) => { e.preventDefault(); $('drop').classList.remove('over'); useFile(e.dataTransfer.files[0]); });
}
const onKey = (e) => {
  if (!root.contains(document.activeElement) && !root.matches(':hover')) return;
  if (!state.art || /INPUT|SELECT|TEXTAREA/.test(document.activeElement?.tagName) && document.activeElement.type !== 'range') return;
  const s = e.shiftKey ? 1 : 0.25, m = { ArrowLeft: [-s, 0], ArrowRight: [s, 0], ArrowUp: [0, -s], ArrowDown: [0, s] }[e.key];
  if (!m || document.activeElement?.type === 'range') return;
  e.preventDefault();
  state.cx += m[0]; state.cy += m[1]; clampArt(); redraw();
};
addEventListener('keydown', onKey);


  redraw();
  setProduct(start);
  loadArt(base + 'sample-art.svg', 'Sample: Kornfield badge (vector)', true);
  return () => {
    removeEventListener('keydown', onKey);
    ro.disconnect();
    renderer.setAnimationLoop(null);
    controls.dispose();
    renderer.dispose();
    renderer.domElement.remove();
    urls.forEach((u) => URL.revokeObjectURL(u));
  };
}
