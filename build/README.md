# Source-owned judge application inputs

Use `mise run build` locally; trusted main Actions uses `mise run push`.
The shared toolkit is pinned in the root Mise task. Neither task deploys.

This repository owns only the judge application. `image.json` explicitly pins
the immutable Tier 1 runtime image; changing runtime source does not silently
change this application parent. The shared Go recipe installs this checkout,
retains ports 9998/9999 and invokes this repository's `entrypoint.sh`, which drops
privileges to `judge` before executing the application.

`packages.lock.json` is the byte-for-byte retained Python wheel lock.
`dependencies.json` locks its SHA-256, unchanged archive URL/checksum and the
setup, requirements and build-system declarations in this checkout. Historical
source fields and central locks embedded in the archive are provenance only,
not current source selection or central build inputs.

Runtime updates explicitly change the authoritative parent in `image.json`;
the wheel lock's historical runtime remains artifact-resolution provenance and
need not change when reusing the same compatible wheels. Review wheel/Python ABI
compatibility before accepting a new runtime parent. Wheel dependency changes
require reviewed refresh of the package lock, archive identity and declaration
hashes together. No automatic dependency resolver or dependency artifact writer
runs in source CI. Updating only declaration hashes is not a dependency refresh.
Existing retained bytes are reused deliberately, not claimed as a new resolution.
