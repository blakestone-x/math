# Verification

Primary source [Adiprasito–Korshunov arXiv:2612.48811v1](https://arxiv.org/abs/2612.48811), Theorem 1.1 rational growth; geometric lattice companion, distinct from toric K-theory. [Earlier exact planar all-parameter and standard simplex join theorem](https://github.com/blakestone-x/math/tree/900ac6752b0cd61b6fd4eb1384ada3155bb86a19/Geometry/Kelvin-Adiprasito-Korshunov-Lattice-Pyramidal-Growth-Exact-Unbounded-Simplex-Dilation-20261231/Exact-All-N-Prime-Factor-and-Planar-Area-Gap-Two) is explicitly credited and supplies sharp worst-case attainment. The local cap proof uses integer normalized volume and standard horizon support, lower bound lifts projected exposed ridge facets only while origin exposed, upper uses the actual lattice points with quotient opposite and all other facets constrained by the target. No illegal claim that arbitrary projection preserves elementary attachments.

Two independent nonauthor mathematical reviews: FULL PASS for local classification, both universal bounds, sharpness in every dimension and every N, and both explicit three-dimensional odd examples. Both reviewers independently reconstructed the supporting-facet argument, including the prime case and arbitrary ridge components, and independently enumerated exact BigInt facets of both odd examples.

Author and independent cold reviewer actual unchanged exact BigInt checker `node check_upper.js`:
845 instances (d3:400,d4:445), 765 with multiple positive ridge coefficients, 1,690 unimodular cap determinants, 3,825 original facets, 2,284 upper attachments / 13,889 current full facets, 251 prime cases; all passed.

Author and independent cold reviewer actual unchanged exact BigInt checker `node check_odd_examples.js`:
- N=3,k=3, six legal attachments, current facet counts 4,6,7,8,8,7.
- N=5,k=4, seven legal attachments, current facet counts 4,6,7,8,9,8,7.
Both initial cap visibility and determinants, apex membership as sums of k vertices, all facet visibility counts and final endpoint passed.

Two further independent implementations of exact supporting-plane enumeration reproduced all thirteen odd-example attachments. One explicitly enumerated 35 distinct target vertex sums at N=3 and 70 at N=5. The unique positive excesses in primitive integer support inequalities were respectively 2,1,1,1,3,6 and 3,2,2,1,4,2,4. The attached independent checks are additional reproducibility, not evidence from a different theorem. No external acceptance or formal Lean compilation claim. No exact universal individual odd threshold, no larger-gap classification.
