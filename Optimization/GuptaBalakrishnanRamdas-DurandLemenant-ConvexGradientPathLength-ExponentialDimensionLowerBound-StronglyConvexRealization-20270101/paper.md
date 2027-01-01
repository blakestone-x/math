# Strongly convex smooth realization of strict self-contracted curves and explicit exponential gradient paths

## Abstract

The length of a convex gradient trajectory, relative to its straight-line initial-to-minimizer distance, has a general upper bound of order \(2^{O(d\log d)}\), whereas standard published quadratic lower examples give order \(\sqrt d\). Much stronger exponential bounds were publicly disclosed by Bubeck and collaborators in July 2026, as discussed below; we claim no first exponential lower bound in the one-sided class. We construct globally strongly convex functions with globally Lipschitz gradient whose exact gradient-flow trajectories have length \(2^{\lfloor(d-1)/2\rfloor}\) times their initial-to-minimizer distance, and gradient-descent trajectories with constant stepsizes having ratios arbitrarily close to the same lower values. The construction combines a strictly increasing-chord lacunary helix with a strengthened convex interpolation argument. In fact every compact regular \(C^{1,1}\) strongly self-contracted curve, after reparametrization, is an exact gradient-flow path of a globally strongly convex \(C^{1,1}\) function, with its endpoint the unique minimizer. The corresponding \(C^1\) convex realization theorem of Durand-Cartagena and Lemenant is a direct antecedent; we strengthen the interpolant and endpoint regularity for the indicated class. The result is a dimension lower bound, not a lower bound polynomial in the condition number. The exponential obstruction persists for real-analytic strongly convex objectives and for a fixed stepsize equal to the reciprocal of a specified global smoothness bound.

## 1. Statements and relationship to prior results

For a differentiable convex objective \(f:\mathbb R^d\to\mathbb R\) with unique minimizer \(x_*\), the gradient-flow trajectory is the solution of

$$\dot x=-\nabla f(x),\quad x(0)=x_0,$$

and fixed-stepsize gradient descent means \(x_{k+1}=x_k-\eta\nabla f(x_k)\). Their path lengths are respectively

$$\zeta=\int_0^\infty|\dot x(t)|dt,\qquad
\zeta_\eta=\sum_{k=0}^\infty|x_{k+1}-x_k|.$$

We use global \(\mu\)-strong convexity in its usual Euclidean sense, meaning \(f-\mu|\cdot|^2/2\) is convex with \(\mu>0\), and global L-smoothness meaning \(\nabla f\) is L-Lipschitz.

**Theorem 1 (exponential dimension lower bound).** In every dimension \(d\ge3\), there exists a globally strongly convex objective \(f\) with globally Lipschitz gradient, and an initial point \(x_0\), for which

$$\boxed{\frac{\zeta}{|x_0-x_*|}=2^{\lfloor(d-1)/2\rfloor}.} \tag{1}$$

On the same objective and initial point, for every \(\epsilon>0\) all sufficiently small positive constant stepsizes \(\eta\le1/L\) give convergent gradient-descent iterates and

$$\frac{\zeta_\eta}{|x_0-x_*|}
\ge (1-\epsilon)\,2^{\lfloor(d-1)/2\rfloor}. \tag{2}$$

Consequently there is no polynomial upper bound in d alone for either path-length ratio over the class of globally strongly convex functions with globally Lipschitz gradients (with no constraint on the condition numbers). The same lower values up to any factor less than one hold on real-analytic strongly convex smooth functions. In particular, after scaling the objective, examples in (2) may use unit stepsize with a global Lipschitz-gradient upper bound one. An extra unused quadratic coordinate can make that bound exact if desired.

We prove a general realization theorem. Say a curve \(\gamma:[0,1]\to\mathbb R^d\) with nonzero constant speed is strongly self-contracted if

$$\gamma'(s)\cdot(\gamma(t)-\gamma(s))>0\quad(0\le s<t\le1). \tag{3}$$

This is the same forward tangent condition as in the theorem of Durand-Cartagena–Lemenant (after constant-speed normalization).

