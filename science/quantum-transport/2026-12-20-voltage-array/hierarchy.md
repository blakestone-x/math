# Exact optimizers and sharp voltage losses for any fixed number of bands

## 1. Statement

For the [two-terminal problem](../2026-12-20-optimal-bias/voltage.md), let $W$ be the unrestricted normalized voltage ceiling at global maximum power. Use $W_N^{\rm line}$ and $W_N^{\rm band}$ of the [finite-component theorem](cascade.md), allowing up to $N$ weighted lines or up to $N$ disjoint bounded intervals of unit transmission. Optimize over both potentials in either polarity. If power maxima tie, use the largest normalized voltage among them.

Use the [semi-infinite optimizer](chain.md) for $r>r_c$ near threshold. Write $Q$ for the exponential of minus its first spacing in hot temperature units. Thus $Q\sim e^{x_*}\tau$, with $\tau$ as in the [onset law](../2026-12-20-optimal-bias/onset.md). Use $A=e^{-x_c}$, $B=e^{-y_c}$, $m=w_c/(1+A)^2$, $\theta_*=(1-m)/(1+A^{-2})$ and $V_c=(1-r_c)w_c$ as in the [three-band result](third.md). Define
$$
       R=1+\frac{-(1-\theta_*)B+\theta_*/B}{r_c m A}>0 .
$$
Positivity follows from $B/A<r_c m$.

**Theorem.** For each fixed $N\ge2$, for $r>r_c$ sufficiently close to $r_c$,
$$
                  W_N^{\rm line}=W_N^{\rm band}=:W_N .
$$
The line optimizer is unique up to translation, reflection and common scaling of its masses. It uses exactly $N$ lines and is symmetric under reflection about their midpoint as a set with masses. Every interior line has two global power peaks, one of each polarity. The endpoint lines have one each, directed inwards. The selected voltage occurs at the endpoint peaks. Section 5 gives analytic equations for the optimizer. Full intervals attain the same supremum only in a shrinking-width limit.

The losses for fixed $N$ satisfy
$$
 \boxed{\displaystyle
    W-W_N\sim (W-W_2)\left(R Q^{1/r_c}\right)^{N-2}
      \qquad(r\downarrow r_c).}                                   \tag{1}
$$
Here $W-W_2$ has the explicit leading coefficient of the three-band result. In particular each additional band reduces the previous loss by a factor asymptotic to $R Q^{1/r_c}$, of order $(r-r_c)^{1/(1-r_c)}$. The implied neighborhoods and errors may depend on $N$.

The proof first uses the unrestricted optimizer's dual measure to evaluate losses and localize every competing near-optimizer. Then the first-order conditions for a fixed number of lines force all the stated power ties. We give the power scale for surpassing $W_N$ in Section 6.

## 2. A loss identity

Use the coordinates and terminology of [the semi-infinite result](chain.md). Its selected controls are $h=0$, $v=V_W=(1-r)W$. Normalize the spectrum so its maximum power is the single-line power $P_{\rm line}=V_0\Phi_r(0)$ from that paper. Write its positions as $X_i$ for $i\ge0$. The power density at its selected controls is $s_0$, and the rival kernels are $s_{\gamma_i^\pm}$ near $X_i$ for $i\ge1$. All these kernels are functions of $x$ in the selected offset coordinates. There are no other rivals by the localization in Section 5 of that result.

Take the multiplier $\Lambda$ of equation (4) there, and denote the weights of those controls by $\lambda_i^\pm$, with $\lambda_i=\lambda_i^++\lambda_i^-$. Set
$$
 \mathcal C=(1-r_c)g(x_c)(2-d_c b_c),\qquad
 \Xi=\frac1{r_c m A V_c}.
$$
For each fixed $i\ge1$ we have
$$
  \lambda_i\sim\Xi(1-d_c)B\,R^{i-1} Q^{i/r},\qquad
  \lambda_i^-/\lambda_i\to\theta_*,\qquad
             \sum_{k>i}\lambda_k=O(\lambda_i Q^{1/r}).           \tag{2}
