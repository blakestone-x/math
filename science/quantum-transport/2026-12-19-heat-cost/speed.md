# A delay obstruction from two incompatible four-port matchings

Use the [matched-heat local theorem](../2026-12-19-local/README.md) at radius $3\cdot10^{-5}$ with its stated bias, temperature, heat and balance assumptions. Assume one mode at each of $H,A,B,C$ and a rational scattering matrix analytic and contractive in the upper half-plane and unitary on the real axis. Require reciprocity of probabilities. Let $D$ be the supremal largest eigenvalue of $-iS^\dagger S'$ in the energy coordinate of that theorem, with $x=E-2v$. There is no rescaling by the standard deviation of a transmission.

**Proposed bound.** For any sequence of such feasible devices with $P\to P_0$,
$$
 \boxed{\quad\liminf D(P_0-P)>0.01168,\qquad
 \liminf D(1-P/P_0)>0.03153.\quad}
$$
The proof uses the exact pointwise minimum loss among reciprocal unitary matrices with prescribed $T_{HC}$. The integrated bound allows all other entries to optimize independently at every value of $T_{HC}$. This relaxation may leave slack for a realizable scattering function.

## 1. Endpoint certificate

Write $g_{ij}=(p_i-p_j)(f_i-f_j)$, $G$ for the maximum matching score at the affine prices of the local proof, and $\mathcal L=G-\sum_{i<j}g_{ij}T_{ij}\ge0$. The joint-curvature result gives
$$
 P_0-P\ \ge\ 0.0200\|y-y_0\|_2^2+\lambda(Q_*-Q)+\int_{\mathbb R}\mathcal L\,dx.
$$
Consequently the state converges to its specified center as $P\to P_0$. The following table gives fixed intervals containing the eight moving transitions throughout the full state box. In the two rows marked $R$ use $R=g_{HC}-g_{HB}-g_{AC}$, with the sign convention of this paper. In the other rows use the indicated gain. Each function has strict opposite endpoint signs and signed derivative bounded away from zero.

| Interval in $x$ | Function | Derivative sign | Lower bound on derivative magnitude |
|---|---|---:|---:|
| $[-5.236,-5.214]$ | $g_{HB}$ | $-$ | $10^{-5}$ |
| $[-5.131,-5.109]$ | $g_{HB}$ | $+$ | $10^{-5}$ |
| $[-2.710,-2.680]$ | $g_{AC}$ | $-$ | $0.0003$ |
| $[-2.490,-2.450]$ | $g_{AC}$ | $+$ | $0.0003$ |
| $[0.170,0.200]$ | $R$ | $+$ | $0.07$ |
| $[1.330,1.360]$ | $g_{AB}$ | $+$ | $0.015$ |
| $[5.120,5.160]$ | $g_{AB}$ | $-$ | $0.0014$ |
| $[16.750,16.900]$ | $R$ | $-$ | $0.000003$ |

For an $HB$ or $AC$ change the other contact pays strictly positively and all four remaining gains are negative. At each $AB$ change the certificate verifies
$$
 g_{HC}>\max(0,g_{HA},g_{HB})+\max(0,g_{CA},g_{CB}).
$$
The $H$ and $C$ capacity inequalities bound these four competing terms by the right side times $1-T_{HC}$. Thus for each of the six single changes, with changing edge $ij$,
$$
 \mathcal L\ge |g_{ij}|\,|T_{ij}-\mathbf1_{g_{ij}>0}|.
$$
In particular the weight dominates a fixed positive multiple of distance to the moving zero.

At the other two changes define
$$
 a=g_{HB},\quad b=g_{AC},\quad d=-g_{AB},\quad e=-g_{HA},\quad f=-g_{BC}.
$$
The certificate verifies these five quantities and $g_{HC}$ are strictly positive. Put
$$
 w=T_{HC},\quad X=T_{HB},\quad Y=T_{AC},\quad
 u=T_{AB},\quad h=T_{HA},\quad c=T_{BC},\qquad
 \alpha=1-w-X,\quad \mu=1-w-Y .
