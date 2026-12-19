---
title: "Three power averages certify a gain without counting poles"
subtitle: "Two drives, two outputs and a global equilibrium test"
date: "19 December 2026"
geometry: margin=0.83in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** Three weighted missed-power fractions, each at most .0023, suffice to certify a net gain over 1.11% at the direct maximum-power heat budget. One combined missed-power fraction at most .00113 also suffices. A simple implementation uses 12 or four scalar integrated readings respectively. The proof gives a unique equilibrium over **all** real probe potentials and positive finite temperatures. It requires no pole count, minimum linewidth, analytic continuation, assumed background or extrapolation from a frequency grid.

The [point-sampling study](../2026-12-19-identify/identify.md) showed how hidden high-order responses can agree at every frequency in a finite list and reverse a power decision. We change the observables and the target routing. A full-band power integral with a known incident spectrum constrains the regions between such points. The present result gives a sufficient test for a win. It does not classify arbitrary devices or directly retest the earlier two templates.

## 1. Protocol and model

Use $k_B=h=1$, a single hot mode $H$ at temperature 2 and chemical potential 0, and a cold mode $C$ at temperature 1 and chemical potential $v=1.62$. There may be any number of additional cold modes with this **same occupation and electrical bus**. Two single-mode Fermi probes $A,B$ float in particle and energy balance. Use passive heat links $K=.025$ on $AC,AB,HB$ and zero elsewhere. Bias, bath occupations and conductances are fixed during the test and operation.

The electronic law consists of fixed measurable reciprocal probabilities $t_{ij}=t_{ji}\ge0$ with row sums one, including reflections. In particular any reciprocal elastic unitary scattering matrix qualifies. No phase data enter. The assumption concerns the complete law, including the cold channels. Every outgoing occupation from a cold contact is its Fermi function. Unaccounted sinks, sidebands, hidden modes at other potentials or temperatures, measurement-dependent changes and spectra depending on the unknown floating states fall outside the theorem.

Put $x=E-2v$, let $I=[.65,10]$, and choose the following routing as a reference. At each energy swap the two pairs in the indicated row. The auxiliary modes can reflect.

| Region | Swaps | Read with drive $B$ | Read with drive $C$ |
|:---|:---|:---|:---|
| Outside $I$ | $HB,\ AC$ | output $H$ | output $A$ |
| Inside $I$ | $AB,\ HC$ | output $A$ | output $H$ |

Denote the indicated output for drive $j$ by $\pi(j)$. Define
$$
        q_B=1-t_{B,\pi(B)},\qquad q_C=1-t_{C,\pi(C)}.
$$
These include reflection and power sent to any undesired channel. Only the visible mode $C$ is driven in the second case.

The [weight table](weights.csv) specifies step profiles $w_{iB},w_{iC}$ on 2,560 cells of width .05 in $[-64,64]$, zero elsewhere. Rows specify entire cells, not isolated evaluations. The three profile names are **broad**, **middle** and **fine**. Broad and middle give both drives the same weight. Fine gives separate weights. Each column uses an integer intensity in arbitrary common units for its profile. For $i=0,1,2$ use
$$
     S_i=\frac{1}{M_i}\int(w_{iB}q_B+w_{iC}q_C)\,dx,\qquad
     M_i=\int(w_{iB}+w_{iC})\,dx.                               \tag{1}
$$
For each drive split its profile into $I$ and the complement. With only one drive and one part active, record the fraction of incident power at its specified output, integrated over that part. This gives four scalar readings per profile. Combine their complements with weights equal to the relative incident masses. A monitor that sums these incoherent energy contributions can instead return (1) directly.

Use upper bounds for all scores. For a recorded transmission fraction $r$ with certified absolute error $e$, substitute $\min(1,1-r+e)$ for its missed fraction. Include the effect of errors in the incident profiles, relative normalization and detector calibration. The [reader](readout.py) implements the rule for calibrated fractions with the tabulated profiles. No stochastic cancellation of uncertainties is assumed.

### Results

