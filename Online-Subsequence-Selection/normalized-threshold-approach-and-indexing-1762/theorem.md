# The normalized online selection threshold: the rate, the direction and the indexing

## 1. Two conventions

Let $V_n(x)$ be the maximum expected number of uniform $(0,1)$ costs an online selector can accept from $n$ independent observations with sum at most $x$, $0<x\le1$. Decisions must be immediate and irrevocable. This is also the online increasing-subsequence value starting after mark $1-x$. Define $d_n(x)$ by
$$
 d_n(x)=x\quad\text{if } V_n(x)\le1,\qquad
 V_n(x)-V_n(x-d_n(x))=1\quad\text{otherwise}.
$$
This is the optimal acceptance threshold with $n$ **further** observations after the current one. Thus [Coffman, Flatto and Weber (1987), p. 458, (2)](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=5) denote it by $z_{n+1}(x)$. Their [p. 472, Figure 4 and its discussion](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=19) raise the question of monotone convergence of the normalized threshold at $x=1$ and compare its speed to that for the normalized mean.

**Theorem.** For any fixed real $c$ put
$$
 R_n^{[c]}(x)=\sqrt{\frac{n+c}{2x}}\,d_n(x),\qquad n+c>0.
$$
Uniformly for $0<x\le1$ as $nx\to\infty$, writing $z=\sqrt{nx}$, we have
$$
 \begin{aligned}
 R_n^{[c]}(x)&=1-\frac1{3\sqrt{2}\,z}
                   -\frac{\log z}{8n}+O_c(z^{-2}),\\
 R_{n+1}^{[c]}(x)-R_n^{[c]}(x)
    &=\frac{1}{6\sqrt{2x}\,n^{3/2}}
           \left[1+O_c\left(\frac{(1+\log z)^2}{z}\right)\right].
 \end{aligned}                                                     \tag{1}
$$
Thus the approach is strictly increasing from below for all sufficiently large $nx$, **both** when normalizing by the number of further observations ($c=0$) and when normalizing by the total horizon ($c=1$). The second line is not obtained by differencing the first line's remainder. Also
$$
 \frac{1-V_n(x)/\sqrt{2nx}}{1-R_n^{[c]}(x)}\sim \frac{\log(nx)}4 .   \tag{2}
$$
At $x=1$ the literal all-index monotonicity statement with the horizon convention $z_N(1)\sqrt{N/2}$ is false: $z_1(1)=z_2(1)=1$ but $z_3(1)=\sqrt3-1$, and hence the ratio is exactly 1 at $N=2$ and strictly smaller at 3. Indeed $V_1(x)=x$, $V_2(x)=2x-x^2/2$ on $[0,1]$.

The exact checks in §3 cover $1\le n\le128$ at $x=1$: $R_n^{[0]}$ increases throughout, and $R_n^{[1]}$ increases after the initial drop. This note does **not** assert that the finite tests reach the onset of the asymptotic estimates, nor that either convention is the one used to generate a particular numerical plot.

## 2. Proof

