# Exact terminal gains finish the one-bare upper middle band

For \(n\) distinct planar points normalize the three largest distances to \(D>1>d\), and put \(p=D^2-1,\delta=1-d^2,\sigma=D-1\). Assume an original weak minimum \(m\ge m_0=\sqrt{D^2-1/4}-\sqrt3/2\), an original diameter forest with \(h\ge4\) nontrivial components, exactly one bare component, and an original retained path of order \(R\ge8\). Cuts are original unit pairs between diameter isolates, with endpoint set \(C\). Write \(e\) for original noncut diameter isolates with exactly one unit partner, and \(\Lambda=\sum_{L\ge5}(L-4)\) over the original retained path orders of size at least five. Rare means occurring on at most \(n\) original unordered pairs.

**Theorem.** If \(p-2\sigma^2\le\delta<p\) and \(\lfloor e/2\rfloor\le\Lambda\), two distances are rare. In particular, this holds for \(n=25,26\) under the stated hypotheses, with or without actual cuts. This includes the previously untreated actual-cut upper band. It is a theorem about the weak-minimum long one-bare sector, not the unrestricted Erdős problem.

Suppose failure. The original unit identity and vacancy bound in [3282 §1][base], [1960][ledger] and [3202 §3][vacancy] give saturation: unit surplus one, \(g=q\), no original hidden leaves, selected seams or pins, every genuine switch/vacant leg/occupied arm filled, and exactly one ordinary double at each genuine vacant jump. The variables \(q,g\) count occupied jumps and cut components. These facts apply before any cutoff from the older strip and column estimates. Every nontrivial component is its literal retained path. Put \(A\) for the original active set, \(a=|A|,\ c=|C|,\ F=S\setminus(A\cup C),\ s=|F|\). Then \(j=h-q\) is the number of actual doubles, \(s=e+j\), \(n=a+c+s\). Six induced diameters give \(D<26/25\), and \(\delta<p\) gives \(D^2<2d^2<1+d^2\).

## Real upper-band exterior slots

The [fallback appendix](outside.md) supplies the original augmented scan and precise upper-band ownership: the no-hidden polygon has its actual visibility witnesses, \(XZ\) is the true one-slot terminal-leaf fallback, \(XYXY\) and vacant \(XYZ\) are impossible, and each actual occupied mixed \(XYZ\) pays at its otherwise idle original terminal-leaf column, with no pivot debit in the upper bound. The appendix includes an exact local mixed example, so the mixed case is paid rather than falsely prohibited. It does not invoke \(D+d>2\), which fails in our band.

As in [3282 §2][base], occupied strips cost at most \(c-q+q_2\), where \(q_2\) counts occupied jumps with both lists singleton. The true connected cut staircases have single steps only; a nonsingleton strip buys at most one contact per end and one per turn, hence at most \(c_J-1\), while a singleton strip may have both crossed active \(d\)-legs, costing at most \(c_J=2\). If there are no cuts, all these counts are zero. The geometry uses the actual filled arms, visible cut-partner witness and acute scan of [2678 §1][cols] / [2594 §2][scan], not a smaller numerical singleton cutoff.

Outside strips keep the real shared-slot rules of [2678 §2][cols] / [2594 §3][scan]. Ordinary doubles and cut exits occupy the slot facing away from their other true unit neighbor. A double or exit cannot combine with a single in the same column by strict opposite angular monotonicity: a single sees that other actual neighbor within \(d\) (its only unit support is \(U\)), and on the same \(U\)-unit wedge this makes its distance to the proposed \(d\)-target larger than \(d\). A genuine \(XZ\) active fallback has the same incompatibility: its actual source is unit to the leaf \(U\), ties the outward flank at \(d\) and has length \(D\) to \(U\)'s other flank at a vacancy, or one to the actual first cut on that flank at an occupied jump. The literal inside-wedge comparison again applies. An occupied mixed pair is paid only at its verified idle leaf and never competes with a single there. Thus when a column is nonempty of singles, its only debits are its own singles' slots, each capacity one.

