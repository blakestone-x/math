# Two-term almost-sure spatial minima for curved stochastic heat solutions with every compactly supported initial measure

Blake Stone — January 1, 2027

## Abstract

Consider the one-dimensional stochastic heat equation with multiplicative space-time white noise, heat generator \(\frac12\partial_{xx}\), fixed positive time \(t\), and an arbitrary nonzero finite nonnegative compactly supported initial measure \(\mu\). Let \(u_\mu(t,x)\) be its positive solution, normalized by the deterministic heat evolution \(p_t*\mu\). We prove the almost-sure two-term expansion of its deepest spatial minimum:
\[
 -\log\min_{0\le x\le N}\frac{u_\mu(t,x)}{(p_t*\mu)(x)}
 =\left(\frac{\log N}{A_t}\right)^{2/5}
  +\frac{2B}{5A_t}\left(\frac{\log N}{A_t}\right)^{1/5}
  +o((\log N)^{1/5}),
\quad A_t=\frac{4\sqrt2}{15\pi\sqrt t},\quad B=\frac1{2\pi^2}.
\]
The theorem does not impose any endpoint atom, density or rate-of-mass condition on \(\mu\). In particular it gives both terms for normalized narrow-wedge KPZ heights.

The exact one-point tail input is the fixed-time two-term Cafasso–Claeys asymptotic. We preserve its second term under spatial extreme-value sampling by deleting a stretched-logarithmically small initial noise slab and localizing Brownian-bridge Wiener chaos to moving tubes. Growing-moment estimates give errors much smaller than any required rare-event probability, and the loss in log sample size is smaller than the second-order tail scale. To pass from a single start to arbitrary compact initial measures we exploit a deterministic identity: the mean of the heat-kernel tilted initial measure has derivative equal to its variance divided by \(t\). This gives macroscopically many separated endpoints with sharply concentrated effective starts, independent of the local mass regularity of the measure.

## 1. The statement and its relation to existing results

Write
\[
 p_t(x)=(2\pi t)^{-1/2}e^{-x^2/(2t)},\qquad t>0.
\]
Let \(W\) be real white noise on \(\mathbb R_+\times\mathbb R\), with Lebesgue control measure, and let \(K(0,y;t,x)\) be the stochastic heat kernel for
\[
 \partial_t u=\tfrac12\partial_{xx}u+u\dot W .
 \tag{1}
\]
We use its jointly continuous positive version for \(t>0\). For fixed \(t>0\) and nonzero finite nonnegative Borel measure \(\mu\) supported on a compact subset of \(\mathbb R\), the solution is
\[
 u_\mu(t,x)=\int K(0,y;t,x)\,\mu(dy).
\]
The deterministic normalizing factor \(p_t*\mu\) is strictly positive. Define
\[
 U_{y,x}=\frac{K(0,y;t,x)}{p_t(x-y)},\qquad
 U_\mu(x)=\frac{u_\mu(t,x)}{(p_t*\mu)(x)},\qquad
 M_\mu(N)=-\log\min_{0\le x\le N}U_\mu(x).
 \tag{2}
\]
The fixed time \(t\) is suppressed from these notations. Joint continuity and positivity imply the minima of \(U_\mu\) on compact intervals exist and are positive.

**Theorem 1.** For each fixed \(t>0\) and each fixed deterministic \(\mu\) as above, almost surely
\[
 M_\mu(N)=r_N+c_t\sqrt{r_N}+o(\sqrt{r_N}),\qquad
 r_N=\left(\frac{\log N}{A_t}\right)^{2/5},\quad
 c_t=\frac{2B}{5A_t},
 \tag{3}
\]
where
\[
 A_t=\frac{4\sqrt2}{15\pi\sqrt t},\qquad B=\frac1{2\pi^2}.
 \tag{4}
\]
In particular there is no restriction such as an atom at the top endpoint of the support.

This is a fixed-time statement for the continuum equation (1), not an assertion uniform in \(t\to\infty\) or a KPZ fixed-point scaling limit.