| Maximum of three upper scores | Gross power above | Hot heat below | Net gain above |
|---:|---:|---:|---:|
| .00230 | .32028 | 1.51104 | 1.11% |
| .00150 | .32918 | 1.49288 | 3.92% |
| .00100 | .33428 | 1.48255 | 5.53% |
| .00050 | .33905 | 1.47292 | 7.04% |

Gross power $P$ counts all cold modes. Allow $P_{\rm net}=.999P-.0001$ and $Q_{\rm total}=Q+.0004$, or smaller nonnegative charges that leave the operating state unchanged. The comparator is the best direct elastic engine with one hot mode and the same cold bus. Its maximum $P_*=.31634671137\ldots$ occurs at $Q_*=1.52092506845\ldots$ by the [direct step calculation](../2026-12-19-matched-heat/matched.md). All cold modes together still give an aggregate transmission of at most one from the hot mode. The table uses the cap $Q_{\rm total}\le Q_*$. There is no heat-equality claim.

For **one combined profile**, use the two columns marked single. In each cell and for each drive take the maximum over $i$ of its normalized cell mass $w_{ij}/(20M_i)$, then round upward to a multiple of $10^{-16}$. The output table stores these rounded masses multiplied by $10^{16}$. The sum $D$ over all cells and drives is less than 2.027. Its normalized missed-power fraction $S$ gives $S_i\le DS$ by pointwise domination. Hence $S\le.00113$ implies the first row of the table. This option requires only four scalar power integrals. The two procedures have different metrology budgets.

## 2. Balance and the three terminal errors

Set
$$
 z_i=\mu_i-2v,\quad f_i=F((x-z_i)/T_i),\quad F(s)=(1+e^s)^{-1},\quad
 \langle g\rangle=\int_{\mathbb R}(1,x)^\top g(x)\,dx .
$$
Let $g_i=f_i-\mathbf1_{x<0}$, $c=\pi^2/6$, and
$$
  G_i=\langle g_i\rangle=(z_i,h_i)^\top,\qquad h_i=z_i^2/2+cT_i^2 .
$$
The formulas follow by shifting the Fermi step and integrating its symmetric tails. In particular $xg_i\ge0$. Define $W_i=\langle \mathbf1_I f_i\rangle$ and
$$
 \mathcal F_i=\left\langle f_i-\sum_j t_{ij}f_j\right\rangle+
                       (0,\sum_jK_{ij}(T_i-T_j))^\top .
$$
The electronic integrand uses the unit row sum. Balance means $\mathcal F_A=\mathcal F_B=0$, and conservation gives $P=v\mathcal F_{H,0}=-v\sum_{\rm cold} I_j$, $Q=2P+\mathcal F_{H,1}$. In the reference, writing superscript 0 for its currents,
$$
 \begin{aligned}
 \mathcal F^0_H&=G_H-G_B+W_B-W_C+(0,K(2-T_B))^\top,\\
 \mathcal F^0_A&=G_A-G_C+W_C-W_B+(0,K(2T_A-1-T_B))^\top,\\
 \mathcal F^0_B&=G_B-G_H+W_H-W_A+(0,K(2T_B-2-T_A))^\top.             \end{aligned}\tag{2}
$$
Let the three noncold terminals be $N=(H,A,B)$. At each energy their electronic current errors are
$$
 \delta j_i=\sum_j t_{ij}(f_{\pi(i)}-f_j),\qquad i\in N .
$$
Write $d=\pi(B)$ and $e=\pi(C)$, both in $\{H,A\}$. With $\Delta=\max_j f_j-\min_j f_j$,
$$
       |\delta j_B|,\ |\delta j_d|\le q_B\Delta,\qquad
       |\delta j_e|\le q_C\Delta .                               \tag{3}
$$
Reciprocity lets a drive at $B$ control both rows of its target swap. For the third row any cold destination has the same occupation as the target.

## 3. Every equilibrium lies near the design state

This step uses only the first two scores. In each cell the two weights coincide for each of those profiles. Here and below, to simplify the numbers, divide the tabulated broad, middle and fine weights by $10^{16}$ without changing any score. The total incident masses $M_i$ are then below 226, 53.15 and 430.18 respectively. In particular $\int w_{0B}(q_B+q_C)<.53$.

### Excluding unbounded states

