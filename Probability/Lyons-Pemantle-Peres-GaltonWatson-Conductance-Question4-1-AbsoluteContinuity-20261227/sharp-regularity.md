# Sharp Sobolev regularity of Galton–Watson escape law

**Candidate companion, 27 December 2026.** Depends on independently audited conductance AC/Fourier parent paper.md (21110 B). New proof below requires separate cold audits.

**Prior boundary:** Alex Perlin, MIT PhD 2001, *Probability Theory on Galton–Watson Trees*, handle https://hdl.handle.net/1721.1/8673 , already proved bounded density for effective unit conductance with bounded offspring always ≥2, as explicitly stated by Lyons–Peres *Probability on Trees and Networks* §17.11 after Theorem17.32 (author book https://rdlyons.pages.iu.edu/prbtree/book_corr.pdf#page=602 and book_pb.pdf#page=605). Perlin's full thesis was not accessible via the ordinary handle route, so no claim about its higher smoothness or any biased result. See exact attribution addendum prior-addendum.md (2716 B). The present companion strengthens the candidate parent from AC to sharp global Sobolev regularity in specific classes; does not claim discovery of bounded density in Perlin's subclass. Current priority of higher regularity remains provisional.

## 1. Statements

Let \(\nu\) be the nontrivial law of the bounded escape variable \(X=C_\lambda/(\lambda+C_\lambda)\) on survival, as in the parent theorem. Equivalently,
\[
X\stackrel d=g_\lambda\left(\sum_{i=1}^K X_i\right),\quad
g_\lambda(u)=u/(\lambda+u),
\]
with iid copies independent of nonconstant K≥1 of finite mean. Assume either

- **A:** \(K\ge2\) almost surely, any fixed transient \(0<\lambda<\mathbb EK\); or
- **B:** \(\lambda=1\) (unit edge conductance), K≥1 arbitrary, sometimes ≥2.

For each real \(s\ge0\), if \(\mathbb E K^{3/4+3s/2}<\infty\), then
\[
\boxed{\nu \text{ has a density in }H^s(\mathbb R).}
\]
The assertion includes a density on the entire real line, extended by zero off [0,1], not merely regularity inside the support. In particular finite mean alone suffices for \(s=1/6\) and hence \(L^3\). For offspring with moments of all positive orders (in particular bounded offspring under either A or B), \(\nu\) has a \(C^\infty\) density of compact support on \(\mathbb R\). For bounded offspring the actual conductance also has a \(C^\infty\) compactly supported density, since the escape-to-conductance coordinate change is a smooth diffeomorphism on a compact interval bounded away from one. For unbounded offspring, the actual conductance has an \(L^3\) density under this finite-mean theorem; no claim of the same sharp global Sobolev threshold for its different, unbounded coordinate.

The finite-mean escape-coordinate threshold \(1/6\) and associated \(L^3\) target are **sharp universally even in subclass A with λ=1**: a single explicit nonconstant offspring distribution, always ≥2 and of finite mean, has escape density not in \(H^s\) for any \(s>1/6\) and not in \(L^p\) for any \(p>3\). No optimality for the sufficient higher offspring moment \(3/4+3s/2\) is asserted beyond finite mean.

If \(p_0>0\) in the original branching law, take K as infinite-child offspring on survival as in the parent. Case A requires the pruned K≥2, usually not true when original extinction probability is positive; case B does apply to that pruned law at λ=1. For non-unit bias and positive unary probability we retain the parent AC result but assert no global Sobolev threshold here.

## 2. Fourier and convolution density estimates

From the exact parent proof via Li's stationary-measure theorem, there exist \(c,\eta>0\) with
\[
|\widehat\nu(t)|\le c(1+|t|)^{-\eta}.
\]
Write \(\varphi(t)=\widehat\nu(t)\). Always \(|\varphi(t)|\le1\); for some \(t_0,c_0>0\),
\[
|\varphi(t)|\le e^{-c_0t^2}\quad(|t|\le t_0).
\]
Indeed X is bounded, and nonconstant (otherwise its positive constant value in the recursion would force K deterministic). Its variance \(\sigma^2>0\); expanding \(|\varphi(t)|^2\), the characteristic function of X−X', yields \(1-\sigma^2 t^2+O(|t|^3)\). Also \(|\varphi(t)|<1\) for \(t\ne0\): equality would make \(e^{itX}\) a constant a.s. and hence \(|\varphi(jt)|=1\) for every positive integer j, contradicting Fourier decay. By continuity and decay, \(\sup_{|t|\ge t_0}|\varphi(t)|\le \rho<1\).