$$
Indeed the initial cold coefficient in Section 3 of [the finite-measure proof](infinite.md) tends to $(1-d_c)B$. At step $i$ that proof multiplies the entering cold coefficient by $q_i^{1/r}$ to form its local scale $K_i$, where $q_i=e^{-(X_i-X_{i-1})}=Q+O(Q^2)$. The rival mass divided by $K_i$ tends to $\Xi$, with the limiting negative fraction exactly $\theta_*$. The outgoing cold coefficient divided by $K_i$ tends to $R$. The bound for all later multipliers is the remaining-mass estimate at step $i+1$. This proves (2). In particular $\|\Lambda\|=O(Q^{1/r})$.

Let $J_w=A_w+e B_w$ with the multiplier $e$ from that dual construction held fixed, using the signed stationary equations in Section 2 of the three-band result. Write
$$
       M=J_W-\|\Lambda\|s_0+\int s_\gamma\,d\Lambda(\gamma).
$$
Recall $M\ge0$ and $M(X_i)=M'(X_i)=0$. Near each fixed $X_i$ for $i\ge1$, the functions $M(X_i+z)/\lambda_i$ converge locally in $C^2$ to a function strictly positive except at $z=0$, by the proof of (8)–(9) in the finite-measure result and the sharp two-polarity comparison. The analogous assertion holds at $X_0$ without division.

For any competing spectra $\nu$ with selected normalized voltage $w\ge w_0$, translate and orient to their own $h=0,v=V_w$, and scale their masses so $\int g\,d\nu\to g(x_c)$. Denote their maximum power by $P_\nu$ and power at another control by $P_\nu(\gamma)$. Then
$$
  [\mathcal C+o(1)]\,(W-w)=
               \int M\,d\nu+\int[P_\nu-P_\nu(\gamma)]d\Lambda .    \tag{3}
$$
Indeed the right side equals the integral of $J_W-J_w$ plus $\|\Lambda\|$ times the difference of the powers at the selected voltage and $V_W$. The latter power difference is $O(|W-w|)$ by the uniform bound on the voltage derivative divided by $g(x)$. For the first integral, the concentration of $g\,d\nu/\int g\,d\nu$ at $x_c$ and the continuous extension of $\partial_w J_w/g$ to both ends give the stated coefficient, as in the three-band result. Both terms on the right of (3) are nonnegative.

## 3. Truncating the equal-power equations

At fixed $N$ put $n=N-1$. First construct a candidate with $N$ lines, using first spacing $-\log Q$ exactly as in the infinite optimizer. We will later optimize over this spacing. Use Section 5 of the semi-infinite proof with finite indices $0,\ldots,n$, masses $\alpha_i$ and rescaled exponential gaps $u_i$ given by $q_i=Q u_i$, $u_1=1$. As there, one can first take $H=Q^{1/r-1}$ as an independent small parameter. Impose
$$
 \begin{aligned}
         P_i^+ &=P_{\rm line}  &&(0\le i<n),\\
         P_n^- &=P_{\rm line},\\
         (P_i^+-P_i^-)/Q&=0 &&(1\le i<n).
 \end{aligned}                                                     \tag{4}
$$
The notation refers to local optimized powers near each line for the indicated polarity. As in that proof the equations are analytic at $Q=H=0$. The first $n+1$ rows have mass derivative $P_{\rm line}$ times the identity and zero gap derivative at the constant reference array. The remaining rows have rescaled gap derivative a nonzero constant times $(\Delta u_{i+1}-\Delta u_i)_{1\le i<n}$ with $\Delta u_1=0$. This is invertible, including the empty case $n=1$. Thus (4) has a unique solution near the constant arrays for each small choice of parameters. These power peaks are all globally maximizing on the physical curve by the localization of the semi-infinite proof. The omitted two orientations are strictly excluded by reflection about the corresponding endpoint line.

### Effect of the right endpoint

Use superscripts $F,I$ for finite and infinite solutions. For the shared sites, at the common $Q$ on the physical curve,
$$
             |\alpha_i^F-\alpha_i^I|=O(Q^{n+1-i})\quad(0\le i\le n),
  \qquad    |u_i^F-u_i^I|=O(Q^{n+1-i})\quad(1\le i\le n).         \tag{5}
