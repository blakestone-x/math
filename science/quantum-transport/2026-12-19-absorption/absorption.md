---
title: "Where the missing current goes"
subtitle: "Reciprocal cold absorption, identical transmissions and opposite power verdicts"
date: "19 December 2026"
geometry: margin=0.86in
fontsize: 11pt
---

**Proposed computer-assisted results.** Two eight-mode devices have the same six complex transmissions between their four visible ports at every energy. Their full scattering determinants also agree. In one device the untransmitted fraction is reflected. In the other it reaches auxiliary modes of the cold reservoir. The first beats the best direct elastic engine and the second loses, even against a direct engine scaled to exactly its own heat input. In this example observing only the principal cold contact overstates power by more than 0.02342.

A different, frequency-selective absorption law gives a positive result. A three-resonance gate with more than 4.7% missing power over a specified band still beats the direct maximum by **over 2.06% net** throughout a simultaneous error box. A two-resonance version retains over 0.51%. These results describe calibrated, static scattering models. No experimental result or guarantee for general dissipation is claimed.

## 1. The common cold reservoir

Take $k_B=h=1$, the full energy line and the [matched heat benchmark](../2026-12-19-matched-heat/matched.md). The hot terminal has one mode, $T_H=2$, $\mu_H=0$. The cold terminal has a visible mode $C$ and four auxiliary modes $D_1,\ldots,D_4$, all at $T_C=1$ and $\mu_C=v>0$. These five modes connect to the same thermal and electrical reservoir. Two more one-mode terminals $A,B$ are floating Fermi probes. The four visible ports are $H,A,B,C$. Every auxiliary input emits its equilibrium Fermi occupation. A carrier entering that reservoir can exchange energy and particles there.

Write $x=E-2v$, $f_i=(1+\exp(a_i+b_i x))^{-1}$ with $a_i=(2v-\mu_i)/T_i$ and $b_i=1/T_i$. For each port define outgoing particle and energy currents by
$$
 (I_i,J_i)=\sum_j\int_{\mathbb R}(1,E)t_{ij}(f_i-f_j)\,dE
       +\left(0,\sum_j K_{ij}(T_i-T_j)\right).
$$
Here $t_{ij}$ is the squared magnitude of a reciprocal scattering amplitude or its stationary mean, and $K_{ij}$ is a nonnegative symmetric conductance. Thermal links occur only on $HB,AB,AC$. Require $I_A=I_B=J_A=J_B=0$ and put $Q_i=J_i-\mu_i I_i$. At balance
$$
 \begin{aligned}
 P&=v I_H=-v\left(I_C+\sum_k I_{D_k}\right),\\
 Q&=Q_H=J_H,\\
 Q_C+\sum_k Q_{D_k}&=P-Q.
 \end{aligned}                                                     \tag{1}
$$
Thus the power counts electrical draw as well as supply on every cold port. Reservoir entropy production is $Q/2-P\ge0$. This also follows directly from the Fermi monotonicity inequality on each pair and the sign of each passive thermal current. There is no independent voltage or temperature source in the absorbing channels.

The direct comparator can use all five cold modes. With one hot mode, the total probability of transfer to those modes is at most one, and they present identical occupations. The maximizing transmission at any fixed $v$ is therefore the same step $E>2v$ as for one cold mode. At its best voltage the direct maximum and heat are
$$
 .31634670<P_*<.31634672,\qquad
 1.52092505<Q_*<1.52092508 .
$$
We use $Q_*$ as a cap. This comparison permits additional cold channels on both sides. The two extra floating reservoirs and rational filters are resources of the proposed engine. Results assuming one external cold mode cannot automatically be applied to this larger system.

### An exact reduction for measuring loss

Group all cold modes into one terminal. For each $i\in\{H,A,B\}$ the effective transmission to that terminal equals
$$
 t^{\rm eff}_{iC}=1-\sum_{j\in\{H,A,B\}} t_{ij}.
$$
The sum includes the reflection $t_{ii}$. This identity uses unitarity and the common cold occupation. It holds also after averaging probabilities. Consequently the three transmissions among $H,A,B$ and the three corresponding reflections suffice to compute all electronic balances in this model. Discarding the reflections can change the answer even with exact complex data on all six visible transmissions.

## 2. Passive realization

