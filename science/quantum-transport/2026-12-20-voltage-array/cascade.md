# No fixed number of bands suffices near the voltage threshold

Consider the [temperature threshold](../2026-12-20-optimal-bias/voltage.md) problem. Use the normalized voltage $w$ at a global positive power maximum on a fixed spectrum, optimizing over both potentials and both polarities. If several maxima tie, count the largest voltage magnitude among them. For $N\ge1$, let $W_N^{\rm line}$ allow at most $N$ point masses with arbitrary weights, and $W_N^{\rm band}$ at most $N$ disjoint bounded intervals of unit transmission. Both are suprema. Write $W_{\rm fin}^{\rm line}, W_{\rm fin}^{\rm band}$ for the suprema allowing arbitrary finite numbers of components in the respective classes.

**Theorem.** For every fixed $N$, at all temperature ratios $r>r_c$ sufficiently close to $r_c$,
$$
   \max\{W_N^{\rm line},W_N^{\rm band}\}
          <\min\{W_{\rm fin}^{\rm line},W_{\rm fin}^{\rm band}\}.
                                                               \tag{1}
$$
In fact one can strictly exceed the left side in each finite class with a unique power maximum.

Thus even though three bands capture the [first improvement over the two-band ceiling](third.md), the exact optimum cannot in general be reduced to any uniformly bounded number of bands. The neighborhood in (1) may depend on $N$. The theorem does not decide attainment at any individual fixed $r$ by some larger finite device.

The proof examines the first variation at a hypothetical optimum. At each widely separated group of energies, a positive-voltage competitor is needed to support optimality. Those competitors change the tail seen by the next group. A sign in the cold exponential ensures the argument can be repeated. At the rightmost group the required polarity is impossible.

## 1. Reduction to finite devices with no improving perturbation

Use the notation of [the three-band result](third.md), including $A_w,B_w,f_w,V_w$ and the critical constants $x_c,y_c,w_c,A,B,m,\Phi,\theta_*$. Put $V_c=(1-r_c)w_c$, $g_c=g(x_c)$ and $P_c=V_c\Phi(0)=V_c^2 g_c$. By translating and reflecting, take the selected power maximum at hot potential zero and cold potential $V_w>0$. The energy variable is $x$ in these coordinates. Write the corresponding power density as $s_0(x)=V_w f_w(x)$. For any other controls $\gamma=(h',v')$ put
$$
        s_\gamma(x)=(v'-h')\,[F(x-h')-F((x-v')/r)] .
$$
All powers are integrals against the transmission measure $\sigma$. Stationarity gives
$$
     \int A_w\,d\sigma=\int B_w\,d\sigma=0,\qquad
     P=V_w^2 G_H,\qquad G_H=\int g(x)\,d\sigma .
$$

For $N=1$, the threshold construction already strictly exceeds the line optimum with a unique maximum in both finite classes. A single interval cannot improve the line ceiling near the threshold by the two-component argument in Section 2 of the three-band result. More explicitly, a sequence with $w>w_0$ would need both concentration at $x_c$ and support escaping to the right by that argument, impossible for one full interval. Hence take $N\ge2$. The supremum on the left of (1) then exceeds $w_0$ by the two-line construction.

We first justify compactness at each sufficiently close fixed $r$ for sequences of devices approaching the left side of (1). Take $w>w_0$ along these sequences. For atoms, normalize $G_H=g_c$ by a common change of masses. The total mass is uniformly bounded in terms of $N$. Indeed test the power with the single-line optimum of positive polarity centered at each atom, from left to right. All later atoms contribute positively, the current atom earns a uniformly positive amount per unit mass, and earlier atoms cost at most a constant times their total mass. The test power is bounded above by $P$, itself uniformly bounded since $w$ is bounded by the threshold proof. Induction gives the claim.

For full intervals first keep the original normalization. Uniformly over these devices, $G_H\to0$ as $r\downarrow r_c$. Indeed the [first onset law](../2026-12-20-optimal-bias/onset.md), Section 5, gives
$$
            \frac{g(x)\,d\sigma}{G_H}\Longrightarrow\delta_{x_c},
               \qquad w\to w_c                                     \tag{2}