The important exact tail input is already known: Cafasso and Claeys [1, Remark 1.3(1)] prove a two-term narrow-wedge lower-tail expansion at every fixed positive physical time (with their time variable defined in (1.4)). We use it fully credited, and do not claim a new one-point result. The earlier Huang–Lê compact-support spatial analysis [2], in particular their Theorem 1.3 and Section 6, concerns the growth of **maxima** and uses moving Brownian-bridge localization; their normalized heat-kernel viewpoint is a direct antecedent. More recently Pu [3, Theorems 1.1–1.2] proves the fixed-time spatial minimum and sharp one-point left tail for **flat** initial data. Our compact-support result addresses different initial data. It includes a second-order spatial term, rather than just the first-order minimum, and does not assert any new result for the noncompact flat initial condition.

## 2. The exact one-point tail and why second-order resolution matters

By the bridge representation of the heat kernel, or by the time-dependent spatial translation of white noise, \(U_{y,x}\) has the same law for every deterministic \(y,x\). Let \(U=U_{0,0}\).

Cafasso–Claeys [1, equations (1.1), (1.4), Remark 1.3(1)] consider physical heat generator \(\frac12\partial_{xx}\), and write
\[
 \Upsilon_T=\frac{\log K(0,0;2T,0)+T/12}{T^{1/3}} .
\]
For fixed \(T>0\) their precise asymptotic is
\[
 \log\Pr(\Upsilon_T<-s)
 =-\frac{4T^{1/3}}{15\pi}s^{5/2}
   +\frac{T^{2/3}}{2\pi^2}s^2+O_T(s^{3/2}\log s).
\]
Set \(T=t/2\) and \(s=(R-\log p_t(0)-T/12)/T^{1/3}\) for the event \(U<e^{-R}\). The additive constants in the numerator affect the first term only by \(O_t(R^{3/2})\). We obtain
\[
 \log\Pr(U<e^{-R})
 =-A_t R^{5/2}+B R^2+O_t(R^{3/2}\log R),
 \qquad R\to\infty .
 \tag{5}
\]
The same expansion holds if \(R\) is shifted by any fixed bounded amount. If a weak inequality is needed, it is squeezed between two strict inequalities with a bounded shift; continuity of the one-point distribution is not needed.

Let \(\ell=\log N\), \(r=(\ell/A_t)^{2/5}\), and for fixed real \(\eta\) define
\[
 R_\eta=r+(c_t+\eta)\sqrt r .
\]
Expansion of (5) gives
\[
 \log\Pr(U<e^{-R_\eta})
 =-\ell-\tfrac52 A_t\eta\, r^2+o(r^2).
 \tag{6}
\]
Indeed \(A_t r^{5/2}=\ell\); the next term of \(A_tR_\eta^{5/2}\) is \(\tfrac52A_t(c_t+\eta)r^2\), the second term contributes \(Br^2+O(r^{3/2})\), and the remainder is \(o(r^2)\). The choice \(c_t=2B/(5A_t)\) cancels the common term. The second-order spatial problem thus requires retaining the tail estimate at the scale \(r^2\asymp\ell^{4/5}\), not just at scale \(\ell\). Ordinary sampling with a fixed fractional loss in the logarithm of the number of independent points would lose precisely the information we seek.

## 3. Quantitative Brownian-bridge chaos estimates

We provide the uniform moment estimates needed for near-full-logarithmic independent sampling and for the continuum grid. All constants in this section may depend on the fixed \(t>0\), but are independent of endpoints and \(p\ge2\).

