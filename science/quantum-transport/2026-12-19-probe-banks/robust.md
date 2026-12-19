---
title: "Net power and stability with independently disturbed probe banks"
date: "19 December 2026"
geometry: margin=0.93in
fontsize: 11pt
---

**Proposed computer-assisted result.** A reciprocal filter network
with twelve one-mode probes beats the best direct engine by over
$20.62\%$ net under up to $2\%$ transmission suppression. The same
circuit at a different fixed bias and with tighter tolerances gives
over $24.07\%$. Both guarantees include simultaneous pole shifts,
phase errors, unequal mixers, extra paths, eighteen heat leaks and
external charges. A smaller six-probe design retains over $15.38\%$.

The [ideal bank construction](../2026-12-19-networks/banks.md)
balanced equal probes by symmetry. Here individual probes can reach
different temperatures and potentials. We certify all their balance
equations together and prove a local stability margin. The results
are conditional on the error model below. No physical devices were
measured.

# 1. Comparison and results

Use $k_B=h_{\rm Planck}=1$, $T_H=2$, $T_C=1$, $\mu_H=0$,
$\mu_C=v$, $x=E-2v$, $E\in\mathbb R$ and $F(z)=(1+e^z)^{-1}$.
Each external lead and each of the $2m$ probes has one mode.
The occupations are $f_H=F(v+x/2)$, $f_C=F(v+x)$ and
$f_i=F(a_i+b_i x)$ with $b_i>0$ at each probe. Then
$T_i=1/b_i$, $\mu_i=2v-a_i/b_i$. We write $t_{ij}$ for reciprocal
transmission and $K_{ij}$ for a passive thermal conductance. Define
$$
 \binom{N_i}{W_i}=
 \sum_{j\ne i}
 \left[
 \int_{\mathbb R}\binom{1}{x}t_{ij}(f_i-f_j)\,dx
 +\binom{0}{K_{ij}(T_i-T_j)}
 \right].
$$
Each probe obeys $N_i=W_i=0$. Gross power and hot heat are
$P=vN_H$, $Q=2vN_H+W_H$. Include external charges
$$
 \begin{aligned}
 P_{\rm net}&=(1-\ell)P-C_0, &
 0\le\ell&\le0.001, &0\le C_0&\le0.0001,\\
 Q_{\rm total}&=Q+L, &
 0\le L&\le0.0004 .
 \end{aligned}
$$
These are accounting charges at fixed bias. They do not change the
reservoir currents. The comparator is the ideal direct one-mode
maximum at its own heat cap, as in
[the matched-heat calculation](../2026-12-19-matched-heat/README.md).
At the unique $u>0$ solving $\log(1+e^{-u})=uF(u)$,
$$
 P_*=u\log(1+e^{-u})\simeq0.316346711370,\qquad
 Q_*=2P_*-3\operatorname{Li}_2(-e^{-u})\simeq1.520925068455.
$$

The following strict bounds hold for every simultaneous disturbance
allowed for the row. The gain is $100(P_{\rm net}/P_*-1)$.
The bias and filter settings stay fixed. Here $N$ denotes distinct
nominal poles and $D$ counts nominal determinant poles with
multiplicity. Independent drift can split repeated poles.

| Row | Probes | $N$ | $D$ | $v$ | $P_{\rm net}>$ | $Q_{\rm total}<$ | Gain above |
|:---|---:|---:|---:|---:|---:|---:|---:|
| P | 12 | 21 | 44 | 1.709 | 0.39250 | 1.51884 | 24.07% |
| W | 12 | 21 | 44 | 1.722 | 0.38159 | 1.51706 | 20.62% |
| M | 6 | 11 | 18 | 1.628 | 0.36501 | 1.51684 | 15.38% |

Each row has positive heat below $Q_*$. In particular P and W
exceed the [ideal two-probe ceiling](../2026-12-19-two-probe-refinement/README.md)
of $0.380$ at the same cap. The extra probes and filters are
additional resources. The comparison does not impose equal fabrication
costs, and the error budgets differ between designs.

