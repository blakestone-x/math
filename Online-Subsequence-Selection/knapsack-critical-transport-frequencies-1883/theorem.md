# A transport criterion for frequencies at the square-root boundary

Which distributions can describe the frequencies of a deterministic sequence of expected knapsack deficits? At the critical size-tail error, boundedness and the correct mean are not enough. Every nonconstant frequency law has to pay for the motion between its low and high values. We give a static necessary and sufficient condition for a single law, and for any proposed family of subsequential laws together with the exact interval of pointwise limit values. The cost is asymmetric: reflecting a realizable law about its mean can make it impossible.

## 1. Problem and criterion

Use $n$ independent copies of a fixed positive size $W$, unit rewards and capacity one. Absence at $+\infty$ is allowed and contributes zero. Let $P_n$ be the maximum count after seeing all sizes and write
$$
 H_n=\sup\{n\mathbb E b(W):0\le b\le1,\ n\mathbb E[Wb(W)]\le1\},
 \qquad \Delta_n=H_n-\mathbb E P_n .
$$
Here $b$ is a measurable selection probability, zero at absence; it can split any atom at the cutoff. Fix $d>0$. We allow precisely the size-tail condition
$$
                 F(t)=\Pr(W\le t)=t^d(1+O(\sqrt t))
                       \qquad(t\downarrow 0).                         \tag{1}
$$
Define
$$
 \gamma=\frac1{d+1},\qquad c=\frac{d+1}{d+2},\qquad
 C=\frac12+\frac{c\gamma}2=\frac12+\frac1{2(d+2)}.
$$
Write $I$ for the full set of subsequential limits of $\Delta_n$, and $\mathcal L$ for the full set of weak subsequential limits of the probabilities
$$
                  \pi_N=\frac1N\sum_{n=1}^N\delta_{\Delta_n}.
$$
These frequencies concern varying horizons, not the randomness of one offline sort.

Let $I=[l,u]$ be any compact interval with $1/2<l\le C\le u$ and let $\rho$ be a probability on $I$ with mean $C$. Put
$$
 \rho_-(dv)=(C-v)_+\rho(dv),\qquad
 \rho_+(dv)=(v-C)_+\rho(dv),\qquad
 m=\rho_-(I)=\rho_+(I).
$$
For $B<\infty$, $B\ge0$, the **bridge test** asks for a nonnegative Borel measure $\Lambda$ of mass $m$ on $[l,C)\times(C,u]$ with the following two properties:

* Lower and upper tails dominate the doubled, capped tails:
$$
 \begin{aligned}
   \Lambda\{x\le t\}&\ge\min\{2\rho_-([l,t]),m\} &&(l\le t<C),\\
   \Lambda\{w\ge t\}&\ge\min\{2\rho_+([t,u]),m\} &&(C<t\le u).
 \end{aligned}                                                       \tag{2}
$$
* As measures on $I$,
$$
 \mathcal B_\Lambda(dv):=
   \left(\int_{\{x<v<w\}}\frac{d\Lambda(x,w)}{\sqrt{v-x}}\right)dv
                                \ \le\ B\rho(dv).                    \tag{3}
$$
In particular (3) is required on **every Borel set**, and its left side has no atoms. The integral of the kernel over $(x,w)$ is $2\sqrt{w-x}$. For $m=0$, necessarily $\rho=\delta_C$ and $\Lambda=0$ works, even on a singleton interval.

**Theorem (joint classification).** The pairs $(I,\mathcal L)$ arising under (1) are exactly the following:

1. $I=[l,u]$ with $1/2<l\le C\le u<\infty$;
2. $\mathcal L$ is a nonempty compact connected family in the weak topology of probabilities on $I$, all of mean $C$;
3. every member of $\mathcal L$ passes (2)–(3) with **one common finite bound** $B$. The witnesses $\Lambda$ may differ; no continuity of the choice is required.

Each admissible pair is obtained separately with a strictly positive smooth density on $(0,\infty)$, with a purely atomic law, and with an atomless singular law of full support there. All three size laws satisfy (1). For a fractional offline count the same statement holds upon shifting all deficit values and $C$ down by $1/2$.

