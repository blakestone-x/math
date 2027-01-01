# Sharp logarithmic uniform homogeneous approximation on symmetric convex polytopes

## 1. The result and historical scope

Let \(\mathcal H_N^d\) denote the real homogeneous polynomials of exact total degree \(N\) on \(\mathbb R^d\), with the zero polynomial included. For an origin-symmetric convex polytope \(K\) with interior, define
\[
 \mathcal E_N(K)=\inf_{h_N\in\mathcal H_N^d,\ h_{N+1}\in\mathcal H_{N+1}^d}
                \|1-h_N-h_{N+1}\|_{C(\partial K)} .
\]
Króo's survey *Homogeneous polynomial approximation on convex and star like domains*, Dolomites Research Notes on Approximation 16 (2023), 1–9, §5, Problems 3 and 4, actual source https://drna.padovauniversitypress.it/system/files/papers/KrooSurvey2023.pdf#page=8 , asks for a \(c/\log N\) lower bound on the bivariate square and more generally \(c_K/\log N\) on every origin-symmetric convex polytope. These exact lower-bound questions have already been solved, in the stronger class of all symmetric convex bodies with a corner, by Claude and Cinna Davis (December 27, 2026), *A logarithmic lower bound for homogeneous approximation*, actual primary proof https://itsdavis.com/solved-conjectures/results/kroo-lower-bound-corners/proof/ . Their theorem is a rigorous lower bound, not a matching construction. The general density conjecture on all symmetric convex bodies is already solved by M. J. Colbrook, arXiv:2610.38877v1 (October 28, 2026), Thm1.1, https://arxiv.org/html/2610.38877v1 . We claim neither prior result as new.

**Theorem.** Let \(K\subset\mathbb R^d\) be an origin-symmetric convex polytope with nonempty interior, \(d\ge2\), with \(2m\) facets. Its gauge is \(p_K(x)=\max_{1\le j\le m}|\ell_j(x)|\), where the \(\ell_j\) are real linear forms giving its opposite pairs of facet inequalities. For every integer \(n\ge1\) there exists a real homogeneous polynomial \(H_{2n}\in\mathcal H_{2n}^d\) with
\[
     |H_{2n}(x)-p_K(x)^{2n}|
      \le\frac{C_m}{\log(n+1)}p_K(x)^{2n}
      \qquad(x\in\mathbb R^d),
\tag{1}
\]
where \(C_m\) depends only on \(m\), not on the shape, angles or dimension of the polytope. In particular
\[
       \mathcal E_N(K)\le C'_m/\log(N+1).
\tag{2}
\]
Combining with the directly cited Davis lower theorem gives the sharp order \(\mathcal E_N(K)\asymp_K1/\log N\) for every fixed symmetric convex polytope of dimension at least two. Every such polytope has corners; its lower constant may depend on the shape. The theorem concerns approximation of the constant function 1 and the relative high power of the gauge, as in Króo Problems 3–4, not a matching uniform logarithmic Jackson estimate for every Lipschitz function or convexity of the approximating homogeneous polynomial.

The proof does not use the delicate localization machinery of the general convex-body density theorem. Instead, finite-dimensional duality changes approximation by real exponentials into zeros of a bounded analytic transform in a horizontal strip. A finite Blaschke product estimate controls that transform at real frequencies of order \(\log n\). Tensoring the estimate and applying elementary bandlimited smoothing yields multivariate homogeneous approximants to minimum powers. Inclusion–exclusion then gives the maximum-of-facets gauge power.

## 2. A weighted approximation lemma for a fixed central exponential grid

Fix \(a>0\). Define the Banach space \(C_a\) of complex continuous functions \(f:\mathbb R\to\mathbb C\) with \(e^{-a|t|}f(t)\in C_0(\mathbb R)\), with norm
\[
             \|f\|_a=\sup_t e^{-a|t|}|f(t)|.
\]
Here \(C_0\) means continuous and tending to zero at both infinities. For distinct real numbers \(\lambda_1,\ldots,\lambda_M\in[-a/4,a/4]\), let \(V=\operatorname{span}_{\mathbb C}\{e^{\lambda_j t}:1\le j\le M\}\subset C_a\). Every displayed exponential belongs to the space since \(|\lambda_j|<a\). For a real frequency \(\xi\), we claim
\[
 \operatorname{dist}_a(e^{i\xi\,\cdot},V)
     \le \exp\big(-c_0 M e^{-\pi|\xi|/(2a)}\big),
\tag{3}
\]
where \(c_0>0\) is an absolute constant, independent of the locations of the \(\lambda_j\) inside the central interval.