$$
Here is a coefficient argument for the estimates. Expand the solutions in $Q$ with $r,H$ fixed near $r_c,0$. Their constant terms are all one. Indeed at $Q=0$ the difference row for an interior site is
$$
     V_0[\alpha_{i+1}f_H(u_{i+1})-\alpha_{i-1}f_H(u_i)],\qquad
     f_H(u)=(A_r+A_r^{-1})u-H(B_r+B_r^{-1})u^{1/r}
$$
with $A_r=e^{-x_*}$, $B_r=e^{-y_*}$. This follows from the two exponential tails of each neighbor, and $f_H'(1)$ remains nonzero for small $H$. Thus the constant arrays still solve at $Q=0$ with a nonzero successive-difference factor in the gap derivative. The right endpoint equation has the same central term as any site.

At degree $k\ge1$, the mass coefficients at sites $i\le n-k$ agree by induction. In a power at site $i$ the first contribution of a line $l$ places away has degree at least $l$, so only input coefficients through degree $k-l$ out to that line can matter. All these agree by induction, and no omitted line can matter. This statement persists under optimization of the relative controls by their analytic gradient equations. More explicitly, the central gradient vanishes at the isolated optimizer, so the degree $k$ optimizer displacement is determined by lower displacement coefficients, central mass coefficients of degrees below $k$, and the indicated remote terms. The power coefficient at degree $k$ therefore determines the central mass coefficient. Next use the difference rows at sites $1\le i\le n-k-1$. These require powers through degree $k+1$. Terms with $l\ge2$ still use only lower input degrees at sites through $i+l\le n-(k+1-l)$. Central mass terms of degree $k+1$ cancel. The degree $k$ neighboring masses agree by the new mass equations. Hence the degree $k$ gap coefficients agree through $u_{n-k}$ by the successive-difference derivative and fixed $u_1$. This proves (5) by analyticity with a uniform remainder for $H$ small.

Use selected positive peak coordinates independently for the two arrays. Relative to the primary line, the optimizing controls change by $O(Q^{n+1})$ by (5), the remote factors $O(Q^l)$ and the omitted tail of order $Q^{n+1}$. Consequently the finite offsets $X_i^F$ satisfy
$$
                  X_i^F-X_i=O(Q^{n+1-i}).
$$
For $i\ge1$ this follows by adding the logarithmic gap changes. At each shared site the optimizing absolute controls for a tied polarity also differ by $O(Q^{n+1-i})$ by the same derivative bounds and nondegeneracy. The finite primary normalized voltage exceeds $w_0$ for sufficiently close $r$ by (8) of the semi-infinite proof, since its change is $O(Q^{n+1})=o(Q^{1/r})$.

Apply (3) to this candidate, denoting $\lambda_0=1$ for error estimates. The $M$ term and the power gaps at the tied polarities of the shared sites together cost at most
$$
        C\sum_{i=0}^{n}\lambda_i Q^{2(n+1-i)}
                         =o(\lambda_n Q).
$$
Indeed the zeros of $M$ have vanishing first derivative, its local second derivatives are $O(\lambda_i)$, and the powers at the nearby control optima also have vanishing first derivatives. The last estimate follows from (2) and $1/r<2$. Competitors beyond the shared sites cost $O(\lambda_n Q^{1/r})=o(\lambda_n Q)$ by (2), since voltage magnitudes and total transmission mass are bounded.

This leaves the **positive** rival at $X_n$. Its power gap on the finite device is
$$
      D_* Q+o(Q),\qquad D_*=V_c(A+A^{-1}).
$$
Indeed near the last finite line the difference of optimized negative and positive powers has this value by the neighbor comparison in Section 4 of the finite-measure proof. The closest earlier atom has mass tending to one and exponential gap $Q(1+o(1))$. More distant terms and the displacement from isolated optimal controls in that comparison cost $O(Q^2)$. Using the infinite positive rival instead of the finite positive local optimum also costs $O(Q^2)$ by the same control displacement estimate. Thus the finite candidate has voltage loss
$$
            W-w\sim \frac{(1-\theta_*)D_*}{\mathcal C}\,
                                      \lambda_n Q .              \tag{6}
$$
The same value of $w$ can be approached with $N$ full intervals. First increase the mass of the primary atom infinitesimally at fixed $r$. At the primary positive peak its power contribution per unit mass tends to $P_c>0$ as $r\to r_c$, while it contributes $o(1)$ at the remote rivals. Thus this selects a unique maximum by first variation. Approximate the atoms by shrinking full intervals and then let the mass change tend to zero.

