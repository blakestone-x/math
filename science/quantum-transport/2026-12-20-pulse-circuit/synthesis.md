# A resonator prescription and a necessary loss bound

The [real-signal RF target](rf.md) admits a component-level Foster synthesis. Its network has 24 parallel LC resonators, two additional capacitors, two additional inductors and ideal transformers. The target is an analog test of a spectral routing law. It does not include thermalizing probes. All tests here are mathematical or synthetic.

A separate result gives a first check on the planned experiment. Under the damping hypothesis below, **passing the two central readings requires a common amplitude decay floor below $2\pi\cdot481$ per second**. This applies even if the resonator arrangement is changed. At 5 GHz the equivalent reference quality factor must exceed 5.19 million. A floor is a bound from below on every decay rate in the stated normalization. Individual rates may be higher.

## 1. Loss test for any number of modes

Write $H$ for a transfer amplitude in engineering phasors. Suppose
$$
 H(f)=h(\eta+i f),\qquad |h(s)|\le1\quad(\Re s>0)
$$
for analytic $h$, with $f,\eta$ in Hz and $\eta>0$. This includes a common positive damping floor of $2\pi\eta$ in passive energy coordinates. For example, in a finite state model with storage $\|u\|^2$, adding $-2\pi\eta u$ shifts the transfer argument by this amount in angular frequency. It suffices that removing that damping keeps the model passive, including its port couplings. An additional undamped delay path can invalidate the hypothesis. No estimate from a list of loaded resonance linewidths alone is used.

Suppose the central readings in [the two-tone test](rf.md) both pass. Under those error budgets, some frequency in the first 50 Hz band has $|H|<a=0.045$ and some frequency in the second has $|H|>b=0.99395$. Indeed $0.99a^2>0.002001$ and $b^2<0.98795$. Nonnegative normalized power averaging preserves these implications. For the corresponding values $u,v$, the smallest possible pseudohyperbolic distance at fixed radii is attained with equal phases. The Schwarz–Pick inequality for the right half-plane therefore gives
$$
 \frac{b-a}{1-ab}<
 \left|\frac{v-u}{1-\bar u v}\right|
 \le \frac{|f_2-f_1|}{\sqrt{(f_2-f_1)^2+4\eta^2}}
 \le \frac{8306}{\sqrt{8306^2+4\eta^2}} .
$$
Thus $\eta<481$ and $5\times10^9/(2\eta)>5.19\times10^6$. This is a necessary condition only.

## 2. How to use the table

Set $f_0=5$ GHz, $\omega_0=2\pi f_0$, $Z_0=50$ ohms and normalize angular Laplace frequency by $\omega_0$. Thus $s=i f/f_0$ on the measurement axis. Define
$$
    C_*=(Z_0\omega_0)^{-1},\qquad L_*=Z_0/\omega_0.
$$
These are about 0.637 pF and 1.592 nH. For each row of [turns.csv](turns.csv) connect the specified element across a reference winding.

* A C row takes $C_*$.
* An L row takes $L_*$.
* An LC row with frequency ratio $x_j$ takes $C_*$ in parallel with $L_*/x_j^2$.

For a row with column vector $n=(n_L,n_A,n_B,n_R)^T$, use one additional series winding on each port with nonzero ratio. Use the given signed voltage ratios to the reference winding, reversing the orientation for negative values. The ideal transformer equations mean port currents $I$ drive element current $n^T I$ and an element voltage $v$ contributes $nv$ to port voltages. Sum contributions by connecting the windings in series on each port. Thus the dimensionless impedance is
$$
 Z(s)=\frac{K_0}{s}+s K_\infty+\sum_{j=1}^{24}\frac{s n_j n_j^T}{s^2+x_j^2},
 \quad S=I-2(I+Z)^{-1}.                                               \tag{1}
$$
Here $K_0,K_\infty$ are sums of $nn^T$ over C and L rows respectively. The ideal inductors and capacitors are positive. No negative storage or controlled power source is required.

