# Cold mathematical PASS: maximum cycle connectivity at larger failure scales

Exact 4968-byte manuscript SHA256 54634436ea62cc7cb51abf6e2efac0cd1674c6fa8ba36f648cebe5a1aec6fc97. Independent PASS all finite bracket and stated asymptotic consequences.

Fix 1≤k≤n−1, m=floor(n/(k+1))≥1, M=ceil(n/(k+1)). Consecutive groups of size≤k+1, independently all-open/closed, are source k-independent because separated sets cannot both meet one group. All M open probability p^M gives lower bound. Independent augmentation reduces all source open-marginal≤p models to equality, retaining joint independence at separation.

For upper choose m indices spaced k+1, wrap spacing n−(m−1)(k+1)≥k+1. This gives mutual independence (definition applied to one and rest inductively). Translate selected index set by independent uniform residue. Each translate's all-open probability p^m; a configuration with no closure always passes, with exactly one closure passes fraction (n−m)/n of translates. Hence p^m≥(1−m/n) P(connected), using graph connected iff at most one closure. No stationarity assumption, no mixing translated model that could break dependence. m/n≤1/2 since k≥1, denominator positive. Endpoint p=0 or1 equations valid.

Divide by p^m for p>0: sandwich p^{M−m}≤F/p^m≤1/(1−m/n). Since M−m≤1, when k→∞ and p→1 this forces ratio 1 even if p^m vanishes arbitrarily rapidly. Nondegenerate scale for k=o(n), k→∞ is a=nq/(k+1), finite a implies q→0 and m log p=−a+o(1); a→∞ implies p^m≤exp(−mq)→0 without p→1. Fixed k and fixed 0<p<1 gives log F=m log p+O(1), divide by n. These are stronger far-scale max results consistent with previously audited bounded-c formula and sublinear lower window. Source finite Problem11.22 remains open; exact bracket is not claimed exact equality. Provisional priority only.
