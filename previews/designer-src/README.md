# T-shirt designer demo: source

Source for `previews/homepage/designer/app.js` (served at `/designer` on the kornfield-homepage Vercel project).
Static and self-contained: three.js 0.187.0 is bundled into the output, so no build runs on Vercel.

Rebuild after editing `app.js` (from the repo root):

    npm i --no-save three@0.187.0 esbuild@0.25.0
    npx esbuild previews/designer-src/app.js --bundle --minify --format=esm --target=es2020 --outfile=previews/homepage/designer/app.js
