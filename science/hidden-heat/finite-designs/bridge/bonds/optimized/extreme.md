# The mean falls for every common resistance, while the peak eventually falls too

**27 December 2026 · Proposed proof.** Use the 32 by 16 plate with unit generation, insulated broad faces and either fixed-temperature bottom or bottom exchange $h=10$. Put the **same** dimensionless resistance $R$ on every join of unlike materials, before and after adding the bridge. Identical materials in contact are continuously bonded. There is no heat capacity at the joins. Write $M_i$ for the essential maximum of the temperature rise, $A_i$ for the area mean, and $F_i=512 A_i$, with indices 0 before and 1 after.

## 1. Statements

* For every $R\ge0$, $A_1/A_0<0.90$ under fixed-temperature cooling and $A_1/A_0<0.985$ under finite exchange. In fact $F_0-F_1>131.67+1254 R$ and $F_0-F_1>41.35+70R$, respectively.
* For either cooling law, $M_0=(420/43)R+O(1)$ and $M_1=(9/8)R+O(1)$. In particular $M_1/M_0\to129/1120$ as $R\to\infty$. The peak is **lower** after modification for every $R\ge40$ with fixed cooling and every $R\ge50$ with finite exchange. These last thresholds are intentionally coarse. At zero resistance the peak is higher.
* The peak comparison therefore changes sign at least once under each cooling law. There is no assertion of uniqueness. The all-resistance mean result uses the rational endpoint certificates. The large-resistance peak result uses only explicit fields and elementary inequalities.

## 2. Interpolation and extrapolation of energy bounds

Let $E_R$ denote the sum of the bulk gradient energy, the integral of squared temperature jumps divided by $R$ and the bottom term for finite cooling. At zero resistance require continuity. Write $P_R(v)=2\int v-E_R(v)$. Then $F_i(R)=\sup_v P_R(v)$ for the corresponding geometry. For any equilibrated flux $q$ of divergence one with insulating traces and continuous normal component,

$$
 F_i(R)\le D_R(q)=\int |q|^2/k+\int_{\rm bottom}|q\cdot n|^2/h+R C(q),\qquad
 C(q)=\sum_{\rm joins}\int |q\cdot n|^2 ,
$$

omitting the bottom term for fixed cooling. These are the primal and complementary energy inequalities from the bond calculation.

Here are the endpoint inputs from the [optimized trials](README.md) and their [recorded checks](checks.txt). Lower bounds $p,P$ come from baseline trials at $0,r$. Upper bounds $d,D$ come from modified fluxes at $0,r$. The corresponding upper bounds for $C(q)$ are $c,C$.

| Bottom | $r$ | $p$ | $P$ | $d$ | $D$ | $c$ | $C$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Fixed | 0.25 | 1294.09 | 2705.29 | 1162.42 | 2028.27 | 4390 | 2747 |
| Exchange 10 | 0.60 | 2153.65 | 5550.85 | 2112.30 | 4649.38 | 5592 | 3237 |

For $0\le R\le r$ interpolate the two baseline trial temperatures linearly. The bulk and bottom energies are convex, and the jump energy scales linearly since the first trial is continuous. Retain the modified flux for zero resistance throughout the interval. Consequently

$$
 F_0(R)>p+(P-p)R/r,\qquad F_1(R)<d+cR.
$$

For $R>r$ let $S=(4,32)\times(1,16)$ be the baseline right upper block, whose area is 420 and whose internal contact length is 43. Increase the baseline trial at $r$ by $(R-r)420/43$ on $S$ alone. The bulk and bottom energies stay fixed. On the affected contacts use

$$
 \frac{(j+(R-r)a)^2}{R}\le \frac{j^2}{r}+(R-r)a^2,\qquad a=420/43,
$$

orienting the signed jump $j$ from the other region into $S$. The unaffected jump energies can only decrease. Retain the modified flux for $r$. This gives

$$
 F_0(R)>P+(R-r)420^2/43,\qquad F_1(R)<D+(R-r)C .
$$

