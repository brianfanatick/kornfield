# T-shirt designer demo: source

Source for `previews/homepage/designer/app.js` (served at `/designer` on the kornfield-homepage Vercel project).
It's static and self-contained. three.js 0.187.0 is bundled into the output, so no build runs on Vercel.

## 3D shirt model

`designer/tshirt.glb` is ["T Shirt" by funlab117](https://sketchfab.com/3d-models/t-shirt-c1a3e5eb9b5445f4b7d4be82f1127eba), licensed [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The credit line on the page is required by the license, so keep it.
The model was simplified and compressed from the 6.8 MB original:

    npx @gltf-transform/cli@4 simplify t_shirt.glb s.glb --ratio 0.35 --error 0.0005
    npx @gltf-transform/cli@4 meshopt s.glb tshirt.glb

At load time, `app.js` straightens the model, scales it to a 20" chest and 30.5" length, and projects the print canvas flat onto the front and back body pieces, measured in inches.

## Rebuild

Run this after editing `app.js`, from the repo root:

    npm i --no-save three@0.187.0 esbuild@0.25.0
    npx esbuild previews/designer-src/app.js --bundle --minify --format=esm --target=es2020 --outfile=previews/homepage/designer/app.js
