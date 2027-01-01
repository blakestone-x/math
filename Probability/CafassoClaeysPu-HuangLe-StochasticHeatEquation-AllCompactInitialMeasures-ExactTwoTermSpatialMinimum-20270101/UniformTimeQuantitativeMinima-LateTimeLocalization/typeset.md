# Uniform temporal two-term spatial minima and a quantitative remainder for compactly supported stochastic heat solutions

Blake Stone — January 1, 2027

## Abstract

For the one-dimensional continuum stochastic heat equation, with any fixed nonzero finite nonnegative compactly supported initial measure, the companion paper proves the exact two-term spatial-minimum asymptotic at every fixed positive time. We strengthen this to an almost-sure estimate uniform over every compact positive time interval, with a quantitative depth error \(O((\log N)^{1/15})\). The key is to use velocity rather than endpoint as the spatial chart when varying time: the Brownian-bridge mean \(y+vs\) is then identical across different terminal times. Uniform high-moment time-increment control and a three-dimensional fine grid preserve the correct effective log sample size. For the matching lower bound uniformly in time, adapt the effective-start construction at each grid time and transfer low values along rays with \(x/t\) fixed; the initial tilted laws have uniformly bounded relative density changes on these rays. As a consequence the two-term minimum on a whole space-time rectangle agrees with that at its terminal time to the same quantitative error, and all times attaining the space-time minimum lie within \(O((\log N)^{-1/3})\) of the terminal time.

## 1. Statement

Use the equation, normalization, white-noise Wiener-chaos conventions and initial measure class of the companion paper [1]. For \(0<t<\infty\) and \(N\ge3\), let
\[
 U_\mu(t,x)=\frac{u_\mu(t,x)}{(p_t*\mu)(x)},\qquad
 M_\mu(t,N)=-\log\min_{0\le x\le N}U_\mu(t,x),
\]
and put
\[
 A_t=\frac{4\sqrt2}{15\pi\sqrt t},\quad B=\frac1{2\pi^2},
 \quad r_t(L)=(L/A_t)^{2/5},\quad c_t=\frac{2B}{5A_t},
 \quad f_t(L)=r_t(L)+c_t\sqrt{r_t(L)} .
 \tag{1}
\]
All constants below may depend on a fixed compact time interval \(0<t_0<t_1<\infty\) and a fixed compact start interval containing \(\operatorname{supp}\mu\), but not on the sampled spatial or velocity coordinates.

**Theorem 1.** There exists a finite deterministic constant \(C\) such that, almost surely, for all sufficiently large \(N\),
\[
 \sup_{t\in[t_0,t_1]}
       |M_\mu(t,N)-f_t(\log N)|\le C(\log N)^{1/15}.
 \tag{2}
\]
In particular the exact two-term asymptotic holds uniformly on the entire positive compact time interval. This is stronger than a separate probability-one event for every fixed \(t\).

**Corollary 2.** Define the depth of the space-time minimum
\[
 \mathcal M_\mu(N)=-\log
   \min_{\substack{t_0\le t\le t_1\\0\le x\le N}}U_\mu(t,x).
 \tag{3}
\]
Then almost surely
\[
 |\mathcal M_\mu(N)-f_{t_1}(\log N)|\le C(\log N)^{1/15}
\]
eventually, with a possibly larger deterministic constant. Moreover every time coordinate \(t_N^*\) of a minimizing pair \((t_N^*,x_N^*)\) in (3) satisfies
\[
 0\le t_1-t_N^*\le C'(\log N)^{-1/3}
 \tag{4}
\]
eventually almost surely, uniformly over all such minimizing pairs.

The flux normalization is always by the deterministic heat evolution of the given initial measure. The theorem does not assert unnormalized extrema, noncompact initial measures such as flat data, a KPZ scaling limit, or a third coefficient in the minimum expansion.

## 2. Uniform input from the fixed-time companion and the known one-point asymptotic