$$
for any sequence with $w\ge w_0$. Concentration forces $G_H\to0$ for unit transmission by looking in arbitrarily small neighborhoods of $x_c$. Now test with the single-line optimum centered on the left endpoint of each interval. Its power density stays positive to the right and is uniformly positive for the first unit of length. For ordered widths $\ell_j$ this gives
$$
      \min(1,\ell_j)\le C\left(P+\sum_{i<j}\ell_i\right).
$$
As $P\to0$, induction gives $\ell_j\le C_N P$ for all sufficiently close $r$. Hence here too we can normalize $G_H=g_c$ and obtain uniformly bounded total mass.

At each such fixed $r$, pass to limits of centers, widths, normalized masses and the selected $w$, allowing centers to escape to either infinity. The surviving components give a compactly supported finite measure with at most $N$ components. Escaping components do not affect $G_H$ or powers at any fixed controls, since the normalized masses are bounded and the widths bounded. The same holds for the converging selected controls. Thus the limiting device has $G_H=g_c$ and its selected maximum is global with the supremal $w$. It consists of atoms or intervals of a common finite density, allowing the case of intervals shrinking to atoms when the normalizing factor diverges. The interval widths in these limits still tend uniformly to zero as $r\downarrow r_c$.

Suppose the asserted strict improvement by unique maxima fails along $r\downarrow r_c$. Use the compactly supported limiting devices just obtained for this sequence, keeping the normalization $G_H=g_c$. Then (2) holds and $P\to P_c$. We may rule out any improvement to $w$ by a compactly supported measure with a unique nondegenerate power maximum. Indeed at that fixed $r$ such a measure can first be approximated by finite sums of positive atoms, and the atoms by sufficiently narrow full intervals of widths proportional to their masses. After a common rescaling of powers, both approximations converge in $C^2$ on compact control sets. The positive power density bound $|x-h'| F(|x-h'|)$ and the necessary inequality $|v'-h'|<(1-r)|x-h'|$ where power density is positive exclude competing maxima at infinity for common compact support and bounded mass. Thus both approximations preserve strict improvement and uniqueness.

## 2. The dual inequality

Pass to subsequences and group the components according to bounded separation of their centers. Different groups have distances tending to infinity. This classification is possible because the number of components is bounded. The group of bounded centers, called the primary group, converges weakly to a unit atom at $x_c$ by (2) and normalization. The other groups are called remote.

Every control attaining $P$ has hot potential within uniformly bounded distance of one group, with voltage magnitude bounded above and bounded away from zero. This follows from the same positive power bound and bounded total mass since $P\to P_c>0$. Near the primary group, powers converge in $C^2$ on compact control sets to the single-line power. Thus all maximizing controls there must approach the two single-line optima. The selected maximum is nondegenerate, and the only possible other maximum there approaches the negative-polarity optimum, by strict local concavity near both. For each device let $\mathcal R$ be the compact set of all rivals, the other controls attaining $P$.

Use primes for $x$ derivatives and define
$$
 e=-\frac{\int A_w'\,d\sigma}{\int B_w'\,d\sigma},\qquad
 J=A_w+e B_w,\qquad
 C_w=\int(\partial_w A_w+e\,\partial_w B_w)\,d\sigma .
$$
The primary limit and the vanishing of the remote contributions give $e=o(1)$ and $C_w\to (1-r_c)g_c(2-d_c b_c)>0$ by (2) in the three-band result. In particular the denominator defining $e$ stays away from zero.

Add a small positive multiple of a finite positive atomic measure $\nu$ to the spectrum. Along the persisting local maximum the derivative of the normalized voltage with respect to that multiple is $-\int J\,d\nu/C_w$. Indeed differentiate the two stationary identities with $e$ held fixed. The translation derivative vanishes by the choice of $e$. The optimized power derivative is $\int s_0\,d\nu$. Thus there cannot be any such $\nu$ with
$$
     \int J\,d\nu<0,\qquad
     \int (s_\gamma-s_0)\,d\nu<0\quad(\gamma\in\mathcal R).