**Single-law version.** A probability occurs as a subsequential frequency law for some such size distribution if and only if it occurs as the full weak limit for some such distribution. The criterion is support on a compact interval as in 1, mean $C$ and a finite bridge bound. For the full-limit construction any admissible enclosing interval can be prescribed as the pointwise cluster set. Indeed, apply the joint theorem with $\mathcal L=\{\rho\}$, noting that the sequence of empirical laws is relatively compact. This does not say that the original sequence with that subsequential limit has to converge in frequencies.

## 2. The asymmetry and its consequences

Suppose $\rho\ne\delta_C$ passes the test and let $s,t$ be the minimum and maximum of its support. Then $s<C<t$. In fact $\Lambda$ is carried by $x\ge s,\ w\le t$: violating either condition would put positive bridge mass outside $[s,t]$. For $s<a<C<b<t$ the density of the bridge on $(a,b)$, up to null sets, is at least
$$
 \frac{\min\{\Lambda(x\le a),\Lambda(w\ge b)\}}{\sqrt{t-s}}>0.
$$
Use the first tail below $C$ and the second above it. Consequently the support is all of $[s,t]$, and the density of the absolutely continuous part of $\rho$ has a strictly positive essential lower bound on each compact interior subinterval. Singular parts are not excluded. If $\rho\{s\}>0$, then for almost every $s<v<C$ that density must be at least
$$
           \frac{\min\{2(C-s)\rho\{s\},m\}}{B\sqrt{v-s}},              \tag{4}
$$
by (2) at $s$. Here $B>0$ because $m>0$.

For example let $0<h<C-1/2$ and take $s=C-h$, $t=C+h$. The probability
$$
       \rho(dv)=\frac{3\,1_{\{s<v<t\}}}{8\sqrt{2h(v-s)}}\,dv
                          +\frac14\delta_t(dv)                       \tag{5}
$$
has mean $C$: the continuous part has mass $3/4$ and conditional mean $s+2h/3$. It passes via $\Lambda=m\delta_{(s,t)}$. Its reflection about $C$ fails (4), since it has an atom at the lower end and bounded density immediately above it. Neither a nonconstant finitely supported law nor a nonconstant purely singular law is possible here.

## 3. Proof route

We use only the [critical profile representation, Theorem and (4)](https://github.com/blakestone-x/math/blob/ef82da05378a66ffd5c9bcfe0433c8de24cc21c9/Online-Subsequence-Selection/knapsack-critical-gaussian-representation-1864/theorem.md) from the preceding knapsack results. In particular no classification with a larger remainder is used. The rest of this argument is one-dimensional.

* [Profiles and time changes](profiles.md) reduces the question in both directions to bounded Lipschitz functions with a one-sided upper curvature bound, a uniformly bounded primitive about $C$, and range bounded away from $1/2$. It proves 1 and 2.
* [Excursions](necessity.md) proves 3 by keeping the launch level of each upward passage and trimming two weighted marginals.
* [Three-cap construction](construction.md) realizes each law in 3 as a mixture of time distributions of periodic curves with common bounds. In particular, the test handles atoms without replacing them by bins.
* [Pasting and exact realization](pasting.md) gives a single curve with both required cluster sets, then applies the converse profile argument. This finishes sufficiency.

## 4. Context and limits

[Arlotto and Xie (2020), §9](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) discuss the difference between the expected-budget bound and the offline sort. Their boundedness question is motivation, not a conjecture about empirical distributions. [Arlotto, Kuo and Xie (2026)](https://arxiv.org/abs/2611.37827) study reoptimization and distributional comparisons of random counts; these are different from the deterministic varying-horizon frequencies above. The use of connected sets of limit measures has precedents, for example [Gelfert and Kwietniak, Theorem 1.1(10)](https://arxiv.org/pdf/1404.0456#page=3) in topological dynamics. Periodic paths and their mixtures are also familiar in averaged control; compare [Bright (2015)](https://www.numdam.org/articles/10.1051/cocv/2014060/). We supply the specific constrained construction here rather than appealing to a general orbit or control theorem. Literature comparison on 2026-12-13 is not a priority claim. The result makes no assertion about optimal online policies, genericity among continuous laws or the smallest possible tail-error constant in (1).
