# Arbitrary rational cusp exponents for a convex wall's shortest-fence profile

Fix the separated disk endpoint configurations of [3801](https://github.com/blakestone-x/math/blob/93bd17c17cfecd6312c9c55eebfa462314054e8a/Square-Partitions/simultaneous-inverse-fences-and-pressures-3801/theorem.md). In the reduced chart write \(g(a,\beta)\) for the arc length after solving transverse stationarity, so \(\partial_a g\) is its pressure. Independently cold audited. The separated inverse theorem allows arbitrary finite pressure jets and realizes every rational exponent between one and two at any chosen smaller share. The wall is fixed in all the profile claims below; none discusses optimizing its shape.

## Higher pressure interpolation

Keep the centered normal endpoint variables \(\beta\pm x\), \(c=\cot x\), and the disk first variation \(T_x f=f(\beta+x)+f(\beta-x)-c\int_{\beta-x}^{\beta+x}f\). In the endpoint profiles use common nonnegative, even, radially decreasing cutoff \(\rho(t/\sigma)\), equal to one near zero, and form endpoint difference \(\rho D(t)\) and sum \(\rho S(t)\) with \(D(0)=0\) and
\[
 S(t)=-2A+b t^{2r}+c\int_0^t D(u)\,du .
\]
For \(j\ge1\), centered \(j\)-th midpoint jets of \(\partial_xT_x f\) are
\[
 D^{(j+1)}(0)+D^{(j-1)}(0)-c b(2r)!\,\mathbf1_{j=2r}.
\]
Indeed the highest point derivative is the difference of endpoint derivatives; the integral contributes \(\csc^2(x) D^{(j-1)}\), and the summed endpoints contribute \(-cS^{(j)}\). Here \(\csc^2 x-c^2=1\). The order-zero equation is \(D'(0)+2cA+O(\sigma)\); subtracting the support mean affects only this pressure value among its midpoint jets. Thus the system of linearized equal-height, pressure-value and higher pressure-jet targets is triangular/diagonal at \(\sigma=0\) and stays invertible. The positive area conversion factor is \(x'(a)\). For the well, the cutoff multiplies the terms \(D,S\), and its shell integral error is bounded by
\[
 |c|\,[1-\rho(t/\sigma)]\int_0^{|t|}|D(\operatorname{sgn}(t)u)|\,du .
\]
This is absorbed by \(2A(1-\rho(t/\sigma))\). Inside the plateau the uncut pure well is exactly \(b t^{2r}\); outside all intended neighborhoods at most one bump is detected and the integral is uniformly small.

Finite pure and pressure jets are jointly surjective on mean-zero trigonometric supports: for a pure jet of order \(j\) the principal point distributions are the sum of the two \(j\)-th endpoint distributions; a pressure jet of order \(j-1\) has their difference. Distinct endpoints let the coefficients be removed in descending order, including the pure zero-order terms. A relation annihilating the mean-zero test space would be a constant density, which cannot contain any of those point distributions. A finite trigonometric right inverse therefore exists. Apply polynomial approximation and finite exact linear jet correction, then area normalization and the same finite nonlinear implicit-function theorem of 3801. This prescribes all the selected jets at exactly the common small scale \(\epsilon\), including the positive leading length coefficient and arbitrary finite pressure midpoint jets. Local positivity and the off-well gap persist by fixed-neighborhood Taylor estimates; the disk compactness argument covers all global minimizers.

## Mixed cusp asymptotics, now including \(\ell=r\)

At a selected well let \(t\) denote midpoint offset. Suppose its leading pure well is \(c_0 t^{2r}\), \(c_0>0\), and the first nonconstant pressure jet is \(B t^\ell\), \(B\ne0\), \(1\le\ell\le r\). The mixed Taylor expansion, subtracting the analytic branch at the fixed mark, is
\[
 g(a_0+\delta,t)-g(a_0+\delta,0)
 =c_0t^{2r}+B\delta t^\ell+
 O(|t|^{2r+1}+|\delta||t|^{\ell+1}+\delta^2|t|).
\]
Any minimizer stays near some marked well by compactness at the fixed wall. Within the given well, compare with \(t=0\). Absorbing the higher pure term forces \(|t|=O(|\delta|^{1/(2r-\ell)})\): along any faster-relative-drift sequence both \(|\delta|/|t|^{2r-\ell}\) and \(\delta^2/|t|^{2r-1}\) tend to zero, since \(4r-2\ell>2r-1\). Rescale to bounded \(y=t/|\delta|^{1/(2r-\ell)}\). All remainders vanish uniformly at the scale \(|\delta|^\kappa\), \(\kappa=2r/(2r-\ell)\le2\); for the final remainder the exponent excess is \((2r-2\ell+1)/(2r-\ell)>0\). The minimum of the limiting polynomial \(c_0 y^{2r}+\operatorname{sgn}(\delta)B y^\ell\) thus gives the local value. When \(\ell\) is odd, or when \(\ell\) is even and \(\operatorname{sgn}(\delta)B<0\), the correction is
\[
 -C|\delta|^\kappa+o(|\delta|^\kappa),
 \qquad
 C=\frac{2r-\ell}{\ell}c_0
   \left(\frac{\ell |B|}{2r c_0}\right)^\kappa >0.
\]
Otherwise the coefficient at that order is zero. For odd \(\ell\) the unique limiting nonzero minimizer is simple for the divided stationarity equation; an analytic branch in the positive root of \(|\delta|\), separately on each side, gives uniqueness near the well on both punctured sides. To justify division of the differentiated remainder, use joint analyticity and the exact vanishing of the pure and pressure jets; the same order bounds then follow term by term. Even \(\ell\) does not by itself imply uniqueness after perturbing area.

As a consequence, for every rational \(\kappa=a/b\) in \((1,2)\), choose an even integer \(M\) and put \(2r=aM\), \(\ell=(a-b)M\); then \(\ell\) is even and \(1\le\ell<r\). At any fixed smaller share \(a_0/\pi\) this gives analytic strictly convex near-disks with a *unique* minimizing cut at the prescribed area, and a nonzero fractional correction of order \(\kappa\) on either side chosen in advance, with zero coefficient at that scale on the other side. For two-sided realizations of any rational \(\kappa\in(1,2)\), take two well-separated marks of identical pure order/positive coefficient and equal pressure values, and prescribe opposite \(B\)'s of the same modulus. The separated inverse theorem permits such two marks at any smaller area: avoid finitely many differences (the endpoint separations and equal-endpoint coincidences). For each side one well supplies the strictly negative correction, and the other cannot match it because their fixed-mark values differ only by \(O(\delta^2)=o(|\delta|^\kappa)\). With one well, two-sided fractional behavior also follows whenever the reduced numerator \(a\) is even (then \(b\) odd, and odd \(M\) gives odd \(\ell\)). These are sufficient realizations, not a converse obstruction to other families.

Finally choose \(r=\ell\) even in the unique-well construction. The fixed-mark analytic branch is \(L+k\delta+D\delta^2+o(\delta^2)\). On the favorable side the actual profile has quadratic coefficient \(D-C\), while on the other side it has \(D\). Thus it remains differentiable at the marked area, but its two second-order Peano derivatives differ. This finite jump conclusion is deliberately stated in terms of the asymptotic values rather than asserting away-from-center differentiability in the even mixed case.
