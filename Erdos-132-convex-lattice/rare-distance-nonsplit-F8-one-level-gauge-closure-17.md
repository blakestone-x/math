# The unramified nonsplit residue-F8 metric is excluded, for any base ramification

**Conclusion.** A hypothetical 17-point Erdős–Pach #132 counterexample cannot have a dyadic completion \(K\) with residue field \(k=\mathbb F_8\) at which its metric algebra is an unramified quadratic field \(L/K\). The absolute ramification index \(e=v_K(2)\) is unrestricted. The new step below completely excludes the case where every squared color has the same valuation. The separately proved proper-threshold exclusions handle all other valuation distributions (see the final section). This is not closure of a general split residue-\(\mathbb F_{64}\) metric.

## 1. Norm residues and the geometric cover

With one common nonzero scalar relating these norm values to the physical squared distances, translate and normalize the metric coordinates \(Z_i\in L\) to be integral. Their normalized differences all have valuation zero, since the unramified relative norm doubles integer valuations and all squared colors have the same valuation. Thus the \(17\) digits \(x_i=\bar Z_i\) in \(E=\mathbb F_{64}\) are distinct, the residue conjugation is \(x\mapsto x^8\), and the hue of a pair is \(r_{ij}=N_{E/k}(x_i+x_j)=(x_i+x_j)^9\). Every hue occurs: for each \(r\in k^\times\), choose \(a\) of norm \(r\); the 16 cosets of \(a\mathbb F_4\) have constant hue \(r\) on each internal pair, since every nonzero element of \(\mathbb F_4\) has norm 1. There are exactly eight actual squared colors by the [pinned core reduction](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/rare-distance-core-exclusions.md), so exactly one hue contains two actual colors. Normalize that hue to 1 by a unit common rescaling \(Z\mapsto cZ\); the norm map of the residue field is onto. All other hues are monochromatic. No multiplicity, rare-color position, or ratio assumption on the two actual colors in hue 1 occurs in the checker.

