# Random descent to a leaf in the fixed-point forest: an exact limiting law

Independently internally audited proof, 26 December 2026. No external review or priority claim. This concerns the explicit random-descent question in Johnson–Schilling–Slivken (JSS), Question 6.3 (printed p.24) and Section 5, not their already solved nearest/farthest leaf laws or the separate descendant-size questions.

## Abstract

Starting from a uniformly chosen permutation in the fixed-point forest, repeatedly choose a child uniformly and stop at a derangement. JSS asked for the limiting law of the number of steps in this random descent. We obtain it through an exponential-clock representation of the Poisson local limit. At the largest active point, its independent exponential clock separates two independent lower-interval evolutions. This gives a scalar convolution equation, a triangular linear hierarchy for Laplace transforms, and an exact rational Taylor algorithm for every atom of the limiting law with explicit error bounds. The limit has probability \(e^{-1}\) of zero steps, probability \(e^{-1}\int_0^1(1-e^{-y})\,dy/y\) of one step, and mean \(1.263318952404276\ldots\). Every positive moment converges. The distribution is specified by an explicit convergent computation; we do not assert an elementary closed form for its generating function.

## 1. Source and theorem

JSS, *Local limit of the fixed point forest*, Electron. J. Probab. 22 (2017), paper 18, DOI 10.1214/17-EJP36, arXiv:1605.09777, Question 6.3 (printed p.24) and Section 5 (printed p.18) ask for the limiting distribution of the number of steps from a uniform permutation \(\pi_n\) to a descendant leaf when moving randomly toward a leaf. We take each step uniformly among the children of the current vertex, independently of future choices, giving the natural unbiased interpretation of random descent. Leaves have no children. The source already proves the nearest and farthest leaf distributions (Poisson(1) and geometric with success \(e^{-1}\), respectively) and uniform bounds for all positive moments of the farthest distance. Those are credited inputs.

For \(x\in[0,1]\), let \(f_j(x)\) be as specified below; the limiting law sought is \(f_j(1)\). Introduce functions \(h_j(x,p)\) for integer \(p\ge1\) and \(j\ge0\). For \(0\le x\le1\), define them by the triangular initial-value system
\[
\begin{split}
\frac{d}{dx}h_j(x,p)&=h_j(x,p+1)-h_j(x,p)
+\sum_{a+b=j-1} h_a(x,p+1)h_b(x,p),\\
\frac{d}{dx}f_j(x)&=-f_j(x)+\sum_{a+b=j-1}h_a(x,1)f_b(x),\\
h_j(0,p)&=\mathbf1_{\{j=0\}}/p,\qquad
f_j(0)=\mathbf1_{\{j=0\}}.
\end{split}\tag{1}
\]
A sum with index total \(-1\) is empty.

**Theorem.** If \(D_n\) is the number of steps to a leaf in the fixed-point forest of \(\pi_n\) under uniform-child descent, then
\[
\mathbb P(D_n=j)\longrightarrow f_j(1)\quad(j\ge0),\qquad
D_n\Rightarrow D,\qquad
\mathbb ED_n^r\longrightarrow\mathbb ED^r\quad(r>0),
\]
where \(D\) is the nonnegative integer random variable with masses \(f_j(1)\). The functions in (1) are the unique solutions with \(h_j(x,\cdot)\) continuously differentiable in the bounded-sequence norm. They extend to entire functions of complex \(x\) coefficientwise in j. Every \(f_j(1)\) has an explicit convergent rational Taylor evaluation with a certified remainder, given in §4. In addition,
\[
\mathbb P(D=0)=e^{-1},\qquad
\mathbb P(D=1)=e^{-1}\int_0^1\frac{1-e^{-y}}y\,dy,\qquad
\mathbb P(D\ge j)\le(1-e^{-1})^j.
\tag{2}
\]
The mean is given by the rapidly converging rational series in §5.

## 2. Independent refresh dynamics from the Poisson local limit

The source defines the limiting rooted tree by independent rate-one Poisson point processes on [0,1] at integer layers, with independent uniform marks for an infinite ancestor chain (Definitions 2.1–2.4). A descendant move chooses a point \(y\) at layer zero. At all layers, points strictly to the left of y are shifted down one layer, points to the right stay at their present layer, and the selected point is removed. The current layer-zero points are exactly the children.

