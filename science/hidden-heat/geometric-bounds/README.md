# Peak temperature under small changes of conductivity in three dimensions

*Mathematical research note, 27 December 2026. AI-assisted working proofs. Priority and independent review remain open.*

## Companion papers

- [A local increase can raise the peak](Conduction-and-peak.pdf) · [Readable proof](local-increase.md) · [TeX](Conduction-and-peak.tex) · [Figure source](profile.py). The example and converse on the ball give a sharp logarithmic threshold for the required gradients.
- [Fixed cube at large contrast](continuum.md) proves the lower bound for the sensitivity estimate of this note.
- [Scalar shell and tensor box](../shell/README.md) exhibit a linear peak change between exactly matched media around a fixed nonconstant background.

## Abstract

The temperature maximum under uniform heating is Lipschitz in the conductivity, in relative units, with a constant independent of size, shape and the number or strength of cooling sites. We prove this for arbitrary bounded open sets in three dimensions with zero Dirichlet boundary and bounded measurable uniformly elliptic symmetric conductivities. A parallel argument works on arbitrary finite subsets of the cubic lattice with all nearest-neighbor paths to the exterior grounded. It also treats solid rectangular grids with insulated sides and arbitrary cooling sites. For ellipticity ratio $\kappa$, we obtain a relative sensitivity bound of order $\sqrt{1+\log\kappa}$ even at exceptionally irregular boundaries. The square-root logarithmic dependence on ellipticity is optimal for the intrinsic relative distance both on the grid and, by the [continuum addendum](continuum.md), on a fixed unit cube with smooth scalar conductivities. No equality of external observations is needed for these sensitivity bounds.

On the cubic lattice the linear order is sharp **even with exact equality of all common-terminal measurements**, simple spectrum, full visibility and a common geometry. An explicit example uses a local change on six bonds. For conductivities in $[1,1+\varepsilon]$, the unconstrained linear lower bound in the continuum follows from scaling. The separate shell paper gives matched continuum pairs with linear variation at fixed ellipticity. Uniform linear sharpness for exact matches as the full range $[1,1+\varepsilon]$ collapses to one is still open here.

## 1. Models and result

**Continuum.** Let $\Omega\subset\mathbb R^3$ be nonempty, bounded and open. The steady temperature rise $u\in H^1_0(\Omega)$ solves
$$
 Lu=-\operatorname{div}(A\nabla u)+V u=1,\qquad I\le A=A^{\mathsf T}\le \kappa I,\qquad 0\le V\in L^\infty(\Omega).
$$
Matrix inequalities are in the sense of quadratic forms and coefficients may be measurable. The potential $V$ represents distributed heat loss to a reference temperature. Set $M=\operatorname*{ess\,sup} u$.

**Lattice.** Take a finite nonempty subset of $\mathbb Z^3$, extend temperatures by zero off it, and include every unordered coordinate-neighbor bond meeting the subset, including every missing-neighbor bond across the boundary. A bond has conductance $1\le a_e\le\kappa$. The energy is
$$
 \mathcal E(v,v)=\sum_e a_e |\nabla_e v|^2+\sum_i V_i v_i^2,\qquad V_i\ge0,
$$
where $\nabla_e v$ is the endpoint difference. The positive matrix $L$ associated to this energy gives $u=L^{-1}\mathbf1$ and $M=\max_i u_i$. A second lattice case uses a rectangular integer box, omits all bonds leaving the box and requires $V$ to be nonzero somewhere. The latter allows a single cooled site.

**Theorem 1.** For two choices $A_0,A_1$ in the same model with the same geometry and loss $V$,
$$
 \left|\log\frac{M_1}{M_0}\right|
 \le C_\kappa \,\|A_1-A_0\|_\infty . \tag{1}
$$
Use the operator norm pointwise in the continuum and the maximum absolute bond change on the lattice. One can take $C_\kappa=C\sqrt{1+\log\kappa}$ for an absolute constant $C$. More intrinsically, one may replace the absolute difference in (1) by the least $\delta\ge0$ such that
$e^{-\delta}A_0\le A_1\le e^\delta A_0$
almost everywhere, or bondwise on the grid. If the common ellipticity interval is $[\alpha,\beta]$, the right side becomes $C_{\beta/\alpha}\|A_1-A_0\|_\infty/\alpha$, by scaling the entire operator including $V$. If the losses also change with $e^{-\eta} V_0\le V_1\le e^\eta V_0$, one can add $\eta$ to the right of (1).

In particular the worst fractional peak error is $O(\varepsilon)$ for conductivities in $[1,1+\varepsilon]$, $0<\varepsilon\le1$. Every constant is independent of the first eigenvalue. The theorem makes no such assertion for arbitrary networks drawn inside three-dimensional space. The bond structure and treatment of missing neighbors matter.

**Mechanism.** The derivative of a peak involves the product of a Green gradient and a temperature gradient. Direct energy estimates encounter the singularity of a point source. At a hottest point a sign in the truncated Green identity eliminates the singular contribution. Spatial energy estimates control the rest, even for a sample much larger than the distance over which heat diffuses before absorption.

## 2. A peak-specific energy estimate

