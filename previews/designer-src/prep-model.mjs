import { NodeIO } from '@gltf-transform/core';
import { ALL_EXTENSIONS } from '@gltf-transform/extensions';
import { prune, weld, simplify, dedup } from '@gltf-transform/functions';
import { MeshoptSimplifier, MeshoptEncoder } from 'meshoptimizer';
const [inp, out, ratio, drop] = process.argv.slice(2);
const io = new NodeIO().registerExtensions(ALL_EXTENSIONS).registerDependencies({ 'meshopt.encoder': MeshoptEncoder });
const doc = await io.read(inp);
const re = drop ? new RegExp(drop, 'i') : null;
for (const n of doc.getRoot().listNodes()) {
  const mats = n.getMesh()?.listPrimitives().map((p) => p.getMaterial()?.getName() || '') || [];
  if (re && (re.test(n.getName()) || mats.some((m) => re.test(m)))) { n.setMesh(null); n.dispose(); }
}
for (const t of doc.getRoot().listTextures()) t.dispose();
await doc.transform(dedup(), weld(), simplify({ simplifier: MeshoptSimplifier, ratio: +ratio, error: 0.0008 }), prune());
await io.write(out, doc);
console.log('ok');
