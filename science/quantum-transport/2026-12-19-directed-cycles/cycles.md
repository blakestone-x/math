# Directed four-cycles defeat the independent-probe capacity bound

**Proposed analytic counterexample.** The reciprocal bound of two direct channels for independent probes fails with directional unitary scattering. With one mode per terminal, two external leads and **four floating probes**, the near-Carnot power coefficient is greater than $2.08789K_*$. There are no transmissions between distinct probes, and each separately conserves particles and energy. A concrete rational example gives $2.07856867K_*$ or more. A larger family gives the following lower bounds.

| Number of floating probes | Lower bound on the coefficient divided by $K_*$ |
|---:|---:|
| 4 | 2.08789 |
| 6 | 2.108485 |
| 22 | 2.125748 |
| Supremum over finite counts | 2.12729953 |

Every entry is a strict lower bound. None is an upper limit. The mechanism uses a directed four-cycle to return energy to the probes in a band below the lead crossing. Removing that band destroys the two moment balances. The probe count here is a sufficient count. Whether two or three independent probes can violate the same bound remains open in this argument.

## 1. Normalization and comparator

Fix $T_H>T_C>0$, $\mu_H=0$, $\mu_C=V=(T_H-T_C)v$, $h=k_B=1$. Put $U=T_Hv$, $c=1/T_C-1/T_H$, $F(x)=(1+e^x)^{-1}$, $g=-F'$, $x_i=(E-\mu_i)/T_i$, $f_i=F(x_i)$. Choose $v>0$ maximizing

$$
 K(v)=\tfrac98 V c U^2 g(v),\qquad K_*=K(v).
$$

The maximizing $v$ solves $v\tanh(v/2)=3$. Let $j_i$ be the terminal's emitted occupation minus its return. In particular a permutation arrow $j\to i$ gives $j_i=f_i-f_j$. Require $\int (1,E)j_i\,dE=0$ separately at each probe. Let $I=\int j_H$, $Q=\int E j_H$, $D=Q-UI$ and $P=VI$. The relative Carnot deficit is $\delta=D/Q$. The reciprocal independent-probe theorem gives a coefficient of $2K_*$ for one mode in each external lead and at least two probes. This is also the capacity-factor prediction $B=2$ in that setting. Here only the reciprocity assumption changes.

For a small energy scale $L>0$, write $t=(E-U)/L$ and parameterize Fermi arguments as $x_i=x_H+cL z_i(t)$, where $z_H=0$ and $z_C=t$. Any affine $z_i$ with slope between zero and one gives a positive-temperature probe. On any fixed bounded interval of $t$, a permutation arrow $j\to i$ gives

$$
 \frac{f_i-f_j}{c L g(v)}=z_j(t)-z_i(t)+O(L).
$$

Thus the leading particle and shifted-energy moments, after dividing by $cg(v)L^2$ and $cg(v)L^3$, respectively, are the integrals of $(1,t)$ times this limiting density. Call the normalized leading hot moments $I_0,D_0$. For $I_0,D_0>0$ the resulting coefficient is
$$
 \lim_{L\downarrow0}\frac{P}{K_*\delta^2}
 =\frac89\frac{I_0^3}{D_0^2}\ \ge\ 6(I_0-D_0).
 \tag{1}
$$
The inequality follows from $(2I_0-3D_0)^2(I_0+3D_0)\ge0$. The constructions below have smooth divided moments at $L=0$ and $\delta=(D_0/(UI_0))L+O(L^2)$, so every sufficiently small prescribed positive gap is attained.

## 2. Two probes for the central interval

Use probes $P_0,R_0$ referenced to $C,H$ respectively. On a central interval $J$ in $t$, swap $H,P_0$ and $C,R_0$. On the fixed physical band $E-U\in[-3,-1]$, swap $C,P_0$ and $H,R_0$. These bands are disjoint from each other and from the other narrow intervals when $L$ is sufficiently small. Reflect every otherwise unused mode.