First take the grounded lattice case, or a smooth bounded domain with smooth coefficients and smooth boundary. Use $x$ for any maximizer of $u$ and $g$ for the Green function with unit source at $x$. Thus $Lg=\delta_x$ and $\int g=M$ by symmetry. Throughout, integrals on the lattice mean sums. In gradient expressions the sum is over bonds and $\bar w$ denotes the average of the two endpoint values. In the continuum $\bar w=w$. Write $|\nabla v|_A^2$ for the conductivity-weighted squared gradient. The minimum principle gives nonnegativity.

We will show
$$
 \int |\nabla g|_A |\nabla u|_A\ \le\ C_\kappa M . \tag{2}
$$
All the following energy identities can be used with zero extensions and with cutoffs that meet the boundary.

**The cancellation.** For $t>0$ put $w=(g-t)_+$. Then
$$
 \langle Lw,u^2\rangle\ge0. \tag{3}
$$
On the lattice $Lw$ is nonpositive off $x$ by convexity and $V\ge0$, while its total sum is nonnegative by the row sums of $L$. Since $u^2$ takes its maximum at $x$, (3) follows. In the smooth setting the distribution $Lw$ is a unit mass at $x$ minus a nonnegative measure of mass at most one. Indeed at a regular level $t$ the negative terms are $tV$ on $\{g>t\}$ and the outward flux magnitude on its level surface. The total integral is $\int Vw\ge0$ since the superlevel set is compactly contained in the domain. Integration over the complement of a small ball about the pole, or the Green identity there, gives the unit mass. Regular levels suffice by approximation. Here one uses the classical smooth Dirichlet Green function, with a pole of order $|y-x|^{-1}$ and locally integrable first derivatives.

Test $Lu=1$ by $wu$ and subtract half of (3). The product rule, exactly $\nabla_e(wu)=\bar w\nabla_e u+\bar u\nabla_e w$ on a bond, gives
$$
 \int\bar w|\nabla u|_A^2+\tfrac12\int Vwu^2
 =\int wu-\tfrac12\langle Lw,u^2\rangle
 \le M\int(g-t)_+ . \tag{4}
$$
In the continuum the pairing is justified by integration by parts with the smooth $u$ and the integrable singularity of $w,\nabla w$. Formula (4) is where the maximum is essential. The argument does not claim a Lipschitz bound for the whole temperature field on arbitrary domains.

**Green tails.** Testing by $\min(g,t)$ yields
$$
 \int |\nabla\min(g,t)|_A^2\le t,\qquad
 |\{g>t\}|\le C t^{-3},\qquad
 \int(g-t)_+\le C t^{-2}. \tag{5}
$$
The second conclusion follows from $\|v\|_6^2\le C\int|\nabla v|^2$ on the full space applied to the zero extension. The lattice version follows by interpolating linearly on the six coordinate-order simplices of each unit cube. Equivalence of norms on the fixed reference simplices bounds the sum of sixth powers by a constant times the continuous sixth-power integral. The gradient energy is bounded by a fixed multiple of the bond energy since the consecutive simplex vertices are coordinate neighbors. The last bound in (5) follows by integrating the level measure. In the continuum the truncation is constant near the pole, so the Green test is legitimate.

Put $G=g$ at a continuum point and $G=\max(g_i,g_j)$ on a lattice bond. On the shell $t<G\le2t$ the energy of $g$ is at most $2t$ by (5). The energy of $u$ on that shell is at most $CMt^{-3}$ by (4) at threshold $t/2$, since the weight there is at least $t/4$. Cauchy–Schwarz followed by geometric summation gives
$$
 \int_{G>T}|\nabla g|_A|\nabla u|_A\le C\sqrt M/T. \tag{6}
$$
This estimate has no coefficient smoothness dependence.

## 3. The diffusive length and the far field

Write $R=\sqrt M$ in the continuum and $R=\max(1,\sqrt M)$ on the lattice. Metric balls below are centered at $x$, with Euclidean distance. Count bonds meeting a ball in a local estimate and bonds with both ends outside in an exterior estimate. A finite enlargement by one lattice spacing is absorbed into the constants.

**Local energy.** For $r>0$ in the continuum and $r\ge1$ on the lattice,
$$
 \int_{B_r}|\nabla u|_A^2 \le C_\kappa (Mr^3+M^2r). \tag{7}
$$
Test by $\chi^2 u$ with $\chi=1$ on the ball, vanishing beyond $3r$, and Lipschitz constant $C/r$. On the lattice make it one on $B_{r+1}$. The cross term costs at most $C_\kappa M^2 r$ since the cutoff support has volume $O(r^3)$. More precisely the identity in either setting is
$$
 \mathcal E(\chi v,\chi v)=\langle Lv,\chi^2v\rangle+
 \int v^2|\nabla\chi|_A^2 ,
$$
with $v_i v_j$ in place of $v^2$ on a bond.

On a ball of any fixed multiple of $R$, (6) at $T=1/R$ controls large $G$ by $CM$ when $M\ge1$ or in the continuum. For smaller $G$ the Green energy there is at most $1/R$ by truncation. Combining with (7) gives a bound $C_\kappa M$ for the product. In the lattice case $M<1$, instead use $\int|\nabla g|_A^2\le g_x\le M$ and (7) directly on the fixed ball.

