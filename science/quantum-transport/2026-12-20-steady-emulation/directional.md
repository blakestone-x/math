# Directional transport. Stable realization of time averages

**Proposed analytic result.** Allow measurable, time-independent unitary routing, including directional routing, with one mode at each of two fixed Fermi leads. The number of floating probes and their mode counts may be arbitrarily large but must be finite in each device. Every mean pair of particle and energy currents from a compact positive-temperature autonomous trajectory can be realized at a **locally exponentially stable steady state** of another device with the same leads. This includes periodic solutions and limits along subsequences of longer and longer records.

The construction preserves the external means. It can change the circuit, probe states and resource counts. We do not assert preservation of the waveform, stability basin, thermalization time, pole degree, or a particular engineering implementation. In this appendix the steady emulator can use many modes per probe and nonsmooth energy selection. The proof below includes the stationary entropy criterion and its stability enhancement.

## 1. Model, signs and inventories

Set $k_B=h_{\rm Planck}=1$. Write $c=\pi^2/3$, $z=(1,E)$, $y_i=(\mu_i/T_i,-1/T_i)$, $\ell_i=y_i\cdot z$ and $f_i=\sigma(\ell_i)$ with $\sigma(u)=(1+e^{-u})^{-1}$. All energies are real. A transmission total $t_{ij}(E)$ describes arrival at $i$ from $j$. Both its row and column sums at terminal $i$ are the mode count $n_i$. Leads $H,C$ have $n_H=n_C=1$. Let

$$
 j_i=\sum_j t_{ij}(f_i-f_j),\qquad
 J_i=(I_i,U_i^{\rm out})=\int z j_i\,dE,\qquad
 Q_i=U_i^{\rm out}-\mu_i I_i.
$$

All currents point out of the specified reservoir. A probe $p$ has constant density $a_p>0$ and inventories $X_p=a_p M(f_p)$, with $\dot X_p=-J_p$. Put $b(E)=\mathbf 1_{E<0}$ and $s(u)=-u\log u-(1-u)\log(1-u)$. For a Fermi function $f$ of state $(\mu,T)$,

$$
 M(f)=\int z(f-b)\,dE=(\mu,(\mu^2+cT^2)/2),\qquad
 S(f)=\int s(f)\,dE=cT .
$$

These formulas follow by translation from $\mu=0$, particle-hole symmetry and the integral $\int_0^\infty \log(1+e^{-x})\,dx=\pi^2/12$ by the alternating series. In particular the gradient of $a_p S(f_p)$ in $X_p$ is $-y_p$. Hence

$$
 \frac{d}{dt}a_p S(f_p)=y_p\cdot J_p .
$$

Assume the trajectory stays in a compact subset of finite potentials and strictly positive temperatures. The moment, entropy and relative entropy integrands below have uniform integrable tails by exponential decay after subtraction of the common filled sea. An overbar denotes the chosen limiting time average. Additional bounded averages may be taken along a further subsequence without changing the prescribed means. For a periodic solution one period suffices.

## 2. The exact criterion for mean currents

For each lead $i$, the incoming occupation is $g_i=\sum_j t_{ij} f_j$. Its moment representative is the unique Fermi state having moments $M(g_i)$. Indeed, if $u=\int (g_i-b)$, its second moment exceeds $u^2/2$ by the strictly positive integral of $(E-u)(g_i-\mathbf 1_{E<u})$. This also holds for limiting mean moments. The uniform occupation bounds on any compact energy interval keep them away from the step boundary, since $u$ stays bounded and $0<g_i<1$ uniformly there. Denote by $F_i$ the fixed Fermi state with moments

$$
 M(F_i)=M(f_i)-\overline{J_i}.
$$

Conservation and the vanishing mean probe inventory derivatives give $\sum_{i=H,C} M(F_i)=\sum_{i=H,C}M(f_i)$. Write

$$
 B=\sum_{i=H,C}\big[S(F_i)-S(f_i)\big].
$$

**Criterion.** Such positive-temperature target states with equal total moments are realizable by a locally stable steady directional device when $B>0$. If $B=0$, they are realizable exactly when they permute the two input states. No mean record as above gives $B<0$.

For necessity let $d(u\Vert v)$ be binary relative entropy, so

$$
 d(u\Vert v)=s(v)-s(u)+\operatorname{logit}(v)(v-u).
$$

Set $F_p=f_p(t)$ on the probe rows only. Row and column sums, followed by the inventory identity, give

$$
 \begin{aligned}
 \mathcal R_F(t)&:=\sum_{ij}\int t_{ij}d(f_j\Vert F_i)\,dE \\
 &=B+\sum_{i=H,C} y(F_i)\cdot [M(F_i)-M(g_i)]
 +\frac{d}{dt}\sum_p a_p S(f_p).
 \end{aligned}
