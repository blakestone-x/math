# How accurate must local measurements be?

**26 December 2026 · Proposed results with independent internal AI review and partial Lean verification.** Priority remains open. No external peer review.

[21-page manuscript](paper.pdf) · [Editable TeX](paper.tex) with [adaptive design](design.tex), [finite estimates](finite.tex) and [determinant argument](connected.tex) · [Third-order supplement](third-order.md) · [Prior work](prior-art.md) · [Verification and corrections](verification.md) · [Lean](formal/) · [Calculator](accuracy.py)

## One hundred times as many sensors

Imagine two systems with 10,000 sensors. You may test any 100 together. The score tells you how much that group improves a prediction. Suppose a fraction $x$ is switched on. The two scores are

$$
                 \frac{x}{4}\qquad\text{and}\qquad\frac{x}{4-3x}.
$$

Even on the largest allowed panel, they differ by only **0.75%** of the larger reading. Smaller panels agree even more closely. On the full system they give **0.25 and 1**, a fourfold difference.

These are real covariance examples. Take the unit constant vector $g$ and sensor matrices $4I$ and $4I-3gg^\top$. If the target variance is 2 the joint covariance is positive definite in both cases. With any nonnegative independent sensor noise variances $z_i$, put $s=\sum_{i\in S}g_i^2/(4+z_i)$. The two scores are $s$ and $s/(1-3s)$ by a rank-one inverse. Their relative discrepancy $3s$ can only decrease when noise is added. More settings alone cannot overcome a fixed lack of precision.

## The problem and the instrument

The [first study](../Rooted-Response-Recovery-20261226/README.md) gives an exact-data graph invariant and noise thresholds for a sweep of settings. Its [questions](../Rooted-Response-Recovery-20261226/extensions.md) ask what happens at a transition and what fixed settings buy when panel sizes grow. Exact inversion in each fixed dimension leaves both questions open.

For a real symmetric sensor matrix $aI\preceq H\preceq bI$, $0<a<b$, and $\|g\|_2=1$, a panel reports

$$
   f(S,z)=g_S^\top(H_{SS}+\operatorname{diag}z_S)^{-1}g_S,
   \qquad |S|\le k .
$$

A load is a known added noise variance. We seek the diameter of $g^\top\phi(H)g$ over models agreeing within error on every allowed panel. Absolute tolerance $\epsilon$ bounds their pairwise difference. Relative tolerance bounds the difference by $\epsilon$ times the larger gain. These are deterministic constraints. In particular a tolerance on a single noisy report is different from a pair tolerance.

The method groups the readings by the labels needed for each interaction. We sample a group without replacement and then keep each selected label with a chosen probability. The coefficients of the resulting expected score isolate signed sums of interactions. This uses ordinary Möbius differences and multilinear extensions. The useful step is showing that the signed information survives the inverse matrix operation with constants independent of the dimension.

For higher moments, compare two systems using the product of their principal determinants. Subtract all components disconnected from the labels of an interaction. This leaves a polynomial of degree at most the interaction size. Every additional label still lies on a closed walk meeting the retained labels. Summing the additional labels along those walks controls the error. Section 9 gives the precise transformation and proof. It is a tool for comparing possible systems, with no assumption that the instrument reports determinants.

## Main results

Write $q=k/n$, let $q\to0$, and take any sequence with $k$ converging to a fixed integer at least two or growing to infinity. Put

$$
 h=\lim(1-1/k),\qquad d=\lim\max_{x\in\{0,1/k,\ldots,1\}}\frac{x(1-x)}{1+x}.
$$

For growing $k$, $h=1$ and $d=3-2\sqrt 2$. For continuous $\phi$, let $G_\phi(D)$ be the largest vertical difference between two points in the convex hull of its graph on $[a,b]$ whose horizontal separation is at most $D$.

| Pair tolerance, $c>0$ fixed | Load choices | Limiting diameter |
|---|---|---|
| Absolute, $\epsilon/q^2\to c$ | Two common settings $0,T$ with $T>0$, a whole scalar sweep or arbitrary independent settings | $G_\phi(cb^2/d)$ |
| Relative, $\epsilon/q\to c$ | Arbitrary independent settings or the two-round rule below | $G_\phi(2cb/h)$ |
| Relative, same scale | Two common settings or a scalar sweep, both models satisfying $g_i^2\le C/n$ for fixed $C>1$ | $G_\phi(2cb/h)$ |