The [input file](data.json) specifies each gate by $g>0$ and pole triples $(c,\pm b,\gamma)$ with $b>0$. The sign chooses a branch, $+$ or $-$. Use the tabulated decimals as exact values. They come from rounded pole coordinates of [loss row 0](../2026-12-19-loss/loss.md) and the [two-pole pair](../2026-12-19-two-poles/paper.md). The present checker starts directly at these coordinates. For each resonance put
$$
 R(x)=\frac{x-c+i(\gamma-b)}{x-c+i(\gamma+b)},\qquad
 1-|R(x)|^2=\frac{4b\gamma}{(x-c)^2+(b+\gamma)^2}.                  \tag{2}
$$
The parameter $b$ describes external coupling and $\gamma\ge0$ the added absorbing half-width. A common $\gamma$ amounts to evaluation of the lossless branches at $x+i\gamma$. Form
$$
 u=e^{i\phi_+}\frac{1+ig}{\sqrt{1+g^2}}\prod_+R,\qquad
 w=e^{i\phi_-}\frac{1-ig}{\sqrt{1+g^2}}\prod_-R .
$$
With $X$ the row swap and $O(\theta)$ the plane rotation with first column $(\cos\theta,\sin\theta)^\top$, the visible forward transfer from $H,A$ to $B,C$ is
$$
 \sqrt{s}\,U,\qquad
 U=X O(\theta_2)\operatorname{diag}(u,w) O(\theta_1)^\top .
$$
Here $1-s$ is an additional flat loss fraction. Use the transpose for return. The visible absorptive four-port has zero entries within either pair $H,A$ or $B,C$, including its diagonal.

### Four auxiliary modes suffice and are necessary

For either branch write its complete scalar response, including $\sqrt{s}$, as $n/d$, taking $d$ monic and retaining the denominator of every factor. With $p^\#(x)=\overline{p(\bar x)}$, choose a polynomial $k$ such that
$$
 kk^\#=dd^\#-nn^\#.
$$
The polynomial on the right is nonnegative on the real line by (2). A factor follows by splitting conjugate roots and halving any even real multiplicities, with degree at most $\deg d$. The zero polynomial allows $k=0$. The forward two-channel completion
$$
 W=\frac1d\begin{pmatrix}n&-k^\#\\ k&n^\#\end{pmatrix}
$$
is unitary on the real axis, with determinant $d^\#/d$. Use one auxiliary input and one auxiliary output for each branch. Place the two $W$ blocks in parallel and extend the outer mixers by the identity on the auxiliary channels. This gives a four-by-four transfer $V$ between $(H,A,D_1,D_2)$ and $(B,C,D_3,D_4)$. The full matrix
$$
 S_{\rm abs}=\begin{pmatrix}0&V^\top\\V&0\end{pmatrix}
$$
is symmetric and unitary on the real line. It is rational, analytic and contractive in the upper half-plane by its lower poles, finite limit at infinity and the scalar maximum principle on matrix elements between unit vectors. Each distinct pole $c-i(b+\gamma)$ contributes two determinant poles. In every absorbing case here each branch has strictly subunit magnitude at finite real energies. The visible block $S_v$ therefore has $I-S_v^*S_v$ of rank four. In any unitary completion this is the Gram matrix of the additional outputs on visible inputs. At least four auxiliary modes are necessary for this visible amplitude law.

### The determinant cost is forced by transmissions alone

For each fixed event there is also a sharp lower bound on the determinant degree, even allowing arbitrary reflections and arbitrarily many auxiliary modes. Fix the six complex off-diagonal functions of the visible ports and consider any rational inner reciprocal completion. The minor with rows $H,B$ and columns $A,C$ is $-S_{HC}S_{BA}$ since $S_{HA}=S_{BC}=0$. At each of the $n$ specified poles both factors have nonzero simple residues. Indeed the pole centers are distinct even after the allowed drifts, the other branch is regular there, no same-branch factor cancels the pole and the mixing coefficients are nonzero. Thus this minor has a double pole there. By Jacobi's complementary minor identity it equals, up to sign, $\det S$ times a complementary minor of $S^{-1}$. The latter is analytic at the pole because $S^{-1}(z)=S(\bar z)^*$ by the rational unitary identity. Hence the determinant has degree at least $2n$. The construction attains this bound. It depends on complex transmissions over the full spectrum. A [separate finite test](order.md) gives the same lower bounds from four power readings at each of 10 or 15 specified frequencies near the nominal targets.

### Effective probabilities