The table specifies a numerical circuit. It contains extreme ratios, and two resonator frequencies near 5 GHz are separated by about 2.54 Hz. The 29 decimal places are for reproducibility. Physical winding resolution, losses, coupling errors and parasitics remain unverified. The sufficient error bound below is conservative.

## 3. Why there are exactly 24 positive resonances

Use the upper-half-plane matrix $S_u$ of [the RF construction](rf.md), with dimensionless argument $x=f/f_0$. The engineering transfer is $S(s)=S_u(i s)$, so $S(i x)=\overline{S_u(x)}$ for real $x$. Set
$$
 X=x^2=1+\nu t,\quad \nu=2F/f_0=1/250,\quad
 P=t^2-100 X,\quad W=k t,\quad c=\sqrt5 .
$$
After clearing the central denominator with $x^{10}$ the numerator entries are $P^5,i x^5W^5$ and the denominator is
$$
 \begin{aligned}
 D_0&=P^5+X H+i x J,\\
 H&=-(3+c)P^3 W^2+(1+c)X P W^4,\\
 J&=(1+c)P^4 W-(3+c)X P^2 W^3+X^2 W^5 .
 \end{aligned}
$$
Write the dimensionless monic side denominators as $d_1=A+i x B,d_2=C+i x D$, with $A,C$ of degree 4 and $B,D$ of degree at most 3 in $t$. For a side factor, separate an orthogonal rotation from the scalar phase $\overline{d_i}/|d_i|$. On each side write the two real rotation parameters as $l_i=p_i/|d_i|,u_i=q_i/|d_i|$, using the polynomials with $f_0^8$ scaled out.

Conjugation by these orthogonal matrices gives two lead eigenvalues $-\overline{d_i}/d_i$ and a central two-by-two block $M$. The block is the central matrix multiplied on both sides by the diagonal matrix of the two phases. Put $G=D_0 d_1 d_2$. Direct multiplication yields
$$
 \det M=\bar G/G,\qquad \det(I-M)=2XQ/G,
 \qquad Q=HAC-(2P^5+XH)BD-J(AD+BC).
$$
For example $XQ=\Re G-P^5\Re(\bar d_1d_2)$. All denominators are nonzero on the real line. Thus the nonzero finite real resonances of the Cayley impedance $(I+S)(I-S)^{-1}$ arise where $A,C$ or $Q$ vanish. Their degrees are at most $4,4,16$. The [integer checks](count.py) prove disjoint sign brackets for 24 such roots in $t$, all with $X>0$. Hence each root is simple and no further roots exist. The determinant formula for $I-S_u$ is a rational identity by continuation, and the denominators have no upper-half-plane zeros. Real-signal symmetry and losslessness give $S(-s)=S(s)^{-1}$ by symmetry of the matrix, so the impedance is an odd real rational matrix. This also excludes additional left-half-plane impedance poles.

## 4. Residues and endpoint elements

At a positive resonance $x_j$, let the simple eigenvalue equal one with derivative $i\alpha$ in $S_u(x)$. Let $w$ be its real unit vector. Such a vector exists because the real and imaginary parts of the symmetric unitary matrix commute. The impedance has residue $2ww^T/\alpha$ at $s=-i x_j$. The same residue occurs at the conjugate pole. Thus $n_j=2w/\sqrt{\alpha}$ in (1).

For a lead eigenvalue the unit vector is $(l_i,-u_i)$ on the corresponding lead and probe in that order. The velocity is
$$
 \alpha=\sum_{z:d_i(z)=0}\frac{-2\Im z}{|x_j-z|^2}.
$$
For a central eigenvalue define $h=\Im G/x$. At the root $h$ is nonzero. The eigenprojector of $M$ is $(MG-\bar G I)/(2 i x h)$. Hence its entries are
$$
 \Pi_{11}=\frac{1+P^5(AD-BC)/h}{2},
 \quad \Pi_{22}=1-\Pi_{11},
 \quad \Pi_{12}=\frac{X^2 W^5 |d_1d_2|}{2h}.