For an integer \(k\ge1\), write the ordered simplex
\[
 \mathcal T_k=\{0<s_1<\cdots<s_k<t\},\quad s_0=0,\quad s_{k+1}=t,\quad
 d_i=s_i-s_{i-1}.
\]
For noise-position variables \(z_1,\ldots,z_k\), put \(z_0=y,z_{k+1}=x\). The normalized heat-kernel Picard expansion is
\[
 U_{y,x}=1+\sum_{k\ge1}I_k(F_{k;y,x}),\qquad
 F_{k;y,x}(s,z)=\frac{\prod_{i=1}^{k+1}p_{d_i}(z_i-z_{i-1})}{p_t(x-y)} .
 \tag{7}
\]
Here \(I_k\) denotes the iterated Wiener integral over ordered times, so its variance is exactly the squared \(L^2(\mathcal T_k\times\mathbb R^k)\) norm of the displayed kernel. Equivalently one may symmetrize the time-supported integrand in the usual multiple Wiener-integral convention; the \(k!\) factor then cancels because the \(k!\) ordered supports are disjoint. Formula (7) is the standard chaos construction of the mild solution, and the estimates below in particular verify its \(L^p\) convergence.

For fixed times \(s\), \(F_{k;y,x}(s,\cdot)\) is the joint Gaussian density of a standard Brownian bridge from \(y\) to \(x\) in time \(t\), at these intermediate times. Its mean coordinates are
\[
 m_i=y+(x-y)s_i/t .
\]
Its covariance matrix \(C_s\) is independent of the endpoints. Squaring the density and integrating in \(z\) gives the exact identity
\[
 \int_{\mathbb R^k}|F_{k;y,x}(s,z)|^2\,dz
 =(2\sqrt\pi)^{-k}t^{1/2}\prod_{i=1}^{k+1}d_i^{-1/2}.
 \tag{8}
\]
For verification, \(p_d(z)^2=(2\sqrt{\pi d})^{-1}p_{d/2}(z)\). The integral of the product of the \(p_{d_i/2}\) over intermediate positions equals \(p_{t/2}(x-y)\); dividing by \(p_t(x-y)^2\) multiplies by \(2\sqrt{\pi t}\), giving (8).

Integrating over times using the beta-simplex integral (each gap exponent \(-1/2\)) yields
\[
 a_k(t):=\|F_{k;y,x}\|_2^2
 = \frac{\sqrt\pi\,(\sqrt t/2)^k}{\Gamma((k+1)/2)} .
 \tag{9}
\]
Indeed \(\int_{\mathcal T_k}\prod d_i^{-1/2}ds=t^{(k-1)/2}\Gamma(1/2)^{k+1}/\Gamma((k+1)/2)\). Formula (9) also holds for \(k=0\) with \(a_0=1\).

We repeatedly use the bound
\[
 \sum_{k\ge1}(p-1)^{k/2}(1+k)^C\,a_k(t)^{1/2}
 \le D_{C,t}e^{D_{C,t}p^2}\quad(p\ge2)
 \tag{10}
\]
for each fixed nonnegative \(C\). To prove it, absorb the polynomial into a fixed factor \(D^k\), then use Cauchy–Schwarz with weights \(2^{-k}\) to bound the square of the series by a constant times
\(\sum_{k\ge0} q^k/\Gamma((k+1)/2)\) with \(q\le D_t p\). For odd \(k=2j+1\) this is \(q\sum_{j\ge0}q^{2j}/j!=q e^{q^2}\). For even \(k=2j\), \(\Gamma(j+1/2)\ge c\,j!/\sqrt{j+1}\) (e.g. the central binomial coefficient formula and Stirling, with \(j=0\) absorbed), so that series is at most \(C\sum_{j\ge0}(j+1)q^{2j}/j!=C(1+q^2)e^{q^2}\). This proves (10).

By Gaussian hypercontractivity of homogeneous Wiener chaos,
\(\|I_k(f)\|_{L^p(W)}\le(p-1)^{k/2}\|f\|_2\) in our convention. Minkowski and (10) establish
\[
 \sup_{y,x\in\mathbb R}\|U_{y,x}\|_p\le C_t e^{C_t p^2}.
 \tag{11}
\]
Equality of one-point laws follows directly by translating each noise variable at time \(s_i\) by its bridge mean. This is a deterministic Lebesgue-measure-preserving map on space-time and hence preserves the white-noise law; it aligns all kernels in (7) at once.