Only nonnegative layers matter for descending from the root. Almost surely all original points at nonnegative layers are distinct spatially (countably many independent diffuse finite configurations). We claim the active layer-zero configuration during uniform descent evolves as follows. Start with a Poisson process of rate one on [0,1]. At an event choose an active point y uniformly, erase all active points at or below y, retain those strictly greater than y, and replace the open interval (0,y) by a fresh independent rate-one Poisson process.

For the claim, reveal the active layer-zero configuration at every step, together with the independent child-choice variable. Initially the strictly positive layers consist of independent homogeneous Poisson processes independent of this history. Inductively, conditional on the exposed history, the current unrevealed positive layers are again independent homogeneous Poisson processes. Given a chosen y measurable in the exposed history (including the auxiliary independent choice), restrictions of all the unrevealed processes to (0,y) and (y,1) are independent. The new layer zero uses the old first positive layer on (0,y). The next positive layers use the higher-layer restrictions on (0,y) and the old same-layer restrictions on (y,1), none used to form the new active configuration. Simultaneously for all positive layers these are disjoint independent restrictions, and each concatenated new layer has the original homogeneous Poisson law, independent of the enlarged history. Conditional on the history no point of the unexposed layers lies exactly at y. This proves the induction and the stated refresh law, not merely its one-step marginal.

The same argument defines the process on [0,x] for every \(0\le x\le1\). Denote by \(D(x)\) the number of events until its active set empties, starting with its rate-one Poisson configuration. There is no event at an empty set. Couple this construction with the full [0,1] layered tree by taking restrictions of the initial layers. Every finite sequence of choices in [0,x] is a legal descendant path in the full tree, because all choices in the restricted interval update it by the same rule and points above x do not interfere with legality. Hence \(D(x)\) is bounded by the longest downward path in the full limiting tree, even if the restricted random choices are not those of a uniform path on the full tree. By JSS Proposition 5.5 that longest length has the geometric law with success \(e^{-1}\), in the failures-before-success convention. In particular all restricted paths terminate almost surely, and uniformly in x,
\[
\mathbb P(D(x)\ge j)\le(1-e^{-1})^j.\tag{3}
\]
This also guarantees uniform exponential integrability for any positive real \(z<(1-e^{-1})^{-1}\).

For the finite permutation question, the proof of the source Theorem 3.6, including Claim 3.7, builds the finite-radius tree neighborhood from the forward and backward operations and identifies the ancestor and descendant edges. Thus it gives convergence of directed finite descendant neighborhoods, not just an unoriented statistic. To determine the conditional probabilities of termination in j moves one only needs the directed ball of radius j+1 around the root: this records the children at every possible visited vertex up to distance j, with leaf status at distance j. For each such finite directed neighborhood the probability is a bounded function, obtained by summing the products of reciprocal child degrees along root-to-leaf paths of length j. Local weak convergence implies convergence of its expectation to the analogous tree probability. The limiting variable is finite by (3), so the pointwise probabilities imply weak convergence. Finally \(D_n\) is bounded by the farthest downward leaf distance \(L_n\). JSS Proposition 5.11 gives \(\sup_n\mathbb E L_n^s<\infty\) for every \(s>0\); applying this with \(s>r\) gives uniform integrability of \(D_n^r\). All positive moments therefore converge. It remains to identify \(D(1)\) exactly.

## 3. Exponential clocks and decomposition at the largest point

Embed the discrete refresh chain into continuous time. Every active point is given an independent exponential clock of rate one, renewed when that point is replaced; the next event is the earliest ringing clock. At a finite active set of size m>0 the winner is uniform, by independent identical exponential laws, and all remaining clocks have fresh independent exponential residual times by memorylessness. Thus this embedding has precisely the original uniform-child discrete path as its event sequence. It can be constructed by drawing independent exponential clocks at every refresh, retaining surviving clocks. The process has finitely many events almost surely by (3). Write \(N_x(t)\) for the number of events through time t, with the empty state absorbing, and
\[
G(x,t;z)=\mathbb E z^{N_x(t)},\qquad F(x;z)=\mathbb E z^{D(x)},\qquad
H(x,p;z)=\int_0^\infty e^{-pt}G(x,t;z)\,dt.
\]
For \(|z|\le1\), all these are bounded by one in modulus, except H bounded by \(1/p\). They have analytic power series in |z|<1, and by (3) the definitions are valid in the larger open disk \(|z|<(1-e^{-1})^{-1}\). Values at z=0 use \(0^0=1\).