For fixed integer \(r\ge0\), and all sufficiently large k depending on r, the k-fold convolution has density \(f_k\in H^r(\mathbb R)\), supported on [0,k]. For \(0\le j\le r\),
\[
\|f_k^{(j)}\|_2^2=\text{const}\int |t|^{2j}|\varphi(t)|^{2k}dt
\le C_j k^{-j-1/2}.
\tag{1}
\]
Proof: the region \(|t|\le t_0\) is bounded by the Gaussian integral \(C_j k^{-j-1/2}\); on its complement choose once \(k_0\) with \(\int_{|t|\ge t_0}|t|^{2r}|\varphi(t)|^{2k_0}dt<\infty\) (possible by (F), also account for |t|<1 by fixed t0). Then the remaining factor is bounded \(\rho^{2(k-k_0)}\), exponentially small. Plancherel yields the density and (1), since a finite measure with Fourier transform in \(L^2\) is represented by its inverse-transform \(L^2\) function: pair with Schwartz tests and use uniqueness of distributions. The derivative claims are in weak \(L^2\) sense and define global Sobolev memberships, including support endpoints.

## 3. Exact nonlinear Jacobian estimates for large offspring

Let \(\omega_k=(g_\lambda)_*(\nu^{*k})\) be the conditional escape law given K=k. The density for sufficiently large k is
\[
F_k(y)=f_k(u)/g_\lambda'(u)=B(u) f_k(u),\qquad
u=g_\lambda^{-1}(y),\quad
B(u)=\frac{(\lambda+u)^2}{\lambda}.
\]
It is understood to be zero outside \([0,g_\lambda(k)]\). Here \(dy=B(u)^{-1}du\), \(d/dy=B(u)d/du\) on the support interval. To justify this also weakly at the endpoints, extend \(g_\lambda\) from a neighborhood of [0,k] to a global smooth increasing bi-Lipschitz diffeomorphism as in the parent; pushforward of the compactly supported Sobolev density is the usual global weight-composition formula. Approximation by smooth functions supported within a fixed slightly enlarged compact interval and standard Sobolev continuity justify the derivative formula below; boundary jumps are not introduced by the change of variables.

For each integer r≥0,
\[
\left(\frac d{dy}\right)^rF_k(y)
= (B(u)d/du)^r[B(u)f_k(u)]
=\sum_{j=0}^r P_{r,j}(u) f_k^{(j)}(u),
\]
where \(P_{r,j}\) is a polynomial in u of degree at most \(r+j+2\), coefficients depending on r and λ but not k. This follows by induction from \(P_{0,0}=B\): differentiating its coefficient and multiplying by B increases degree by at most one; differentiating f and multiplying increases degree by at most two while the derivative index increases by one.

Since \(B(u)^{1/2}=(\lambda+u)/\sqrt\lambda\), on [0,k]
\[
\sup |P_{r,j}(u)|/\sqrt{B(u)}\le C_{\lambda,r}(1+k)^{r+j+1}.
\]
Change variables in the derivative L² norm and use (1):
\[
\|F_k^{(r)}\|_2\le C_r\sum_{j=0}^r k^{r+j+1} k^{-j/2-1/4}
\le C_r k^{3r/2+3/4}.
\tag{2}
\]
All lower derivatives also obey that last bound, so \(\|F_k\|_{H^r}\le C_r k^{3r/2+3/4}\). For fractional real \(s\ge0\), interpolate between neighboring nonnegative integer exponents directly by Hölder in the Fourier norm:
if \(s=r+\theta\), \(0<\theta<1\),
\(\|F_k\|_{H^s}\le\|F_k\|_{H^r}^{1-\theta}\|F_k\|_{H^{r+1}}^\theta\).
Thus for fixed \(s\) and all sufficiently large k,
\[
\boxed{\|\omega_k\|_{H^s}\le C_s k^{3/4+3s/2}.}
\tag{3}
\]
This is a uniform estimate in large k with the correct Jacobian power; it does not require \(\nu\) itself already to have an H^s density.