Let $E_i$ be the total external coupling of probe $i$. In the sum of the probe energy equations the mutual exchange cancels. By $xg_j\ge0$, total hot coupling at most one and cold coupling at most two,
$$
  \int(E_A xg_A+E_B xg_B)\,dx\le h_H+2h_C+3K=3v^2+6c+3K<18.       \tag{4}
$$
On $|x|>10$ each external coefficient exceeds or equals one minus its corresponding missed fraction.

If $|z_i|\ge14$, the same-sign interval $10<|x|<14$ gives $xg_i\ge |x|/2$. The integral of this lower envelope exceeds 20, and the cost of multiplying it by the missed fraction is below $3(.53)$ since $|x|/2\le3w_{0B}(x)$ there. This contradicts (4).

If $T_i\ge6$, pair $x,-x$ for $10<x<30$. Then
$$
 xg_i(x)-xg_i(-x)\ge2xF(x/6).
$$
Indeed $F((x-z)/T)+F((x+z)/T)$ is even in $z$ and nondecreasing for $z\ge0$, since $-F'$ is even and decreases in absolute argument. Both summands of the paired moment are nonnegative, so a lower bound after external weighting is $2xF(x/6)$ times one minus the sum of the two missed fractions. The [global check](verify.py) verifies that this lower envelope before weighting integrates to more than 20 and is at most $3w_{0B}$ on each side. This again contradicts (4). Every equilibrium has $|z_i|<14$ and $0<T_i<6$.

### Interval iteration

On state boxes, enclose $\Delta$ by $\bar\Delta$ on each score cell $J$ using separate Fermi extrema. For $k=0,1$ a bound for the absolute error in each probe moment is
$$
 E_k=.0023\min_{i=0,1}\left[
 M_i\max_J\frac{\bar\Delta_J \max_J |x|^k}{w_{iB}(J)}
 \right]+2U(64+U)^k e^{-(64-Z)/U},                               \tag{5}
$$
where $Z$ bounds $|z_j|$ and $U$ bounds $T_j$ across all terminals. This follows from (1), (3) and direct exponential integration outside the measurement band. The choice of profile may depend on the iteration and the moment.

Start at the closed coarse box including zero lower temperature. For each probe, set its equation in (2) equal to an independent interval error bounded by $(E_0,E_1)$. Solve for $z_i,h_i$ on the left, intersect $z_i$ with the old interval, then use $T_i=\sqrt{(h_i-z_i^2/2)/c}$ and intersect with the old temperature interval. Use the old state boxes for both right sides. All equilibria survive. In the order $(z_A,T_A,z_B,T_B)$ put
$$
            y_c=(-1.504,1.16080,-3.33605,1.88841).
$$
After 30 steps the [calculation](verify.txt) places every solution in the open cube about $y_c$ of maximum-norm radius .12.

## 4. A sharper charge for the six adjusted observables

Form $R=Y(\mathcal F_H,\mathcal F_A,\mathcal F_B)^\top$ by stacking the pairs. The [matrix](weights.py) is the integer array $Y$ in the script divided by $10^5$. Its first four rows combine only probe balances. Its last two rows equal $P,Q$ at balance. These coefficients were chosen to approximate an inverse Jacobian for the balances and to reduce output variation when the probes readjust. The proof uses the specified coefficients, with no inverse accuracy assumption.

Let $p_i(x)$ be the affine price at terminal $i$ in a row of $Y$, its first coefficient plus $x$ times its second. At $y_c$ we bound the error density $\sum_{i\in N}p_i\delta j_i$ for each row by
$$
        b_k(w_{2B}q_B+w_{2C}q_C),\qquad
        b=(.011,.011,.011,.011,.020,.040).                    \tag{6}
$$
The fine profile is designed to ensure all six bounds together, allowing cancellation between currents. This reduces the required measurement accuracy.

### Fifteen cases suffice

The submatrix on $N$ is symmetric substochastic. It is a convex combination of partial involutions, including reflections and omissions, and the half-weight triangle. For clarity, extend an arbitrary substochastic matrix $X$ to a doubly stochastic matrix with upper-left block $X$, lower-right block $X^\top$, and diagonal off-blocks equal to the deficits of rows and columns respectively. By the Birkhoff theorem, $X$ is a convex combination of partial permutation matrices. If $X$ is symmetric, average each partial permutation with its transpose. Directed paths of length one or two give half-edges that average two alternating partial matchings. Loops and two-cycles give reflections and swaps. The only other possibility on three vertices is a directed three-cycle, giving the half-weight triangle.