## 4. A matching lower bound on the loss

Consider spectra of either finite class with loss $O(\lambda_n Q)$ along a sequence $r\downarrow r_c$, normalizing so $G_H=g(x_c)$. We can also consider their fixed-$r$ limits as in Section 1 of the finite-component proof. That compactness argument shows the normalized total mass is bounded for fixed $N$, and in the interval case all widths tend to zero. In particular the maxima of the two classes taken together are realized at each sufficiently close $r$ in this closure. Energies escaping at fixed $r$ are simply discarded in the closure.

The normalized spectrum has one component at each of the sites $X_0,\ldots,X_n$ up to $o(1)$ error in position, and all its masses tend to one. To see this, (3) and (2) show that at the rival $\gamma_i^+$ for each $1\le i\le n$ the power gap tends to zero, since $\lambda_n Q/\lambda_i\to0$. Thus there is a component at bounded distance from $X_i$ with mass bounded below. Otherwise the bounded total mass and the exponential tails force vanishing power. The primary component is required by concentration. These account for all $N$ components since the sites separate. By (3) each component at bounded distance from $X_i$ must approach $X_i$ itself, using the unique zero of the local limit of $M/\lambda_i$. For the primary use concentration directly. Thus the powers tending to $P_c$ and the vanishing contributions of all other components at each site give masses tending to one.

Reflect the infinite positive rival $\gamma_n^+$ about the center of the last finite component. Its contribution on that atom or full interval is unchanged. On earlier components the improvement is $D_* Q+o(Q)$, again by the two hot tails of the nearest preceding component and negligible costs from all farther components. This uses only $o(1)$ position errors and shrinking widths, since the hot tails have relative error $o(1)$ under such displacements. Consequently the power gap of this rival is at least $D_* Q+o(Q)$. Keeping just this term of (3) proves the matching lower bound to (6). Together with (2), including $Q^{1/r}\sim Q^{1/r_c}$ since $(r-r_c)\log Q\to0$, this proves the asymptotic formula (1) in either class.

## 5. Exact finite optimality

### Widths must vanish

Take an optimizer in the closure of the two classes together, justified in Section 4. If it is an interval device, write its widths as $\ell\alpha_i$ with the normalized masses $\alpha_i\to1$. Use power divided by $\ell$, which is a sum of masses times the corresponding interval averages. Let $z=\ell^2$. Near zero all these averages extend smoothly in $z$ by the even midpoint expansion, with uniformly bounded derivatives on compact neighborhoods of each site's relative controls. By Section 4 the intervals are widely separated and $\ell\to0$ along any sequence approaching threshold. Thus all global maxima lie in the isolated line neighborhoods with uniformly nondegenerate local maxima. Neither the primary negative peak nor the last positive peak can be globally maximizing by reflection.

With centers and masses fixed, the derivative of the selected normalized voltage in $z$ tends to
$$
            -\kappa,\qquad
            \kappa=\frac{D_{w_c}''(x_c)}{24\mathcal C}>0 ,        \tag{7}
$$
where $D_{w_c}$ is the signed function at threshold in the onset proof. Indeed at the primary controls the remote terms and derivatives vanish, and the primary single-line limit gives this formula by differentiating the averaged stationary equation of $A_w$. Its position derivative vanishes at the isolated optimum, its $w$ derivative is $\mathcal C$ there in the limit, and its $z$ derivative is the second position derivative times $\alpha_0^2/24$ per unit mass. The selected voltage derivative in $\alpha_0$ tends to zero since an isolated line's optimizing voltage is independent of its mass.

If $z>0$, decrease $z$ infinitesimally and increase $\alpha_0$ by a sufficiently large fixed multiple of that decrease. This strictly improves the selected voltage by (7). The selected peak strictly gains in power relative to every remote rival, since all $z$ derivatives of optimized powers are uniformly bounded and their $\alpha_0$ derivatives tend to $P_c$ for the selected peak and zero at the remote ones. At each fixed device all other peaks have a strict gap. Thus this adjustment is admissible and contradicts optimality. Consequently the maximizer in the closure is atomic. Its voltage is approachable by full intervals by the primary-mass perturbation of Section 3, which applies equally to this spectrum by Section 4. This proves the exact equality of the two suprema and nonattainment with positive widths.