For $\phi(x)=x$ the hull answer is $\min(D,b-a)$. For $1/x$ it gives the uncertainty in full Gaussian prediction error at a fixed target variance. Equation (18) is explicit. Section 10 gives a one-variable optimization and a finite linear program for piecewise linear input.

**Concentrated signals change the optimal settings.** For unrestricted models under relative tolerance, the sharp slopes of the first-moment diameter at $c=0$ are $(b+T)(2b+T)/(hT)$ for two common settings, $(3+2\sqrt2)b/h$ for the whole scalar sweep, and $2b/h$ for independent settings. The limiting operation takes large systems first, then small $c$. The best second common load is $\sqrt2\,b$. On $[1,4]$ with growing $k$, the slopes are 45 at $T=1$, about 23.31 at the optimal common load, and 8 with independent loads. The full finite-$c$ unrestricted scalar curves remain open.

**Two adaptive rounds suffice.** Read every panel at zero. Use the reported singleton gains to divide the sensors into two classes by sorting and thresholding. Use load $b\log(n/k)$ on the strong class and $b/\log(n/k)$ on the others, then read all panels once more. Theorem 6.1 proves the full independent-setting curve. If each report is accurate to a fraction $\sigma$ of its true gain, use $\epsilon=2\sigma/(1+\sigma)$. The rule uses a growing range of loads and assumes relative accuracy even for small gains. It reduces the number of settings. The number of panels can still be enormous.

**Two versus three settings at finite size.** For all $2\le k\le K_0$ and $k\le n$, set $\eta=\epsilon/q^2$ absolutely or $\epsilon/q$ relatively. When $\eta\le1/2$, the first-moment diameter at $0,T$ has order

$$
 \eta+(q\eta)^{1/3}\quad\text{absolutely},\qquad
 \eta\quad\text{relatively}.
$$

The constants depend on $a,b,T,K_0$. Theorem 8.2 also gives bounds with logarithmic losses for arbitrary $k$. The cube root is forced by repeated two-sensor blocks with vanishing first derivatives at both tested loads. A third distinct fixed load restores order $\eta$ for bounded $k$ by Theorem 9.1. The distinction concerns rates, even when exact inversion works with two settings.

**Any fixed order.** Let $\alpha=0$ absolutely and 1 relatively, $k\ge r$ and $\eta=\epsilon/q^{r-\alpha}$. Any $r+1$ distinct fixed nonnegative common settings control every moment of degree below $r$ to within $O(\eta\min(k,\log(e/\eta))^{2(r-\alpha)})$ for $0<\eta\le1/2$. For $\eta\to0$ this gives the limiting diameter $2E_{r-1}(\phi)$ when $k=r$ eventually or $\epsilon/q^{r+1-\alpha}\to\infty$. Here $E_j$ is the best uniform polynomial approximation error of degree at most $j$. Two fixed settings give the same limiting result through $r=3$ by the separate [third-order argument](third-order.md). For every fixed $r$ they suffice if the maximum off-diagonal row energy $\max_i\sum_{j\ne i}H_{ij}^2$ tends to zero in both systems. The last conclusion concerns sequences inside that class.

## Next questions

1. Can two fixed settings give convergence for all $r$ without a row condition? At $r=4$, hidden-to-hidden couplings enter and the triple argument no longer closes directly.
2. Determine the full relative transition curve for scalar settings and unrestricted signals. A sharp slope alone gives no finite-$c$ extremizer.
3. Which logarithmic losses for unbounded $k$ are necessary? Can a bounded range of available loads attain the adaptive result?
4. Find sufficient subfamilies of panels and efficient bounds for a single noisy transcript. The results here concern the worst compatible pair.

[Run the checks](verification.md) or start with `python3 accuracy.py` for the worked example on $[1,4]$. No external packages are needed for the Python files.