The 15 cases therefore comprise eight choices of loops or omissions, six single swaps with the remaining vertex reflected or omitted, and the triangle. An omission sends the row to the common cold occupation. Replace $q_C$ in (6) by the smaller $\tilde q_C=\sum_{j\in N}t_{ej}$. This and $q_B=1-t_{Bd}$ are affine in the submatrix. Both sides of (6), with either sign chosen for the error, now extend by convex combinations.

In each cell evaluate the error for each case at the reference state. For row $i$ of a case let its destination be $j_i$, using $C$ for an omission. For the triangle average the two orientations. Enclose $p_i(f_{\pi(i)}-f_{j_i})$ by multiplying its endpoint price interval by the separate Fermi difference interval. Use zero if the destination agrees. For the triangle average its two destination occupations before taking the difference. Add over $i$ with signs, take the largest absolute endpoint and divide by the row's $b_k$. For each category $(q_B,\tilde q_C)$ let $c_{uv}$ be the maximum resulting bound over all rows and cases in that category, rounded up on the weight grid. The category $(0,0)$ is the reference. The other categories give
$$
 \begin{aligned}
 w_{2B}&=c_{1,0},\\
 w_{2C}&=\max\big(c_{0,1},c_{1,1}-w_{2B},
                      c_{1/2,1}-w_{2B}/2\big)
 \end{aligned}
$$
with upward rounding. This proves (6) by construction. The procedure bounds each point of the cell. It does not sample the unknown transmission.

## 5. Existence, uniqueness and outputs

Write $R^0$ for the adjusted rows applied to (2), and $R^{(4)}$ for the first four actual rows. For each centered cube of radius $r$ we bound the absolute row sums of
$$
                D_yR-\begin{pmatrix}I_4\\0\end{pmatrix}.
$$
All differentiations are valid by exponential domination on compact positive-temperature state boxes. The [local checker](local.py) treats the nominal part and the unknown part separately.

For the nominal part use (2). In a row of $Y$ denote its three coefficient pairs by $Y_H,Y_A,Y_B$, and their energy coefficients by $b_H,b_A,b_B$. In the $A$ variables the row has coefficients $Y_A$ on $G_A$, $-Y_B$ on $W_A$ and $K(2b_A-b_B)$ on $T_A$. In the $B$ variables these three coefficients are $Y_B-Y_H$, $Y_H-Y_A$ and $K(2b_B-b_A-b_H)$. Differentiate $G_i$ directly and use
$$
        \partial_z f=f(1-f)/T,\qquad
        \partial_T f=(\partial_z f)(x-z)/T
$$
on $I$ for $W_i$. There $x-z>0$ on all local cubes. Interval sums bound these four integrals per probe with nonnegative weights $1,x$.

For a cell $J$ and probe state rectangle $[l,u]\times[L,U]$, set $d_0=\operatorname{dist}(J,[l,u])$, $d_1=\max_{J,[l,u]}|x-z|$. The derivative of its occupation in the maximum norm has bound
$$
               D_i=F(d_0/U)(1-F(d_0/U))(1+d_1/L)/L .
$$
Let $D=\max(D_A,D_B)$. External occupations are fixed. Differentiating the errors in (3) gives a bound on each adjusted row's derivative error density of the form
$$
 \begin{aligned}
  q_B L_B+q_C L_C,\qquad L_C&=|p_e|D,\\
  L_B&=|p_d|(D_A+D_B)+|p_B|
            \begin{cases}D_A+D_B&x\in I,\\ D&x\notin I.\end{cases}
 \end{aligned}
$$
Indeed the target of row $d$ is always probe $B$, and the target of row $B$ is a probe only on $I$. Use maximum absolute prices over the cell. If all scores are at most $\epsilon$, this gives an integrated allowance on the measurement band of
$$
     \epsilon\min_i\left[M_i
        \max_{J,j\in\{B,C\}} L_j(J)/w_{ij}(J)\right].
