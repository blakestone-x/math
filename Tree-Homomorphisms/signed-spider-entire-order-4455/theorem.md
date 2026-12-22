# Complete signed homomorphism domination order on all spiders (all sizes)

Primary question: Behague–Crudele–Noel–Simbaqueba, Sidorenko-type inequalities for pairs of trees, arXiv:2305.16542v2 §8, propose the signed cross-power relation H⪰_s J iff t(H,U)^e(J)>=t(J,U)^e(H) for every bounded symmetric real measurable kernel U. The following gives a complete explicit numerical/combinatorial classification when BOTH graphs are spiders, including paths. This is not a classification for general trees or ordinary nonnegative graphons.

A spider is obtained by identifying one endpoint of each of finitely many positive-length paths (arms) at a central vertex. If there are at most two arms the result is simply a path; use its total edge count E rather than any nonunique hub representation. For every nonpath spider (at least three arms), its branching hub is unique and its positive-length multiplicity vector determines its isomorphism type. A nonpath spider is positive (all signed densities nonnegative) iff every arm-length multiplicity is even, by positive-tree symmetry. By the strict-source minimality theorem, if this fails then the spider dominates only itself. This identity convention applies to all cases below.

## Complete table

1. Source path P_E:
- If E odd, only itself.
- If E even, exactly the paths P_m with 1<=m<=E.
- No nonpath spider is dominated.

2. Source nonpath uniform spider, w arms of common length l:
- If w odd, only itself.
- If w even, exactly:
  (a) paths P_m with 1<=m<=2l;
  (b) nonpath uniform spiders of the same length l with arm count h<=w;
  (c) nonpath spiders with h>=2 arms of length l and exactly one additional arm of distinct shorter length c<l, where h<=w/2.
No other targets.

3. Source nonpath exactly two distinct arm lengths a>b, respective counts p,q:
- If either p or q odd, only itself.
- Otherwise p,q are positive even integers. Write r=a+b.

  (a) Path target P_m: precisely (r even, p>=q, m<=r), or (r odd, p=q, m=r). Positive m always.

  (b) Nonpath target with one distinct arm length: none.

  (c) Nonpath target with exactly two distinct lengths: it must have the same lengths a,b, with respective positive counts alpha,beta. Comparison holds precisely if either alpha/p=beta/q=t<=1; or r even, p>=q, t=alpha/p<beta/q, delta=beta−tq>0, and 2t+delta<=2.

  (d) Nonpath target with at least three distinct lengths: it must have exactly alpha>=1 arms of length a, beta>=1 arms of length b, and exactly one arm of third distinct length c>=1 (so exactly three distinct lengths). Comparison holds precisely if r even, p>=q, c<=r/2, t=alpha/p<=beta/q, delta=beta−tq>=0, and 2t+delta<=1.
No other targets.

4. Source nonpath with at least three distinct arm lengths: the target must be a nonpath spider with proportional multiplicity vector on exactly the same support. Write the source and target multiplicities as k d and h d with d a common primitive positive-integer vector on that support (gcd 1). Comparison holds iff k=h (identity), or k even and k>=h. No path or smaller-support nonpath target can be dominated. Nonpositive k odd therefore only identity as above.

## Proof ledger and independent checks

- Strict-source positive tree theorem and parity: [proof](../signed-order-structure-4443/theorem.md).
- All spider sources to path targets, including all parity and length cases: [proof](../signed-spider-classification-4428/theorem.md).
- Path source to all spiders; uniform nonpath source to all spiders; general rare-atom exponent condition and missing-length support obstruction: [uniform-outgoing.md](uniform-outgoing.md).
- Source with at least three distinct lengths to all spiders, including proportional primitive multiplicities: [proof](../signed-spherical-and-spider-4436/spider-large-support.md).
- Exact local polynomial dual: [proof](../signed-tree-local-dual-4448/local-dual.md).
- Exact all-size tangent reduction: [proof](../signed-tree-local-dual-4448/all-size-criterion.md).
- Two-length source to targets with at least three distinct lengths: [two-to-three.md](two-to-three.md). The new necessity uses the tangent certificate and a quadratic correction Q vanishing on moment curve z_j=u^j; vanishing of source/target on either source coordinate hyperplane forces two principal PSD restrictions. Highest active index elimination forces Q=d z_a z_b+Q_y with d<0, r even and max remaining active index r/2. Scaling the source product hyperbola excludes p<q and residual-long excess; the rare atom gives the exact final exponent budget. Holder plus even spectral moment suffices.
- Two-length source to two-length nonpath target: [two-to-two.md](two-to-two.md). Same quadratic necessity and sharp Holder bound. A target missing either source length (including every uniform nonpath target) is excluded by choosing that source-only coefficient zero at the distinguished rare atom while all target values diverge there.
- The complete fixed-edge antichain for ALL trees, not just spiders, is now separately established in [proof](../signed-tree-local-dual-4448/exact-width-and-cone.md).

All cases in the table are exhaustive by source path/nonpath and distinct-length count, and within two-length source by target path/nonpath and count. Cross-power signs always handled by nonpositive-source minimality and positive-source absolute comparison. Sufficiency arguments use genuine inequalities, not numerical checks. Negative results use explicit finite PSD or signed witnesses, or exact dual nonexistence with the finite-step witness theorem guaranteeing counterexamples. Independent internal audits passed all table cases, including the final two-support necessity and uniform rare-atom source. External priority remains provisional.