For each allowed disturbance there is exactly one equilibrium in
the specified closed state box. The temperatures of all probes stay
strictly between 1 and 2. The symmetric part of the Jacobian of
the normalized probe currents in the coordinates specified in
Section 4 is greater than $0.01 I$ throughout the box. We give
the dynamical interpretation in Section 8. We make no claim of
global equilibrium uniqueness.

# 2. Nominal circuit

Split the probes into groups $A_1,\ldots,A_m$ and
$B_1,\ldots,B_m$. The inputs in [inputs.json](inputs.json)
use exact decimal numbers. The three filters $s,w,u$ come from
[the bank study](../2026-12-19-networks/banks.md). Each triple
$[p,z,g]$ specifies
$$
 A=g\prod_i(x-z_i),\qquad B=\prod_i(x-p_i),\qquad
 \tau=A^2/(A^2+B^2).
$$
The letter $\tau$ stands for the probability $s,w$ or $u$ according
to the filter. Let $\Delta$ be the spectral factor of $A^2+B^2$
with positive leading coefficient and all zeros below the real line.
Put $a_\tau=A/\Delta$, $b_\tau=B/\Delta$.
On the real line $|a_\tau|^2=\tau$. The blocks are
$$
 R_\tau=\begin{pmatrix}b_\tau&a_\tau\\-a_\tau&b_\tau\end{pmatrix},
 \qquad
 J_\tau=\begin{pmatrix}b_\tau&a_\tau\\a_\tau&-b_\tau\end{pmatrix}.
$$
Use the same nominal real orthogonal matrix $U$ in both groups,
with first column $h=(1,\ldots,1)^{\mathsf T}/\sqrt m$. The
first coordinates in the new bases are called the bright coordinates.
Each remaining coordinate is called dark. In these bases let $R$
act as $R_s$ on the bright $B$ coordinate and $C$, in that order.
Let $J$ swap $H,C$, act as $J_w$ on the bright pair in order $A,B$,
and act as a separate $J_u$ on each of the $m-1$ dark pairs.
The physical matrix is
$$
 S=V R J R^{\mathsf T} V^{\mathsf T},\qquad
 V=1\oplus U\oplus U\oplus 1
$$
in physical order $H,A_1,\ldots,A_m,B_1,\ldots,B_m,C$.
The matrix is symmetric and unitary on the real line and analytic
and contractive above it. This follows from unitarity of the blocks,
their finite limits at infinity and the maximum principle applied
between unit vectors. A reciprocal matched stage uses the transpose
on reverse transmission, so the two occurrences of $R_s$ use one
filter. The degrees $(d_s,d_w,d_u)$ are $(7,10,4)$ for P and W
and $(4,4,3)$ for M. The nominal count $D=2d_s+d_w+(m-1)d_u$
follows by multiplying scalar inner determinants. The pole disk test
in Section 9 gives $N=d_s+d_w+d_u$.

# 3. Simultaneous disturbances

| Row | $D_0$ | $\rho$ | $\psi$ | $\eta$ | $\epsilon$ | $K$ |
|:---|---:|---:|---:|---:|---:|---:|
| P | 0.002 | 0.0002 | 0.0005 | 0.002 | 0.0000005 | 0.0015 |
| W | 0.020 | 0.0005 | 0.0005 | 0.002 | 0.000005 | 0.010 |
| M | 0.020 | 0.0008 | 0.0008 | 0.003 | 0.000010 | 0.020 |

**Filters.** Implement each block with scalar all-pass eigenchannels
$E_\pm=b_\tau\pm i a_\tau$. These are eigenvalues of $R_\tau$ in the fixed circular basis.
Use $J_\tau=\operatorname{diag}(1,-1)R_\tau$ for the symmetric block.
Retain the same formulas for
$a_\tau,b_\tau$ from the half-difference divided by $i$ and the
half-sum, respectively. A scalar factor
$(x-c-i\gamma)/(x-c+i\gamma)$ may shift its center and half-width
independently by at most $\rho\gamma$ each, relative to its true
nominal values. Each entire eigenchannel also permits a phase offset
of magnitude at most $\psi$ radians. The $m-1$ dark copies may vary
independently. The forward and reverse instances of $R_s$ share the
same disturbed coefficients.