**Theorem 2 (strongly convex smooth realization).** Let \(\gamma\) be a regular \(C^{1,1}\) constant-speed curve on a compact interval. Condition (3) is necessary and sufficient for the existence of a globally strongly convex \(C^{1,1}\) function f and an increasing parametrization of γ on \([0,\infty)\), reaching its endpoint only at infinite time, whose image is the exact negative-gradient-flow trajectory of f and whose limiting endpoint is the unique minimizer of f.

Here and below \(C^{1,1}\) for a function on all of Euclidean space includes a global Lipschitz bound on its gradient when explicitly asserted. For a curve on a compact interval it means a Lipschitz first derivative.

The existing theorem of E. Durand-Cartagena and A. Lemenant, *Self-contracted curves are gradient flows of convex functions*, arXiv:1802.07542v1, Theorem 1.2, proves a characterization with \(C^1\) convex objective functions for \(C^{1,\alpha}\) curves with \(\alpha>1/2\); its last part imposes \(C^3\) curve regularity for the realization with endpoint minimizer and infinite time. Their technique also prescribes a scalar speed by convex Whitney extension (in particular see Lemma 4.1, Section 5 and the discussion of \(C^{1,1}\) extension in Section 1.1). We explicitly credit this prior characterization and approach. Our strengthened result for the \(C^{1,1}\) curve subclass supplies uniform quadratic supporting slack, global strong convexity and globally Lipschitz gradient, and a unique endpoint minimizer. The application to the explicit two-sided increasing-chord construction gives a self-contained exponential lower example in this stronger objective-regularity class, not a first recognition of the self-contracted/gradient-flow connection or first exponential lower bound in the general one-sided class.

In C. Gupta, S. Balakrishnan and A. Ramdas, *Path Length Bounds for Gradient Descent and Flow*, JMLR 22(68) (2021), 1–63, Section 3 and Theorem 15 treat dimension-dependent convex path-length bounds, and Theorem 18 gives a \(\sqrt d\)-order lower bound for convex functions via quadratics (including precise condition-number dependence). The source's explicitly posed question about polynomial dependence on the condition number for strongly convex functions is distinct. We do not address that question here; the condition numbers of our examples are unrestricted and can be extremely large. Our examples demonstrate the dimension obstruction under the stated strong convexity and global regularity conditions. Subsequent public disclosures by Sébastien Bubeck and collaborators in July 2026 concern the one-sided self-contracted length problem motivated by gradient flows in the unit ball: they report an earlier unpublished exponential lower construction improved to base two, with exponential upper estimates about 2.29 and 2.31. Mark Sellke and GPT-5.6 are credited with rediscovering the base-two construction. See the source below. We distinguish an independent, fully explicit regular realization theorem from these prior reported growth bounds; the exact regularity/objective class of those earlier constructions has not been established here.

## 2. Uniformly strict convex interpolation along a prescribed curve