$$
These strict inequalities would improve the voltage and select a unique global maximum. For this last point, the strict gain over rivals is uniform on their compact set and persists in a neighborhood by continuity. Away from that neighborhood and the selected peak there is a strict power gap, using compact support to exclude escape.

Separate the convex cone of these vectors of integrals in $\mathbb R\times C(\mathcal R)$ from the open strictly negative cone. Hahn–Banach separation and the representation of positive functionals give a nonnegative scalar and a finite nonnegative measure on rivals, not both zero. If there are no rivals, use just the first coordinate. The scalar must be positive. In fact an atom at $x_c+a$ for fixed small $a>0$ strictly favors the selected peak over every rival by a uniform amount. For a primary rival this is $\Phi(a)>\Phi(-a)$ from Section 3 of the three-band result, and all other rival densities tend to zero at this point. Normalize the scalar to one. Testing on point masses gives
$$
       M(x)=J(x)+\int_{\mathcal R}(s_\gamma(x)-s_0(x))\,d\Lambda(\gamma)
                    \ \ge0\qquad(x\in\mathbb R).                    \tag{3}
$$
Here $\Lambda$ is nonnegative with uniformly bounded mass by the same test at $x_c+a$. Since $\int M\,d\sigma=0$, $M$ vanishes on the support of $\sigma$.

In fact $\|\Lambda\|\to0$. Test (3) at $x_c$. There $J\to0$, the primary rival ties asymptotically, and every remote rival loses a fixed amount. Hence the mass of remote rivals tends to zero. If a primary rival mass tends along a subsequence to $\lambda_-$, taking the limit at any fixed $x$ yields
$$
 A_{w_c}(x)+\lambda_- V_c
        [\Phi(x_c-x)-\Phi(x-x_c)]\ge0 ,
$$
where $A_{w_c}$ uses the critical parameters. Multiply by $e^x$ and let $x\to+\infty$. The first term tends to zero since $c(r_c)=1$. The bracket after multiplication has a strictly negative limit. This forces $\lambda_-=0$.

Consequently $M\to A_{w_c}$ in $C^2$ on compact sets. The limit is strictly positive except at $x_c$, with strictly positive second derivative there by the threshold proof. Thus the primary group consists of exactly one atom for all sufficiently close members of the sequence. Indeed there is at most one zero on any fixed compact interval around $x_c$, by strict positivity away from it and strict local convexity. In fact there can be no interval anywhere. For each fixed device $M$ is real analytic, since the Fermi functions extend to a common strip about the real axis and the rival controls form a compact set. An interval of zeros would force $M$ to vanish identically, contrary to the primary curvature.

## 3. No groups to the left

For each remote group $j$ let $X_j$ be its leftmost atom, $\alpha_j>0$ its total mass, $\Lambda_j$ the restriction to rivals based at that group, and $\lambda_j=\|\Lambda_j\|$. Their hot potentials and cold potentials differ from $X_j$ by bounded amounts. Rivals based at $j$ earn at least $P_c/2$ from that group's atoms alone. Indeed all other groups' contributions tend uniformly to zero by separation and bounded mass. At points of group $k\ne j$ their densities are bounded in absolute value by $C e^{-|X_j-X_k|}$.

For $X_j\to-\infty$, the part
$$
             J-\|\Lambda\|s_0+
                     \int_{\text{primary rivals}}s_\gamma\,d\Lambda
$$
is bounded below on the group by $c_1 e^{X_j}$ with $c_1>0$ uniform. This follows by the left exponential tails, since the coefficient of $e^x$ in $J$ tends to $c(r_c)+1=2$ and all primary rival weights vanish. Integrate $M=0$ over the atoms of that group. For a constant $c_2>0$ this gives
$$
    c_1\alpha_j e^{X_j}+c_2\lambda_j
         \le C\alpha_j\!\!\sum_{k\ne j,\ \mathrm{remote}}\!
                      \lambda_k e^{-|X_k-X_j|} .                  \tag{4}
$$
Let $L_j=\lambda_j e^{-X_j}$ for groups to the left. Divide (4) by $e^{X_j}$ and use boundedness of $\alpha_j$. Then
$$
 L_j\le C'\!\!\sum_{k\ \mathrm{left},\ X_k>X_j}\!\! L_k
                    +o(1)\max_{k\ \mathrm{left}}L_k+o(1).
