# Independent internal audit: 1777

PASS for the stated e=7 one-isolate high-center-mark result only.

```
17133f8bdf9930aca3c49476772e32bcfcf5a7f27129d3acfd506abde33f8a39  theorem.md
5609f74fbde337e4ae04b27cbe9d7e745bcac382d2318474fa14a6b167a85591  masks.py
dcd725c708f653d9ff9d2a1b95b5540b645be4c3261027b67f2986bcba15c466  ranks.cpp
d6a0859f9fb12aed471b8a7692006d07888930324e9f8d747c1b6950c2b0fce9  replay.txt
```

1. The 1743 and 1750 slot counts require at least three
   non-EF occupations. Occupied EF implies an unsupported
   site, hence that count is unchanged. 1760 and 1768 rule
   out the two bases occupied together in each type, leaving
   the isolate's two incident slots and exactly one base.
   EF remains free. Neither the chart nor the counts need
   an assumption about full support.
2. Independently generated diameter masks before the centers
   and marks, then selected induced graphs and available
   junctions (verify1777/literal.py SHA-256
   ee2d2e7ecbb763c396541aa7be3d3c657284bc68e5c83c2b4e90ee452fdd2150).
   Both full job-by-mode tables match all 870 and 2542 rows,
   and zero-center-mark selections do not appear. Slots at
   hull junctions are removed only for actual center-disk
   contacts; the marked-center radial ban does not discard
   intermediate diameter arms on account of marked flanks.
3. Type II reflected order BQAFEP becomes BPAEFQ in chart
   letters. Its bases are QB, PE in original letters. The
   two flanks are PA and AE in chart letters, with A an
   actual hull point. The right-hand choice for J follows
   the clockwise normal order for genuine junctions and
   clockwise strict convexity for two-mark A. For one-mark
   A the rotation is clockwise from PQ (I) or QP (II),
   counterclockwise from EB (I) or BE (II), as coded.
4. Independently expanded EQ via F·Q=(2−ay−b²)/2
   and Q·R(F)=−g(L₁+hf₁). In swapped projection FY=QY=d,
   BF=PQ=1, the two deficits ay and ax give u=ay/b and
   ax/b, respectively, hence the 1−s and 1+s signs.
   z=F·Y=(BY²+p)/2>0 and EY²−FY²=zc²−2τY·R(F)<0
   fix the positive root. The three low scans were
   checked slot by slot, including the overwritten NA
   slot and the two four-site sets for U,Z. No forced
   unsupported third sites, missing slots or inherited
   optional interval bounds are needed. Outward integer
   divisions and roots, clipping, bounds and bisections
   preserve all legitimate parameter values.
5. Fresh GCC C++20 -O3 build, Python masks and all sixteen
   sweeps: byte-identical replay, 280,820,173 primary
   leaves, zero open. Thus the high center-mark branch
   falls, leaving 217 and 648 necessary selections; these
   have no realizability guarantee.