The claimed bounds now follow by checking affine inequalities at the endpoints and comparing the two final slopes. [Exact arithmetic](extreme.py) checks these consequences separately from the construction of the endpoint trials. In particular the exchange case uses $(2112.30+0.60\cdot5592)/5550.85<0.985$.

## 3. The region separated from the cooled edge

For either layout there is just one connected material region $S$ that does not touch the bottom. Every other connected region has positive length on the bottom. Before modification $S$ is the right block of §2. After modification the metal bridge joins it to the left strip. Now $S$ is the cap made of the $3$ by $2$ upper left rectangle and the adjacent $1$ by $3$ rectangle above the bridge. Its area is 9 and its contact length is 8.

Let $a$ equal area divided by internal contact length for the corresponding $S$. For $R>0$ testing by its indicator yields

$$
 \int_{\partial S\cap\Omega}(u_S-u_{\rm neighbor})=R |S| .
$$

Nonnegativity gives $M\ge aR$ by the trace bound. For the upper bound set $v=aR\,\mathbf1_S$ and $e=u-v$. One can choose an equilibrated flux with exactly $a$ as the outward normal density along the internal boundary of $S$, and zero transfer at all other material joins. Indeed prescribe these traces, and send the rest of each region's balance out through its bottom if it has one. On the graph of its unit squares, assign the internal face currents by eliminating leaves of a spanning tree. Total balance ensures that the final square is balanced as well. Interpolating each component of the flux affinely in its coordinate within each square gives divergence one and the required traces. All values are independent of $R$.

The jump contribution in $D_R(q)$ equals $P_R(v)=R a |S|$. Expansion of the weak equation therefore gives

$$
 E_R(e)=F_i(R)-P_R(v)\le D_0(q)=B^2 .
$$

To see why this suffices, write $e_Q$ for the mean on a unit square $Q$. Its difference from the average on any one side is bounded by $\|\nabla e\|_{2,Q}/\sqrt3$, by integration normal to the side with linear weight. Within a connected material region the means can therefore be compared along any fixed chain of squares. For regions touching the bottom compare with its zero trace, or control its average by $B/\sqrt{10}$ on a unit segment. All these means are bounded independently of $R$. For $S$ the displayed balance says the average jump of $e$ is zero. Comparing with the adjoining region's side averages now bounds the means in $S$ as well. This reasoning also bounds $e$ in $L^2$ by the square Poincaré inequality.

In fact let $m$ be the largest square mean of $u$. The elementary Neumann Poincaré inequality on a unit square with constant $1/\pi$ (by the cosine series) gives

$$
 \sum_Q\int_Q|e-e_Q|^2\le B^2/\pi^2.
$$

The same deviations occur for $u$, since $v$ is constant on each tile. The area above $m+B/2$ is at most $4/\pi^2<1/2$. From any level with superlevel area at most $b\le1/2$ the remaining height is at most $b$, by the small-area argument in the piecewise peak proof. This last step works for all $R$ because the clipped weak test contributes nonnegative jump energy and the relative perimeters are counted inside unit tiles only. It yields $M\le m+B/2+1/2$, proving both asymptotics.

The same small-area estimate proves continuity of $M$ at every finite resistance from $L^2$ continuity of the temperature. Any strict level above the limiting maximum has vanishing superlevel area along a convergent sequence, and levels strictly below it retain positive area. For $R>0$ the forms are uniformly comparable near $R$, so energy continuity follows by subtracting the weak equations. As $R\downarrow0$, bounded energy follows from the flux bound and $E_R(u)=F_i(R)$. The preceding square estimates give bounded piecewise $H^1$ norms. Compactness on the rectangles gives subsequential strong $L^2$ convergence, and the jump norms tend to zero. The limit solves the perfectly bonded problem by testing with continuous trials and is unique. This proves continuity at zero as well.

## 4. Explicit eventual thresholds without asymptotic constants

For the modified plate [the script](extreme.py) lists twelve rectangular fluxes as rows giving origin, dimensions, conductivity and outward components on the four sides. In local coordinates $0<X<w$, $0<Y<h'$ with respective outward components $l,r,b,t$, the vector is