$$
At the center the corresponding error from (6) is at most $\epsilon b_k M_2$.

On $|x|\ge64$ all terminals have $|z|\le4$, $1\le T\le2.1$ on the local cubes. An occupation difference is at most $e^{-(|x|-4)/2.1}$, a probe derivative at most $(5+|x|)$ times that envelope, and prices have magnitude at most $4+|x|$. Six times the product of the derivative and price bounds integrates to less than $10^{-6}$ on both tails together. This suffices separately for the center and derivative errors.

### Applying the bounds

For $\epsilon=.0023$ the [row bounds](local.txt) at $r=.12$ give maximum less than .952 for the first four. Thus $y\mapsto y-R^{(4)}(y)$ is Lipschitz with constant less than one on the cube containing every equilibrium. There is at most one fixed point there. We establish existence on a smaller cube.

Use the following pairs $(\epsilon,r)$:
$$
       (.00230,.014),\quad(.00150,.009),\quad
       (.00100,.006),\quad(.00050,.003).
$$
Let $d_k(r)$ be the computed adjusted derivative row bound at this score limit. From $R^0(y_c)$ use the error allowance
$$
        .000005\|Y_k\|_1+\epsilon b_k M_2+10^{-6}
             +\frac r2\{d_k(r/2)+d_k(r)\}.                       \tag{7}
$$
Here the first term bounds numerical errors in the nominal center moments. The final term integrates the derivative enclosure on the two halves of a segment from $y_c$ to any point of the cube. For the first four rows the subtraction of the identity makes (7) bound the deviation of the returned fixed-point coordinate from $y_c$, after including the center value. Each lies strictly within its radius, and the maximum of the four derivative row bounds is below .18. The map contracts the closed cube into itself. Its fixed point solves the original balances, since the derivative of $R^{(4)}$ is invertible and factors through the square matrix of balance coefficients. Section 3 and the larger Lipschitz test give global uniqueness. For the last two rows (7) directly encloses the outputs at the equilibrium. The proof makes no assumption about dynamic relaxation.

## 6. Arithmetic details

The three checks [weights.py](weights.py), [verify.py](verify.py) and [local.py](local.py) use integers and fractions. Coordinates and state bounds are multiples of $10^{-5}$ and occupation and profile weights have scale $Q_0=10^{16}$. In the two common profiles, for cell midpoint $m$ use
$$
        \max(1,|m|/a)\exp(-(|m|-b)_+/t),
$$
with $(a,b,t)=(4,14,6)$ and $(3,4,3.6)$. Use the upper exponential recipe below and round each product upward to the weight grid. This defines exact stepped illumination. Neither the device response nor a thermal integral is approximated by its value at $m$ for these weights.

For $e^{-y}$ at $0\le y<70$, use the Taylor series through degree 25 for $e^{y/128}$ at scale $10^{28}$, recursively rounding the terms down. Each term error is at most its order in grid units, since the factor in the recursion is at most one. Once a term rounds to zero all subsequent rounded terms vanish. The remaining series after degree 25 is bounded by $2/26!$. Thus adding 1,000 units to the lower sum encloses the true value. Take the reciprocal and square seven times with outward rounding. For $y\ge70$, use the interval $[0,10^{-28}]$ by a positive Taylor lower sum for $e^{70}$. The checker evaluates $F$ by monotonicity of the corresponding fraction and uses reflection for lower bounds. Machin's formula and alternating arctangent sums of lengths 12 and 13 enclose $c$.

For a state rectangle the extreme values of $x-z$ in a cell come from opposite endpoints. Choose the temperature endpoint for each extremum by its sign. At zero temperature use limiting steps allowing either value at the jump. For $W$ the trapping and derivative computations sum interval boxes on .001 cells of $I$, using $0\le f\le1/2$ for the local derivative calculations. Integer square roots round state bounds outward. A negative lower bound on $h-z^2/2$ gives only the trivial temperature lower bound zero.