$$

Thus $\overline{\mathcal R_F}=B\ge0$. For equality, choose snapshots with $\mathcal R_F\to0$ and a subsequence on which all probe states converge. Continuity gives a zero residual at the limiting snapshot. At almost every energy all positive transmissions carry an input equal to the receiving target occupation. Therefore the two multisets of input and target occupations with mode multiplicities agree. Cancel the probe entries. The two fixed lead targets must permute their inputs, because distinct affine logits can agree at only one energy. Reflection or a direct swap achieves either permutation, with no probe required. On a periodic record, equality forces every probe current to vanish identically by continuity. In particular any nonconstant orbit has strict slack.

## 3. A power identity for the entire waveform

Write $(\mu_i-I_i(t),Z_i(t))$ for the *instantaneous* Fermi representative of $g_i$. Then $c Z_i^2=c T_i^2-2Q_i-I_i^2$. Use these instantaneous targets instead of $F_i$ on the lead rows in $\mathcal R_F$ and denote the resulting nonnegative sum by $\mathcal R(t)$. The moment correction vanishes identically, so

$$
 \mathcal R=c\sum_{i=H,C}(Z_i-T_i)+\frac{d}{dt}\sum_p a_p S(f_p).
$$

Take $T_0=(T_H+T_C)/2$ and $P=-\sum_{i=H,C}\mu_i\overline{I_i}$. Summing the moment identities, using $\sum_{i=H,C}\overline{U_i^{\rm out}}=0$ and expanding the squared deviations gives the exact formula

$$
 \boxed{\displaystyle
 P+\frac12\sum_{i=H,C}\overline{I_i^2}
 +\frac c2\sum_{i=H,C}\overline{(Z_i-T_0)^2}
 +T_0\,\overline{\mathcal R}
 =\frac{\pi^2}{12}(T_H-T_C)^2 .}
$$

The two instantaneous lead currents need not sum to zero. Both matter in the variance penalty. At voltage $V=\mu_C-\mu_H>0$ the current term equals $(P/V)^2+\tfrac12\sum_i\operatorname{Var}(I_i)$. For a periodic waveform, the variance of each current equals the sum of the squared complex Fourier coefficients over all nonzero integer frequencies. These are deterministic current variations.

**Sharpness of the steady ceiling.** For $T_H>T_C$ and fixed $V>0$, the positive root of $P+(P/V)^2=c(T_H-T_C)^2/4$ is the exact unrestricted supremum. To approach it take any smaller positive $P$, put $I=P/V$, and choose target potentials $\mu_H-I,\mu_C+I$ with common temperature

$$
 Z=\sqrt{(T_H^2+T_C^2)/2-(P+I^2)/c}>T_0 .
$$

The total moments agree and $B>0$. The construction below gives a stable realization. The root itself would force equal target temperatures $T_0$ and $B=0$, impossible by the permutation criterion. Taking $V\to\infty$ yields the right side of the boxed identity as the global supremum. No optimal coefficient for an imposed nonzero waveform is claimed.


## 4. Directional chains with a coercive three-dimensional restriction

It remains to prove sufficiency and stability for $B>0$. Work in natural coordinates, with the Jacobian always taken for **outgoing** probe moments. At a fixed lead $i$, introduce probes indexed by $j=0,\ldots,K$ with states

$$
 y_{ij}=(1-j/K)y_i+(j/K)y(F_i).
$$

All inverse temperatures remain positive. Route one mode in a full-line directed cycle from the lead through probes $0,1,\ldots,K$ in that order and back to the lead. Repeat independently for the other lead. This unitary permutation gives the prescribed external returns exactly. In each chain suppress $i$ in formulas. Write $f_j$ for the successive probe occupations and $f_{-1}=f_0$ for the lead. The internal outward demands still needed at these probes are

$$
 b_j=\int z(f_{j-1}-f_j)\,dE .
$$

The two chains together give $\sum b_j=0$ and

$$
 B_K=\sum y_j\cdot b_j\longrightarrow B .
$$

In fact each summand equals $S(f_j)-S(f_{j-1})-\int d(f_{j-1}\Vert f_j)$. The total relative entropy loss is $O(K^{-1})$ by the quadratic Taylor bound for $\log(1+e^\ell)$ along the segments. The second derivative is bounded by $C e^{-\gamma|E|}$ and the logit steps by $C(1+|E|)/K$ for constants independent of $K$.

For a perturbation $w_j$ in natural coordinates set $u_j=w_j\cdot z$ and $g_j=f_j(1-f_j)$. The Jacobian quadratic of one directed chain at an energy is