In order $HB,HC,AB,AC,BC,HA$, write $a=s|U_{11}|^2$ and $d_1=s|U_{12}|^2$. Section 1 gives the effective probabilities
$$
 (a,1-a,d_1,1-d_1,1-a-d_1,0).                                      \tag{3}
$$
In particular the last active term accounts for the cold bath seen by $B$, even though the visible $B,C$ transmission vanishes. This explains why a model that attenuates every visible path and returns the rest to the sender can fail.

## 3. Equal transmissions with opposite verdicts

Use rows 2 and 3 with $v=1.538$, $s=.995$, $K_{HB}=K_{AB}=K_{AC}=.025$, no parameter deviations, $\phi_\pm=0$, $\theta_i=\pi/4$ and $\gamma=0$ on all three poles. Thus $u,w$ are lossless. At these mixers
$$
 U=\begin{pmatrix}M&N\\N&M\end{pmatrix},\qquad M=(u-w)/2,\quad N=(u+w)/2 .
$$
Row 2 uses $S_{\rm abs}$. For row 3 write $p=1-s$, $Z=\operatorname{diag}(1,-1)$, and on the four visible modes take
$$
 S_{\rm ref}=\begin{pmatrix}
 \sqrt p Z&\sqrt s U^\top\\
 \sqrt s U&-\sqrt p U Z U^\top
 \end{pmatrix}.                                                     \tag{4}
$$
Pad with four idle reflected cold modes. This is the unitary congruence by $I\oplus U$ of the constant symmetric matrix obtained by setting $U=I$ in (4). It is causal and reciprocal. Since $UZU^\top=-uw Z$, the two diagonal blocks contribute only reflection.

Thus all six off-diagonal visible amplitudes agree identically in both networks. Both full determinants are $(uw)^2$, since the constant matrix in (4) has determinant one, $\det U=-uw$ and the two constant branch phases cancel. In particular even the trace of the full Wigner–Smith delay agrees. The reflected law has effective probabilities $(a,s-a,d_1,s-d_1,0,0)$. A reflection probability of .005 at each port is the observable distinction.

The [interval checker](verify.py) gives the following strict enclosures at the balanced solutions in the specified boxes. No external costs are applied in this comparison.

| Row | Disposition | Power | Hot heat |
|---:|:---|---:|---:|
| 2 | Cold absorption | .3149945 to .3149948 | 1.5176184 to 1.5176190 |
| 3 | Reflection | .3387103 to .3387105 | 1.4821158 to 1.4821162 |

Row 3 wins even against unrestricted direct power. Row 2 loses to the direct step operated at the benchmark voltage with all its transmission probabilities multiplied by $Q/Q_*$. This delivers exactly the heat of row 2 and power above .3156.

For a separate accounting check, let $I_D,Q_D$ denote sums over the four auxiliary modes. For row 2 every visible incident mode has total probability $p$ to enter the auxiliary modes. Reciprocity, $\int(f_C-f_i)=v-\mu_i$ and the first energy moment of a Fermi difference give
$$
 \begin{aligned}
 v I_D&=p v(3v-\mu_A-\mu_B),\\
 Q_D&=p\sum_{i=H,A,B,C}\left[\frac{\pi^2}{6}(1-T_i^2)
                                  -\frac{(\mu_i-v)^2}{2}\right].
 \end{aligned}
$$
For instance the energy identity follows by subtracting the zero-temperature steps at the respective chemical potentials. Each finite-temperature excess first moment is $\pi^2 T_i^2/6$. The debit $v I_D$ lies between .023429 and .023430 by the certified state box. A reading of the main cold contact alone, $-v I_C=P+v I_D$, would lie between .338423 and .338426, reversing the decision. An [independent check](hidden.py) gives $-.06115829<Q_D<-.06115787$ and $-1.14146663<Q_C<-1.14146531$ using the temperature and potential bounds in the same box. It brackets $\pi$ by the alternating arctangent series in Machin's formula. The [full-matrix numerical replay](replay.txt) agrees.

A [companion analysis](crossover.md) connects these cases continuously while preserving all six visible transmissions and the full determinant. It locates two distinct crossover fractions for the fixed and actual heat comparisons.

## 4. A positive result with absorbing resonances

In rows 0 and 1 allow the following deviations simultaneously, independently on every applicable component.