Only the nominal center uses midpoint quadrature, on the same .001 cells. The second derivative of either $f$ or $xf$ has absolute value at most 3 there, since $T\ge1$ and $0\le x\le10$. The code checks the pointwise occupation error is at most two units at scale $Q_0$. Thus each component of $W$ has total error below .000002, and the two components of each raw row in (2) have individual errors below .000005 including the enclosure of $c$.

## 7. A finite passive device can pass the test

The theorem places no design constraints beyond Section 1. We now verify examples for which its measured conditions are achievable in the model. The [witness script](witness.py) specifies $n=4,5,6,7$ with a positive number $r$ in thousandths and positive numbers $a_j$ in units of $10^{-5}$. For a fixed common translation $|\delta|\le.0005$, put
$$
 \begin{aligned}
  X&=x-\delta,\qquad m=(X-.65)(X-10),\\
  d&=(X-.65)^2/r+r(X-10)^2,\qquad y=m/d,\\
  A&=\prod_{j=1}^n (m+a_jd),\qquad B=\prod_{j=1}^n(m-a_jd).
 \end{aligned}
$$
There is no common real zero. Factor $A^2+B^2=D D^\#$ with $D$ of degree $2n$ having only lower-half-plane zeros and $D^\#(x)=\overline{D(\bar x)}$. Use
$$
 U=\frac{1}{D}\begin{pmatrix}iA&B\\ B&iA\end{pmatrix},\qquad
 S_0=\begin{pmatrix}0&I_2\\I_2&0\end{pmatrix}.
$$
On visible modes $H,A,B,C$ followed by four auxiliary cold modes let $L=\operatorname{diag}(I_2,U,I_4)$ and take
$$
 S=L\begin{pmatrix}
      \sqrt{1-\alpha}\, S_0&\sqrt\alpha I_4\\
      \sqrt\alpha I_4&-\sqrt{1-\alpha}\,S_0
      \end{pmatrix} L^\top ,\qquad 0\le\alpha\le.00005 .           \tag{8}
$$
This is a reciprocal rational inner matrix. The middle matrix is a real orthogonal involution. The upper-half-plane analyticity and real-line unitarity of $U$ give contractivity by the maximum principle. Its determinant is $-D^\#/D$, so (8) has determinant degree $4n$ with at most $2n$ distinct pole locations. All auxiliary modes re-emit at the common cold occupation. At $\alpha=0$ the auxiliaries decouple.

Both desired transmissions equal $(1-\alpha)$ times $A^2/(A^2+B^2)$ outside $I$ and $B^2/(A^2+B^2)$ inside. When $x$ and $X$ have the same reference pairing the missed power at $\alpha=0$ is
$$
         \frac{p^2}{1+p^2},\qquad
         p=\prod_j\frac{\big||y|-a_j\big|}{|y|+a_j}.
$$
On each integration cell allow the whole translation interval. If it crosses a switch, use missed fraction one. Otherwise the extrema of $|y|$ occur at endpoints or $X-.65=\pm r(X-10)$ where $|y|=1/2$. Each factor in $p$ takes its maximum at an endpoint of this $|y|$ interval. Multiply these upper bounds and integrate the resulting constant majorants against the exact profiles. Use cells of width .00025 near the switches and .005 elsewhere. Adding $\alpha$ covers the auxiliary loss.

| Distinct poles at most | Maximum of three missed fractions below | Single missed fraction below |
|---:|---:|---:|
| 8 | .00214 | .00135 |
| 10 | .00095 | .00059 |
| 12 | .00049 | .00031 |
| 14 | .00030 | .00019 |

The [bounds](witness.txt) before adding $\alpha$ are displayed for both zero shift and the full shift interval. The 14-location device passes the three-profile test for **every** set of readings with absolute errors bounded by .001 per raw detected fraction. Indeed the largest possible upper score is below $.00030+2(.001)=.00230$. The factor two allows the reading itself to be biased in the adverse direction before a second allowance is added to certify an upper bound. Likewise .00047 errors suffice for guaranteed passage of the four-reading test. These margins refer to one fixed translated spectrum and the stated auxiliary losses. Other departures are covered whenever the measured upper scores pass.

## 8. Counterexample to a looser test