$$
Indeed the terms farther left gain the factor $e^{-2|X_j-X_k|}$, and groups to the right of the primary give terms proportional to $\lambda_k e^{-X_k}=o(1)$. Starting at the closest left group and proceeding outwards in this finite list gives $\max L_k=o(1)$. Returning to (4) and dividing by $\alpha_j e^{X_j}$ now contradicts $c_1>0$. This excludes all groups to the left.

Since $w>w_0$ there is at least one remote group and all are to the right. There is no primary rival. Reflecting its two potentials about the primary atom would preserve that atom's power while reversing the contributions of all the distant atoms from strictly negative to strictly positive.

## 4. Successive groups to the right

Number the right groups $1,\ldots,J_*$ in increasing order, with $X_0=0$. Define
$$
       M_0=J-\|\Lambda\|s_0,\qquad
       M_j=M_{j-1}+\int s_\gamma\,d\Lambda_j .
$$
In particular $M_{J_*}=M$. We prove inductively that before each group $j$, for $u=x-X_{j-1}$ larger than a fixed constant,
$$
     M_{j-1}(x)=a_j e^{-u}+c_j e^{-u/r}+O(c_j e^{-2u}),
                  \qquad c_j>0 .                                 \tag{5}
$$
The bound holds also for the first two $x$ derivatives of the remainder. All constants can be chosen uniformly along the sequence at the given step, allowing passage to subsequences. There is no sign assumption on $a_j$. Initially (5) holds by direct expansion since $c_1$ in (5) tends to $(1-d_c)e^{V_c/r_c}>0$. Here and below $c_j$ in (5) denotes the cold exponential coefficient, independent of the constants in (4).

Put $D=X_j-X_{j-1}$, $K=c_j e^{-D/r}$ and $b=a_j e^{-D}$. Since $r_c>1/2$, for bounded $z$ we have
$$
           M_{j-1}(X_j+z)=b e^{-z}+K e^{-z/r}+o(K)              \tag{6}
$$
in $C^2$. On each group $k\ge j$ its absolute value is at most $C(|b|+K)e^{-(X_k-X_j)}$. Integrating $M=0$ on these groups and using the own-group and cross-group power estimates from Section 3 gives
$$
                 \sum_{k\ge j}\lambda_k=O(|b|+K).
$$
In detail the own-group terms give at least $(P_c/2)\sum_{k\ge j}\lambda_k$, and the cross-group terms cost at most $o(1)\sum_{k\ge j}\lambda_k$ by bounded total mass and diverging gaps.

In fact $b=O(K)$. If $b/K\to+\infty$, (6) is positive of order at least $b$ on group $j$, per unit mass. Its own rivals give a nonnegative integral there, and later rivals have densities integrating against $\Lambda$ to $o(b)$ there. This contradicts $M=0$ on the group. If $b/K\to-\infty$, evaluate $M(X_j-Z)/|b|$ at fixed large $Z>0$. The term in (6) tends to $-e^Z$. All remaining rival terms divided by $|b|$ are bounded independently of $Z$, since the voltage magnitudes are bounded. This contradicts (3).

Take a subsequence with $b/K\to-d_0$ and with $\Lambda_j/K$, translated in both potentials by $-X_j$, converging weakly to a finite measure $\Gamma$ on bounded controls. Later rival terms are negligible near this group. Thus
$$
 \frac{M(X_j+z)}{K}\ \longrightarrow\
 H(z)=-d_0 e^{-z}+e^{-z/r_c}+\int s_\gamma(z)\,d\Gamma(\gamma)
                           \ge0                                   \tag{7}
$$
in $C^2$ on compact sets, using $r_c$ for the limiting power densities. Also $H(0)=0$ by the definition of $X_j$. The measure $\Gamma$ cannot be zero, since a pair of these two exponentials alone cannot be nonnegative on the line and have a finite zero.

