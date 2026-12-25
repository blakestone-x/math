# Global smooth-origin rigidity for translative weakly associative means
Private candidate, December 25, 2026. Not a claimed first disproof of Matkowski.

## Source and theorem
Matkowski, Weakly associative functions and means – new examples and open questions, Aequat Math 99 (2025) 2581–2597, DOI10.1007/s00010-025-01228-8, studies translation-equivariant M(x,y)=y+f(x-y). Weak associativity M(M(x,y),x)=M(x,M(y,x)) is equivalent exactly to
\[
f(x+f(-x))=f(-f(x))+f(x). \tag{1}
\]
Kiss, A counterexample to Matkowski's conjecture for quasi graph-additive functions, Aequat Math100 (2026), 27, DOI10.1007/s00010-026-01269-7, disproves the continuous classification, including nonlinear log-periodic solutions with one linear half-line. Kiss, Strictly nonexpansive, strictly monotone quasi graph-additive functions, DOI10.1007/s00010-026-01339-w, Lemma and Thm1, gives an implicit description in terms of two Abel conjugacies and periodic functions, and explicitly discusses relating these parameters as an ultimate objective. Arbitrary commutative solutions are also already credited.

Zakaria, On Matkowski's conjecture for weakly associative formal power series, Aequat Math100 (2026),78, DOI10.1007/s00010-026-01320-7, published September4, already disproves the FORMAL conjecture and proves generic coefficient uniqueness, convergence in a real parameter regime, rigidity at slopes0,1 and symmetry at slope1/2 at the formal level. The primary publisher abstract was inspected directly; its full text requires a subscription and was not accessible. No novelty claim for formal/analytic coefficient uniqueness, explicit exponential representation there, or first smooth counterexample is made. The new argument below upgrades uniqueness to continuous real functions with merely sufficiently high finite Taylor expansion at zero, not analyticity anywhere, and gives global continuation. The explicit exponential mean is a classical weighted quasi-arithmetic mean; existence is not new.

**Theorem A.** Suppose f:R→R continuous, f(0)=0, satisfies (1), and has a finite-order Peano Taylor expansion at zero with slope a in (0,1), a≠1/2. If its order m≥3 is sufficiently large depending only on a (explicit criterion below), then globally
\[
 f(x)=F(x)=
 \begin{cases}
 t^{-1}\log(1-a+a e^{tx}),&t\ne0,\\
 ax,&t=0,
 \end{cases}\qquad t=2c_2/[a(1-a)],
\tag{2}
\]
where c_2 is the quadratic coefficient. In particular smoothness near zero suffices, with no regularity away from that neighborhood. No global monotonicity, strict mean or global differentiability hypothesis is needed. Conversely all these f satisfy (1), and M is a strictly increasing, strict translative mean.

**Theorem B.** Suppose f:R→R continuous and strictly increasing, satisfies strict mean bounds min(x,0)<f(x)<max(x,0) for x≠0 and f(0)=0, satisfies (1), and is C² on a neighborhood of zero with slope a=1/2. Then f(x)=x+f(-x) globally. Conversely any such reflection identity implies (1) irrespective of regularity. Equivalently M is commutative. No nonanalytic endpoint-slope 0 or 1 classification is asserted. Local C^{1+alpha}, alpha>0, also suffices for B.

## 2. Commutation and explicit model
Write b=1-a, h(x)=x+f(-x). Equation (1) is exactly
\[
f\circ h=h\circ f. \tag{3}
\]
For F in (2), let H(x)=x+F(-x). For t≠0, H(x)=t^-1 log(a+b e^{tx}); for t=0, H(x)=bx. Under the bijection x↦e^{tx}-1, F and H conjugate to scalar multiplications by a and b. Thus commute. Their slopes at zero are a,b, and F quadratic coefficient is tab/2. Also 0<F'(x),H'(x)<1, and both F,H lie strictly between x and0 for x≠0. The linear case is immediate.