## 4. Bootstrap the entire distribution, not just a component

For fixed target \(s\ge0\), choose a sufficiently large integer \(k_0\) for (3). The high-offspring part
\(\zeta_{\rm high}=\sum_{k\ge k_0}p_k\omega_k\) belongs to \(H^s\), by the assumed moment and triangle inequality in the complete Hilbert norm (convergence in distributions matches the finite-measure mixture).

For each fixed \(2\le k<k_0\), if \(\nu\in H^v\) for any real v then \(\nu^{*k}\in H^{v+\eta}\) by the parent Fourier decay, treating one factor \(\widehat\nu\) as the input Fourier transform and another as the bounded decaying multiplier; the other factors have modulus≤1. The compact-coordinate map \(g_\lambda\) preserves this Sobolev membership. Here we need that smooth bi-Lipschitz global extensions with bounded derivatives of all fixed orders and inverse derivatives preserve \(H^u\) under pushforward for any fixed real u. For completeness: composition on nonnegative integer orders follows by chain rule and change of variables, and multiplication by smooth bounded functions with bounded derivatives to that order follows by Leibniz. Fractional orders interpolate, or use the equivalent fractional difference norm for highest integer derivatives; for an exponent between 0 and 1, multiplication by bounded Lipschitz coefficient is bounded by splitting the difference and integrating, and composition follows from metric and Jacobian comparison. Negative orders follow by duality for pushforward. The constants depend only on a finite number of derivative bounds and the uniform positive derivative lower bound (polynomially under these estimates when the order is fixed). Such a diffeomorphism exists as described in the parent for every fixed k. Only finitely many low k appear here, so no growth cost over them.

Thus the low-offspring part \(\zeta_{\rm low}=\sum_{2\le k<k_0}p_k\omega_k\) belongs to \(H^{v+\eta}\) whenever \(\nu\in H^v\). For both pieces combined,
\[
\zeta=\sum_{k\ge2}p_k\omega_k\in H^{\min(s,v+\eta)}.
\tag{4}
\]
We may start with \(v=-3/4\) since any finite measure is in that space. If \(p_1=0\), then \(\nu=\zeta\). By finitely iterating (4), we get \(\nu\in H^s\). This proves subclass A for every fixed positive transient bias.

### Unit bias unary extension

Now let λ=1 and allow \(p=p_1>0\); necessarily p<1. The recursive equation is
\(\nu=p\,g_*\nu+\zeta\), \(g(u)=u/(1+u)\), so iterate positivity:
\[
\nu=\sum_{j=0}^\infty p^j (g^{\circ j})_*\zeta.
\tag{5}
\]
The remainder after j iterations is a probability submeasure of mass \(p^{j+1}\to0\), so this equality holds in total variation. All source measures have support in [0,1]. For \(j\ge1\), \(g^{\circ j}(u)=u/(1+ju)\), with \(g^{\circ0}\) identity.

For every fixed real Sobolev order u, the pushforward norms of these iterates on distributions supported on [0,1] are bounded by a polynomial in \(1+j\). To verify it, extend the iterate to a smooth increasing global diffeomorphism by extending its positive derivative \((1+jx)^{-2}\) from a neighborhood of [0,1], taking the derivative equal to one outside a larger interval, with smooth cutoff on the left of width proportional to \(1/(1+j)\) to stay away from the pole −1/j, and on the right of fixed width. More explicitly choose a cutoff equal 1 on \([-1/(8(1+j)),\, 1+1/8]\), supported inside \((-1/(4(1+j)),\,2)\), with each derivative of fixed order polynomially bounded in j (scaled fixed bump on left), and blend the original derivative with one. On the support of this cutoff, \(1+jx\ge3/4\), so the original derivative and each fixed number of its derivatives are polynomially bounded in j; the derivative is bounded below by \(c(1+j)^{-2}\). The extended derivative shares these bounds. Integrate and choose the additive constant at zero to match the original iterate on [0,1]. It is a diffeomorphism of the line, and derivatives of its inverse to any fixed order are polynomially bounded by repeated implicit differentiation, since its derivative lower bound is inverse-polynomial. The coordinate-change estimates above then yield polynomial pushforward norms for each fixed real u, including negative via duality and fractional via Hölder interpolation between integer bounds.