$$
Direct subtraction of the score gives the exact identity
$$
 \mathcal L=a\alpha+b\mu+du+eh+fc+|R|\,|w-\mathbf1_{R>0}|.
 \tag{1}
$$
The sign tests and root weights are checked by **endpoints.py** with the original **root.txt** and **price-matrix.txt**. Each state interval expands the root enclosure of radius $10^{-19}$ by $3\cdot10^{-5}$. Each price interval expands that same root enclosure by the state radius times the absolute row sum of the price matrix. Use cells of length $10^{-4}$ for the derivative and auxiliary sign tests, and point intervals at the two ends for the crossing signs. Derivatives use $f_i'=-\beta_i f_i(1-f_i)$. The code uses 55-digit decimal intervals with floor and ceiling arithmetic. Correctly rounded exponentials are enlarged by one decimal neighbor on each side. At each hard transition evaluate the five weights also on the small root enclosure alone, including the respective moving-cut coordinate. At scale $10^{12}$ the integer lower weights there, in order $(a,b,d,e,f)$, are
$$
 \begin{aligned}
 &(3464665390,12742545551,51513417747,40821989172,8359383473),\\
 &(16072802,205351,55364371,67061448,10264560).
 \end{aligned}
$$
The certificate uses the previously established enclosure of the stationary root. Its checks of the eight intervals are independent of the energy subdivision of the local proof.

## 2. Exact pointwise reduction

For positive weights define $F(w)$ as the least possible cost $a\alpha+b\mu+du+eh+fc$ at fixed $w$. The following three-variable minimization is exact. In addition to $\alpha,\mu$ put
$$
 \beta=1-Y-u,\qquad \nu=1-X-u,\qquad
 J=(\sqrt{wY}-\sqrt{Xu})^2,\qquad K=(\sqrt{wX}-\sqrt{Yu})^2,
$$
$$
 \Delta=\alpha\beta-J=\mu\nu-K.
$$
Minimize over $X,Y,u\ge0$ subject to $\alpha,\beta,\mu,\nu,\Delta\ge0$. In the objective set
$$
 h=\frac{J}{\alpha+\beta+2\sqrt\Delta},\qquad
 c=\frac{K}{\mu+\nu+2\sqrt\Delta},
 \tag{2}
$$
with zero assigned to $0/0$.

For necessity, orthogonality of rows $H,A$, using the reverse triangle inequality on columns $C,B$, implies
$$
 \sqrt J\le\sqrt h\,(\sqrt{\alpha-h}+\sqrt{\beta-h}).
$$
The square on the right equals $\alpha\beta-(\sqrt{(\alpha-h)(\beta-h)}-h)^2$. Hence $\Delta\ge0$ and $\sqrt{(\alpha-h)(\beta-h)}-h\le\sqrt\Delta$. Expanding the same square as $h[\alpha+\beta+2(\sqrt{(\alpha-h)(\beta-h)}-h)]$ gives the first expression in (2) as a lower bound. Rows $C,B$ give the other bound. The two expressions for $\Delta$ coincide by expansion.

For sufficiency use the real block
$$
 Z=\begin{pmatrix}\sqrt w&\sqrt X\\ \sqrt Y&-\sqrt u\end{pmatrix}
$$
in port order $(H,A,C,B)$. Its two defect matrices $I-ZZ^\top$ and $I-Z^\top Z$ have the displayed nonnegative diagonal entries and common determinant $\Delta$, so they are positive semidefinite. The symmetric matrix
$$
 \begin{pmatrix}
  (I-ZZ^\top)^{1/2}& Z\\
  Z^\top& -(I-Z^\top Z)^{1/2}
 \end{pmatrix}
$$
is orthogonal by a singular value decomposition of $Z$. For each nonzero positive semidefinite two-by-two matrix $M$, its positive square root equals
$(M+\sqrt{\det M}\,I)/\sqrt{\operatorname{tr}M+2\sqrt{\det M}}$ by Cayley–Hamilton. Thus both values (2) hold simultaneously. For a zero defect matrix the prescription is immediate. This gives pointwise attainment and does not require the original amplitudes to be symmetric.