**Mixers.** Replace the two occurrences of $U$ in $V$ independently
by fixed real orthogonal $U_A,U_B$ with spectral-norm distance from
$U$ at most $\eta$. The corresponding transposes change with them.
The resulting reciprocal unitary gives probabilities $t^p_{ij}$.
The same proof allows an average of admissible probability responses,
with static mixers, for quasistatic phase or pole fluctuations.

**Suppression and extra paths.** For each unordered off-diagonal
pair permit
$$
 t_{ij}=(1-d_{ij})t^p_{ij}+e_{ij},\qquad
 0\le d_{ij}(x)\le D_0,\qquad |e_{ij}(x)|\le\epsilon .
$$
These errors may vary with energy and pair, subject to nonnegative
reciprocal probabilities and row sums at most one. Remaining
probability reflects. This current model contains physical
reciprocal unitary responses satisfying the inequalities and
stationary averages thereof. We need no assertion that all its
independent perturbations have such a realization. Suppression
describes lost transmission with return to input. Unmeasured energy
absorption at a separate reservoir is outside this model.

**Thermal leaks.** Allow $0\le K_{ij}\le K/m$ independently on
each $HB_i,A_iB_i,A_iC$. All others vanish. Bias, spectra and
conductances are fixed as probes equilibrate. External costs from
Section 1 apply in addition. No assumption of equal probe states
is imposed.

# 4. Balance and output certificates

Normalize currents and gross outputs by dividing by $c=1-D_0/2$.
Equivalently the normalized transmissions are
$(1+u_{ij})t^p_{ij}+v_{ij}$ where
$|u_{ij}|\le\alpha=(1-c)/c$ and $|v_{ij}|\le\epsilon/c$.
Each normalized leak lies in $[0,2k]$, $k=K/(2mc)$.
The reference response uses the exact nominal filters, zero
transmission errors and normalized leaks $k$ on all specified
links.

Use individual coordinates $y_i=(-a_i,-b_i)$ and let $G$ stack
the two normalized currents for every probe. In the box the negative
of each pair $y_i$ lies within the two component radii of its
group's center. The four values of `center` and `radius` use order
$A$ intercept and slope, then $B$ intercept and slope. Let $y_0$
denote the negative of the repeated center. There are $4m$ independent coordinates.

Consider a row of prices $p_i(x)=p_{i0}+xp_{i1}$. Its reward $Z$
is the price-weighted sum of normalized currents,
$$
 Z=\sum_{i<j}\left[
 \int(p_i-p_j)(f_i-f_j)t_{ij}/c\,dx+
 (p_{i1}-p_{j1})K_{ij}(T_i-T_j)/c
 \right].
$$
We test four representative rows of $Y G$, where $Y$ is a rational
approximate inverse of the reference Jacobian, and two output rows.
The rows are given exactly by the decimal matrices `yc`, `yd`, `yo`.
For row $j$ of the first two matrices write $a=Y_c[j,:]$ and
$b=Y_d[j,:]$. For a chosen index $i$ give the four prices
(intercept and slope at $A_i,B_i$) the coefficients $a+(m-1)b$.
Every other index receives $a-b$. The two lead prices vanish.
These are the four rows for index $i$. Repeating over $i$ defines $Y$.
They act separately on the common and zero-sum variations of the two
groups at the reference response. For the output rows use price $v$
or $2v+x$ at $H$, zero at $C$, and the corresponding row of $Y_o$
at every index. Thus at equilibrium the output rewards equal
$P/c,Q/c$. The prices reduce their first-order sensitivity to changes
of the probe states.

Let $Z^0$ be the reference reward. For the four balance rows set
$L$ to the coordinate row selecting that index and component.
For outputs let $L=0$. The checker bounds two quantities,
$$
 \begin{aligned}
 |Z(y_0)-Z^0(y_0)|&\le B,\\
 \sup_{y\text{ in box}}\sum_j
   |\partial_j Z(y)-L_j| R_j&\le A ,
 \end{aligned} \tag{1}