Let $\rho$ be the weak limit of the atoms in group $j$ relative to $X_j$, taking another subsequence. These measures have bounded support and mass. Every control earns at most $P_c$ on $\rho$, by testing the translated controls on the full device and passing to the limit. Every control in the support of $\Gamma$ earns exactly $P_c$ since it is a limit of rivals and all other groups give vanishing contributions. Thus $\rho$ is nonzero. Also $H=0$ on its support. Integrating (7) against $\rho$ gives
$$
         \int D_0(z)\,d\rho=P_c\|\Gamma\|>0,\qquad
         D_0(z)=d_0 e^{-z}-e^{-z/r_c}.
$$
In particular $d_0>0$.

## 5. Why every group requires a positive-voltage rival

Let $u$ maximize $D_0$, so $e^{-t_c u}=r_c d_0$, where $t_c=1/r_c-1$. Then
$$
       D_0(z)=D_0(u)\frac{e^{-(z-u)}-r_c e^{-(z-u)/r_c}}{1-r_c}
           \le D_0(u)\frac{\Phi(z-u)}{\Phi(0)}
$$
by the translated Fermi bound (8) of the three-band result at $\theta=0$. Equality occurs only for $z=u$. The ratio on the right times $P_c$ is the admissible positive-polarity power density centered on $u$. Consequently
$$
   P_c\|\Gamma\|=\int D_0\,d\rho\le D_0(u)
             \le \int s_\gamma(u)\,d\Gamma(\gamma)\le P_c\|\Gamma\| .
$$
The middle inequality uses $H(u)\ge0$, and the last uses the single-line optimum. Thus all inequalities are equalities. The measure $\rho$ is concentrated at $u$ and has mass one. The rival measure $\Gamma$ is supported on the two single-line optima centered on $u$.

Let $\theta$ be the fraction of $\Gamma$ in the negative polarity. Then
$$
      H(z)=\|\Gamma\| V_c\left[
          \Phi_\theta(z-u)-m A
                (e^{-(z-u)}-r_c e^{-(z-u)/r_c})\right],
         \qquad \Phi_\theta(v)=(1-\theta)\Phi(v)+\theta\Phi(-v) .
$$
Nonnegativity as $z\to+\infty$ forces $\theta\le\theta_*=(1-m)/(1+A^{-2})<1$ by the sharp tail of (8) in the three-band result. The same bound proves that $H$ has its only zero at $u$ and has strictly positive curvature there. Since $H(0)=0$, we have $u=0$. Every atom of this group must approach offset zero relative to $X_j$, even an atom with limiting mass zero, by the uniform convergence (7) on bounded sets and the absence of other zeros. Strict local convexity from the derivative convergence shows there is exactly one atom. Moreover, the positive-voltage fraction of $\Gamma$ is nonzero. Thus this group must have positive-voltage rivals for all sufficiently close members of the subsequence.

To complete the induction, expand $M_j$ to the right of $X_j$. In the new coordinate $v=x-X_j$ the old cold coefficient is $K$ and the old remainder in (5) is $o(K)e^{-2v}$. Each added rival contributes a uniform two-exponential expansion with remainder $O(e^{-2v})$ including two derivatives, since both its potentials relative to $X_j$ are bounded. The total weight added is $O(K)$. The new cold coefficient satisfies
$$
    \frac{c_{j+1}}{K}\ \longrightarrow\
      1+\|\Gamma\|V_c[-(1-\theta)B+\theta/B]
         \ \ge\ 1-\frac{B/A}{r_c m}>0 .
$$
Indeed the two cold coefficients per unit voltage are $-e^{-y_c}$ and $e^{y_c}$. As $u=0$ we have $d_0=1/r_c$ and $\|\Gamma\|V_c=(1-r_c)/(r_c\Phi(0))=1/(r_c m A)$. The strict inequality uses $B/A<.835$, $r_c>.8600$ and $m>.9932$ from the three-band result. This establishes (5) for the next group.

There are only finitely many groups. At the last one a positive-voltage rival centered within bounded distance of its sole atom is impossible. Reflect its two potentials about that atom. The power there is unchanged, and every other atom lies far to the left, so its power contribution changes from strictly negative to strictly positive. This contradicts global maximality. The contradiction proves (1).