$$
Take a unit generating vector $(v_1,v_2)$ of this projector by taking the positive square root of the larger diagonal and dividing the off-diagonal by it. Then $w=(u_1v_1,l_1v_1,l_2v_2,u_2v_2)^T$. Differentiating $\det(I-M)$ at the root gives
$$
         \alpha=\frac{2 X}{\nu h}\frac{dQ}{dt}.
$$
The checker verifies strict positivity of $\alpha$ for every branch.

At zero and infinity each rotation tends to the identity with off-diagonal terms of second order in $x$ or $1/x$. The central pair tends to the identity with mixing of fifth order. Its common diagonal is $1+i(1+c)k\nu x+O(x^2)$ at zero and $1-i(1+c)k\nu/x+O(x^{-2})$ at infinity. The leads tend to $-1$. Thus there is only a simple impedance pole at each endpoint, with each coefficient supported on the probe pair and diagonal. For probe $i$ the nonzero turns are
$$
 n_i=\sqrt{\frac{2}{(1+c)k\nu+
       \sum_{z:d_i(z)=0}(-2\Im z)/|z|^p}},
 \quad p=2\ \text{for C},\quad p=0\ \text{for L}.
$$
This follows by expanding $\bar d_i/d_i$ at both endpoints. Having accounted for all poles, oddness removes any constant remainder, which proves the exact version of (1).

## 5. Exact checks with finite decimals

[Synthesis](synthesis.py) uses mpmath for guesses. [The checker](count.py) uses integer intervals on the $10^{-110}$ grid, rounding outwards on multiplication, reciprocal and square root.

First isolate the four lower roots with positive real part of each side. Set $U=(f_i/f_0)^2$ for the corresponding side center. At the proposed centers in the $x$ plane evaluate
$$
 p=(x^2-1)^2(x^2-U)^2,\qquad
 q=x^2[(a\nu)^2(x^2-U)^2+(2b\nu U/(1+U))^2(x^2-1)^2].
$$
Here $a,b,k$ are the constants of [the mathematical circuit](rational.md). For one sign the residual of $p\pm i q$ is below $10^{-82}$ and its derivative exceeds $10^{-16}$ in modulus. The second derivative has modulus below $10^6$ for $|x|\le2$ by the displayed coefficients and $0.98<U<1.02$. A disk of radius $10^{-64}$ lies inside that region. Its linear term dominates the residual and Taylor remainder on its circle. Rouché's theorem gives one root. The four disks are disjoint and lie strictly in the required quadrant. Reflection and degree exhaust the monic side factor.

Next the checker forms $A+i xB$ and $C+i xD$ from products of
$X-|z|^2-2 i x\Im z$ over the four positive-real-part roots per side. It evaluates signs for $A,C,Q$ at both ends of disjoint brackets of radius $10^{-47}$ in $t$. Straight interval arithmetic, including the product rule for $dQ/dt$, now encloses all ratios and all signed turns. Every decimal in the table has absolute error below $10^{-29}$. This statement is about dimensionless quantities.

## 6. Uniform accuracy including at impedance poles

The challenge is to control scattering errors even where individual terms of (1) diverge. Use normalized real state matrices and the spectral norm. Let $E$ select the two probe coordinates and $P_0=I-E^T E$. Let $D$ be diagonal with entries inverse to the two positive L turns. Construct a $50\times4$ matrix $W$ starting with the two C rows. Append two rows $n_j^T,0$ per LC branch. The skew matrix $J$ is zero on the first two coordinates and has blocks with first row $(0,x_j)$ and second row $(-x_j,0)$. Define
$$
 \begin{aligned}
 A&=\begin{pmatrix}
 J-WP_0W^T&W E^T D\\
 -D E W^T&-D^2
 \end{pmatrix},
 & B&=\begin{pmatrix}WP_0\\D E\end{pmatrix},
 & C&=\begin{pmatrix}WP_0\\-D E\end{pmatrix},\\
 R&=(sI-A)^{-1},
 &S&=I-2P_0+2 C^T R B .
 \end{aligned}                                                     \tag{2}