$$
where $R_j$ are individual coordinate radii. The representative
index is 1. The reference is permutation invariant, and the bounds
below are uniform over every choice of index even with arbitrary
allowed asymmetry. The code uses six labels $H,A_1,A_{\rm rest},
B_1,B_{\rm rest},C$. Within each class the reference derivative
for one coordinate is identical at all its copies, so summing before
taking absolute values gives the exact class contribution at the
reference center. Errors are charged separately with multiplicity.

For each probe row the [program](check.py) proves
$$
 |Z^0(y_0)|+B+A<R_j,\qquad A<R_j/2 .
$$
Thus $y\mapsto y-YG(y)$ sends the box into itself and contracts
in the radius-weighted sup norm. Its derivative bound also implies
$Y$ is nonsingular. Its unique fixed point in the box solves all
individual balances. For each output use the interval
$Z^0(y_0)\pm(B+A)$, multiply by $c$ and apply the external charges.
The [log](check.log) displays rounded diagnostics. Rational inequalities
verify all table entries.

# 5. Perturbations on an energy panel

Use the panels and certified nominal means from Section 9.
An overbar denotes the mean on the panel. All means in inequalities
are used with outward enclosures.

## Filter errors

For a pole $c_0-i\gamma$ put $t=|x-c_0|/\gamma$ and
$$
 q=\frac{\rho(1+t)}{1+t^2}
   +\frac{\rho^2}{(1+t^2)(1-1.415\rho)} .
$$
The scalar phase change per factor is at most $2q$. Indeed the
complex relative displacement $w$ of the denominator has
$|w|\le\sqrt2\rho/\sqrt{1+t^2}$. In $\log(1+w)$ the imaginary part
of the linear term costs at most the first fraction and the remainder
costs at most $|w|^2/(2(1-|w|))$. The numerator doubles this bound.
The code sums a panel upper bound for $q$ over all poles of a filter.
It uses the enclosing disks, the monotonicity of $(1+t)/(1+t^2)$
on either side of $\sqrt2-1$ and a global upper bound 1.208.
Thus with
$$
 X_\tau=\psi+\sum q,\qquad C_\tau=2X_\tau-\psi,
$$
the half-difference angle can change by at most $X_\tau$ and either
complex amplitude by at most $C_\tau$. The first bound counts each
pole in just one eigenchannel.

The probability is the squared sine of the half-difference angle.
It changes pointwise by at most $X_\tau$, and the mean of the
absolute change is at most
$$
 d_\tau=2\sqrt{\bar\tau(1-\bar\tau)}X_\tau+X_\tau^2
$$
by Taylor's theorem and Cauchy-Schwarz. The checker bounds
$1-\bar s$ using its separately integrated mean. For $a=s$ or
$1-s$ the mean absolute change of $aw$ is at most
$$
 d(aw)=2\sqrt{\overline{aw}\;\overline{(1-a)w}}X_s
 +\bar w X_s^2
 +2\sqrt{\overline{aw}\;\overline{a(1-w)}}X_w
 +\bar a X_w^2+X_sX_w .
$$
Expand the product to get each weighted first-order term and the
pointwise product of changes. For the $BC$ term $s(1-s)(1-w)$ use
$d_s+d_w/4$ since $s(1-s)$ is 1-Lipschitz on $[0,1]$ with maximum $1/4$.
The code computes $\overline{(1-s)w}$ by subtraction. A lower
bound for either product mean is obtained by subtracting four
panel mean tolerances from its upper estimate and clipping at zero.

## Physical entries

The squared bright-coordinate weights $h_{Ai}^2,h_{Bi}^2$ of the
actual mixers differ from $1/m$ by at most $r/m$, where
$r=2\sqrt m\eta+m\eta^2$. The same bound holds for any product of
two such real coordinates relative to $1/m$, since each coordinate
changes by at most $\eta$. Put $q_+=(1+r)/m$,
$q_\perp=1-(1-r)/m$.

The nominal lead terms for $HB_i,HC,A_iC,B_iC$ are respectively
$s/m,1-s,sw/m,s(1-s)(1-w)/m$. The $HA_i$ terms vanish.
The means of the absolute filter changes at fixed perturbed
mixers have respective bounds
$$
 q_+ d_s,\quad d_s,\quad q_+ d(sw),\quad q_+(d_s+d_w/4).