The initial set on [0,x] is empty with probability \(e^{-x}\). Otherwise its largest point y has unconditioned density \(e^{-(x-y)}\,dy\) on (0,x); conditional on y, the restriction to (0,y) is an independent homogeneous Poisson process. This standard Poisson maximum property follows directly from independent increments, or from its Janossy densities.

The maximum point y persists through any smaller-point event until its own clock rings. Its ringing time \(T\sim\mathrm{Exp}(1)\) is independent of the clock/refresh dynamics in (0,y), which, before T, constitute precisely an independent copy of the process on interval length y. If T≤t, its event contributes one to the count and refreshes the entire lower interval with a new independent Poisson process. The remaining events up to t are a new independent lower evolution of duration t−T. This is a genuine regeneration because at the maximum event every old active point is erased and all clocks in the new interval are fresh. Conditioning on T and y yields
\[
G(x,t;z)=e^{-x}+\int_0^x e^{-(x-y)}
\left(e^{-t}G(y,t;z)+z\int_0^t e^{-s}G(y,s;z)G(y,t-s;z)\,ds\right)dy.\tag{4}
\]
All integrals are well-defined and measurable. Continuity in x follows directly from the right side after the bounded integrals (first for |z|≤1; uniform geometric integrability extends this on compact smaller disks). The integrand is continuous in y once this continuity is known, by dominated convergence, so differentiating the outer convolution in x is valid:
\[
\partial_xG=(e^{-t}-1)G+z\int_0^t e^{-s}G(x,s;z)G(x,t-s;z)\,ds,\quad G(0,t;z)=1.
\tag{5}
\]
For p≥1, multiplying (4) by e^{-pt}, integrating and using Fubini gives
\[
\partial_x H(x,p;z)=H(x,p+1;z)-H(x,p;z)+zH(x,p+1;z)H(x,p;z),\quad H(0,p;z)=1/p.
\tag{6}
\]
One can equivalently derive (6) directly by first integrating (4), obtaining a continuous convolution in x with uniformly bounded integrals; thus no unsupported derivative interchange is needed. Formula (6) holds in the bounded-sequence norm for integer p≥1: uniform continuity of H in that norm follows from the integral formula and uniform bounds, and its integrand is then continuous in that norm. The norm is taken over the positive integers p only; no asymptotic at continuous p=0 is required.

For the total event count, the same maximum-clock decomposition gives
\[
F(x;z)=e^{-x}+\int_0^x e^{-(x-y)} zH(y,1;z)F(y;z)\,dy.\tag{7}
\]
Indeed all lower activity before the maximum event has the generating function of the lower process stopped at an independent exponential time, \(H(y,1;z)\); activity after that event is independent with total generating function \(F(y;z)\). Differentiating (7),
\[
\partial_x F=(-1+zH(x,1;z))F,\qquad F(0;z)=1.
\]
Thus the exact generating function of the desired law is
\[
F(1;z)=\exp\left(-1+z\int_0^1 H(x,1;z)\,dx\right).\tag{8}
\]
This is not a circular definition: (6) determines H uniformly in the bounded-sequence space, as a locally Lipschitz ODE, and below we give an exact coefficient evaluation avoiding computation at infinitely many p.

Taking coefficients of z in (6) and (7) gives precisely (1), with \(h_j(x,p)=\int_0^\infty e^{-pt}\mathbb P(N_x(t)=j)\,dt\) and \(f_j(x)=\mathbb P(D(x)=j)\). Coefficient extraction is justified uniformly on smaller disks by boundedness, hence by Cauchy's formula; one may alternatively use nonnegative series for positive z≤1 and equate coefficients. This identifies the distribution completely. The first mass is \(f_0(x)=e^{-x}\). The no-event probability at time t is
\[
\mathbb P(N_y(t)=0)=\exp(y(e^{-t}-1)),
\]
because each initially present clock has probability e^{-t} of not ringing, independently conditional on the initial Poisson count. Consequently
\[
h_0(y,1)=\int_0^\infty e^{-t}\exp(y(e^{-t}-1))dt=(1-e^{-y})/y
\]
for y>0, with continuous value 1 at zero. Solving the second equation (1) at j=1 gives the second mass of (2), and (3) gives its tail assertion.

## 4. An exact rational Taylor formula for every atom