For a column with no singles, the ordinary upper allowance is one by the original slot compatibility in [2678 §2][cols] / [2594 §3][scan] and the exact fallback ownership just stated. At a special terminal pivot or bare endpoint the only remaining issue is two opposed double/exit debits. The local opposed-slot comparison in [3285][idle] rules them out using just the real wedge, the two original flank neighbors at distance at most one, a true diameter mate within one of them, \(D<26/25,\ \delta<p,\ m\ge m_0\); its exact span and signed-angles proof is independent of whether the two sources are doubles or exits. In the latter case the actual other unit neighbor of each source is given by the original cut-exit slot in [2594 §3][scan]. Special pivots and bare ends own no active fallback (the original \(XZ\) owner is a genuine terminal leaf with a neighbor-sharing mate). This gives the coarse allowance \(1+e_U\) in every original exterior column.

## All original interior columns are empty of singles

Take a true original path of order \(L\ge5\). In the notation of [3286][circles], fully marked turns give alternating corrected projective gaps \(\alpha,\beta\), both in \((0,\pi/3)\). Set \(T=(\alpha+\beta)/2,\ C_0=\cos T,\ v=(\alpha-\beta)/2\). The exact marked three-edge identity from the local proof in [3286][circles] is
\(\cos v=C_0+(p/D^2)/(4C_0)\); it needs only an actual three-edge marked chord, not a five-edge chord. Because \(C_0>1/2,\ |v|<\pi/6,\ p<51/625\), it gives \(C_0>\sqrt3/2-(51/625)/2>4/5\).
 
For \(2\le i\le L-3\), the neighbors on the original \(A\cup C\) polygon of \(U=v_i\) are still the true parity-row sites \(P=v_{i-2},Q=v_{i+2}\): cuts insert only at component jumps, not on these two internal same-row sides. The two concentric circles of [3286][circles] have radii \(r,s_1>0\), \(r+s_1\ge D>1\), and \(p=8rs_1\sin^2 T\cos T\); assign \(r\) to the row of \(U\). The unit point on the true inward bisector has equal flank distances of square \(1-\delta_0\), with \(\delta_0=4r(1-r)\sin^2 T\). If \(r\ge1\), then \(\delta_0\le0\); otherwise \(\delta_0/p=(1-r)/(2s_1C_0)<5/8\). In either case \(\delta_0<\delta\) because the original upper-band ratio is at least \((2-\sigma)/(2+\sigma)>49/51\). Along the true unit wedge of \(U\), moving away from the bisector toward one flank strictly increases distance to the other. Hence every actual inside unit ray point is farther than \(d\) from at least one of \(P,Q\). This is impossible for an original single at \(U\), whose only unit partner is \(U\), and which cannot be an endpoint of a diameter.

No ordinary double or occupied arm exit is supported at an interior position: those assignments use only real facing terminal ends. A polygon fallback is now terminal, by the appendix, including the idle-leaf payment. Consequently every such actual interior column is empty and saves one base allowance, giving disjoint rebate \(\Lambda\). This applies also to a real order-five path with its one qualifying interior index.

## Nonempty terminal columns each save at least half their singles

Every terminal column is at a true terminal leaf, nonstar terminal pivot, bare endpoint, or pivot of a true three-site star. We prove that each genuine single there can take at most one true flank. The following neighbor witnesses are the original saturated incidences of [3283][terminal]. For a nonstar pivot or bare end \(U\), a single true diameter mate \(V\) sees both real neighbors at exactly one (same-component marked switch when present, crossed mark or filled actual arm otherwise). At a terminal leaf \(U\), the mate \(V\) sees the seam-side neighbor at \(D\) (its other genuine mate), and the ordinary-side neighbor at one (marked leg or actual arm). The two rays from \(U\) to \(V\) and to a true hypothetical two-tie single \(X\) are inside the same genuine wedge.

