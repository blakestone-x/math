# Peaks, critical moments and all strong power classes

This note gives the consequences of [the pointwise staircase theorem](theorem.md), using its notation and hypotheses. In particular $G(n,x)=V(n,x)-D(n,x)\ge0$ is a gap in expected counts, $n$ is an integer and $0<x\le B$. Probabilities below refer to **sampling the initial parameters**, not the item realizations. Write $\kappa=\kappa_\rho$, $\alpha_*=1/(2\kappa)$.

We will use a common elementary form of Theorem 1:
$$
  \psi(n,x)=\min\{1,\max\{(nx^2)^{-1/6},\operatorname{dist}(\log(n/x),\mathcal T)\}\},
  \qquad |G(n,x)-2\kappa\log(1/\psi(n,x))|\le C_0.                       \tag{1}
$$
The set $\mathcal T=\{\log\lambda_j\}$, $\lambda_j=1/m(s_j)$, is uniformly separated because it increases strictly and
$$
             \lambda_{j+1}/\lambda_j=\rho^3(1+O(s_j))                           \tag{2}
$$
by the moment calculation of Theorem 1. Thus every log interval of bounded length meets only a bounded number of anchors, uniformly in location.

## 1. Every dyadic block, including near misses

Consider either sampling convention, for integer $N\ge1$.

* Horizontal: uniform $n\in\{N,\ldots,2N-1\}$ at fixed capacity $x=x_0\in(0,B]$. Set $c=1/x_0$.
* Vertical: fixed $n=N$ and uniform Lebesgue $x\in[X,2X]$ at fixed $0<X\le B/2$. Set $c=1/(2X)$.

Let
$$
 I_N=[\log(cN),\log(2cN)],\quad
 \Delta_N=\operatorname{dist}(I_N,\mathcal T),\quad
 R_N=\min(1,\max(N^{-1/6},\Delta_N)),\qquad
 U_N=2\kappa\log(1/R_N).
$$
The closed log interval is intentional even on the integer grid: an anchor just beyond its upper endpoint may matter.

**Theorem 2.** With constants allowed to depend also on the fixed $x_0$ or $X$,
$$
 \begin{split}
 \sup G&=\operatorname{ess\,sup}G+O(1)=U_N+O(1),\\
 \Pr(G\ge u)&\lesssim e^{-\alpha_*u} &&(u\ge0),\\
 \Pr(G\ge u)&\gtrsim e^{-\alpha_*u} &&(0\le u\le U_N-C),\\
 \Pr(G\ge u)&=0 &&(u>U_N+C)
 \end{split}                                                                    \tag{3}
$$
for a fixed $C$. For each fixed real $\alpha$, putting $\beta=\alpha/\alpha_*$,
$$
 \mathbb E\exp(\alpha G)\asymp
 \begin{cases}
  1,&\beta<1,\\
  1+\log(1/R_N),&\beta=1,\\
  R_N^{1-\beta},&\beta>1 .
 \end{cases}                                                                   \tag{4}
$$

**Proof.** Uniformly on the block the finite cutoff $(nx^2)^{-1/6}$ lies between positive constant multiples of $N^{-1/6}$. Equation (1) gives the pointwise upper cutoff in (3). For $u>C_0$, the event requires $\operatorname{dist}(\log(n/x),\mathcal T)\le r$ and $(nx^2)^{-1/6}\le r$, where $r=\exp(\alpha_*(C_0-u))<1$. Each log interval of radius $r$ carries mass $O(r)$ under vertical sampling by change of variables, and $O(r+1/N)$ under horizontal sampling since successive log points have spacing at least $1/(2N)$. The event is empty unless $r\gtrsim N^{-1/6}$, so $1/N$ is absorbed, even for $N=1$. Only boundedly many anchors enter. This proves the upper tail; small $u$ are automatic.

For the lower bound take $r=c_0 e^{-\alpha_*u}$ with $c_0$ smaller than both $\log(2)/4$ and $\exp(-\alpha_* C_0)$. By taking $C$ large, $u\le U_N-C$ ensures $r$ exceeds any prescribed fixed multiple of $R_N$. In particular $R_N<1$, the finite cutoff is $\le r$, $\Delta_N\le r/2$ and $Nr$ is large. Choose an anchor attaining distance $\Delta_N$ from $I_N$. Its log interval of radius $r$ meets $I_N$ in an interval of length at least $r/2$, even when the anchor lies outside $I_N$ or at either endpoint. In the vertical case this has mass $\gtrsim r$. In the horizontal case the real interval after exponentiating and dividing by $c$ has length at least $Nr/2$ inside $[N,2N]$, so contains at least $Nr/2-2$ admissible integers even omitting the upper endpoint. On this intersection (1) gives $G\ge u$. This proves the lower tail and the essential supremum claim, using $G\ge0$ when $U_N$ is bounded.

For $\alpha>0$ integrate $\alpha e^{\alpha u}\Pr(G\ge u)$ over $u\ge0$ and add one, obtaining (4). For $\alpha<0$ the upper tail guarantees at least half the block has $G$ below a fixed constant, giving a positive lower bound; the upper bound is one. All constants in (4) may depend on $\alpha$.

**Spacing transition.**