**Decay.** We need no pointwise Gaussian bound. Positivity, symmetry and the maximum row integral $M$ give $\|L^{-1}\|_{2\to2}\le M$ by the Schur test. Hence $\|v\|_2^2\le M\mathcal E(v,v)$. Also
$$
 \int g^2\le C M/R .
$$
For $R=\sqrt M$ split at $g=1/R$, using $\int g=M$ below and the $t^{-3}$ tail above. For small lattice $M$ use $\int g^2\le M^2$.

Let $W(r)=\int_{|y-x|\ge r}g^2$. Choose $a=K_\kappa R$ with $K_\kappa$ a sufficiently large constant, at least four. For $r\ge0$ take a cutoff vanishing through radius $r+a/4$, rising linearly to one by $r+3a/4$. It vanishes near the pole. In the energy identity above with $v=g$ the source term vanishes, and all points used by a changing cutoff lie at distance at least $r$. Thus
$$
 \int_{\mathrm{outside}\ B_{r+a}}|\nabla g|_A^2
 \le\mathcal E(\chi g,\chi g)\le C_\kappa W(r)/a^2,
 \qquad W(r+a)\le \tfrac12 W(r).
$$
On each annulus from $ja$ to $(j+1)a$, $j\ge1$, Cauchy–Schwarz, this estimate at $r=(j-1)a$ and (7) give a contribution bounded by
$$
 C_\kappa\big(2^{-j}M/R^3\big)^{1/2}
 \big(M(j+1)^3R^3+M^2(j+1)R\big)^{1/2}
 \le C_\kappa M(j+1)^{3/2}2^{-j/2}.
$$
For bonds take the smaller endpoint distance to assign annuli. Summing and including the first ball proves (2) for fixed $\kappa$.

**Tracking the ellipticity dependence.** We sharpen (2) to $C\sqrt{1+\log\kappa}\,M$. In (7) use the more explicit bound $C(Mr^3+\kappa M^2r)$ directly from the cutoff identity. Take $a=C_0\sqrt\kappa R$ with $C_0$ absolute and large, since the cutoff error for $g$ is at most $C\kappa W(r)/a^2$. The annulus contributions are consequently at most
$
 C\kappa^{3/4} M (j+1)^{3/2}2^{-j/2}.
$
For $J=\lceil 10\log_2(2+\kappa)\rceil$ the sum over $j\ge J$ is $O(M)$ uniformly. On $B_{Ja}$ the energy of $u$ is at most $C M J^3\kappa^{3/2} R^3$. Set
$
 T=1/R,\qquad t=\frac{M}{J^3\kappa^{3/2}R^3}\le T.
$
Where $G\le t$ the Green energy is at most $t$, giving a product bound $CM$ on this ball. Where $G>T$, use (6), or observe this set is empty on the small-$M$ lattice. In the intermediate range each dyadic shell contributes at most four to $\int|\nabla g|_A^2/\bar g$, since the weight $\bar g$ is at least half the shell's lower endpoint and the energy is at most twice that endpoint. The number of shells is $O(1+\log\kappa)$ when $R^2=M$. On the small-$M$ lattice start at $t$ and stop at $M$ since $g\le M$, giving the same count. Finally $\int\bar g|\nabla u|_A^2\le M^2$ by taking the threshold to zero in (4). Weighted Cauchy–Schwarz on the entire intermediate range proves the sharper assertion.

**A locality refinement.** In the same regular setting fix any current maximizing point $x$. For a perturbation supported outside $B_r(x)$, the absolute derivative of the temperature evaluated at $x$ is bounded by the right side of (2) times $C_\kappa e^{-c_\kappa r/R}$ and the coefficient perturbation norm. For a perturbation inside $B_r$ with $r\le\sqrt M$ and $r\ge1$ on the lattice, the factor can instead be $C_\kappa(r/\sqrt M)^{1/3}$. Indeed split at $T=M^{-1/2}(\sqrt M/r)^{1/3}$ in (6) and bound the remainder by $C_\kappa M\sqrt{Tr}$ using (7). At a tie, the right derivative of the peak takes the largest derivative among the maximizing points, and the left derivative takes the smallest. Thus a condition at just one of several maximizers need not control both one-sided derivatives. For a finite perturbation the corresponding distance conditions must hold along the interpolation at all maximizing sites.

## 4. Passage to rough conductivities and reflected boxes

For smooth coefficients on a smooth domain, or on the finite grounded lattice, interpolate $A_z=(1-z)A_0+zA_1$ for $0\le z\le1$. Differentiation of the equation and the Green identity yield
$$
 \dot u_z(x)=-\int \nabla g_x\cdot(A_1-A_0)\nabla u_z .
$$
For the smooth problem this follows by classical Dirichlet regularity, or by differentiating the inverse on Hölder spaces. The derivative varies continuously in position and parameter. A maximum over the compact closure is Lipschitz in $z$, and at a differentiability point its derivative equals the derivative at any maximizing point by the two one-sided comparisons. Therefore (2) gives $|(\log M_z)'|\le C_\kappa\|A_1-A_0\|_\infty$ almost everywhere. Integration proves (1).

