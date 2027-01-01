# Verification

Two independent nonauthor mathematical reviews passed the entire protected-block argument, late-maximum barrier, exact insertion rule, and all-parameter denominator count. Insertion Lemma 5.3 and free-step Lemma 5.6 are directly credited to Dugan–Park–Selover; source Eq. (25) (author PDF; Eq. (6) in experimental HTML)/Conjecture 5.11 is explicitly open in immutable Formal Conjectures registry e0fc400b1cac0ea1fe28463a0f98848337c88849. No Lean proof or independent external acceptance claimed.

Author exact diagnostic (Node/V8; checker.js): 46,232 insertion increment checks through length 8; 1,500 deterministic paired expanded-skeleton checks (72 valid, 1,428 both invalid); 400 constructed valid paired expansions; 3,728 late-maximum barrier checks. All passed. No exhaustive census of large parameters or use of coefficients to infer the rational theorem.

Expected terminal output:
```
{
  insChecks: 46232,
  pumping: 1500,
  valid: 72,
  allInvalid: 1428,
  constructedValid: 400,
  barrier: 3728
}
```

Proof corrections addressed before freeze: lower insertion can modify minimum terminal endpoint of an unchanged maximum-length subsequence, so no simplistic endpoint-histogram update is used. The protected-run argument compares all achievable lengths and end-threshold possibilities. No unrestricted assertions beyond fixed joint defects.


Independent Node.js replay matched all 46,232 insertion, 1,500 paired pumping, 400 constructed valid, and 3,728 barrier checks.
