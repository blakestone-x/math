# Complete PSD-operator signed cross-power domination order on spiders

Use the same notion of spider and notation as the complete unrestricted signed table [signed spider table](theorem.md), but test the universal cross-power inequality only on bounded real symmetric kernels whose integral operator is positive semidefinite. The entire classification is obtained from that signed table by exactly these changes:

1. Path source P_E dominates precisely all path targets P_m with m<=E, for EVERY E (including odd), and no nonpath target.
2. Uniform nonpath source: table unchanged (odd arm count only identity; even count w dominates paths m<=2l, same-length uniform nonpath with count<=w, and mixed nonpath with h copies of l and one shorter c<l, 2<=h<=w/2).
3. Two-length nonpath source with lengths a>b, counts p,q: if either count odd, only identity. Otherwise:
   (a) path targets exactly those with p>=q and m<=r=a+b, with NO parity restriction on r.
   (b) no uniform nonpath target.
   (c) nonpath two-length target must use same lengths a,b with counts alpha,beta. Comparison iff proportional alpha/p=beta/q=t<=1, OR p>=q, t=alpha/p<beta/q, delta=beta−tq>0 and 2t+delta<=2. NO parity restriction on r.
   (d) nonpath target with at least three distinct lengths: exactly alpha>=1 arms a,beta>=1 arms b, and one additional c distinct; p>=q,c<=r/2,t=alpha/p<=beta/q,delta=beta−tq>=0,2t+delta<=1. NO parity restriction on r.
4. At least three distinct lengths source: table unchanged (only proportional multiplicity vectors on same support, primitive scalars k,h; k=h or k even and k>=h).

## Proof of positivity and universal power sign gate

The all-parity PSD minimality/tensor-square theorem [all-parity PSD theorem](../PSD-complete-fixed-order-cone-4454/all-parity-order.md) ensures any strict source PSD-positive, and reduces power comparison to the absolute normalized inequality. The complete PSD-positive-tree classification [PSD positivity theorem](../PSD-complete-fixed-order-cone-4454/positivity.md) then gives all nonpath spider positivity exactly when every arm multiplicity is even: a nonpath spider cannot have the odd-edge equal-half symmetry, because reflection across a centroid edge would require two corresponding branch vertices whereas there is exactly one vertex of degree>=3. Its even-edge paired centroid condition is equivalent to even multiplicities at its unique hub. (Equivalently a negative rare-atom construction works whenever any multiplicity odd.) Paths of every E are PSD-positive by spectral moments. Thus all nonpath parity/identity gates in the unrestricted signed table remain exact.

## Path, uniform and larger-support cases

Every PSD path density equals a nonnegative spectral moment A_E=M_E; normalized L^p moment monotonicity gives all m<=E, and size block gives necessity. The prior path-source nonpath-target rare-atom counterexample uses a fixed PSD spectral law and divergent target, so remains valid for every E by the tensor-square absolute argument.

Uniform even-multiplicity source: sufficiency inequalities are unchanged and all negative cases in the prior uniform proof use finite PSD hosts (rare atoms, one-support spectral construction, rank-one high eigenvalue for longer paths). For odd count only identity by gate. Thus same exact table.

At least three distinct length source: all negative cases with positive source in the prior large-support proof use finite PSD spectral Gram hosts, and sufficiency Jensen/Hölder unchanged. Nonpositive cases only identity by gate. Thus same exact table.

Two-length p,q even toward path: prior one-support m>r and four-atom p<q counterexamples both use PSD spectral laws, regardless of r parity. Conversely for PSD spectrum, M_r=A_r>=0 even if r odd. The prior Holder bound for p>=q,
S=t(H)>=M_r^p/M_(2b)^((p−q)/2)>=M_r^(E_H/r),
therefore works for all r and implies domination of every m<=r. No other path targets.

## Two-length nonpath cases: exact modified quadratic necessity

