# Exact two-length source domination of two-length nonpath spiders

Let H have precisely two distinct positive arm lengths a>b with multiplicities p,q. Let J be a nonpath spider with precisely two distinct arm lengths. In unrestricted signed cross-power order, H dominates J iff either H≅J, or all of the following hold:
* p,q are positive even integers.
* J's two distinct lengths are also a,b, with positive multiplicities alpha,beta.
* Either alpha/p=beta/q=t<=1; or, writing r=a+b, one has r even, p>=q, t=alpha/p<beta/q, delta=beta−tq>0, and 2t+delta<=2.

The identity case is included separately to cover nonpositive H. The target is assumed nonpath: with only two arms use the previously exact path-target classification instead.

Proof. The nonpositive-source minimality theorem excludes strict comparison unless p,q even. A target lacking either source length cannot be dominated: use the prior rare distinguished spectral atom (uniform-outgoing note), set the corresponding source-only coefficient exactly zero and every target arm coefficient fixed positive (exponent s_i=1). The source product vanishes at the distinguished atom and remains bounded elsewhere; the target has ≥3 arms, so its density diverges. Thus J must use exactly the same two lengths.

In the proportional case t=alpha/p=beta/q, the size constraint H≥J gives t<=1. Hölder/Jensen on |f_a|^p |f_b|^q gives the desired normalized comparison directly (|t(J)|<=t(H)^t), including signed target parities. No restriction on r or ordering p,q is needed.

Now assume nonproportional. The exact local tangent certificate from [proof](../signed-tree-local-dual-4448/all-size-criterion.md) rooted at both hubs gives a globally nonnegative polynomial
P=A^p B^q − k0 A^alpha B^beta + k0−1 + Q(z),
where A=z_a,B=z_b,k0=E_H/E_J>=1, variables z_j for j=1,...,a represent T^j1, and Q is a linear combination of symmetry exchanges z_(i−1)z_j−z_(j−1)z_i (z_0=1). It has ordinary degree≤2, no constant, and vanishes on the moment curve z_j=u^j.

If Q=0, set A=T,B=T^(−p/q), so source monomial 1, and target monomial equals T^(alpha−beta p/q), whose exponent is nonzero by nonproportionality. Take T→infinity or T→0 as appropriate; contradiction. Hence Q nonzero.

Exactly the quadratic argument in [two-to-three.md](two-to-three.md) applies, since on A=0 or B=0 both source and target vanish. It uses only this vanishing and Q's curve identity: both principal restrictions of the quadratic part PSD; largest active variable >a impossible; at a the diagonal and linear coefficient vanish and the only possible quadratic row entry is at b; Q=d AB+Q_y(y) with PSD quadratic part on y=(z_j)_(j≠a), and nonzero Q_y. Comparing leading degree of Q_y on the moment curve to d u^(a+b) gives r even, d<0. This argument is repeated in full in the cited note and is independent of whether the target has a third variable.

Take A=T,B=T^(−p/q) and every other z zero, T→+infinity. Source monomial 1; target contribution is nonpositive because A,B positive. Q_y is bounded since B→0 and other coordinates zero. If p<q then dAB→−infinity, contradiction. Hence p>=q. If alpha/p>beta/q then target term itself tends to −infinity, while dAB bounded because p>=q, again contradiction. Thus nonproportionality forces t=alpha/p<beta/q and delta=beta−tq>0. The previously established rare-atom exponent test gives 2t+delta<=2 by taking s_b=1, s_a=(2−q)/p≤1; source exponent sum 2, target sum 2t+delta, so any strict excess would diverge. Necessity proved.

For sufficiency of nonproportional case, let S=t(H,T)>=0 for an arbitrary signed self-adjoint bounded T. The two-length spider-vs-path classification under r even, p>=q gives S>=A_r^(E_H/r). As b<r/2, ||f_b||_2<=S^(b/E_H). Holder with slack constant (valid since t+delta/2<=1) gives
|t(J,T)|<= E[(|f_a|^p |f_b|^q)^t |f_b|^delta]
<= S^t ||f_b||_2^delta
<= S^(t+delta b/E_H)=S^(E_J/E_H).
This is exactly signed domination since E_H even. Zero cases by same inequality. QED.

Together with the path/uniform outgoing classification, large-support proportional order and the new two-to-three-or-more theorem, this settles the ENTIRE signed spider-to-spider order. A complete case ledger is saved separately. Independent internal cold audit passed.
