# Gaps and connected support in the Brownian placement problem

**Partial resolution of Stone X.** Fix $0<a<b<\infty$. For all sufficiently small positive placement masses $\lambda$ the minimizing measure has support exactly $[u,1-u]$ for some $0<u<1/2$. For every finite positive mass, the boundary of its support has measure zero **under the minimizing measure**. The measure itself has a density of Sobolev class $H^{1/4}$. In particular the interior of the support is nonempty, is dense in the support, and carries all the mass. The proof is independent of the proposed graph asymptotics.

We use the [release 6 placement problem](../v6/placement.md). Let $\mathcal E$ be the unit Brownian excursion, $B=\{\sup\mathcal E\le b\}$, $I_s=\mathbf1_{\{\mathcal E(s)>a\}}$. Minimize
$$
 J(\mu)=\mathbb E\left[\mathbf1_B \exp\left(-\mathrm e\int I_s\,d\mu(s)\right)\right]
$$
over positive Borel measures on $[0,1]$ with total mass $\lambda$. Write $K_\mu(t)$ for the same expectation with the extra factor $I_t$. We use the previously proved variational facts that the minimizer is unique, symmetric and atomless, and that its support $S$ lies compactly inside $(0,1)$ and consists of global maximizers of $K_\mu$. The last property follows by transferring mass toward any point with a larger value. We do not assume the converse inclusion of sets.

## 1. A strictly increasing logarithmic derivative

Let $P_t$ be the heat semigroup of Brownian motion killed at $0,b$, with kernel $p_t(x,y)$ and entrance profile $l_t(x)=\lim_{z\downarrow0}p_t(z,x)/z$. We claim
$$
                \partial_t\partial_x\log l_t(x)>0
              \qquad(t>0,\ 0<x<b).                                \tag{1}
$$
For $y_1<y_2$ and $x_1<x_2$ the determinant of $(p_t(y_i,x_j))_{i,j=1,2}$ is nonnegative. Indeed, in the product of two killed path densities the terms with a meeting cancel by swapping the two remaining paths at the first meeting. A reversed ordering without a meeting is impossible. Taking the first starting point down to zero gives that $p_t(y,x)/l_t(x)$ is nondecreasing in $x$ for each interior $y$. Therefore $l_{t+h}(x)/l_t(x)$ is nondecreasing for every $h>0$, by integrating against $l_h(y)$. In particular $A_t(x)=\partial_t\log l_t(x)$ is nondecreasing.

To obtain strict positivity of the mixed derivative, split the heat evolution at $s=t/2$, keeping $s$ fixed when differentiating. Then $A_t(x)$ is the average of $A_s(y)$ against the probability density $l_s(y)p_{t-s}(y,x)/l_t(x)$. This identity follows by differentiating $l_{s+v}=P_s l_v$ in $v$ at $v=s$, with the elapsed time $s$ fixed. Differentiating the average in $x$ gives the covariance of $A_s(y)$ and $\partial_x\log p_{t-s}(y,x)$. Both are nondecreasing in $y$, the latter by the same determinant inequality. Both are nonconstant. The entrance profile and its time derivative have different ratios of their first two sine coefficients. Proportionality of the kernel and its $x$ derivative as functions of $y$ would require
$$
 k\cos(kx)=c\sin(kx),\qquad 2k\cos(2kx)=c\sin(2kx),\qquad k=\pi/b .
$$
The two identities contradict $\sin(kx)>0$. The covariance is strictly positive by pairing two independent samples near opposite ends of the interval. Smoothness and the differentiations here follow from the killed sine series on positive time intervals. Equivalently the covariance identity is obtained after clearing the positive denominator, so no differentiation of a singular endpoint value is needed.

## 2. Heat flow in a gap

For an atomless measure $\mu$ write $f_t$ for the entrance density at time $t$ weighted by the penalties at times before $t$. Write $g_s$ for its counterpart under the time-reversed measure. These functions satisfy
$$
 e^{-\mathrm e\lambda}l_t\le f_t\le l_t,\qquad
 f_t=l_t-\mathrm e\int_{s<t} P_{t-s}(\mathbf1_{(a,b)} f_s)\,d\mu(s).       \tag{2}
$$
Indeed expand the exponential of the integrated indicator by its ordinary Stieltjes differential along a path. The accumulated penalty is continuous because the measure has no atoms. The Markov property gives (2) after integrating over paths. Equivalently one can expand the bounded exponential in ordered times, use the killed kernels between times and the entrance profile at the first time, and sum the absolutely convergent series. The bounds follow directly from the weights. For a fixed positive time the right side is continuous in space by dominated convergence, using the boundedness of $l_s$ on $[a,b]$ uniformly for $0<s\le1$. This bound follows from domination by the half-line entrance kernel $2x(2\pi s^3)^{-1/2}\exp(-x^2/(2s))$.