The prior rare-atom tests and support restrictions use PSD kernels, so all same-support and extra-arm necessary conditions remain unchanged. It remains to modify the new tangent argument in the signed two-to-two and two-to-three notes to PSD. By the all-parity PSD tangent criterion, if domination holds the +1 tangent polynomial must be globally nonnegative:
P=A^p B^q−k0 A^alpha B^beta [C if extra arm present]+k0−1+Q(z),
where A=z_a,B=z_b,C=z_c, z_j represents T^j1, F_j=z_(j−1), z_0=1, and Q is a linear combination of antisymmetric exchanges minus a PSD trace multiplier tr(M B(z)). It is an ordinary quadratic-plus-linear form with no constant term. On the positive moment curve z_j=u^j, u>=0, exchanges vanish, while B_ij=u^(i+j−1)=u v_i v_j with v_i=u^(i−1). Thus B(u) PSD and Q(u,u²,...,u^L)<=0. This replaces the exact zero identity in the unrestricted signed proof.

On the slices A=0 or B=0, source and target monomials vanish, so Q+k0−1 is nonnegative. Both principal quadratic restrictions are PSD. Write Q=z^T D z+ell·z. All D diagonals nonnegative, zero diagonal forces column/row zero within either restricted PSD matrix containing it, and ell of zero-diagonal variable vanishes by its coordinate-line test. Largest active index j>a impossible: on the positive moment curve, any D_jj>0 would be strictly positive unique coefficient at top degree 2j, contradicting Q<=0 at large positive u. Hence D_jj=0; both restricted matrices then kill the full row (j outside a,b), and ell_j=0. Similarly D_aa=0 because index a is now maximal; on B=0 the a row can only have a cross with b, and ell_a=0. Thus Q=d AB+Q_y(y), where y denotes all variables except A and Q_y has PSD quadratic part. This conclusion also includes the possibility that a is inactive (d=0).

For a nonproportional two-length target Q=0 is impossible by the source-product-constant hyperbola, exactly as before; for any extra-arm target Q=0 impossible by free linear dependence on C. In either case d must be strictly negative. Indeed if Q_y is nonzero its largest active index j has positive diagonal by PSD and line condition; on positive curve its unique leading coefficient at degree 2j is positive. To have Q<=0 for large u, the term d u^r must have d<0 and r>=2j. If Q_y=0, Q=dAB nonzero and Q<=0 on positive curve directly forces d<0. For extra-arm target C must be active in Q_y (otherwise free affine negative coefficient), so c<=j<=r/2. Unlike the unrestricted identity, the inequality on curve allows r>2j, hence NO parity requirement on r.

Use A=T, B=T^(−p/q), other variables zero, to see p<q impossible because dAB→−infinity while source fixed, Q_y bounded, target contribution either zero (extra-arm) or nonpositive (two-length). Thus p>=q. If alpha/p>beta/q, then for two-length target that same curve makes target contribution tend to −infinity while dAB bounded. For extra-arm target put g=alpha−beta p/q>0 and C=ε T^g; negative target term −k0 ε T^(2g) dominates Q_y potential leading D_cc ε² T^(2g) by choosing small positive ε, and every other quadratic or linear term has lower order, contradiction. Thus residual-long excess impossible in either case. The previous rare-atom budget then supplies exactly 2t+delta<=2 (two-length) or <=1 (one extra). These are all necessities, with proportional two-length case requiring only size t<=1.

For sufficiency, PSD spectral moment bound S>=A_r^(E_H/r) for p>=q works for every parity r. Since b<=r/2 and in extra-arm case also c<=r/2, Holder gives exactly the previous bounds S^t ||f_b||_2^delta [||f_c||_2 if extra] <= S^(E_J/E_H) under the respective budgets. Proportional case Jensen requires no r parity or p>=q. This completes every PSD spider comparison. QED.

Scope. This is exact for the PSD operator host restriction, not for entrywise nonnegative graphons. Independent internal cold audit passed all PSD tangent modifications and reused signed dependencies. External peer review remains outstanding.
