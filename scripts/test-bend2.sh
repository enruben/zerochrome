#!/usr/bin/env bash
set -euo pipefail
export PATH="$HOME/.bend/bin:$PATH"
export BEND_NO_TELEMETRY=1

echo "=== [1/4] Bend2 Runtime Primitives (prim.bend) ==="
bend bend2/rt/prim.bend --check-only
bend bend2/rt/prim_test.bend -o /tmp/zc_prim_test.js
node /tmp/zc_prim_test.js
rm -f /tmp/zc_prim_test.js

echo ""
echo "=== [2/4] Bend2 Formal Proofs (LAWS.bend + PROOF.bend) ==="
bend bend2/proofs/PROOF.bend --check-only

echo ""
echo "=== [3/4] Core Engine Crates (remotion_core + remotion_animate) ==="
python3 tools/migrate_to_bend2.py --crates remotion_core,remotion_animate --check

echo ""
echo "=== [4/4] End-to-End Bend2 Render Demo (demo_render.bend) ==="
bend bend2/demo_render.bend -o /tmp/zc_demo_render.js
node /tmp/zc_demo_render.js
rm -f /tmp/zc_demo_render.js