The [ramification-independent no-full-line argument](rare-distance-nonsplit-F8-one-level-no-full-line-17.md) excludes a full affine \(\mathbb F_4\)-line in the digit support, including the doubled hue. Its other necessary geometric inputs survive in the nonsplit case with any \(e\): if two \(k\)-independent binary parallelogram directions have all three pairs of opposite physical lengths equal, their real points form a rectangle and Pythagoras reduces to zero norm polarization, a contradiction. Therefore an all-mono independent parallelogram is forbidden, and in the graph of doubled-hue edge tokens of a fixed step, two tokens forming a parallelogram with two other mono hues and independent directions must carry opposite actual colors. That graph must be bipartite. These are exactly the three tests in the [pinned forced-mono-triangle theorem](https://github.com/blakestone-x/math/blob/62fe746912a22d3951d8927a5a99a4d487a054fc/Erdos-132-convex-lattice/erdos132-f64-norm-forced-mono-triangle.md), so its independently replayable enumeration supplies an occupied monochromatic affine triple.

## 2. A finite homogeneous rank gate

Fix any prefix support \(x_1,\ldots,x_n\) of distinct sites, with \(n\ge2\). Let \(a_{ij}=x_i+x_j\). For every monochromatic hue \(r\) that occurs in the prefix, choose one pair \(i'j'\) of that hue. Consider the equations that make
\[
 \ell_{ij}(u,v)=a_{ij}^8(u_i+u_j)+a_{ij}(v_i+v_j)
\]
equal to \(\ell_{i'j'}(u,v)\) for every other pair of that hue. Their coefficient matrix \(M\) is over \(E\), in \(2n\) independent split unknowns \((u_i,v_i)\). We deliberately do **not** enforce conjugacy in this finite relaxation. Every vector of the form
\[
 u_i=A x_i+B,\qquad v_i=C x_i^8+D,\qquad A,B,C,D\in E
\]
lies in the kernel: each \(\ell_{ij}=(A+C)r_{ij}\). The four displayed parameter directions are independent because there are at least two distinct \(x_i\). In particular \(\operatorname{rank}M\le2n-4\). Call the prefix rigid when equality holds. Then *all* solutions of the homogeneous equations are of this displayed form.

This first-order gate is useful at every absolute ramification index, not just \(e=2\). Let \(U\subset L\) be the maximal unramified subfield over \(\mathbb Q_2\); it has degree six and residue field \(E\). The involution \(\sigma\) of \(L/K\) restricts on \(U\) to its Frobenius-cubed automorphism. Let \(c:E\to\mathcal O_U\) be any integral section of reduction, and choose a uniformizer \(\pi\) of \(K\). For each \(i\), \(\sigma Z_i\equiv c(x_i^8)\pmod\pi\). The baseline products
\[
 J_{ij}=(c(x_i)-c(x_j))(c(x_i^8)-c(x_j^8))
\]
for pairs of one hue are congruent modulo \(2\mathcal O_U\), since all of these products have the same residue in \(E\).

Suppose the prefix comes from an actual \(L/K\) lift and is rigid. Proceed successively for \(j=1,\ldots,e-1\), starting with \(Z_i\equiv c(x_i)\pmod{\pi^j}\); this also implies \(\sigma Z_i\equiv c(x_i^8)\pmod{\pi^j}\) because \(\sigma c(x_i)-c(x_i^8)\in 2\mathcal O_U\). Write their corrections modulo \(\pi^{j+1}\) as \(\pi^j u_i,\pi^j v_i\) (the letters \(u_i,v_i\) denote their residues). In the norm difference product, a quadratic term in these corrections has valuation at least \(2j\ge j+1\). The baseline differences across pairs of one hue vanish modulo \(\pi^{j+1}\), because \(j<e\). Equality of actual monochromatic products therefore gives \(M(u,v)=0\). Rigidity forces \(u_i=A x_i+B\). For any integral lifts \(\widetilde A,\widetilde B\), use the **actual common norm similarity**
\[
               Z_i\longmapsto (Z_i-\pi^j\widetilde B)/(1+\pi^j\widetilde A).
\]
This keeps the digits fixed, multiplies all norm values by the same unit, and forces \(Z_i\equiv c(x_i)\pmod{\pi^{j+1}}\). These transformations only change the realization of this prefix; no claim that every prefix of a realization is rigid is necessary.

At the end \(Z_i\equiv c(x_i)\) and \(\sigma Z_i\equiv c(x_i^8)\pmod{\pi^e}\); the same statements hold immediately when \(e=1\). Compute \(H_{ij}\in E\) from \(J_{ij}=c(r_{ij})+2c(H_{ij})\pmod 4\) in \(U\). The normalized norm difference product modulo \(\pi^{e+1}\) has upper digit
\[
                    \lambda H_{ij}+\ell_{ij}(u,v),\qquad
                    \lambda=\overline{2/\pi^e}\ne0 .
\]
Indeed \(4\) has valuation \(2e\ge e+1\), which is also the lower bound for the quadratic correction term at stage \(e\). Dividing all correction variables by \(\lambda\), the necessary condition is exactly the old independent-split affine mod-four system equating \(H_{ij}+\ell_{ij}\) within every monochromatic hue. Thus a prefix can be rejected if **both** the affine system is inconsistent and its coefficient rank is \(2n-4\). Inconsistent but nonrigid prefixes are never rejected by this test; their lower digits may genuinely contribute quadratic terms.

## 3. Checker and replay

Run \(\texttt{node verify_nonsplit_F8_one_level_gauge_closure_17.js}\). This is standalone, with no packages, input, or downloaded preprocessing. For the geometric cover first independently replay the [pinned forced-triangle checker](https://github.com/blakestone-x/math/blob/62fe746912a22d3951d8927a5a99a4d487a054fc/Erdos-132-convex-lattice/verify_f64_norm_forced_mono_triangle_17.js) (86,209 nodes, zero no-triangle supports). The no-full-line note also links its pinned four-point-ratio and finite-field cover verifiers.

The new file uses the finite cover, geometry tests and exact ring arithmetic from the [independent-lift scalar split F64 proof](https://github.com/blakestone-x/math/blob/62fe746912a22d3951d8927a5a99a4d487a054fc/Erdos-132-convex-lattice/erdos132-f64-norm-mod4-scalar-root-closure.md), but replaces each affine rejection with the strictly weaker **rank-gated** rejection. The auxiliary ring is \(\mathcal O_U/(4)\simeq(\mathbb Z/4)[T]/(T^6+T+1)\), justified by lifting a residue generator root by Hensel and comparing cardinalities. Here \(c\) is the polynomial-basis section with coefficients 0 or 1, not a ring map; polynomial reduction over \(\mathbb Z/4\) retains all carries. Gaussian elimination stores the homogeneous pivot rows even after a zero-left/nonzero-right affine equation occurs. Thus the coefficient rank remains exact.

The support normalizations \(x\mapsto t(x+b)^{2^j}\) with \(N(t)=1\) are symmetries of the **finite necessary conditions**. Homogeneous rank is invariant under Frobenius (which acts on entries) and under common digit multiplication (which rescales the two sets of coefficient columns by fixed units); translation leaves all step differences unchanged. Affine mod-four feasibility is invariant by the independently lifted split-coordinate transformations within the auxiliary unramified ring, as proved in the pinned scalar split note. In particular no claim is made that an arbitrary residue Frobenius lifts to the actual ramified \(K\) or \(L\), or that the auxiliary independent lift variables are conjugate. A finite rejection is invariant even where actual ramified geometries are not.

The anchor triple may be normalized to \(0,a,\omega a\), where \(\omega\) generates \(\mathbb F_4^\times\). Its nonunit hue has two possible Frobenius orbits, with representatives 14 and 15 in binary polynomial labels. Its line lies on five affine planes; the 14 outside points occupy one in common groups of at least three, yielding a seed of size at least six. Exhaust all six- through ten-point anchored plane intersections (no ten-point seed passes the residue tests). Quotient by the six anchor stabilizers. Use exact necessary pair compatibility and a greedy independent-set coloring bound on clique size for completion outside the seed plane. At every computed extension apply the geometric tests and only the rank-gated algebraic rejection. If a prefix was truly impossible, any extension would restrict to that impossible prefix. No test assumes the rank gate holds on every prefix.

| Anchor hue | Raw residue seeds | Canonical seeds | Seeds surviving rank gate | Recursive nodes | 17-site completions |
|---:|---:|---:|---:|---:|---:|
| 14 | 1479 | 286 | 286 | 346 | 0 |
| 15 | 850 | 164 | 164 | 171 | 0 |

Rigid inconsistent prefix checks (counted with occurrences, not as distinct supports) at sizes 7 through 11 were respectively 2181, 87244, 60487, 19037, 1484. Nonrigid inconsistent checks at sizes 5 through 11 were 3, 123, 3112, 5703, 2491, 475, 9; **all were allowed through the rank gate**. There were zero such checks at other sizes. The checker asserts these counters, the 517 recursion nodes and zero completions, and aborts without a conclusion on reaching its hard node bound.

## 4. Full local scope

Together with the pinned [proper thresholds with three or more old colors](https://github.com/blakestone-x/math/blob/b86a0fd725a6d480c61da44e8f0a37a5bb6e5ea7/Erdos-132-convex-lattice/rare-distance-nonsplit-F8-proper-tiers-17.md), the [two-old-color exclusion](https://github.com/blakestone-x/math/blob/19bc81c373556f41b24755d0485c7919fa7cb515/Erdos-132-convex-lattice/rare-distance-nonsplit-F8-two-old-colors-17.md), and the [deeper diameter-only exclusion](https://github.com/blakestone-x/math/blob/faf411656f66ab434001498df06774c236284c67/Erdos-132-convex-lattice/rare-distance-nonsplit-F8-diameter-only-deeper-17.md), there is no unramified nonsplit metric over a residue-\(\mathbb F_8\) dyadic base, with either several occupied valuations or the one occupied valuation handled here. This replaces the earlier e=1-only bridge in the local nonsplit case; that bridge remains a separate shorter argument where it applies. Combined with the [split F8 local theorem](https://github.com/blakestone-x/math/blob/0585f5e17b9a57c60d88132e01765327588168c4/Erdos-132-convex-lattice/rare-distance-split-F8-closure-17.md) and the global finite-unramified metric reduction, the residue degree of a dyadic place of a counterexample field cannot be three. The scope statement is about the squared-distance ratio field. It does not exclude the general split residue-\(\mathbb F_{64}\) case.
