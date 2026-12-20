# Three upgrades for odd fixed-length fence returns

## Setting and statement

Assume a strictly convex planar oval that is \(C^2\) in positively oriented unit-speed arclength (curvature is allowed to vanish), of period \(P\), with a continuous degree-one global proper fixed-length chord successor as in [4072](../c2-quarter-rotation-fence-rigidity-4072/theorem.md) and [4091](../odd-return-finite-contact-order-4091/theorem.md). At every return \(f^m(s_*)=s_*+pP\) with \(m\) odd, either the return equation holds everywhere, or the return has finite order \(r\) and
\[
r\le 1+2^{n+1}[n+(n-1)(24m+3)]^n,\quad n=2m+1.
\]
This is a bound independent of the wall, winding, and distance from degeneracies. It is not sharp. Further, if the cyclic turn word has a reflection symmetry (can be rotated into a palindrome), any isolated return has even order, hence the signed return defect has the same strict sign on both sides. The general exact-five disk claim is not used here; see the [correction to 3966](../global-exact-five-fence-rigidity-3966/CORRECTION.md). None of this proves existence of a global successor, excludes all isolated unequal five-returns, or proves the arbitrary-share fence comparison.

## Bound via a polynomial trajectory

Use the analytic reference system and defect comparison of 4091. Its state rates are \(a_i=(b_i,x_i)=T_{u_{i-1}}\cdots T_{u_0}a_0\) with \(a_0=(b_0,1)\) on the positive eigenline of \(M=T_{u_{m-1}}\cdots T_{u_0}\), eigenvalue \(\lambda>0\), and \(u_i' = b_{i+1}-b_i\). Therefore the arclength defect \(Q_Z\) of the analytic reference has \(Q_Z'=\lambda-1\). At a marked return the actual rates determine this eigenline (and its second coordinate is nonzero). The comparison 4091 transfers any first nonzero Taylor term of \(Q_Z\) to the actual defect, and transfers local exactness; global exactness then follows from the same isolated-or-open argument in 4091. The reduced turn field determines \(\lambda\), so if it vanishes at the marked state then its solution is constant by uniqueness, \(\lambda=1\), and the return is exact. An isolated return is therefore a nonsingular point of the reduced field.

Treat \(L,\pi\) as fixed coefficients. Use \(n=2m+1\) variables \(z_i=\pi-u_i,\ t_i=\tan(u_i/2),\lambda\). Put
\[
h_i=2t_i z_i^2,\quad a_i=2Lz_i,\quad d_i=L[z_i(1+t_i^2)-2t_i].
\]
Then \(A_i=a_i/h_i,D_i=d_i/h_i,C_i=(a_i-d_i)/h_i\). Each transfer
\(T_i=[-C_i/D_i,1/D_i;D_i-C_i^2/D_i,C_i/D_i]\)
uses common denominator \(h_i d_i\), with numerator and denominator degrees at most 6. Write \(M=\mathcal P/H\) with product denominator \(H\), so \(\deg \mathcal P,\deg H\le6m\). Use one rational eigenline chart \(b_0=N/B\), given by either \(\mathcal P_{12}/(\lambda H-\mathcal P_{11})\) or \((\lambda H-\mathcal P_{22})/\mathcal P_{21}\). The two denominators cannot both vanish at the marked point: the first column of \(M-\lambda I\) would then vanish, making the simple eigenspace the span of \((1,0)\) instead of containing \((b_0,1)\). Both degrees are at most \(6m+1\) in the chosen chart. The proper range gives \(h_i,d_i\ne0\).

Propagating rates and padding partial products to denominator \(H\) puts all \(b_i\) over \(BH\) with numerator degree at most \(12m+1\). The rates \(z_i'=-(b_{i+1}-b_i)\), \(t_i'=(1+t_i^2)(b_{i+1}-b_i)/2\) are over \(BH\) with numerator degrees at most \(12m+3\). The derivative of \(\operatorname{tr}M=\operatorname{tr}\mathcal P/H\) therefore has numerator degree at most \(24m+2\) over \(BH^3\): differentiating the rational trace in any coordinate has numerator degree at most \(12m-1\), and one then multiplies by a coordinate rate. From \(\lambda^2-(\operatorname{tr}M)\lambda-1=0\),
\[
\lambda'=\lambda(\operatorname{tr}M)'/(2\lambda-\operatorname{tr}M).
\]
Its numerator has degree at most \(24m+3\) over \(BH^2J\), with \(J=2\lambda H-\operatorname{tr}\mathcal P\) of degree at most \(6m+1\). The multiplier \(BH^2J\) is nonzero at the marked point, since \(\lambda\) is simple. Clearing denominators gives a polynomial field of degree at most \(q=24m+4\), including the other rates whose numerators are multiplied by \(HJ\). The local reparametrization has nonzero derivative and preserves multiplicities.

Complexify the field and apply [Binyamini, Corollary 1](https://arxiv.org/abs/1406.1858) at the nonsingular marked point to the polynomial \((\lambda-1)(1+z_0)^{n-1}\) of degree \(d=n>n-1\). The extra factor is nonzero there, and in the isolated case the germ does not vanish identically. The bound for its multiplicity is \(2^{n+1}[d+(n-1)(q-1)]^n\); integrating \(Q_Z'\) adds one to get the claimed return order. At \(m=5\) this is \(1+2^{12}1241^{11}\). Alternatively the polynomial derivative ideals stabilize in the ring localized at the explicit denominators, giving a finite exactness test by ideal membership. The general multiplicity method is established prior art; the fixed-degree fence reduction is the new step.

## Palindromic returns have even contact order

For odd \(m\), cyclic reflection symmetry of a word lets us relabel its basepoint so \(u_i^*=u_{m-1-i}^*\): the relevant congruence on shifts has the unique solution because 2 is invertible modulo \(m\). Conjugation of \(f^m\) by an increasing \(C^1\) diffeomorphism with positive derivative preserves leading order and sign of a finite return defect, so this relabeling is harmless. Normalize analytic reference speed symmetrically instead, multiplying its field by \(2/(1+\lambda)\); hence \(x_0+x_m=2\). Its defect derivative is \(2(\lambda-1)/(1+\lambda)\). Reverse the rate chain \(a_i\mapsto a_{m-i}\) while reversing the turn order. Each \(T_u\) is an involution, so the reversed chain is valid, with positive eigenvalue \(1/\lambda\); normalization is unchanged. In normal-angle coordinates the reversed local trajectory is \(\widetilde\theta_i(t)=\theta_0^*+\theta_m^*-\theta_{m-i}(-t)\), with rates reversed as above. Absolute arclength positions do not affect the reference field; one may reverse rates implicitly or reflect each arclength coordinate with its own constant \(s_i^*+s_{m-i}^*\). The marked angle data are fixed by the reflection and uniqueness gives \(\lambda(t)=1/\lambda(-t)\). The defect derivative is therefore odd, and the reference defect starting at zero is even. Multiplying reference speed by an analytic positive scalar preserves its contact order and leading sign, and 4091 transfers both to the true wall. Even order says no crossing of the return displacement; it does not forbid an isolated point.

## Verification and scope

The half-angle polynomialization, the reversal argument, and the two local five-return types were independently checked. The briefly claimed exact-five C² consequence relied on an incorrect singleton-index use in the older global argument and is withdrawn; see the linked correction. The multiplicity bound and palindrome parity do not depend on that argument. See also the [independent near-equal classification](near-equal-five.md). No external review claimed.
