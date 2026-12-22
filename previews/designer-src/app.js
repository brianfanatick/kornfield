import * as THREE from 'three';
import { OrbitControls } from 'three/examples/jsm/controls/OrbitControls.js';

// Units: inches. Texture square covers S x S inches; x from shirt centre, y down from the top.
const S = 36, TEX = 2048, PPI = TEX / S, GRID = 240;
const $ = (id) => document.getElementById(id);

const COLORS = [
  ['White', '#f4f4f1'], ['Black', '#1c1e21'], ['Navy', '#1f2b4d'], ['Royal blue', '#2353a8'],
  ['Red', '#b52330'], ['Heather gray', '#a9abae'], ['Forest green', '#25472f'], ['Gold', '#dba62a'],
];
const PRESETS = {
  'full-front': { side: 'front', label: 'Full front', area: { x: -6, y: 4.5, w: 12, h: 14 }, width: 10, cx: 0, cy: 10.5 },
  'center-chest': { side: 'front', label: 'Center chest', area: { x: -5.5, y: 4.5, w: 11, h: 6 }, width: 8, cx: 0, cy: 7.25 },
  'left-chest': { side: 'front', label: 'Left chest', area: { x: 2.25, y: 4.5, w: 4.5, h: 4.5 }, width: 3.5, cx: 4.5, cy: 6.75 },
  'full-back': { side: 'back', label: 'Full back', area: { x: -6, y: 3.5, w: 12, h: 15 }, width: 11, cx: 0, cy: 10.5 },
  'upper-back': { side: 'back', label: 'Upper back', area: { x: -5, y: 2.5, w: 10, h: 3.5 }, width: 7, cx: 0, cy: 4.25 },
};
const COLLAR = { front: 3.1, back: 1.6 };

const state = {
  color: COLORS[0][1], colorName: COLORS[0][0], preset: 'full-front',
  art: null, cx: 0, cy: 10.5, width: 10, rot: 0, guides: true,
};

// ---------- shirt outline ----------
function outline(ctx, back) {
  const neckCtrl = back ? 2.2 : 5.2;
  ctx.beginPath();
  ctx.moveTo(-3.3, 1.0);
  ctx.lineTo(-8.6, 2.3);
  ctx.quadraticCurveTo(-12.6, 4.6, -15.3, 8.7);
  ctx.lineTo(-12.3, 11.7);
  ctx.quadraticCurveTo(-11, 10.2, -9.9, 9.6);
  ctx.quadraticCurveTo(-9.6, 20, -10.1, 30);
  ctx.quadraticCurveTo(0, 30.5, 10.1, 30);
  ctx.quadraticCurveTo(9.6, 20, 9.9, 9.6);
  ctx.quadraticCurveTo(11, 10.2, 12.3, 11.7);
  ctx.lineTo(15.3, 8.7);
  ctx.quadraticCurveTo(12.6, 4.6, 8.6, 2.3);
  ctx.lineTo(3.3, 1.0);
  ctx.quadraticCurveTo(0, neckCtrl, -3.3, 1.0);
  ctx.closePath();
}

// distance (inches) from each inside point to the outline, on a coarse grid
function distanceField(back) {
  const N = 216, k = N / S, c = document.createElement('canvas');
  c.width = c.height = N;
  const x = c.getContext('2d');
  x.setTransform(k, 0, 0, k, N / 2, 0);
  outline(x, back); x.fill();
  const px = x.getImageData(0, 0, N, N).data, INF = 1e9, d = new Float32Array(N * N);
  for (let i = 0; i < N * N; i++) d[i] = px[i * 4 + 3] > 127 ? INF : 0;
  const a = 1, b = Math.SQRT2;
  for (let y = 0; y < N; y++) for (let X = 0; X < N; X++) {
    const i = y * N + X; if (!d[i]) continue;
    let v = d[i];
    if (X > 0) v = Math.min(v, d[i - 1] + a);
    if (y > 0) { v = Math.min(v, d[i - N] + a); if (X > 0) v = Math.min(v, d[i - N - 1] + b); if (X < N - 1) v = Math.min(v, d[i - N + 1] + b); }
    d[i] = v;
  }
  for (let y = N - 1; y >= 0; y--) for (let X = N - 1; X >= 0; X--) {
    const i = y * N + X; if (!d[i]) continue;
    let v = d[i];
    if (X < N - 1) v = Math.min(v, d[i + 1] + a);
    if (y < N - 1) { v = Math.min(v, d[i + N] + a); if (X < N - 1) v = Math.min(v, d[i + N + 1] + b); if (X > 0) v = Math.min(v, d[i + N - 1] + b); }
    d[i] = v;
  }
  return (xi, yi) => { // inches -> distance in inches, bilinear
    const gx = Math.min(N - 1.001, Math.max(0, (xi + S / 2) * k - 0.5)), gy = Math.min(N - 1.001, Math.max(0, yi * k - 0.5));
    const x0 = gx | 0, y0 = gy | 0, fx = gx - x0, fy = gy - y0, i = y0 * N + x0;
    const v = d[i] * (1 - fx) * (1 - fy) + d[i + 1] * fx * (1 - fy) + d[i + N] * (1 - fx) * fy + d[i + N + 1] * fx * fy;
    return v / k;
  };
}

