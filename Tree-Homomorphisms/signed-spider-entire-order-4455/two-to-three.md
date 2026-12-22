# Exact two-length source domination of spiders with at least three distinct arm lengths

Theorem. Let H be a spider with precisely two distinct positive integer arm lengths a>b and respective multiplicities p,q. Let J be any spider with at least three distinct arm lengths. In unrestricted signed cross-power domination, H dominates J if and only if all conditions hold:
1. p,q are positive even integers (hence at least 2).
2. J has exactly alpha>=1 arms of length a, beta>=1 of length b, and exactly one arm of a third distinct length c>=1.
3. r=a+b is even, p>=q, and c<=r/2.
4. With t=alpha/p, require t<=beta/q and delta=beta−t q>=0, and 2t+delta<=1.
This completes the previously open residual-long and too-long extra-arm directions in the two-length-to-three-or-more comparison theorem.

Necessity of 1: any strict source in signed order is positive, and a nonpath positive spider has every multiplicity even, by the positive-tree symmetry characterization. Necessity of 2 and the budget in 4, before deciding which ratio is smaller, is the rare-atom theorem in [uniform-outgoing.md](uniform-outgoing.md): target cannot lack either source length (set that source-only coordinate exactly zero at the distinguished atom while target grows), and there is exactly one third arm (any two extra arms plus positive shared exponents exceed the source-bounded rare exponent budget). More explicitly, if t0=min(alpha/p,beta/q), other excess delta0≥0, the rare growth comparison gives 2t0+delta0<=1 by taking exponent of other shared length and extra c equal to 1, and exponent on minimum-ratio shared length (2−its other source count)/(its own source count). All exponents admissible ≤1. This also implies alpha<=p/2,beta<=q/2. These prior rare-atom constructions are finite PSD kernels, valid here.

## New necessity via exact local tangent certificate

Let E_H=pa+qb, E_J=alpha a+beta b+c. The block-support size test gives E_H>=E_J. Apply the +1 signed tangent certificate from [proof](../signed-tree-local-dual-4448/all-size-criterion.md), rooting both spiders at their hub. Their proper descendant types are precisely end-rooted paths of lengths 0,...,L−1 with L=max(a,b,c), so variables z_1,...,z_L represent T^j1. Input F_j=z_(j−1) with z_0=1. Write A=z_a,B=z_b,C=z_c, and k0=E_H/E_J. The tangent theorem asserts existence of a globally nonnegative real polynomial of the form
P= A^p B^q − k0 A^alpha B^beta C + k0−1 + Q(z),
where Q is a real linear combination of z_(i−1)z_j−z_(j−1)z_i. In particular Q has ordinary degree at most 2, no constant term, and satisfies the exact identity
Q(t,t^2,...,t^L)=0 for all real t
(each exchange has the same weighted degree). Write Q=z^T D z + ell·z with symmetric real D.

Since alpha,beta,p,q all positive, setting A=0 or B=0 annihilates both source and target monomials. Thus Q+k0−1 is nonnegative on both corresponding coordinate hyperplanes. The principal submatrices of D on either hyperplane are PSD. All diagonal entries of D are nonnegative, because each variable belongs to at least one of the two hyperplanes. If a variable has zero diagonal, then in any such principal PSD matrix containing the variable its entire row within that submatrix vanishes. Its linear coefficient is zero as well, by restricting the nonnegative polynomial to that variable's coordinate line.

Call an index active if its D row or linear coefficient is nonzero. Suppose a largest active index j exceeds a. In the identity Q(t,t²,...)=0 the coefficient at degree 2j is D_jj alone (all active indices <=j and no linear term has degree 2j). Thus D_jj=0. Since j is neither a nor b, its row vanishes on both principal PSD restrictions, together covering the whole row, and ell_j=0 from the coordinate line. This contradicts activity. Hence Q has no active index >a.