### The finite first-order conditions

Use the selected controls of an optimal atomic device as origin and positive orientation. Denote its positions now by $Y_i$, its exponential gaps by $p_i=e^{-(Y_i-Y_{i-1})}$ and its actual voltage by $w$. We have $Y_i-X_i=o(1)$ and $p_i\sim Q$ for $1\le i\le n$ by Section 4. We use a new multiplier on the rivals of this finite device. In this subsection denote the selected density by $\widetilde s_0$ and rival densities by $\widetilde s_\gamma$.

Exactly as in Section 2 of the finite-component proof, define $\widetilde J=A_w+\widetilde e B_w$ so its position derivative integrates to zero. Then $\widetilde e=o(1)$ and the integrated voltage derivative tends to $\mathcal C$. One can vary all masses and positions in both directions. If a variation strictly improves the selected voltage and strictly beats every tied rival to first order, the nondegenerate selected peak becomes the unique power maximum for a sufficiently small such variation. All possible rivals lie in the remote isolated neighborhoods. The variation increasing primary mass improves the selected power strictly over all these rivals to first order. Finite-dimensional separation therefore gives nonnegative rival weights with the voltage multiplier normalized to one, as in that proof. Write their measure as $\widetilde\Lambda$ and
$$
        \widetilde M=\widetilde J-\|\widetilde\Lambda\|\widetilde s_0
                     +\int\widetilde s_\gamma\,d\widetilde\Lambda .
$$
The separating linear form vanishes on all variations because both signs are allowed. Mass variations give $\widetilde M(Y_i)=0$ and position variations give $\widetilde M'(Y_i)=0$. At $Y_0$ the rival densities vanish in the limit and the selected density tends to $P_c$, while $\widetilde J(Y_0)\to0$. This gives $\|\widetilde\Lambda\|=o(1)$. Unlike the unrestricted inequality, this argument only requires the equalities at the occupied sites.

### Both orientations must tie at interior lines

Let $\mu_i$ be the total multiplier at site $i\ge1$. As before form $\widetilde M_{j-1}$ by including the first two terms of $\widetilde M$ and just the rival terms based at sites strictly before $j$. For $u=x-Y_{j-1}$ large we have
$$
       \widetilde M_{j-1}=a e^{-u}+c e^{-u/r}+O(c e^{-2u}),
                 \qquad c>0 ,
$$
including a derivative bound on the remainder. This initially holds with $c\to(1-d_c)B$ as in the unrestricted proof. Put $b=a p_j$, $K=c p_j^{1/r}$. At site $j$ the residual value and derivative are $b+K+o(K)$ and $-b-K/r+o(K)$, since $r_c>1/2$. At later sites both are $O(Q(|b|+K))$.

Sum the zero value equations over sites $j,\ldots,n$. Each rival near one of these sites contributes $P_c+o(1)$ at its own and $O(Q)$ at each other, so
$$
                         \sum_{i\ge j}\mu_i=O(|b|+K).
$$
In the derivative equation at $j$, every remaining rival has derivative $o(1)$ there, by stationarity of its isolated limit or by separation. Consequently $b=-K/r+o(|b|+K)$, which gives $b/K\to-1/r_c$. The value equation then gives
$$
                  \mu_j/K\to(1/r_c-1)/P_c=\Xi .
$$
In particular there must be at least one tied rival at each site.

Take a subsequential limit $\theta$ of the negative fraction at $j$. Adding the site-$j$ terms and expanding relative to $Y_j$ gives new coefficients satisfying
$$
  a'/K\to-1/r_c+\Xi V_c[(1-\theta)A-\theta/A],\qquad
  c'/K\to 1+\Xi V_c[-(1-\theta)B+\theta/B]>0 .
$$
The last bound uses $B/A<r_c m$. The inherited remainder is $o(K)e^{-2(x-Y_j)}$ and the new terms cost $O(K)e^{-2(x-Y_j)}$ with their derivatives, proving the expansion for the next step. If $j<n$, that next step forces $a' p_{j+1}=O(c'p_{j+1}^{1/r})$, hence $a'/K\to0$. This requires precisely $\theta=\theta_*\in(0,1)$. Thus both polarities tie at every interior site for all sufficiently close $r$. At the last site only the negative rival is possible by reflection, and it ties.