function shirtGeometry(back) {
  const g = new THREE.PlaneGeometry(S, S, GRID, GRID), p = g.attributes.position, dist = distanceField(back);
  const D = 2.7, R = 3.6;
  for (let i = 0; i < p.count; i++) {
    const xi = p.getX(i), yi = S / 2 - p.getY(i);
    const t = Math.min(dist(back ? -xi : xi, yi) / R, 1);
    let z = D * Math.sqrt(Math.max(0, 1 - (1 - t) ** 2));
    z += t * (0.5 - 0.004 * xi * xi); // gentle chest curve
    p.setZ(i, back ? -z : z);
  }
  if (back) { const ix = g.index.array; for (let i = 0; i < ix.length; i += 3) { const t = ix[i]; ix[i] = ix[i + 1]; ix[i + 1] = t; } }
  g.computeVertexNormals();
  return g;
}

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
  x.setTransform(back ? -PPI : PPI, 0, 0, PPI, TEX / 2, 0);
  outline(x, back); x.fillStyle = state.color; x.fill();
  x.save(); outline(x, back); x.clip();
  // seams and collar rib
  const dark = shade(state.color, light(state.color) ? -0.12 : 0.1);
  x.strokeStyle = dark; x.lineWidth = 0.7;
  x.beginPath(); x.moveTo(3.3, 1.0); x.quadraticCurveTo(0, back ? 2.2 : 5.2, -3.3, 1.0); x.stroke();
  x.lineWidth = 0.05; x.setLineDash([0.18, 0.12]);
  x.beginPath(); x.moveTo(3.95, 1.0); x.quadraticCurveTo(0, back ? 3.1 : 6.4, -3.95, 1.0); x.stroke();
  x.beginPath(); x.moveTo(-10.1, 29.1); x.quadraticCurveTo(0, 29.6, 10.1, 29.1); x.stroke();
  x.beginPath(); x.moveTo(-14.5, 8.0); x.lineTo(-11.6, 11.0); x.moveTo(14.5, 8.0); x.lineTo(11.6, 11.0); x.stroke();
  x.setLineDash([]);
  x.lineWidth = 0.06; x.strokeStyle = shade(state.color, light(state.color) ? -0.07 : 0.06);
  x.beginPath(); x.moveTo(-8.6, 2.3); x.quadraticCurveTo(-9.6, 6, -9.9, 9.6); x.moveTo(8.6, 2.3); x.quadraticCurveTo(9.6, 6, 9.9, 9.6); x.stroke();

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
function redraw() { drawSide('front'); drawSide('back'); updatePanel(); }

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

const shirt = new THREE.Group(); shirt.position.y = 2.5; scene.add(shirt);
const mat = (side) => new THREE.MeshStandardMaterial({ map: tex[side].t, alphaTest: 0.5, side: THREE.DoubleSide, roughness: 0.92, metalness: 0 });
const front = new THREE.Mesh(shirtGeometry(false), mat('front')); front.userData.side = 'front';
const back = new THREE.Mesh(shirtGeometry(true), mat('back')); back.userData.side = 'back';
shirt.add(front, back);

{ // soft floor shadow
  const c = document.createElement('canvas'); c.width = c.height = 128; const g = c.getContext('2d');
  const r = g.createRadialGradient(64, 64, 4, 64, 64, 64); r.addColorStop(0, 'rgba(20,30,45,.35)'); r.addColorStop(1, 'rgba(20,30,45,0)');
  g.fillStyle = r; g.fillRect(0, 0, 128, 128);
  const sh = new THREE.Mesh(new THREE.PlaneGeometry(30, 9), new THREE.MeshBasicMaterial({ map: new THREE.CanvasTexture(c), transparent: true, depthWrite: false }));
  sh.rotation.x = -Math.PI / 2; sh.position.y = -16.5; scene.add(sh);
}

// ---------- dragging the artwork ----------
const ray = new THREE.Raycaster(), ptr = new THREE.Vector2();
let drag = null;
function hit(e) {
  const r = renderer.domElement.getBoundingClientRect();
  ptr.set(((e.clientX - r.left) / r.width) * 2 - 1, -((e.clientY - r.top) / r.height) * 2 + 1);
  ray.setFromCamera(ptr, camera);
  const h = ray.intersectObjects([front, back])[0];
  if (!h || !h.uv) return null;
  const side = h.object.userData.side, u = h.uv.x, v = h.uv.y;
  return { side, x: (side === 'back' ? -1 : 1) * (u - 0.5) * S, y: (1 - v) * S };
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
  loadArt(URL.createObjectURL(f), f.name, f.type === 'image/svg+xml');
}

