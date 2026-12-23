# Apparel designer demo: source

Source for `previews/homepage/designer/app.js` (served at `/designer` on the kornfield-homepage Vercel project).
It's static and self-contained. three.js 0.187.0 is bundled into the output, so no build runs on Vercel.

## 3D models

Garments are configured in `PRODUCTS` at the top of `app.js`, with the model file, scale, print spots and credit for each.


`designer/tshirt.glb` is ["T Shirt" by funlab117](https://sketchfab.com/3d-models/t-shirt-c1a3e5eb9b5445f4b7d4be82f1127eba), licensed [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The credit line on the page is required by the license, so keep it.
The model was simplified and compressed from the 6.8 MB original:

    npx @gltf-transform/cli@4 simplify t_shirt.glb s.glb --ratio 0.35 --error 0.0005
    npx @gltf-transform/cli@4 meshopt s.glb tshirt.glb

At load time, `app.js` straightens the model, scales it to a 20" chest and 30.5" length, and projects the print canvas flat onto the front and back body pieces, measured in inches.

## Rebuild

Run this after editing `app.js`, from the repo root:

    npm i --no-save three@0.187.0 esbuild@0.25.0
    npx esbuild previews/designer-src/app.js --bundle --minify --format=esm --target=es2020 --outfile=previews/homepage/designer/app.js

### Polo, hoodie, crewneck (added 2026-12-23)

`polo.glb`, `hoodie.glb` and `sweatshirt.glb` came from Sketchfab downloads Brian provided, as FBX or OBJ source files. **Their licenses still need confirming.** Add the credit line to `PRODUCTS[...].credit` if they are CC BY.
They were converted with FBX2glTF 0.9.7 or obj2gltf 3, then run through `prep-model.mjs` (it drops stitch meshes and simplifies) and `gltf-transform meshopt`:

    node prep-model.mjs in.glb out.glb 0.15 [drop-regex]
    npx @gltf-transform/cli@4 meshopt out.glb final.glb

All garments use one print material. Surfaces facing forward show the front print canvas, and surfaces facing back show the back canvas, both projected flat and measured in inches.