For deterministic start \(y\), endpoint \(x\), and time \(t>0\), write
\[
 U_{y,x}(t)=K(0,y;t,x)/p_t(x-y).
\]
The companion paper [1, Section 3] establishes the explicit uniform chaos norm, beta gap estimates, endpoint increment estimates, and moving-tube approximation. Its formula for the variance of the \(k\)-th ordered Wiener-chaos kernel is
\[
 a_k(t)=\frac{\sqrt\pi(\sqrt t/2)^k}{\Gamma((k+1)/2)} .
 \tag{5}
\]
All its growing-\(p\) bounds are uniform for \(t\in[t_0,t_1]\): the series estimates are controlled by \(t_1\) in (5), the beta gap bounds by \(t_0\), and the Gaussian-tube estimates by \(t_1\). In particular throughout this time interval, for \(p\ge2\),
\[
 \|U_{y,x}(t)\|_p\le C e^{Cp^2},\qquad
 \|U_{y,x}(t)-U_{y',x'}(t)\|_p
 \le C e^{Cp^2}(|y-y'|+|x-x'|)^{1/2}
 \tag{6}
\]
for endpoint differences at most one; for larger endpoint differences the crude first estimate suffices. Also the moving-tube approximation with early time deletion at \(\delta\), radius \(R\), and mean \(y+(x-y)s/t\) satisfies, uniformly,
\[
 \|U_{y,x}(t)-V_{\delta,R}(y,x;t)\|_p
 \le C e^{Cp^2}(\delta^{1/4}+e^{-cR^2}),
 \tag{7}
\]
for \(\delta<t_0/2\). These variables are measurable on their own white-noise tubes and hence independent for pairwise disjoint tubes at the same time, and have identical laws for all deterministic starts and endpoints at that fixed time.

The two-term one-point tail input is Cafasso–Claeys [2], with uniformity now needed over the compact time interval. Their Theorem 1.1 and Corollary 1.2, formulas (1.14)–(1.16), give uniform upper and lower bounds for their rescaled narrow-wedge law for \(M^{-1}\le T\le Ms^{3/2}\) as \(s\to\infty\); here \(T=t/2\). Expanding their \(\phi\) formula (1.13) for large \(s\) and \(T\) in a fixed positive compact interval gives uniformly
\[
 \log\Pr(\Upsilon_T<-s)
 =-\frac{4T^{1/3}}{15\pi}s^{5/2}
   +\frac{T^{2/3}}{2\pi^2}s^2+O_{t_0,t_1}(s^{3/2}\log s).
\]
Indeed the upper bound expands directly and the lower bound uses \(\widetilde s=s+(3+\epsilon)T^{-1/3}\log s\), whose effect on the first term is \(O(s^{3/2}\log s)\), uniformly on the compact range. This is the compact-time uniform form of their Remark 1.3(1).

Since \(U_{y,x}(t)\) has the normalized narrow-wedge law at time \(t\), using \(s=(R-\log p_t(0)-t/24)/(t/2)^{1/3}\) in the preceding expansion proves uniformly in \(t\in[t_0,t_1]\) and deterministic \(y,x\)
\[
 \log\Pr(U_{y,x}(t)<e^{-R})
 =-A_t R^{5/2}+BR^2+O(R^{3/2}\log R).
 \tag{8}
\]
We will use fixed bounded shifts of \(R\) as well; they fit within the error in (8).

Fix a positive constant \(K\) and \(L=\log N\). The following uniform estimate follows by expanding at \(r_t(L)\) as in the fixed-time companion, but with a finer margin:
\[
 \log\Pr\!\left(U_{y,x}(t)<e^{-f_t(L)\mp K L^{1/15}}\right)
 =-L\mp d_tK L^{2/3}+O_K(L^{3/5}\log L),\quad
 d_t=\frac52 A_t^{2/5}>0 .
 \tag{9}
\]
To verify the coefficient, \(A_t r_t(L)^{5/2}=L\); the perturbation \(c_t\sqrt{r_t(L)}\) cancels \(Br_t(L)^2\) in the exponent. The further perturbation \(\pm K L^{1/15}\) contributes from the leading first derivative of \(A_t R^{5/2}\) the term
\(\pm(5/2)A_t r_t(L)^{3/2}K L^{1/15}
 =\pm(5/2)A_t^{2/5}K L^{2/3}\).