Use the [fixed-sample mean comparison](../fixed-sample-poisson-clock-mean-1741/theorem.md), SHA-256 aa687c4bfac77e50d61d958acc070692609ee7b5a9b3f5d2d8386f12378685b2, and §§2–5 of the [variance comparison](../fixed-sample-poisson-clock-variance-1753/theorem.md), SHA-256 1bd561a4ff8fee88571759b4e9f741a75ded99ee349c3e4f37be5bd173d7ef64. The Poisson acceptance-window expansion is due to [Gnedin and Seksenbayev, Theorem 6(a) in arXiv:1904.11213v2](https://arxiv.org/pdf/1904.11213v2#page=16). Here the policy has the fixed sample size, not the Poisson arrival clock.

Write $r=\sqrt x$, $F_n(r)=V_n(r^2)$, $D_n=F_n'$, $Q_n=F_n''$, $a=(2n)^{-1/2}$, $L=1+\log z$. Let $h=h_n(r)$ be the radial threshold: $d_n(x)=2rh-h^2$. At all sufficiently large $z$ it is interior and $\int_{r-h}^r D_n(s)\,ds=1$. Equations (6), (13), (16), (17) of the variance comparison imply
$$
 \begin{aligned}
 D_n(r) &=\frac1a-\frac1{6r}
       +\frac{\sqrt2\log z}{8\sqrt n}+O(a/r^2),\\
 Q_n(r) &=\frac1{6r^2}+O(a L^2/r^3)\quad\text{almost everywhere},\\
 h&=a+\frac{a^2}{6r}+O(a^3 L/r^2).
 \end{aligned}                                                     \tag{3}
$$
Indeed $n\,O(z^{-3})=O(a/r^3)$ and $O(L^2/z)=O(aL^2/r^3)$ since $r\le1$. The derivative $D_n$ is absolutely continuous. Throughout $s\in[r-2a,r]$ the first line has the same right hand side evaluated at $r$, with the same order of error: replacing $1/s$ by $1/r$ costs $O(a/r^2)$ and the logarithm varies by $O(a/r)$. Averaging and inverting the first line in the radius-drop identity yields
$$
 h=a+\frac{a^2}{6r}-\frac{a^3}{4}\log z+O(a^3/r^2).
$$
For the reciprocal expansion, the relative perturbation is $O(a/r)$, so its square costs only $O(a^3/r^2)$ in $h$. Thus $d_n/(2ra)=1-a/(3r)-(\log z)/(8n)+O(a^2/r^2)$, and the fixed factor $\sqrt{1+c/n}=1+O_c(a^2)$ gives the first assertion in (1).

We next compare adjacent decisions. By the discrete derivative equation before (14) in the variance comparison,
$$
 \begin{aligned}
 D_{n+1}(r)-D_n(r)
 &=2r-(2rh-h^2)D_n(r)\\
 &=h^2D_n(r)-2r\int_{r-h}^r (s-r+h)Q_n(s)\,ds .
 \end{aligned}
$$
The second identity uses integration by parts and the exact unit drop. The first term on the last line equals $a+a^2/(6r)+O(a^3L/r^2)$ by (3). The subtracted term equals $a^2/(6r)+O(a^3 L^2/r^2)$: replace $s^{-2}$ by $r^{-2}$ at cost $O(a/r^3)$ in the integrand's curvature and use the triangular weight of integral $h^2/2$. In particular
$$
 D_{n+1}(r)-D_n(r)=a+O(a^3 L^2/r^2).                             \tag{4}
$$
This estimate, at any point with sufficiently large scaled coordinate, is positive. It holds with the same error order throughout $[r-2a,r]$.

Let $h_+=h_{n+1}(r)$. The two unit drops and (4) give $h_+<h$ for large $z$, with
$$
 \int_{r-h}^{r-h_+}D_n(s)\,ds
       =\int_{r-h_+}^r (D_{n+1}(s)-D_n(s))\,ds .
$$
Both widths are $a+a^2/(6r)+O(a^3 L/r^2)$ by (3), since $(2(n+1))^{-1/2}=a+O(a^3)$. The average of $D_n$ on the left is $1/a-1/(6r)+O(aL/r^2)$. Inverting this average and using (4) gives
$$
 h-h_+=a^3+\frac{a^4}{3r}+O(a^5 L^2/r^2).
$$
Therefore
$$
 \begin{aligned}
 d_n-d_{n+1}&=(2r-h-h_+)(h-h_+)
       =2ra^3-\tfrac43 a^4+O(a^5L^2/r),\\
 d_n&=2ra-\tfrac23 a^2+O(a^3 L/r).
 \end{aligned}
$$
As $\sqrt{1+1/(n+c)}=1+a^2+O_c(a^4)$, the increment of $R_n^{[c]}$ is
$$
 \frac{1+O_c(a^2)}{2ra}
 \left[(a^2+O_c(a^4))d_n-(1+a^2+O_c(a^4))(d_n-d_{n+1})\right]
   =\frac{a^3}{3r}+O_c(a^4L^2/r^2).
$$
This is the second assertion in (1). Finally the mean comparison yields
$V_n(x)=\sqrt2 z-(\log z)/6+O(1)$ uniformly in these states. Division gives (2).

## 3. A finite certificate

Run **python3 -IB verify.py** with Python 3.10 or later and compare **replay.txt**. We describe why its finite threshold comparisons are rigorous.

Use $M=65536$ cells of equal width on the unit interval, and $S=2^{48}$. Start at the zero profile. Given a piecewise affine profile $f$ interpolated between the grid values, compute the exact next Bellman value
$$
 f(x_i)+\int_0^{x_i}\big(1+f(y)-f(x_i)\big)_+\,dy,\qquad x_i=i/M
$$
at the mesh points, round down to multiples of $1/S$, and interpolate linearly. For nondecreasing nodes, the integral consists of trapezoids and at most one triangle at the cutoff. In scaled integer units the trapezoid sum uses denominator $2M$, and the partial triangle adds the positive upper endpoint gain squared divided by the adjacent node difference, over that same denominator. Taking the floor of this last numerator before final integer division does not affect the final rounded answer. The checker tests strict increase of nonzero-stage nodes and checks the prefix-sum implementation by literal rational integration on a separate small grid.

Let $f_n$ be the resulting profile. By monotonicity and constant-shift equivariance of the Bellman operator it is nonexpansive in the uniform norm. For the true profile, the slope $P_j=V_j'$ on $[0,1]$ satisfies
$P_{j+1}=1+(1-d_j)P_j$, $0\le P_j\le j$, $0\le d_j'\le1$ almost everywhere, as in the variance comparison §3. Hence $\|V_j''\|_\infty\le j(j-1)/2$ in the essential sense by induction. A function with Lipschitz derivative of constant $K$ differs from its linear chord over one cell by at most $K/(8M^2)$: compare with the two quadratic envelopes of second derivatives $\pm K$. Here each true chord lies below the concave true function. Inducting through the interpolation and downward rounding therefore gives
$$
 0\le V_n-f_n\le E_n=\frac nS+\sum_{j=1}^n \frac{j(j-1)}{16M^2}
                  =\frac nS+\frac{n(n+1)(n-1)}{48 M^2}.
$$
In particular the true drop $V_n(1)-V_n(1-t)$ differs from the computed drop by at most $E_n$. Invert the latter piecewise affine drop at levels $1-E_n,1+E_n$, capped at $t=1$, to enclose $d_n(1)$. The comparisons use exact squared rational endpoints, not the rounded square roots in the output. This proves all stated finite comparisons, independently of any asymptotic remainder. A 13 December 2026 source search covered optimal online selection thresholds, normalized windows, the stochastic-interval problem and related monotone-subsequence results. No priority claim is made.