* Shift each center and each external half-width by at most $\rho b$ using the nominal $b$. Use the indicated range of $\gamma$ independently at every pole. The internal damping carries absolute energy units. Also allow a flat loss $0\le1-s\le.00003$.
* The static phase offset per branch is at most $\rho$ radians, each mixer offset from $\pi/4$ at most .005 radians. All other fabrication and load parameters are fixed. Conditional on these and the static phase offsets, the additional phase noise is centered with root mean square at most .005 radians per branch. The two noise terms may be correlated. Each event is an elastic scattering law with constant parameters across energy. Average probabilities over a stationary ensemble.
* Take independent thermal conductances in $[0,.05]$ on $HB,AB,AC$. Report $P_{\rm net}=(1-\ell)P-C_0$, $Q_{\rm total}=Q+L$ for $0\le\ell\le.001$, $0\le C_0\le.0001$, $0\le L\le.0004$. These external costs do not change the operating point.

| Row | Poles | $v$ | $\rho$ | $\gamma$ | Net power above | Heat below | Gain above |
|---:|---:|---:|---:|:---|---:|---:|---:|
| 0 | 3 | 1.538 | .0025 | .008 to .012 | .32287 | 1.52041 | 2.06% |
| 1 | 2 | 1.467 | .0020 | .003 to .005 | .31798 | 1.51688 | 0.51% |

For every admitted choice the balanced state exists and is unique in its specified box. Both floating temperatures lie strictly between 1 and 2. There is no global uniqueness assertion. All spectra and conductances are fixed during equilibration. The pole counts are distinct locations, doubled for determinant multiplicity in each event. These budgets are separate from the [suppression model](../2026-12-19-loss/loss.md). Additional unspecified routes, sidebands and probe-dependent scattering are excluded.

## 5. Certificate of the perturbation bounds

For a nominal pole on a cell let $d=x-c$, $n\le |d|\le f$, $D=d+i(\gamma+b)$, $r=\rho b$ and $\alpha$ the radius of the interval for $\gamma$. The three amplitude derivatives in $c,b,\gamma$ are
$$
 \frac{-2ib}{D^2},\qquad \frac{-2i(d+i\gamma)}{D^2},\qquad
 \frac{-2b}{D^2}.
$$
Write $L$ for their linear combination with the perturbations. The exact change of (2)'s amplitude is $L/(1+\Delta D/D)$. Put
$$
 t=\sqrt{\frac{r^2+(r+\alpha)^2}{n^2+(\gamma+b)^2}},\qquad
 B_j=\frac{2\sqrt{(b\alpha+\gamma r)^2+r^2(b+f)^2}}
          {(n^2+(\gamma+b)^2)(1-t)}.
$$
The checker verifies $t<1$. Separating the real and imaginary numerator parts bounds the change by $B_j$ and the remainder beyond $L$ by $t B_j$.

Within each branch let $B_\pm$ be the sum of its $B_j$ and $E_\pm$ the sum of its $t_jB_j$ plus all unordered products $B_iB_j$ within the branch. These bound the change and first-order remainder respectively by telescoping products of factors of modulus at most one. Write
$$
 B=(B_++B_-)/2+\rho,\qquad
 R=(E_++E_-)/2+\rho(B_++B_-+\rho)/2 .
$$
These bound the change and first-order remainder of $M,N$ including deterministic phase drift, by $|e^{it}-1-it|\le t^2/2$. The common phase drops from probabilities. For the half-difference of phase errors the two amplitude derivatives are $iN,iM$. The two ideal-mixer powers therefore have full deviation at most $2B+B^2$ and remainder at most $2R+B^2$.

### Phase noise, mixers and loss to the bath

The second derivative of either ideal-mixer power in the half-phase is bounded by 2. Since the half-difference of noise has mean zero and root mean square at most $\sigma=.005$, its mean power correction costs at most $\sigma^2$. Denote mixer offsets by $e_1,e_2$ and their bound by $m$. Direct multiplication gives
$$
 \begin{aligned}
 U_{11}&=\cos(e_1+e_2)M+\sin(e_2-e_1)N,\\
 U_{12}&=\cos(e_2-e_1)N+\sin(e_1+e_2)M .
 \end{aligned}
$$
Let $\delta$ bound $\big||u|^2-|w|^2\big|/2$ for the perturbed branches. It suffices to take half the greater of the two branch sums of the upper bounds for (2)'s power deficit. For each numerator use $4(b+r)(\gamma+\alpha)$ and for each denominator use $\max(0,n-r)^2+(b+\gamma-r-\alpha)^2$. Since $|2\operatorname{Re}(M^*N)|\le\delta$, the mixer adds at most $4m^2+2m\delta$ to either probability bound. Indeed the signed change from the squared coefficients lies between $-4m^2$ and $4m^2$.

