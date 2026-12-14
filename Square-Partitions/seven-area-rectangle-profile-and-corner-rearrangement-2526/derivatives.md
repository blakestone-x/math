# Signed derivative certificate at the equal-area seven-wheel

All mass derivatives below use independent peripheral masses $m_0,\ldots,m_5$, with the remaining center $m_6=1-\sum_{i<6}m_i$. In this section $H$ means the **assigned** analytic length branch with the [stated slots](theorem.md); writing indices $i,j$ means derivatives with respect to those peripheral masses. Normalize the center pressure to zero. No numerical differentiation is used.

## 1. Inputs and exact derivative identities

The analytic branch, global reduction to a finite minimum, and first variation are the results of 2525. The reference wheel uses the [2425 system](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/coverage.md) with 36 variables
$$
 z=(x,w,K),\quad x=(d,l),\quad w=(t,f),\quad K=(k,q).
$$
Each small block has six entries. Arms precede cycle edges in each length, turn and curvature list. At the equal-area square its exact root lies in the coordinate cube of radius $10^{-31}$ about the rational vector `Z` in [unique.py](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/unique.py). That input proves reflection symmetry as a consequence of uniqueness.

Along the horizontal continuation with rectangle fixed at the unit square, the same equations hold with only the first six area targets changed to the peripheral masses. The chord matches, pressure equations, and real turn constants are unchanged by varying volumes locally. This follows directly from the angle, displacement and area identities in 2425, which use no special masses before imposing the targets. In particular if $M$ is the derivative of the 36 residuals in $z$ at the base and $e_j$ is the $j$th standard coordinate vector (zero-based), then
$$
 z_{m_j}=M^{-1}e_j,\qquad H_i=p_i=-q_i,\qquad
 H_{ij}=-(M^{-1})_{30+i,j}. \tag{6}
$$
The first identity differentiates the actual feasible branch. It does not require every formal zero of the 36 equations to give an embedding. The second is the mass derivative formula in 2525, and the last follows by differentiation.

For the reference shape derivative, an oriented arc of length $x_e$ whose tangent angle is $\theta_e+s w_e$, $0\le s\le1$, contributes
$$
 x_e\cos(2\theta_e+w_e)\operatorname{sinc}(w_e),\qquad
 \operatorname{sinc}(u)=\sin u/u,\quad\operatorname{sinc}(0)=1,
$$
by integrating $\tau_x^2-\tau_y^2$ in 2525. The wall tangent angles are $g_i\pi/2$ with $g=(0,0,1,2,2,3)$. Hence the cosine is $(-1)^{g_i+1}\cos t_i$ on an arm and $(-1)^{g_i}\cos(\pi/3+2t_i+f_i)$ on the cycle edge leaving its vertex. This is the derivative for $R_r=(0,e^r)\times(0,e^{-r})$, not for the aspect ratio.

## 2. Computing rigorous enclosures

[verify.py](verify.py) uses `Fraction` arithmetic. The four referenced modules are read only after their SHA-256 hashes have been checked against the [pinned 2425 manifest](2425.sha256). The check uses the following rules.

* The cap pressure $\alpha=-q_0$ and negative corner pressure $\beta=q_1$ come directly from the root cube. The remaining pressures of each kind agree by the exact symmetries. The six jump rays for (2) in [the theorem](theorem.md) are checked by rational balls.
* For the shape derivative, `lengths.check_pi` checks the Machin series bound $|\pi-\widehat\pi|<10^{-41}$. For every reduced argument of sinc and cosine the checker requires $|u|\le2$. Center values use the first 23 even powers from `contract.series` rounded to multiples of $10^{-39}$. The absolute tail is at most $\sum_{j\ge46}2^j/j!<10^{-42}$. Add $10^{-36}$ after rounding and add the input radius since both functions have derivative bounded by one (use the integral representation for sinc). The cycle argument radius takes the three turn errors and the entire $\pi$ error allowance. Multiply the balls with lengths, retaining all cross terms, then sum.
* To enclose $M$ use `unique.jets` with all 36 radii equal to $10^{-31}$, the same interval differentiation justified in [2425, §2](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/theorem.md). For a computed ball matrix with centers $M^0_{ij}$ and radii $R_{ij}$ let $C_0$ be the rational inverse after rounding those centers to $10^{-12}$. The following residual is computed using the unrounded centers:
$$
 s=\max_i\sum_j\left(
 |(\operatorname{Id}-C_0 M^0)_{ij}|+
 \sum_k |(C_0)_{ik}|R_{kj}\right).