For each probe add an unknown affine perturbation $a+b(E-U)$ to its reference logit. At $L=0$ zero perturbation balances it. The derivative in $(a,b)$ of the two outgoing moments against $u=(1,E-U)^\top$ is $-\int_{-3}^{-1} g(x_{\rm ref})uu^\top\,d(E-U)$, negative definite. The forcing at the reference state from $J$ is $O(L^2)$ since the external occupations coincide at $U$. By the implicit function theorem both exact balances hold for smooth perturbations of order $L^2$. Positive temperatures persist. By the balance at $R_0$ replace the two physical hot moments on its broad band by its two outgoing moments on $J$. Thus the central construction contributes
$$
 2\int_J (1,t)t\,dt
$$
to the normalized leading hot moments. One of the two contributions comes from the broad contact.

## 3. An additional pair of probes and a directed band

Use $A,B$ with $z_A=u(t)=a+st$ and $z_B=w(t)=t-u(t)$, $0<s<1$. On three mutually disjoint intervals $X,Y,Z$ outside $J$ use the following operations. The columns give the leading densities at unit transmission.

| Band | Routing | $H$ | $A$ | $B$ |
|---|---|---:|---:|---:|
| $X$ | $HA$ and $BC$ swaps | $u$ | $-u$ | $u$ |
| $Y$ | $HB$ and $AC$ swaps | $w$ | $w$ | $-w$ |
| $Z$ | $H\to A\to C\to B\to H$ | $w$ | $-u$ | $u$ |

Use the full directed permutation on $Z$. On $X,Y$ independently control each of the four two-mode transmissions, with diagonal $\sqrt{1-\tau}$ and off-diagonal $i\sqrt\tau$. Write
$$
 X_0=\int_X(1,t)u\,dt,\quad
 Y_0=\int_Y(1,t)w\,dt,\quad
 W_0=\int_Z(1,t)u\,dt,\quad Z_0=\int_Z(1,t)w\,dt .
$$

If $X_0,Y_0$ are independent and
$$
 -\lambda X_0+\nu Y_0=W_0 \tag{2}
$$
has $0<\lambda,\nu<1$, the pair can be balanced exactly for every sufficiently small $L$. Indeed solve the two linear equations separately for the two transmissions involving $A$ and the two involving $B$, using their actual Fermi differences on each band. After normalization the systems extend smoothly to $L=0$ by Taylor expansion under fixed finite integrals. At zero they are (2) and its negative. Thus both pairs of solutions stay interior and tend to $(\lambda,\nu)$. The hot contribution of these extra bands tends in normalized units to
$$
 \lambda X_0+\nu Y_0+Z_0.
$$
The decisive feature of $Z$ is that the balancing vector uses $u$ while the hot terminal sees $w$.

### A fixed rational witness

Take
$$
 J=[0,1],\quad X=[-1/3,0],\quad Y=[1,4/3],\quad
 Z=[-10-1/1500,-10],\qquad a=7/30,\quad s=7/10 .
$$
Take all intervals half-open to avoid boundary overlap. Then $X_0=(7/180,-7/1620)$ and $Y_0=(7/180,5/108)$. Direct integration gives
$$
 \lambda=5111578507/5125000000,\qquad
 \nu=4517058007/5125000000 .
$$
The normalized total moments are $I_0=1+32705947049/461250000000$ and $D_0=2/3+240987400861/4151250000000$. Formula (1) yields a coefficient between $2.07856867$ and $2.07856869$ times $K_*$. This alone disproves the directional extension of the reciprocal bound.

## 4. Improving the coefficient with disjoint pairs

Use $M\ge1$ additional probe pairs, for $2+2M$ probes in total. Set $s=1/\sqrt2$, $\rho=2s-1=(1-s)/s$ and choose $0\le r\le1/40$. Let $J=[r,1-r]$. Partition $[-r,b]$ into $M$ equal intervals $D_i$ of length $\Delta$ and midpoint $x_i$, where
$$
 b=\frac{2M\rho s-r}{1+2M\rho}<s.
