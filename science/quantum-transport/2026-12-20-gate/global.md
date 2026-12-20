# Global steady comparison at fixed heat

## 1. Global equilibrium certificates

Take case A in the [seven-band comparison](../2026-12-20-engine-cycle/comparison.md), including the stated full seventh width. Temperatures are 2 and 1. Let $t$ be **any real** common shift of the lead potentials $h_*,V$ in that proof. Write $h=h_*+t$ and $v=V+t$. The voltage is constant. Each of the four terminals has one channel. For the finite-orbit heat strip, the entire steady certificate also holds with $h_*$ replaced throughout by the rounded reference $-0.849815384814427$, including the voltage factor. Thus the two settings can be compared at exactly the same voltage as the finite-orbit test. The asymptotic result of Section 6 uses the true crossing.

**Proposed computer-assisted theorem.** Section 6 proves that both the linear and square-root advantages near onset extend to every attracting equilibrium at fixed exact heat, with arbitrary common gate shift. We first treat a heat interval farther from onset. For every specified heat
$$
 1.2376682201\cdot10^{-6}\le Q\le1.2376682239\cdot10^{-6}
$$
there are exactly two nonnegative-power equilibrium solutions, counting all shifts and all positive probe temperatures. Their enclosures are

| Stability | Shift | Power in units of $10^{-7}$ |
|---|---:|---:|
| Unstable | $(-0.120339,-0.1203385)$ | $(1.966111,1.966114)$ |
| Attracting | $(0.0846645,0.0846649)$ | $(1.625806,1.625809)$ |

Each solution is isolated in the five state and shift variables for fixed heat. The means of the [certified cycle](cycle.md) at $t=-0.12$ fall in this heat interval, with power about 20.9% above the attracting equilibrium and slightly below the unstable one. The comparison uses equality of heat with no time sharing. A different gate with less heat can have higher stable power.

## 2. Reduction by conservation

Let $x,p,a,y$ be the four centers of the [six-band proof](../2026-12-20-engine-cycle/engine.md) and $d$ the seventh center. Use the following particle currents, each integrated positively in the stated direction.

| Symbol | Direction | Center | Full width |
|---|---|---|---|
| $U$ | $A\to B$ | $x$ | $w_x=w_1$ |
| $L$ | $A\to B$ | $p$ | $w_p=w_2$ |
| $W$ | $A\to C$ | $a$ | $w_a$ |
| $Y$ | $B\to C$ | $y$ | $w_y$ |
| $X$ | $H\to B$ | $x$, two flanks | $w_H$ in total |
| $D$ | $H\to C$ | $d$ | $w_D$ |

For a current $Z$ let $e_Z$ be its first moment centered at the tabulated center. The elementary bound is the width times the maximum distance from the center. For $X$ the distance is $(w_H+w_x)/2$.

We have $X+D\ge0$ by hypothesis. Heat and the four probe equations imply
$$
\begin{aligned}
 Q&=(x-h)X+(d-h)D+e_X+e_D,\\
 Y&=X-W,\qquad L=-W-U,\\
 (y-a)W&=(y-x)X+e_Y+e_W-e_X,\\
 (x-p)U&=-(a-p)W-e_U-e_L-e_W .
\end{aligned}
$$
The third identity uses the total energy balance. The fourth uses the energy balance of $A$ centered at $p$. These equations strongly limit the currents even when temperatures are unknown.

### Eliminating unbounded shifts

For $t\le-10$ drop all incoming occupations when bounding hot heat above. At every incident energy the positive function $u/(1+\exp(u/2))$ with $u=E-h$ is decreasing in this range. The upper bound at $-10$ is too small. For $9.05\le t\le12.5$ the direct current is below $-w_a$ as verified on intervals of width $.01$. Thus $X>w_a$. At some hot flank energy $f_B<f_H$. Throughout the $y$ contact $f_B<f_C$ follows, because $B$ decreases in energy and even the largest hot occupation on the flanks is smaller than the smallest cold occupation at $y$. The latter comparison follows by comparing the two affine logits at $9.05$, with the gap increasing in $t$. Then $Y<0$ contradicts $X>w_a\ge W$. Finally for $t\ge12.5$, use
$$
 Q=(x-h)(X+D)+(d-x)D+e_X+e_D .
