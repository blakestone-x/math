# A sharp fractional deficit for extremal single-deletion mixed balls

For fixed $q\ge3$ and $q\le D\le2q-2$, let $m=n+2-D$ and let $E_{1,D-1}(w)$ be the set of length-$n$ words obtainable from an $m$-letter center by at most one deletion and $D-1$ insertions. Let $N_{\mathrm{cyc}}(n)$ denote the local alignment count of the cyclic center $w_i=i\bmod q$, with precisely the local rejection rule of Yu, Ge and Schwartz.

We prove the sharp asymptotic deficit

$$\max_{w\in\Sigma_q^m}|E_{1,D-1}(w)|=N_{\mathrm{cyc}}(n)-\Theta_{q,D}(n^{D-q+3/2}).$$

The cyclic count is an effectively computable eventual polynomial of degree $D$. Their diameter theorem and leading-coefficient comparison imply the same expansion for the maximum size of a length-$n$ insertion–deletion anticode of graph diameter at most $2D$, for all sufficiently large $n$. For $q=D=3$, the deficit has order $n^{3/2}$.

The lower bound follows by detecting either many short equal-letter collisions or long periodic intervals. The matching upper bound sharpens the prior broken-period-center estimate: in the single-deletion regime a change of synchronous index offset by $q$ forces at least $q-1$ insertions into one bounded cluster, and the lone deletion lies nearby.

**Scope:** This gives the integer-power expansion through degree $D-q+2$ and the order of the first fractional defect relative to the cyclic polynomial. It neither computes the leading fractional coefficient nor classifies exact finite maximizers. It does not cover $q=2$, $D<q$, or $D\ge2q-1$.

- [Standalone proof (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification and priority](VERIFICATION.md)

**Primary prior:** [Yu–Ge–Schwartz, arXiv:2612.45649v1](https://arxiv.org/html/2612.45649v1), Theorem 1.1, equations (16)–(20), and the proof of Lemma 6.2. The local alignment count, repetition construction, comparison bounds, and broken-period center are their work. The new theorem obtains a smaller deficit scale and matching lower bound in the stated single-deletion regime. [Abbasian–Mirmohseni–Nasiri Kenari, arXiv:2410.15290v1](https://arxiv.org/html/2410.15290v1), Theorem 2, gives a specified-center single-deletion double-insertion cardinality formula in terms of intersection statistics (including $q=D=3$); their concluding section explicitly leaves maximization/minimization open. We do not claim a first specified-center formula. Bar-Lev–Etzion–Yaakobi's binary radius-one work is also credited.

Two independent internal analytic audits passed both the deficit proof and the eventual polynomial. External mathematical review and priority assessment remain pending.