$$
For each pair take $X_i=-D_i$, $Y_i=1+D_i$ and $a_i=(1-s+x_i)/2$. Thus both sides of the central band are used without collisions. In this section $x_i$ denotes an interval midpoint rather than a Fermi argument.

The two vectors $X_{0i},Y_{0i}$ have the same positive first component
$$
 J_i=\tfrac12\Delta A(x_i),\qquad A(x)=1-s-\rho x=\rho(s-x).
$$
The two linear densities $u(-x)$ and $w(1+x)$ on $D_i$ are nonnegative. At the midpoint both equal $A(x_i)/2$, with respective slopes $-s$ and $1-s$. The minimum of the first on the last interval is zero because $\rho(s-b)=\Delta/2$ and $1+\rho=2s$. The second has smaller absolute slope. Since the original intervals $X_i,Y_i$ are separated, $W_i=Y_{0i,2}-X_{0i,2}>0$ and the two columns are independent.

Fix $0<\eta<1$. For each pair choose a separate directed band ending at $-R_i$, of width $\eta W_i/(s R_i^2)$, with $R_i=R+i$. Send $R$ to infinity **only after** evaluating the small-$L$ coefficient for fixed large $R$. The $Z_i$ balancing vectors tend to $(0,\eta W_i)$ and their hot vectors to $(0,\eta\rho W_i)$. Hence both coefficients in (2) tend to $\eta$ and lie strictly in $(0,1)$ for sufficiently large fixed $R$. This justifies the exact finite-$L$ balance argument without a uniform implicit-function radius. After the coefficient limit and $R\to\infty$, let $\eta\uparrow1$.

In these limits the pair's contribution to $I_0-D_0$ is
$$
 \int_{D_i}\left[(1+(1-\rho)x)u(-x)
       -(\rho+(1+\rho)x)w(1+x)\right]dx
 =\int_{D_i} A(x)^2\,dx-\frac{\Delta^3}{12}.
$$
For the identity, the integrand at the midpoint equals $A(x_i)^2$. Its quadratic coefficient is $-s(1-\rho)-(1-s)(1+\rho)=\rho^2-1$. The leading $I_0,D_0$ are both positive. In fact $X_{0i,2}+Y_{0i,2}\ge(1-r-b)J_i>0$, and the directed contribution is positive in the limit.

Summing, adding the central term, and using (1) gives the normalized lower bound
$$
 2-12r^2+8r^3+2\rho^2(s+r)^3
 \left(1-\frac1{(1+2M\rho)^2}\right).
$$
The table uses $r=2/125,397/20000,1157/50000,11721/500000$ in row order. These are lower bounds on the liminf of the power supremum at each fixed count. The final row takes the supremum of these bounds over finite counts.

## 5. Verification and limitations

Run **python3 check_cycles.py** for exact rational checks of the witness, including independently accumulating the directed currents by source and destination, and conservative lower bounds on the family. Run **python3 strengthen.py** for the sharpened table. Run **python3 finite_replay.py** with mpmath 1.3.0 for a numerical finite-gap check using 75 digits and 32-node Gauss–Legendre quadrature.

For the rational witness at $T_H=2,T_C=1$, $V=3.24363735\ldots$ and $L=10^{-4}$, the numerical replay gives $P\approx6.27645\cdot10^{-10}$ and $Q\approx1.25530\cdot10^{-9}$. The relative Carnot deficit is $1.04323\cdot10^{-5}$ and the efficiency is about $0.4999948$. The power is about $2.07784$ times the single-channel upper bound $K_*\delta^2/(1-\delta)^2$. These are simulated values. The proof of the limiting result uses (2) and the explicit coefficient calculation.

The effect depends on directional scattering and on resolving a narrow band. In the rational witness the directed band's physical width is $L/1500$. Actual power vanishes quadratically as the efficiency approaches Carnot. No finite circuit, equilibration rate or leakage tolerance is established.
