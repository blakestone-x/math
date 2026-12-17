# A strictly stable free planar cluster with a negative-pressure chamber

**A counterexample to Wichiramala's Conjecture 7.4**  
17 December 2026

## Abstract

A central octagon of pressure $-1/5$ surrounded by two staggered rings of pressures $1$ and $1/2$ gives a regular planar 17-bubble. All regions, including the exterior, are connected. There are no pins, confining boundaries or prescribed symmetries. We prove positivity of the full area-constrained second variation modulo infinitesimal rigid motions. The proof uses exact one-dimensional minimization on the 48 films followed by a reproducible integer certificate for a real symmetric matrix. In particular, a negative pressure need not cause instability.

## 1. Statement and convention

In *The Planar Triple Bubble Problem* (2002), [§7.4.1, Conjecture 7.4][W7], W. Wichiramala writes:

> A bubble with some negative pressure region is unstable.

In [§§2.1–2.2][W2], a bubble is a regular cluster: edges are circular or straight, meet in threes at $120^\circ$, separate distinct labels and admit consistent pressures, with exterior pressure zero. Global optimality is not required. In [§4, just after Remark 4.10][Wu], instability means a smooth area-preserving variation with negative second variation.

**Theorem.** The cluster constructed below is a counterexample in this sense. Its second variation at all 17 prescribed bounded areas is nonnegative, with kernel on compatible normal velocities precisely the two translations and the rotation. In fact the form controls the squared edgewise $H^1$ norm modulo those motions.

All film tensions are one and each film is counted once. The prescription of areas is by the explicit faces below; no rounded area is used. The test includes all smooth variations in the cited definition, not only variations through equilibria. We make no assertion of global minimality.

## 2. Geometry

Use subscripts modulo 8. Write $e(\theta)=(\cos\theta,\sin\theta)$ and $J$ for positive quarter-turn. Local components at a vertex of polar angle $\theta$ are in the orthonormal frame $(e(\theta),Je(\theta))$. Set
$$
 \alpha=\pi/8,\quad \theta_i=2i\alpha,\quad
 s=1/2,\quad d=\sqrt3/2,\quad k=6/5,\quad
 R=\frac1{2\sin\alpha},\quad t=\tan(\alpha/2).
$$

There are four orbits of vertices:
$$
\begin{array}{c|c|c}
\text{vertex}&\text{angle}&\text{radius}\\ \hline
 A_i&\theta_i+\alpha&a=(R\cos\alpha-d)/k\\
 I_i&\theta_i+\alpha&H=2d-t\\
 O_i&\theta_i&h=2d+t\\
 B_i&\theta_i&b=2(R\cos\alpha+d).
\end{array}
$$
In particular $.28<a<.29$, $1.53<H<1.54$, $1.93<h<1.94$ and $4.14<b<4.15$, as also checked in the certificate.

Construct three loops as follows.

* $C_i$ joins $A_{i-1}$ to $A_i$ as the inner (smaller-radius) branch of the circle of radius $1/k$ centered at $(R/k)e(\theta_i)$, over the angular interval $\theta_i\pm\alpha$.
* $D_i$ joins $B_i$ to $B_{i+1}$ as the outer branch of the circle of radius 2 centered at $2R e(\theta_i+\alpha)$, over the angular interval $[\theta_i,\theta_{i+1}]$.
* $X_i$ joins $O_i$ to $I_i$ by the circular arc whose points, in axes rotated by $\theta_i$, are
$$
 x(\delta)=(t,-1)+2 e(\pi/6+\delta), \qquad 0\le\delta\le\alpha .
$$
Reflect this arc across the ray at angle $\theta_i+\alpha$ and reverse its traversal to obtain $Y_i$ from $I_i$ to $O_{i+1}$.

The remaining edges are straight radial segments $S_i:A_i\to I_i$ and $T_i:O_i\to B_i$. By construction the middle loop has successive edges $X_i,Y_i$.

**Embedding check.** For the first two circles the radial branches, at offset $\varphi$ with $|\varphi|\le\alpha$ from their respective center rays, are
$$
 (R\cos\varphi-\sqrt{1-R^2\sin^2\varphi})/k,\qquad
 2(R\cos\varphi+\sqrt{1-R^2\sin^2\varphi}).