### 2.1. Duality

Multiplication by \(e^{-a|t|}\) gives an isometric isomorphism of \(C_a\) onto \(C_0(\mathbb R)\). By Hahn–Banach and the Riesz representation theorem, the distance in (3) is the supremum of \(|\int e^{i\xi t}\,d\mu(t)|\) over complex finite measures \(\mu\) such that
\[
   \int e^{a|t|}\,d|\mu|(t)\le1,\qquad
   \int e^{\lambda_j t}\,d\mu(t)=0\quad(1\le j\le M).
\tag{4}
\]
Indeed a bounded functional on \(C_a\) corresponds to a finite complex measure \(\nu\) on \(C_0\), and the measure in (4) is \(d\mu=e^{-a|t|}d\nu\). Conversely any such \(\mu\) defines a functional of the indicated norm. Annihilation of \(V\) is exactly the second condition, and the usual quotient-space dual norm is applicable because \(V\) is a finite-dimensional closed linear subspace.

For such a measure its transform
\[
                   \Phi(z)=\int_{\mathbb R} e^{izt}\,d\mu(t)
\]
is holomorphic on \(\{z:|\operatorname{Im}z|<a\}\) and has modulus at most 1 there. Indeed the exponential moment in (4) bounds the integrand absolutely on the closed strip, and on compact substrips all derivatives in \(z\) are dominated by a constant times \(e^{a|t|}\) (the polynomial factors \(|t|^r\) are absorbed by the positive exponential margin). The annihilation conditions say \(\Phi(-i\lambda_j)=0\).

### 2.2. Strip Blaschke estimate

The conformal map
\[
                    w=\tanh\left(\frac{\pi z}{4a}\right)
\]
takes the strip \(|\operatorname{Im}z|<a\) onto the open unit disk: \(\exp(\pi z/(2a))\) maps it bijectively to the right half-plane, and the Cayley transform \((v-1)/(v+1)\) yields \(w\). The zeros of \(\Phi\) become distinct purely imaginary points \(w_j=i y_j\) with \(|y_j|\le r_0=\tan(\pi/16)<1\), by \(|\lambda_j|\le a/4\).

A bounded holomorphic function on the unit disk of supremum at most 1, with these zeros, has modulus at most the product of the Blaschke factors \(|(w-w_j)/(1-\overline{w_j}w)|\); this follows by dividing out the finite set of factors (all removable zeros), applying the maximum modulus principle on disks of radii increasing to one, and noting every factor has modulus 1 on the unit circle, with uniform convergence of moduli to one there for this fixed finite product. If the function is identically zero the conclusion is immediate.

At real \(z=\xi\), the image \(w=x=\tanh(\pi\xi/(4a))\) is real. For every zero factor,
\[
  \left|\frac{x-iy_j}{1+iy_jx}\right|^2
    =\frac{x^2+y_j^2}{1+x^2 y_j^2},\qquad
  1-\left|\frac{x-iy_j}{1+iy_jx}\right|^2
    =\frac{(1-x^2)(1-y_j^2)}{1+x^2 y_j^2}
    \ge c_1(1-x^2),
\]
where \(c_1=(1-r_0^2)/(1+r_0^2)>0\). Using \(1-u\le e^{-u}\) for \(u\ge0\), the product of \(M\) factors is at most \(\exp(-c_1M(1-x^2)/2)\). Since
\[
 1-x^2=\operatorname{sech}^2(\pi\xi/(4a))
      \ge e^{-\pi|\xi|/(2a)}
\]
by the elementary inequality \(\cosh u\le e^{|u|}\), this proves (3) with \(c_0=c_1/2\) by the preceding duality. This proof is independent of any old weighted Müntz Jackson theorem.