$$
The first term is nonpositive and $-D$ is bounded above by the integral of $1-f_H$ over the direct band at $12.5$. This again gives too small an upper bound.

### Bounding the logits

The [verifier](gates.cpp) scans the remaining interval by panels of width $.001$, subdividing each tenfold within $[-.020,.010]$. Bounds on $D$ and the heat equation bound $X$. Refine $|e_X|$ with the maximum flank displacement times $2w_H\max f_H-X$, using $|f_H-f_B|\le f_H+f_B$. Begin with $|W|\le w_a$. The average $B$ occupations on the flanks and on the $y$ contact are the respective hot and cold averages minus $X/w_H$ and plus $Y/w_y$, respectively. The first average must exceed the second.

By continuity each average is an occupation at some energy in the corresponding interval hull. Thus the difference of their inverse Fermi logits divided by the energy spacing bounds $\beta_B=1/T_B$ by interval arithmetic. In particular if $\ell_B(E)=(E-\mu_B)/T_B$, the center logits $\ell_B(x),\ell_B(y)$ differ from those of the two averages by at most the inverse temperature times the maximum respective displacements. With these bounds improve the centered moment by
$$
 |e_Y|\le\frac{w_y^3}{12}\big(\beta_B\max f_B+\max f_C\big).
$$
This uses symmetry to subtract the center value and a derivative bound. Specifically take the interval of the signed derivative $f_B'-f_C'$ over the band times $w_y^3/12$. Also each average differs from its center value by at most $w_y^2\beta^2\max f/24$ by Taylor expansion, since $|f''|\le\beta^2 f$. This tightens the $B$ logit at $y$. The maxima here are on the $y$ band. Compute $W,U,L$ from the identities, intersecting each new $W$ interval with its predecessor.

Now the average $A$ occupations on the $x,p,a$ bands equal the corresponding averages of $B,B,C$ plus $U/w_x,L/w_p,W/w_a$. Use the two lower energies $p,a$ as above to bound $\beta_A$ and $\ell_A(p),\ell_A(a)$. Require monotonicity, unit range and consistency of the predicted $A$ occupation at the $x$ band. Repeat this procedure three times from the bound on $W$. All derivative and inverse-logit bounds are checked where used. No initial bound on either probe temperature or potential is assumed.

For the finite-orbit heat strip, of 19,320 panels only 302 survive. Each gives a box for
$$
 (\ell_A(p),\ell_A(a),\ell_B(x),\ell_B(y),t).
$$

## 3. Existence, uniqueness and stability

Form $R$ from the two outgoing probe currents, their first moments centered at $a,y$ respectively, and hot heat minus the target. The order of rows is particle then moment at each probe, then heat. Occupation derivatives with respect to the two logits use ordinary affine interpolation and $F'(z)=-F(z)(1-F(z))$. Include the explicit derivative of $E-h$ in the last row.