$$
 \left(-l+(r+l)X/w,\ -b+(t+b)Y/h'\right).
$$

The script checks coverage, material labels, divergence, interface matching and all boundary conditions by unit segments. It integrates each squared flux with the formula

$$
 \frac{wh'}{3k}\left(l^2-lr+r^2+b^2-bt+t^2\right).
$$

The resulting $B$ is below 88 for fixed cooling and below 124 with exchange 10.

To bound $m$, a chain of $n$ unit tiles in one material of conductivity $k$ costs at most $\sqrt{4n/(3k)}$ times the square root of the chain's gradient energy between the two end side averages. This follows by the side estimate twice per tile and Cauchy–Schwarz. If ending at a tile mean the last tile needs just one comparison, giving $\sqrt{(4n-3)/(3k)}$. To include a bottom side average add $1/10$ to the **squared** factor, since its energy term is separate. This works for both bottom conditions.

For bottom-connected tiles of conductivity 6 or 200, shortest paths give $|e_Q|\le3.1B$. For the bottom-connected unit-conductivity strip use vertical integration from the bottom. At height index $j\le9$ the square of its derivative weight integrates to $j+1/3$, including the last linear part. The resulting factor is at most $\sqrt{9+1/3+1/10}<3.1$.

For a tile of $S$, compare its mean with each contact side through at most six tiles of $S$. The adjoining side average on the other side can be compared to the bottom through the region of conductivity 200. The two paths use disjoint energy terms, so the squared factors add. With $n$ the number of tiles along the metal path this gives squared factor at most $21/3+4n/600+1/10<2.8^2$. The script verifies all path lengths by breadth-first search. Averaging over the internal boundary cancels the signed jumps of $e$ by §3. Hence $|e_Q|\le2.8 B$ on $S$. We conclude

$$
 M_1\le\max\{3.6B,\ (9/8)R+3.3B\}+1/2 .
$$

Comparison with $M_0\ge(420/43)R$ now proves the thresholds in §1. Run **python3 -B extreme.py** for [the exact checks](extreme.txt). The analysis requires a common uniform resistance throughout each comparison and the stated linear contact law. No conclusion about arbitrary independent resistance profiles follows from the interpolation or the limiting ratio.

## 5. Numerical stress test with independent contact profiles

The [finite-volume search](screen.py) allows the two plates to have different resistances between zero and a cap, piecewise constant per material cell face. This is a broader model than §§1–4. At six cells per length unit the smallest gains found at cap 0.007 were 18.585% for fixed cooling and 13.047% for finite exchange. At caps 0.07 and 0.09, respectively, some profiles already gave the opposite sign in the discrete model. These observations are neither continuum bounds nor proofs of optimality.

For reproduction run **OPENBLAS_NUM_THREADS=1 python3 -B screen.py** with NumPy and SciPy. In the [log](screen.txt) the first pair of peaks uses the same uniform resistance at the cap. The second pair uses selected contacts. The search uses a cell-centered square grid at $m$ cells per unit length. A join of resistance $r$ adds $mr$ to the reciprocal harmonic face conductance. Write $T$ for the diagonal matrix of original join conductances, $B$ for the face difference operator, $G$ for the perfectly bonded solution matrix and $L=B^\top T$. With the original state $v_0$ and contact current $q_0=TBv_0$, the new state is $v=v_0+GLd$, where on the active joins

$$
 ((m\,\operatorname{diag}(r))^{-1}+T-L^\top GL)d=q_0.
$$

Set $d=0$ on inactive joins and restrict the matrix to active indices. This identity follows by writing each join's current as $TBv-Td$ and $d$ as the added temperature drop, namely $mr$ times that current. The script checks the assembled grid residual directly. At the currently hottest cell it takes an adjoint solve to evaluate derivatives of its temperature with respect to each join resistance. The derivative is $m$ times the product of the forward and adjoint currents, by differentiating the conductance matrix. Each iteration chooses zero or the cap by the derivative sign, trying to maximize the old or minimize the new value. Both uniform starting states are tried. Rerunning with another sparse solver can change which ties are broken first.