// ---------- panel ----------
const fmt = (n) => (Math.round(n * 4) / 4).toFixed(2).replace(/\.?0+$/, '') + '″';
function updatePanel() {
  const p = PRESETS[state.preset], { w, h } = artSize();
  document.querySelectorAll('#sides button').forEach((b) => b.setAttribute('aria-pressed', b.dataset.side === p.side));
  document.querySelectorAll('#presets button').forEach((b) => { b.hidden = PRESETS[b.dataset.p].side !== p.side; b.setAttribute('aria-pressed', b.dataset.p === state.preset); });
  document.querySelectorAll('#swatches button').forEach((b) => b.setAttribute('aria-pressed', b.dataset.c === state.color));
  $('colorname').textContent = state.colorName;
  const sz = $('size'); sz.max = Math.min(p.area.w, state.art ? p.area.h * state.art.w / state.art.h : p.area.w).toFixed(2); sz.value = state.width;
  $('rot').value = state.rot; $('rotv').textContent = state.rot + '°';
  $('areav').textContent = `Max print area ${p.area.w}″ × ${p.area.h}″`;
  const ok = !!state.art;
  for (const id of ['size', 'rot', 'center', 'reset', 'quote']) $(id).disabled = !ok;
  if (!ok) { $('sizev').textContent = '–'; $('dpi').className = 'dpi'; $('dpi').textContent = 'Upload artwork to check print quality.'; $('summary').innerHTML = '<p class="muted">Your placement details will show here.</p>'; return; }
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
  $('dpi').className = 'dpi ' + cls; $('dpi').textContent = msg;
  const top = state.cy - h / 2 - COLLAR[p.side];
  const off = Math.abs(state.cx) < 0.13 ? 'centered' : `${fmt(Math.abs(state.cx))} ${(state.cx > 0) === (p.side === 'front') ? "toward the wearer's left" : "toward the wearer's right"}`;
  const rows = [
    ['Shirt', state.colorName + ' tee'], ['Placement', `${p.side === 'front' ? 'Front' : 'Back'}, ${p.label.toLowerCase()}`],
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
$('presets').innerHTML = Object.entries(PRESETS).map(([id, p]) => `<button type="button" data-p="${id}">${p.label}</button>`).join('');
$('presets').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) applyPreset(b.dataset.p); });
$('sides').addEventListener('click', (e) => { const b = e.target.closest('button'); if (!b) return; applyPreset(b.dataset.side === 'front' ? 'full-front' : 'full-back'); });
$('view').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) faceSide(b.dataset.v); });
$('size').addEventListener('input', (e) => { state.width = +e.target.value; clampArt(); redraw(); });
$('rot').addEventListener('input', (e) => { state.rot = +e.target.value; redraw(); });
$('center').addEventListener('click', () => { state.cx = 0; clampArt(); redraw(); });
$('reset').addEventListener('click', () => applyPreset(state.preset));
$('guides').addEventListener('change', (e) => { state.guides = e.target.checked; redraw(); });
$('file').addEventListener('change', (e) => useFile(e.target.files[0]));
$('sample').addEventListener('click', () => loadArt('sample-art.svg', 'Sample: Kornfield badge (vector)', true));
$('quote').addEventListener('click', () => toast('Demo only. In the app, this saves the placement with the order and becomes the proof the customer approves.'));
for (const el of [host, $('drop')]) {
  el.addEventListener('dragover', (e) => { e.preventDefault(); $('drop').classList.add('over'); });
  el.addEventListener('dragleave', () => $('drop').classList.remove('over'));
  el.addEventListener('drop', (e) => { e.preventDefault(); $('drop').classList.remove('over'); useFile(e.dataTransfer.files[0]); });
}
addEventListener('keydown', (e) => {
  if (!state.art || /INPUT|SELECT|TEXTAREA/.test(document.activeElement?.tagName) && document.activeElement.type !== 'range') return;
  const s = e.shiftKey ? 1 : 0.25, m = { ArrowLeft: [-s, 0], ArrowRight: [s, 0], ArrowUp: [0, -s], ArrowDown: [0, s] }[e.key];
  if (!m || document.activeElement?.type === 'range') return;
  e.preventDefault();
  state.cx += m[0]; state.cy += m[1]; clampArt(); redraw();
});

redraw();
loadArt('sample-art.svg', 'Sample: Kornfield badge (vector)', true);