For the intrinsic version put $B=A_0^{-1/2}A_1A_0^{-1/2}$ and use the path $A_z=A_0^{1/2} B^z A_0^{1/2}$. Spectral calculus gives $-\delta A_z\le\dot A_z\le\delta A_z$. The path stays in $[I,\kappa I]$, because $B^z\le(1-z)I+zB$ and the same inequality holds for $B^{-z}$ using $B^{-1}$. Apply the first inequality to $A_z$ and the second to $A_z^{-1}$ by congruence. Now $|\nabla g\cdot\dot A_z\nabla u|\le\delta|\nabla g|_{A_z}|\nabla u|_{A_z}$ as required. The same argument uses scalar powers on lattice bonds.

For a change in the loss only, interpolate $V_z=V_0\exp(z\log(V_1/V_0))$, assigning zero at common zeros. The derivative has magnitude at most $\eta M_z\int g_x V_z\le\eta M_z$. The last inequality follows from comparison of $L_z^{-1}V_z$ to the constant one. Approximation below allows this bound for measurable losses by smoothing both profiles with the same nonnegative kernel and adding a common positive constant tending to zero. This preserves the two inequalities of comparability.

**Convergence of maxima.** Suppose $u_j$ are solutions with the same ellipticity range, extended by zero to a fixed bounded set, and converge in $L^2$ to a solution $u$. Then $M_j\to M$. To prove the upper bound, for $k\ge0$ test by $v=(u_j-k)_+$. With $E_k=\{u_j>k\}$, Sobolev and Hölder give
$$
 \|v\|_6^2\le C\int v\le C\|v\|_6 |E_k|^{5/6},\qquad
 |E_{k+b}|\le C b^{-6}|E_k|^5 .
$$
Consequently $M_j\le k+C'|E_k|^{2/3}$. Indeed iterate at $k_\ell=k+B(1-2^{-\ell})$ with $B=C'|E_k|^{2/3}$ to get $|E_{k_\ell}|\le2^{-2\ell}|E_k|$ for $C'$ large. The zero-measure case is immediate. The same argument shows $M<\infty$. For $k>M$ the measures tend to zero by $L^2$ convergence. The lower limit follows directly from convergence in measure.

First smooth both coefficient fields and the common potential on any fixed smooth subdomain. Use a common extension by $I$ for the matrices and by zero for potentials, followed by nonnegative convolution. This preserves the ellipticity, the bound on the coefficient difference and the intrinsic comparison inequalities. Solutions converge strongly in $H^1_0$ by testing the difference equation against the difference of solutions. The right side is controlled by $\|(A_j-A)\nabla u\|_2$ and $\|(V_j-V)u\|_2$, both tending to zero by dominated convergence. Thus (1) passes to bounded measurable coefficients. Now exhaust an arbitrary bounded open set by smooth relatively compact subdomains, allowing disconnected subdomains. On the zero-extended subspaces the solutions are energy-orthogonal projections of the full solution. The union contains every compactly supported smooth test function, so there is strong convergence. Applying the same maximum argument finishes the continuum case.

**Insulated rectangular grids.** Extend the box periodically by successive mirror reflections across the half-grid planes just beyond each face. Reflect all internal conductances and site losses, and give edges crossing a mirror plane conductance one. Both bounding arrangements use the same extension rule. The mirrored solution satisfies the entire lattice equation since every new crossing has equal values at its ends. Truncate the lattice to growing cubes with zero exterior. Their solutions are dominated by the mirrored solution and converge to it at every fixed site. For the latter assertion, use the jump walk choosing a bond or a killing event proportional to its rate. The projected walk on the finite periodic cell reaches a site of positive loss and dies almost surely, with geometric tail in blocks of some finite number of steps by connectedness. The difference from the mirrored solution at a fixed site is bounded by the box maximum times the probability of exiting the growing cube before killing. This tends to zero. Consequently the maxima converge to the box maximum. Inequality (1) passes to this limit even for extremely thin boxes.

## 5. An exact inverse example on the cubic lattice

The next result distinguishes the stability question from identification. All nearest-neighbor bonds are present inside the selected set. Every missing neighbor is wired to the *same* temperature-controlled terminal by a separate exterior bond. The interval restriction on conductances is per physical bond, so the terminal row sum at a site can exceed one.

Set $V=0$ and let $b=L\mathbf1$ collect those row sums. For time-dependent terminal temperature $y$ and common power $p$ per site, the experiment starts at zero and observes net terminal flux
$$
 X'=-LX+by+\mathbf1 p,\qquad q=(\mathbf1^{\mathsf T}b)y-b^{\mathsf T}X .
$$
The capacity at each site is one. In this section the exterior conductances are the same in the two devices, so $b$ is known.

**Theorem 2.** For every $n\ge13$ and $0<\varepsilon\le1$ there is a connected $n$-site lattice set and two devices on it differing on just six interior bonds, with every bond in $[1,1+\varepsilon]$. Their outputs agree for every input history. Both spectra are simple, and $b$ has nonzero projection onto every eigenmode. Nevertheless, ordering the peaks from higher to lower,
$$
 \frac{M_+}{M_-}-1\ \ge\ \varepsilon/259200. \tag{8}
