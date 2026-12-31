# Sharp logarithmic Gaussian smoothing entropy under fractional moment constraints

## Abstract

A centered perturbation of a Gaussian cannot be assessed solely by its mean-squared amplitude: cancellation makes the smoothed relative entropy much smaller. Lytras recently gave a fourth-moment Gaussian convolution bound for analyzing stochastic-gradient Langevin dynamics. We determine the exact minimax small-moment asymptotic when the available moment has order $2<p<4$, with matching logarithmic factors and constants. With $G$ standard Gaussian, independent centered $X$ satisfying $\mathbb E|X|^p\le\varepsilon$, the supremum of $D(G+X\|G)$ is asymptotic to $C_p\varepsilon[\log(1/\varepsilon)]^{1-p/2}$, where $C_p=2^{-p/2}(2/(p-2))((p-2)/p)^{p/2}$. In the reverse direction the supremum is asymptotic to $2^{-p/2}\varepsilon[\log(1/\varepsilon)]^{-p/2}$, also for $p=2$. The constants are dimension independent and are achieved asymptotically by sparse symmetric three-point perturbations. The forward supremum at $p=2$ is exactly $\varepsilon/2$, while at $p\ge4$ it has the classical quadratic small-variance form $\tfrac14\varepsilon^{4/p}$. This creates a sharp fractional-moment information phase diagram. We apply the result to exact two-direction minimax path-space relative entropy between SGLD and the full-gradient Euler scheme at fixed horizon. No sharp last-iterate relative entropy assertion is made.

## 1. Source and statements