The excursion bridge identity gives $K_\mu(t)=C_b\int_a^b f_t(x)g_{1-t}(x)\,dx$ with a fixed positive normalization. In each open interval disjoint from $S$, both forward and backward profiles evolve freely in their respective time directions. Integration by parts yields
$$
 K_\mu'(t)=\frac{C_b}2 f_t(a)g_{1-t}(a)
                  [h_g(1-t)-h_f(t)],
 \qquad h_f(t)=\partial_x\log f_t(a).                              \tag{3}
$$
Here $h_g$ is defined in the same way. At a local minimum inside a gap this implies $h_f'(t)+h_g'(1-t)\le0$.

For $\mu=0$, (1) and (3) show that $K_0$ is strictly increasing before $1/2$ and strictly decreasing afterward. Since $\|K_\mu-K_0\|_\infty\le1-e^{-\mathrm e\lambda}$, for all small $\lambda$ the entire maximizing set lies in $D=[1/4,3/4]$.

## 3. A quantitative estimate for small mass

Fix a compact time interval $D\subset(0,1)$. For $t\in D$ in a gap write
$$
                     M_i(t)=\int_{s<t}(t-s)^{-i/2}\,d\mu(s).
$$
All estimates here are uniform in the choice of gap. For $0<\lambda\le1$, convolution with the killed kernel in (2) gives, with spatial derivatives evaluated at $a$,
$$
 |f_t-l_t|\le C\lambda,\qquad
 |f_t^{(i)}-l_t^{(i)}|\le CM_i(t)\qquad(1\le i\le3).               \tag{4}
$$
Indeed $\int_0^b|\partial_x^i p_d(a,y)|\,dy\le C_i d^{-i/2}$ by the reflected Gaussian series, and the inputs on $[a,b]$ are uniformly bounded. Differentiation inside the gap is valid because the contributing times stay a positive distance from $t$.

The third derivative admits the stronger one-sided bound
$$
             f_t'''(a)-l_t'''(a)\ge c M_3(t)-C\lambda               \tag{5}
$$
for all sufficiently small $\lambda$, with $c>0$. To see the sign, put $d=t-s$. For small $d$, $s$ stays in a compact subinterval of $(0,1)$, and
$$
 \partial_x^3 P_d(\mathbf1_{(a,b)}l_s)(a)
            =-\frac{l_s(a)}{\sqrt{2\pi}\,d^{3/2}}+O(d^{-1}).
$$
The free Gaussian convolved with a unit step gives the first term by differentiating the Gaussian distribution function three times. The Lipschitz error in $l_s(y)-l_s(a)$ integrates to $O(d^{-1})$. All reflected images and the omitted tail beyond $b$ are exponentially small. Replacing $l_s$ by $f_s$ costs at most $C\lambda d^{-3/2}$ by (2). Since $l_s(a)$ is bounded below here, choose the time cutoff and then $\lambda$ sufficiently small. The minus sign in (2) gives (5) for short times, and all larger $d$ together cost at most $C\lambda$.

Free heat evolution gives
$$
  2 f_t(a)^2 h_f'(t)=f_t(a) f_t'''(a)-f_t'(a)f_t''(a).
$$
The unperturbed right side has strictly positive minimum $m_D$ by (1). Using (4), (5) and the positive lower bound on $f_t(a)$ gives
$$
 2 f_t(a)^2 h_f'(t)\ge m_D+c_1M_3-C(\lambda+M_1+M_2+M_1M_2).
$$
Hölder's inequality gives $M_1 M_2\le\lambda M_3$. For any $\eta>0$ one also has $M_1+M_2\le\eta M_3+C_\eta\lambda$ by a pointwise comparison of powers. First take $\eta$ small and then take $\lambda$ small. This proves strict positivity of $h_f'$ throughout all gaps in $D$ even if their lengths tend to zero. The estimate also applies to $h_g'$ for reflected $D$.

With $D=[1/4,3/4]$, an interior gap between two points of $S$ has equal maximal values of $K_\mu$ at its two ends. It contains a local minimum, also if the function is constant there. This contradicts (3). Thus $S$ is an interval, symmetric and nondegenerate by atomlessness and positive mass, as asserted.