$$
Together with (1), the worst excess over such sets has order $\varepsilon$ uniformly in $n$. This construction uses an irregularly shaped, thin set. It makes no lower-bound claim for a filled cube or for continuum bodies.

**Geometry.** Write $e_0,e_1,e_2$ for the coordinate basis, with indices read modulo three. Take the ten sites
$$
 O=0,\quad A_i=e_i,\quad B_i=e_i+e_{i+1},\quad D_i=e_i-e_{i+1}
 \qquad (i=0,1,2)
$$
and from $B_i$ add the sites $B_i+j e_i$, $1\le j\le h_i$, where $(h_0,h_1,h_2)=(n-11,1,0)$. The induced nearest-neighbor graph consists of the six-cycle with $A_i$ joined to $B_i,B_{i-1}$, the three edges $OA_i$, the three private leaves $A_iD_i$ and the two stated tails. This follows by comparing the integer coordinates at distance one in the sum norm.

Start with unit conductances and put $d=\varepsilon/100$. At the cycle, use conductance $1+d$ on $A_i B_{i-1}$ for the plus device and on $A_i B_i$ for the minus device. Each has the same weighted incident count $6+d$ at all six cycle sites and six elsewhere.

**Exact equivalence.** Let $P_\pm$ denote the three-by-three matrices of conductance from the $A$ sites to the $B$ sites. They are $I+(1+d)Z$ and $(1+d)I+Z$ where $(Zb)_i=b_{i-1}$. Both are invertible and $P_+^{\mathsf T}P_+=P_-^{\mathsf T}P_-$, so $R=P_-P_+^{-1}$ is orthogonal and fixes constants. Use $R$ on the $A$ sites and on their leaves $D$ and the identity elsewhere to form $Q$. It follows blockwise that
$$
 L_-=QL_+Q^{\mathsf T},\qquad Q\mathbf1=\mathbf1,\qquad Qb=b.
$$
Thus $X_-=QX_+$ and all common-terminal experiments agree. In particular the temperatures on the $B$ sites, the center and both tails agree pointwise. This uses a local form of the six-cycle switch in the companion degree-threshold paper.

**Peak separation.** Denote the steady temperatures on the $B$ sites by $\beta_i$, the center temperature by $o$, the $A$ temperatures by $\alpha_i$ and the first tail values by $t_i$ with $t_2=0$. The two-element tail or longer has second temperature $t_{0,2}$. Every site has at least two unit exterior bonds, giving $M\le1$ by comparison with the constant one. The peak exceeds $1/3$ in each device. A subsolution assigns $1/3$ to $A$ and $O$, $2/9$ to $D$, $5/18$ to $B$ and zero to the tails. Indeed its image under $L$ is at most one everywhere and strictly smaller at $A$. At a maximum outside $A$ there are at most three internal neighbors, so the balance equation would give $M\le1/3$. Hence a maximum lies on $A$.

Eliminating the private leaf yields, with $D_*=6+d-1/6$,
$$
 D_*\alpha=(7/6+o)\mathbf1+P_\pm\beta,\qquad
 (6+d)\beta=\mathbf1+P_\pm^{\mathsf T}\alpha+t .
$$
Subtracting two entries after substitution gives
$$
 K(\beta_i-\beta_j)=t_i-t_j,\qquad
 K=6+d-(1+d+d^2)/D_* \ \in (5,6).
$$
Since $6t_0=1+\beta_0+t_{0,2}$, $6t_1=1+\beta_1$ and $t_{0,2}\ge1/6$, we obtain
$$
 \beta_0-\beta_1\ge 1/216,\qquad \beta_1-\beta_2\ge 1/36 .
$$
Thus $A_1$, the site seeing the two largest $\beta$ values, is the unique maximum in both devices. Any gain due to unequal weighting on another pair is at most $d\le1/100$, smaller than the loss from replacing $\beta_1$ by $\beta_2$. The exact difference of the maxima is $d(\beta_0-\beta_1)/D_*\ge d/1296$.

**Visibility.** The same conjugacy persists when common exterior conductances at $O$, $B_i$ and sites on the tails are raised independently by arbitrarily small amounts. These sites are individually fixed by $Q$. No eigenvector can vanish on all of them, since the equations at $B$ would then force $P_\pm^{\mathsf T}\alpha=0$, after which the equations at $A$ force the private leaves to vanish.

Here are details that allow the changes to be arbitrarily small. Split a multiple eigenvalue by a positive rank-one diagonal increment at a fixed site nonzero on its eigenspace. The dimension of the eigenspace drops by one. Projecting the perturbed eigen-equation onto the old eigenspace forces that site's component to vanish for any eigenvector retaining the old eigenvalue. Keep different eigenvalue clusters separated and iterate. For a simple eigenmode orthogonal to $\mathbf1$, choose such a site $j$ where the mode is nonzero. Varying that diagonal moves its eigenvalue with strictly positive derivative given by its squared normalized component. At nearby values $z$ outside the previous spectrum the new eigenvector is proportional to $(L-zI)^{-1}e_j$. The sum of its components cannot vanish identically, since the corresponding rational function has leading term $-1/z$ at infinity. Avoid the finitely many zeros and keep all earlier visible modes visible by continuity. The property of no eigenvector vanishing on all the fixed sites persists throughout. Finally $b=L\mathbf1$ makes visibility for $\mathbf1$ equivalent to visibility for $b$. Small enough changes retain at least half the original relative excess, proving (8).