$$
For a bound on the total change before attenuation, add $r$ times
the nominal mean except on $HC$.

For probe pairs, let $t_{AA},t_{BB}$ denote the nominal off-diagonal
within-group probabilities, and $t_o,t_d$ the nominal $A_iB_j$
probabilities at different and equal indices. In each submatrix
the amplitude equals $b h h^{\mathsf T}+u_0(I-h h^{\mathsf T})$
with the following respective choices of $(b,u_0)$,
$$
 (b_w,b_u),\quad(-b_s^2 b_w,-b_u),\quad(b_s a_w,a_u).
$$
The off-diagonal amplitude is $(b-u_0)/m$. For the perturbed
submatrix write $D_A,D_B$ for the dark columns of the corresponding
mixers. Its dark contribution has form
$D_A\operatorname{diag}(u'_k)D_B^{\mathsf T}$ for a cross pair,
with equal mixers on both sides for a within-group pair.
The row norms of the dark submatrices are at most $\sqrt{q_\perp}$.
Consequently the root mean square of the amplitude change on the
panel is bounded by
$$
 \begin{aligned}
 L_{AA}&=r\sqrt{\bar t_{AA}}+q_+ C_w+q_\perp C_u,\\
 L_{BB}&=r\sqrt{\bar t_{BB}}+q_+(C_w+2C_s)+q_\perp C_u,\\
 L_{AB}&=r\sqrt{\bar t_o}+2\eta\sqrt{\bar u}
          +q_+(C_w+C_s)+q_\perp C_u .
 \end{aligned}
$$
Indeed first keep the nominal amplitudes and perturb the two
mixers. The part multiplying $b-u_0$ costs the first term. In
the cross block the part multiplying $u_0$ also changes through
$U_AU_B^{\mathsf T}-I$, of norm at most $2\eta$. For the within-group
blocks this term vanishes. Then perturb the bright amplitude by
telescoping products and the dark amplitudes by their largest
individual changes. This proof allows independent dark errors.
For each nominal probability $t$ the resulting bound on mean
absolute change is $2\sqrt{\bar t}L+L^2$, using $L_{AB}$ for
both $t_o,t_d$.

Write $E_{ij}$ for these pre-attenuation mean absolute changes
including mixer errors. For normalized transmissions the corresponding
bound is
$$
 B_{ij}=E_{ij}+\alpha(\bar t^0_{ij}+E_{ij})+\epsilon/c .
$$
The nominal $t^0$ here and below refers to the physical probability
before disturbances. All bounds also apply to stationary averages by
the triangle inequality.

# 6. Center reward with unequal probes

At the common center, same-group currents vanish even with different
mixers. This permits a stronger estimate than summing all absolute
entry errors. Let $M[t;i,j]$ denote the two moments of
$t(f_i-f_j)$ at the reference center. Write
$$
 \begin{aligned}
 M_A&=M[sw;A,C]+M[(1-s)w-u;A,B],\\
 M_B&=-M[s;H,B]+M[s(1-s)(1-w);B,C]-M[(1-s)w-u;A,B].
 \end{aligned}
$$
Here $A,B$ in occupations denote the two center states.
The identity $(1-s)w=m(t_d+(m-1)t_o)-(m-1)u$ follows by summing
squared amplitudes along one nominal row. Let $\Delta p_A$ be
the affine price at $A_1$ minus that at another $A$ probe, and
likewise for $B$. Identify an affine function with its two
coefficients. Varying only the mixers, the absolute change of the
integrated center reward is at most
$$
 \frac{r}{m}\left(
 |\Delta p_A\cdot M_A|+|\Delta p_B\cdot M_B|\right).
$$
Indeed, with $a=h_{Ai}^2$, the cross probability sum in row $A_i$
is $a(1-s)w+(1-a)u$. The other nontrivial exchange is $a sw$
with $C$. The corresponding $B_i$ cross sum has the same form
with $h_{Bi}^2$. In each group the changes of bright weights sum
to zero and are constant in energy. This gives the signed moment
formula. For the two output rows this mixer contribution vanishes.

Next perturb the filters at the new mixers. On a panel write
$\|p\|$ for the maximum absolute endpoint value of an affine price.
For lead edges use the four filter bounds of Section 5. For the
entire cross group use
$$
 \begin{aligned}
 &d((1-s)w)
 \left(\|p_A^{\rm avg}-p_B^{\rm avg}\|
       +\frac rm(\|\Delta p_A\|+\|\Delta p_B\|)\right)\\
 &\quad+d_u\left((m-1)\|p_A^{\rm rest}-p_B^{\rm rest}\|
       +q_\perp(\|\Delta p_A\|+\|\Delta p_B\|)\right).
 \end{aligned}
$$
Here the averages are over physical indices in each group.
The bright term follows by weighting the prices by the squared
bright coordinates. For a dark coordinate $k$ its cross probability
multiplies the price difference at the two rest classes plus
$|(D_A)_{1k}|^2\Delta p_A-|(D_B)_{1k}|^2\Delta p_B$.
This follows by summing over the opposite group using orthogonality.
Sum absolute values before applying the common upper bound $d_u$.
The row norms of the dark columns give the factor $q_\perp$.

Finally add the mean attenuation and extra-path error
$\alpha(\bar t^0_{ij}+E_{ij})+\epsilon/c$ on each edge.
Multiply each individual probability bound by $\|p_i-p_j\|$.
The displayed cross-group expression already contains its price.
Multiply by a panel bound on $|f_i-f_j|$ and by panel length,
then sum. For each leak add $k|p_{i1}-p_{j1}||T_i-T_j|$
at the center. Together with the signed mixer term and tails
this gives $B$ in (1).

For the occupation gap the checker uses the larger endpoint
difference in absolute value plus
$(b_i^2G_i+b_j^2G_j)(h-l)^2/8$ on $[l,h]$.
Here $G_i$ bounds the center logistic density $f_i(1-f_i)$ on
that panel by its maximum between the two endpoint occupations.
The expression follows by linear interpolation since
$|F''|\le F(1-F)$. Within a group the center gap is exactly zero.

# 7. Derivatives in the full state box

For a probe with component radii $(R_{i0},R_{i1})$ put
$H_i=R_{i0}+R_{i1}\max(|l|,|h|)$. On each integration panel
$H_i<1$. The logarithm of the logistic density has derivative of
magnitude at most one. Thus its absolute change is bounded by
$G_i H_i/(1-H_i)$ using $e^t\le1/(1-t)$ for $0\le t<1$.
A bound on the panel mean absolute change of the normalized
transmission times this density is
$$
 z_{ij,i}=G_i\left[B_{ij}
      +(\bar t^0_{ij}+B_{ij})H_i/(1-H_i)\right] .
$$
Use zero $z_{ij,i},H_i$ for a fixed external endpoint.
The reference Jacobian at the center is computed directly with
the three density moments of orders 0, 1 and 2. For each row the
checker starts $A$ of (1) with the weighted norm of this reference
derivative minus $L$, then adds, per pair and panel,
$$
 (h-l)\|p_i-p_j\|(H_i z_{ij,i}+H_j z_{ij,j}).
$$
The slope coordinate variable is $-b_i$ so $dT_i/d(-b_i)=T_i^2$.
For an incident leak the absolute change from its reference
derivative coefficient is bounded by
$$
 d_i=k\left(2/(b_i-R_{i1})^2-1/b_i^2\right)
$$
with $b_i$ evaluated at the center. Thus add
$|p_{i1}-p_{j1}|(R_{i1}d_i+R_{j1}d_j)$, taking zero at external
endpoints. Tails complete the bound. No projection onto a common
probe state is made for the disturbed derivative.

# 8. Stability

Write $J=G'(y)$, $J_0$ the reference derivative at the center.
For a vector of increments write $q_i(x)=u_i+xv_i$ at the probes,
zero at external endpoints. A change at endpoint $i$ of an edge
contributes to the Jacobian quadratic form through
$(q_i-q_j)q_i$. For probe pairs this is bounded in magnitude by
$3q_i^2/2+q_j^2/2$. For a lead pair use $q_i^2$.
Thus in a panel charge the square at $i$ with mean coefficient
$(3z_{ij,i}+z_{ij,j})/2$ for each incident probe pair and
$z_{ij,i}$ for a lead edge. At panel midpoint $s$ and half-width
$h'$ use
$$
 q_i(x)^2\le1.05(u_i+s v_i)^2+21(h' v_i)^2.
$$
This produces a two-by-two matrix for every probe, the same
within each group. In the slope entry also charge
$(5d_i+d_j)/2$ for its two leaks, where $j$ is the paired probe.
The code adds $10^{-8}I$ for tails. These uniform matrices
dominate the negative variation in the quadratic form throughout
the box.

The reference derivative is invariant under common permutations.
For clarity, let $D_{t,i}$ be the two-by-two density moment matrix
with entries $\int x^{r+s}t f_i(1-f_i)$, $r,s\in\{0,1\}$.
Let $L_i$ sum the incident lead matrices including their $1/m$
weights. The derivative restricted to common variations of the
indices has the following two-by-two blocks for source $i$ in
group $A$ or $B$, and opposite group $j$. Put $E_{11}$ equal to
the matrix with only the slope diagonal entry one.
$$
 \begin{aligned}
 J_{ii}&=L_i+D_{t_d,i}+(m-1)D_{t_o,i}+2k T_i^2 E_{11},\\
 J_{ji}&=-D_{t_d,i}-(m-1)D_{t_o,i}-k T_i^2 E_{11}.
 \end{aligned}
$$
On the subspace of zero-sum variations add $m D_{t_{ii},i}$ to
the first line, where $t_{ii}$ denotes an off-diagonal link
within the group, and replace $m-1$ by $-1$ in the second line.
Indeed a matrix with constant diagonal and constant off-diagonal
entries acts by its row sum on the constant vector and by the
difference of the two entries on the orthogonal complement.

Subtract the uniform corrections and $0.01I$ from both resulting
four-by-four matrices. The checker verifies positive interval
elimination pivots of their symmetric parts. Thus
$(J+J^{\mathsf T})/2>0.01I$ on the full physical box, including
asymmetric disturbances.

For dynamics $M(y)\dot y=-G(y)$ with smooth symmetric positive
definite capacity matrix $M$, this gives local exponential stability
of the certified equilibrium. At the root the linearization is
$-M^{-1}J$, similar to $-M^{-1/2}JM^{-1/2}$ whose symmetric part
is negative definite. Restoring the physical normalization
multiplies the currents by the positive constant $c$. No time scale
or convergence from outside the box follows without dynamical data.
The heat and net-power bounds themselves use only static balances.

# 9. Validated integration

The arithmetic in [integrate.py](integrate.py) adapts the positive
quadrature rule of the [ideal bank paper](../2026-12-19-networks/banks.md).
The new feature is direct integration of the interference terms
between the bright and dark amplitudes.

**Poles.** For every listed complex center $a+ib$, expand
$B+iA=\sum c_j(x-a-ib)^j$. With $r_0=10^{-23}$ the checker verifies
$$
 |c_1|r_0>\sum_{j\ne1}|c_j|r_0^j
$$
by lower and upper rational norm bounds. Rouché's theorem gives one
root in each disk. The counts equal the polynomial degrees. All
disks after reflection below the axis are disjoint with half-widths
above $0.01$. A root $a+ib$ with $b>0$ supplies a factor
$(x-a-ib)/(x-a+ib)$ to $E_+$, and a negative $b$ supplies the
corresponding factor using $|b|$ to $E_-$. Leading constants are
$(1\pm ig)/\sqrt{1+g^2}$. This follows by cancellation of the
lower-half-plane roots against $\Delta$.

**Rule and nodes.** Bisect $[-80,80]$ until every panel with
center $s$ and half-width $h'$ satisfies $r'=4h'\le1$ and
$$
 \sum_{a,b}\frac{r'}{\sqrt{(s-a)^2+b^2}}\le0.8 ,
$$
using the displayed disk centers and every pole of the three
different filters once. For this calculation temporarily take the
centers as exact. On the complex disk of radius $r'$ a factor or
its reflected conjugate has modulus at most $(1+t)/(1-t)$, where
$t$ is its summand. The product of such bounds over a subset is
at most $(1+\sum t)/(1-\sum t)\le9$, by multiplying two at a time.
Hence each primitive amplitude and its analytic reflected conjugate
are bounded by nine. An entry of the assembled scattering matrix
has modulus at most $9^3$ there. Indeed the two blocks are constant
unitary basis changes of scalar eigenchannels, so their operator
norms are bounded by nine, and there are three factors.
For a probability analytically continue the product of its amplitude
and the reflected conjugate. Its bound is $9^6$.

All logit imaginary parts have magnitude at most one. Thus $F$ and
$1-F$ each have modulus at most one on the disk. Every integrand,
including the two moments of currents, the three moments of density
and the bare transmission means, has a bound
$M=2\cdot81^2\cdot9^6$. The program verifies positivity and all
moments through degree 43 of its 44-node rational rule. The Cauchy
coefficient bound makes the Taylor remainder on the panel at most
$(4/3)M4^{-44}$. The exact and quadrature means each charge at
most this remainder, for an error below $10^{-15}$ in their
difference.

**Real-axis rounding.** Using the disk centers in place of exact
poles costs at most $4r_0/0.01$ per scalar factor on the real line
by the quotient formula. There are at most 24 locations and any
one block has operator error below $10^{-19}$. Telescoping the three
unitary factors costs at most $3\cdot10^{-19}$ in any amplitude.
Even with the factor $2\cdot80^2$, the resulting absolute integrand
error is below $10^{-14}$.

Numerical nodes use integer scale $S_0=10^{36}$. The two components
of each all-pass factor are computed directly by integer division.
Each is rounded with error below $1/S_0$. The leading constant uses
a downward integer square root and $g\le6$, giving component errors
at most $7/S_0$. A complex multiply adds Euclidean rounding error
below $2/S_0$. Induction over at most 24 unit factors gives error
below $200/S_0$ per scalar channel, by adding $5/S_0$ per step
while the approximate modulus is below $1.1$. Forming half-sums,
products of up to three coefficients, differences divided by $m$
and squared moduli costs below $10^4/S_0$ per probability by the
triangle inequality.

For the Fermi function, expand $\exp(|z|/128)$ through degree 35
before seven squarings. The argument is at most one, Taylor tail
below $2/36!<1/S_0$ and accumulated floor error below $72/S_0$
before squaring. Each squaring increases relative error to at most
twice the previous error plus $1/S_0$. The logistic reciprocal or
complement has absolute error below $2\cdot10^4/S_0$.
The endpoint calculations use an extra $10^{-25}$ for these errors.
The rule weights sum to two before scaling and are each floored to
the grid. Including all 44 floors, powers up to $80^2$ and the
transmission and Fermi errors gives less than $10^{-23}$ per unit
length. The final probability means and signed panel integrals
incur at most one further floor per value. Fewer than 50,000
panels occur. The proof uses $10^{-12}$ as absolute tolerance on a
transmission mean, and $2\cdot10^{-10}$ on any signed whole-line
moment including its tails.

**Tails.** In every state box the logit slopes are at least $1/2$
and intercept magnitudes below two. Fermi differences and logistic
densities are bounded by $e^{2-|x|/2}$. On $|x|>80$ the integral
of this bound times $(1+|x|)^2$ is
$2(2\cdot81^2+8\cdot81+16)e^{-38}<10^{-12}$.
For the center and derivative perturbations take both transmissions
in a difference bounded by two, at most 91 edges, price coefficients
below 100 in absolute difference, and component radii below $1/20$.
Even allowing two endpoints, each total tail costs less than $10^{-7}$
in (1). For the symmetric derivative estimate the same tail, with
at most 13 incident edges per port and
$(u+xv)^2\le(1+|x|)^2(u^2+v^2)$, costs less than $10^{-8}I$.

The code rounds individual bounds on nonnegative panel contributions
upward by exact rational ceilings before summation. All acceptance
tests use rational endpoints. The exact direct reference enclosure
in [heat_intervals.py](heat_intervals.py) is from the matched-heat
paper. The [separate simulation](simulate.py) solves the full
physical equations directly. It is a diagnostic only. See the
[bench note](bench.md) for the pole table and a two-output test.