## 4. Boundary mass for any finite budget

For a fixed finite atomless $\mu$, on every compact $D\subset(0,1)$ there exist $c,C>0$ depending on the measure such that throughout the gaps in $D$,
$$
                         h_f'(t)\ge cM_3(t)-C.                    \tag{6}
$$
To prove this, the family of $f_s$ for $s$ in a slightly bigger compact interval is uniformly equicontinuous near $a$. In (2), remove integration times within $r$ of $s$. Their contribution in sup norm is at most $C\sup_x\mu([x-r,x+r])\to0$ by atomlessness and compactness. The rest has bounded spatial derivative for each fixed $r$. Consequently
$$
 \partial_x^3P_d(\mathbf1_{(a,b)}f_s)(a)
           =-\frac{f_s(a)+o(1)}{\sqrt{2\pi}\,d^{3/2}}
$$
uniformly as $d\downarrow0$. This follows by scaling the free Gaussian and applying equicontinuity on bounded scaled distances, with the Gaussian derivative controlling the tail. Since $f_s(a)$ stays uniformly positive, one again obtains a lower bound $f_t'''(a)\ge cM_3-C$. For the product of derivatives, split the integrals $M_i$ at $d=r$. The long parts are bounded, and the product of the two short parts is at most $\sup_x\mu([x-r,x+r]) M_3(t)$. The mixed and linear terms are bounded by $\eta M_3+C_{r,\eta}$ for arbitrarily small $\eta$. First take $r$ small and then $\eta$ small. This proves (6) by the heat identity and two-sided bounds on $f_t(a)$.

Now take $D$ to contain the convex hull of $S$ in its interior. In each bounded gap choose a local minimum $z$ of $K_\mu$. By (3) and (6), including the reversed version,
$$
                   \int |s-z|^{-3/2}\,d\mu(s)\le C                \tag{7}
$$
with the same constant for every chosen point. The inequality persists on the closure of the chosen set by Fatou's lemma. Every support boundary point apart from gap endpoints and the two extremes belongs to this closure. Indeed points in the complement approaching such a boundary point must traverse infinitely many distinct gaps, whose lengths tend to zero. A point $z$ satisfying (7) has $\mu([z-r,z+r])\le Cr^{3/2}$. Cover the closure with at most $1+1/r$ occupied grid intervals of length $r$, using one such center per interval. Its mass is zero on letting $r\downarrow0$. Gap endpoints form a countable set and have zero mass as well. This proves $\mu(\partial S)=0$. Every neighborhood of a support point therefore meets the interior in positive measure.

## 5. An optimizer always has a density

In fact $\mu$ has a density of Sobolev class $H^{1/4}(\mathbb R)$ when extended by zero. Here the convention for $H^s$ is square-integrability of the Fourier transform with weight $(1+|\xi|^2)^s$ in the squared norm. This improves the conclusion about the interior by excluding singular mass even inside the occupied intervals. The translation argument in this section needs only optimality and support away from the endpoints.

Translate the whole measure by $h$ and write $\mu_h$ for the result. For all sufficiently small positive and negative $h$ this is feasible. Then
$$
                     J(\mu_h)-J(\mu)=O(h^2).                       \tag{8}
$$
To see this fix $0<c<d<1$ strictly enclosing the support. In the killed bridge representation the penalties act inside $[c+h,d+h]$. The weighted transition kernel between its ends is independent of $h$ by time homogeneity and dominated by $p_{d-c}$. The only dependence on $h$ is in $l_{c+h}$ and $l_{1-d-h}$ at the two outer ends. Thus the objective is twice continuously differentiable near zero with vanishing first derivative by optimality.

Put $\nu_h=(\mu_h-\mu)/h$. The curvature of $z\mapsto e^{-\mathrm e z}$ on $[0,\lambda]$ is bounded below by a positive constant. Apply the strong convexity inequality at the midpoint of the two measures. By optimality of $\mu$ and (8) we obtain
$$
        \mathbb E\left[\mathbf1_B\left(\int I_t\,d\nu_h(t)\right)^2\right]\le C.
                                                                    \tag{9}
$$

### Comparison with a stationary process

The two outer entrance factors at $c,d$ differ. To obtain a stationary lower bound use the positive first eigenfunction $\phi(x)=\sqrt{2/b}\sin(\pi x/b)$ of the killed heat kernel. Both $l_c$ and $l_{1-d}$ dominate positive multiples of $\phi$. Here is a direct justification for $l_r$ at any fixed $r>0$. It is strictly positive in the interior by the semigroup. Its inward derivative at zero is positive by the sine series. At $b$ its inward derivative is
$$
                       \int_0^b l_{r/2}(y)l_{r/2}(b-y)\,dy>0
$$
by reflection and the semigroup. The ratio $l_r/\phi$ thus extends to a strictly positive continuous function on the closed interval.

Put $k_n=n\pi/b$ and $\gamma_n=k_n^2/2$. Consider the stationary process $Y$ on $(0,b)$ with initial density $\phi^2$ and transition kernel
$$
                q_u(x,y)=e^{\gamma_1 u}p_u(x,y)\phi(y)/\phi(x).
$$
The kernel has unit mass and preserves $\phi^2$ by the eigenfunction identity. The path law on $[c,d]$ has density $e^{\gamma_1(d-c)}\phi(Y_c)\phi(Y_d)$ relative to Brownian motion with Lebesgue initial measure killed on exiting $(0,b)$, restricted to surviving paths. This follows by telescoping the ratios. The excursion law restricted to $B$ has density a positive constant times $l_c(Y_c)l_{1-d}(Y_d)$ relative to the same measure by the bridge formula. The first comparison therefore gives domination of the stationary path law by a constant times the restricted excursion law. Apply it to the **nonnegative square** in (9), obtaining
$$
                \mathbb E\left(\int\mathbf1_{\{Y_t>a\}}\,d\nu_h(t)\right)^2\le C.
$$

### A Fourier estimate

With $\phi_n(x)=\sqrt{2/b}\sin(k_n x)$ define $A_n=\int_a^b\phi(x)\phi_n(x)\,dx$. The stationary two-time expectation of the indicator product is
$$
               \sum_{n\ge1} A_n^2 e^{-(\gamma_n-\gamma_1)|t-s|}.
$$
This follows for distinct times by the killed sine expansion and at equal times by Parseval. Since $\sum_n A_n^2<\infty$, integration against a finite signed measure in both variables is valid. The first term vanishes after integration by zero total mass of $\nu_h$. Put $r_n=\gamma_n-\gamma_1$ for $n\ge2$. Taking Fourier transforms with $\widehat\sigma(\xi)=\int e^{-i\xi t}d\sigma(t)$ gives
$$
    \int_{\mathbb R} W(\xi)|\widehat{\nu_h}(\xi)|^2\,d\xi\le C,
    \qquad W(\xi)=\sum_{n\ge2}\frac{A_n^2 r_n}{r_n^2+\xi^2}.        \tag{10}
$$
Each exponential kernel gives a nonnegative quadratic form by its integrable Fourier transform, so the interchange of sum and integral on the Fourier side is justified.

We have $W(\xi)\ge c_0(1+|\xi|)^{-3/2}$ for some $c_0>0$. Indeed writing $\theta=\pi a/b$ and integrating twice by parts gives
$$
       A_n=\sqrt{2/b}\,\phi(a)\cos(n\theta)/k_n+O(n^{-2}).
$$
For each consecutive pair, $\cos^2(n\theta)+\cos^2((n+1)\theta)\ge1-|\cos\theta|>0$. Thus $A_n^2+A_{n+1}^2\ge c_1 n^{-2}$ eventually. For large $|\xi|$ take disjoint pairs with $\sqrt{|\xi|}\le n,n+1\le2\sqrt{|\xi|}$. Each contributes at least $c_2 |\xi|^{-2}$ to $W$, and there are order $\sqrt{|\xi|}$ pairs. A single nonzero term suffices on bounded frequencies.

Now $\widehat{\nu_h}(\xi)=(e^{-ih\xi}-1)\widehat\mu(\xi)/h$. Fatou's lemma as $h\to0$ and the Fourier lower bound give
$$
         \int (1+|\xi|)^{-3/2}\xi^2|\widehat\mu(\xi)|^2\,d\xi<\infty .
$$
The transform of a finite measure is bounded at low frequencies. Consequently $\int (1+|\xi|)^{1/2}|\widehat\mu(\xi)|^2\,d\xi<\infty$. Plancherel proves the asserted density and regularity. This also gives a second proof of atomlessness without invoking the splitting argument.

## Status

This argument uses the classical killed Brownian bridge representation and the elementary two-particle reflection argument, with the [existence, symmetry and no-atom proof](../v6/placement.md) from the previous release. A gap at large budget would need a point obeying (7). The estimate alone gives no contradiction for such a point. In particular it does not exclude multiple interval components or an accumulation of gaps at exceptional points of zero mass. The general form of Stone X remains open in this note.