Every adjacent span \(z\) is less than one by the original polygon-side comparison, so \(z\le d\). If \(X\) ties this flank, its complementary sine is \(a_z=(z^2+\delta)/(2z)\). For a mate unit to the flank, the comparison sine is \(b_z=(z^2+p)/(2Dz)\), so
\[
 a_z-b_z=(\sigma z^2+D\delta-p)/(2Dz)>0 .
\]
Indeed \(m_0>\sigma\) by \(m_0(m_0+\sqrt3)=p=\sigma(\sigma+2)\), while \(D\delta-p\ge D(p-2\sigma^2)-p=-\sigma^3\) in the full upper band. At a leaf's seam mate the comparison sine is instead \(z/(2D)<a_z\). Monotonicity of the arcsine makes both signed gains strictly positive if the single ties both flanks, but their sum has to be zero since the same diameter ray is the reference for both partitions of the wedge. This excludes two flank ties.

For a true star pivot the two marked unit mates are different, and their order is reversed: each true neighbor has its farther leaf ray as its exact unit mate, as in [3283][terminal]; the other leaf is strictly nearer than one, hence within \(d\). On a flank span \(z\), let \(b_z=(z^2+p)/(2Dz)\) for the farther mate. The complementary sine for the nearer mate is at least \(b_z+\delta/(2Dz)\). Since
\[
 2\sigma z^2+2D\delta-2p-\delta
 =2\sigma(z^2+\delta)+\delta-2p
 \le 2\sigma+\delta-2p<2\sigma-p<0 ,
\]
\(a_z\) lies strictly below the midpoint of the two mate sine values. Convexity and monotonicity of arcsine on \([0,1]\) make the corresponding gain over the farther mate strictly less than half the near/far angular gap. That gap is exactly the positive angle \(\phi\) between the two genuine diameter rays, on each flank. Yet the signed gains of a two-tie single relative to the respective farther mates sum to \(+\phi\), by their reversed order in the wedge. This contradicts the two strict half-angle bounds.

It follows that any nonempty original terminal column costs at most \(\min(e_U,2)\): each actual single can take at most one flank, there are only two slots, and no other charge competes there. Relative to the coarse \(1+e_U\) allowance its rebate is \(1+e_U-\min(e_U,2)\ge e_U/2\). All original singles are at these terminal columns by the interior argument. Their integral disjoint rebate is therefore at least \(\lceil e/2\rceil\), separate from the rebate \(\Lambda\) at empty interiors.

## Final count

All pair lengths in \(F\) are at most \(d\); if \(d\) occurs it is the diameter of \(F\), so the planar diameter theorem gives \(\mu_F(d)\le s\). Combining the disjoint original strips, other exterior columns, and pairs within \(F\) gives
\[
 \mu(d)-n\le (c-q+q_2)+(a+e-\Lambda-\lceil e/2\rceil)+s-n
 \le\lfloor e/2\rfloor-\Lambda\le0 .
\]
This contradicts failure. In the finite scope, saturation gives \(a\ge R+3h-4\), \(c\ge2q\), and \(e=n-a-c-j\le n-R-4h+4-(c-q)\le6\). Since \(\Lambda\ge R-4\ge4\), the displayed premise follows. The argument does not apply to multiple bare edges without a new account for missing flags and unsaturated support.

[base]: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[cols]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[scan]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[idle]: https://github.com/blakestone-x/math/blob/a892bfb0cf3c724c46ca3aa8e731637e12d7f6a3/Erdos-132-convex-lattice/one-bare-no-cut-idle-interior-3285/theorem.md
[circles]: https://github.com/blakestone-x/math/blob/d7f1c54074d5aabaec73fad147463a7b8b6badfc/Erdos-132-convex-lattice/concentric-interior-rebate-3286/theorem.md
[terminal]: https://github.com/blakestone-x/math/blob/58d3ddcbf70e2b144b799a0eb07d67e2fb8b2ac9/Erdos-132-convex-lattice/one-bare-exact-marked-terminals-3283/theorem.md
