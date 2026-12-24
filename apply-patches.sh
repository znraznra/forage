#!/bin/sh
# Apply Forage's patches (Lapin UX's file explorer) to a COSMIC Files checkout.
#
# Usage: ./apply-patches.sh <cosmic-files checkout>
#
# The checkout must be at the commit in cosmic-files.commit. The dialog
# footer patch goes first, then the explorer series in glob order. Lapin UX's
# portal build uses the same patched tree (packaging/arch/PKGBUILD).
set -eu

here=$(cd "$(dirname "$0")" && pwd)
tree=${1:?usage: apply-patches.sh <cosmic-files checkout>}

want=$(cat "$here/cosmic-files.commit")
have=$(git -C "$tree" rev-parse HEAD)
if [ "$have" != "$want" ]; then
    echo "apply-patches: $tree is at $have, expected $want (cosmic-files.commit)" >&2
    exit 1
fi

git -C "$tree" reset -q --hard
git -C "$tree" clean -fdq

for p in "$here"/patches/dialog/*.patch "$here"/patches/explorer/*.patch; do
    git -C "$tree" apply "$p"
done