## 3. Taylor matching (formal mechanism credited to Zakaria)
Set Delta=f-F. Constant, linear and quadratic terms match by construction. Suppose through order n-1 they match, n≥3, and Delta(x)=c x^n+o(|x|^n). Since h=H+Delta(-x), subtract exact model commutation from (3) to get
\[
 \Delta(h(x))-\Delta(-f(x))+F(h(x))-F(H(x))
       -[H(f(x))-H(F(x))]=0. \tag{4}
\]
All evaluations stay near zero. Using h(x)=bx+o(x), f(x)=ax+o(x) and differentiability of F,H, the coefficient of x^n equals
\[
 c[b^n-b+(-1)^n(a-a^n)]=0.
\]
For odd n≥3 bracket strictly negative. For even n≥4 it equals
\[
 (a-b)\left(1-\sum_{j=0}^{n-1}a^j b^{n-1-j}\right).
\]
The sum is strictly less than (a+b)^{n-1}=1 by the binomial expansion (a,b>0 and n-1≥2). Thus bracket nonzero for a≠b. Inductively all available Taylor coefficients match. This is a specialization of formal coefficient uniqueness; no novelty claim for the step.

## 4. Flat-remainder rigidity, finite order
The new step is that matching enough Taylor coefficients forces actual equality, even without analyticity.

Define continuous secant coefficients
\[
 B(x)=\int_0^1 H'(F(x)+u\Delta(x))du,\quad
 A(x)=\int_0^1 F'(H(x)+u\Delta(-x))du.
\]
They tend to b,a respectively at zero. By the exact fundamental theorem of calculus, (4) is the paired system
\[
 \begin{pmatrix}B(x)&-A(x)\\-A(-x)&B(-x)\end{pmatrix}
 \begin{pmatrix}\Delta(x)\\\Delta(-x)\end{pmatrix}
 =
 \begin{pmatrix}\Delta(h(x))-\Delta(-f(x))\\
 \Delta(h(-x))-\Delta(-f(-x))\end{pmatrix}. \tag{5}
\]
The matrix tends to K=[[b,-a],[-a,b]], whose inverse has infinity norm 1/|b-a|. Set c0=(1+max(a,b))/2<1. Shrink r>0 so |f(x)|,|h(x)|≤c0|x| for |x|≤r by local first derivative, and inverse matrix norm ≤2/|b-a| by continuity. Hence
\[
 |\Delta(x)|\le (4/|b-a|)\sup_{|y|\le c_0 |x|}|\Delta(y)|. \tag{6}
\]
Choose integer m≥3 with 4 c0^m<|b-a|. Order-m Peano assumption and section3 imply Delta=o(|x|^m), so D_r=sup_{0<|x|≤r}|Delta(x)|/|x|^m is finite. (6) gives D_r≤(4c0^m/|b-a|)D_r, hence D_r=0. This excludes nonanalytic flat perturbations and proves equality on [-r,r]. The hypothesis of C-infinity near0 is more than enough.

## 5. Global continuation without smoothness or monotonicity
Let R_* be supremum of radii R with Delta=0 on [-R,R]; it is positive. If finite, continuity gives equality on closed interval at radius R_*. At x=±R_* one has f=F,h=H and |F(x)|,|H(x)|<R_* since 0<a,b<1. Continuity of f,h gives eta>0 so all four arguments h(x),-f(x),h(-x),-f(-x) lie in (-R_*,R_*) for R_*≤x≤R_*+eta. Right hand side of (5) is zero there.