$$
The first is positive since $R>1$ and is at most $a$; the second is at least $b$. Indeed the plus branch decreases for positive offset and the unscaled product of the two branches is constant. For $X_i$ the endpoints are $(h,0)$ and $H e(\alpha)$ by $t=\tan(\alpha/2)$. Writing $\nu=e(\pi/6+\delta)$ gives $x'=2J\nu$, $x\cdot\nu=2+t\cos(\pi/6+\delta)-\sin(\pi/6+\delta)>0$ and $x\cdot J\nu=-t\sin(\pi/6+\delta)-\cos(\pi/6+\delta)<0$. Both coordinates of $x$ are nonnegative, so its angle increases from 0 to $\alpha$ while its radius decreases from $h$ to $H$. Reflection gives the other half of the middle loop. Thus all loops are disjoint simple polar graphs with the stated contacts and no extra intersections.

Give the central face pressure $-1/5$ and the exterior 0. In the inner annulus the eight faces between $S_{i-1}$ and $S_i$ have pressure 1. In the outer annulus the eight between $T_i$ and $T_{i+1}$ have pressure $1/2$. Each of these 18 open faces has its own label. All bounded faces have positive area.

**Full edge data.** A chosen normal $\nu$ has signed curvature $K$ given by $D_{\tau}\nu=K\tau$ where $\tau$ is the unit tangent in the listed traversal. Thus $K$ is the pressure on the side from which the normal points minus the pressure on the side to which it points. Put $\tau=\epsilon J\nu$. The normal points from inner face to center on $C$, from outer face to exterior on $D$, from inner to outer annulus on $X,Y$, and in the positive angular direction on $S,T$. Each endpoint normal below is in that endpoint's **own** local frame.
$$
\begin{array}{c|c|c|c|c|c|c}
 &\text{start,end}&\nu_0&\nu_1&\epsilon&K&L\\ \hline
 C_i&A_{i-1},A_i&(-d,-s)&(-d,s)&-1&k&\pi/(12k)\\
 D_i&B_i,B_{i+1}&(d,-s)&(d,s)&+1&s&7\pi/6\\
 S_i&A_i,I_i&(0,1)&(0,1)&-1&0&H-a\\
 T_i&O_i,B_i&(0,1)&(0,1)&-1&0&b-h\\
 X_i&O_i,I_i&(d,s)&(d,s)&+1&s&\pi/4\\
 Y_i&I_i,O_{i+1}&(d,-s)&(d,-s)&+1&s&\pi/4
\end{array}                                                     \tag{1}
$$
For $C,D$ these values follow by subtracting the circle center using $R\sin\alpha=1/2$; their normal turns are $2\alpha-\pi/3$ and $2\alpha+\pi/3$. For $X$ the displayed parametrization gives the entries directly and reflection gives $Y$. The pressure jumps agree on every edge. The three outgoing tangents at each $A_i,O_i$ are $(1,0),(-s,d),(-s,-d)$, and at each $I_i,B_i$ they are their negatives as an unordered set. This verifies the angle and balance conditions, in particular regularity and stationarity, independently of the stability test.

## 3. Reduction of the full second variation

Write $Z_v\in\mathbb R^2$ for the velocity of vertex $v$ and let $f$ on each edge be its scalar normal speed, in $H^1(0,L)$ with endpoints $f(0)=\nu_0\cdot Z_{\rm start}$, $f(L)=\nu_1\cdot Z_{\rm end}$. These are the only compatibility conditions needed for the test. At a balanced vertex the traces determine $Z_v$ uniquely. Smooth graph variations always provide such velocities. We allow the full compatible $H^1$ space.

