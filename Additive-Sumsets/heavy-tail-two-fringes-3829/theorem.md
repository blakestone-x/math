# Rare large fringes in random iterated sumsets

19 December 2026 UTC. Independent cold audit. This gives the tail of the limiting law, not an asymptotic uniform in the sampling bound and tail parameter. It also gives moment convergence for the **actual** holes in supercritical sumsets, not merely for the gaps in their eventual semigroups.

Fix \(k\ge4\), \(d=k-1\), \(m=k-2=d-1\), \(t=q^{1/m}\), and let \(A\) be a uniform \(k\)-subset of \([q]\). Use the primitive normalized set \(B=\{0,p_1,\ldots,p_d\}\), span \(b=p_d\), and two semigroup gap counts of [3823](../supercritical-joint-sumset-fringes-3823/theorem.md). Let \((J_-,J_+)\) be the limit of these two counts divided by \(qt\). Write \(V=X/G\) with the distribution in 3823, and \(T\) for its integral reflection map.

## Tail constants and shared extremes

For a realized \(v=V\), define \(v^+=(v_d-v_{d-1},\ldots,v_d-v_1,v_d)\), \(c=\|v\|^{1/m}\), and the two affine simplices
\[
 S_-=\{y\ge0:v\cdot y=1\},\qquad
 S_+=T^{-1}\{y\ge0:v^+\cdot y=1\}.
\]
They can be translated to full-dimensional simplices in \(v^\perp\), since the second affine plane has height \(-1\) for \(v\). For a unit vector \(\omega\in v^\perp\), let \(w_\pm(\omega)\) be their widths and \(B_\pm(\omega)=c/(2w_\pm(\omega))\). Let \(\mathcal H_v\) be any measurable hemisphere choosing one vector from each opposite pair up to a null set, and use ordinary spherical area, not probability measure. For each \(\alpha,\beta\ge0\) not both zero,
\[
 \lim_{R\to\infty} R^m\mathbb P(\alpha J_-+\beta J_+>R)
 =\mathbb E_V\left[\frac1{m\zeta(m)}
     \int_{\mathcal H_V}(\alpha B_-+\beta B_+)^m\,d\omega\right].
\]
For any \(a_-,a_+>0\), the formula for the event \(J_->a_-R,\ J_+>a_+R\) has integrand \(\min(B_-/a_-,B_+/a_+)^m\). All these constants are finite and positive. Each individual fringe has the explicit marginal coefficient
\[
 \lim_{R\to\infty}R^m\mathbb P(J_\pm>R)
 =\frac{d(d+1)\zeta(2d)}{2^{2d}(2d+1)\zeta(d-1)\zeta(d)}.
\]
In particular the probability that both exceed \(R\) is of the same order as a marginal exceedance. The two tails neither factor as independent tails nor coincide perfectly: the joint coefficient for thresholds \((1,1)\) is strictly below the common marginal coefficient.

### Proof at fixed direction and scale of \(v\)

On \(v^\perp\) let \(M\) be a Haar covolume-one lattice and \(K=cM\), as in 3823. The upper torus originally uses \(TK\), but the linear map \(T^{-1}\) is an isomorphism to \(v^\perp/K\) and transports Haar probability measures exactly. Thus both deficit profiles are the uncovered fractions of the **same** torus by the images of \(uS_\pm\) (translated to \(v^\perp\)). Integrating over \(u\ge0\) gives \(J_\pm\).