It suffices to show matrix nonsingular at x=R_*, hence on a small neighborhood. Since Delta vanishes there, the diagonal coefficients are H'(F(±x)), off-diagonal minus F'(H(±x)). For t=0 these are b,a, determinant b²-a²≠0. For t≠0 put U=e^{tx}>0. Direct evaluation:
\[
 H'(F(x))=\frac{b(b+aU)}{1-ab+abU},\qquad
 F'(H(x))=\frac{a(a+bU)}{1-ab+abU}.
\]
At -x replace U by U^-1. Determinant is
\[
 \frac{(b^2-a^2)[a^2+b^2+ab(U+U^{-1})]}
 {(1-ab+abU)(1-ab+ab/U)}. \tag{7}
\]
Indeed after common denominator numerator is b²(b+aU)(b+a/U)-a²(a+bU)(a+b/U); both parenthesized products equal a²+b²+ab(U+U^-1). Nonzero because a≠b. Thus invertibility of (5) extends equality past R_*, contradiction. Consequently R_*=infinity. This proves Theorem A; global derivative bounds used only on explicit model, no assumptions on derivative of f away from origin.

## 6. Symmetric slope, local C²
Let a=b=1/2, h=x+f(-x). On a sufficiently small interval [-r,r], f,h have slope a and both contract. From local C², f(x)=ax+O(x²), h(x)=ax+O(x²). Choose c in (a,sqrt a); shrink r so |f(x)|,|h(x)|≤c|x|. Define
\[
 \phi(x)=\lim_{n\to\infty}a^{-n} f^{\circ n}(x),\quad |x|\le r .
\]
Limit exists uniformly: difference of consecutive terms bounded by C a^{-n-1} c^{2n}x², summable. Thus phi continuous, phi(x)=x+O(x²), phi(f(x))=a phi(x). Commutation gives phi(h(x))=a phi(x): f^n(h(x))=h(f^n(x)), and h(z)=az+O(z²), so divide by a^n and use c²<a.

Injectivity of phi is essential and does NOT follow merely from phi(x)=x+O(x²). Under local C², f'(u)=a+O(|u|). By mean-value theorem for x<y in [-r,r],
\[
 a^{-n}(f^n(y)-f^n(x))=(y-x)\prod_{j=0}^{n-1}f'(\xi_j)/a,\qquad |\xi_j|\le c^j r.
\]
Shrink r so factors positive, deviations uniformly summable; product has a positive lower bound uniform in n. Thus phi strictly increasing and phi(f(x))=phi(h(x)) implies f=h near0. More generally local C^{1+alpha}, alpha>0, permits c close enough to a with c^{1+alpha}<a, and summability of c^{j alpha}; identical argument.

For any x∈R, strict mean property ensures f^n(x)→0: monotone approach toward zero from its original sign; any nonzero limit would be a nonzero fixed point by continuity, impossible by strictness. Commutation gives f^n(h(x))=h(f^n(x))=f^{n+1}(x) for n large. Strict monotonicity makes f^n injective, so h(x)=f(x) globally. No global monotonicity of h required. Conversely f=h makes (3) tautological. This proves Theorem B. No claim under merely Peano expansion at symmetric slope; its local C² (or C^{1+alpha}) assumption is explicit.

## 7. Scope and priority
Global closed-form classification at nonsymmetric interior slopes requires only a sufficiently high finite Peano expansion at zero. It supplements known formal uniqueness and implicit continuous descriptions, not the full continuous/discontinuous equation or all bivariate weakly associative functions without translation equivariance. No claim for slope outside (0,1), nonanalytic slopes0,1, or all symmetric continuous solutions. The symmetric strict monotonicity theorem is a smooth-to-global companion, not first formal symmetry result. Both theorem classes characterize the stated scopes.

Primary sources directly inspected: Matkowski DOI10.1007/s00010-025-01228-8 and Kiss DOI10.1007/s00010-026-01269-7, Kiss DOI10.1007/s00010-026-01339-w (open access), Zakaria DOI10.1007/s00010-026-01320-7 (publisher abstract only; subscription-restricted full paper). Indexed searches by authors, analytic translative, weakly associative Taylor/exponential classification returned these sources. Direct WRS title/summary and fulltext Matkowski weak associativity analytic returned zero matching works/pages across 12,447 papers /12,635 PDF versions, Dec25,2026. This is provisional screening; full Zakaria theorem scope remains unverified and could overlap. No formal verification or external expert review.