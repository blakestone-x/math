# Arbitrarily many inflection points in positive self-decomposable densities: a counterexample to Simon's finite-order bell-shape conjecture

Candidate for independent review, 26 December 2026. Primary: Thomas Simon, *Positive stable densities and the bell-shape*, Proc. Amer. Math. Soc. 143 (2015), 885–895, arXiv:1302.0956, https://arxiv.org/pdf/1302.0956, §3.2 printed p10 Conjecture 2. The paper defines the positive self-decomposable law with zero drift and Laplace transform
\[
P(s)=\exp\{-\int_0^\infty (1-e^{-s x})k(x)\,dx/x\}
\]
for a nonnegative nonincreasing spectral function k. It conjectures that if \(k(0+)>n+1\), all derivatives through order n have exact alternating sign profiles, in particular the i-th derivative changes sign exactly i times on (0,∞). The cited smoothness theorem guarantees C^n regularity with derivatives vanishing at the endpoints in this regime. The conjecture is false for every integer n≥2, even in a family with real-analytic strictly decreasing spectral functions on (0,∞).

## Theorem
For every integer n≥2 and integer M≥1 there is a positive self-decomposable law with zero drift and nonnegative decreasing spectral function \(k\) with \(k(0+)>n+1\), whose density \(f\) has a C^n extension by zero on the negative axis, all derivatives of orders \(\le n\) vanish at zero and infinity, and \(f''\) has at least \(2M+2\) sign changes on (0,∞). In particular, even the case n=2 of Simon's Conjecture 2 fails with at least four sign changes for f''. There is no upper bound on the number of inflection sign changes from the size of \(k(0+)\) and the regularity of the spectral function alone.

One explicit parametric family of spectral functions is
\[
k_{\epsilon}(x)=K e^{-x/\epsilon}+\sum_{i=1}^M a_i\mathbf1_{0<x<L_i},
\]
where \(K=n+2\), \(0<A:=\sum_i a_i<1\), \(a_i>0\), \(1<L_1<\cdots<L_M<2\), and all sufficiently small \(\epsilon>0\) (depending on chosen parameters) work. Here \(k_\epsilon(0+)=K+A\) can be fixed independently of M by choosing all \(a_i=A/M\). The step terms may further be replaced by analytic strictly decreasing sigmoid terms, preserving all conclusions with sufficiently narrow transitions and fixed \(\epsilon\). No explicit numerical upper bound on \(\epsilon\) or transition width is needed or asserted.

We use the classical positive self-decomposability spectral criterion (for completeness, the Laplace quotient at scale c∈(0,1) is an infinitely divisible Laplace transform with Lévy density [k(x)−k(x/c)]/x≥0), uniqueness of Laplace transforms, and elementary distributional convolution. The generalized Dickman density delay equation for a single threshold is classical; see Caravenna, Sun and Zygouras, *The Dickman subordinator, renewal theorems, and disordered systems*, Ann. Appl. Probab. 29 (2019), Appendix B, https://fcaraven.github.io/download/papers/levy-dickman_final.pdf . We give the elementary multithreshold version rather than claim novelty for that equation.

## 1. A multithreshold Dickman law