We use the fixed-dimension cusp coordinates of [Strömbergsson, §2](https://arxiv.org/pdf/1104.0108). In the large-\(a_1\) region, write \(a=a_1\), with long layer direction \(\omega\), shear parameter in a unit \((m-1)\)-cube, and normalized transverse lattice \(\widetilde M\) distributed with Haar probability in dimension \(m-1\). From (2.12)–(2.14) the Haar density there is
\[
 \zeta(m)^{-1} a^{-m-1}\,da\,d\omega\,d(\text{shear})\,d\mu_{m-1}(\widetilde M).
\]
Lemma 5 allows replacement of the portion \(a>A\) of his reduced fundamental region by this product region with error \(O(A^{-2m})\) when \(m\ge3\), and no error in dimension two for \(A>1\). Its layers in \(K\) have spacing \(s=ca\); the lattice on each layer has covering radius \(r=c a^{-1/(m-1)}\rho(\widetilde M)\). The following estimate holds for every shear, not merely almost surely.

Translate either simplex \(S\) to contain an origin-centered ball of radius \(r_0>0\). Its projection onto \(\mathbb R\omega\) is an interval of width \(w\). The projection of the covering image of \(uS\) to the circle of circumference \(s\) gives the upper bound \(\min(1,uw/s)\) on the torus covered fraction. For the lower bound, if \(u\ge r/r_0\), convexity gives
\[
 (u-r/r_0)S+r\mathbb B\subset uS
\]
for the ambient unit ball \(\mathbb B\). Each perpendicular slice through an allowed projected coordinate of \((u-r/r_0)S\) therefore contains an \((m-1)\)-ball of radius \(r\) in \(uS\). It fills its transverse torus regardless of shear. Hence the covered fraction is at least \(\min(1,(u-r/r_0)_+w/s)\). Integrating the two complementary fractions yields
\[
 \frac{ca}{2w_\pm}\le J_\pm
 \le\frac{ca}{2w_\pm}+\frac{r}{r_{0,\pm}}.
\]

In the reduced fundamental region \(\rho(M)\ll_m a_1\), since (2.6)–(2.7) bound the lengths of its reduced basis rows by \(O_m(a_1)\). Orthant rounding as in 3823 bounds the support height of each missing-fraction profile by \(\rho(K)\sum v_i\) or \(\rho(TK)\sum v_i^+\). Therefore all the tail events under consideration require \(a_1\ge \kappa_v R\) for some \(\kappa_v>0\), which may be decreased if needed. Apply the cusp replacement with this cutoff, and substitute \(a=Rz\). For fixed \(z,\omega,\widetilde M\), the transverse error divided by \(R\) tends to zero. The weighted-sum indicator becomes \(z(\alpha B_-+\beta B_+)>1\), and the joint indicator becomes \(z\min(B_-/a_-,B_+/a_+)>1\). The boundary of either inequality is null in \(dz\). The density after multiplication by \(R^m\) is integrable on \(z\ge\kappa_v\); choose the cutoff smaller if necessary so that the limiting indicator is zero below it, using the positive minimum widths of the fixed simplices. Dominated convergence and integration of \(z^{-m-1}\) give the formulas conditional on \(V=v\).

The orthant support bound is in fact uniform up to a constant depending only on \(d\): all \(v_i,v_i^+\le1\), \(T\) has fixed bounded operator norm, and \(c\) is bounded. Thus \(J_\pm\ll_d\rho(M)\) uniformly in \(v\). The same reduced-basis bound and Strömbergsson's (2.8) give \(\mathbb P(\rho(M)>x)\ll_m x^{-m}\). This dominates the scaled conditional probabilities uniformly and proves the mixture claim. Positivity follows from the strictly positive fixed-v rates.

### Evaluate the marginal

The simplex \(S_-\) has vertices \(e_i/v_i\). The affine map from the standard \(m\)-simplex has Jacobian \(\|v\|/\prod_i v_i\): its derivative has columns \(e_i/v_i-e_d/v_d\) for \(i<d\), whose Gram determinant gives that Jacobian. The polar of the difference body of the standard simplex has volume \(m+1\): it is \(\{\max(0,y_i)-\min(0,y_i)\le1\}\), and can be partitioned up to null sets according to whether the minimum is zero or one of the \(m\) coordinates. Each piece has volume one (for a specified negative minimum integrate it over \([-1,0]\) and let each other coordinate range over the unit interval above it). The corresponding polar for \(S_-\) therefore has volume \(d\prod_i v_i/\|v\|\), and its radial function is \(1/w_-\). Integrating its volume in polar coordinates gives the conditional marginal coefficient \(d\prod_i v_i/(2^d\zeta(d-1))\).

In 3823, \(X_d\) is Beta\((d,2)\), and conditional on \(X_d\) the other coordinates divided by \(X_d\) are the ordered values of \(d-1\) independent uniform variables. Therefore
\[
 \mathbb E\prod_i V_i
 =\frac{d+1}{2^d(2d+1)}\frac{\zeta(2d)}{\zeta(d)}.
\]
The upper-end result follows by reflection symmetry of the uniform samples. For strict comparison with the joint coefficient, take the direction of the projection of \(e_1\) to \(v^\perp\). Up to a common normalization, the two widths are \(1/v_1\) and \(1/(v_d-v_1)\) by the vertex formula and \(T^2=I\). Subtracting a multiple of \(v\) from the functional does not change a width on either affine plane. They differ on the open set \(v_1<v_d/2\), and then also on an open set of directions. The integrand minimum is strictly below at least one marginal there; symmetry makes the marginal integrals equal. This proves the strict joint inequality.

## Moment threshold for permanent and actual holes

Let \(Z_q\) be the pair of permanent semigroup gap counts divided by \(qt\). Let \(Y_{q,h}\) be the pair of actual counts of missing integer layers in the lower and upper halves of \([0,hb]\), also divided by \(qt\); assign the possible shared midpoint to the lower half. For any \(\alpha,\beta\ge0\) not both zero, the \(r\)-th moments of \(\alpha Z_q^-+\beta Z_q^+\) and, when \(h/t\to\infty\), \(\alpha Y_{q,h}^-+\beta Y_{q,h}^+\), converge to the limiting moment for \(0<r<m\). They tend to infinity for \(r\ge m\). For four marks, the mean thus converges to a finite value but the normalized variance diverges, both for the permanent gaps and for the actual supercritical gaps.

For a primitive positive tuple \(\mathbf a\), put \(F(\mathbf a)\) for its ordinary Frobenius number, with \(-1\) when no gaps exist, and \(f(\mathbf a)=F(\mathbf a)+\sum_i a_i\). Each permanent genus is at most \(F+1\le f\). The following separate bound is useful on realizations where the fringes have *not* stabilized:
\[
 hb+1-|hB|\ \le\ F(b,b+p_1,\ldots,b+p_{d-1})+b
 \qquad\text{for every integer }h\ge0.
\]
Indeed fix a residue modulo \(b\). Its least representable value \(w_j\) in this shifted semigroup has a representation with no copy of \(b\), since removing such a copy would give a smaller value of the same residue. Let its number of shifted generators be \(\ell_j\le w_j/b\). The corresponding unshifted interior representation generates \(h-\ell_j+1\) distinct entries by adding copies of \(b\) and padding at zero if \(h\ge\ell_j\). There are at most \(h+1\) possible slots in this residue, so at most \(\ell_j\) holes; the same is true if \(h<\ell_j\) since \(h+1\le\ell_j\). Sum over residues and use \(\max_jw_j=F+b\). The shift map on primitive tuples is injective: recover \(b\) as the smallest generator then subtract it from the others.

Strömbergsson's Theorem 3 and (1.13) imply, for primitive positive tuples in \([1,L]^d\), that the number with \(f(\mathbf a)>u L^{d/m}\) is \(O_d(L^d u^{-m})\) for \(u>0\), with the trivial estimate also available. For fixed original gcd \(g\), the normalized tuple, its reflection, and the shifted tuple are injective into the primitive box with side at most \(2q/g\). The original tuple has at most \(q\) translations in \([q]\), and the total denominator is \(\binom qk\). Thus the probability contribution from gcd \(g\) to any of the three tails on the scale \(qt=q^{d/m}\) is \(\ll_d g^{-d}(u g^{d/m})^{-m}\). Summing in \(g\) and using the union bound gives an \(O_{d,\alpha,\beta}(u^{-m})\) bound for the scaled positive linear forms, uniform in \(q,h\). This gives uniform integrability below \(m\). By 3823, when \(h/t\to\infty\), with probability tending to one both actual fringes equal their permanent gaps and fit in their own halves: supported fringe depths are \(O_{\mathbb P}(bt)\) by the covering-radius construction. Hence both pairs have the same weak limit. The strictly positive tail asymptotic implies infinite limiting moments at and above \(m\); apply convergence to bounded continuous truncations and then let the truncation diverge. This uses no joint finite-\(q\), growing-\(R\) asymptotic.

## Verification and prior results

Run **node check-shifted-bound.cjs** for a separate exact residue shortest-path and sumset replay across 3,702 primitive tuples, 62,545 order checks and 8,009,958 interval cells, including orders before the disjoint fringe identity holds. It checks the deterministic bound; it does not test Haar equidistribution.

[Marklof](https://arxiv.org/abs/0902.3557) and [Strömbergsson](https://arxiv.org/abs/1104.0108) give the Frobenius largest-gap distribution and its cusp and uniform finite tails. The Haar normalization, reduction estimates and the uniform moment input are expressly borrowed from Strömbergsson. [Marklof–Strömbergsson](https://arxiv.org/abs/1103.3152), §§5.1–5.2, give the weighted directed-distance marginal process behind one fringe. Here the integrated uncovered fractions and two-end common direction give the stated exact constants and simultaneous exceedances, while the shifted Apéry bound also controls holes before stabilization. A targeted search did not identify these exact two-end formulas; no priority or external review claimed.