$$
 g_Ku_K^2+\sum_{j=0}^{K-1}g_j u_j(u_j-u_{j+1}).
$$

This follows by differentiating the outgoing current $f_j-f_{j-1}$ with the lead held fixed and regrouping the terms. Restrict all probe perturbations to the form

$$
 w_j=d+r y_j,\qquad d\in\mathbb R^2,\quad r\in\mathbb R,
$$

with the same $d,r$ in both chains. For $\lambda=d\cdot z$, the sum after the endpoint term converges to

$$
 r\int_{\ell(F_i)}^{\ell_i}(\lambda+r\ell)\sigma'(\ell)\,d\ell
 =r\lambda(f_i-F_i)+r^2[s(F_i)-s(f_i)] .
$$

Here $s'(\sigma(\ell))=-\ell$. The bound $C(1+|E|)^2e^{-\gamma|E|}$ dominates the absolute Riemann sums uniformly on the parameter unit sphere. Integrated convergence holds in quadratic-form norm, for example by polarization in the three parameters. The mixed term cancels across the two leads by the total moment equality. Consequently the integrated restricted quadratic tends to

$$
 r^2 B+\sum_{i=H,C}\int F_i(1-F_i)
        [d\cdot z+r\ell(F_i)]^2\,dE .
$$

This is positive definite. Its vanishing would give $r=0$, followed by $d=0$ since a nonzero affine function cannot vanish on an interval. Fix one finite $K$ large enough that both $B_K$ and the restricted quadratic are strictly positive. All remaining limits are taken with this $K$ fixed.

## 5. Balancing without sacrificing the restriction

Adjoin two anchors $L,R$ with zero demands. Take two distinct positive inverse temperatures $\beta_L,\beta_R$ different from every old inverse temperature. Choose $u>0$ and set

$$
 y_L=(u+\beta_L E_0,-\beta_L),\qquad
 y_R=(-u+\beta_R E_0,-\beta_R).
$$

For generic $E_0$ the anchors are noncollinear with each old point. Indeed their joining line has horizontal coordinate at height $-\beta$ equal to $\beta E_0$ plus a constant independent of $E_0$. Each old point excludes at most one choice. At $E_0$ the anchor logits are $u,-u$, so their logistic derivatives coincide.

Take a graph consisting of the anchor pair and both edges from each old probe to the anchors. Call these the fast edges and let $m$ be their number. On **separate modes** also put a single reciprocal exchange on the anchor pair supported on a narrow fixed interval about $E_0$. Scale its constant transmission to spend exactly $B_K-m\epsilon>0$ of dot budget, where each fast edge will spend $\epsilon$. The dot budget of an exchange oriented from $a$ to $b$ with total transmission $t$ means

$$
 (y_a-y_b)\cdot v,\qquad v=\int z\,t(f_a-f_b)\,dE .
$$

The budget per unit transmission is strictly positive on the chosen interval. For $w_i=d+r y_i$, the extra anchor exchange contributes a quadratic that, as its width shrinks, tends to