## 6. A solid box with partially cooled faces

A practical variation of Theorem 1 allows a rectangular continuum sample to have insulating, coated and fixed-temperature patches. On a fixed box $B\subset\mathbb R^3$ use the energy
$$
 \int_B \big(\nabla v\cdot A\nabla v+Vv^2\big)
 +\int_{\partial B}\sigma\,|\operatorname{Tr}v|^2,\qquad
 v\in H^1(B),\quad \operatorname{Tr}v=0\ \text{a.e. on }D .
$$
Here $D$ is any measurable portion of the boundary and $\sigma\ge0$ is bounded measurable. Either the Dirichlet patch has positive surface measure or the integral of $V$ or $\sigma$ is positive. The source is still one per unit volume.

**Corollary 3.** Inequality (1) holds for this model with fixed $V,\sigma,D$ and with the *same* $C_\kappa$. In particular the constant does not depend on the aspect ratios of the box or the area of the cooling patches.

First suppose there is only volume loss, $\int_B V>0$. Extend the solution evenly by reflection into each of $m^3$ adjacent copies tiled in an $m$ by $m$ by $m$ array. Reflect $V$ and conjugate $A$ by the diagonal sign matrix of the reflection. The extended solution $U$ solves the weak equation on this larger box by restricting a test function to individual copies and changing variables. Both the ellipticity and the difference of the coefficient fields are preserved. Let $u_m$ be the solution with zero outer Dirichlet boundary and these same coefficients. Then $0\le u_m\le U$ by the weak maximum principle. Moreover
$$
 \int |U-u_m|^2\le C(B,A,V)m^2.
$$
Indeed on each copy the full energy controls the squared $L^2$ norm by Poincaré's inequality and $\int_B V>0$. For instance a normalized sequence of vanishing energy would converge to a constant in $L^2$, which the loss forces to vanish. The Dirichlet solution is the energy projection of $U$ onto the zero-trace space. A cutoff of $U$ equal to one except in the outermost layer of copies, vanishing on the outer boundary and with gradient bounded depending on $B$, costs at most $O(m^2)$ in squared energy error. This proves the estimate. If the maximum of $u_m$ fell below the essential supremum on the original box by a fixed positive amount along a subsequence, the squared error would instead be at least a positive multiple of $m^3$ by repeating a positive-measure superlevel set. Boundedness of the original solution follows from the box truncation argument below. Thus the maxima converge, and (1) passes to the limit. Constants in this auxiliary convergence argument may depend on the box and losses.

For finite $\sigma$ with $D$ empty, approximate the surface term by volume losses. For each face $F$ replace $\sigma(y)$ by $\eta^{-1}\sigma(y)$ on the inward normal strip of width $\eta$ from $y\in F$, adding contributions where strips meet. This approximates the boundary quadratic form in norm on $H^1(B)$. In fact if $v_t(y)$ denotes the slice at inward depth $t$,
$$
 \|v_t-v_0\|_{L^2(F)}\le\sqrt t\,\|\nabla v\|_{L^2(B)}
$$
for almost every $t$, by the fundamental theorem on normal lines. The trace inequality and Cauchy–Schwarz therefore give an error at most $C(B,\sigma)\sqrt\eta\|v\|_{H^1}^2$. The limiting form is coercive by the same compactness argument on constants, using the trace inequality. Hence the solutions converge in $H^1$. Finally impose a nonempty Dirichlet patch of positive area by adding $j\mathbf1_D$ to the boundary coefficient and letting $j\to\infty$. Coercivity at $j=1$ gives bounded $H^1$ norms, and the traces tend to zero in $L^2(D)$. Testing against functions vanishing on $D$ identifies every weak limit with the desired solution. Compactness gives $L^2$ convergence.

For these latter limits the truncation proof in Section 4 works on the fixed box once $|E_k|$ is small. Indeed the extra term in the box Sobolev inequality is $C_B\|v\|_2^2\le C_B |E_k|^{2/3}\|v\|_6^2$, which can be absorbed. The nonnegative Robin term is favorable in the test. This proves boundedness for each individual solution and convergence of maxima under the indicated $L^2$ limits. It completes the corollary.

## 7. The ellipticity factor is sharp on the grid

**Theorem 4.** In the arbitrary finite lattice-set model with $V=0$, the optimal constant multiplying the intrinsic distance $\delta$ in Section 1 has order $\sqrt{1+\log\kappa}$ as $\kappa\to\infty$. This lower bound compares conductivities without an equal-data requirement. The high-contrast example uses local grid bonds and a thin set with many exterior neighbors.