* If $\rho^3<2$, the first anchor $\lambda_j\ge cN$ is $\le 2cN$ for all sufficiently large $N$. If $\rho^3=2$ and that anchor exceeds $2cN$, then $\lambda_{j-1}<cN$ and (2) give $\log(\lambda_j/(2cN))=O(N^{-1/3})$, since $\lambda_{j-1}\asymp N$ and $\lambda_{j-1}\asymp s_{j-1}^{-3}$. Thus in both cases $R_N=N^{-1/6}$ eventually. On **every** large block the peak is $(\kappa/3)\log N+O(1)$, and (4) grows like $\log N$ at the critical exponent and like $N^{(\beta-1)/6}$ above it.
* If $\rho^3>2$, there are infinitely many blocks of full height and infinitely many with $G=O(1)$ everywhere. For the first choose an integer $N$ nearest to $\lambda_j/(c\sqrt2)$; for the second choose it nearest to $a\lambda_j/c$ with fixed $1<a<\rho^3/2$. In the second case $I_N$ stays a positive distance from the two surrounding log anchors. Formula (4) also covers the intermediate blocks.

## 2. Exact exponential threshold on all rectangles

Take a product $R=I\times J$ of a nonempty finite interval of consecutive positive integers and an interval of positive length in $(0,B]$, with normalized counting and Lebesgue measures respectively. Either coordinate may instead be a singleton with point evaluation. Infima are literal pointwise infima. The gap is Borel by Bellman recursion and integration.

**Theorem 3.** For all such rectangles, uniformly,
$$
                 \Pr_R\{G-\inf_R G\ge u\}\le C e^{-\alpha_*u}
                        \qquad(u\ge0).                                         \tag{5}
$$
No larger exponent works with a uniform constant. For $w=e^{\alpha G}$ and real $\alpha$, the precise ranges are
$$
\begin{array}{c|c|c}
\text{condition}&\text{definition}&\text{range of }\beta=2\kappa\alpha\\ \hline
\text{strong } A_1&
      \sup_R(\operatorname{Avg}_R w)/\inf_R w<\infty &0\le\beta<1\\
\text{strong } A_p,\quad 1<p<\infty&
      \sup_R(\operatorname{Avg}_R w)(\operatorname{Avg}_R w^{-1/(p-1)})^{p-1}<\infty
     &-(p-1)<\beta<1 .
\end{array}                                                                   \tag{6}
$$
Thus the probability inequality holds at the critical rate itself, although the corresponding strong exponential moment bound fails.

**Proof.** First observe the uncentered upper tail on each full block in (3) has a constant **independent** of $x_0$ or $X$ in their allowed ranges. The upper-tail proof used only the lower finite cutoff $\gtrsim_B N^{-1/6}$, uniform bounded density or spacing after taking logarithms, and separation of anchors. If $\max I/\min I\ge2$, cover $I$ by the usual integer blocks $[2^j,2^{j+1})$ meeting it, of total size at most a constant times $|I|$, and apply that upper bound for each fixed capacity. If $\sup J\ge2\inf J$ and $J$ is not a singleton, cover $J$ by the successive halvings $[\sup J/2,\sup J]$, $[\sup J/4,\sup J/2]$, and so on, also when $\inf J=0$. Total length is at most $2|J|$; apply the vertical upper bound at each fixed horizon. Either argument gives (5) since $G\ge0$.

It remains to treat coordinate ratios at most two with $\inf J>0$. Write $N=\min I$, $X=\inf J$, $h=(NX^2)^{-1/6}$, $y=\log(n/x)$, and
$$
      \psi_0(y)=\min(1,\max(h,\operatorname{dist}(y,\mathcal T))).
$$
Then $\psi\asymp\psi_0$ on $R$ since $NX^2\le nx^2\le8NX^2$. Thus
$$
   G-\inf_R G=2\kappa\log\left(\frac{\sup_R\psi_0}{\psi_0(y)}\right)+O(1).          \tag{7}
$$
The log span of $y$ is $L=\log(\max I/N)+\log(\sup J/X)\le\log4$; a singleton contributes zero. If $L\le\inf_R\psi_0$, its 1-Lipschitz property bounds the ratio in (7) by two. This includes $L=0$.

Otherwise $\sup_R\psi_0\le2L$. For large enough fixed $u$ the event in (5) implies $\psi_0(y)\le r=C' L e^{-\alpha_*u}<1$. There is nothing to prove if $h>r$. Condition on the coordinate of smaller log span. The other span is at least $L/2$. If it is the capacity coordinate, the conditional log density is bounded by $2/\log(\sup J/X)\le4/L$, giving mass $O(r/L)$ per anchor. If it is the integer coordinate, the count in each log interval of radius $r$ is at most $4Nr+1$; moreover $|I|\ge N\log(\max I/N)\ge NL/2$. Since $r\ge h\ge B^{-1/3}N^{-1/6}$, the extra one also gives $O_B(r/L)$ after normalization. Summing over boundedly many anchors proves (5) even with one coordinate fixed. Estimating on the wider span after conditioning on the other coordinate, rather than iterating two weak estimates, avoids losing the endpoint exponent.

Integration of (5) proves the $A_1$ inequality for $0\le\beta<1$. This implies $A_p$ by bounding $w^{-1/(p-1)}$ by its value at the infimum of $w$. If $-(p-1)<\beta<0$ apply $A_1$ instead to $w^{-1/(p-1)}$ and bound $w$ using that infimum.

For sharpness use horizontal blocks at any one fixed $x_0>0$ in range, along the full-height subsequence from §1. On at least half of each block $G$ is bounded uniformly. Thus the infimum stays bounded, and the lower bound in (3) at $u=U_N-C\to\infty$ rules out every larger exponential rate in (5). By (4) the positive exponential moments diverge for $\beta\ge1$; negative moments stay bounded below by a positive constant. This proves failure of $A_p$ for $\beta\ge1$ and, by using the dual power, for $\beta\le-(p-1)$. It also excludes $\beta\ge1$ for $A_1$. Finally $\beta<0$ gives $\inf w\to0$ on these blocks but the average stays bounded below, excluding the remaining $A_1$ cases.