Rescale the parameter interval to [0,1] and write \(V=|\gamma'|>0\). Let \(K\) be a Lipschitz constant of γ'. If (3) holds, it has the uniform form

$$\gamma'(s)\cdot(\gamma(t)-\gamma(s))\ge\kappa(t-s)\quad(s<t) \tag{4}$$

for some \(\kappa>0\). Indeed the divided dot product is continuous on the compact triangle after its diagonal extension by V²: the extension is immediate from the uniform continuity of γ' and the integral formula for the chord. It is strictly positive everywhere on that triangle by (3), so its minimum is positive. This also shows γ is injective.

For a large parameter \(\lambda>0\) define

$$a(s)=e^{-\lambda s}(1-s),\quad
x_s=\gamma(s),\quad g_s=-a(s)\gamma'(s),\quad
F_s=V^2\int_s^1a(r)\,dr. \tag{5}$$

These are precisely the first-jet data required for a gradient-flow speed \(ds/dt=a(s)\) along the curve. We will prove that for some \(\delta>0\),

$$
F_t-F_s-g_s\cdot(x_t-x_s)\ge \delta |t-s|^2
\quad\text{for every }s,t\in[0,1]. \tag{6}
$$

Both ordered inequalities are needed here, and ensuring uniformity near \(s=1\), where a vanishes, is important.

Let \(s<t\), \(h=t-s\), and \(\Delta=\gamma(t)-\gamma(s)\). The forward supporting slack is

$$S_{s,t}=a(s)\gamma'(s)\cdot\Delta-V^2\int_s^t a(r)\,dr. \tag{7}$$

The reverse supporting slack is

$$S_{t,s}=V^2\int_s^t a(r)\,dr-a(t)\gamma'(t)\cdot\Delta. \tag{8}$$

Since \(|\gamma'|=V\), Cauchy–Schwarz and the chord bound \(|\Delta|\le Vh\) give \(\gamma'(t)\cdot\Delta\le V^2h\). Furthermore \(-a'(r)=e^{-\lambda r}(1+\lambda(1-r))\ge e^{-\lambda}\) on [0,1]. Therefore

$$S_{t,s}\ge V^2\int_s^t [a(r)-a(t)]\,dr
\ge \frac12 V^2 e^{-\lambda}h^2. \tag{9}$$

This estimate includes t=1 and uses no reverse tangent condition.

For forward slack, the Lipschitz derivative gives for every h

$$\gamma'(s)\cdot\Delta\ge V^2h-\frac{VK}{2}h^2. \tag{10}$$

Choose \(h_0\in(0,1]\) with \(Kh_0\le V/2\); for K=0 use \(h_0=1\). Choose λ≥1 so large that

$$
\frac1\lambda\le h_0,\qquad
\frac{V^2\lambda}{3}\ge\frac{VK}{2},\qquad
\frac{V^2}{\lambda}<\kappa h_0. \tag{11}
$$

We verify three exhaustive regimes.

First, if \(\lambda h\le1\), the exact identity

$$a(s+u)=a(s)e^{-\lambda u}-u e^{-\lambda(s+u)}$$

and \(s+u\le1\) imply

$$
\int_s^t a(r)\,dr
\le a(s)\left(h-\frac{\lambda h^2}{3}\right)
-\frac{e^{-\lambda}h^2}{2}. \tag{12}
$$

Here \(\int_0^h e^{-\lambda u}du\le h-\lambda h^2/2+\lambda^2h^3/6\le h-\lambda h^2/3\), using the elementary exponential Taylor upper bound and λh≤1. The second integral in the exact identity is at least \(e^{-\lambda}h^2/2\). Substitute (10) and (12) into (7), and use (11) to obtain

$$S_{s,t}\ge
a(s)(V^2\lambda/3-VK/2)h^2+
\tfrac12 V^2 e^{-\lambda}h^2
\ge\tfrac12 V^2e^{-\lambda}h^2. \tag{13}$$

In particular the bound does not vanish as s approaches one.

Second, if \(1/\lambda\le h\le h_0\), then (10) gives \(\gamma'(s)\cdot\Delta\ge 3V^2h/4\). The exponential identity above gives a simpler bound \(\int_s^t a(r)dr\le a(s)(1-e^{-\lambda h})/\lambda\). The function \((1-e^{-z})/z=\int_0^1 e^{-zu}du\) is decreasing for z≥0, hence for z≥1 it is at most \(1-e^{-1}<3/4\). Thus (7) gives

$$S_{s,t}\ge a(s)V^2h(3/4-(1-e^{-1}))>0. \tag{14}$$

Third, if \(h\ge h_0\), use (4) and \(\int_s^t a(r)dr\le a(s)/\lambda\) to get

$$S_{s,t}\ge a(s)(\kappa h-V^2/\lambda)>0 \tag{15}$$

by (11). For all pairs in the last two regimes, \(h\ge1/\lambda>0\). This is a compact subset of the parameter triangle, and a(s)>0 on it because \(s\le1-1/\lambda\). The continuous ratio \(S_{s,t}/h^2\) therefore has strictly positive minimum there. Together with (9) and (13) this proves (6) with a fixed \(\delta>0\) for every ordered pair, including the diagonal by equality and pairs incident to the endpoint.

## 3. Global extension with strong convexity and Lipschitz gradient

Choose \(0<\mu<\delta/V^2\) and subtract the data of a small strongly convex quadratic:

$$\widehat F_s=F_s-\frac{\mu}{2}|x_s|^2,\qquad
\widehat g_s=g_s-\mu x_s.$$

Because the quadratic's supporting slack is \(\mu|\Delta|^2/2\) and \(|\Delta|\le V|t-s|\), (6) implies

$$
\widehat F_t-\widehat F_s-\widehat g_s\cdot(x_t-x_s)
\ge \frac{\delta}{2}|t-s|^2. \tag{16}
$$

The gradient data \(\widehat g_s\) are Lipschitz as functions of s, since a is smooth and γ' Lipschitz. Let \(M\) be a finite Lipschitz bound on these data. Taking a sufficiently large finite \(L_0>0\) with \(L_0\ge M^2/\delta\), the last inequality implies the standard convex \(C^{1,1}\) Whitney interpolation condition

$$
\widehat F_t-\widehat F_s-\widehat g_s\cdot(x_t-x_s)
\ge\frac{|\widehat g_t-\widehat g_s|^2}{2L_0}
\quad(s,t\in[0,1]). \tag{17}
$$

This is a familiar sufficient condition from convex jet extension theory (Azagra and Mudarra). For clarity, a short explicit dual construction suffices here and avoids invoking any harder extension theorem.

Define on all \(v\in\mathbb R^d\)

$$
J(v)=\max_{s\in[0,1]}
\left\{x_s\cdot v-\widehat F_s+
\frac{|v-\widehat g_s|^2}{2L_0}\right\}. \tag{18}
$$

The maximum exists and is finite by compactness and continuity of the data. Subtracting \(|v|^2/(2L_0)\) leaves a maximum of affine functions, so J is strongly convex with modulus \(1/L_0\), continuous and coercive with quadratic growth from below.

At \(v=\widehat g_t\), the term indexed by s is

$$x_s\cdot \widehat g_t-\widehat F_s+
|\widehat g_t-\widehat g_s|^2/(2L_0)
\le x_t\cdot\widehat g_t-\widehat F_t$$

by (17) with s and t swapped. The t term is exactly the displayed upper value. Therefore

$$J(\widehat g_t)=x_t\cdot\widehat g_t-\widehat F_t,\qquad
x_t\in\partial J(\widehat g_t),$$

where the subgradient assertion follows by taking the active smooth quadratic in (18), whose gradient at \(\widehat g_t\) is x_t.

Let \(G=J^*\) be the Legendre conjugate. It is finite everywhere, and the maximizer \(v(x)\) of \(x\cdot v-J(v)\) is unique by the quadratic coercivity and strict convexity. Strong monotonicity of \(\partial J\), applied to \(x\in\partial J(v(x))\) and \(y\in\partial J(v(y))\), gives

$$
|v(x)-v(y)|^2/L_0\le (x-y)\cdot(v(x)-v(y)),
$$

hence \(v\) is L₀-Lipschitz. The inequalities

$$h\cdot v(x)\le G(x+h)-G(x)\le h\cdot v(x+h)$$

follow from the maximizing formula; they show that \(G\) is differentiable and \(\nabla G=v\). Thus G is globally convex with globally L₀-Lipschitz gradient. At each x_t its maximizing dual vector is \(\widehat g_t\), so \(G(x_t)=\widehat F_t\) and \(\nabla G(x_t)=\widehat g_t\). Finally set

$$f(x)=G(x)+\frac\mu2|x|^2. \tag{19}$$

This is globally \(\mu\)-strongly convex, with gradient Lipschitz constant at most \(L_0+\mu\), and it realizes exactly the original data \(f(x_s)=F_s,\ \nabla f(x_s)=g_s\). In particular \(g_1=0\), and strong convexity makes \(x_*=\gamma(1)\) its unique minimizer. This construction remains valid even if the gradient data repeat, since inequality (17) ensures consistency at any such repetitions.

## 4. Exact flow parametrization and necessity

Solve \(ds/dt=a(s)\), \(s(0)=0\). The function a is strictly positive on [0,1), vanishes at one, and behaves linearly there: explicitly

$$\int_0^1\frac{ds}{a(s)}
=\int_0^1\frac{e^{\lambda s}}{1-s}\,ds=\infty.$$

Thus s(t) increases from zero to one as t→∞, covering the entire half-open parameter interval and never reaching one at finite time. By (5) and (19),

$$\frac{d}{dt}\gamma(s(t))=a(s(t))\gamma'(s(t))
=-g_{s(t)}=-\nabla f(\gamma(s(t))).$$

The prescribed path is therefore the actual gradient-flow solution, unique because the globally Lipschitz gradient is its vector field. Its total length is precisely V, the length of γ in the original parameter. This proves the sufficiency in Theorem 2.

For necessity, a nonstationary negative-gradient-flow solution of a strongly convex differentiable f strictly decreases its objective until its minimizer. For two earlier/later points x,y on this path, \(f(y)<f(x)\), and convexity gives

$$f(y)\ge f(x)+\nabla f(x)\cdot(y-x).$$

It follows that \(-\nabla f(x)\cdot(y-x)>0\). Under any regular orientation-preserving reparametrization to a constant-speed path, its forward tangent is a positive multiple of \(-\nabla f(x)\), giving (3). This proves the converse and finishes Theorem 2.

## 5. A self-contained exponential path length family

For completeness here is the strictly self-contracted geometric input; a companion manuscript gives its fuller treatment for both increasing-chord orientations, sharper constants, and polygonal approximation. Let m=\(\lfloor(d-1)/2\rfloor\), and in \(2m+1\) coordinates consider the analytic curve

$$
\gamma(s)=\left(s,\,
b_j(\cos(\omega_js)-1),\,b_j\sin(\omega_js)
\right)_{j=1}^m,
$$

where the first coordinate s appears once, each indexed expression contributes two more coordinates, and

$$\omega_j=2\pi\,200^j,\quad
W_j=3\cdot4^{j-1},\quad
b_j=\sqrt{W_j}/\omega_j.$$

Pad with zero coordinates as needed. The endpoints are 0 and e₁, exactly one unit apart, and \(|\gamma'|^2=1+\sum W_j=4^m\). The squared chord \(D(h)\) depends only on \(h=|s-t|\), and

$$D'(h)/(2h)=1+\sum W_j\,\frac{\sin(\omega_jh)}{\omega_jh}.$$

For each h>0, let k be the number of low frequencies with \(\omega_jh\le1\). Using \(\sin x/x\ge5/6\) on [0,1], the drift plus low frequencies contribute at least \((5/6)4^k\). The first high frequency, if present, contributes at least \(-(3/4)4^k\) since \(\sin x/x\ge-1/4\) for all x>0. This sinc lower bound follows by separating [0,π], [π,4] (where \(\sin x\ge-(x-\pi)\ge-x/4\)), and [4,∞). All remaining terms have absolute sum at most \(3\cdot4^k\sum_{r\ge1}(4/200)^r=(3/49)4^k\), from \(|\sin x/x|\le1/x\). Consequently

$$D'(h)/(2h)\ge 13/588>0.$$

Differentiating the stationary chord identity with respect to the earlier parameter gives

$$\gamma'(s)\cdot(\gamma(t)-\gamma(s))=D'(t-s)/2\ge(13/588)(t-s).$$

Thus γ obeys (3)–(4) and has constant speed \(V=2^m\). Apply Theorem 2 and note that its unique minimizer is e₁, with initial point zero. Its exact gradient-flow length is \(2^m\), proving (1).

The sharper geometric family with length \((1+c)^{m/2}\) for any \(0<c<1/\beta\), where \(\beta=-\min_{x>0}\sin x/x\), similarly satisfies a positive derivative margin. Thus the exponential lower base for the liminf of the supremum ratios can in fact be \((1+1/\beta)^{1/4}\) exactly as in the companion manuscript. Our proof of realization makes no use of the exact frequencies beyond this condition.

## 6. Gradient descent and smoothness refinements

### 6.1 Constant stepsize discrete trajectories

Let x(t) be the gradient-flow path of the globally strongly convex, globally L-smooth objective just constructed. Fix \(\epsilon\in(0,1)\). Choose T such that \(\int_0^T|\nabla f(x(t))|dt>(1-\epsilon/2)V\). For arbitrary small positive \(\eta\), let \(n_\eta=\lfloor T/\eta\rfloor\) and use Euler iterates \(x_{j+1}=x_j-\eta\nabla f(x_j)\) with the same x₀. On this finite interval, the gradient flow has bounded speed and Lipschitz velocity. For example if its speed bound is M_T, the local truncation error of the exact flow is at most \(LM_T\eta^2/2\) by integrating \(\nabla f(x(t))-\nabla f(x(j\eta))\). Then the global error obeys

$$e_{j+1}\le(1+L\eta)e_j+\tfrac12 LM_T\eta^2,\quad e_0=0,$$

so \(\max_{j\le n_\eta} e_j=O_T(\eta)\). The Lipschitz gradient and Riemann sum convergence now give

$$
\sum_{j=0}^{n_\eta-1}|x_{j+1}-x_j|
=\eta\sum_{j=0}^{n_\eta-1}|\nabla f(x_j)|
\longrightarrow \int_0^T|\nabla f(x(t))|dt. \tag{20}
$$

This avoids relying on an infinite-time numerical approximation: the long finite prefix alone lower-bounds the full discrete length. For all sufficiently small stepsizes also ensure \(\eta\le1/L\) and \(\eta<\mu/L^2\). Strong monotonicity and Lipschitz gradient give

$$|x_{j+1}-x_*|^2
\le (1-2\eta\mu+\eta^2L^2)|x_j-x_*|^2,$$

so the iterates converge to the unique minimizer and their full path length is finite by geometric convergence and \(|\nabla f(x_j)|\le L|x_j-x_*|\). Together with (20) this proves (2).

Scaling f to \(\eta f\) preserves the minimizer and exactly realizes these iterates using stepsize one. This scaled objective has gradient Lipschitz constant at most \(\eta L≤1\). Thus the step is the reciprocal of a valid Lipschitz bound, even when one wants no step-size parameter in the conclusion. If an exactly attained global Lipschitz constant one is required, append one independent coordinate with objective \(y^2/2\), starting from y=0. The gradient Lipschitz constant is then exactly one, the iterate y remains zero, and the ratio is unchanged. This costs just one dimension and still gives the same exponential-in-d obstruction.

### 6.2 Real-analytic strongly convex examples

The exact trajectory realization above requires only C^{1,1} regularity. Exponential lower bounds arbitrarily close to these values persist even on real-analytic objectives. To see this, write \(f_\sigma(x)=\mathbb E[f(x+\sigma Z)]\), where Z is standard Gaussian in R^d. The convolution is finite since the globally Lipschitz gradient gives at-most quadratic growth. It is real-analytic: the equivalent Gaussian density integral extends holomorphically to complex x on every compact complex neighborhood, with all derivatives dominated by a Gaussian times a polynomial because f has at-most quadratic growth. Strong convexity is preserved since the translated strong convexity inequalities average, and the gradient Lipschitz constant remains at most L by averaging gradients. In addition

$$\sup_x|\nabla f_\sigma(x)-\nabla f(x)|\le L\sigma\,\mathbb E|Z|\to0.$$

The minimizer \(x_*^\sigma\) of \(f_\sigma\) is unique by strong convexity and satisfies \(|x_*^\sigma-x_*|\le\mu^{-1}|\nabla f_\sigma(x_*)|\to0\) by strong monotonicity. For any fixed T, the new gradient flow from x₀ converges uniformly to x(t) on [0,T] by the uniform gradient error and Gronwall; its speed integrals on that interval converge as well by Lipschitz gradients. Thus its path ratio is arbitrarily close from below to (1) for small σ and long enough fixed T. For the same fixed small stepsize used to give a long prefix in (20), the first finitely many discrete iterates under \(f_\sigma\) likewise converge to those under f as σ→0, by induction and uniform gradient error; the full length lower bound follows from that prefix. Strong convexity and smoothness give the same convergence of the new discrete iterates. The initial-to-minimizer distance tends to the original one. This proves the claimed analytic strengthening of the lower bound, without asserting that the analytic objective has exactly the same full trajectory.

## 7. Sources and exact scope

The main prior convex interpolation and geometric realization results are:

- E. Durand-Cartagena and A. Lemenant, *Self-contracted curves are gradient flows of convex functions*, arXiv:1802.07542v1, Theorem 1.2 (including its C³ endpoint-minimizer condition), Lemma 4.1, Section 5. Actual full text: https://arxiv.org/html/1802.07542v1.
- D. Azagra and C. Mudarra, *An Extension Theorem for convex functions of class C^{1,1} on Hilbert spaces*, J. Math. Anal. Appl. 446 (2017), 1167–1182, DOI 10.1016/j.jmaa.2016.09.015. The convex jet interpolation criterion in (17) is classical from this extension theory. Our elementary conjugate argument verifies sufficiency directly in finite dimensions for the compact data used here.
- C. Gupta, S. Balakrishnan, A. Ramdas, *Path Length Bounds for Gradient Descent and Flow*, J. Mach. Learn. Res. 22(68) (2021), 1–63, Section 3, Theorem 15 (dimension-dependent convex GD upper bound), Theorem 18 (quadratic lower bound). Actual paper: https://jmlr.org/papers/v22/19-979.html and https://jmlr.csail.mit.edu/papers/volume22/19-979/19-979.pdf. The authors' separate polynomial-in-condition-number lower-bound question (end of §4.1) is not answered by our dimension examples.
- The lacunary-helix construction addresses A. Dumitrescu and Zs. Lángi, *Arcs with increasing chords in R^d*, arXiv:2509.01580v1, §5 Question 1, from our companion result whose key scalar argument is independently included in Section 5 above. The original question is at https://arxiv.org/html/2509.01580v1#S5. The immutable companion proof is https://github.com/blakestone-x/math/blob/db3be27c50234e2e1914ca9b2dc1144528b5ed77/Geometry/BinmoreLarmanMcMullen-DumitrescuLangi-IncreasingChords-ExponentialDimensionLowerBound-NegativePolynomialQuestion-20270101/paper.pdf.

- Sébastien Bubeck, public account of the gradient-flow length question, July 10, 2026, https://x.com/SebastienBubeck/status/2075596982622835006 (indexed full-text mirror https://bittide.aicompass.dev/article/87ccef35-516c-4c89-ac23-8b1535c11401). The account credits Omer Angel, Tomas Merchan Rodriguez, Fedja Nazarov, and Bubeck with unpublished exponential bounds, Tomas and Fedja with base-two lower examples, and Mark Sellke and GPT-5.6 with their rediscovery. The linked full proof transcripts could not be directly read from the search interface; this is an explicit priority qualification. We make no first-exponential claim, and do not claim the prior examples fail to admit stronger realizations.

The lower bound holds without restricting the condition numbers, and does not contradict condition-number-sensitive path-length upper bounds. This note does not supply an independent sharp exponential rate for the one-sided class, nor does it establish exponential lower bounds for any particular nonvanishing learning-rate fraction in the same dimension with a minimal smoothness constant. The reciprocal-step-size formulation with an exactly attained smoothness bound is obtained as described using one independent quadratic coordinate.


## Verification and prior-art receipt

The exact Durand-Cartagena–Lemenant Theorem 1.2 and its proof sections, the Gupta–Balakrishnan–Ramdas lower-bound discussion and Theorem 18, and the convex jet interpolation antecedent were directly checked. Three independent proof passes reconstructed the uniform two-sided quadratic slack including the endpoint, the dual strongly convex construction, exact infinite-time gradient-flow realization, finite-prefix Euler lower bound, and analytic approximation. Targeted searches found the July 2026 Bubeck disclosure described above, which blocks first-exponential novelty. The WRS index (14,045 records), AIRR (5,280 records), OpenAI overview (354,810 characters), and the repository's complete path tree at db3be27c50234e2e1914ca9b2dc1144528b5ed77 found no exact match to the stated strong C^{1,1} realization theorem. This scoped screen and the inaccessible linked proof transcripts preclude any sweeping priority claim. The novel scope sought is the explicit global strong-convexity/smoothness interpolation and the resulting examples, not the order of the one-sided length growth.