The quadratic Taylor remainder of the current total depth shift is \(O_K(r_t(L)^{3/2})=O_K(L^{3/5})\), because that shift is \(O_K(\sqrt{r_t(L)})\). The change of \(BR^2\) from \(Br_t(L)^2\) is also \(O_K(L^{3/5})\), and (8)'s remainder is \(O(L^{3/5}\log L)\). Uniformity follows from \(A_t,c_t\) lying in bounded positive ranges. The same estimate with an additional \(O(1)\) shift in either depth remains valid. The exponent \(3/5<2/3\) is central to the quantitative improvement.

## 3. Velocity-coordinate time increments

At large endpoint coordinate \(x\), differentiating the normalized stochastic heat field in time with \(x\) held fixed does not give a uniform endpoint bound from the bridge method: its mean trajectory changes at speed comparable to \(|x|\). Instead define
\[
 Z(t,y,v)=U_{y,y+vt}(t),\qquad t\in[t_0,t_1],\quad y,v\in\mathbb R.
 \tag{10}
\]
In the chaos integral at noise time \(s\), the bridge mean is \(y+vs\), independent of its terminal time \(t\). Thus for each fixed \(y,v\), the same deterministic white-noise shear \((s,z)\mapsto(s,z-y-vs)\) transforms the entire time process (10) to \(U_{0,0}(t)\) with no parameter-dependent change of noise between times. This lets us prove the uniform time bound
\[
 \|Z(t+h,y,v)-Z(t,y,v)\|_p
 \le C e^{Cp^2} h^{1/4}
 \quad(0<h\le1,\ t,t+h\in[t_0,t_1]).
 \tag{11}
\]

We give the proof on the common sheared noise with both endpoints zero. Let \(s=t+h\). On the ordered simplex of noise times \(0<q_1<\cdots<q_k<s\), the larger-time kernel is
\[
 F_{k;s}(q,z)=G(q,z)\frac{p_{s-q_k}(-z_k)}{p_s(0)},\qquad
 G(q,z)=\prod_{i=1}^{k}p_{q_i-q_{i-1}}(z_i-z_{i-1}),
\]
where \(q_0=0,z_0=0\). The smaller-time kernel \(F_{k;t}\) is of this form with \(t\) instead of \(s\), extended by zero for \(q_k\ge t\). On the new part \(q_k\ge t\), the final gap of the larger simplex is \(\le h\). Under its squared time measure the final gap is a beta marginal as in [1, (12)], so this part contributes at most
\(C\sqrt{k+1} h^{1/2}a_k(s)\) to the squared \(L^2\) difference.

On the common simplex \(q_k<t\), put \(d=t-q_k\). For \(d<h\), the final gap for the smaller time is \(d<h\) and for the larger time it is \(d+h<2h\). The triangle-square bound and the same beta marginal estimates bound these contributions by
\[
 C\sqrt{k+1}h^{1/2}(a_k(t)+a_k(s)).
 \tag{12}
\]
Here and below if \(h\) is not sufficiently small relative to \(t_0\), the crude whole-space squared norm bound gives the same claimed estimate after increasing \(C\).

It remains to handle \(d\ge h\) in the common simplex. The denominator change \(p_s(0)^{-1}-p_t(0)^{-1}\) has absolute size \(O(h)\) and is a relative \(O(h)\) change since \(t,s\in[t_0,t_1]\). Thus its squared-kernel contribution is \(O(h^2 a_k(t))\). For the numerator change,
\[
 |p_{d+h}(z)-p_d(z)|\le C(h/d)p_{4d}(z).
 \tag{13}
\]
This follows by direct heat-kernel differentiation: \(|\partial_r p_r(z)|\le C r^{-1}p_{2r}(z)\); for \(d\le r\le2d\), \(p_{2r}(z)\le C p_{4d}(z)\). Integrate over \(r\).