**Step 1. A sensitive tree.** We give details of a single-delay-layer variation on the construction of Hermon and Peres cited below. In this step conductances are abstract. Take a full binary tree of height $H$, root depth zero, ground each depth-$H$ vertex by a unit edge, and assign unit conductances. Let $i=\lfloor H/2\rfloor$, choose odd $k$ nearest to $H/4$, and put $j=i-k$. At each depth-$i$ vertex whose last $k$ steps from the root have a strict majority of left steps, hang by a single edge a binary tree of $m=\lfloor H/100\rfloor$ new vertices filled in breadth-first order. All attachment and decoration conductances are one. This is the cold tree. For the hot tree increase just original left-child conductances by the factor $1+d$ with $d=100/\sqrt H$. Take $H$ large enough that $d\le1$.

Steady elimination of a decoration adds source $m$ at its attachment site. The rise over that site inside the decoration is at most $4m$, since edge flows are descendant counts bounded successively by $2m,m,m/2,\ldots$ along a path. On the undecorated cold tree with original unit sources alone the maximum is $H+1$ at the root. Indeed unit root current splits equally, and at each vertex the resistance of the downward tree to ground is one by series and parallel reduction. Thus the unit-root Green column sums to one at each depth. The decrease in the ordinary temperature along an edge reaching depth $l$ is $1-2^{-l}$ by radial balance.

The decorated cold peak is exactly $H+1+m/2$. The root sees half the level marked by symmetry. Up to depth $j$ the decoration contribution is constant, because the depth-$j$ subtrees have identical decorations, all depth-$j$ values for that contribution agree, and it is harmonic above them. Beyond depth $j$ the ordinary contribution has dropped by at least $j/2$. The decoration contribution on original vertices is at most $m$, by comparison to putting mass $m$ on the whole level. That latter solution is radially constant through level $i$ with value $m$ and decreases afterward. Even with the additional $4m$ inside a decoration the drop wins for large $H$.

In the hot tree the downward resistances at each given depth still coincide and lie in $[1/(1+d),1]$ by comparison. At a split with child downward resistance $r$, the fraction of root current going left is
$$
 \frac{1+r}{1/(1+d)+1+2r}
 \ \ge\ \frac{2(1+d)}{4+3d}\ \ge\ \tfrac12+d/14 .
$$
The current fractions give independent choices by depth along the downward ray. By Chebyshev's inequality at least three quarters of the level-$i$ current reaches marked vertices for large $H$. Indeed the failure probability is at most $49/(kd^2)$. The potential at a vertex equals incoming current times downward resistance. Therefore the hot root reaches at least
$$
 \frac{H+1+3m/4}{1+d}.
$$
Both peaks are $O(H)$. To verify the upper bound on the hot side, for a start at an original vertex $x$ the Green value there is at most one by the downward resistance. Going up to a parent, the potential drops by a factor at most $4/5$ since the sibling branch gives shunt conductance at least $1/2$ while the edge to the child has conductance at most two. In each off-path downward subtree the sum of Green values at each fixed depth is at most twice its entering current by the resistance bound. The entering currents sum to at most one by conservation, including the downward branches at $x$. Thus the Green column sums to $O(H)$, with $O(1)$ sum on the decorated level. Elimination and the $4m$ bound prove the assertion. In particular the hot to cold ratio stays above $1+c$ for some absolute $c>0$ as $H\to\infty$.

**Step 2. A grid realization with controlled extra losses.** Count each terminal edge as going to its own formal grounded endpoint. Pad every nongrounded vertex to four incident arms with dummy edges to new private endpoints. This is possible since the original maximum degree including decorations is four. The padded graph has $P=O(H2^H)$ vertices including formal endpoints. We route its edges as internally disjoint equal-length lattice paths using $\ell=O(P)$ steps.

Place the vertices at $(100v,0,0)$ for distinct indices $1\le v\le P$. Assign the incident edges distinct slots, with endpoints of the initial stubs given relative to the vertex by
$$
 (4,0,0),\quad(-4,0,0),\quad(8,4,0),\quad(-8,-4,0).
$$
For the latter two move in the second coordinate first. The vertical columns through all stub endpoints have distinct first coordinates. For edge number $e$ starting at one, go up both columns to height $4e$. Connect their tops by increasing the second coordinate to $Y_e$ on each column line and then joining horizontally along the first coordinate. Choose $\ell=1000P$ and solve for $Y_e$ from the total length
$$
 s_1+s_2+8e+2Y_e-y_1-y_2+|x_1-x_2|=\ell,
$$
where $s_1,s_2$ are stub lengths and $(x_a,y_a)$ their endpoints in horizontal coordinates. This gives an integer $Y_e>4$ by parity and the bound of $2P$ on the number of edges. No connector intersects another vertical column since only its first-coordinate segment changes that coordinate, at second coordinate greater than four. Distinct heights separate different connectors, and the stubs meet only at their own vertex. Extra nearest-neighbor adjacencies are allowed.