In particular, if \(M\ge c n\) for a fixed \(c>0\), then uniformly for \(|\xi|\le (a/\pi)\log n\) the bound in (3) is at most \(\exp(-c_2\sqrt n)\); here \(c_2=c_0 c\). The use of the central frequency interval \([-a/4,a/4]\) is what gives a uniform Blaschke factor margin even if the grid is shifted or not symmetric.

## 3. Minimum powers in arbitrarily many variables

We next prove the following purely algebraic-looking consequence of Lemma (3).

**Lemma.** For every integer \(k\ge1\) there is a constant \(C_k\) such that for all sufficiently large \(n\) there exists a real homogeneous polynomial \(P_n^{(k)}\) of degree \(n\) in \(k\) variables with
\[
 \left|P_n^{(k)}(z_1,\dots,z_k)-\min_{1\le i\le k}z_i^n\right|
     \le \frac{C_k}{\log(n+1)}\max_{1\le i\le k}z_i^n
                    \quad(z_i\ge0).
\tag{4}
\]
For \(k=1\) take \(P_n^{(1)}(z)=z^n\). Fix \(k\ge2\) henceforth and put \(q=k-1\), \(a=1/(kq)\).

### 3.1. Logarithmic coordinates and the central monomial grid

For positive \(z_i\), write
\[
             \tau_i=-n\log z_i,\qquad
             \bar\tau=\frac1k\sum_i\tau_i,\qquad
             s_i=\tau_i-\bar\tau .
\]
Thus \(\sum_i s_i=0\). Use independent coordinates \(u_j=s_j-s_k\), \(1\le j\le q\); the inverse linear map is
\[
  s_k=-\frac1k\sum_{j=1}^q u_j,\qquad s_j=u_j+s_k .
\tag{5}
\]
Define
\[
           f(u)=\exp(-\max_i s_i(u)),\qquad
           w_0(u)=\exp(\min_i s_i(u)).
\tag{6}
\]
The maximum in (6) is nonnegative since the coordinates sum to zero. The functions max and min of finitely many linear forms are Lipschitz. Hence \(f\) is globally Lipschitz, since \(e^{-t}\) is 1-Lipschitz on \(t\ge0\). It is also integrable: for every \(j\),
\(|u_j|\le\max s-\min s\le k\max s\), because \(-\min s\le(k-1)\max s\). Thus
\[
                         f(u)\le e^{-a\sum_j|u_j|}.
\tag{7}
\]
Likewise \(\max s\le(k-1)(-\min s)\) yields
\[
                   w_0(u)\le W(u):=\prod_{j=1}^q e^{-a|u_j|}.
\tag{8}
\]
We will approximate \(f\) in the stronger weighted uniform norm \(\|g\|_W=\sup_u W(u)|g(u)|\).

For a nonnegative integer exponent vector \((r_1,\dots,r_k)\) with sum \(n\), a homogeneous monomial satisfies
\[
 \prod_i z_i^{r_i}
 =e^{-\bar\tau}\exp\left(-\sum_i(r_i/n)s_i\right)
 =e^{-\bar\tau}\exp\left(\sum_{j=1}^q(1/k-r_j/n)u_j\right),
\tag{9}
\]
where the last step uses (5). Restrict the first \(q\) integer exponents independently by
\[
    r_j\in\mathbb Z,\qquad |1/k-r_j/n|\le a/4 .
\tag{10}
\]
Every such \(r_j\) is nonnegative because \(1/k-a/4>0\), and any combination has
\[
      \sum_{j=1}^q r_j/n\le q/k+qa/4
                   =(k-1)/k+1/(4k)<1 .
\]
Therefore the last exponent \(r_k=n-\sum_{j=1}^q r_j\) is a nonnegative integer. This is the critical homogeneous-degree check: the full Cartesian product of the central grids is realized by degree-\(n\) monomials, not by arbitrary-degree polynomials.