For j,d≥0 and integer p≥1 let
\[
A_{j,d}(p)=\partial_x^d h_j(0,p),\qquad B_{j,d}=\partial_x^d f_j(0).
\]
Define them recursively by the following rational computations:
\[
\begin{split}
A_{j,0}(p)&=\mathbf1_{\{j=0\}}/p,\qquad B_{j,0}=\mathbf1_{\{j=0\}},\\
A_{j,d+1}(p)&=A_{j,d}(p+1)-A_{j,d}(p)\\
&\quad+\sum_{a+b=j-1}\sum_{\ell=0}^d\binom d\ell A_{a,\ell}(p+1)A_{b,d-\ell}(p),\\
B_{j,d+1}&=-B_{j,d}
+\sum_{a+b=j-1}\sum_{\ell=0}^d\binom d\ell A_{a,\ell}(1) B_{b,d-\ell}.
\end{split}\tag{9}
\]
For a fixed j and truncation d≤M, only finitely many \(p\le M+1\) are needed for B: each step of derivative depth reduces the depth by at least one and increases p by at most one. Evaluate by memoized recursion, using exact rational arithmetic. Then
\[
f_j(1)=\sum_{d=0}^\infty B_{j,d}/d!.\tag{10}
\]

To justify convergence and a usable a priori error, let \(\mathcal X=\ell^\infty(\mathbb N_{\ge1};\mathbb C)\times\mathbb C\) with the maximum norm. For each j regard \(w_j=(h_j(\cdot),f_j)\) as an \(\mathcal X\)-valued function of x. Its linear homogeneous evolution in (1) has block-diagonal generator \(L=(S-I,-1)\), where S is forward shift of sequences. Thus \(\|L\|\le2\) and \(\|e^{xL}\|\le e^{2|x|}\) for complex x. At index j=0 the solution is the entire function \(e^{xL}w_0(0)\), with initial norm 1. For j≥1 the inhomogeneity is a finite sum of bilinear products of lower indices, using bounded coordinate evaluation and shift of sequences; each bilinear map has norm at most 1. Hence by induction this is an entire function, and the variation-of-constants integral along the segment 0 to x is also entire and is the unique solution with zero initial data. This proves existence, uniqueness in the stated class, and analyticity of each coefficient in x.

For any R>0 put \(E=e^{2R}\) and \(M_j(R)=\sup_{|x|\le R}\|w_j(x)\|\). Variation of constants gives
\[
M_0(R)\le E,\qquad M_j(R)\le RE\sum_{a+b=j-1}M_a(R)M_b(R).
\]
The Catalan recursion \(C_0=1,\ C_j=\sum_{a+b=j-1}C_aC_b\) then gives
\[
M_j(R)\le C_j R^j E^{2j+1}.
\]
Cauchy's estimate at R=2 shows that the remainder after d=M in (10) is bounded explicitly by
\[
\left|f_j(1)-\sum_{d=0}^M B_{j,d}/d!\right|
\le C_j 2^j e^{4(2j+1)}\,2^{-M}.
\tag{11}
\]
In particular the integer bound \(e^{4(2j+1)}<3^{4(2j+1)}\) can be substituted to make the bound rational. This is a terminating algorithm for any specified accuracy for any single atom; combined with the geometric tail (2) it computes the whole law in total variation to any prescribed tolerance. No simulation, root-finding, infinite-tree truncation heuristic, or unknown numerical errors are needed. A closed elementary expression for every atom is not asserted.

## 5. Exact mean and reproducible numerical value