At fixed common times, replacing the last heat kernel \(p_d\) by \(p_{4d}\) and squaring its full product still gives an \(L^2_z\) integral at most a constant times the one for the smaller-time kernel. Indeed the same identity \(p_\Delta^2=(2\sqrt{\pi\Delta})^{-1}p_{\Delta/2}\) integrates the product at endpoint zero with total variance
\((t-d)/2+2d\ge t/2\), instead of \(t/2\). Its density at zero can only decrease, and the scalar coefficient of the final gap also decreases. The common denominator ratio \(p_t(0)^2/p_s(0)^2=s/t\) is bounded by \(t_1/t_0\). Therefore (13)'s squared contribution at these times is bounded by \(C(h/d)^2\) times the squared smaller-time time measure. Under the normalized measure for that simplex, the beta final-gap bound implies
\[
 \mathbb E\!\left[(h/d)^2\mathbf1_{\{d\ge h\}}\right]
 \le C\sqrt{k+1}h^{1/2}.
\]
For instance bound by \(\mathbb E\min(1,(h/d)^2)\); write that expectation as \(\int_0^1\Pr(d<h/\sqrt z)\,dz\) and apply [1, (12)] using the integrable factor \(z^{-1/4}\). Combining all contributions proves
\[
 \|F_{k;s}-F_{k;t}\|_2^2
 \le C\sqrt{k+1}h^{1/2}\big(a_k(t)+a_k(s)\big).
 \tag{14}
\]
This also includes the times outside the smaller simplex. Gaussian chaos hypercontractivity, Minkowski, and the companion's summation estimate [1, (10)], with \(a_k(t),a_k(s)\le a_k(t_1)\), prove (11). No derivative of the white-noise solution in time has been assumed.