Let \(\Lambda_n=\{1/k-r/n:r\in\mathbb Z,\ |1/k-r/n|\le a/4\}\). Its elements are distinct, in \([-a/4,a/4]\), and its cardinality \(M_n\) is at least \(c_k n\) for all sufficiently large \(n\), because the interval of eligible integers has length \(an/2\). Define the finite-dimensional space
\[
        \mathcal V_n=\operatorname{span}_{\mathbb C}
          \left\{\exp\left(\sum_{j=1}^q\lambda_j u_j\right):
                       \lambda_j\in\Lambda_n\right\}.
\tag{11}
\]
Every element has weighted continuous function \(W(u)g(u)\) tending to zero at infinity (the exponents are uniformly inside the decay of the product weight). By (9),(10), multiplication of \(G(u)\in\mathcal V_n\) by \(e^{-\bar\tau}\) produces a homogeneous degree-\(n\) polynomial in the original \(z_i\).

### 3.2. Approximate all low Fourier modes by the grid

Let \(T=(a/\pi)\log n\). For each real \(\xi=(\xi_1,\dots,\xi_q)\in[-T,T]^q\), Section 2 gives one-variable approximants \(Q_j\) in the span of \(e^{\lambda u_j}\) with \(\lambda\in\Lambda_n\), with
\[
      \|e^{i\xi_j\,\cdot}-Q_j\|_a\le\varepsilon_n,
      \qquad \varepsilon_n=2e^{-c'_k\sqrt n}.
\tag{12}
\]
We allow the factor 2 to avoid any issue of attainment of the distance. In fact the finite-dimensional subspace is closed and a nearest approximant exists, but that is not needed. Also \(\|Q_j\|_a\le1+\varepsilon_n\), since the mode has weighted norm one.

The product \(\prod_j Q_j(u_j)\) belongs to \(\mathcal V_n\). A telescoping difference of products, factoring the multiplicative weight \(W\), gives
\[
 \left\|e^{i\xi\cdot u}-\prod_j Q_j(u_j)\right\|_W
     \le q\varepsilon_n(1+\varepsilon_n)^{q-1}
     \le C_k e^{-c'_k\sqrt n}.
\tag{13}
\]
For example the term replacing the \(j\)-th factor is bounded by its weighted error times the weighted norms of all other factors, and each untouched mode has norm one. This yields a bound on the weighted distance of every low Fourier mode to the same fixed space \(\mathcal V_n\), uniform in \(\xi\).

### 3.3. Bandlimited smoothing and weighted approximation of \(f\)

Choose a nonnegative Schwartz function \(\rho\) on \(\mathbb R^q\) with \(\int\rho=1\) and Fourier transform supported in \([-1,1]^q\). Such a kernel exists explicitly: take any nonzero smooth compactly supported Fourier bump in the half cube \([-1/2,1/2]^q\), take its inverse Fourier transform \(\psi\) (Schwartz), and set \(\rho=|\psi|^2/\int|\psi|^2\). Its Fourier transform is a constant times the convolution of the bump and its reflected conjugate, so has the stated support. Nonnegativity and integral one also give \(|\widehat\rho|\le1\).

Set \(\rho_T(u)=T^q\rho(Tu)\), and \(f_T=f*\rho_T\). Since \(f\) is globally Lipschitz,
\[
 \|f-f_T\|_\infty
 \le\int |f(u)-f(u-v)|\rho_T(v)\,dv
 \le\frac{\operatorname{Lip}(f)}{T}\int |v|\rho(v)\,dv
 \le C_k/T.
\tag{14}
\]
Both functions have weighted product norm finite, and \(W\le1\), so (14) is also a weighted estimate. By (7), \(f\) is integrable; hence \(\widehat f\) is bounded in modulus by \(\|f\|_1\), and
\(\widehat f_T(\xi)=\widehat f(\xi)\widehat\rho(\xi/T)\) is supported on \([-T,T]^q\) with integrable absolute value at most \(C_k T^q\) in total. Fourier inversion therefore gives
\[
       f_T(u)=(2\pi)^{-q}\int_{[-T,T]^q}
              \widehat f(\xi)\widehat\rho(\xi/T)e^{i\xi\cdot u}\,d\xi
\tag{15}
\]
pointwise (the inverse is continuous and agrees almost everywhere, and \(f_T\) is continuous).

Here (15) is equally an integral in the Banach space \(C_W\) of continuous complex functions with \(Wg\in C_0(\mathbb R^q)\) and norm \(\|\cdot\|_W\). Indeed \(\xi\mapsto e^{i\xi\cdot u}\) is continuous in this weighted norm, since
\[
 \sup_u W(u)|e^{i\xi\cdot u}-e^{i\eta\cdot u}|
       \le|\xi-\eta|\sup_u W(u)|u|<\infty
\]
with the final bound proportional to \(|\xi-\eta|\), due to exponential decay of \(W\). The coefficient of each mode in (15) is continuous with compact support. Thus the integral is a norm limit of Riemann sums. Passing to the quotient \(C_W/\mathcal V_n\) (closed finite-dimensional subspace), its norm is at most the integral of the individual quotient norms times the coefficient modulus. By (13),
\[
        \operatorname{dist}_W(f_T,\mathcal V_n)
                        \le C_k T^q e^{-c'_k\sqrt n}.
\tag{16}
\]
This argument avoids any need to choose the Fourier-mode approximants measurably; one could instead approximate the integral by finite sums, using (13) separately for each mode in a given sum.

Combining (14),(16) with \(T=(a/\pi)\log n\), we obtain a \(G_n\in\mathcal V_n\) such that
\[
                        \|f-G_n\|_W\le C_k/\log(n+1)
\tag{17}
\]
for all sufficiently large \(n\); the term \(T^q e^{-c'_k\sqrt n}\) is negligible compared to \(1/\log n\). Taking the real part retains the space with real coefficients because all exponentials in (11) are real on real \(u\), and does not increase the error for real \(f\). Thus \(G_n\) may be chosen real.

### 3.4. Return to homogeneous polynomials and zero coordinates

By (9)–(11), the function
\[
          P_n^{(k)}(z)=e^{-\bar\tau}G_n(u)
\]
on the positive orthant is a real homogeneous polynomial of degree \(n\) in the original variables. On the same orthant,
\[
   \min_i z_i^n=e^{-\bar\tau}f(u),\qquad
   \max_i z_i^n=e^{-\bar\tau}e^{-\min_i s_i}.
\]
Consequently, using (8),(17),
\[
 \frac{|P_n^{(k)}(z)-\min_i z_i^n|}{\max_i z_i^n}
        = w_0(u)|G_n(u)-f(u)|
        \le W(u)|G_n(u)-f(u)|\le C_k/\log(n+1).
\]
This is (4) on the positive orthant. Write it in its undivided form (4): both sides are continuous on the entire closed nonnegative orthant, since \(P_n^{(k)}\) is a polynomial and min/max are continuous. Approximating any nonnegative vector by positive vectors therefore extends (4) to vectors with zero coordinates, including the all-zero vector. There is no logarithmic coordinate singularity in the resulting polynomial or inequality. This completes the lemma.

## 4. Inclusion–exclusion gives maximum powers and symmetric polytopes

For any nonnegative numbers \(b_1,\ldots,b_m\),
\[
 \max_i b_i=\sum_{\varnothing\ne S\subseteq[m]}(-1)^{|S|+1}\min_{i\in S}b_i .
\tag{18}
\]
One direct proof is to integrate the indicator of the union of intervals \([0,b_i]\) using inclusion–exclusion; intersections have lengths equal to the corresponding minima. Apply (18) with \(b_i=z_i^n\). For each subset \(S\), use the preceding polynomial \(P_n^{(|S|)}\) in its variables (choose any fixed ordering), with exact singleton powers. Define the real polynomial in \(m\) variables
\[
             L_{m,n}(z)=
          \sum_{\varnothing\ne S\subseteq[m]}(-1)^{|S|+1} P_n^{(|S|)}(z_S).
\]
Every term is homogeneous of the same total degree \(n\). By (4), (18), and the triangle inequality, for \(z_i\ge0\)
\[
 \left|L_{m,n}(z)-\max_i z_i^n\right|
   \le\sum_{\varnothing\ne S}\frac{C_{|S|}}{\log(n+1)}\max_{i\in S}z_i^n
   \le\frac{C_m'}{\log(n+1)}\max_{i\le m} z_i^n.
\tag{19}
\]
The constants depend only on the finite number \(m\). For small \(n\) before the finitely many subset lemmas apply, simply take the zero polynomial and enlarge \(C_m'\); thus the inequality holds for all integers \(n\ge1\), with no blowup at \(n=1\) because \(\log(n+1)>0\).

For the symmetric convex polytope \(K\), origin is in the interior and the supporting halfspaces of opposite facet pairs have the form \(|\ell_i(x)|\le1\) after rescaling their positive offsets. Intersection over the facets gives the polytope, and its gauge is \(p_K(x)=\max_i|\ell_i(x)|\). Substituting \(z_i=\ell_i(x)^2\ge0\) into (19) gives
\[
          H_{2n}(x)=L_{m,n}(\ell_1(x)^2,\ldots,\ell_m(x)^2).
\]
It is a real homogeneous polynomial of degree \(2n\) in the original variables (each monomial in the \(z_i\) has total degree \(n\), and each substituted form has degree two), and \(\max_i z_i^n=p_K(x)^{2n}\). Thus (19) becomes exactly (1). In particular on \(\partial K\) this polynomial approximates 1 with error at most \(C_m'/\log(n+1)\). For any consecutive degrees \(N,N+1\) with \(N\ge1\), choose the even one \(2n\in\{N,N+1\}\), take \(H_{2n}\) as that term and zero for the other. Since \(\log(n+1)\) and \(\log(N+1)\) differ by at most an absolute multiplicative factor in this range, (2) follows. This also handles parity and the original square diamond case, which is linearly equivalent to the unit square, but the proof directly covers both as special polytopes.

## 5. Verification of exact prior/lower scope

The matching lower bound we invoke is already proved by Claude and Cinna Davis, Dec27 2026, actual primary source https://itsdavis.com/solved-conjectures/results/kroo-lower-bound-corners/proof/ . Its statement covers any origin-symmetric convex body with a corner, and explicitly identifies every symmetric convex polytope as a special case. Their proof uses a second-difference estimate and yields \(\mathcal E_N(K)\ge c_K/\log N\) for \(N\ge2\); it does not construct a matching upper bound. We claim the new upper (1)–(2), hence the sharp order *together with* that prior lower theorem.

Króo–Szabados, *Approximation by lacunary Bernstein and self-reciprocal polynomials*, Acta Sci. Math. (Szeged) 60 (1995), 467–486, establishes qualitative approximation on the square by self-reciprocal polynomials, with a weaker bound \(O((\log\log n)^{-1/2})\): see the actual primary PDF https://www.acta.hu/download.phtml?id=2324, Theorem 3, printed p. 475, equation (14), and Corollary 2, printed p. 478, explicitly giving this rate for the constant function. Their Lemma 6 invokes a weighted exponential approximation but the subsequent truncation yields the stated weaker bound. We do not claim qualitative square or polytope approximation. The 2023 Kroó survey pp.7–8 states the expectation just before Problems 3–4 that the best approximation on polytopes plausibly has only a logarithmic rate, and poses the logarithmic lower bound. The new proof gives a uniform-in-shape bound for fixed number of opposite facets and supplies the matching logarithmic upper. The Colbrook 2026 theorem is general qualitative density and does not state this fixed-facet sharp rate. The Davis C^{1,1} Jackson theorem addresses a different boundary-regularity class and does not supply this corner upper bound.

We do not claim the one-dimensional weighted dual argument (3) as a general first theorem on weighted Müntz or exponential approximation; the strip Blaschke bound is an application of classical analytic function theory. The new content is its tensorized use with an exact interior simplex grid of homogeneous monomial exponents, approximate identity and minimum/maximum decomposition to yield (1). 


## Final independent verification receipt (Jan 1, 2027)
Root, prior and discovery independently cold reconstructed the exact proof; all report HARD. Prior directly inspected the Dec 27 Davis lower, Colbrook qualitative theorem, and the earlier Kroó–Szabados quantitative scope as above. Fresh live WRS 14,045 / AIRR 5,298 broad Kroó/homogeneous polynomial/Gevrey aliases yielded zero. The new content remains only the matching upper and uniform-in-number-of-facets bound, not the lower or qualitative density.