### Uniqueness and symmetry

Rescale so the common power is $P_{\rm line}$. The ties give exactly (4) with first gap parameter now $q=p_1\sim Q$ and normalized gaps $p_i/q\to1$. Thus the optimizer is among the analytic finite arrays of Section 3. Conversely every sufficiently small physical $q>0$ gives a valid array by that construction. Its primary voltage obeys precisely the expansion (8) of the semi-infinite proof, with $q$ replacing $Q$ and a possibly different analytic remainder. Indeed the first-order terms require only the isolated primary and its nearest neighbor, with both masses one at $q=0$. The same scalar strict concavity argument in Section 6 there gives a unique maximizing $q$ and hence a unique optimizer.

In fact all the nearby finite arrays of (4) are reflection symmetric. Reflection takes the branch at $q$ to the branch at its last exponential gap $f(q)=q u_n(r,q,q^{1/r-1})$, by uniqueness in (4) after reversing the order of sites and the polarity. The map $f$ is a local involution on positive small $q$. It is increasing there since $u_n(r,0,H)=1$ for all small $H$, so $f'(q)=1+O(q)$. An increasing involution is the identity. Uniqueness in (4) therefore gives the symmetry of masses and positions. The two endpoint peaks have equal voltage magnitude by reflection. No interior peak of an optimizing device can attain that magnitude, since Section 4 applied with that peak as the selected maximum would put every other component to one side of it.

## 6. Power available above the $N$-band ceiling

Use one-channel measurable transmissions $0\le f\le1$ and unit Landauer prefactor. Set $\Delta_N=W-W_N$ and fix $0\le e_0<1$. The supremum of maximum powers subject to having a global maximizing voltage
$$
                  w\ge W_N+e_0\Delta_N
$$
satisfies
$$
   \boxed{\displaystyle
     P_{N,e_0}\sim V_c^2g(x_c)
       \sqrt{\frac{(1-e_0)\Delta_N}{\kappa}} .}                   \tag{8}
$$
Here $\kappa$ is (7). Just $N+1$ full intervals suffice asymptotically. For $N=2$ this recovers Section 6 of the three-band result.

For the upper bound use (3) with actual transmission measure rescaled by $g(x_c)/G_H$, $G_H=\int gf$. In a fixed small neighborhood $I$ of $X_0$ of radius $\eta$, we have
$$
 M(x)\ge[D_{w_c}''(x_c)/2-O(\eta)-o(1)]\,(x-X_0)^2
$$
by local derivative convergence and the double zero. The actual transmission mass $m_I=\int_I f$ satisfies $m_I/G_H\to1/g(x_c)$ by concentration. Its second moment about $X_0$ is at least $m_I^3/12$ by the density cap. Thus (3) gives
$$
    (1-e_0)\Delta_N\ge W-w\ge
             [\kappa-O(\eta)-o(1)]\,(G_H/g(x_c))^2 .
$$
Use $P=V_w^2G_H$ and send $\eta\downarrow0$.

For the converse take the $N+1$ line optimizer with masses scaled as in (4). Replace each line by a full interval of width $\ell\alpha_i$, with $\ell=s\sqrt{\Delta_N}$ and $0<s<\sqrt{(1-e_0)/\kappa}$. Increase the normalized primary mass $\alpha_0$ by a fixed sufficiently large multiple of $\ell^2$ in this prescription. The power divided by $\ell$ then has its unique global maximum near the primary positive peak by the same uniform derivative comparison used at the start of Section 5. Indeed all optimized powers change by $O(\ell^2)$ from averaging alone, while the extra mass favors the primary over all remote peaks. The primary negative peak is excluded by reflection. The voltage is
$$
                  W_{N+1}-\kappa\ell^2+o(\ell^2)
$$
by (7) and the vanishing primary-mass derivative. Since (1) gives $\Delta_{N+1}=o(\Delta_N)$, this meets the target strictly. The power divided by $\ell$ tends to $V_c^2g(x_c)$, and letting $s$ approach its upper endpoint proves (8).
