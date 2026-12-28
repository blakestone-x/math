# Early coverage on discrete tori and by random interlacements

**28 December 2026 · RI portions independently mathematically audited; external review pending**

**Independent RI review update (28 December):** [two separate cold mathematical audits passed](Independent-RI-Status.md) the random-interlacement moving-window and conditional occupation-profile portions (Theorems 2 and 8), pinned to the original source commit. Prior search found no exact overlap; external priority and peer review remain provisional. The broader torus/linear-rate parts have a first internal mathematical review only.

[Read the paper](Tori-and-interlacements.pdf) · [Editable source](Tori-and-interlacements.tex) · [Proof review and prior work](Audit.md) · [Reproduce finite checks](verify.sh)

How likely is it that a walk has visited every site by half its usual cover time? In a three-dimensional periodic cube with $n$ sites the proposed answer is $\exp(-(1+o(1))\sqrt n)$. More generally the exponent at a fixed fraction $\gamma$ of the usual time is $n^{1-\gamma}$ with leading constant one in every dimension $d\ge3$.

Two mechanisms matter when the walk is replaced by a Poisson collection of transient paths. One can reduce the number of holes at an unchanged average occupation, or raise occupation in an entire region. The calculation below gives an explicit price for their combination.

## Discrete tori

Take simple random walk on $(\mathbb Z/N\mathbb Z)^d$ with $d\ge3$ fixed. Write $n=N^d$, $g_0=\sum_{k\ge0}\Pr_0(X_k=0)$ for the Green constant on the infinite lattice, and $T$ for the number of steps to see all sites. The start counts at time zero.

- [Theorem 1](Torus.tex) proposes $-\log\Pr(T\le g_0 n r)\sim n e^{-r}$ for **every** $r\to\infty$ with $r\le2\log n$. This includes the lower tail, the known Gumbel window and a range of the upper tail. At $r=\gamma\log n$ the earlier sharp range of [Li, Shi and Xu](https://arxiv.org/pdf/2411.16398v3#page=2) was $\gamma>(d+2)/(2d)$ for $0<\gamma<1$.
- Theorem 5 gives conditional uniformity of time allocation when $n e^{-r}\to\infty$. On a deterministic partition into $o(n/r^{63})$ sets, the sum of the absolute differences between the actual visit counts and their uniform allocations is $o(n)$ in conditional probability. The proof gives an exponential bound at scale $ne^{-r}$.
- [Theorem 6](Linear-rate.tex) gives a fixed-time rate $J_d(C)=\lim_{N\to\infty}-n^{-1}\log\Pr(T\le Cn)$ for every $C>1$. It is positive, convex, continuous, strictly decreasing and asymptotic to $\exp(-C/g_0)$ at infinity. The same volume rate applies to covering lattice approximations of a bounded Jordan measurable set of positive volume, from distance $O(N)$, and to covering a cube while staying inside. The latter probability uses the original walk law.

## Interlacements

Write $\mathcal I^u$ for random interlacements on $\mathbb Z^d$, normalized by $\Pr(i\notin\mathcal I^u)=e^{-u/g_0}$. Let $D$ be the closure of a nonempty bounded Lipschitz domain, $D_N=(ND)\cap\mathbb Z^d$, $L=\log N$, $a_N=N^{d-2}/L$ and $u=g_0(2L+\log L+\beta)$. For $|\beta|=o(L)$, Theorem 2 proposes

$$
-\log\Pr(D_N\subseteq\mathcal I^u)
\sim a_N\inf_F\left\{\frac{g_0}{16d}\int_{\mathbb R^d}|\nabla F|^2+
e^{-\beta}\int_D e^{-F}\right\}.
$$

The infimum is over the homogeneous Sobolev space with $F\in L^{2d/(d-2)}$ and weak gradient in $L^2$. The Brownian capacity convention here uses half the integral of the squared gradient. In particular

| Level | Proposed negative log probability |
|---|---|
| $2g_0\log N$ | $\frac{g_0}{8d}\operatorname{cap}_{\mathbb R^d}(D)a_N(\log\log N)^2(1+o(1))$ |
| $\beta$ fixed | $a_N$ times the displayed variational minimum, up to relative error tending to zero |
| $\beta\to+\infty$, $\beta=o(L)$ | $(1+o(1))a_N e^{-\beta}\operatorname{vol}(D)$ |

The first two formulas were predicted by [Li and Shi, Remark 6.3](https://arxiv.org/pdf/2611.14448v1#page=24). We propose proofs and the moving-window extension. [Theorem 8](Profile.tex) identifies the conditional occupation excess against continuous compactly supported tests, with exponential concentration. In the fixed window its profile is $g_0$ times the optimizer. At level $2g_0\log N$, after dividing by $\log\log N$, it is $g_0$ times the equilibrium potential of $D$.

## Method

Expose the walk outside disjoint boxes and record the entrance and exit sites of each excursion. Leave every interior duration unknown. This makes the pieces conditionally independent. Killed Green functions relate a one-site hit probability to expected occupation. Two-site estimates let a tangent inequality bound the cost of coverage uniformly in the exterior record.

For the torus, stop the exterior record using the *expected* total duration of the bridges. Concentration then returns to the original deadline. On the infinite lattice, [the Poisson path model](Interlacements.tex) gives the occupation transform. [The upper bound](Window.tex) uses a dual variational formula. [The lower bound](Lower.tex) makes a change of law harmonic in each box, keeping all the conditional bridge laws. A separate cutting and reassembly argument handles fixed linear times.

## Reproduction and limits

Run `bash verify.sh` with Python 3.10 or newer and assertions enabled. The standard-library programs test [9,236 exact bridge identities, 531 capacity inequalities and a repair encoding](checks.txt), and [the reassembly of all 168 Hamilton paths from a corner of the three by three torus plus 80 larger examples](linear_checks.txt). To build the manuscript run `latexmk -pdf -interaction=nonstopmode -halt-on-error Tori-and-interlacements.tex` with TeX Live including TikZ, Latin Modern and microtype.

This is an AI-assisted proof proposal for the Blake Stone math project. The finite checks do not establish the probability limits. These sharp estimates require transience. The critical behavior of two-dimensional walks, the next-order term for the torus and an explicit formula for $J_d(C)$ are open here.

Related work in this checkpoint includes [the fastest cover over all graphs](../Dubroff-Kahn-Early-Cover-Exponent-20261228/README.md) and [sharp surface cover times](../Dembo-Peres-Rosen-Zeitouni-Planar-Cover-Time-Conjecture-Counterexamples-20261228/Sharp-Surface-Law/README.md).