## 3. Integrating through each transition

At a fixed real energy $0\preceq-i S^\dagger S'\preceq D I$ by boundary contractivity and the definition of $D$. The [column speed estimate](../2026-12-19-delay/free.md) gives $|w'|\le D\sqrt{w(1-w)}$. Thus $\theta=2\arcsin\sqrt w$ is $D$-Lipschitz. One may integrate between the isolated zeros and ones of the nonconstant rational probability and use continuity there.

Fix either hard transition and take its five limiting integer lower weights divided by $10^{12}$. Given $0<\delta<1$, on a sufficiently small fixed neighborhood of that limiting transition and for sufficiently small power deficit, all actual weights dominate $1-\delta$ times the chosen weights by continuity. In each of the left and right outer quarters of the neighborhood, the sign gap $|R|$ stays bounded below, with opposite signs of $R$. Equation (1) and vanishing integrated cost therefore produce points on opposite sides at which $w$ approaches zero and one in the appropriate order.

For any nonnegative step function $B(\theta)\le F(\sin^2(\theta/2))$, the integrated cost on the neighborhood times $D$ has limit inferior at least
$$
 (1-\delta)\int_0^\pi B(\theta)\,d\theta .
$$
Indeed the Lipschitz angle needs at least the traversed angular length divided by $D$ in each cell. This argument requires no monotonicity. The two neighborhoods are disjoint, so add their lower bounds and send $\delta$ to zero.

## 4. Certified step functions

Run `python3 -B speed.py` with the local data files alongside the scripts or in the sibling directory `2026-12-19-local`. An optional argument specifies a different data folder. Standard-library Python 3.9 or later suffices. See **speed.txt** for the replay.

Use equal angle cells on $[0,\pi]$, 200 for the first change and 100 for the second. Put $p=\alpha/(1-w)$, $q=\mu/(1-w)$, with arbitrary values at $w=1$. Then $X=(1-w)(1-p)$ and $Y=(1-w)(1-q)$. Each cell begins with the full cube $0\le p,q,u\le1$. Use integer coordinates of scale $S=10^8$. Machin's alternating arctangent enclosure proves $\pi$ to the precision needed for a degree-28 cosine series at the angular endpoints. The first omitted term and the input displacement sum to less than $10^{-13}$ in the cosine value. Round $(1-\cos\theta)/2$ outward at scale $S$.

For each subbox, upper bound $\alpha,\mu$ using the smaller $w$ and larger $p,q$. Upper bounds for $\beta,\nu$ use the larger $w$ and larger $q,p$ respectively and smaller $u$. To lower bound $J$, factor out $1-w$ and square the nonnegative distance between the interval enclosures of $\sqrt{w(1-q)}$ and $\sqrt{u(1-p)}$. Lower bound $K$ likewise interchanging $p,q$. Integer square roots lose at most one unit and are adjusted accordingly. Thus the two products defining $\Delta$ give a common upper bound via their minimum. A negative upper bound on any required nonnegative quantity excludes the subbox. Otherwise (2) with these numerator lower bounds and denominator upper bounds gives lower bounds on $h,c$. A positive rounding allowance on the denominator handles zero matrices.

The code stores diagonal bounds at scale $S^2$, squared products and determinants at $S^4$, and total cost at $10^{12}S$, rounded down. Each priority-queue split replaces one subbox by two closed children covering it. Infeasible boxes take a sentinel larger than any feasible cost. The smallest bound remaining after any finite number of splits is therefore valid for the whole cell. The splitting order affects sharpness only. Use 9,000 splits per cell at the first change and 1,000 at the second. Multiplying by the angular widths with a lower bound on $\pi$ gives the respective lower integrals, rounded here for display, $0.01168220136$ and $0.00000369456$. The exact comparison gives the asserted absolute bound. The relative version uses the certified upper limit $P_0<0.37038077406154$.
