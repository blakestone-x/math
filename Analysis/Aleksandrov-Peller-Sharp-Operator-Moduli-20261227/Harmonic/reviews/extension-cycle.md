# Extension cycle, 28 December 2026

## Source and question

A. B. Aleksandrov and V. V. Peller, *Продолжение операторно липшицевых функций* (English title *An extension of operator Lipschitz functions*), Zap. Nauchn. Sem. POMI **559** (2026), 5–12, [institute PDF](http://ftp.pdmi.ras.ru/pub/publicat/znsl/v559/p005.pdf). On p. 6 they ask whether, for any subset F of the complex plane, every element of OL(F) extends to OL(C). They explicitly identify the seminorm on F with that on its closure. The question does not require linearity or a prescribed constant.

Theorem 2.1 and the following remark give linear extension from an interval of a line. Theorem 3.2 gives a linear extension from the circle of norm at most 19 by a weighted Möbius change of variables. Theorem 3.3 treats arcs. Theorem 4.5 gives a second circle extension by a radial cutoff. The remark on p. 11 mentions a similar treatment for sufficiently smooth boundaries. Theorem 5.2 gives extension from two nonparallel lines with hypotheses on the restrictions. Theorem 5.3 states the corresponding claim on two intervals on nonparallel lines. In using the latter statement, respect compatibility at common points of the closures. Separate constant data 0 and 1 on two rays excluding their common vertex are a counterexample to a literal reading without compatibility. This issue does not affect the p. 6 problem, which assumes OL on the union.

## A positive result with uniform constants over all arrangements

**Theorem.** If F is the union of m planar sets admitting global operator Lipschitz retractions of seminorm at most L, the restriction OL(C) → OL(F) has a linear right inverse of norm bounded only by m and L. In particular this applies to any finite family of complete affine lines, with a bound depending only on the number of lines, and to finite families of entire graphs of operator Lipschitz functions on the real line, in independently chosen Euclidean coordinate systems. The lines may be parallel, nearly parallel, intersecting or concurrent. The graphs can meet tangentially or along arbitrary subsets. The retractions need not commute.

Here are details. We use the joint Schur multiplier characterization in real coordinates. If f and g on a planar set are real OL functions and Q is an OL function of the real pair (s,t) in the plane, then Q(f,g) is OL with seminorm at most the product of the seminorm of Q and the sum of those of f and g. This also follows by composing the maps z ↦ f(z)+ig(z) and Q. Real and imaginary parts each have norm bounded by the original OL seminorm.

Fix a smooth cutoff θ equal to 1 on [−1/4,1/4], supported in (−1,1), bounded in modulus by 1. The function
\[
     H(a,b)=a\theta(b/a)\quad(a\ne0),\qquad H(0,b)=0
\]
is globally operator Lipschitz. Indeed any smooth odd homogeneous function of degree one on the plane, smooth off the origin, has this property. Write g for its restriction to the unit circle and parametrize directions by u(α). There is a smooth vector R(α,β) solving
\[
 u(α)\cdot R=g(u(α)),\qquad u(β)\cdot R=g(u(β)).
\]
Away from parallel directions this is Cramer's rule, with determinant sin(β−α). The numerators vanish at all simple zeros of the denominator by oddness and are smooth, so the quotients extend smoothly. Both coordinates have absolutely summable double Fourier coefficients and define Schur multipliers of directions. Choosing any direction for a zero vector is harmless. The two identities give the required representation of differences. This proof applies to complex g as well.

We will also use a weighted cutoff rule. If h is a complex OL function and a,b are real OL functions, with |h| ≤ M|a| pointwise, then hθ(b/a), defined to be zero where a=0, has OL seminorm at most
\[
  C\big(\|h\|_{OL}+M(\|a\|_{OL}+\|b\|_{OL})\big).
\]
Write q=θ(b/a), zero for a=0. For an ordered pair x,y,
\[
 h(x)q(x)-h(y)q(y)
 =q(x)(h(x)-h(y))
   +\frac{h(y)}{a(y)}\left[H(a(x),b(x))-H(a(y),b(y))-q(x)(a(x)-a(y))\right].
\]
Use ratio 0 if a(y)=0. A bounded function of one endpoint is a Schur multiplier, hence the rule. Equivalently use the same identity directly with spectral left/right multiplication on two normals. The rule does not require q itself to be OL.

Start with an extension on the first component by composition with its retraction. Suppose G already agrees with the data on components 1,…,i−1. Let ρ retract onto component i and put h=(f−G)∘ρ. For k<i put
\[
 d_k(z)=\rho(z)-\rho_k(\rho(z)),\qquad e(z)=z-\rho(z).
\]
All of these have OL seminorm bounded in terms of L. The residual satisfies
\[
 |h(z)|\le (\|f\|_{OL(F)}+\|G\|_{OL})|d_k(z)|
\]
by evaluating at ρ(z) and ρ_k(ρ(z)). This alone does not give a scalar denominator. To handle complex d_k, use a finite partition on its directions. A more direct construction below avoids division by a real component.

**Vector form of the cutoff rule.** For a,b∈R² let q(a,b) be a smooth homogeneous function of degree 0 on R⁴ minus the origin, even under simultaneous sign reversal, with 0≤q≤1, q=1 when b=0 and a≠0, and q=0 when |b|≥|a|/(2(1+L)). Such a function can be chosen by a smooth cutoff of |b|²/(|a|²+|b|²). Set q(0,0)=0. Both H_j(a,b)=a_j q(a,b) are smooth odd homogeneous off zero. In any finite dimension n, every such function has a representation by n smooth direction kernels. For two unit vectors u,v with u close to v, take the gradient of the homogeneous function integrated over their chord. This gives the difference identity and a correction in the direction u+v, orthogonal to u−v, makes the dot products with u and v equal to the required individual values. More explicitly with p the averaged gradient, add
\[
             (g(u)-p\cdot u)(u+v)/(1+u\cdot v).
\]
This works wherever v≠−u. On the complementary chart use −v in place of v and oddness. A smooth partition of unity gives a smooth choice everywhere. Extend the kernels smoothly to compactly supported annular neighborhoods in Euclidean space, then use an absolutely convergent Fourier series in a larger box. Substitution of arbitrary real OL coordinate functions in these kernels yields scalar Schur factors. Thus the seminorm of H_j(a(z),b(z)) is controlled by the sum of the coordinate seminorms. For complex h with |h|≤M|a|, use the preceding difference identity with h(y)/a(y) replaced by the pair h(y)a_j(y)/|a(y)|² summed over j, and with H_j in the corresponding brackets. This proves the same weighted estimate for the vector cutoff.

Now multiply h successively by q(d_k,e) for k<i. The pointwise hypothesis on the residual remains valid after all preceding factors because their modulus is at most 1. At a point z of component i one has e=0, and any factor with d_k=0 is harmless since h(z)=0 there. At any point z of component k one has
\[
 |d_k(z)|\le |\rho(z)-z|+|\rho_k(z)-\rho_k(\rho(z))|
             \le (1+L)|e(z)|.
\]
The corresponding cutoff vanishes. Add the final product to G. This gives the induction step with a bound depending only on i,L and the preceding constant. All multipliers depend solely on the chosen retractions, so the extension is linear in f, also over the complex field. Constants are preserved. Complete lines have norm-one orthogonal retractions and a graph y=ψ(x) has retraction z ↦ Re z+iψ(Re z), after an affine isometry.

## Local application

Any compact F locally equal to a finite union of entire OL graphs admits a bounded linear extension to OL(C). This includes the image of any compact C^{1,α} immersed curve without boundary, α>0, and finite unions of such images, allowing self-intersections. For the curve statement local inverse charts have C^{1,α} graph functions, extendible using cutoffs to C_c^{1,α}(R), hence OL by the classical B^1_{∞,1} sufficient condition. Compactness and immersion give finitely many preimages of each point, and by shrinking the ball about that point all other parts of the curve are excluded.

For detail choose a finite cover of F by balls with a larger concentric ball where F equals the local graph union. Use smooth functions χ_l supported in the smaller balls forming a partition of unity on F. Subtract f at one base point. On each entire graph union prescribe χ_l f where the larger ball meets F and zero outside. Inside the larger ball the product rule bounds its OL norm. Outside it vanishes. The cross rectangles are supported between a fixed compact set and a set at positive distance; the reciprocal 1/(z−w) with the singularity cut out is a Schur multiplier there. For example sum smooth dyadic annuli in z−w, each at scale r costing C/r by Fourier scaling, with r above the separation. Multiplication by the bounded supported data finishes this estimate. Apply the linear graph theorem and multiply the result by a smooth cutoff equal to 1 on supp χ_l and supported in the larger ball. For this last product apply the same separated-rectangle argument, using local boundedness of the extension on a slightly larger ball. Sum and restore the constant. The output is linear and bounded in the OL seminorm.

## Limits

These arguments use no lower bound on angle or separation within the graph families. They do require fixed finite geometric complexity for the asserted uniform estimate. The iteration above grows with m, so approximating arbitrary sets by finite unions does not solve the p. 6 question.

## The general problem reduces to compact countable sets with a single limit point

The following are equivalent.

1. Every OL function on every planar subset admits a global OL extension.
2. Statement 1 for compact countable planar subsets with a unique accumulation point.
3. There is an absolute K such that whenever E⊂Y are finite planar sets and f∈OL(E), there is an extension to Y with OL seminorm at most K times that on E.

For 3 ⇒ 1, fix one base value and take the product of the compact scalar disks resulting from the Lipschitz bound at the base point. Each finite interpolation condition, including the prescribed values, is closed and has the finite intersection property by 3. This gives the global bound by finite spectral tests. The case of empty data is immediate.

For 2 ⇒ 3 by contraposition, choose finite counterexamples E_n⊂Y_n, with f_n of seminorm one whose every extension to Y_n costs more than n. Subtract a base value and translate and dilate the domain and range by the same positive scale so that E_n lies within a disk of radius r_n=2^(−3n−10) about 2^(−n), and |f_n|≤2r_n. The other points of Y_n can be moved by the same similarity. Let E be the union of the E_n and 0, with f(0)=0. The diagonal blocks use the original joint kernels with direct sums of their Hilbert factorizations. For cross pairs with the earlier index n and any later index or 0, the separation is at least c 2^(−n), so the kernel 1/(z−w) costs at most C 2^n by a smooth annular series. Multiplying by the value difference costs at most 4r_n. The sum over n and the two orientations converges. Thus f is OL on a compact countable E with a single accumulation point. A global extension would restrict to all the Y_n, a contradiction. Only E_n need be separated across n.

The same argument for real data is equivalent to the general question, up to a factor two from real and imaginary parts.

## Exact finite dual criterion for real data

Let E⊂Y be finite, f real on E. The least OL seminorm of an extension to Y equals
\[
 \sup 2|\operatorname{Re}\langle f(B)u_0, P_E T u\rangle|,
\]
where Z is any finite diagonal normal with eigenvalues in Y, arbitrary repetitions, P_E the projection onto its E-eigenspaces, B its restriction there, T skew-adjoint, \(\|[Z,T]\|\le1\), u a unit vector, \(u_0=P_Eu\), and \((I-P_E)Tu=0\). This is a scalar extraction criterion for the general problem.

Indeed the real OL seminorm on Y is the supremum of 2|Re⟨g(Z)u,Tu⟩| over those tests before requiring exterior vanishing. One direction follows by differentiating a unitary conjugation. For the other use the skew two-by-two change-of-basis dilation for ordinary differences. The tested functional family is symmetric and convex by direct sums using weights in the vector u. It is closed after deleting commuting blocks of T, compressing each eigenspace onto its vector component, and using a single copy per point. This preserves the functional, and the remaining off-diagonal coefficients are bounded by the reciprocal spectral separations. Hence it is the entire dual unit ball by finite-dimensional polarity. Applying quotient duality for restrictions gives exactly the tests annihilating arbitrary data at every exterior point, i.e. Re⟨P_yu,P_yTu⟩=0 individually outside E. After the compression just described the component P_yTu is then an imaginary multiple of P_yu when that component is nonzero. At zero components one should compress to the zero space, so P_yTu also vanishes. Subtract an imaginary diagonal operator on the exterior to obtain the required condition at no cost. Conversely all the displayed tests annihilate exterior data. For complex-valued candidate extensions of real data taking the real part never increases the seminorm.

A related necessary condition follows directly from a putative K-extension theorem. For normal B with spectrum in E and arbitrary normal X, every rectangular S and vector u in ker S would satisfy
\[
  \|Sf(B)u\|\le K\|f\|_{OL(E)}\max\{\|XS-SB\|,\|X^*S-SB^*\|\}\|u\|.
\]
Use a global extension in the two-block commutator inequality. In the selfadjoint case there is just one input norm. This condition alone has not been shown sufficient here.