### 3.1. A beta gap bound

Under the finite measure (8) on the time simplex, normalized by (9), the normalized gaps \((d_i/t)_{1\le i\le k+1}\) have the Dirichlet distribution with all parameters \(1/2\). A single gap \(D\) (such as \(d_1\) or \(d_{k+1}\)) therefore satisfies
\[
 \Pr(D\le h)\le C\sqrt{k+1}\sqrt{h/t},\qquad 0<h\le t ,
 \tag{12}
\]
with a numerical constant. For \(h/t\le1/2\) this follows by integrating the beta \((1/2,k/2)\) density: on \([0,1/2]\), its \((1-u)^{k/2-1}\) term is at most \(\sqrt2\), and the normalization coefficient is \(O(\sqrt{k+1})\) by the gamma quotient (or Stirling). For \(h/t>1/2\), the right side with a larger constant exceeds one. It follows for \(q\ge0\) that
\[
 \mathbb E\min(1,q^2/D)\le C_t\sqrt{k+1}\,q
 \quad(0\le q\le1).
 \tag{13}
\]
For \(q^2<t/2\), use the integral identity
\(\mathbb E\min(1,q^2/D)=\int_0^1\Pr(D<q^2/v)\,dv\).
Apply (12) on all \(q^2/v\le t\), and the trivial upper bound otherwise. Since \(\int_0^1v^{-1/2}dv=2\), this gives (13); larger \(q\) follows by increasing \(C_t\).

### 3.2. Uniform two-endpoint increments