$$
 (B_K-m\epsilon)
 \frac{2u\,\sigma'(u)}{\sigma(u)-\sigma(-u)}\,r^2 .
$$

Indeed its integrand is $t(u_L-u_R)(g_Lu_L-g_Ru_R)$ in the perturbation notation of Section 4. At the center the second factor after $t$ is $\sigma'(u)$ times the first difference. Divide by the strictly positive dot-budget density there to obtain the limit. Convergence is uniform for small $\epsilon$ on the parameter unit sphere. Fix a positive width small enough that the chains and this extra exchange together remain uniformly positive definite on the restriction. The amplitude and all moments on this fixed interval stay bounded as $\epsilon\downarrow0$.

Subtract the resulting outward moments from the anchor demands. The total demand is still zero and its dot sum with the natural vectors is $m\epsilon$. Orient the fast edges arbitrarily. Put $d_e=y_a-y_b$ on $e=(a,b)$ and first assign the vector $\epsilon d_e/\|d_e\|^2$ at $a$ and its negative at $b$. We can add arbitrary multiples of a vector perpendicular to $d_e$ without changing that edge's budget. At each old probe the two perpendicular directions are independent by noncollinearity, so solve its two moment equations. The two anchor residuals now sum to zero and have zero combined dot sum. Therefore their difference is perpendicular to $y_L-y_R$, and the anchor edge solves the remaining equations. All assigned vectors $v_e$ are uniformly bounded since this is a fixed finite linear system.

### Realizing the fast edges

Each difference is $d_e=D_e(-x_e,1)$ with $D_e\ne0$. Write $s=E-x_e$, $v_e=(J,U)$, so $D_e(U-x_eJ)=\epsilon$. On the nearby bands $f_a-f_b=D_e s k_e(E)$, where $k_e$ is a positive continuous averaged logistic derivative. We need

$$
 \int t k_e s\,dE=J/D_e,\qquad
 \int t k_e s^2\,dE=\epsilon/D_e^2 .
$$

Use constant nonnegative transmissions on $s\in[-2w,-w]$ and $s\in[w,2w]$ with $w=\alpha\epsilon$. The two first-to-second ratios bracket the interval $[-1/(2w),1/(2w)]$. Choose $\alpha>0$ fixed so small that $D_e J/\epsilon$ lies strictly inside this interval for every edge. Split the second moment by convex interpolation to obtain the first. Since $k_e$ is bounded above and below by positive constants there, $\int t\,dE$ lies between positive constants times $1/\epsilon$ and the maximum amplitude is $O(\epsilon^{-2})$.

All these transmissions require finitely many modes at each fixed $\epsilon$. A bounded total transmission $t$ can be implemented by $N\ge\sup t$ separate two-mode blocks with probability $p=t/N$ and real orthogonal rows $(\sqrt{1-p},\sqrt p)$ and $(\sqrt p,-\sqrt{1-p})$. Allocate separate blocks on each link. Their direct sum with the two directed cycles is measurable and unitary. All choices are fixed at design time and remain unchanged as the reservoir states evolve.


## 6. Stability of the completed network

Let $A$ be the Jacobian of all outgoing probe moment vectors in the natural coordinates. Write $u_i=w_i\cdot z$ for an arbitrary perturbation. Each fast edge contributes to $w^\top A w$ the integral of

$$
 t\left[
 \frac{g_a+g_b}{2}(u_a-u_b)^2+
 \frac{g_a-g_b}{2}(u_a-u_b)(u_a+u_b)
 \right] .
$$

On its two bands $g_a-g_b=O(\epsilon)$ and $g_a+g_b$ is bounded below by a positive constant. Also $z=(1,x_e)+O(\epsilon)$. Thus the form differs in norm by $O(1)$ from the positive form

$$
 \sum_{e=(a,b)}
 \left(\int t\frac{g_a+g_b}{2}\,dE\right)
 \big[(w_a-w_b)\cdot(1,x_e)\big]^2 ,
$$

whose coefficients are bounded below by a fixed positive multiple of $1/\epsilon$. Its nullspace consists exactly of $w_i=d+r y_i$. Indeed the projected differences vanish precisely when $w_a-w_b$ is parallel to $y_a-y_b$ on every fast edge. The anchor pair fixes a common dilation and translation on its two vertices. After subtracting that field, each old vertex must be parallel to two independent directions and therefore vanishes.

On this nullspace the actual fast quadratic is $O(\epsilon)\|w\|^2$, since $u_a-u_b=rD_e(E-x_e)=O(\epsilon)\|w\|$ there. The chains and fixed-width anchor exchange have bounded norm on the full space and a uniformly positive lower bound on the nullspace by Sections 4 and 5. In the orthogonal splitting into this space and its complement, the symmetric part of $A$ therefore has a positive slow block bounded away from zero, bounded off-diagonal blocks and a fast block bounded below by a constant times $1/\epsilon$ for small enough $\epsilon$. The Schur complement is positive definite.

Finally the inventory Jacobian in natural coordinates is block diagonal with blocks

$$
 C_p=a_p\int zz^\top f_p(1-f_p)\,dE>0 .
$$

The linearized dynamics at the exactly balanced state have generator $-C^{-1}A$, similar to $-C^{-1/2} A C^{-1/2}$, whose symmetric part is negative definite. Local smoothness follows by differentiation under the integral with exponentially decaying tails. The equilibrium is locally exponentially stable for every choice of positive constant densities. The proof gives neither a uniform rate as resources increase nor a global attraction statement.

## Context and scope

The stationary entropy construction is developed from the 17 December 2026 project draft *A sharp power limit for thermoelectrics with floating electron reservoirs* (Power-Frontier). The argument here spells out how to preserve a positive Jacobian restriction during the directional construction, how to balance the remaining currents stably, and how to apply it to time averages. For the two-terminal elastic comparison and restricted relaxation models see R. S. Whitney, [Physical Review Letters 112, 130601 (2014)](https://doi.org/10.1103/PhysRevLett.112.130601) and [Physical Review B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425). An autonomous trajectory in this proof has fixed scattering and evolves through the probe inventories alone. The waveform identity concerns deterministic output variations. It is separate from statistical current-noise bounds and from externally driven Floquet transport.

AI-assisted mathematical research draft for independent review. No hardware validation, discovery priority or independent peer review is asserted.