For a box $B$ take center $m$ and an approximate inverse $K$ of $R'(m)$. Every zero in the box belongs to
$$
       m-KR(m)+(I-KR'(B))(B-m).
$$
First perform three updates using just the four probe equations in the four logit variables with the shift retained as a parameter. In this version the shift variation enters through the last derivative column multiplied by the centered shift interval. Only the four-by-four block is used for the approximate inverse and any contraction norm. Then perform twelve full updates. For the critical width stop full updates as soon as the absolute shift is bounded by $.00090001$. Take interval hulls of survivors grouping by whether the midpoint shift is above $-.005$.

For the finite-orbit heat strip two panels survive. Pad each grouped box by $2\cdot10^{-7}$ in every coordinate, or $3\cdot10^{-6}$ in the ordinary onset test. The same map now sends each padded box strictly inside itself, with $\|I-KR'(B)\|_\infty<1$. This implies $K$ invertible and gives a unique root in each by contraction, for each individual target heat. The logits in each box increase with energy.

For stability keep the gate fixed. Let $J$ be the upper left four-by-four block of $R'$. Write $G$ for minus the derivative of the stored inventories, using the same centered moments as in $R$. For a probe with logit coordinates at energies $l,r$, put $u=\mu-r$, $c=\pi^2/3$. Its block is
$$
 G_i=T
 \begin{pmatrix}
  1&u\\ u&u^2+cT^2
 \end{pmatrix}
 \begin{pmatrix}
  0&1\\
  -1/(r-l)&1/(r-l)
 \end{pmatrix}.
$$
This follows by differentiating the affine logits, or integrating the affine weights against $f(1-f)$. Thus the local linearization in the time scaled for case A is $10^9G^{-1}J$. Expand $\det(\lambda G-10^9J)=\sum_{i=0}^4 c_i\lambda^i$ by permutations. All coefficients are positive. The Routh–Hurwitz determinant
$$
 c_3c_2c_1-c_4c_1^2-c_3^2c_0
$$
is below $-200$ at the negative shift, above $70000$ at the positive one. For a quartic with all positive coefficients its strict positivity is equivalent to all roots lying in the open left half-plane. A negative value excludes even closed left-half-plane stability, by continuity under shifting the roots left. This proves both signs.

## 4. Arithmetic and reproduction

Use a C++17 compiler with IEEE 754 binary64, correctly rounded decimal literals, ordinary round-to-nearest operations, gradual underflow, no excess precision, no fast math or contraction, and assertions enabled. Run with Python 3.

~~~sh
python3 -B nodes.py
python3 -B critical.py
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
  -fsanitize=undefined -fno-sanitize-recover=all gates.cpp -o gates
./gates
~~~

The [transcript](gates.txt) shows counts and the two enlarged boxes, contracted images, powers, characteristic coefficients in increasing order and determinants. Printed decimals are for inspection. The assertions are used for bounds. The input intervals for heat and $h_*$ have extra endpoint slack. Basic interval operations expand by one adjacent representable number at each endpoint. For $0\le z\le40$ compute $\exp(z/64)$ by degree 20 with positive remainder less than $10^{-18}$, then square six times and take $1/(1+\exp z)$. For $z>40$ use $0<F(z)<5\cdot10^{-18}$. Reflection treats negative arguments. Inverse logits use a library logarithm only as a proposal. Check both sides by the forward enclosure. Likewise inverses used for preconditioning can be arbitrary finite binary matrices passing the final tests.

The [rational check](nodes.py) brackets all 12 Gauss–Legendre nodes and weights by adjacent binary64 values around the listed literals. It uses disjoint sign brackets and the second derivative bound $12^4$ as in the six-band proof. Treat each integral separately, with the hot flanks separate. On the complex disk of radius 16 in the scaled interval variable, all occupation logits have imaginary part of modulus below one. The maximum width is $.004$ and the absolute probe slopes checked before quadrature are below 5 and 25. Hence $|F|,|1-F|\le1$. The energies have modulus below 12, $|E-h|<23$ and the affine interpolation weights on incident bands are bounded by 110 for both probes, using $y-x>.063$. All residual, derivative and power integrands before width factors are bounded by $10^5$. Exactness through degree 23, positivity and the Cauchy estimate bound the total error for each scalar by
$$
          2\cdot 7\cdot .004\cdot10^5\,16^{-24}/(1-1/16)<10^{-23}.
$$
The verifier adds this last radius. Stability uses the same enclosed Jacobian and $\pi^2/3$ in $[3.28986813369644,3.28986813369646]$ as follows from the Machin series in [the earlier checker](../2026-12-19-nine-poles/exact.py).

## 5. Numerical comparison with a finite periodic orbit

The [shooting test](shooting.py) uses the circuit data and Hopf seed of the six-band checker ($h_*$ differs from the rounded reference by less than $10^{-15}$), adds the direct band and integrates the actual four state equations for potentials and temperatures together with the variational matrix and two output integrals. Time is measured in units of $10^9$ of the original inventory times, and the state displacements from the Hopf seed are divided by the respective seed temperatures. The initial numerical guide came from periodic collocation followed by continuation to $t=-0.12$. The displayed data inside the script suffice to reproduce the test directly.

Each integration method takes one Newton correction of the four displacement coordinates and the period, holding the first starting coordinate fixed. The Jacobian of the four return residuals is the monodromy minus the identity augmented by the final velocity. A final trajectory checks closure, mean heat and power and the eigenvalues of the monodromy. The stable matching shift is computed from equilibrium balances and scalar heat matching as a separate diagnostic. With NumPy and SciPy, run

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B shooting.py
~~~

The [two runs](shooting.txt) use Radau with 14 nodes per energy band and BDF with 10. Both give a period about $3.217265\cdot10^9$ original units, mean heat $1.23766822176\cdot10^{-6}$ and mean electrical power $1.96562536168\cdot10^{-7}$, for efficiency about 15.88%. The matched stable power is $1.625807119\cdot10^{-7}$. The simulated gain is about **20.9015%**, with a largest nontrivial Floquet multiplier near .978372. The computed multiplier close to one comes from time translation. The two smallest multipliers are numerically ill-conditioned. At $t=-0.2$ a different numerical steady state gives $2.07249\cdot10^{-7}$ power using only $1.23647\cdot10^{-6}$ heat with negative linear growth rates, illustrating why one must require equal heat here.

Floating-point results may vary. The independent [periodic orbit argument](cycle.md) encloses the return and both means at the exact decimal settings. The powers are small and the construction assumes ideal rectangular transmissions and instantaneous internal equilibration.

## 6. Global comparison on both sides of the change in order

There is also a rigorous result for sufficiently small oscillations. In case A take either the original seventh width $w_+$ or its exact critical value $w_0$ of the [comparison theorem](../2026-12-20-engine-cycle/comparison.md). Let $Q_0$ be the respective heat at the Hopf point. Keep each design fixed. For all sufficiently small $\Delta>0$, at exact heat $Q_0-\Delta$ the attracting cycle of that theorem beats **every locally attracting equilibrium at any common shift and any positive probe temperatures**. The same linear law with $479<G<582$ at $w_+$ and the same square-root law at $w_0$ now compare against the globally best attracting equilibrium at this heat. Time sharing and a mere cap on heat remain excluded.

The [critical-width check](critical.py) uses the derivative calculation of the comparison theorem. Its [endpoint signs](critical.txt) and strict monotonicity enclose $w_0$ between $2.35067314795\cdot10^{-6}$ and $2.35067314798\cdot10^{-6}$. For both widths $Q_0$ lies strictly inside the second heat strip used by the verifier,
$$
       [1.23832314131,1.23832314133]\cdot10^{-6}.
$$
All tests below apply on this strip without assuming the unknown heat is the same for the two widths.

### Ordinary width

The same global proof gives two equilibrium boxes here. The first lies entirely at $-0.011076<t<-0.011074$, with power between $1.79729\cdot10^{-7}$ and $1.79730\cdot10^{-7}$ and a strictly negative Routh–Hurwitz determinant. The second lies within $10^{-6}$ of the zero shift. Its unique root at heat $Q_0$ is the original Hopf point, since the latter is at shift zero. At heats $Q_0-\Delta$ for sufficiently small $\Delta>0$ the unique root of this second box is the stable one from the local theorem. This follows by continuity of the local branch and the disjoint shift intervals. Thus the local comparison is exhaustive for nonnegative steady power.

### Critical width

At this width the augmented Jacobian is singular at the crossing. We instead retain the shift as a parameter. After the exclusions every possible root is contained in one small box about the Hopf point. Enlarge the four logit ranges by $.0002$ each. Apply the parameter version of the contraction test throughout its shift interval to the four probe equations alone, verifying strict interior inclusion, increasing logits and norm below one. This provides a unique smooth branch of equilibria on the whole interval. It passes through the Hopf point at zero.

Along this branch write $b=(z,t)$ for the four logits and the shift, $S=R_{1:4}$ for the probe residuals and $J=D_zS$. Then
$$
 b'=(-J^{-1}S_t,1),\qquad
 Q_e''=D^2R_5[b',b']-D_zR_5\,J^{-1}D^2S[b',b'] .
$$
The checker uses the affine-logit derivative $F''=F(1-F)(1-2F)$ and includes the explicit derivative of $E-h$ twice. For a solve $Ju=v$, let $K$ be an approximate inverse and $M=I-KJ$. Check $\|M\|_\infty<1/2$, start with the cube of radius $2\|Kv\|_\infty$ and apply $u\mapsto Kv+Mu$ ten times by intervals. Each image contains the exact solution. The computed $\|b'\|_\infty<4$ gives a bound $880$ on any directional logit derivative on the complex quadrature disks. Hence all second directional integrands are below $10^9$ in modulus by Section 4 and $|F''|\le3$. The same quadrature estimate with this larger bound fits inside the separate $10^{-20}$ pad.

The result $-1.25\cdot10^{-7}<Q_e''<-1.15\cdot10^{-7}$ gives strict concavity on the whole retained interval. By choice of the width, $Q_e'(0)=0$. Hence $Q_0$ is attained only at zero, and slightly smaller heat can have at most two preimages. The two local settings of opposite sign give these preimages, one stable and one unstable by transversality. There are no other competing equilibria with nonnegative power.

These statements concern a fixed design with a single common shift. They do not optimize over other filters, nor do they bound all time-dependent behavior.

## 7. A uniform law for mistuned widths and a discontinuous steady optimum

Section 6 actually gives more. In case A allow the direct width $w$ to approach $w_0$ from **either** side. Each comparison still uses just one width and one exact heat. Write $Q_0(w),P_0(w)$ for the values at the zero shift. Define
$$
 a=-\partial_w\partial_t Q_e(0,w_0),\qquad
 B=-\tfrac12\partial_t^2 Q_e(0,w_0),\qquad
 C=-\partial_t P_e(0,w_0).
$$
All are strictly positive. For $a$ use the negative of the mean of the two endpoint values of the direct heat-derivative integrand, which are strictly negative by the [comparison proof](../2026-12-20-engine-cycle/comparison.md). For $B,C$ use the same proof or Section 6.

Let $P_*(Q,w)$ be the largest power of a locally asymptotically stable equilibrium at that exact heat, over all shifts and positive probe temperatures. For all sufficiently small $|s|$ and $0<\Delta$ sufficiently small, put $w=w_0+s$ and $Q=Q_0(w)-\Delta$. The attracting cycle near the crossing satisfies, uniformly,
$$
 P_c(Q,w)-P_*(Q,w)=
 C\frac{\sqrt{a^2s^2+4B\Delta}-as}{2B}
 \left(1+O(|s|+\sqrt\Delta)\right).
$$
Three consequences follow.

* At $s=0$ we recover the square-root law.
* For each fixed sufficiently small $s>0$ the linear coefficient in $\Delta$ is $C/(as)+O(1)$ as $s\downarrow0$. Thus the linear differential gain can be arbitrarily large even against the globally best attracting equilibrium at matched heat.
* For each fixed sufficiently small $s<0$ there is a strict jump at $Q_0(w)$,
$$
 P_*(Q_0(w),w)-\lim_{\Delta\downarrow0}P_*(Q_0(w)-\Delta,w)
       =\frac{Ca}{B}|s|+O(s^2).
$$
Here stability at the Hopf point includes asymptotic attraction at a nonexponential rate. The cycle power tends continuously to the higher value. The jump concerns exact heat, with no time sharing.

### Proof

The critical run of [gates.cpp](gates.cpp) used an entire interval of widths, from $2.3506731478\cdot10^{-6}$ to $2.3506731481\cdot10^{-6}$ (binary64 endpoints), with $w_0$ strictly inside. Its heat strip contains $Q_0(w_0)$ in its interior. Consequently for all parameters considered here, every equilibrium of nonnegative power at the target heat lies on the same single branch over the retained shift interval. That branch is independent of $w$ in its probe coordinates. Its heat $Q_e(t,w)$ is strictly concave in $t$ throughout the interval.

Choose any sufficiently small $\delta>0$ with $[-\delta,\delta]$ inside this interval and inside the Hopf neighborhood. At $w_0$ the heats at both endpoints are strictly below $Q_0(w_0)$. By continuity they remain below $Q$ for small $|s|,\Delta$. The heat at zero exceeds $Q$ for $\Delta>0$, giving two solutions, one on each side, and strict concavity precludes all others. Both shifts tend to zero in the joint limit since $\delta$ can be arbitrarily small. The positive one $t_+$ gives positive power and is attracting. The negative one is unstable by transversality. This identifies the global optimizer. The nearby attracting cycle exists on the negative side with shift $O(\Delta)$ and power $P_0(w)+O(\Delta)$ uniformly, since its heat derivative at onset is strictly positive at $w_0$. Varying $w$ just adds a smooth direct current and heat to each readout.

Write $A(w)=-\partial_t Q_e(0,w)=as+O(s^2)$. Taylor expansion gives
$$
 \Delta=A(w)t_++\widetilde B\,t_+^2,\qquad
 \widetilde B=B+O(|s|+t_+).
$$
For $\Delta>0$ let $u(A,b)=(\sqrt{A^2+4b\Delta}-A)/(2b)$, so $t_+=u(A(w),\widetilde B)=O(|s|+\sqrt\Delta)$. Replacing these arguments by $as,B$ changes the root by a relative $O(|s|+\sqrt\Delta)$, since
$$
 |\partial_A\log u|=\frac{1}{\sqrt{A^2+4b\Delta}},\qquad
 |\partial_{\log b}\log u|=\frac{bu}{\sqrt{A^2+4b\Delta}}\le1.
$$
Along the first replacement $|A|$ stays at least $a|s|/2$ if $s\ne0$. The steady power loss from $P_0(w)$ is $Ct_++O((|s|+t_+)t_+)$, and $\Delta/t_+=O(|s|+t_+)$. This proves the uniform formula.

For fixed $s>0$ the ordinary one-sided inverse function theorem gives the linear law at zero deficit. For fixed $s<0$ the positive shift tends to the second root of $Q_e(t,w)=Q_0(w)$, which is positive and simple by strict concavity and $\partial_t Q_e(0,w)>0$. The only other nonnegative-power candidate at this heat is zero shift. The negative first Lyapunov coefficient gives local asymptotic stability there by the center manifold reduction with negative cubic radial term. Its power strictly exceeds that of the second root by $\partial_t P_e<0$ locally. Passing to the one-sided limit in the uniform formula gives the claimed jump.

### Which side can meet a slightly higher demand?

There is also a sharp boundary in heat. The same parameter rectangle in the sweep applies to target heats slightly above $Q_0(w)$. The sole critical point of $Q_e$ in the retained interval is
$$
 t_m(w)=-\frac{as}{2B}+O(s^2),\qquad
 Q_m(w)=Q_e(t_m(w),w)=Q_0(w)+\frac{a^2s^2}{4B}+O(|s|^3).
$$
This follows by the implicit function theorem applied to the first derivative and then Taylor expansion. Thus among attracting equilibria of nonnegative power in the strip the maximum heat over all shifts is $Q_m(w)$ for $s<0$, and $Q_0(w)$ for $s\ge0$. Indeed for $Q_0(w)<Q<Q_m(w)$ the two solutions lie between zero and the endpoint of magnitude $\delta$ on the side of $t_m(w)$, since the heat at that endpoint is less than $Q_0(w)$. Both are attracting for $s<0$, with the smaller positive shift giving more power. Both are unstable for $s>0$. At $Q_m(w)$ they merge into the single equilibrium with the same stability type when $s\ne0$. Above $Q_m(w)$ strict concavity and exhaustion exclude every nonnegative-power equilibrium throughout the rest of the strip.