For two endpoint pairs \((y,x),(y',x')\) let \(h=|y'-y|+|x'-x|\le1\). At fixed times the two densities in (7) are translates of the same centered Gaussian density with covariance \(C_s\), and their mean difference vector is
\(v_i=(1-s_i/t)(y'-y)+(s_i/t)(x'-x)\).
Their \(L^2_z\) inner product is their common squared norm times
\(\exp(-v^{\mathsf T}C_s^{-1}v/4)\), by completing the Gaussian square. The precision form of the intermediate Brownian-bridge covariance is
\[
 v^{\mathsf T}C_s^{-1}v
 =\frac{v_1^2}{d_1}+\sum_{i=2}^{k}\frac{(v_i-v_{i-1})^2}{d_i}
                     +\frac{v_k^2}{d_{k+1}},
 \tag{14}
\]
because the centered joint bridge density is proportional to the heat-kernel product with endpoints zero. Here the boundary entries in this precision form are zero regardless of the endpoint shifts used to define \(v_i\). We have \(|v_i|\le h\) and \(|v_i-v_{i-1}|\le h d_i/t\) for internal gaps. Hence (14) is at most \(h^2(d_1^{-1}+d_{k+1}^{-1}+t^{-1})\). From \(1-e^{-q}\le\min(1,q)\), (12)–(13) and (8)–(9), the squared \(L^2\) norm of the difference of the kernels, now also integrating times, is bounded by
\[
 C_t\sqrt{k+1}\,h\,a_k(t).
\]
Hypercontractivity, Minkowski and (10) therefore give the all-endpoint estimate
\[
 \|U_{y,x}-U_{y',x'}\|_p
 \le C_t e^{C_t p^2} (|y-y'|+|x-x'|)^{1/2}
 \quad\text{when } |y-y'|+|x-x'|\le1.
 \tag{15}
\]
For larger endpoint differences the crude bound \(2C_t e^{C_t p^2}\) follows from (11). In particular (15) is uniform even if \(x,x'\) tend to infinity. This derives the required growing-\(p\) modulus with its explicit \(p^2\) dependence rather than relying on unspecified fixed-moment constants.

### 3.3. Early-time deletion and moving localization

For \(0<\delta<t/2\), \(R>0\) and deterministic endpoints \(y,x\), define the moving tube
\[
 \mathcal B_{\delta,R}(y,x)
 =\{(s,z):\delta\le s\le t,\ 
              |z-y-(x-y)s/t|\le R\}.
\]
Let \(V_{\delta,R}(y,x)\) be the chaos series (7) with each noise coordinate \((s_i,z_i)\) restricted to this set, keeping the constant first term. Its law is the same for all deterministic endpoints by the same white-noise spatial shear. It is measurable with respect to the noise restricted to its tube. Consequently, variables for disjoint tubes are independent. We do not need to assert positivity of the truncated chaos variables.

By (12), under normalized measure (8) the time-simplex fraction removed by \(s_1<\delta\) is at most \(C_t\sqrt{k+1}\delta^{1/2}\). At fixed times the normalized squared density in \(z\) is Gaussian with the same bridge mean and covariance \(C_s/2\). Every coordinate variance is at most \(t/8\). Thus the fraction of the squared density removed by at least one position outside its tube at the specified times is at most \(C k e^{-c_t R^2}\) by the Gaussian tail bound and the union bound. The kernel difference is exactly its restriction to the deleted portion, so its squared norm is at most \(a_k(t)(C_t\sqrt{k+1}\delta^{1/2}+C k e^{-c_tR^2})\). Taking square roots and using (10) proves
\[
 \|U_{y,x}-V_{\delta,R}(y,x)\|_p
 \le C_t e^{C_t p^2}
            \big(\delta^{1/4}+e^{-c_t'R^2}\big).
 \tag{16}
\]
This estimate captures explicitly why narrow-wedge localization near a fixed spatial endpoint alone is insufficient: all paths start together, and their moving tubes can overlap at early times. Deleting that initial noise slab resolves the obstruction at a controllable cost.

## 4. Growing-moment and stretched-logarithmic parameters

Throughout the next sections take \(N\ge3\), \(\ell=\log N\), and
\[
 H=\ell^{3/4},\qquad \delta=e^{-H},\qquad
 D=e^{2H},\qquad R=\ell .
 \tag{17}
\]
All assertions are for sufficiently large \(N\) depending on \(t\). In particular \(\delta<t/2\). The sample separation will be at least \(D\). The loss of logarithmic sample size \(O(H)\) is \(o(\ell^{4/5})\), as required for (6).

We record a simple consequence of the explicit moment bounds. Uniformly for endpoint pairs, for any error random variable \(E_N\) with
\[
 \|E_N\|_p\le C e^{C p^2}e^{-cH}\quad(p\ge2)
 \tag{18}
\]
and threshold \(a_N=e^{-O(\ell^{2/5})}\) with bounded implied constant, one has
\[
 \Pr(|E_N|>a_N)\le e^{-c'\ell^{9/8}}
 \tag{19}
\]
for large \(N\), with \(c'>0\) depending only on the fixed constants. To see this choose \(p=b\sqrt H\ge2\) with fixed \(b>0\) sufficiently small so \(C b^2\le c/4\). Markov gives log probability at most
\[
  p\log C+C p^3-cpH+O(p\ell^{2/5})
   \le -\tfrac{c}{2}pH
\]
eventually since \(\ell^{2/5}=o(H)\). This proves (19). The power \(9/8=3(3/4)/2>1\) is important: these errors remain negligible even after a union over \(O(N e^{O(H)})\) sites. Equation (16) with (17) satisfies (18).

## 5. The minimum cannot be too deep: a two-endpoint continuum grid

Fix a compact interval \([a,b]\) containing the support of \(\mu\), allowing \(a=b\) and enlarging to an interval of positive fixed length if necessary. Since
\[
 U_\mu(x)=\int U_{y,x}\,\nu_x(dy),\qquad
 \nu_x(dy)=\frac{p_t(x-y)\mu(dy)}{(p_t*\mu)(x)}
 \tag{20}
\]
is a positive probability average, \(U_\mu(x)\ge\inf_{y\in[a,b]}U_{y,x}\). We shall bound the latter two-parameter field from below uniformly for \(0\le x\le N\).

Take a rectangular grid on \([a,b]\times[0,N]\) of mesh at most \(h=e^{-H}\) (subdivide each coordinate interval into equal pieces of length at most \(h\) and, for large \(N\), at least \(h/2\)). Its number of points is \(O(N h^{-2})\). Let \(\mathcal E\) be the maximum difference in \(U_{y,x}\) between an arbitrary point and its assigned lower grid corner in the same cell. The uniform increment estimate (15) and dyadic refinement show for \(p\ge8\) that
\[
 \|\mathcal E\|_p\le C_t e^{C_t p^2}
                         (N h^{-2})^{1/p} h^{1/2},
 \tag{21}
\]
where constants may also depend on the size of the start interval. Here are details: refine every grid cell dyadically, keeping boundary points consistent, and use the nearest lower corners at each refinement. Between consecutive refinements their displacement is at most \(2h\,2^{-j}\) and there are at most \(C N h^{-2}2^{2(j+1)}\) such links. The \(L^p\) norm of the maximum of the link increments is bounded by that count to the power \(1/p\) times the uniform increment norm \(C e^{C p^2}(h2^{-j})^{1/2}\). Summing over \(j\ge0\) converges with a uniform constant for \(p\ge8\), since \(1/2-2/p\ge1/4\). Joint continuity identifies the pointwise telescoping limit, and the same bound holds for the supremum by countable approximation. This gives (21).

Choosing \(p=b_0\sqrt H\) small as in (19), the right side of (21) has an extra factor \((N e^{2H})^{1/p}\). Thus Markov's log probability at the thresholds \(a_N=e^{-O(\ell^{2/5})}\) gains an additive \(\ell+2H+O(1)\) compared with (19), which remains \(o(\ell^{9/8})\). In particular
\[
 \Pr(\mathcal E>a_N)\le e^{-c\ell^{9/8}}
 \tag{22}
\]
with a possibly smaller \(c>0\).

Fix \(\eta>0\), and take the tail depth \(R_\eta\) from (6). By (6) and the union bound, the probability of any original grid point having \(U_{y,x}<2e^{-R_\eta}\) is at most
\[
 C N e^{2H}\Pr(U<2e^{-R_\eta})
   \le \exp(-c_\eta\ell^{4/5})
\tag{23}
\]
eventually, since the factor 2 shifts the tail depth by \(O(1)\), and \(H=o(\ell^{4/5})\). One may use a non-strict threshold by slightly enlarging the factor 2. By (22) with \(a_N=e^{-R_\eta}\), except with probability \(e^{-c\ell^{9/8}}\) the continuum error is at most \(e^{-R_\eta}\). On the complement of these two bad events the entire two-parameter field, and therefore (20), is at least \(e^{-R_\eta}\). Thus
\[
 \Pr(M_\mu(N)>R_\eta)
 \le e^{-c_\eta\ell^{4/5}}+e^{-c\ell^{9/8}}.
 \tag{24}
\]
The bounds are summable on dyadic \(N=2^n\). This direction of the theorem needed no hypothesis beyond compact support.

## 6. Effective-start concentration on almost every macroscopic endpoint

The more delicate direction is to find a sufficiently small value of the integral (20). A small value of the field at one initial point alone would not suffice. We show that at a deterministic set of many separated endpoints, the heat-tilted initial measure is concentrated near a single effective start.

Let \(\nu_x\) be the tilted probability measure in (20), and define
\[
 m(x)=\int y\,\nu_x(dy),\qquad v(x)=\int (y-m(x))^2\,\nu_x(dy).
\]
Since \(p_t(x-y)=(2\pi t)^{-1/2}e^{-x^2/(2t)}
 e^{xy/t-y^2/(2t)}\), the common factor cancels in \(\nu_x\). Differentiating the remaining bounded-support exponential tilt shows
\[
 \frac{d}{dx}m(x)=v(x)/t .
 \tag{25}
\]
This differentiation is justified by compact support and dominated convergence on every compact interval of \(x\). The mean \(m(x)\) is nondecreasing and lies in \([a,b]\). In particular
\[
 \int_{N/2}^{N} v(x)\,dx\le t(b-a).
\]
The set \(G_N=\{x\in[N/2,N]:v(x)\le N^{-1/2}\}\) is closed by continuity of \(v\), and has Lebesgue length at least \(N/2-t(b-a)\sqrt N\). This identity is the reason no assumptions whatsoever are needed on the rate at which the original measure charges its support endpoints.

At any \(x\in G_N\), use (15), its trivial large-distance extension from (11), and Minkowski in (20) to obtain
\[
 \|U_\mu(x)-U_{m(x),x}\|_p
 \le C_t e^{C_t p^2}\int |y-m(x)|^{1/2}\,\nu_x(dy)
 \le C_t e^{C_t p^2}N^{-1/8}.
 \tag{26}
\]
The last bound follows from Hölder/Jensen: the expectation of \(|y-m(x)|^{1/2}\) is at most \(v(x)^{1/4}\). The large-distance extension of (15) is at most the same constant times \(|y-m(x)|^{1/2}\) when \(|y-m(x)|>1\), so no truncation error appears. If \(\mu\) is a point mass, (26) is exact with zero error.

Choose deterministic points \(x_1<\cdots<x_J\) in \(G_N\) with pairwise consecutive spacing at least \(D=e^{2H}\) and
\[
 J\ge c N e^{-2H}.
 \tag{27}
\]
For example take a maximal \(D\)-separated subset of the compact good set (it is finite by boundedness); the \(D\)-neighborhoods of its points cover that set, so \(2DJ\ge |G_N|\). The choice can be arbitrary and fixed deterministically for each \(N\) under consideration.

The effective starts \(m(x_i)\) are monotone. At any time \(s\in[\delta,t]\), the difference between the bridge means for \(i<j\) is
\[
 (1-s/t)(m(x_j)-m(x_i))+(s/t)(x_j-x_i)
 \ge (\delta/t)D=e^H/t .
 \tag{28}
\]
In particular the tubes \(\mathcal B_{\delta,R}(m(x_i),x_i)\) with radius \(R=\ell\) from (17) are disjoint for all large \(N\). The random variables
\[
 V_i=V_{\delta,R}(m(x_i),x_i)
\]
are consequently independent and identically distributed. They are not required to have the same law as the untruncated field. Instead (16),(19) apply to each \(V_i-U_{m(x_i),x_i}\), and (26) is even smaller than the error hypothesis (18), since \(N^{-1/8}=e^{-\ell/8}\). We can combine the two estimates via the triangle inequality. In particular the difference of the original normalized solution from \(V_i\) is uniformly negligible with the rare-event accuracy (19).

## 7. The matching extreme lower bound

Fix \(\eta>0\), and use the two depths \(R_{-\eta}\) and \(R_{-\eta/2}\) from (6); the latter is deeper by \((\eta/2)\sqrt r\to\infty\). Put \(a_N=e^{-R_{-\eta/2}}\).

For a fixed sample point, if \(U_{m(x_i),x_i}<a_N\) and \(|V_i-U_{m(x_i),x_i}|\le a_N\), then \(V_i<2a_N\). Thus (5)–(6),(16),(19) give
\[
 q_N:=\Pr(V_i<2a_N)
 \ge \Pr(U<a_N)-e^{-c\ell^{9/8}}
 \ge \tfrac12\Pr(U<a_N)
 \ge \exp(-\ell+c_\eta\ell^{4/5})
 \tag{29}
\]
for a sufficiently small constant \(c_\eta>0\) and large \(N\). From (27), (29), and independence, the probability that all \(V_i\ge2a_N\) is at most
\[
 (1-q_N)^J\le
 \exp\big[-\exp(c_\eta'\ell^{4/5})\big],
 \tag{30}
\]
since the \(\log J\) loss \(2H+O(1)=o(\ell^{4/5})\).

By (16),(26),(19), and a union bound over the at most \(N+1\) separated sample points, the probability that any \(|V_i-U_\mu(x_i)|>a_N\) is at most \(e^{-c'\ell^{9/8}}\) for large \(N\). On the complement of this event and the event in (30), some \(U_\mu(x_i)<3a_N<e^{-R_{-\eta}}\) eventually. Therefore
\[
 \Pr(M_\mu(N)<R_{-\eta})
 \le e^{-c'\ell^{9/8}}+
                  \exp[-\exp(c_\eta'\ell^{4/5})].
 \tag{31}
\]
This is again summable on dyadic \(N=2^n\).

Combining (24),(31), Borel–Cantelli shows, for every positive rational \(\eta\), eventually
\[
 r_N+(c_t-\eta)\sqrt{r_N}
 \le M_\mu(N)\le r_N+(c_t+\eta)\sqrt{r_N}
\]
along the dyadic sequence almost surely. Taking a countable intersection and sending \(\eta\downarrow0\) proves (3) along that sequence. For arbitrary \(N\to\infty\), use monotonicity of \(M_\mu(N)\), and the bracketing dyadic radii whose logarithms differ by at most \(\log 2\). The deterministic expression \(r_N+c_t\sqrt{r_N}\) changes by \(O((\log N)^{-3/5})\) under a bounded change in \(\log N\). Also \(\sqrt{r_N}\) has ratio tending to one at adjacent dyadic radii. This yields (3) for all \(N\).

## 8. Scope and references

The two-term expansion is an extreme-value theorem in the original fixed-time, spatially unbounded continuum field; normalization is by the exact deterministic heat convolution. The first term has the narrow-wedge coefficient \(A_t\), not the flat-data coefficient \(2A_t\) found by Pu. The second term is obtained from the Cafasso–Claeys second-order one-point term, with no loss due to spatial dependence or the initial measure. No third term, Gumbel distribution, random fluctuations of the minimum, or uniform-in-time statement is asserted. We do not claim this result for all noncompact initial measures, and specifically exclude the flat initial condition from our theorem's hypothesis. The probability-one statement is for each fixed deterministic \(t,\mu\).

The standard jointly continuous stochastic heat kernel and Green-function superposition used in (1)–(2) are available, for example, in the continuum polymer construction cited by Pu [3, Lemma 2.1 and its reference 1]. All growth and localization bounds employed for our new extreme-value argument were proved explicitly in Sections 3–4.

[1] Mattia Cafasso and Tom Claeys, *A Riemann-Hilbert approach to the lower tail of the KPZ equation*, arXiv:1910.02493v1, https://arxiv.org/html/1910.02493 . In particular equations (1.1), (1.4), and Remark 1.3(1) give the exact fixed-time two-term one-point asymptotic (5). Corwin and Ghosal, *Lower tail of the KPZ equation*, arXiv:1802.03273, established the earlier sharp-scale narrow-wedge bounds.

[2] Jingyu Huang and Khoa Lê, *Spatial asymptotic of the stochastic heat equation with compactly supported initial data*, Stochastics and Partial Differential Equations: Analysis and Computations 7 (2019), DOI 10.1007/s40072-019-00133-x, arXiv:1703.00137, https://arxiv.org/abs/1703.00137 . Theorems 1.3–1.4 and Section 6 treat maxima and Brownian-bridge localization for compactly supported initial measures, not the two-term minimum established here.

[3] Fei Pu, *Spatial minimum of the stochastic heat equation with flat initial data*, December 1, 2026, arXiv:2612.01117v1, https://arxiv.org/html/2612.01117v1 . Theorems 1.1–1.2 concern the different, noncompact flat initial data and its one-point and first-order spatial asymptotics. Section 5 uses fixed-interval tail estimates and spatial dependence in that model.

[4] Standard Gaussian Wiener-chaos hypercontractivity (Nelson's inequality). Its sole application here is to the explicit iterated-integral kernels in (7); the \(L^p\) bounds, time-gap and spatial-cutoff estimates used in the proof are derived from it and (8)–(10).