$$
For incident vector $a$, write the state $RBa=(u,y)$. Set $i=P_0(a-W^Tu)+E^T D y$. Then $(sI-J)u=W i$ and $sy=D E(a-W^T u-i)$. These give $a=(I+Z)i$ and $Sa=a-2i$, proving (2).

The identity $A+A^T=-2BB^T=-2CC^T$ and $C=-B(I-2P_0)$ give
$$
 \det S=\det(I-2P_0)\frac{\det(sI+A^T)}{\det(sI-A)}.
$$
The known determinant has 52 poles, so no factors cancel. Let $d=\sum 1/(-\Re\lambda)$ over eigenvalues of $A$, counting multiplicities. We have $d<6\times10^7$. Indeed at least 16 of the 32 side poles have $-\Re\lambda>10^{-6}$ and all exceed $4\times10^{-7}$ by the interval checks. The 20 central poles have $-\Re\lambda>4\times10^{-5}$. To see this, solve $e-100/e=k\xi$ followed by $x-1/x=\nu e$, where $\xi$ is a lower root used in the central stage. The triangle inequality gives $9.8<|e|<10.2$ and $|x|>0.95$. Taking imaginary parts and using $-\Im\xi>0.30$ yields the claimed $-\Im x$ bound.

For $s$ imaginary the Hermitian part $H=(R+R^*)/2$ equals $R^*CC^TR=RBB^TR^*$, with trace at most $d$. Hence $\|C^TR\|,\|RB\|\le\sqrt d$. In a unitary Schur basis of $R$, every strictly upper entry has squared modulus at most $4H_{jj}H_{kk}$ by positivity. The diagonal absolute values sum to at most $d$. This proves $\|R\|\le\|R\|_F\le\sqrt3 d<2d$.

If $A$ changes by norm at most $r$, and $B,C$ each by at most $e$, with $2dr<1$, the resolvent identity gives
$$
    \|\Delta S\|\le
     \frac{2(dr+2\sqrt d\,e+2d e^2)}{1-2dr}.
$$
For example the term due to changing $A$ alone uses $C^TR\,\Delta A\,(I-R\Delta A)^{-1} R B$. Power fractions change by at most twice this bound for passive circuits.

The nonzero C and L turns lie between 20 and 30. All LC turns lie below one in modulus. Thus $\|W\|<50$ and $\|D\|<0.05$. With the displayed table precision $\|\Delta W\|\le10^{-28}$, $\|\Delta D\|<10^{-30}$ and $\|\Delta J\|\le10^{-29}$. Applying (2) gives $r=2\times10^{-26}$ and $e=2\times10^{-28}$ as upper bounds. Consequently every power error is below **$5\times10^{-18}$ at every real frequency**, relative to the ideal 52-pole routing.

The same calculation allows an additional passive change to $A$ alone of norm at most $3\times10^{-12}$, giving a total power error below **0.00076** using $r=3.1\times10^{-12}$. Examples include independent shifts of each LC resonance by at most 0.015 Hz with turns fixed, or diagonal damping of each normalized state by at most this dimensionless amount. For combined changes use the joint norm limit. These are sufficient tolerances under the model. Applying the original measurement criteria without changing them requires counting the extra error within the stated budget.

## 7. Reproduce

Keep [rf.py](rf.py), [synthesis.py](synthesis.py), [count.py](count.py) and [turns.csv](turns.csv) together. Use Python 3 with mpmath.

~~~sh
python3 -B synthesis.py
~~~

Compare [synthesis.txt](synthesis.txt). In a separate directory without a table, the same command with the extra flag `--write` generates it. A separate numerical comparison uses adjugate eigenvectors and numerical derivatives of the original matrix. It compares (1) to the scattering target at 31 samples and does not enter the proof.