For varying \((t,y,v),(t',y',v')\) with all coordinate differences at most a small fixed constant, split the difference into a time change holding \(y,v\) fixed and a two-endpoint change at the same time. The latter changes endpoints by at most \(2|y-y'|+t_1|v-v'|\). Thus (6) and (11) give, for coordinate distance \(h\le c_0\),
\[
 \|Z(t,y,v)-Z(t',y',v')\|_p\le C e^{Cp^2}h^{1/4},
 \tag{15}
\]
where \(h=\max(|t-t'|,|y-y'|,|v-v'|)\). Crucially this is uniform for all real velocities \(v,v'\), even on intervals whose lengths grow like \(N\).

## 4. Common parameter choices and a uniform fine-grid modulus

Let \(L=\log N\), choose a sufficiently large fixed constant \(C_0>0\), and put
\[
 H=C_0L^{2/3},\qquad h=e^{-H},\qquad
 \delta=e^{-H},\qquad D=e^{2H},\qquad R=L .
 \tag{16}
\]
The choice \(C_0\) will depend only on the bounds in the growing-moment estimates; subsequently a second constant \(K\) in the depth margins will be chosen sufficiently large depending on \(C_0\). Both are deterministic and independent of \(N\).

Let \([a,b]\) contain \(\operatorname{supp}\mu\); enlarge it slightly if \(a=b\). Consider the parameter box
\[
 \mathcal Q_N=[t_0,t_1]\times[a,b]\times[-C_1,C_2(N+1)]
 \tag{17}
\]
with fixed \(C_1,C_2>0\) large enough to contain every \((t,y,(x-y)/t)\), \(t\in[t_0,t_1],y\in[a,b],x\in[0,N]\). For this and all later grid constructions, take each coordinate divided into equal intervals of length between \(h/2\) and \(h\) for large \(N\). Their product gives a grid of at most \(C(N+1)h^{-3}\) points.

For any fixed constant \(C_3\), let \(\mathcal E_N\) be the supremum of \(|Z(q)-Z(q')|\) over points of (17) whose coordinate distance is at most \(C_3 h\). Repeated grid subdivision as in [1, Section 5] and (15) gives
\[
 \|\mathcal E_N\|_p\le C e^{Cp^2}((N+1)h^{-3})^{1/p}h^{1/4},
 \qquad p\ge24 .
 \tag{18}
\]
For completeness, the \(j\)-th dyadic refinement of the grid has at most \(C (N+1)h^{-3}2^{3j}\) links from finer corners to their preceding corners (bounded number of links per corner), and each link changes coordinates by at most \(C h2^{-j}\). Taking the \(L^p\) norm of their maximum using (15) and summing over refinements bounds the differences from original grid corners by a geometric series with exponent \(1/4-3/p\ge1/8\) at \(p\ge24\). Two points within \(C_3h\) have reference grid corners connected by \(O_{C_3}(1)\) adjacent grid edges; the maximum of their increments satisfies the same original-grid bound. This proves (18), using continuity for the infinite refinements. The stochastic heat kernel's positive jointly continuous version makes the suprema measurable via countable dense grids.

We will repeatedly use the following rare-error bound. For any family of at most \(C(N+1)e^{C_4H}\) variables with \(\|E\|_p\le C e^{C p^2} e^{-cH}\) for \(p\ge2\), and for thresholds \(a_N=e^{-O(L^{2/5})}\), choose \(p=b_0\sqrt H\) with \(b_0>0\) small enough depending on the moment constants that
\[
 \Pr(|E|>a_N)\le \exp(-c'H^{3/2})
 \tag{19}
\]
for large \(N\). This is exactly [1, Section 4]'s Markov calculation: \(C p^3\) is absorbed by half of \(c pH\), and \(pL^{2/5}=o(pH)\). Increasing \(C_0\) in (16) makes \(c'C_0^{3/2}L\) as large a fixed multiple of \(L\) as needed. Thus a union over \(C(N+1)e^{C_4H}\) such variables has error probability \(O(N^{-3})\), or any fixed negative power desired by increasing \(C_0\). In (18) the factor \(((N+1)h^{-3})^{1/p}\) merely adds \(\log(N+1)+3H+O(1)\) in the logarithmic Markov bound, so (19) likewise gives
\[
 \Pr(\mathcal E_N>a_N)=O(N^{-3})
 \tag{20}
\]
with suitably large \(C_0\). All constants can be chosen once throughout the finitely many applications below. Thresholds will be bounded positive multiples of \(\exp(-f_{t_1}(L)-C_K L^{1/15})\), which obey the assumption \(a_N=e^{-O(L^{2/5})}\).

The new parameters (16) improve the companion's \(H=L^{3/4}\) choice: instead of insisting on superpolynomial rare-error decay, we make that decay an arbitrarily large fixed polynomial power by choosing \(C_0\) large. The sampling entropy loss now has order \(L^{2/3}\), which corresponds to the depth error \(L^{1/15}\) in (9).

## 5. Uniform upper bound on depth

Choose \(K>0\) so large that \(K\min_{t\in[t_0,t_1]}d_t\) exceeds \(10C_0+1\), increasing it later if needed. Use the three-parameter grid of (17); at each grid point \(q=(t,y,v)\) its law is \(U_{y,y+vt}(t)\). Formula (9), with the plus-depth threshold \(f_t(L)+K L^{1/15}\), and a harmless constant factor in its corresponding solution threshold, gives the union bound
\[
 \Pr(\exists\,q\text{ on grid}:Z(q)<2e^{-f_t(L)-K L^{1/15}})
       \le \exp(-cL^{2/3})
 \tag{21}
\]
eventually. Indeed \(\log\) grid cardinality is at most \(L+3H+O(1)\) and the tail exponent margin is \(K d_t L^{2/3}\), uniformly dominating \(3H\) and the error in (9).

Uniformly in \(t\in[t_0,t_1]\), \(f_t(L)\) is continuously differentiable in \(t\) with derivative \(O(L^{2/5})\), directly from (1). Consequently the variation of the displayed depth between any point and its nearby grid time is \(O(h L^{2/5})=o(1)\). Use (20) for \(\mathcal E_N\) with threshold, say, \(\frac14 e^{-f_{t_1}(L)-2K L^{1/15}}\); \(f_t\) is increasing in \(t\). Except with probability \(O(N^{-3})\), the grid-to-continuum error is then smaller than the relevant solution thresholds. On the complement of this bad event and (21), every point in (17) has \(Z(t,y,v)\ge e^{-f_t(L)-2K L^{1/15}}\) for all sufficiently large \(N\). This follows from the factor two in (21), the \(o(1)\) change of depth with time, and the chosen absolute error threshold.

In particular for every \(t\) and every \(0\le x\le N\), \(U_\mu(t,x)\) is the positive average of these values over \(y\in[a,b]\), so
\[
 M_\mu(t,N)\le f_t(L)+2K L^{1/15}
 \tag{22}
\]
holds simultaneously in the compact time interval, with failure probability at most \(\exp(-cL^{2/3})+O(N^{-3})\).

## 6. Uniform lower bound on depth at the finite time grid

At a fixed grid time \(t\), use the deterministic heat-tilted initial probability law
\[
 \nu_{t,x}(dy)=\frac{e^{(x/t)y-y^2/(2t)}\mu(dy)}
                   {\int e^{(x/t)z-z^2/(2t)}\,\mu(dz)} .
 \tag{23}
\]
Its mean \(m_t(x)\) and variance \(v_t(x)\) satisfy \(m_t'(x)=v_t(x)/t\) by differentiating the bounded-support tilt. Hence on the shorter central interval \([N/2,3N/4]\),
\(\int v_t(x)dx\le t_1(b-a)\). The good set \(v_t(x)\le N^{-1/2}\) in that interval has length \(N/4-O(\sqrt N)\) uniformly in \(t\). Choose deterministically a maximal \(D\)-separated subset \(x_i\) of it, for each grid time separately; its cardinality is at least \(cNe^{-2H}\) uniformly. By the same Jensen and Minkowski estimate as [1, (26)],
\[
 \|U_\mu(t,x_i)-U_{m_t(x_i),x_i}(t)\|_p\le C e^{Cp^2}N^{-1/8}.
 \tag{24}
\]
Since \(m_t(x)\) is nondecreasing, the mean trajectories for these consecutive endpoints on the retained time slab \(s\ge\delta\) are separated by at least \(\delta D/t_1=e^H/t_1\), much larger than tube width \(2R=2L\). Their truncated variables \(V_i=V_{\delta,R}(m_t(x_i),x_i;t)\) are thus independent with the same marginal law. This independence is only asserted within each grid time, where it is all that is necessary.

At this fixed grid time, set
\[
 a_t=\exp(-f_t(L)+K L^{1/15}).
\]
The minus-depth estimate (9) gives
\(\Pr(U_{m_t(x_i),x_i}(t)<a_t)\ge \exp[-L+c_K L^{2/3}]\) uniformly for some \(c_K\) as large a constant as needed by enlarging \(K\). In (7),(24), all the error norms obey the hypothesis (19) with the common \(H\) in (16) (indeed \(N^{-1/8}\) is smaller than \(e^{-cH}\)). For each \(i\), it follows that \(\Pr(V_i<2a_t)\) is at least half of the preceding one-point lower probability for sufficiently large \(N\), since the approximation error probability can be bounded by \(O(N^{-4})\). Their independent count of trials then gives
\[
 \Pr(\forall i: V_i\ge2a_t)
 \le \exp[-\exp(c' L^{2/3})]
 \tag{25}
\]
for a uniform \(c'>0\), because the log sample-size loss \(2H=2C_0L^{2/3}\) is smaller than the tail margin by our choice of \(K\).

The number of grid times is at most \(Ce^H\). The total number of sample sites over them is at most \(C(N+1)e^H\), since all chosen points are separated by \(D>1\). The error bound (19) and a union over these sites shows, except with probability \(O(N^{-3})\), all the differences \(|U_\mu(t,x_i)-V_i|\) are at most \(a_t\) (one can instead use the common smaller absolute threshold from Section 5). Summing (25) over all grid times gives a summable bound \(Ce^H\exp[-\exp(c'L^{2/3})]\), without any independence requirement across times. Thus, except on these bad events, for every grid time \(t\) there is a point \(x\in[N/2,3N/4]\) for which
\[
 U_\mu(t,x)<3e^{-f_t(L)+K L^{1/15}} .
 \tag{26}
\]
This is the matching lower depth bound on the entire time grid. We used the shorter spatial interval so that its points can be moved with the ray speed in the next step, without crossing either spatial boundary.

## 7. Transfer low values between times using the same scaled endpoint

Let \(t'\in[t_0,t_1]\) be arbitrary, and choose a grid time \(t\) with \(|t'-t|\le h\). On the good event established in Section 6 take a point \(x\in[N/2,3N/4]\) satisfying (26). Define \(x'=x t'/t\). Since \(t'/t=1+O(h/t_0)\), \(x'\in[0,N]\) for all sufficiently large \(N\).

For every initial point \(y\in[a,b]\), the two velocity coordinates
\[
 v=(x-y)/t,\qquad v'=(x'-y)/t'
\]
satisfy \(|v'-v|=|y||1/t'-1/t|\le C h\). Consequently the points \((t,y,v)\) and \((t',y,v')\) belong to (17) and differ by at most \(C_3h\) with a common fixed choice of \(C_3\). Our uniform modulus (20), on its good event, bounds the difference between the two normalized bridge solutions by \(\mathcal E_N\), independent of the chosen \(y,x,t'\).

It remains to compare the normalized initial weight laws. Along \(x'/t'=x/t\) the linear exponent in (23) does not change at all. The other term of the exponent changes by \(-y^2(1/t'-1/t)/2=O(h)\) uniformly in \(y\in[a,b]\). Its normalizing factor therefore changes by a relative factor between \(e^{-Ch}\) and \(e^{Ch}\). It follows as measures that
\[
 \nu_{t',x'}\le e^{C'h}\nu_{t,x}.
 \tag{27}
\]
In particular, by positivity of the normalized bridge solution and its probability-average representation, we have
\[
 U_\mu(t',x')
 =\int U_{y,x'}(t')\,\nu_{t',x'}(dy)
 \le e^{C'h}\left(U_\mu(t,x)+\mathcal E_N\right).
 \tag{28}
\]
This uses multiplicative comparison of the weights, not an absolute total-variation error multiplied by a potentially large random field maximum.

Choose the grid modulus threshold from Section 5, which is much smaller than the low-value scale in (26) uniformly in the compact time interval. From (26),(28), \(f_{t'}(L)-f_t(L)=O(hL^{2/5})=o(1)\), and \(L^{1/15}\to\infty\), we obtain
\[
 U_\mu(t',x')< e^{-f_{t'}(L)+2K L^{1/15}}
\]
for all sufficiently large \(N\). The reasoning works for every \(t'\) on the same good event, so \(M_\mu(t',N)\ge f_{t'}(L)-2K L^{1/15}\) holds uniformly. Together with (22) this gives (2) on each \(N\), except with probabilities bounded by
\[
 \exp(-cL^{2/3})+O(N^{-3})+
                      Ce^H\exp[-\exp(c'L^{2/3})].
\]
They are summable along dyadic \(N=2^n\). Borel–Cantelli gives (2) almost surely eventually on the dyadic sequence. Finally \(M_\mu(t,N)\) is nondecreasing in \(N\) for every \(t\), and the deterministic change of \(f_t(\log N)\) between adjacent logarithmic dyadic radii is \(O(L^{-3/5})\), uniformly in \(t\) from the explicit formula (1). The error scale \(L^{1/15}\) is asymptotically unchanged. Dyadic bracketing gives (2) for all \(N\) with a possibly enlarged deterministic constant. This proves Theorem 1.

If desired, for any fixed deterministic \(\mu\) a countable intersection over compact intervals with rational positive endpoints furnishes a single probability-one set on which the uniform temporal asymptotic holds over every compact subinterval of \((0,\infty)\); no behavior at \(t=0\) or \(t=\infty\) is inferred.

## 8. Space-time minimum and localization of its attaining times

Continuity and positivity provide minimizing pairs in (3). Formula (1) shows \(f_t(L)\) is the sum of a positive multiple of \(t^{1/5}L^{2/5}\) and a positive multiple of \(t^{3/5}L^{1/5}\). It is increasing in \(t\). Therefore the uniform estimate (2) implies
\[
 f_{t_1}(L)-C L^{1/15}\le \sup_{t\in[t_0,t_1]}M_\mu(t,N)
                       \le f_{t_1}(L)+C L^{1/15}.
\]
The supremum is (3), proving the first assertion of Corollary 2.

For any minimizing pair with time coordinate \(t_N^*\), \(M_\mu(t_N^*,N)=\mathcal M_\mu(N)\). The uniform estimates force
\[
 f_{t_1}(L)-f_{t_N^*}(L)\le 2C L^{1/15}.
\]
From (1), the derivative of its first term in \(t\) is bounded below by \(cL^{2/5}\) over the compact positive time interval; the second term has positive derivative as well. Hence
\[
 c L^{2/5}(t_1-t_N^*)\le2C L^{1/15},
\]
which is exactly (4). This holds simultaneously for every time of a minimizing pair and requires no uniqueness assumption.

## 9. Sources and scope

[1] Blake Stone, *Two-term almost-sure spatial minima for curved stochastic heat solutions with every compactly supported initial measure*, January 1, 2027, immutable parent https://github.com/blakestone-x/math/blob/40c0987a22a0a568452bbece65bb8d2e6d4bcc42/Probability/CafassoClaeysPu-HuangLe-StochasticHeatEquation-AllCompactInitialMeasures-ExactTwoTermSpatialMinimum-20270101/paper.md . In particular Sections 2–3 derive fixed-time normalized one-point input and Brownian-bridge chaos bounds, and Sections 5–7 transfer them to exact two-term almost-sure spatial extrema at fixed deterministic time. The present companion explicitly builds on these results and proves new temporal uniformity and quantitative remainder.

[2] Mattia Cafasso and Tom Claeys, *A Riemann-Hilbert approach to the lower tail of the KPZ equation*, arXiv:1910.02493v1, https://arxiv.org/html/1910.02493 . In particular Theorem 1.1 and Corollary 1.2, equations (1.13)–(1.16), supply the uniform version of their established one-point tail expansion on compact positive time intervals. Their Remark 1.3(1) gives the fixed-time specialization.

[3] Jingyu Huang and Khoa Lê, *Spatial asymptotic of the stochastic heat equation with compactly supported initial data*, Stochastics and Partial Differential Equations: Analysis and Computations 7 (2019), DOI 10.1007/s40072-019-00133-x, arXiv:1703.00137. Their maxima and moving Brownian-bridge localization are antecedents.

[4] Fei Pu, *Spatial minimum of the stochastic heat equation with flat initial data*, arXiv:2612.01117v1, https://arxiv.org/html/2612.01117v1 . His theorems concern fixed-time flat initial data, not the present compact-support class or its temporal uniform quantitative estimate.

All minima here are mathematical observables of the specified white-noise model. There is no detector-noise, laboratory or device claim. The \(1/15\) remainder exponent is an upper-bound consequence of the chosen moment/localization strategy, not asserted optimal; the \(1/3\) temporal localization exponent is likewise a proved upper bound rather than an exact scaling law.