Let \(k_0(x)=\sum_i a_i\mathbf1_{0<x<L_i}\) and let \(Y\) be the driftless subordinator value at time 1 with Lévy density \(k_0(x)/x\). This is a legitimate finite-mean positive law since \(\int (1\wedge x) k_0(x)\,dx/x<∞\), and nonincreasing \(k_0\) gives self-decomposability. The Lévy exponent tends to infinity as s→∞ because \(k_0=A>0\) on (0,1), so \(P(s)\to0\); hence Y has no atom at zero. Also \(P(s)\) has derivative \(-P'(s)=P(s)\int_0^\infty e^{-sx}k_0(x)\,dx\) since \(\int k_0\) finite. If \(\pi\) is the law of Y, uniqueness of Laplace transforms of finite measures gives
\[
x\pi(dx)=(\pi*(k_0(x)dx))(dx).
\]
The right side is absolutely continuous by convolution with an integrable density, so π is absolutely continuous off zero and has no zero atom. Write its density \(p\), extended as zero for x≤0. The measure identity becomes, almost everywhere,
\[
x p(x)=\sum_i a_i\int_{(x-L_i)_+}^{x}p(y)\,dy. \tag{1}
\]
The right side is continuous in x>0 (absolute continuity of indefinite integration of L1 density). Thus division by x gives a continuous nonnegative representative p on (0,∞), satisfying (1) everywhere there. On each open interval avoiding the threshold points L_i, differentiating (1) using continuity at positive arguments (and zero lower endpoint constant if x<L_i) gives
\[
x p'(x)=(A-1)p(x)-\sum_{i:\,L_i<x}a_i p(x-L_i). \tag{2}
\]
This is the finite collection of delay terms, an elementary specialization of Steutel's equation.

On (0,1), the sum in (2) vanishes and the solution is \(p(x)=C x^{A-1}\). Here \(C>0\): the Poisson construction splits jumps into sizes ≤r and >r for \(0<r<1\). No jumps >r has positive probability because their Lévy measure finite. The independent small jumps have mean \(\int_0^r k_0(x)\,dx=Ar\), so for r sufficiently small Markov gives positive probability their sum is <1. There is no zero atom, so \(\pi((0,1))>0\), forcing C>0. Equivalently the standard generalized Dickman formula gives this initial power law. The same differential equation holds all the way up to \(L_1\). Since A<1, \(p'(x)<0\) and \(p''(x)>0\) there.

For each x∈(1,2), p(x)>0 by (1): since each \(L_i>1\), the integral lower limit \((x-L_i)_+<1\), while upper x>1, so it includes a nonempty interval inside (0,1), where p positive. On (1,2) except at the threshold points, every delayed argument that occurs in (2) is in (0,1) and p is smooth there by the initial formula. Hence p is C² on these intervals, \(p'<0\) by (2), and a second differentiation yields
\[
x p''(x)=(A-2)p'(x)-\sum_{i:\,L_i<x}a_i p'(x-L_i)>0. \tag{3}
\]
Indeed each displayed p' is strictly negative, A−2<0, and a_i>0. Thus p is strictly convex between all the thresholds up to 2, while remaining strictly decreasing.

## 2. Each threshold causes a concavity cusp

Fix i and write L=L_i. On the immediate left of L, p' has a finite limit by (2): p continuous at L, all delayed positive arguments from previous thresholds have positive finite limits, and threshold i itself does not occur. Thus \(p(L)-p(L-h)=O(h)\) as h↓0. On the immediate right of L, choose h smaller than all distances to other thresholds and 2−L. The new delayed term from i in (2) is \(a_i C (x-L)^{A-1}\); all other terms are bounded as x↓L. Therefore
\[
p'(L+t)=-\frac{a_i C}{L+t}t^{A-1}+O(1),\qquad t\downarrow0 .
\]
Because A>0 the derivative singularity is integrable. The density continuous at L, so integrating on [L+δ,L+h] and letting δ↓0 gives
\[
p(L+h)-p(L)=-\frac{a_i C}{A L}h^A+O(h).
\]
For the stated remainder, the difference of reciprocals is O(t), and its contribution O(h^{A+1}) is O(h) for small h. Since A<1, h^A dominates h, hence for all sufficiently small h,
\[
p(L-h)-2p(L)+p(L+h)<0. \tag{4}
\]
Thus despite strict convexity between thresholds, each threshold has arbitrarily small negative symmetric second finite difference, and no adjacent threshold cancellation. Choose once and for all disjoint intervals [L_i−h_i,L_i+h_i] within (1,2) with property (4).

In each gap before, between and after these selected intervals, pick a nondegenerate closed interval inside a region of strict convexity (3), with its midpoint b and half-width h. Require the first such interval to lie between 3/4 and 1, which is strictly before L_1; subsequent intervals lie between the successive cusp intervals, and the last before 2. Every convex triple x−h,x,x+h satisfies strictly positive second difference by strict convexity. In ascending order these finite fixed witnesses alternate as
\[
+\,, -\,, +\,, -\,, \ldots,-\,,+
\]
with M negative signs.

## 3. Gamma smoothing gives a regular counterexample with many actual sign changes

Let \(G_\epsilon\) be independent gamma of integer shape \(K=n+2\) and scale \(\epsilon\), i.e. density
\[
g_\epsilon(x)=\frac{x^{K-1}e^{-x/\epsilon}}{\Gamma(K)\epsilon^K}\mathbf1_{x>0}.
\]
The gamma Laplace exponent has spectral \(K e^{-x/\epsilon}\), so \(Y+G_\epsilon\) is positive self-decomposable with the asserted \(k_\epsilon\), drift zero. In particular \(k_\epsilon(0+)=K+A>n+1\). For fixed \(\epsilon>0\), the gamma density extension has bounded continuous derivatives through order K−2=n, all vanish at zero and infinity; convolution \(f_\epsilon(x)=E[g_\epsilon(x-Y)]\) has the same C^n regularity by dominated differentiation and endpoint vanishing (bounded convergence at infinity; at zero, support nonnegative gives all derivatives up to n zero). It is positive at every x>0 because \(\pi((0,x))>0\) by the initial power density. Thus any finite-order smoothness or endpoint conditions needed in the conjecture are met.

For every fixed x>0 the density tends to p(x) as \(\epsilon↓0\), since
\[
f_\epsilon(x)=\int_0^\infty g_\epsilon(y)p(x-y)\,dy .
\]
Choose δ∈(0,x) small; p continuous and hence uniformly close to p(x) on [x−δ,x]. The gamma mass in [0,δ]→1, and the integral over y>δ is at most \(\sup_{y>δ}g_\epsilon(y)\int p(x-y)dy\le\sup_{y>δ}g_\epsilon(y)\to0\) by explicit gamma formula. Let δ↓0. This avoids any global boundedness of the initial p. Therefore all the finitely many strict second-difference signs from §2 persist simultaneously for sufficiently small \(\epsilon\). A C² function with a signed symmetric second difference has f'' of that sign somewhere in its open triple interval, by the integral identity
\[
f(x-h)-2f(x)+f(x+h)=\int_{-h}^{h}(h-|t|) f''(x+t)dt .
\]
The ordered disjoint intervals from §2 thus yield f'' points with signs +,-,+,...,-,+, producing 2M sign changes.

We also have two extra initial signs before that entire witness list. Fix x1=1/4,x2=1/2. Since p(x1)>p(x2)>0, for sufficiently small \(\epsilon\) the same strict inequality holds for \(f_\epsilon\). Because \(f_\epsilon(0)=f_\epsilon'(0)=0\), the mean value theorem first gives a point u∈(0,x1) with \(f_\epsilon'(u)>0\), then a later v∈(x1,x2) with \(f_\epsilon'(v)<0\). Applying the theorem to f' on (0,u) and (u,v) gives ordered points with \(f_\epsilon''>0\) and then \(f_\epsilon''<0\), both before x2. The initial positive convex triple of §2 lies beyond 3/4, so these are separate from it. Altogether, there are 2M+3 ordered points where f'' alternates \(+,-,+,-,\ldots,-,+\), i.e. at least 2M+2 sign changes. This directly contradicts the source required \(\{a_2\}=0+0-0+0\) for all n≥2.

## 4. Strictly decreasing analytic spectral functions, same fixed finite \(k(0+)\) band

Fix the parameters and one sufficiently small \(\epsilon>0\) as above. For \(\eta>0\) replace each step term by the real-analytic decreasing sigmoid \(a_i/(1+\exp((x-L_i)/\eta))\) for x>0, and call the resulting spectral \(k_{\epsilon,\eta}\). The sum with the gamma term is positive strictly decreasing and analytic on (0,∞), with \(k_{\epsilon,\eta}(0+)>K>n+1\), and bounded by K+A uniformly in M. The same desired number of sign changes will hold for narrow \(\eta\).

Indeed let \(Y_\eta\) be the driftless ID law with just the sigmoid spectral sum. Its Lévy condition holds since terms bounded near zero and exponential at infinity. The Laplace exponents converge to those of Y by dominated convergence: for \(0<\eta≤1\), bound each sigmoid by 1 on x≤2 and by \(e^{-(x-L_i)}\) on x>2. Multiply by (1−e^{-sx})/x, bounded by s near zero and by 1/x at infinity. Pointwise convergence except threshold points suffices, and Laplace convergence to a probability law gives \(Y_\eta\Rightarrow Y\). Since the fixed gamma density \(g_\epsilon\) is bounded continuous and so are derivatives through n, \(f_{\epsilon,\eta}^{(j)}(x)=E[g_\epsilon^{(j)}(x-Y_\eta)]\to E[g_\epsilon^{(j)}(x-Y)]\) for each fixed x and 0≤j≤n. In particular all finitely many actual strict signs at the selected f'' witness points persist for small enough \(\eta\). Endpoint properties follow as before; the law has the stated analytic spectral kernel. This removes any objection to jumping k, and allows a fixed upper bound on k(0+) while M is arbitrarily large. For precisely constant finite k(0+) rather than a uniform band, one may choose coefficients \(a_i(\eta)=a_i(1+\exp(-L_i/\eta))\), dividing by the sigmoid value at zero: the spectral sum then has exact total A at zero and converges by the same argument (these rescaling factors tend1 and stay bounded). Alternatively the original step family already has exactly K+A.

## 5. Prior context and exact scope

The exact primary Conjecture 2 is the finite-order statement; n=0,1 are not contradicted (unimodality is classical). All n≥2 are contradicted, with arbitrary multiple curvature reversals despite sufficient smoothness. We do not claim novelty of a density derivative definition, self-decomposable spectral criterion, convolution smoothing, Steutel equation, or ordinary Dickman law. The original author's Conjecture 1 about infinite k(0+) and all-order bell-shape has a separate later comprehensive prior: Kwaśnicki–Simon, *Characterisation of the class of bell-shaped functions*, arXiv1910.07752, Math. Z.301 (2022)2659–2683, Theorem1.3 and its transform representation. This supplies necessary analytic/level-crossing constraints on all-order bell-shaped laws and can itself give counterexamples to Conjecture 1 (e.g. a positive SD law with a genuine discontinuity in its Lévy density and k(0+)=∞ cannot have that representation). We are not counting or claiming a new all-order characterization or first disproof of Conjecture1. Our finite-order sign-change theorem is stronger in a distinct direction and does not follow merely from failure of full bell-shape. The strict sign witnesses avoid reliance on an isolated zero or ambiguity in counting tangent zeros.

Direct primary source and classical Dickman reference checked. Exact internal GitHub source ID 1302.0956 returned zero before development. Conventional exact conjecture/title and Dickman/second derivative/self-decomposable curvature search found classical Dickman analysis and the 2019 all-order characterization, no directly matching arbitrary finite-order obstruction. Priority remains provisional pending independent gate, no human peer review or Lean formalization asserted. No external dissemination undertaken.