For $BC$ the ideal-mixer power is $1-(|u|^2+|w|^2)/2$ before flat loss. Its full deviation is at most $B_++B_-$, and its remainder at most $E_++E_-+(B_+^2+B_-^2)/2$. There is no dependence on phase. Changing the output mixer changes the two weights from one half by at most $m$, adding at most $2m\delta$. Finally the optional flat loss adds at most .00003 on each of the five active effective pairs. Row 2 instead includes its fixed flat loss exactly from the start. Row 3 uses the exact reflected law.

## 6. State and integration checks

The [certificate](verify.py) uses the adjusted-row proof of the [three-resonance analysis](../2026-12-19-three-poles/paper.md). Here are the details for applying it to the new integrands.

Write $y=(-a_A,-b_A,-a_B,-b_B)$ and $F_i=(I_i,J_i-2v I_i)$. Stack $F_A,F_B$ to form $F$. At the center of the archived box with radii $h_j$, the first four rows use $Y_{1:4}F$, the last two $P+Y_5F,Q+Y_6F$. The first block gives the fixed point map $y\mapsto y-Y_{1:4}F$. The last two expressions agree with the desired outputs at a zero. Each row uses an affine coefficient $p_{ij}$ on every electronic pair, given by the difference of its two terminal coefficients. We use $(v,0)$ for hot power and $(2v,1)$ for hot heat in the shifted moments.

For the center value, the checker integrates each signed linear sensitivity over all energies and pairs before multiplying its absolute value by the parameter bound. These signed moments use the exact rational derivatives in Section 5. For the remainder multiply the cell bound by the integral of $|p_{ij}(f_i-f_j)|$. The cuts include every real zero of the affine coefficient and every isolated occupation crossing. For derivative columns use weights $p_{ij}x^k f_i(1-f_i)$ with sign from incidence and $k=0,1$. The zero of $x$ is also a cut. These weights have fixed sign on each cell. The derivative bound uses the full probability deviation rather than a signed expansion.

For the probe state variation within the box, at a cell with $|x|\le X$ let $z=h_{2i-1}+X h_{2i}$ for probe $i=1,2$. The checker verifies $z<1$. By the unit logarithmic derivative bound for the logistic density, its additional relative variation is at most
$$
 e^z-1\le \frac{z}{1-z/2},\qquad
 \int_0^1(e^{tz}-1)\,dt\le\frac{z/2}{1-z/3}
$$
for the full derivative and its mean on a segment from the center. Both inequalities follow from the exponential series. These variations multiply the sum of the nominal absolute moment and its error. On a thermal edge use the derivative $T_i^2$ with respect to $-b_i$. If $T_0$ is the center temperature and $T_m$ its box maximum, the full and segment-average upper bounds are $T_m^2$ and $T_m T_0$. With conductance midpoint $K$ and radius $d_K$, subtract $K T_0^2$ from $(K+d_K)$ times those upper bounds to bound deviations in both directions, by convexity and monotonicity.

The sum of center and segment allowances in every fixed point component is below .95 times its radius. The full derivative has weighted maximum norm below .30. This proves existence and uniqueness in the box by contraction, with invertibility of $Y_{1:4}$ following from the derivative bound. For the final two rows use the segment bounds at that zero. The symmetric part of the raw probe Jacobian exceeds $.10 I$ on the box by the signed-corner Schur tests of the earlier checker. For a quadratic form the worst error matrix is obtained by the coordinate signs of its argument, so eight sign choices suffice. Local exponential stability follows for a smooth instantaneous law $C(y)\dot y=-F(y)$ with symmetric positive definite storage matrix $C(y)$. This excludes delays and arbitrary storage laws.

### Validated integration

Use $[-64,64]$ with the inherited tail allowance $2\cdot10^{-9}$ for each monomial moment. Indeed $|a_i|<2$, $b_i\ge1/2$ throughout. On each tail the occupation differences and densities are bounded by $e^{2-|x|/2}$. Integrating $x^2$ times this bound over both tails gives less than the allowance. The tail error is charged directly for the unknown perturbed law, so no tail derivative in a pole parameter is required.

On a panel with center $c_0$ and half-length $l$, put $R_0=5l$. Require $R_0\le1$ and
$$
 2R_0\le |c_0-c+i(b+\gamma)|
