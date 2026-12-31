# Verification

Two independent nonauthor mathematical reviews passed the active-corner theorem, the coupled-transpose identities and the candidate filter. Both verified the scope; an independent actual replay matched all author counts.

Run `node checker.js` (pure JavaScript, no dependencies).

Actual combined checker terminal:
```
{selfShapes:4901,selfOrbits:53601}
{count:613323,pairs:411,unit:58,sep:352,
 types:[131,61,219],sepTypes:[72,61,219],
 unsep:[[[3,3,1,0],[3,2,2,0]]]}
```
The `types` counts respectively ordinary/ordinary, ordinary/double-hook, and double-hook/double-hook. The final pair is a pair of transposes. The self test is separate, not additive to the enumeration. All arithmetic values in this finite range are exact JavaScript integers; no approximate numerical thresholds. The checker tests the necessary *separate* active-cap feasibility conditions in both orientations, not the optional stronger coupling. The general theorem is analytic and the finite diagnostic is not an unbounded reconstruction proof.

Primary prior: Striker--Williams Theorem 5.2 and Hopkins Proposition 4.10 as cited in the manuscript; earlier particle-cap theorem and width-three collision-list paper explicitly credited. No external acceptance, Lean formalization, or absolute priority claim.

Integration root: direct primary source and rolling recent/older overlap search refreshed Dec 31, 2026. Exact manuscript compiled twice and every rendered page inspected. Root actual Node replay identical 613,323/411/58/352/one transpose; 4,901 self shapes and 53,601 orbit pairs. Overlapping tests not additive.
