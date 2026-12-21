#!/usr/bin/env python3
"""
Catalog all AnTT (.antt) formal specification & proof files in ZeroChrome
and emit bend2/proofs/ANTT_INVENTORY.json for tracking Bend2 constructive proof migration.
"""
import glob, json, os, re

files = sorted(glob.glob("**/*.antt", recursive=True))
inventory = []
total_theorems = 0
total_abbrevs = 0
tactic_totals = {"omega": 0, "grind": 0, "refl": 0, "rw": 0, "ap": 0, "sym": 0}

for fp in files:
    txt = open(fp, "r", errors="replace").read()
    theorems = re.findall(r"^\s*pub\s+([a-zA-Z0-9_]+)\s*:", txt, re.M)
    abbrevs = re.findall(r"^\s*abbrev\s+(?:pub\s+)?([a-zA-Z0-9_]+)\s*:", txt, re.M)
    tacs = {k: len(re.findall(r"\b" + k + r"\b", txt)) for k in tactic_totals}
    for k, v in tacs.items():
        tactic_totals[k] += v
    total_theorems += len(theorems)
    total_abbrevs += len(abbrevs)
    inventory.append({
        "file": fp,
        "lines": txt.count("\n"),
        "abbrevs": len(abbrevs),
        "theorems": len(theorems),
        "tactics": tacs,
    })

out = {
    "total_files": len(files),
    "total_abbrevs": total_abbrevs,
    "total_theorems": total_theorems,
    "tactic_totals": tactic_totals,
    "note": "AnTT uses SMT-like omega/grind tactics; Bend2 requires explicit constructive proof terms (match, induction, {==}, %rewrite). Core verified laws are proved constructively in bend2/proofs/LAWS.bend and bend2/proofs/PROOF.bend.",
    "files": inventory,
}
os.makedirs("bend2/proofs", exist_ok=True)
with open("bend2/proofs/ANTT_INVENTORY.json", "w") as f:
    json.dump(out, f, indent=2)
print(f"Cataloged {len(files)} .antt files: {total_abbrevs} abbrevs, {total_theorems} theorems | tactics={tactic_totals}")