If a is inactive and Q nonzero, Q on the A=0 hyperplane is the same entire polynomial. Its D is PSD and any active variable has positive diagonal (zero diagonal forces zero row and linear by line restriction). The largest active index j then has D_jj>0, contradicting the highest coefficient at degree 2j in the moment-curve identity. So any nonzero Q has active index a.

At index a, the highest-degree coefficient again forces D_aa=0. In the B=0 PSD restriction its entire row vanishes except possibly index b, and ell_a=0 from the coordinate-line condition. Hence write
Q=d A B + Q_y(y), where y consists of all variables except A,
and Q_y has PSD quadratic part and no constant term. If Q=0, P is affine in C with nonzero coefficient for any fixed positive A,B, contradicting nonnegativity. Thus Q nonzero. If Q_y=0 then the curve identity forces d=0, impossible; if d=0 the PSD highest-degree argument forces Q_y=0. Thus both nonzero. Let j be the highest active index of Q_y. Its diagonal is strictly positive by PSD and the linear-coefficient line condition. Its curve polynomial has leading degree 2j with positive coefficient. The term d AB evaluates to d t^(a+b), so the moment-curve identity forces 2j=a+b and d<0. In particular r=a+b even. The distinct extra variable C must be active in Q_y, for otherwise P is affine in C with nonzero coefficient holding A,B positive. Hence c<=j=r/2.

If p<q, set A=T, B=T^(−p/q), and all other variables zero. Then source monomial 1, target monomial zero, Q_y stays bounded as B→0, and d AB=d T^(1−p/q)→−infinity since d<0. Contradiction. Therefore p>=q.

Finally suppose alpha/p>beta/q, and put g=alpha−beta p/q>0. Use A=T,B=T^(−p/q), C=ε T^g and all other variables zero. As T→+infinity source monomial stays 1; dAB stays bounded since p>=q. The target contributes −k0 ε T^(2g). The Q_y leading potential term is D_cc ε² T^(2g); its cross terms with B, diagonal B, linear terms have strictly smaller growth exponent (or bounded, as B→0). Choose ε>0 so D_cc ε²−k0 ε<0 (always possible, D_cc≥0 finite). Then P→−infinity, contradiction. Therefore alpha/p<=beta/q, so the earlier rare-atom t0 is exactly t=alpha/p and delta0=beta−tq. This proves all remaining necessities, including the budget 2t+delta<=1.

## Sufficiency

Assume the four conditions. Let f_j=T^j1 for any signed symmetric bounded T and write S=E f_a^p f_b^q=t(H,T)>=0. The earlier two-length Spider vs Path theorem ([proof](../signed-spider-classification-4428/theorem.md)) with p>=q even multiplicities and r even yields S >= A_r^(E_H/r), where A_r=<1,|T|^r1> is the absolute spectral moment, equal to M_r for even r. Consequently for b,c<=r/2, spectral probability-space moment monotonicity gives
||f_b||_2 = A_(2b)^(1/2) <= S^(b/E_H),
||f_c||_2 <= S^(c/E_H).
Write f_a^alpha f_b^beta = (f_a^p f_b^q)^t times a residual factor in absolute value |f_b|^delta; real exponents are applied only to nonnegative absolute values. Hölder, with any slack exponent assigned to the constant 1, is valid because t+delta/2+1/2<=1, and yields
|t(J,T)| <= E[(|f_a|^p |f_b|^q)^t |f_b|^delta |f_c|]
<= S^t ||f_b||_2^delta ||f_c||_2
<= S^( t+(delta b+c)/E_H ) = S^(E_J/E_H).
Zero cases follow directly by the same Hölder inequality; if delta=0 omit that factor. Since source E_H is even and S>=0, this is exactly the cross-power domination inequality. QED.

This exact theorem does not yet classify the case where source and target both use two distinct arm lengths. However it closes all previously unresolved comparisons from a two-length source to any spider with at least three distinct lengths. All necessary polynomial arguments rely on the independently audited all-size local tangent characterization. Novelty provisional; independent cold audit requested.
