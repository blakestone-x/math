# A short-arc improvement to superlinear rarity

Use the notation and hypotheses of [Theorem A](theorem.md). Thus $\Delta=o(n)$ and $T=n/\Delta$ tends to infinity.

**Theorem B.** For each fixed $0<\epsilon<1/4$,
$$
           \mathcal R=\Omega_\epsilon\big(n\min(T,n^{1/4-\epsilon})\big).
                                                                        \tag{1}
$$
In particular $\mathcal R=\Omega_\epsilon(n^{5/4-\epsilon})$ when $\Delta=O(n^{3/4})$, including deficit $O(\sqrt n)$.

We retain the common-circle estimate from Theorem A. The improvement is in the alternative of separated windows: two short equally spaced circular arcs in such a window determine at least $k^2/6$ distinct distances when $k\le c_1 n^{1/3}$ for a sufficiently small absolute $c_1$. This uses the common angular step and controlled tangents, not a claim about arbitrary arcs.

## 1. Equal entries line up

Use a left and right block in one separated window of [§2](theorem.md). Identify the Euclidean plane with $\mathbb C$. Reverse each block independently if needed, so its coordinate along $v$ is increasing. Both blocks then have the **same** signed angular increment $\eta=\pm2\theta$: their radial vectors lie within $0.02$ of $\nu$, so the direction of increasing projection onto $v$ determines a common orientation of angular change. Hence for $0\le i,j<k$ we can write
$$
      P_i=O_1+R e^{\mathrm i(\phi_1+\eta i)},\qquad
      Q_j=O_2+R e^{\mathrm i(\phi_2+\eta j)},\qquad O_1\ne O_2 .
$$
The symbol $\mathrm i$ denotes the imaginary unit. Interpolate by the same formulas for real indices in $[0,k-1]$. The radial vectors on the interpolated intervals stay within the cap. Their unit tangents in increasing index are within $0.02$ of $v$.

Set $W(x,y)=Q_y-P_x$, $f(x,y)=|W(x,y)|^2$, and $d_0=|W(0,0)|\ge c_0 n m$ by [the cap construction](theorem.md). Uniformly throughout the index square,
$$
       |W(x,y)-W(0,0)|\le 2k R|\eta|=O(km)=O(k/n)d_0.
$$
The tangents change by at most $k|\eta|=O(k/n)$ because $m=O(1/n)$. It follows that the two normalized partial derivatives
$$
     a(x,y)=\frac{-f_x}{2R|\eta|d_0},\qquad
     b(x,y)=\frac{ f_y}{2R|\eta|d_0}
$$
are bounded above and bounded away from zero with absolute bounds, and each varies by at most $Ck/n$ for some absolute $C$. Indeed each is the dot product of $W/d_0$ with its respective unit tangent. At $(0,0)$ the chord points within $0.03$ of $v$ by Theorem A (3), and the above estimates bound all changes. These are relative estimates; no lower bound on $m$ was used.

Two distinct index pairs with equal $f$ must differ in both coordinates, with increments of the same sign, by strict monotonicity in each coordinate. Order them so the increments $d,e$ are positive integers. Integrating along the straight line segment gives
$$
           \frac{e}{d}
             =\frac{\int_0^1 a(x+td,y+te)\,dt}
                     {\int_0^1 b(x+td,y+te)\,dt}
             =\frac{a(0,0)}{b(0,0)}+O(k/n).
$$
All such ratios in the block pair thus belong to an interval of length at most $C'k/n$ for an absolute $C'$. Two different such rationals are separated by at least $1/k^2$, by cross multiplication. Taking $k\le c_1 n^{1/3}$ with $C'c_1^3<1$ forces every such ratio to be the same. In particular all occurrences of one fixed value lie on a single line of positive slope, unless it occurs only once.

## 2. A uniform zero bound

We record an elementary fact, including the short-interval qualification. Suppose a real trigonometric sum is a constant plus $s\ge1$ nonzero sinusoidal terms of **distinct positive** frequencies at most $\Lambda$. On a closed interval of length strictly below $\pi/\Lambda$ it has at most $2s$ distinct zeros.

Indeed differentiate to remove the constant, losing at most one zero by Rolle's theorem. For each of the $s-1$ smaller frequencies $\lambda$, eliminate it by applying $D_t^2+\lambda^2$, losing at most two zeros each time. To see the latter claim, with $t_0$ the midpoint take $g(t)=\cos(\lambda(t-t_0))>0$ and use
$$
           (D_t^2+\lambda^2)h=\frac1g\left(g^2(h/g)'\right)' .
$$
Two applications of Rolle's theorem suffice, since the positive factors do not change zero sets. None of the intermediate sums vanishes identically: the highest frequency survives every operation, by distinctness of the frequencies (or linear independence of distinct exponentials by the Vandermonde determinant). The last sinusoid has at most one zero on the interval. This gives $1+2(s-1)+1=2s$ and requires no quantitative separation of the frequencies.

## 3. Application to a line of repeated values

Take the first and last index pairs of one repeated value, with positive coordinate increments $d,e\le k-1$. Let their segment be parametrized by $0\le t\le1$. With $B=O_2-O_1\ne0$ and $u,w$ the two initial unit radial vectors, its squared-distance function is
$$
               \left|B+R w e^{\mathrm i\eta e t}
                           -R u e^{\mathrm i\eta d t}\right|^2.        \tag{2}
$$
After subtracting the repeated value this has at most three positive frequencies, drawn from
$$
                    |\eta|d,\quad |\eta|e,\quad |\eta|\,|d-e|.
$$
Terms at coincident frequencies are combined, zero frequencies absorbed in the constant, and zero coefficients discarded. The result is not constant:

* If $d\ne e$, the larger of $|\eta|d,|\eta|e$ is strictly greater than the other two frequencies. Its complex coefficient comes from the product with $B$ and is nonzero since $R>0$, $B\ne0$.
* If $d=e$ the nonconstant part comes from the product of $B$ with $R(w-u)e^{\mathrm i\eta d t}$. We have $u\ne w$ since the two starting sites are distinct and their respective radial directions expose them strictly in the entire set. A single direction cannot do this for two sites.

The largest frequency is at most $k|\eta|=O(k/n)<\pi$ eventually. Section 2 on $[0,1]$ gives at most six occurrences of the value, counting endpoints as well; §1 puts all of them on this segment. Thus there are at least $k^2/6$ distinct distances as claimed.

## 4. Conclusion

In the cap dichotomy use $k=\lfloor c_2\min(T,n^{1/3})\rfloor$, for $c_2$ small enough to meet both size restrictions. The separated windows give $\Omega((n/k)k^2)=\Omega(nk)$ distinct lengths. The common-circle alternative gives [Theorem A, (4)](theorem.md), so in either case the distinct count is at least of the order on the right of (1). At most $\binom n2/(n+1)$ are nonrare, negligible since $\min(T,n^{1/4-\epsilon})\to\infty$. This proves (1) under the stated near-optimal hypothesis only.