Consequently if \(\zeta\in H^u\), the sum in (5) converges in \(H^u\), since a geometric sequence times any polynomial is summable, and its distributional value is \(\nu\) by total-variation identity. In particular (4) implies \(\nu\in H^{\min(s,v+\eta)}\) whenever \(\nu\in H^v\). Finite iteration from -3/4 proves the same theorem in subclass B. The polynomial derivative control specifically uses unit bias; we do not extend it to other biases with unary probability.

## 5. Consequences and sharp finite-mean example

At \(s=1/6\), exponent \(3/4+3s/2=1\), so the original finite-mean assumption is sufficient. The standard Sobolev embedding on the line \(H^s\hookrightarrow L^{2/(1-2s)}\) for \(0<s<1/2\) gives \(L^3\) at s=1/6. When all offspring moments finite, apply the theorem to every integer s; by Sobolev embedding into \(C^r\) for s>r+1/2 and uniqueness of continuous representatives, the resulting density is a single \(C^\infty\) function, supported on [0,1]. For bounded K≤M the support is contained in [0,g_\lambda(M)] with \(g_\lambda(M)<1\), and the smooth inverse coordinate change gives an actual \(C_c^\infty\) conductance density. For unbounded K, the transformation \(C=\lambda X/(1-X)\) still maps \(L^3\) density to \(L^3\): if f is the escape density, the conductance density is \(f(g_\lambda(u))g_\lambda'(u)\), so its L³ norm cubed is \(\int_0^1|f(x)|^3 [g_\lambda'(g_\lambda^{-1}(x))]^2 dx\le\lambda^{-2}\|f\|_3^3\). No global high-order Sobolev assertion for this different coordinate.

To demonstrate sharpness under finite mean, take \(\lambda=1\), choose \(k_j=2^{j^2+2}\), \(j\ge1\), and let
\[
p_{k_j}=\frac{1}{4 j^2 k_j},\qquad p_2=1-\sum_{j\ge1}p_{k_j}.
\]
This is a nonconstant probability distribution with \(K\ge2\), finite mean \(2p_2+(1/4)\sum j^{-2}\). Its escape law \(\nu\) has mean \(\mu>0\) and variance at most one. Conditional on \(K=k_j\), the sum of k_j independent copies lies in
\([k_j\mu-2\sqrt{k_j},\,k_j\mu+2\sqrt{k_j}]\)
with probability at least \(3/4\) by Chebyshev. For sufficiently large j the lower endpoint is positive and of order k_j. The derivative \(g_1'(u)=(1+u)^{-2}\) is bounded above \(C_\mu k_j^{-2}\) on this interval. Hence its image \(I_j\) has length at most \(C_\mu k_j^{-3/2}\), and the mixture law obeys
\[
\nu(I_j)\ge \tfrac34 p_{k_j}.
\tag{6}
\]
If \(f=d\nu/dx\in L^p\) for fixed p>3, Hölder implies
\[
\nu(I_j)\le\|f\|_p |I_j|^{1-1/p}
\le C k_j^{-3(1-1/p)/2}.
\]
The exponent \(3(1-1/p)/2>1\), contradicting (6), since \(j^{-2} k_j^{-1}\) is asymptotically larger than any constant times \(k_j^{-1-\delta}\) with \(\delta>0\). This one law fails every p>3, including infinity. If \(f\in H^s\) for any \(s>1/6\), choose \(s'\in(1/6,\min(s,1/2))\); inclusion \(H^s\subset H^{s'}\) and the same standard Sobolev embedding would give some p>3, contradiction. Thus the universal H^{1/6} threshold is sharp even in the no-unary unit-bias case and therefore also for the broader case B.

No claim that specific higher moments are necessary for arbitrary given laws. No claim of pointwise smoothness at isolated high-K peaks when higher moments fail. No external acceptance or priority assurance.
