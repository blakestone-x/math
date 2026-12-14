# Sharp eventual circular breadth-eight insertion threshold
Let circular breadth be the minimum, over distinct entries, of shortest cyclic position distance plus absolute value difference. Inserting a new maximum does not decrease any old–old distance. Only the six largest old entries v_i=m−i, 0≤i≤5, can form a new pair of breadth ≤7, precisely when their child cyclic position distance to m+1 is ≤6−i. Equivalently the old gap midpoint is within 6−i−1/2 of v_i, because inserting the maximum adds half an edge to each of the two old midpoint paths. Thus at most twice 6−i old gaps are forbidden by v_i, guaranteeing a safe insertion whenever m≥43.

At m=42 the actual permutation
42,29,18,36,8,23,14,32,4,39,10,25,16,35,6,21,28,41,11,1,17,24,31,7,38,20,13,27,34,3,40,9,22,15,30,37,5,19,26,33,12,2
has breadth eight, and all 42 possible children have breadth at most seven. Its six top sites occur in the cyclic order i=(0,3,1,4,2,5) at zero-based positions (0,9,17,24,30,35), with consecutive spacings (9,8,7,6,5,7) equal to the neighboring integer-radius sums. Hence the footprints exactly tile the 42 old gaps. The accompanying short Python script checks the actual permutation and all inserted children directly, independently of the tiling argument. Therefore 43 is the least eventual universal guarantee. No claim is made about actual greedy choices or the canonical OEIS rows.

This concerns insertion into an arbitrary circular parent, not the existence of linear prolific permutations of each size in [Bevan, Homberger, and Tenner](https://arxiv.org/abs/1608.06931v3), and it does not resolve the maximization rule of [OEIS A371822](https://oeis.org/A371822).

Reproduce the finite witness with `python3 -IB verify.py` (assertions enabled).
