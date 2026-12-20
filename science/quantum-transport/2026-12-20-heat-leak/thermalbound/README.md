# How much unwanted heat can the two-probe engine tolerate?

**Proposed sharp limits, including a heat path that changes the probe temperatures.** We optimize over every positive voltage and every measurable electronic transmission in the full-contact bridge. The engine must still deliver power at least 0.02 and convert at least 47.5% of **all** heat drawn from the hot lead into electrical work. The hot and cold lead temperatures are 2 and 1. The thresholds are inherited from the [original bridge benchmark](https://github.com/blakestone-x/math/blob/fe145e80abdfadadbd365e54f1d5161a984912c9/science/quantum-transport/2026-12-20-steady-emulation/bridge/README.md).

The table encloses the largest allowable parasitic heat rate. Left endpoints are achievable at locally exponentially stable equilibria. Right endpoints are excluded even without stability. We distinguish a direct path between the leads and a path between the probes. The latter changes both floating temperatures. Each of these two columns allows the stated path alone.

| Internal channels | Direct heat | Interprobe heat |
|---|---|---|
| 6 | [.000060103, .000060110) | [.000059063, .000059070) |
| 8 | [.000282160, .000282170) | [.000277344, .000277350) |
| 12 | [.000540985, .000541000) | [.000531903, .000531910) |
| 16 | [.000693103, .000693110) | [.000681580, .000681590) |
| Unlimited finite channels, supremum | .002827388404694… | .002711211688970… |

A mixture of the two paths has **total** leakage bounded by the direct column. At cold temperature 1 K, the [SI conversion](https://www.nist.gov/si-redefinition/definitions-si-base-units) multiplies table entries by approximately 287,681 to get attowatts, using $(k_B T_C)^2/h_{\rm Planck}$. Even with unlimited channels the direct upper limit is only about 813.4 aW. The eight-channel interprobe ceiling is about 79.8 aW. The construction uses ideal rectangular transmission bands, while the upper bounds include arbitrary smooth profiles. There is no claim of fabrication tolerance or experimental verification.

A second result is the **logarithmic cost of extra heat tolerance**. In both geometries we determine the first two orders of convergence and the optimal growth of the crossing logit as the number of channels increases. The finite table comes from separate bounds and does not extrapolate this asymptotic expansion.

## 1. Topology and strict internal entropy

Use units with Planck and Boltzmann constants equal to one. Two Fermi probes A and B have one perfect electronic exchange each with their respective leads at potentials $0,V$, plus $n$ internal modes on each side of an electronic bridge with total transmission $0\le\tau(E)\le n$. All electronic energy integrals run over the real line. Take positive probe temperatures. Positive power $P=VI$ allows $V>0$ after particle-hole reflection. Write $p=1/50$, $K=40/19$. Let $a$ be direct hot-to-cold leakage and $b$ a heat current from A to B with no particle transfer. Both are nonnegative. Denote the hot electronic contact heat by $zP$ and the electronic bridge energy current by $\theta P$. Then
$$
  P\ge p,\qquad z=\theta+b/P,\qquad zP+a\le KP.
$$
At each equilibrium the full-contact moments determine the probe states
$$
 \mu_A=-I,\quad \mu_B=V+I,\quad
 T^2=4-(2zP+\delta)/c,\qquad U^2=1+(2(z-1)P-\delta)/c,
 \quad \delta=I^2,\quad c=\pi^2/3.
$$
Indeed the subtracted Fermi particle and energy moments per mode are $\mu$ and $(\mu^2+cT^2)/2$. Write $F(t)=1/(1+e^t)$ and
$$
 j(E)=F((E+I)/T)-F((E-V-I)/U).
$$
The remaining balance equations are
$$
 (I,\theta P)=\int (1,E)\tau(E)j(E)\,dE. \tag{1}
$$
Multiplying the two moments by the affine difference of the occupation exponents gives
$$
 \frac{(\theta-1)P-\delta}{U}>
 \frac{\theta P+\delta}{T}.
$$
To justify positivity of the bridge energy here, first apply the full entropy balance. The contact heat $zP$ obeys $zP/2-P\ge0$ from electronic entropy production plus $b(1/U-1/T)$ if the interprobe heat path is passive. We require heat to flow downhill on that path, so $T\ge U$ when $b>0$. When $b=0$ one has $\theta=z\ge2$. In all cases $T>U$ follows either from the strict inequality with $\theta\ge2$ or from passivity and exclusion of $T=U$ at positive power. The strict inequality itself follows from monotonicity of $F$, since equality would force zero net current. With $T>U$ it implies $\theta>1$ and $\delta<(\theta-1)P$. Hence $U>1$, $T<2$.

Set
$$
 A=T-U,\qquad m=T/A,\qquad x=mV+(2m-1)I,
 \qquad h=(V+2I)/A,\qquad D=1/U-1/T.
$$
Then $j$ crosses from negative to positive at $x$ with common exponent $h$. Consequently $d=\theta V-x>0$. In particular $m>2$, $\theta>2$, $\delta/P<2/57$, and $V>.75$. Put
$$
 R(P,z,\delta)=I x=(P+2\delta)m-\delta.
$$
For a target total leak $q\le a+b$ we may relax to $b=0$ at the same bridge moments when proving upper bounds. Decreasing $z$ at fixed $P,\delta,\theta$ increases $T$ and decreases $U$, reducing $x,h$ and increasing $j(x+t)$ at every fixed $t>0$. In particular the positive support integral below increases. For pure interprobe leakage one may instead relax $b$ to $q$.

## 2. The two unrestricted limits

Since $zP>R(P,z,\delta)$, reducing $\delta$ to zero preserves strictness. Indeed $(zP-P-\delta)/U$ decreases in $\delta$ and $(zP+\delta)/T$ increases. Squaring at zero yields
$$
 P<f(z)=\frac{c(4(z-1)^2-z^2)}{2z(z-1)(2z-1)}.
$$
As a function of $z$ the derivative of $f$ is positive for $2\le z\le K$. After positive factors its numerator at $z=2+y$ is $24+36y+3y^2-16y^3-6y^4$. Thus $P<.11$. These bounds imply
$$
 1.96<T<2,\quad 1<U<1.04,\quad A>.92,\quad
 0<m_z=\frac{P(T/U+U/T)}{cA^2}<.11,
 \qquad m_\delta=-\frac{T+U}{2cTU A}.
$$
In particular $R_z<P$ and $R_\delta=2m-1+(P+2\delta)m_\delta>2.9$ throughout the indicated box. Write $z_c(P,\delta)$ for the unique zero in $[2,K]$ of $Pz-R(P,z,\delta)$ whenever the design is feasible. The function changes from negative to positive.

For direct heat the supremum at fixed $P$ after letting $\delta\to0$ is bounded by $G(P)=P(K-z_c(P,0))$. Parameterize $P=f(z)$ to maximize $f(z)(K-z)$. The derivative has sign opposite to
$$
 373y^4+1514y^3+2008y^2+840y-48,\qquad y=z-2.
$$
For interprobe heat the bound is $G(P)=PK-R(P,K,0)$ since $Pz-R$ increases with $z$. Put $s=U/T$ at $z=K,\delta=0$. Then
$$
 P=\frac{c(4s^2-1)}{2(Ks^2+K-1)},\qquad
 G(P)=P(K-1/(1-s)).
$$
The derivative in $s$ has sign opposite to
$$
 3040y^4-3840y^3+5644y^2+4836y-62,\qquad y=s-1/2.
$$
Each polynomial has positive derivative and crosses zero once on its interval, $[0,2/19]$ and $[0,1/40]$ respectively. Both maxima are nondegenerate and interior. The powers $P_*$ are approximately .05186427 and .05076253, above the required minimum. Section 5 proves sharpness with finite stable designs in the limit.

## 3. Finite channels. Reduction to a single voltage sweep

Choose $1.52\le\alpha\le1.54$, $w=\alpha d$ and write
$$
 j_0(t)=j(x+t)=F(h+t/T)-F(h+t/U),\qquad
 H(w)=\int_0^w(w-t)j_0(t)\,dt .
$$
Taking the support weight $x+w-E$ in (1) bounds the positive part by a full rectangular passband. A necessary condition is
$$
 1\le M=\frac{nV\alpha}{P(\alpha-1)}\frac{H(w)}w . \tag{2}
$$
Since $j_0(t)\le Dt e^{-h}$ and $\alpha^3/(6(\alpha-1))<1.13$, we get
$$
 M\le 1.13 n D V^3 e^{-V}(d/V)^2/P.
$$
For $n\le16$, $V\ge9$ is impossible by $d/V<2/19$, $D<1/2$ and monotonicity of $V^3e^{-V}$ there. Moreover $V^3e^{-V}\le27e^{-3}<1.35$, so $M\ge1$ forces $d/V>.04$.

**Increase the heat to the cap.** For fixed $P,V$, take $z=\theta$ in the direct relaxation or $z=\theta+q/P$ for the pure interprobe relaxation. Increase $\theta$ until $\theta=K-q/P$. We claim $M$ increases. For $g=-F'$,
$$
 M=\frac{nV\alpha^3 Dd^2}{P(\alpha-1)}
 \int_0^1 t(1-t)\int_0^1
  g(h+\alpha dt\gamma_s)\,ds\,dt,\quad
 \gamma_s=(1-s)/T+s/U .
$$
Derivatives in $\theta$ at fixed $P,V$ satisfy $|T'|<.018$, $0<U'<.034$, $0<x'<.11V$, $.89V<d'\le V$, $0<h'<.066V$, $D'/D>-.1$ and $\gamma_s'<.005$. These follow by differentiating the displayed state formulas using $(V+2I)/V<1.071$, $A>.92$ and the bounds of Section 2. Since $-1<(\log g)'<0$ for positive arguments, the logarithmic derivative of $M$ is bounded below by
$$
 -.1+2(.89)(19/2)-9(.066)-1.54(9)(1+.106\cdot.005)>0.
$$

**Reduce power to the minimum.** Now hold the leak $q\le.00070$ and $V$ fixed on that cap. Then $zP=KP-q$ or $KP$. As $P$ increases, $T$ decreases, $U$ increases, and $h$ increases. In particular
$$
 \frac{dm}{dP}=
 \frac{(T/U)(K-1-P/V^2)+(U/T)(K+P/V^2)}{c A^2}
 >.90,\qquad
 \frac{P}{V}\frac{dd}{dP}\le q/P-.90P\le.017 .
$$
At fixed $w$, $H(w)/w$ decreases as $P$ increases. At fixed states and $h$ it is increasing in $w$ with elasticity at most two. The first part follows directly from the weight $1-t/w$ and the second by writing $j_0(t)/t$ as a decreasing average of $Dg$. Therefore wherever $M\ge1$,
$$
 P\frac{d}{dP}\log M\le-1+2(.017)/.04<0.
$$
A feasible comparison at higher power implies $M\ge1$ all the way down to $P=p$. Indeed $d$ cannot hit zero there since $M$ would vanish, and all state bounds continue to hold as $P$ decreases while $d>0$. This proves the reduction for the excluded endpoints in the table.

## 4. Numerical certificates and local stability

Run `python3 -B check.py` in this directory. The [standard-library checker](check.py) reproduces the [enclosures](results.txt) with exact rational comparisons and outward integer arithmetic. The computation uses Machin's identity for $\pi$, alternating bounds on both arctangents, integer square roots and mesh $10^{-23}$. To enclose $e^{-v}$ for $0<v<16$, expand $e^{v/32}$ through order 22 with upper tail twice the first omitted term, square five times and invert.

For the right endpoints we fix $P=p$ and sweep $V\in[.75,9]$ by bisection. Over a panel, $T,U$ each increase with $V$, and $V+2p/V$ increases. These give bounds on $m,h$ and then on $d=(\theta-m)V-(2m-1)p/V$. Panels with $d\le0$ are discarded. For the rest insert the upper bounds of $V,T,w$ and lower bounds of $U,h$ into (2), using the monotonicity of $H/w$. Very small $w$ can be disposed of directly by $H\le w^3/48$, since $D\le1/2$ and $g\le1/4$. All panels are strictly excluded.

For the left endpoints choose the indicated voltage and heat cap and a rectangular passband from $x$ to $x+w$. With $J=\int_0^w j_0(t)dt$, the centered energy integral is $(w-d)J-H$. For each tabulated trial width in the code, the widths $2\times10^{-9}$ on either side give opposite strict signs, with $nJ>I$ at both. Continuity and increasing $J$ give an intermediate root and an exact feasible transmission $\tau=I/J<n$ on the band. This can be split equally over the channels.

For reproducibility the alternating terms of $J$ and $H$ have magnitudes
$$
 \frac{(T-U)E_k-TA_k+UB_k}{k},\qquad
 \frac{(T-U)(kw-T-U)E_k+T^2 A_k-U^2 B_k}{k^2},
$$
where $E_k=e^{-kh}$, $A_k=e^{-k(h+w/T)}$, $B_k=e^{-k(h+w/U)}$. These come from termwise integration of the geometric expansion. Pointwise the magnitude ratio of successive occupation differences is at most $e^{-h}(k+1)/k<1$ since $h>.75$. The checker brackets both integrals between even and odd partial sums, including possible early termination after an odd term. The positive integrands for $J,H$ share the same monotonicity in $T,U,h$ used above.

**Stability.** Assume flat, positive constant probe densities and instantaneous currents. At equilibrium use coordinates $(\mu_i/T_i,-1/T_i)$ and per-density inventory Jacobian
$$
 C_i=T_i\begin{pmatrix}1&\mu_i\\\mu_i&\mu_i^2+cT_i^2\end{pmatrix}.
$$
For coordinate variations $v_i$ write $a_i^2=v_i^T C_i v_i$ and $p_i=v_i\cdot(1,E)$. Then $p_i^2\le a_i^2[1+(E-\mu_i)^2/(cT_i^2)]/T_i$. The outward electronic Jacobian form is
$$
 a_A^2+a_B^2+\int\tau\big[(\sqrt{g_A}p_A-\sqrt{g_B}p_B)^2
        -(\sqrt{g_A}-\sqrt{g_B})^2p_Ap_B\big]dE,
$$
where $g_i$ is the occupation times its complement. The squared difference is at most $|j|$. On each constructed band $E>V+I$, $j\ge0$, and the checker verifies $I[1+(x+w+I)^2/3]<.11$. The possible negative term thus costs less than $.055(a_A^2+a_B^2)$.

A direct leak does not affect these equations. For the interprobe realizations use a passive law $b=\kappa(T-U)$ with $\kappa$ chosen at the target and then held fixed. Its extra Jacobian form is $\kappa(v_{A,2}-v_{B,2})(T^2 v_{A,2}-U^2 v_{B,2})$. Its absolute value is at most $\kappa \sqrt{(T^{-3}+U^{-3})(T+U)}(a_A^2+a_B^2)/c<\kappa(a_A^2+a_B^2)$ by the inverse inventory matrices. Here $\kappa<.01$. Positive definiteness gives local exponential stability for all positive densities by the quadratic norm using the density-weighted $C_i$ blocks. Only the Jacobian at the actual equilibrium enters this argument.

## 5. Sharp logarithmic approach to the ceiling

For either single leakage path write $L_n$ for the leakage supremum and $L_\infty=G(P_*)$ for its unrestricted bound in Section 2. One may also restrict $L_n$ to locally exponentially stable equilibria. Set $N=\log n$ using natural logarithms. We obtain
$$
 L_\infty-L_n=\frac{C}{N^2}
 +\frac{6C\log N+4C(1-\log(4C/B))}{N^3}
 +o(N^{-3}). \tag{3}
$$
The constants below use the limiting states $(P_*,z_*,0)$, where $z_*=z_c(P_*,0)$ for direct heat and $z_*=K$ for interprobe heat. Put
$$
 \beta=\begin{cases}(1-m_z)^{-1}&\text{direct},\\1&\text{interprobe},\end{cases}\qquad
 C=\beta R_\delta(P_*/A)^2,\qquad B=\beta\sqrt{8/(9D)}(P_*/A)^{3/2}.
$$
Here $R_\delta$ means the partial derivative of $R$ evaluated at the limiting state. Numerically $(C,B)$ is approximately $(.00926537,.01763058)$ for direct heat and $(.00852408,.01638557)$ for interprobe heat.

**Source of the two costs.** Write $s=Id=P\theta-R(P,z,\delta)>0$. For direct leakage $Pz-R=s$ and $q\le P(K-z)$, with equality when all spare heat is assigned to leakage. For interprobe leakage $q=Pz-R-s$ and $z\le K$. Near the limiting state Taylor expansion gives
$$
 G(P)-q\ \ge\ \beta(P)[R_\delta(P)\delta+s]+O((\delta+s)^2),\tag{4}
$$
where the derivatives on the right are evaluated on the limiting curve at that $P$. More precisely the error is bounded below by a negative constant times $(\delta+s)^2$. For direct heat this follows by the implicit function theorem in $z$, with derivative $P-R_z>0$. For interprobe heat maximize $Pz-R$ first at $K$. In that case one can add a positive constant times $K-z$ to the lower bound. Equality up to the indicated error is possible in (4) at the heat cap in both cases.

The support argument at $\alpha=3/2$ gives
$$
 I\le(9/8)n D e^{-h}d^2,\qquad
 s\ge \sqrt{8/(9D)}\,I^{3/2} e^{(h-N)/2}.\tag{5}
$$
The factor $9/8$ is sharp for shrinking passbands at high $h$ because $j_0(t)\sim D e^{-h} t$ uniformly for $0<t\le2d$ as $d\to0$, $h\to\infty$.

**Attainment to the displayed orders.** Fix $P=P_*$ and prescribe
$$
 h=N-3\log N+u,\qquad
 s=(1+N^{-1/2})\sqrt{8/(9D_*)}\,(P_*/A_*)^{3/2}N^{-3/2}e^{(h-N)/2}
$$
for any fixed $u$. Stars denote limiting values. In the direct case solve $Pz-R=s$ near the limiting $z_*$, and in the interprobe case take $z=K$. Solve $I A=(P+2I^2)/h$ for small positive $I$ in either case. The implicit function theorem at $(1/h,s)=(0,0)$ applies since the two diagonal derivatives are $A_*$ and $P-R_z$ in the direct case. Thus $I=(P_*/A_*)/h+O(h^{-3})$, $s=O(N^{-3})$, $d=s/I$ is of order $N^{-2}$, and the leak is determined at the cap as above.

A band from $x$ of width $w=(3/2)d(1+O(d+e^{-h}))$ has the prescribed mean $x+d$. Indeed the mean displacement for width $w$ is $(2w/3)(1+O(w+e^{-h}))$ by the uniform occupation expansion and it increases continuously with $w$. The per-mode mass is $(9/8)D e^{-h}d^2(1+O(d+e^{-h}))$. The factor $1+N^{-1/2}$ dominates the $O(\log N/N)$ relative errors in (5), so the required transmission fits in $n$ modes for all sufficiently large $n$.

These equilibria are stable. In Section 4's form improve the negative term using $|\partial_z\log g(z)|\le1$. On the band the exponents differ by at most $Dw$, hence $(\sqrt{g_A}-\sqrt{g_B})^2\le O(w)|g_A-g_B|\le O(w)j$. The leverage factor in the same argument grows as $O(h^2)$, so the cost is $O(w I h^2)=O(1/N)$. The bounded interprobe conductance still costs less than $.01$. Expansion of (4) for the constructed states now gives
$$
 L_\infty-q=C/N^2+[6C\log N-2Cu+B e^{u/2}]/N^3+o(N^{-3}).
$$
The minimum occurs at $u=2\log(4C/B)$ and gives the upper bound on the loss in (3).

**Matching obstruction.** Take any sequence within $o(N^{-3})$ of optimal leakage. The construction gives loss at most $C/N^2+O(\log N/N^3)$. Nondegeneracy of the maxima gives $P-P_*=O(1/N)$. The uniform bounds on $R_\delta$ and $P-R_z$ give $\delta+s=O(N^{-2})$ directly from the definitions, and $K-z=O(N^{-2})$ in the interprobe case. Thus $h\gtrsim N$ and $I\asymp1/h$. Inequality (5) yields $e^{(h-N)/2}h^{-3/2}=O(N^{-2})$, hence $h\le N-\log N+O(1)$ by monotonicity for $h>3$. Also $A=A_*+O(1/N)$ and $I=(P+2\delta)/(Ah)$.

Inserting the inventory term alone in (4) gives $L_\infty-q\ge C/h^2-O(N^{-3})$. Consequently $h\ge N-O(\log N)$. Reinserting this estimate in (4) yields $G(P_*)-G(P)+s=O(\log N/N^3)$, so $P-P_*=O(\sqrt{\log N/N^3})=o(1/N)$. All coefficients at the actual states now differ from their limiting values by $o(1/N)$. Equation (5) and the last bound on $s$ imply $e^{u/2}=O(\log N)$ for $u=h-N+3\log N$. Therefore replacing $h^{-3/2}$ by $N^{-3/2}$ in that term costs $o(N^{-3})$ after the exponential factor. Expanding (4) using both costs proves
$$
 L_\infty-q\ge C/N^2+[6C\log N-2Cu+B e^{u/2}]/N^3+o(N^{-3}).
$$
Minimizing over real $u$ proves (3). The optimal crossing logit thus equals $\log n-3\log\log n+2\log(4C/B)+o(1)$.

## Scope

The band-support argument follows the energy-window approach of [Whitney](https://arxiv.org/abs/1306.0826) in a different floating-probe optimization. The finite certificates and the loss expansion here are proposed results for the stated topology. This is a steady-state mathematical benchmark. None of the bounds covers extra electronic routes, oscillatory mean currents, additional probe reservoirs or errors in full lead swaps. The interprobe bounds concern heat flowing passively between A and B, with a linear conductance used for the existence examples. Independent review of the analytic reduction and the integer checker is still needed.