A different fate for missing power can leave **all four intended transmissions identical**. Use the exact reference pairings and $\alpha=.0049$. In one case send the remaining $\alpha$ to the common cold reservoir as in (8), with $U$ the identity outside $I$ and the swap on $I$. In the other case replace the middle matrix on the visible ports by
$$
  \begin{pmatrix}
    \sqrt\alpha Z & \sqrt{1-\alpha}\,I_2\\
    \sqrt{1-\alpha}\,I_2&-\sqrt\alpha Z
  \end{pmatrix},\qquad Z=\operatorname{diag}(1,-1),
$$
using the same visible congruence and leaving auxiliary modes disconnected. The second matrix reflects the missing fraction. All tested missed fractions are exactly .0049 in both models.

For the absorbing case replace the electronic part of (2) by $(1-\alpha)$ times itself plus $\alpha(G_i-G_C)$ at each noncold node $i$. For reflection just multiply it by $1-\alpha$. Leave all thermal terms unchanged. The [counterexample checker](adverse.py) recomputes the nominal formulas and derivatives for these two cases, shifts $y_c$ by minus the first four adjusted center rows rounded to $10^{-5}$ and tests a cube of radius .001. The adjusted map contracts with norm below .1 and returns strictly inside the cube. The same midpoint and derivative bounds give [balanced operations](adverse.txt) with
$$
         P_{\rm absorb}<.31614<P_*<.34181<P_{\rm reflect},
         \qquad 0<Q<1.52 .
$$
The counterexample establishes existence of these operations. It uses no global uniqueness outside its two local boxes. The power decisions already differ before external charges.

One can also realize strict opposite decisions with rational inner matrices agreeing on these four powers. Keep a fixed $a_j=a\in(0,1/2)$ and let $n$ increase in Section 7 with $\delta=0$. Use the same $U$ in both completions. Since $UZU^\top$ is diagonal with unimodular diagonal entries on the real line, the reflected probability remains exactly $\alpha$. The visible cross powers agree, and converge to the reference values with common attenuation $1-\alpha$ almost everywhere. The currents and their first derivatives converge uniformly on the two compact state cubes by exponential domination. Strict contraction, inclusion and the opposite decisions persist. This shows a limitation of the chosen routing test at larger deficits. It gives no optimal threshold.

## 9. Scope of a calibration

For illustration $5\,\mathrm{GHz}+x\,(25\,\mathrm{MHz})$ spans 3.4 to 6.6 GHz, with 1.25 MHz programming cells. The allowed common offset in the example is 12.5 kHz. Incident densities within the cells must be known. Replacing them with tones at their midpoints would remove the guarantee. The powers must add incoherently. If the normalized incident spectrum has total variation distance $\gamma$ from the prescribed probability measure, add $\gamma$ to that reading's absolute allowance, since any detected fraction is in $[0,1]$. This includes leakage into other frequencies when the detector observable is defined over that range. Relative gain errors, detector mismatch, cross talk and any uncertainty in the energy mapping need simultaneous calibration too.

An absolute .001 power error is one part per thousand of incident power, about .00435 dB near unity. It is an input requirement. The stepped illumination and sharp band separation may be demanding. The RF mapping describes a complex envelope. No real-frequency synthesis, laboratory accuracy, validated electronic scattering model or thermal engine measurement is claimed. The test cannot establish the conductances, bath identity, reciprocity, bias or state independence that it assumes. No conclusion about a failed screen follows.

## 10. Replay

Use Python 3.11 or later with assertions enabled. The certificates use the standard library. The direct benchmark is loaded from the sibling matched-heat directory, or set TRANSPORT_ROOT to its parent. The first command regenerates the weight table.

~~~sh
python3 -B weights.py
python3 -B verify.py
python3 -B local.py
python3 -B witness.py
python3 -B adverse.py
python3 -B readout.py synthetic_three.csv
python3 -B readout.py synthetic_single.csv
~~~

The optional [diagnostic](simulate.py) requires NumPy and SciPy. It computes synthetic readings for (8) with $n=7$, $\delta=.0005$ and $\alpha=.00005$ by two orders of Gauss quadrature, reruns the reader and checks rejection at enlarged uncertainty. The formal results rely on the interval checks above. The examples are synthetic. This is an AI-assisted proof proposal for independent review.
