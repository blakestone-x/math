# A unique shortest fence can cause any even-order fractional cusp

December 18, 2026. Independently cold audited. Input: [inverse midpoint/jet construction 3798](https://github.com/blakestone-x/math/blob/951f2265d781bffeef6e7d374d7f22fb0cd07b21/Square-Partitions/prescribed-shortest-fence-directions-3798/theorem.md). No external review or priority claim.

**Theorem.** Fix any smaller share \(0<\lambda<1/2\) and any integer \(r\ge2\). There are analytic strictly convex bodies of area \(\pi\), arbitrarily smoothly close to its disk, with a unique minimizing fence at \(a_0=\lambda\pi\), and whose profile \(\mathcal I(a)\) satisfies, for positive and negative \(\delta\),
\[
 \mathcal I(a_0+\delta)
 =L+k\delta-C|\delta|^{2r/(2r-1)}
   + O\bigl(|\delta|^{(2r+1)/(2r-1)}\bigr),\qquad C>0 .
\]
The profile is differentiable but has no finite second derivative there. For small nonzero \(\delta\) the minimizer is still unique and the local solution has a convergent real expansion in the signed odd root \(t=\delta^{1/(2r-1)}\). This is fixed-wall profile regularity, not a claim on wall optimization or the disk conjecture.

## Creating a nonzero mixed jet independently of the marked pure jets

Translate the angular coordinates so the unique prescribed midpoint is \(\beta=0\). For the disk let \(x=x(a)\) be the half normal turn of its minimizing cap at area \(a\), with \(x_0=x(a_0)\in(0,\pi/2)\). The disk orthogonal cap area is strictly increasing with positive derivative, as proved in 3798, so \(x'(a_0)>0\). The shape derivative of reduced length at a mean-zero support velocity \(f\) is \(T_x f\), with Fourier multiplier
\[
 m_n(x)=2(\cos nx-\cot(x)\sin(nx)/n).
\]
Let the admissible velocity space be finite real trigonometric polynomials with no constant or modes with \(m_n(x_0)=0\). Claim that the functional \(E(f)=(\partial_x\partial_\beta T_xf)(0)|_{x=x_0}\) is independent of evaluation of all pure \(\beta\)-jets of \(T_{x_0}f\) through order \(2r\). Indeed, a dependence restricted to \(f(\beta)=\sin(n\beta)\) would give constants \(A_j\) with
\[
 m'_n(x_0)/m_n(x_0)=\sum_{j=0}^{r-1}A_jn^{2j}
\]
at all admissible positive frequencies \(n\): even pure jets vanish on sines and odd ones give \((-1)^j n^{2j+1}m_n\). Along an unbounded sequence with \(n x_0\bmod2\pi\to x_0\), which exists by repetition for rational \(x_0/(2\pi)\) and circular density otherwise, the multipliers tend to \(2\cos x_0>0\), and \(m'_n/m_n\sim -n\tan x_0\). No polynomial in \(n^2\) has that growth along the sequence. Thus there is a finite polynomial velocity \(f_1\) with all those pure jets zero and with \(E(f_1)\ne0\) (factorization through a finite linear map would hold if \(E\) vanished on its common kernel).

Use 3798 to construct a leading polynomial \(H=T_{x_0}f_0\) with unique minimum and local coefficient \(b>0\) at order \(2r\). Replace \(f_0\) by \(f_0+\eta f_1\) with an arbitrarily small real \(\eta\) avoiding the one value making \(E=0\). The resulting leading well and order are unchanged: near zero \(T_{x_0}f_1=O(\beta^{2r+1})\), and away from a fixed neighborhood the original potential has a compact positive gap. Apply the same finite jet IFT as in 3798 to normalize area and preserve the prescribed exact minimum at \(0\). The mixed derivative at the constructed wall still satisfies
\[
 B=\partial_a\partial_\beta g_{h_\epsilon}(a_0,0)
   =\epsilon\,x'(a_0)E(f_0+\eta f_1)+o(\epsilon)\ne0 .
\]
This follows by joint differentiability of the area/endpoint stationary chart in \(a,\epsilon,\beta\). The IFT corrections tend to zero at \(\epsilon=0\); the first support scale derivative is zero for mean-zero velocities even when the area parameter varies, since that scaling depends only on the wall. For fixed sufficiently small \(\epsilon>0\), the pure leading coefficient is \(c=\epsilon b>0\).

## Fractional power from the single well

Every perimeter minimizer for \(|a-a_0|\) small lies near the unique minimizing arc at \(a_0\), by the BV and arc compactness in 3798, now at the fixed wall. In particular its reduced coordinate \(\tau=\beta\) satisfies the interior stationarity equation. In the analytic chart,
\[
 g(a_0+\delta,\tau)=L+k\delta+B\delta\tau+c\tau^{2r}
       +O(\delta^2+|\delta|\tau^2+|\tau|^{2r+1}),
\]
with \(k>0\) the marked pressure. The analytic stationary equation and smallness of \(\tau\) give \(|\tau|=O(|\delta|^{1/(2r-1)})\): absorb the \(O(\tau^{2r})\) derivative into the leading pure derivative, and the remaining differentiated mixed/area errors are \(O(|\delta|)\). To identify all local solutions write \(\delta=t^{2r-1}\), \(\tau=t y\), allowing signed \(t\), and divide the stationary equation by \(t^{2r-1}\). It extends analytically and at \(t=0\) equals \(B+2rc\,y^{2r-1}\). Its unique real root \(y_0=(-B/(2rc))^{1/(2r-1)}\) is nonzero and simple. Because the minimizing \(y\) stays bounded and any limit must be \(y_0\), the local analytic IFT gives exactly one minimizing branch on both sides. Its profile is analytic in \(t\), with correction coefficient \(B y_0+c y_0^{2r}=-(2r-1)c y_0^{2r}\). This proves the stated expansion with
\[
 C=(2r-1)\frac{|B|^{2r/(2r-1)}}{(2r)^{2r/(2r-1)}c^{1/(2r-1)}}.
\]
In fact for nonzero \(\delta\) the twice differentiated leading term is exact to the next signed-root order; its second derivative tends to \(-\infty\) from both sides. No uniqueness of shortest cuts at unrelated areas is claimed.

## Distinct pressures and fractional cusps at all marked wells

The same construction can retain any finite set of marked directions whose \(2s\) endpoint normals \(\beta_i\pm x_0\) are all distinct, and any prescribed orders \(2r_i\ge4\). The marked pressures may be made mutually distinct and every \(B_i\) nonzero. Hence for \(s\ge2\) the profile has a genuine kink, and each side has a nonzero fractional correction with exponent belonging to that side's uniquely active extremal pressure. In particular, any common \(r\ge2\) gives the same specified fractional exponent on both sides, at any prescribed share.

To prove the extra freedom, on admissible support polynomials define \(E_i(f)=\partial_x T_x f(\beta_i)|_{x_0}\) and \(J_i(f)=\partial_x\partial_\beta T_x f(\beta_i)|_{x_0}\). They are jointly independent modulo the pure jets through order \(2r_i\) at all marks. Indeed a linear combination which vanishes on admissible polynomials is, as a distribution on the circle, a finite smooth Fourier polynomial: all its Fourier coefficients except the constant and forbidden frequencies vanish. But the leading point distributions of the pure jet of order \(j\) at \(\beta_i\) give the sum \(f^{(j)}(\beta_i+x_0)+f^{(j)}(\beta_i-x_0)\), plus lower derivative terms or a bounded integral density at order zero. The leading point distributions of \(E_i\) and \(J_i\) give respectively the difference of the first and second derivatives at these two ends. Since the endpoints for different marks are disjoint, descending from all orders \(\ge3\) leaves only the order-two sum and difference at each pair, both forced to vanish. Order one again has a sum and a difference, both forced to vanish. Finally order zero point masses force the remaining pure-value coefficients to vanish. This uses only that a sum of derivatives of point masses cannot be hidden in a bounded density, which follows by testing with bumps concentrating at each point and with prescribed rescaled jets.

Consequently, on the kernel of all pure jets up through the leading orders, \((E_i,J_i)_{i=1}^s\) has full range. A small perturbation of the initial well potential within that kernel changes none of the leading pure jets or the positiveness on and off the marked neighborhoods. Choose the perturbation to ensure the \(E_i\) are pairwise different and all \(J_i\) nonzero, since these conditions exclude finitely many hyperplanes. The exact pure-jet repair changes no first-order coefficients of the support family. Differentiating area, the constructed pressures have first correction \(\epsilon x'(a_0)E_i+o(\epsilon)\) over the common disk pressure; the mixed derivatives have first term \(\epsilon x'(a_0)J_i+o(\epsilon)\). Thus the chosen nondegeneracies persist for small positive \(\epsilon\). The preceding single-well signed-root proof applies separately at each mark; for \(\delta>0\) the strictly smallest pressure wins and for \(\delta<0\) the strictly largest wins. No pressure ordering was prescribed. The disjoint-endpoint restriction is explicit here and is not needed for the underlying inverse midpoint theorem.

Since the first derivative deviates from its marked value by a nonzero multiple of (|delta|^{1/(2r-1)}), there is no universal positive Hölder exponent for the derivative even among these analytic convex examples with a unique shortest fence in a neighborhood. The construction is consistent with one-sided derivative and differential-inequality results in [Bayle–Rosales](https://arxiv.org/abs/math/0311304); the new scope here is realizing these exact exponents at prescribed interior shares. For separately prescribed pressure values and slopes at several shares under stronger separation conditions, see [3801](../simultaneous-inverse-fences-and-pressures-3801/theorem.md). Related text checked on December 18, 2026.