Remove the formal grounded endpoints but retain their final bonds as exterior links. Truncate each dummy path after $\ell/2$ steps from the original vertex, with a free end. First analyze only the intended paths. Give every bond on a path conductance $J$ times its original conductance, where $J=\kappa/2$, and use $J$ on dummy paths. Each grid site has source one. Eliminating the interior of a length-$\ell$ path multiplies its original conductance by $J/\ell$ and adds $(\ell-1)/2$ to each nongrounded endpoint's source, by symmetry of the unit sources on the path. A dummy path adds $\ell/2$. Thus a vertex of original degree $d_v$ has reduced source $2\ell+1-d_v/2$. Positivity shows that the maximum on the original vertices is $(2\ell^2/J)(1+O(1/\ell))$ times the corresponding abstract peak. Every path rises by at most $C\ell^2/J$ above its warmer endpoint, from the elementary constant-source difference equation, including the free-ended dummy case. Both intended grid peaks therefore equal their respective abstract peaks times $(2\ell^2/J)(1+o(1))$ as $H\to\infty$.

Now put unit conductance on **every** remaining nearest-neighbor bond meeting the retained sites, including all missing-neighbor exterior bonds. The added matrix $E$ has absolute row sums at most 12. If $L_*$ is the intended path matrix and $u_*=L_*^{-1}\mathbf1$, the true solution satisfies
$$
 \|u-u_*\|_\infty\le12\|u_*\|_\infty\,\|u\|_\infty
$$
by the resolvent identity and positivity. Choose $H=\lfloor(\log_2\kappa)/4\rfloor$. Then $\|u_*\|_\infty=O(\ell^2H/\kappa)=o(1)$ on both sides. The extra losses and adjacencies cause only $o(1)$ relative error. All physical bonds now lie in $[1,\kappa]$, the shapes and exterior conductances agree, and the intrinsic distance is $\log(1+d)=O(1/\sqrt{\log\kappa})$. The ratio remains bounded away from one. This proves the asserted sharpness of the intrinsic constant.


## 8. Evidence, related work and scope

Run **python3 -B check.py** in this directory with Python 3.10 or newer. The accompanying **checks.txt** records the output. The script constructs each graph by actual lattice distance, solves both systems with exact fractions, checks the scalar moments $\mathbf1^{\mathsf T}L^j\mathbf1$ for $0\le j<2n$ and tests (4) and the first inequality of (5) at all distinct Green values and an extra intermediate threshold. The moment comparison suffices because each projected resolvent is rational of denominator degree at most $n$, and matching its first $2n$ coefficients at infinity forces a zero numerator in the difference. Since $b=L\mathbf1$, the measured flux is determined by the same resolvent.

An additional geometric check walks seven routed paths with all four slots occupied at two sites, checking every step for equal lengths and disjoint interiors.

The temperature test covers four sizes, three contrast settings and both unit and slightly perturbed exterior bonds, a total of 24 pairs. For the 12 perturbed pairs it also verifies full rank of the two Krylov matrices modulo 1,000,003. Nonzero rank determinants in the finite field imply nonzero rational determinants. The exact comparisons concern finite lattices. They do not certify the continuum estimates or the asymptotic law. The small constants in (8) and in these examples leave practical detectability unresolved.

### Relation to earlier results

- J. Hermon and Y. Peres, [On sensitivity of mixing times and cutoff](https://arxiv.org/abs/1610.04357), Theorem 3(a) and Section 4.2, use biased binary-tree walks and selectively attached delays. Section 7 adapts this mechanism to peak temperatures on a grounded cubic grid.
- H. Vogt, [L-infinity estimates for the torsion function and growth of semigroups satisfying Gaussian bounds](https://arxiv.org/abs/1611.03676), derives semigroup bounds and estimates the Euclidean torsion maximum in terms of the bottom of the spectrum.
- L. Shou, W. Wang and S. Zhang, [Landscape approximation of the ground state eigenvalue for graphs and random hopping models](https://arxiv.org/abs/2212.07589), Theorem 4, bound the landscape product $\lambda_1 M$ for graphs satisfying volume and semigroup assumptions. Together with energy comparison such bounds can already control ratios by a fixed constant. This comparison alone gives no rate at which peak ratios approach one as the coefficients approach each other.
- Z.-Q. Chen, Z. Qian, Y. Hu and W. Zheng, [Stability and Approximations of Symmetric Diffusion Semigroups and Kernels](https://doi.org/10.1006/jfan.1997.3147), study stability of whole-space diffusion kernels and semigroups under perturbations of measurable elliptic coefficients. The quantity here is the scalar maximum of the stationary, uniformly forced, cooled solution.
- The companion research draft *The degree threshold for hidden heat* provides the six-cycle conjugacy and generic visibility method used in Section 5. Its worst-case abstract networks are unrestricted by lattice geometry.

The contribution proposed for review is the size-independent **linear relative modulus**, especially the estimate at a maximum in (4), its use with rough Dirichlet boundaries and partially cooled boxes, and the exact-data lower construction inside an induced cubic lattice. These proofs build on classical Sobolev, Green function, perturbation and energy methods. A selective literature search does not establish historical novelty.

A physical surface that is missing conducting neighbors and has no exterior cooling there corresponds to a different energy. In particular an arbitrary subset with insulated holes and scarce sinks is outside the stated grounded-set theorem. No claim is made here for arbitrary embedded wires, contact nonlinearities, uncertain geometry or transient maximum-temperature estimates. The [continuum addendum](continuum.md) establishes sharpness of the intrinsic ellipticity factor even for a pointwise increase of smooth scalar conductivity localized near the center of a fixed solid cube. This high-contrast result imposes no data equality.