The Hessian $Q$ of length minus the pressure-weighted areas is the sum of the following edge terms:
$$
 \int_0^L (f'^2-K^2 f^2)\,dr
 +K\left[
    (\nu_0\cdot Z_{\rm start})(\tau_0\cdot Z_{\rm start})
   -(\nu_1\cdot Z_{\rm end})(\tau_1\cdot Z_{\rm end})
   \right].                                                     \tag{2}
$$
Here $r$ is arclength. This is the triple-junction formula, as in [the necklace calculation, §3][N]. To see the signs, the interior first variation is curvature minus pressure jump times normal speed, and the boundary force is minus the sum of outgoing tangents. At a constant-curvature arc with tangential speed $g$, the time derivative of $\tau$ is $(f'-Kg)\nu$ by differentiating the unit tangent. Curvature varies by $-f''-K^2 f$: differentiate $D_\tau\nu=K\tau$, using the length-element derivative $g'+Kf$. Differentiating the first variation at equilibrium and integrating by parts cancels the $f'f$ endpoint terms and leaves (2). On exact area-preserving variations this equals the ordinary second length derivative.

### 3.1. Elimination on one edge

Keep $F=f(0)$, $G=f(L)$ and $m=\int_0^L f$ fixed. Since $KL<\pi$ on every edge, the zero-endpoint integral form is positive definite by the interval Dirichlet inequality. Its minimum with the stated data is obtained by replacing the **integral term only** in (2) by
$$
 A(F+G)^2+B(F-G)^2+\frac{(m-c(F+G))^2}{D},                       \tag{3}
$$
where for $K>0$, setting $z=\tan(KL/2)$,
$$
 A=-Kz/2,\qquad B=K/(2z),\qquad c=z/K,\qquad D=(2c-L)/K^2.
$$
For $K=0$ these are $0,1/L,L/2,L^3/12$ respectively.

Indeed the solution of $f''+K^2f=0$ for the two endpoints is the sum of a centered cosine with midpoint coefficient $(F+G)/(2\cos(KL/2))$ and a centered sine with coefficient $(G-F)/(2\sin(KL/2))$. It has integral $c(F+G)$ and energy given by the two endpoint squares in (3), by integration by parts. The zero-endpoint solution of $-w''-K^2w=1$ is
$$
 w(r)=\frac{\cos(K(r-L/2))/\cos(KL/2)-1}{K^2}.
$$
Its integral and energy both equal $D>0$. Adding the necessary multiple of $w$ sets the moment exactly. At zero curvature use linear interpolation and $w=r(L-r)/2$. The remaining zero-endpoint, zero-integral functions are orthogonal for the bilinear form to this interpolant and have strictly positive energy unless zero. Thus (3) is exact, not a finite-element truncation.

### 3.2. Independent area constraints and removal of rigid motions

Use $C_i,D_i,S_i,T_i,X_i,Y_i$ now also for the scalar **moments** on the named edges. The derivative of a cell area is the sum of outgoing-normal moments, negating any directed into the cell. For the center, inner cells and outer cells respectively the zero conditions are
$$
 -\sum_i C_i=0,\qquad
 C_i+S_i-S_{i-1}+X_i+Y_{i-1}=0,\qquad
 D_i+T_{i+1}-T_i-X_i-Y_i=0.                                      \tag{4}
$$
Thus solve the last two systems for all $C_i,D_i$ and the first for $Y_7$ by $\sum_i (X_i+Y_i)=0$. This leaves the 31 independent moments $S_i,T_i,X_i,Y_0,\ldots,Y_6$ with all $i=0,\dots,7$ on the first three types. Arbitrary prescribed moments are realized by §3.1 for any vertex velocities satisfying the chosen gauge.

Translations and rotations preserve areas and belong to the bilinear kernel of (2): differentiating stationarity along a rigid motion gives zero against any compatible smooth test, hence by approximation against every compatible $H^1$ test. Equivalently they have zero linearized curvature and preserve triple balance. Each can be subtracted without changing $Q$. Impose
$$
      Z_{O_0}=0,\qquad (Z_{O_4})_{\rm angular}=0.                  \tag{5}
$$
After translating to fix the first vertex velocity, the rotation about $O_0$ affects the second scalar with nonzero coefficient $2h$ since the two points are antipodal. This gauge is unique and leaves $2\cdot32-3=61$ free vertex coordinates in the local frames. It imposes no physical pinning.

Combining (2)–(5) gives a real symmetric matrix $G_*$ on $61+31=92$ independent coordinates $y$. Apart from this form there remain only the positive zero-endpoint zero-moment edge forms.

## 4. Integer certificate

**Claim.** For every nonzero $y$ one has
$$
                     y^{\mathsf T}G_* y>10^{-6}|y|^2.             \tag{6}
$$
The coordinate norm refers to exactly the free variables of §3.2. The verifier [verify.py](verify.py) is part of the proof. It uses only Python standard-library integer and rational operations and can be run as

```text
python3 -IB verify.py
```

without optimization flags. The [reference output](replay.txt) has

```text
scale 100000000000000000000
largest row width (scaled) 579088264
positive leading minors 92
last minor mod 1000000007 904474553
PASS: gauged endpoint and moment form > 10^(-6) times squared coordinate norm off zero
```

Here are details of the verification procedure to allow a separate implementation.

1. Use enclosing intervals on a grid with denominator $M=10^{20}$. For $\pi$ use $16\arctan(1/5)-4\arctan(1/239)$ with the alternating 32- and 33-term bounds. The identity follows by tangent addition: $\tan(4\arctan(1/5))=120/119$, then subtraction gives tangent 1 in the first quadrant. Square roots use integer square roots of scaled endpoints. The only other special constants needed are
$$
 \cot\alpha=1+\sqrt2,\quad t=\sqrt{4+2\sqrt2}-\cot\alpha,\quad
 u=\tan(\pi/24)=\frac{4-\sqrt6-\sqrt2}{\sqrt6-\sqrt2},
 \qquad \tan(7\pi/24)=\frac{1+u}{1-u}.
$$
These follow from half-angle and addition identities. Thus the half-angle tangents in (3) for $C,D,X,Y$ are $u,(1+u)/(1-u),t,t$, respectively. All divisions occur with checked positive denominators. In particular no sign of a small computed denominator is assumed.
2. Order vertex coordinates by types $A,I,O,B$, then increasing index, radial before angular, omitting (5). Append moments in type order $S,T,X,Y$ omitting $Y_7$. Use (4) for the other moments. Terms are added as products of sparse linear forms: a term $c(r\cdot y)(v\cdot y)$ adds $c(rv^{\mathsf T}+vr^{\mathsf T})/2$. Include both the endpoint terms of (2) and the minimum (3) on every edge. This yields entrywise integer bounds $\ell_{ij}\le M (G_*)_{ij}\le u_{ij}$ with symmetric lower matrix $\ell$. All interval operations round outwards.
3. Put $w_i=\sum_j (u_{ij}-\ell_{ij})$. The integer comparison matrix
$$
                 L=\ell-\operatorname{diag}(w_i+M/10^6)
$$
satisfies $M G_*\succeq L+(M/10^6)\operatorname{Id}$. Indeed the symmetric error $M G_*-\ell$ is dominated in absolute quadratic form by $\sum_i w_i y_i^2$ using $2|y_i y_j|\le y_i^2+y_j^2$. This step does not treat entrywise rounding as a matrix inequality.
4. Check all 92 leading principal minors of $L$ by exact fraction-free elimination without pivoting. With first previous pivot 1, current pivot $p=L_{ii}$ and previous pivot $q$, replace the remaining upper triangle by $(p L_{jl}-L_{ij}L_{il})/q$. These are scaled Schur complements: before each step the remaining matrix is the ordinary Schur complement times the determinant already eliminated, so the current pivot is the next leading determinant. The verifier checks exact divisions and positivity of every pivot. The last displayed residue is just a replay diagnostic; positivity uses full integers. Sylvester's criterion proves (6).

Consequently the gauged form is strictly positive away from zero. It even controls the squared $H^1$ norm: the interpolant of §3.1 depends linearly on finitely many free coordinates and the zero-endpoint remainder is controlled by the strict Dirichlet gap on each of the finitely many edges. Undoing (5) proves the theorem.

## 5. Context and limits

The familiar one-ring buckling phenomenon is not universal. Compare [Brakke–Morgan, §6][BM] and the separate [all-mode calculation for regular one-ring flowers][F]. The middle zigzag loop here changes the adjacency: each annular cell has five sides. The assertion is about the free planar problem in [Wichiramala's thesis][W7], not about bubbles anchored to a frame. For comparison [Ross–Sampson–Steinburg, §5 and Fig. 4][RSS] discuss negative-pressure examples in an isoperimetric problem with boundary.

A 17 December 2026 literature screen for the thesis conjecture, negative-pressure stable planar clusters, flower buckling and equitent examples did not locate this free-cluster counterexample. We make no priority or external review claim. The result is a second-variation statement; in particular it does not contradict any theorem asserting a pressure restriction on **global** minimizers.

[W7]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=98
[W2]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=10
[Wu]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf#page=25
[N]: https://github.com/blakestone-x/math/blob/f2e1c5d960e49fd70a6a91a85b1d61ea7e22465f/Square-Partitions/unequal-bubble-necklaces-quartic-stability-3512/theorem.md
[BM]: https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=6
[F]: https://github.com/blakestone-x/math/blob/5f098dc9fd19663b16e1034c92f5fdbb2a78b8ce/Square-Partitions/cylindrical-flower-all-modes-3506/theorem.md
[RSS]: https://msp.org/involve/2011/4-3/involve-v4-n3-p05-p.pdf#page=6