Iosif Lytras, *KL convergence of SGLD algorithm under a fourth-moment stochastic-gradient noise assumption*, [arXiv:2612.48437v1](https://arxiv.org/abs/2612.48437v1), Lemma 5.1 (Eq. 3) and Corollary 8.1, gives the centered Gaussian-convolution bound
$$
D(W+\sqrt{s}G\|\sqrt{s}G)\le\frac{\mathbb E|W|^4}{4s^2}. \tag{1}
$$
His §8 derives this from I-MMSE and a conditional covariance bound. The source invokes a finite fourth moment, allows a discontinuous state-dependent oracle, and uses refined shifted composition for final-iterate bounds. The source credits Paulin--Whalley, [arXiv:2604.24632v3](https://arxiv.org/abs/2604.24632v3), actual Theorem G.3, for Gaussian convolution Wasserstein bounds; that theorem uses a $2q$ moment for a $W_q$ bound with $q\ge2$. The fourth-moment bound (1), the classical Gaussian-channel entropy identity and Gaussian maximum-entropy principle are antecedents. Our main new claim is the exact logarithmic minimax law below the fourth-moment threshold (both forward and reverse directions), not a new proof of (1) or a new general SGLD last-iterate theorem.

For fixed dimension $d\ge1$ let $G\sim N(0,I_d)$. For $p\ge2$ and $\varepsilon>0$, take the class of all independent centered random vectors $X$ with $\mathbb E|X|^p\le\varepsilon$ (Euclidean norm), and define
$$
F_{p,d}(\varepsilon)=\sup_X D(\mathcal L(G+X)\|\mathcal L(G)),\qquad
R_{p,d}(\varepsilon)=\sup_X D(\mathcal L(G)\|\mathcal L(G+X)).
$$
Here $D$ is relative entropy with natural logarithms. Set $L=\log(1/\varepsilon)$ as $\varepsilon\downarrow0$.

**Theorem 1.** The following asymptotic equivalents hold with estimates uniform over all $d\ge1$:
$$
\begin{array}{lll}
p=2:&F_{2,d}(\varepsilon)=\varepsilon/2&\text{(exact supremum)},\\
2<p<4:&F_{p,d}(\varepsilon)\sim C_p\,\varepsilon L^{1-p/2},
&C_p=2^{-p/2}\dfrac{2}{p-2}\left(\dfrac{p-2}{p}\right)^{p/2},\\
p\ge4:&F_{p,d}(\varepsilon)\sim \tfrac14\varepsilon^{4/p}.&
\end{array} \tag{2}
$$
In addition, for $2\le p<4$,
$$
R_{p,d}(\varepsilon)\sim 2^{-p/2}\varepsilon L^{-p/2}. \tag{3}
$$
All lower bounds use perturbations of a single Gaussian coordinate, including symmetric ternary laws. The optimizing sequences may depend on $\varepsilon$; the theorem is minimax over moment-constrained laws, not a claim of the same asymptotic for every fixed input distribution. No reverse asymptotic for $p\ge4$ is asserted.

## 2. A central/tail reduction that controls both entropy directions

Fix $2\le p<4$ and choose a fixed $c$ with $0<c<4/p-1$. Take $R=\sqrt{cL}$, $q=\mathbb P(|X|>R)$, and denote by $U$ and $V$ the conditional laws of $X$ on the central and tail sets, respectively. The case $q=0$ is treated by setting the tail terms to zero. For small $\varepsilon$,
$$
0\le q\le \varepsilon R^{-p}<\tfrac12,\qquad
|\mathbb E U|\le\frac{\varepsilon R^{1-p}}{1-q},\qquad
\mathbb E|U|^2\le\frac{\varepsilon^{2/p}}{1-q}. \tag{4}
$$
The first is Markov's inequality, the second follows from centering and the tail first-moment bound, and the third from Lyapunov's moment inequality.

Let $\phi$ be the Gaussian density. Write the density ratios with respect to $\phi$ as $f_0$ for $G+U$, $f_1$ for $G+V$, and $f=(1-q)f_0+q f_1$ for $G+X$. The proxy that replaces the central component by the unperturbed Gaussian is
$$g=1-q+q f_1.$$
Expectations denoted $\mathbb E_\phi$ below refer to integration against $\phi$.

Let $m=\mathbb E U$, $v=\mathbb E|U|^2$ and let $U'$ be an independent copy. The exact second-moment identity for a Gaussian location mixture gives
$$
\chi^2(f_0,\phi):=\mathbb E_\phi(f_0-1)^2
=\mathbb E e^{U\cdot U'}-1.
$$
Indeed the ratio of a shift by $u$ is $\exp(u\cdot y-|u|^2/2)$, and the Gaussian expectation of the product of two such ratios is $\exp(u\cdot u')$. Since $|U|\le R$, the bound $e^z-1-z\le e^{|z|}z^2/2$ yields
$$
\Delta:=\chi^2(f_0,\phi)\le |m|^2+\tfrac12 e^{R^2}v^2
=O(\varepsilon^{1+\eta}) \tag{5}
$$
for some $\eta>0$ depending only on $p,c$, uniformly over all input laws and dimensions. Here (4) gives the first term $O(\varepsilon^2 R^{2-2p})$ and the second $O(\varepsilon^{4/p-c})$.

All forward entropies of the mixtures are finite by convexity and their finite second moments. The exact relative entropy identity
$$
D(f\phi\|\phi)=D(g\phi\|\phi)+\mathbb E_\phi[(f-g)\log g]+D(f\phi\|g\phi)
$$
is legitimate: $g\ge1-q$, and
$$
D(f\phi\|g\phi)\le\mathbb E_\phi\frac{(f-g)^2}{g}\le(1-q)\Delta.
$$
Moreover $\mathbb E_\phi(\log g)^2\le Cq$ for an absolute constant $C$. For $g<1$, the log is bounded in magnitude by $-\log(1-q)\le2q$; for $g\ge1$ use $\log g\le\log(1+q f_1)$ and $\log^2(1+t)\le C t$ for all $t\ge0$, and $\mathbb E_\phi f_1=1$. This also ensures the cross term exists absolutely. Cauchy--Schwarz therefore gives
$$
|D(f\phi\|\phi)-D(g\phi\|\phi)|\le\Delta+C\sqrt{\Delta q}
=o(\varepsilon L^{-p/2}). \tag{6}
$$
The final estimate follows from (4)--(5), uniformly in $d$; it is smaller than either main entropy scale in the theorem.

We require the analogous comparison for reverse KL. Jensen's inequality applied to the central exponential mixture gives, pointwise in $y$,
$$f_0(y)\ge e^{m\cdot y-v/2}.$$
With $h=(1-q)(f_0-1)/g$, we have $f/g=1+h$, a pointwise convex combination of $f_0$ and $1$, hence $1+h\ge\min(f_0,1)$. The difference of reverse entropies is $-\mathbb E_\phi\log(1+h)$. The linear term has bound
$$
|\mathbb E_\phi h|
=(1-q)|\mathbb E_\phi[(f_0-1)(g^{-1}-1)]|
\le C\sqrt{\Delta q}.
$$
Indeed $\mathbb E_\phi(f_0-1)=0$ and $\mathbb E_\phi(g^{-1}-1)^2\le Cq$: for $g<1$ the inverse difference is bounded by $2q$, and for $g\ge1$ use $(1-1/g)^2\le\min(1,(q f_1)^2)\le q f_1$.

For the nonlinear remainder $\mathcal R(h)=-\log(1+h)+h\ge0$, on $f_0\ge1/2$ we have $1+h\ge1/2$ and Taylor's theorem gives $\mathcal R(h)\le2h^2$, whose expectation is $O(\Delta)$. On $f_0<1/2$, $h<0$ and
$$0\le\mathcal R(h)\le -\log(1+h)\le-\log f_0\le -m\cdot y+v/2.$$
Since $v\to0$, this exceptional event implies $m\cdot y<-c_0$ for an absolute $c_0>0$. If $m=0$ the event is empty for sufficiently small $\varepsilon$. Otherwise $m\cdot G$ is normal of variance $|m|^2$, and the expectation of $(-m\cdot G+v/2)\mathbf1_{\{m\cdot G<-c_0\}}$ is exponentially small in $1/|m|^2$. By (4) this is $o(\varepsilon L^{-p/2})$, uniformly in all inputs and dimensions. These bounds also ensure reverse entropies are finite. Consequently
$$
|D(\phi\|f\phi)-D(\phi\|g\phi)|=o(\varepsilon L^{-p/2}). \tag{7}
$$
Equations (6)--(7) rigorously justify replacing the large central mass by the exact Gaussian, retaining the same rare tail.

## 3. Forward upper bound and exact logarithmic constant

Assume $2<p<4$ and $q>0$. By convexity of relative entropy in its first argument,
$$
D(g\phi\|\phi)
\le\mathbb E_V D((1-q)\phi+q\phi(\cdot-V)\|\phi).
$$
For a single shift of norm $a=|V|$, write $D_q(a)$ for that two-component divergence. Under the Gaussian component the expected log density ratio is at most zero by Jensen. Under the shifted component the log ratio has the law
$$\log(1-q+q e^{aZ+a^2/2}),\qquad Z\sim N(0,1).$$
Using $\log(1+e^w)\le w_++\log2$ and $|u_+-v_+|\le|u-v|$,
$$
D_q(a)\le q\left[(a^2/2-\log(1/q))_++a\,\mathbb E|Z|+\log2\right]. \tag{8}
$$
For small $\varepsilon$, (4) gives $\log(1/q)\ge L$. The two error terms in (8) integrated over the tail are bounded by $C\varepsilon R^{1-p}+C\varepsilon R^{-p}=o(\varepsilon L^{1-p/2})$. The main term is bounded using the $p$th-moment constraint:
$$
\mathbb E\!\left[\mathbf1_{\{|X|>R\}}(|X|^2/2-L)_+\right]
\le\varepsilon\sup_{a>0}\frac{(a^2/2-L)_+}{a^p}.
$$
A one-variable optimization, with $u=a^2/(2L)>1$, gives
$$
\sup_{a>0}\frac{(a^2/2-L)_+}{a^p}
=2^{-p/2}L^{1-p/2}\sup_{u>1}\frac{u-1}{u^{p/2}}
=C_p L^{1-p/2}, \tag{9}
$$
where the maximum is attained at $u=p/(p-2)$. This proves the desired upper constant by (6). If $q=0$, (6) directly bounds the original divergence by a negligible term.

For the lower bound, choose any unit vector $e$ and
$$
a=\sqrt{\frac{2pL}{p-2}},\quad q=\frac{\varepsilon}{a^p},\quad
\mathbb P(X=ae)=\mathbb P(X=-ae)=q/2,\quad
\mathbb P(X=0)=1-q.
$$
The moment is exactly $\varepsilon$ and the mean zero. The Gaussian-channel chain identity (also used by Lytras in §8) gives
$$
D(G+X\|G)=\tfrac12\mathbb E|X|^2-I(X;G+X)\ge\tfrac12 q a^2-H(X).
$$
The entropy of the ternary law is
$$H(X)=q\log(2/q)-(1-q)\log(1-q)=q[L+p\log a+\log2+1+O(q)].$$
Thus the divergence is at least
$$q[a^2/2-L-O(\log L)]=(C_p-o(1))\varepsilon L^{1-p/2},$$
which proves the matching constant.

## 4. Reverse upper bound and exact constant

Take $2\le p<4$. Convexity of relative entropy in its second argument similarly reduces the proxy $g$ to single-shift mixtures. Their reverse divergence is exactly
$$
J_q(a)=-\log(1-q)-\mathbb E_\phi\log(1+x),\quad
x=\frac{q}{1-q}e^{aZ-a^2/2}. \tag{10}
$$
In particular $0\le J_q(a)\le-\log(1-q)=q(1+O(q))$. Fix $0<\gamma<2$. For $a^2\le(2-\gamma)L$, use $\log(1+x)\ge x/(1+x)$:
$$
\mathbb E_\phi\log(1+x)\ge
\frac{q}{1-q}\,\mathbb E_{N(a,1)}\frac1{1+x}.
$$
Under the shifted Gaussian,
$$
\log x=\log(q/(1-q))+a^2/2+aZ.
$$
By (4), $\log(q/(1-q))\le-L+O(1)$ uniformly for small $\varepsilon$. Thus the mean of $\log x$ is at most $-\gamma L/2+O(1)$ and its Gaussian standard deviation at most $\sqrt{2L}$. In fact the event $\log x>-\gamma L/4$ has probability $O(e^{-c_\gamma L})$ by the Gaussian tail bound, including the case $a=0$ directly. On its complement $1/(1+x)\ge1-e^{-\gamma L/4}$. Hence the shifted expectation is at least $1-O(e^{-c'_\gamma L})$, uniformly for these $a$ and all permissible $q$. Inserting into (10) and using $-\log(1-q)\le q/(1-q)$ gives
$$J_q(a)\le C_\gamma q e^{-c'_\gamma L}\quad\text{if }a^2\le(2-\gamma)L.$$
Integrate over the conditional tail; the total contribution of small $a$ is $o(\varepsilon L^{-p/2})$ by (4). For $a^2>(2-\gamma)L$, use $J_q(a)\le q(1+O(q))$. The mass of those shifts in the original input law is at most $\varepsilon[(2-\gamma)L]^{-p/2}$. Using (7) gives
$$
\limsup_{\varepsilon\downarrow0}
\frac{R_{p,d}(\varepsilon)}{\varepsilon L^{-p/2}}\le(2-\gamma)^{-p/2}.
$$
Let $\gamma\downarrow0$.

For the matching lower bound choose $\gamma>0$, $a=\sqrt{(2+\gamma)L}$ and the same symmetric ternary law with $q=\varepsilon/a^p$. Writing $x_\pm=(q/(2(1-q)))e^{\pm aZ-a^2/2}$,
$$
D(G\|G+X)=-\log(1-q)-\mathbb E\log(1+x_++x_-).
$$
Since $\log(1+x_++x_-)\le\log(1+x_+)+\log(1+x_-)$, it suffices to bound each expectation by $o(q)$. By changing Gaussian measure in each term,
$$
\mathbb E\log(1+x_+)=\frac{q}{2(1-q)}\ \mathbb E_{N(a,1)}\frac{\log(1+x_+)}{x_+}.
$$
Under $N(a,1)$ the log of $x_+$ is
$$\log(q/(2(1-q)))+a^2/2+aZ=\gamma L/2-O(\log L)+aZ.$$
It tends to positive infinity in probability, because $a=O(\sqrt L)$ and $\gamma>0$ is fixed. The ratio $\log(1+x_+)/x_+$ lies in $[0,1]$ and tends to zero, so its expectation tends to zero. The negative-shift case is symmetric. Consequently $D(G\|G+X)=q(1-o(1))$. This gives the lower constant $(2+\gamma)^{-p/2}$; letting $\gamma\downarrow0$ proves (3), including $p=2$.

## 5. Endpoints and scaling

For $p=2$, convexity or the Gaussian-channel identity gives $F_{2,d}(\varepsilon)\le\varepsilon/2$. In the three-point law with $q=\varepsilon/a^2$ and $a\to\infty$, input entropy tends to zero, so the lower bound tends to $\varepsilon/2$ for every fixed $\varepsilon>0$. This proves the exact supremum.

For $p\ge4$, Lytras's inequality (1) at $s=1$ and the moment inequality give $F_{p,d}(\varepsilon)\le\varepsilon^{4/p}/4$. Take $X=\pm\varepsilon^{1/p}e$ with equal probability. The projection of $G+X$ to $e$ has variance $1+\varepsilon^{2/p}$ and zero mean. Gaussian maximal differential entropy at fixed variance, or relative entropy to its moment-matched Gaussian, yields
$$D(G+X\|G)\ge\tfrac12[\varepsilon^{2/p}-\log(1+\varepsilon^{2/p})]\sim\tfrac14\varepsilon^{4/p}.$$
This proves the forward endpoint and upper-order phase. It is a consequence of the source fourth-moment bound, not claimed as a new optimization theorem at $p\ge4$.

For a Gaussian of covariance $sI_d$, $s>0$, invariant linear scaling reduces the moment budget to $\varepsilon=s^{-p/2}\mathbb E|W|^p$. Equations (2)--(3) thus apply to $D(W+\sqrt s G\|\sqrt s G)$ and its reverse in the small-budget regime. The constants and all errors used above are independent of $d$, since the Gaussian single-shift calculations depend only on $a$, and the central comparison uses Euclidean norms and the one-dimensional projection $m\cdot G$.

## 6. Exact minimax SGLD path-space consequence

Consider two discrete chains with the same initial distribution, common deterministic mean step $x-\lambda h(x)$, Gaussian noise covariance $2\lambda I_d/\beta$, $\beta>0$, and centered fresh oracle errors in the SGLD chain. In symbols the full-gradient Euler kernel is
$$ Q_\lambda(x,\cdot)=\mathcal L(x-\lambda h(x)+\sqrt{2\lambda/\beta}G),$$
while SGLD uses
$$ P_\lambda(x,\cdot)=\mathcal L(x-\lambda h(x)-\lambda Z(x,\omega)+\sqrt{2\lambda/\beta}G).$$
Assume each $\omega,G$ fresh independent of each other and the past, and take measurable $h,Z$ with $\mathbb E_\omega Z(x,\omega)=0$, $\sup_x\mathbb E_\omega|Z(x,\omega)|^p\le M$ for fixed $M>0$. No differentiability of the oracle is needed. Set
$$\varepsilon_\lambda=M(\beta\lambda/2)^{p/2}.$$
Translation and Gaussian scaling show that every one-step forward divergence $D(P_\lambda(x)\|Q_\lambda(x))$ is at most $F_{p,d}(\varepsilon_\lambda)$ and its reverse at most $R_{p,d}(\varepsilon_\lambda)$.

By the chain rule for relative entropy the entire path laws over $n$ transitions satisfy
$$
D(P^{[n]}_\lambda\|Q^{[n]}_\lambda)\le n F_{p,d}(\varepsilon_\lambda),
\qquad
D(Q^{[n]}_\lambda\|P^{[n]}_\lambda)\le n R_{p,d}(\varepsilon_\lambda).\tag{11}
$$
Here the superscript denotes the **joint path law**, including the common initial value; no composition ambiguity is intended. Conditional on the current state each transition density is positive and the local divergences are bounded; iterating the ordinary chain rule proves (11).

Both upper bounds are exact minimax identities: choose a state-independent oracle law with normalized noise $X=-\sqrt{\beta\lambda/2}Z$ arbitrarily close to attaining the relevant one-step supremum. Then the conditional divergence is independent of the current state and equals that one-step value, so the chain rule is an equality at $n$ times this value. Taking the supremum over all admissible oracle laws (possibly depending on $\lambda$) proves the identities, even with any fixed common measurable $h$ and fixed initial distribution. For $2<p<4$ and a fixed horizon $T>0$ with $n\lambda\to T$, the sharp forward minimax path entropy is
$$
n C_p\,\varepsilon_\lambda[\log(1/\varepsilon_\lambda)]^{1-p/2}(1+o(1)),
$$
of order $\lambda^{p/2-1}[\log(1/\lambda)]^{1-p/2}$, and the reverse is
$$
n\,2^{-p/2}\varepsilon_\lambda[\log(1/\varepsilon_\lambda)]^{-p/2}(1+o(1)).
$$
Both constants are exact under the stated uniform moment constraint. The reverse statement also covers $p=2$. By marginalization these give upper bounds for last-iterate divergence, but equality at the joint path-law level does **not** imply last-iterate minimax sharpness. Nor do we compare either chain here with the continuous-time Langevin diffusion, whose discretization has separate errors. The source's stronger state-dependent fourth-moment assumptions and shifted-composition last-iterate analysis address a different problem.

## 7. Scope

The minimax laws optimize over arbitrary centered input distributions satisfying a single Euclidean moment bound, with fresh independent Gaussian noise. The rare symmetric laws show why the fractional-moment threshold involves logarithms: on the optimal forward scale their shifts beat the Gaussian likelihood-ratio threshold by a fixed factor, whereas the reverse extremizers approach the Gaussian detection threshold. The fourth-moment endpoint is the established Lytras result plus the Gaussian variance lower bound. The substantive extension is the exact dimension-free fractional-moment logarithmic constants, reverse law, and path-space sharpness. No claim is made to a general final-iterate SGLD rate, arbitrary dependent gradient noise, or an experimentally measured algorithm.