We can calculate the mean particularly simply. Define
\[
m_p(x)=\int_0^\infty e^{-pt}\mathbb E N_x(t)\,dt,\quad
v_p(x)=1+pm_p(x).
\]
By (3), \(\mathbb E D(x)\le e-1\) uniformly in x, so these sequences and all needed derivatives with respect to the generating variable near z=1 are uniformly bounded in the norms used below. At z=1, \(G=F=1\) and \(H=1/p\). Differentiating (6) with respect to z at 1 (or differentiating the integral equation, justified by (3) and dominated convergence) gives
\[
m'_p=(1+1/p)m_{p+1}+(-1+1/(p+1))m_p+1/(p(p+1)).
\]
Therefore
\[
v'_p=v_{p+1}-\frac p{p+1}v_p,\qquad v_p(0)=1.\tag{12}
\]
The differential equation holds in the bounded-sequence norm: in its integral form after multiplying by p, all coefficients and right-hand sides are uniformly bounded, and the same continuity/differentiation argument as for (6), using uniform moment bounds, applies. Equivalently it follows by bounded differentiation of the integrated maximum-clock formula for \(pH\), whose coefficients are uniformly bounded. Equation (12) has a bounded linear generator Q of norm at most 2. Let \(a_{d,p}\) be the coordinates of \(Q^d\mathbf 1\). Then
\[
a_{0,p}=1,\qquad a_{d+1,p}=a_{d,p+1}-\frac p{p+1}a_{d,p},\qquad |a_{d,p}|\le2^d.
\]
By (8),
\[
\mathbb E D=\int_0^1 (1+m_1(x))dx
=\int_0^1 v_1(x)dx
=\sum_{d=0}^\infty \frac{a_{d,1}}{(d+1)!}.\tag{13}
\]
All terms are exact rationals. For clarity the first coefficients \(a_{d,1}\), d=0,…,7, are
\[
1,\quad 1/2,\quad 1/12,\quad -1/72,\quad 1/1080,\quad
109/129600,\quad -33949/54432000,\quad6489739/22861440000.
\]
With d≤32 the remaining absolute sum is at most
\[
\frac{2^{33}}{34!}\frac{1}{1-2/35}<3.1\cdot10^{-29}.
\]
Exact rational recurrence gives the truncated value in the interval
\([1263318952404276,1263318952404277]\cdot10^{-15}\).
The following pseudocode, using arbitrary precision exact rational arithmetic, reproduces the interval and the tail certificate:

```python
from fractions import Fraction
from math import factorial
N = 32
a = [Fraction(1)] * (N+3)   # index p, ignore p=0
total = Fraction(0)
for d in range(N+1):
    total += a[1] / factorial(d+1)
    a = [a[p+1] - Fraction(p,p+1)*a[p]
         for p in range(len(a)-1)]
error = Fraction(2**33, factorial(34)) / (1-Fraction(2,35))
assert Fraction(1263318952404276,10**15) < total-error
assert total+error < Fraction(1263318952404277,10**15)
```
An alternative positive expression for the mean is \(\int_0^1 \mathbb E[\exp(\int_0^x \frac{ds}{2+Y_s})]dx\), where \(Y\) is a rate-one Poisson counting process. Indeed the forward shift minus identity in (12) is the pure-birth generator and its extra diagonal potential is \(1/(p+1)\); the elementary conditioning-on-first-jump formula gives this representation starting from p=1. The exact series (13) is enough for the numerical certificate.

## 6. Attribution, scope, and prior screening

Primary source: T. Johnson, A. Schilling and E. Slivken, *Local limit of the fixed point forest*, Electron. J. Probab. 22 (2017), paper 18, https://doi.org/10.1214/17-EJP36 ; arXiv https://arxiv.org/abs/1605.09777 ; full text https://arxiv.org/pdf/1605.09777 . Definitions 2.1–2.4, Theorem 3.6 and Claim 3.7, Question 6.3 printed p.24 and §5 printed p.18 explicit random-descent law question, Proposition 5.5 limit longest-path law and Proposition 5.11 uniform positive moments. The existing local-limit and nearest/farthest results are inputs, not new claims.

R. Regan and E. Slivken, *Expected size of a tree in the fixed point forest*, DMTCS (2019), https://arxiv.org/abs/1812.05997 ; relevant subsequent descendant-tree work, not claimed as part of this result. It does not provide the present random-choice path generating function in its abstract or indexed results. Earlier private/public research on JSS recurrence, Mallows/Ewens marked limits, and Regan–Slivken second moments concerns different quantities.

Conventional literature searches on 26 December 2026 for exact title and random descent, random path to a leaf, randomly towards a leaf, JSS/Regan/Slivken fixed-point forest random leaf distribution returned source and adjacent works, not the specific clock decomposition or exact limiting random-descent law. Current repository search for source ID returned Dec24–25 studies of recurrence, expected size, moments, Mallows/Ewens and related laws; search for exact random descent source phrase returned none. This conventional gate is provisional, not exhaustive direct archive or external originality assurance.

The conclusion concerns a uniformly selected child at each step; no claim about a uniformly selected descendant leaf (which gives a different weighting), nonuniform selection policies, or a general random-walk-on-tree hitting-time law. It answers the source question by a fully explicit computable law, with no elementary closed form asserted. This proof has not been externally peer-reviewed or formalized in Lean.
