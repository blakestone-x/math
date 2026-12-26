# Critical scaling and the fractional Laplacian in the discrete Derrida–Retaux model

**Proposed proofs for specialist evaluation, 26 December 2026.** Internal audits and finite formal checks are available. External validation and the search for overlapping results remain open.

[Manuscript](paper.pdf) · [Editable master](paper.tex) · [Sources](references.tex) · [Research landscape](LANDSCAPE.md) · [Handoff](HANDOFF.md)

**Correction to the early checkpoints.** The finite-third-moment results below substantially overlap [Hexagon 2612.02330v2](https://hexagonmath.org/2612.02330v2) and [the earlier working paper and notes H10–H71](https://github.com/jackelinemontalvo221-cyber/derrida-retaux-criticality/tree/78276a4f774d9b5bccebddac46a4ede821e31cb3). These cover even the two transition constants, open counts, limiting measures and the factor of two in (34). A [concurrent project](../../Breakthrough-Mission/2026-12-26-stable-DR) also gives the power-law critical asymptotic, broader weak convergence and examples of irregular survival. This supersedes preliminary search assessments in earlier reviews. We retain these derivations with credit and make no priority claim for the overlapping results. See [scope and comparison](priority.tex).

## Why rare initial values matter

Each generation pools resources in groups of $m$ and deducts one unit, stopping at zero. At the transition a single exceptionally well supplied site can keep its line of descent alive for a long time. A few widely separated possible resource levels can change survival at particular times even when their effect on the averaged distribution vanishes. We give a test on the initial probabilities that detects precisely this effect. The long-run yield just above the transition is much less sensitive. Its leading logarithmic rate comes from a linear eigenvalue problem. The same operator describes the statistics of the whole population of paths reaching the root.

## Main results under review

Write $a=m-1$, $f_n(k)=m^k P(X_n=k)$ and $g_n=E[m^{X_n}]$. Assume criticality $a E[X_0m^{X_0}]=g_0<\infty$. Let $Q(x)=1+\sum_{k\le x} k^3 f_0(k)$ tend to infinity with $Q(tx)/Q(x)\to t^{2-r}$ for every $t>0$ and some $0<r\le2$. Set $b(x)=x^2/Q(x)$. This includes tilted power laws of index $-2-r$ and logarithmic corrections.

* The [weak profile](stable.tex) $V_r$ has $V_r(0)=r(r+2)/2$. The [exact lattice correction](irregular.tex) gives $a n^2 f_n(K-n)=V_r(K/n-1)+a(n/K)^2 C(K)+o(1)$ uniformly for $K>n$, even when $C(K)$ is unbounded. The full local prediction, its survival consequence $a^2 n^2 P(X_n>0)\to V_r(0)$ and the following initial-data test are equivalent.

$$\lim_{\epsilon\downarrow0}\limsup_{K\to\infty}K^2\sum_{0\le h\le\epsilon K}\frac{b(h+1)}{h+1}f_0(K-h)=0.$$

* The test is automatic for $r>1$. For all $r$ in the stated range the [transition profiles](stablewindow.tex) and [free energy with irregular inputs](irregularwindow.tex) give $-\log F_\infty\sim C_r L_r^{-1/r}N_\Delta\log m$ where $b(N_\Delta)\Delta\to1$ as the relative excess $\Delta=p/p_c-1$ decreases to zero. Here $\prod_{i<n}g_i^a\sim L_r b(n)$ at criticality. The [spectral formula](spectral.tex) gives $C_r=(d_r\Lambda_r)^{1/r}$ for $d_r=\pi 2^{-r}/\Gamma((1+r)/2)^2$ and the first odd eigenvalue $\Lambda_r$ of the multiplier $|\xi|^r$ on $[-1,1]$ with zero exterior values. See also the [profile of the singularity](blowup.tex).
* For laws passing the test the [open count](stablemarks.tex) divided by $b(n)L_r m g_0$, conditioned on a positive root, has a limit $W$. See also the [measured tree](stableghp.tex). If $Z(w)$ is the heat trace for the same odd operator scaled by $d_r$, then the [full spectral law](heattrace.tex) gives

$$Z(w)=\frac{r+2}{8}\, E\big[((W/w)^{1/r}-1)_+\big],\qquad w>0.$$

In particular $z Z(z^r)$ is strictly decreasing and strictly convex. The proof also identifies the sign and monotonicity of the remainder in the two-term heat trace expansion for every positive time.

## Complete classification proposed for critical lattice survival

For any nonconstant critical integer law of finite first tilted moment, write $q_n=P(X_n>0)$ and $B_0(x)=\sum_{k>x}k f_0(k)$. The [product converse](converse.tex), [zero index](slow.tex) and [zero-index lattice correction](zerolocal.tex) give a test for the existence and value of $\lim a^2n^2q_n$.

| Candidate limit | Necessary and sufficient conditions |
| --- | --- |
| $0<c\le4$ | For $r=\sqrt{1+2c}-1$, $Q$ varies regularly with index $2-r$. If $Q$ diverges, the small-range test above must also hold. |
| $0$ | $B_0$ is positive and slowly varying, and $J(K)\to0$ with $J$ defined in the [endpoint theorem](zerolocal.tex). This uses finite initial data through each $K$. |
| $c>4$ or $+\infty$ | Impossible. |

Whenever the limit exists, the corresponding uniform absolute local limit follows. The [window converse](windownecessity.tex) treats necessity in the perturbed systems.

For $f_0(k)\sim c k^{-2}(\log k)^{-\beta}$ with $\beta>1$, the [relative theorem](slowmarks.tex) gives $q_n\sim(\beta-1)/(a^2n^2\log n)$. This differs from the heuristic after (73) in [Chen et al.](https://arxiv.org/abs/2001.00853) if the expression there denotes survival. A single line remains on the ordinary height scale. The [normalized open count](slowcount.tex) has an exponential limit. Giving each edge length proportional to the increment of the critical product reveals a [Yule tree](slowtree.tex) with independent marks at each split.

## The marginal free energy

For the positive input $X_0^*$ let $f^*(k)=m^k P(X_0^*=k)$ and $H(y)=\sum_{1\le k\le y}(ak-1+m^{-k})f^*(k)$. If $\sum_{y<k\le ty} k f^*(k)\sim\ell(y)\log t$ for every $t>1$ with $\ell$ positive slowly varying, set $N=\min\{n:pH(n)\ge1\}$. The [marginal theorem](lograte.tex) gives

$$-\log F_\infty(p)\sim 2 \exp(\gamma-1+\Lambda_{\log}) N \log m,\qquad p\downarrow p_c.$$

Here $\gamma$ is Euler's constant and $\Lambda_{\log}$ is the least Rayleigh value of the multiplier $\log|\xi|$ on odd functions supported in $[-1,1]$. This covers both zero and positive critical probabilities. For an eventually exact inverse-square tilt the result determines the factor in front of the exponential in $-\log F_\infty$. [Chen et al., Theorem 1.3](https://arxiv.org/abs/1907.01601) give the leading scale in $\log\log(1/F_\infty)$. The coefficient here agrees with [limits from both sides](logcompat.tex) after matching the normalization.

The [uniform escape bound](defescape.tex) gives [weaker location estimates](slowrate.tex) for general slowly varying tails. A [separate theorem](zero.tex) gives a sharp rate at zero critical probability for real inputs and random arity when the truncated first tilted moment has positive index. The [random arity comparison](randomdef.tex) characterizes whether the critical probability is positive under the stated exponential moment assumption on the arity.

[Converse review](converse-review.md) · [Zero-index lattice review and second proof](zero-review.md) · [Count and logarithmic-rate audit](slow-review.md) · [Independent reconstruction and audit](log-independent.md) · [Zero critical probability and escape audit](zero-window-review.md)

The estimate flagged in the count audit is corrected in the manuscript by taking the expectation of the sibling sum. The reviews cover specified snapshots. The analytic classification and rates have no complete Lean certification.

### Checks for the heavy-tail results

[Stable profile audit](stable-review.md) · [Lattice correction audit](irregular-review.md) · [Window and tree audit](stable-window-review.md) · [Wave and spectral audit](spectral-review.md) · [Independent derivation and trace audit](law-independent.md)

The [exact sibling checks](stable-checks.txt) enumerate 99,684 finite arrays. The [spectral computation](spectral-check.md) uses rational arithmetic and an infinite tail bound to give $4.32715863029193\le C_1\le4.32715863029249$. Run the following commands in this directory with Python 3.10+.

~~~sh
python3 check-stable.py | diff -u stable-checks.txt -
python3 spectral-check.py | diff -u spectral-check.txt -
~~~

## Finite third moment and prior predictions

At the critical balance with a finite third tilted moment, the chance that anything remains after $n$ rounds decays like $4/n^2$ for two sites per group. Increasing the initial chance of having resources by a small amount leaves a positive limiting amount per original site. That amount is exceptionally small. Its logarithm is of order minus the reciprocal square root of the change. Decreasing the initial chance instead leads to a decay rate on the reciprocal time scale for light tails.

The manuscript gives the leading constants and a single profile for the transition between the two regimes. It also identifies the random tree of paths that stay open and the limiting distribution of their count. The main ideas are to recover the unknown profile from a family of boundary slopes, as in an inverse problem for a vibrating string, and to sum over the different times at which two resources could have met. The time sum can detect oscillations between adjacent lattice positions that averaging over positions alone would miss.

### Critical law
Let $X_{n+1}$ have the distribution of the sum of $m\ge2$ independent copies of $X_n$, minus one, with any negative result replaced by zero. Write $a=m-1$. For nonconstant nonnegative integer initial data satisfying $aE[X_0m^{X_0}]=E[m^{X_0}]$ and $E[X_0^3m^{X_0}]<\infty$, the proposed theorem gives

$$\sup_{k\ge1}\left|n^2m^k P(X_n=k)-\frac4a e^{-2k/n}\right|\longrightarrow0.$$

In particular $P(X_n>0)\sim 4/(a^2n^2)$. The conditional law given positivity tends to $P(Y=k)=a m^{-k}$. The uniform error is absolute after the indicated rescaling.

The prediction for binary survival goes back to 1984. [Aïdékon, Chen, Hu and Shi](https://arxiv.org/abs/2612.25036v1) obtain bounds up to constants under stronger tail assumptions and pose the precise equivalent as Conjecture 1.2. The proof here addresses that conjecture, the binary scaling prediction in [Derrida and Shi](https://arxiv.org/abs/2005.10208), and the formulas of [Chen et al.](https://arxiv.org/abs/1705.04787v2), Conjectures 1–4, with the stated third moment restriction. The predictions and the continuum exponential profile have substantial prior history.

### Both sides of criticality

Take an initial value equal to a positive integer random variable $X_0^*$ with probability $p$ and zero otherwise. Assume $P(X_0^*\ge2)>0$ and a finite third tilted moment. Write $p_c$ for the critical choice above, $\Delta=p/p_c-1$, $g=E_{p_c}m^{X_0}$, $M_j=E_{p_c}X_0^jm^{X_0}$ and

$$L=\frac{3}{2a(M_3+(m-2)M_2/a-g/a^2)}.$$

The [scaling limit](window.tex) for $N^2\Delta\to\sigma\ne0$ controls $a N^2 m^k P(X_{\lfloor Nt\rfloor}=k)$ for bounded $k/N$ up to the first singularity of the local profile. It selects the continuum solutions from [Chen et al.](https://arxiv.org/abs/2001.00853). Three consequences follow.

* For $F_\infty=\lim m^{-n} E_p X_n$, the [escape lemma](escape.tex) and [free energy theorem](free.tex) give $-\sqrt{\Delta}\log F_\infty\to\pi\log(m)/\sqrt L$ from above. [Chen et al.](https://arxiv.org/abs/1907.01601) prove the exponent $1/2$ with a vanishing correction in the exponent. Our claim gives the constant in the logarithm, leaving the multiplicative prefactor of $F_\infty$ open.
* The [dual theorem](dual.tex) addresses [Chen, Hu and Shi](https://arxiv.org/abs/2306.12717), including Problems 4.1 and 4.2. For $0<p<p_c$ the rate $\gamma=\lim -n^{-1}\log E_p X_n$ exists even with only a first tilted moment. It is positive exactly when an exponential moment exists beyond $m$. Under this last hypothesis $\gamma/\sqrt{-\Delta}\to2\sqrt L$ from below.
* Evaluating $-\log F_\infty$ and $\gamma$ at equal distances on opposite sides and multiplying gives the universal limit $2\pi\log m$ when the latter hypothesis holds.

### Open paths and a correction to a printed prediction

A path is open if the sum of child values is positive at every step. Conditionally on root value $k_n\ge1$ with $k_n/n\to x\ge0$, the [tree](tree.tex) converges after division of lengths by $n$ to the growth and splitting process of [Derrida and Shi](https://arxiv.org/abs/2005.10208v1), §7.1. At criticality [leaf counts and marks](marks.tex) and a [boundary measure](ghp.tex) give convergence with mass $1/n^2$ per open leaf. At height $s$ a mass $y$ grows at speed one and splits uniformly at rate $2y/(1-s)^2$. The count transform agrees after scaling with the continuum law in [Duquesne and Shi](https://arxiv.org/abs/2609.11435).

**The proposed second moment differs by a factor of two from (34) as printed in that arXiv version of Derrida and Shi.** With $m=2$ and $A=\lim E N_n$, we obtain $E[N_n^2]/n^2\to3A^2/20$. The printed transform gives $3A^2/10$ by expansion. Paths can end at a zero root. The full probability of at least one open path is asymptotic to $8/n^2$. The [comparison](tree-review.md) records the convention and both formulas. We make no claim about intended wording or any subsequent revision.

### Verification

[Critical transform](transform.tex) · [Lattice argument](local.tex) · [Critical review](critical-review.md) · [Transition review](window-review.md) · [Tree review](tree-review.md) · [Second independent audit](independent-dr.md) · [Lean scope and axiom audit](formal/README.md)

The reviews refer to snapshots. Subsequent edits clarify assumptions and one-sided masses at splits, spell out the normalization discrepancy and add the subcritical threshold time suggested by the second audit. The proofs of convergence are analytic. Lean verifies finite inequalities for the time sum, survival seeds and clipped recursion. The formal files use Lean 4.37.1 with Std.

~~~sh
python3 check_critical.py
python3 window-identities.py
python3 window_check.py
python3 check-tree-count.py
(cd formal && bash replay.sh)
latexmk -pdf -halt-on-error paper.tex
~~~

Python 3.10+ suffices. The two identity scripts check 552 critical and 1,016 perturbed lattice identities exactly. The [window calculations](window_check.txt) and [open-path counts](counts.txt) use integer enclosures for finite values. The limiting columns in the first table are floating-point evaluations. With $P(X_0=2)=1/5$ in the binary example the second moment ratio at 256 is 1.026727554, versus candidate limits $16/15$ and $32/15$. These computations check the predictions at finite scales and cannot decide a limit theorem.
