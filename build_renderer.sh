#!/usr/bin/env bash
# Linux equivalent of build_renderer.ps1: builds the renderer and copies it into the blog.
set -euo pipefail

# Always work from the repo root, so the rm commands below can't hit another directory
cd "$(dirname "${BASH_SOURCE[0]}")"

fail() {
    echo "$1" >&2
    exit 1
}

# Step 1: Clean up any previous build folders
if [ -d dist ]; then
    echo "Deleting build folder left from previous build"
    rm -rf dist
fi

# Step 2: Create a build with npm
echo "Running npm build"
npm run build

# Step 3: Check if dist directory exists
[ -d dist ] || fail "dist directory does not exist. Something went wrong with the npm build."

# Step 4: Wipe the renderer from the blog directory
if [ -d docs/renderer ]; then
    echo "Deleting old renderer build from blog directory"
    rm -rf docs/renderer
fi

# Step 5: Copy the content of the dist folder into the blog directory
cp -r dist docs/renderer

# Step 6: Copy models into the blog directory
cp -r models docs/renderer/

# Step 7: Make sure index.html and the assets folder exist in the blog directory
[ -f docs/renderer/index.html ] || fail "index.html not found in the blog renderer directory. Something went wrong"
[ -d docs/renderer/assets ] || fail "assets folder not found in the blog renderer directory. Something went wrong"

# Step 8: Make sure the models folder exists in the blog directory
[ -d docs/renderer/models ] || fail "models folder not found in the blog renderer directory. Something went wrong"

echo "Deployment complete!"