$$
for every central pole. The analytic extensions of probabilities use the conjugate-reflected factors for complex conjugates. On this disk each factor and its conjugate reflection have modulus at most 5, since $R(x)=1-2ib/D$. Each pole derivative is bounded by $12/b<34$, using $|D|\ge b/2$ and differentiating this last form. Each branch has at most two factors. Thus $|M|,|N|\le25$, and their derivatives are bounded by 170. Products with conjugate reflections give analytic power and derivative channels. Each Fermi factor and complement has modulus at most one since the logit has imaginary part bounded by one. With $|x|\le65$, a common bound $10^8$ covers powers times moments of degree at most two and sensitivities times moments of degree at most one.

The positive [28-node rule](../2026-12-19-three-poles/integrate.py) checks rational moments through degree 27. Cauchy's coefficient bound gives error per unit length at most $2\cdot10^8(5/4)5^{-28}<5\cdot10^{-11}$. The real-node powers and derivatives are computed by integer complex products with a common denominator. Differentiating the numerator and denominator factors together uses $\partial R/R$ with nonzero numerator on the real axis. Each primary power or derivative is floored once on the $10^{36}$ grid and linear combinations of two such floors cost at most two grid units. The inherited Fermi error is at most $2\cdot10^4$ grid units. The power and derivative channels on the real line are below $2\cdot10^4$ in magnitude by the same disk bounds. Consequently each product before the monomial has error below $2\cdot10^9$ grid units. Multiplying by at most $64^2$, summing with 28 floored weights of total exact mass two, and taking a final panel floor adds less than $10^{-18}$ per unit length plus $10^{-36}$ per panel. The checker allows $10^{-10}$ per unit length plus $10^{-21}$ per cell, with fewer than $10^5$ panels. The remaining inequalities use rational arithmetic with outward rounding of selected upper bounds. Printed decimals are diagnostic.

## 7. Experimental distinctions

**One reflection reading distinguishes the exact pair.** In rows 2 and 3 the power fraction $|S_{HH}|^2$ is identically zero and .005 respectively. With absolute fraction error at most .001, any nonnegative normalized frequency average of reflected power distinguishes them at threshold .0025. This statement requires the two specified candidates. In a general device a small reflection alone does not identify a termination, the hidden occupation or the power.

For rows 0 and 1, drive one visible port and measure the missing fraction $1-\sum_{j\in\{H,A,B,C\}}|S_{ji}|^2$, including reflection. Its value for each incident mode is a mixture of the two branch deficits with weights within .005 of one half, plus the effect of flat loss. A branch deficit is one minus the product of the survivals from (2). Bounding each numerator and denominator separately on a band and the parameter box gives these simultaneous predictions.

| Row | Band in $x$ | Missing fraction | Upper bound on $-7.3\le x\le-7.1$ |
|---:|:---|:---|---:|
| 0 | .70 to .80 | .047 to .077 | .00123 |
| 1 | .95 to 1.05 | .0075 to .0132 | .00043 |

Any normalized nonnegative frequency weight supported in the chosen band preserves its bounds. Under the illustrative complex-envelope map $5\,\mathrm{GHz}+100\,\mathrm{MHz}\,x$, the row 0 peak check uses 5.070–5.080 GHz and the remote check 4.270–4.290 GHz. With absolute uncertainty .001 in the missing fraction, a row 0 reading below .046 in the first band or above .00223 in the remote band excludes the model. Calibration must refer all powers to the same incident power. Average squared magnitudes over any ensemble. These synthetic RF predictions do not specify a full real-frequency circuit or demonstrate electronic heat conversion. The fixed-width loss law, cold termination, probe balances and electrical accounting would need independent physical checks.

## 8. Reproduction

Run **python3 -B verify.py** with assertions enabled for [all four certificates](verify.txt). Run **python3 -B hidden.py** for the [additional heat brackets](hidden.txt) and **python3 -B order.py** for the [finite order tests](order.txt). The main standard-library script needs the sibling three-pole and matched-heat directories or the environment variable **TRANSPORT_ROOT** pointing to their parent. For a separate numerical diagnostic use **OPENBLAS_NUM_THREADS=1 python3 -B replay.py** with NumPy and SciPy. It builds the eight-mode matrices from scalar spectral factors, integrates the ungrouped currents in physical variables and checks selected perturbations on two quadratures. The diagnostic does not prove the interval claims. AI-assisted research for independent review.