$$
This bounds $\|\operatorname{Id}-C_0M\|_\infty$ for the exact derivative. The checker obtains
$$
 s\le15\cdot10^{-12},\qquad
 \|M^{-1}-C_0\|_\infty
 \le\frac{s\|C_0\|_\infty}{1-s}\le303\cdot10^{-12}
$$
by the geometric series. Entrywise use the full computed rational error before outward display rounding in (6).

Here are the resulting closed intervals. The exact equalities of entries related by symmetry come from reflection, **not** from overlap of rounded intervals.

|Quantity|Lower|Upper|
|---|---:|---:|
|$D=H_{11}$, corner self|1.03307292|1.03307293|
|$B=H_{12}$, column|−.62218406|−.62218405|
|$C=H_{14}$, diagonal|−.09318887|−.09318886|
|$A=H_{15}$, row|.50407773|.50407774|
|$g=H_{01}-H_{02}$, cap difference|.01515028|.01515029|
|$P=H_{00}$, cap self|−4.72413085|−4.72413084|
|$Q=H_{03}$, other cap|−.84502712|−.84502711|

In particular $B<C<A$ and $g>0$ strictly. For $(A-B)/g$ and $(A-C)/g$ the checker uses the rational balls, not the shortened table values. The same applies to $(D-B-A+C)/4$ and $(D-B)/4$ in the limiting gap coefficients.

## 3. Rank and inertia

At the base the Hessian commutes with the two midline reflections. List its coordinates in order $0,1,2,3,4,5$. The translation in [theorem §4](theorem.md) keeps the normalized pressure vector fixed and changes masses in the direction $(0,1,1,0,-1,-1)$ up to a nonzero factor. Thus this is an **exact** null vector by (6). For the nearby translated wheels the same conclusion follows using the pressure gradient identity, independently of the square-specific matrix calculation.

The other three reflection subspaces at the base are:
* $(a,b,b,a,b,b)$. On the two coordinate directions the quadratic form has signs $P+Q<0$ and $D+B+C+A>0$, so its restriction has one eigenvalue of each sign.
* $(a,b,-b,-a,-b,b)$. The two signs are $P-Q<0$ and $D-B-C+A>0$, again opposite.
* $(0,b,-b,0,b,-b)$. Its eigenvalue is $D-B+C-A>0$.

These and the translation direction are the four distinct simultaneous reflection characters and exhaust six dimensions. The displayed signs are checked in the replay. Thus there are three positive eigenvalues, two negative and exactly one zero. On the nearby equal-cap paired-column family the five nonzero signs persist by continuity and there is still an exact translation kernel, giving the same inertia. The pressure noninjectivity is a statement for these free-wall rectangles, not for unconstrained planar bubbles.

## 4. Pins and reproduction

The mathematical dependency [2525](https://github.com/blakestone-x/math/blob/bcd1c5b7668e0a407e6fba9631b14b704f0089a4/Square-Partitions/rectangular-cluster-continuation-and-quadratic-envelope-2525/theorem.md) at revision `bcd1c5b7668e0a407e6fba9631b14b704f0089a4` has manifest SHA-256 `6da41ac03e15bbaaa64020febd6a52df524555bf35f383151d4a71c73fcc999a`, with `theorem.md` digest `aaa34ed6fff687b35e64e3eb4831d4d654790fd0fe3c316a2baca92372c87ce4` and `seven.md` digest `f668b84aa7cafbbc2a0fa6e15e261c4b6bf3be33d6cc64139213c0f5a9be9b3e`. Its seven-area corollary pins the public inputs 2406, 2418 and 2425 at revision `a7744a99d2204683b931ba74971276840d320b65`. The current replay uses only `unique.py`, `contract.py`, `lengths.py` and `walls.py` from [2425](https://github.com/blakestone-x/math/tree/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425); their numbered manifest digest is `2dca46329f02805ebcbfca7f0771062f2081838ed5f5cc2f857ad2dbbdaad2c1`.

Place the unchanged directory `seven-equal-area-square-exact-wheel-2425` as a sibling or in the parallel `freeze_2425` location. Use Python 3.10 or later, standard library only:

~~~bash
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
~~~

This verifies the new rational derivative bounds, not the analytic continuation or the prior square solution. The switch surfaces are defined by analytic equations; no estimated transition value is used as an exact sign.
