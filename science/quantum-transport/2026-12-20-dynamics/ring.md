# Autonomous oscillation in a passive reciprocal probe network

## 1. Result

Use the instantaneous, constant-density inventory dynamics of [the floating-probe model](../2026-12-20-existence/index.md), with density one. All external parameters and the scattering matrix are fixed in time. Each probe has one Fermi distribution with evolving positive temperature and chemical potential.

**Proposed theorem.** Fix lead temperatures $T_H>T_C>0$ and an interior temperature $s$. With suitable constant lead chemical potentials there is a reciprocal five-terminal device with three floating probes and one channel per terminal whose inventory dynamics admit a **hyperbolic attracting periodic orbit**. The hot particle current is nonconstant on the orbit. All probe chemical potentials remain strictly between the lead potentials and all probe temperatures can be confined to an arbitrarily small neighborhood of $s$ inside the temperature interval.

One can use either deterministic swaps on fifteen disjoint intervals or a symmetric rational inner scattering matrix with **nine simple determinant poles**. In the latter case the supremum over energy and input port of total probability of transmission to other ports can be made arbitrarily small. Each device also admits a linearly unstable equilibrium. The design requires external bias and consumes electrical power. It does not use a time-dependent drive, negative temperatures, an explicit delay or active scattering. No quantitative lower bounds on oscillation amplitude, frequency or stability margins are asserted. In particular the result is for the ideal inventory law, without a physical implementation of instantaneous internal equilibration.

## 2. A three-variable oscillator

Number three coordinates cyclically, with predecessor $i-1$ modulo 3. Put $F(z)=1/(1+e^z)$ and $H(z)=1/2-F(z)$. Consider
$$
               u_i'=-u_i-\kappa H(u_{i-1}).                      \tag{1}
$$
For $\kappa>8$ sufficiently close to 8 there is a small hyperbolic attracting periodic orbit.

Indeed, let $P$ be the cyclic permutation $(Pu)_i=u_{i-1}$. The derivative at zero is $-I-\kappa P/4$. Its real eigenvalue is $-1-\kappa/4$ and the pair is
$$
                -1+\kappa/8\ \pm i\sqrt3\,\kappa/8 .
$$
At $\kappa=8$ the crossing speed is $1/8$. The Taylor series is $H(z)=z/4-z^3/48+O(z^5)$. There is no quadratic term. Take a complex eigenvector $q$ of $P$ for $\omega=-1/2-i\sqrt3/2$ with all three moduli one. Use the center coordinate $z=q^*u/3$, so the real center component is $zq+\bar z\bar q$. At the crossing the resonant cubic coefficient in the equation for $z$ is
$$
 \frac{8}{48}\frac{q^*}{3}P(3 q^2\bar q)=\omega/2 ,
$$
where products inside the argument are componentwise. Indeed the complementary real mode is at least quadratic on the center manifold, the linear block is diagonal in these coordinates, and no quadratic nonlinearity feeds the cubic coefficient. The real part is $-1/4$. The supercritical Hopf theorem now gives the assertion, with leading radial equation $\dot r=(\kappa-8)r/8-r^3/4$. Fix one such $\kappa$ and orbit. Its third coordinate is nonconstant, since a constant coordinate would successively force its predecessors to be constant. The origin is a hyperbolic unstable equilibrium.

## 3. The probe arrangement

Use a large integer $n$, and write
$$
     N=n^2,\quad e=1/n,\quad E=s N x,\quad
     \mu_H=-sN,\quad\mu_C=3sN.
$$
Use pins $r=(0,1,2)$ and signs $\sigma=(1,1,-1)$. The three probe logits in the coordinate $x$ are
$$
 N[a_i+b_i(x-r_i)],\qquad
 a_i^*=-\sigma_i e,\qquad b_i=1+u_i/(Ne).
$$
Here the $a_i$ are initially held at $a_i^*$ and later allowed to evolve. The physical temperatures and potentials are $s/b_i$ and $sN(r_i-a_i/b_i)$. At the indicated pins and bounded $u$, these temperatures tend to $s$ and the scaled potentials are strictly between the scaled lead potentials.

For an auxiliary point contact of positive weight $w$ between $i$ and $j$ at $x$, count $w(f_i-f_j)$ as outgoing particle current at $i$ with the opposite at $j$. The first moment for probe $i$ uses multiplier $x-r_i$. For now put just three internal contacts, each from $i$ to $i+1$ in the cyclic listing, with
$$
        x_i=r_i+\sigma_i e,\quad d_i^{\rm gap}=|x_i-r_{i+1}|,
        \qquad w_i=\frac{\kappa}{Ne\,d_i^{\rm gap}} .
$$
Each $x_i$ is strictly between the two pins. The contact is reciprocal. The listing describes which occupation is sensitive to the small state variations, with no directionality in the probabilities.

Write $P_i^{\rm int},S_i^{\rm int}$ for these particle and centered first-moment residuals. Choose a number
$$
                    d_i=1-S_i^{\rm int}(a^*,\mathbf1)
$$
using the unperturbed slopes. We will realize the pinned first-moment residuals
$$
                    L_i(u)=d_i-b_i+S_i^{\rm int}(a^*,b).        \tag{2}
$$
At $x_i$ the logit of probe $i$ is exactly $\sigma_i u_i$. Thus the change in its occupation from $u=0$ is $-\sigma_i H(u_i)$. The logit of $i+1$ at $x_i$ has magnitude at least a fixed multiple of $N$ for all $u$ in a fixed compact set, so the variation of that occupation and its first derivatives are exponentially small in $N$. Using $x_i-r_{i+1}=-\sigma_i d_i^{\rm gap}$ therefore gives
$$
 Ne L_i(u)=-u_i-\kappa H(u_{i-1})-
      \kappa\frac{e}{d_i^{\rm gap}}H(u_i)+o(1)                   \tag{3}
$$
in $C^1$ on compact sets. The second term comes from the previous contact, the third from the contact at the probe's own transition.

## 4. Pinning and the inventory law

Fix $n$ large. To realize (2) introduce external contacts as in Section 3 of [the stable-state construction](../2026-12-20-multistability/many.md). For $0<h\ll e$ at each $r_i\pm h$ put total external weight
$$
             \frac{1}{2h^2 N g(Na_i^*)},\qquad g=F(1-F).
$$
Split it between the two leads so their effective occupation equals $F(N[a_i^*\pm d_i h])$. At $r_i$ the lead logits are at least $sN/T_H$ and at most $-sN/T_C$, respectively. They strictly bracket $Na_i^*=\pm n$ for large $n$. The splits are therefore strictly positive for sufficiently small $h$.

Write $P_i,S_i$ for the full particle and first-moment residuals. The symmetric sums and divided differences of the Fermi values imply
$$
 \begin{aligned}
 h^2 P_i&=p_i(a_i)+O(h^2),&
 p_i(a_i)&=\frac{F(Na_i)-F(Na_i^*)}{N g(Na_i^*)},\\
 S_i&=d_i-b_i\frac{g(Na_i)}{g(Na_i^*)}+S_i^{\rm int}(a,b)+O(h^2).
 \end{aligned}                                                   \tag{4}
$$
These are smooth extensions in $h^2$ on compact state neighborhoods at fixed $n$. In particular $p_i(a_i^*)=0$, $p'_i(a_i^*)=-1$.

Take the filled sea at each pin as reference. The two inventories with moment multipliers $1,x-r_i$ are
$$
       X_i=-sN a_i/b_i,\quad
       W_i=sN(a_i^2+c/N^2)/(2b_i^2),\quad c=\pi^2/3 .
$$
Their derivatives in physical model time are $-P_i,-S_i$. The negative Jacobian in $(a_i,b_i)$ is positive definite,
$$
       G_i=sN\begin{pmatrix}
           1/b_i&-a_i/b_i^2\\
           -a_i/b_i^2&(a_i^2+c/N^2)/b_i^3
           \end{pmatrix}.
$$
Use coordinates $(a_i,W_i)$, smooth and invertible here since $b_i>0$. Then
$$
 h^2\dot a_i=(G_i^{-1})_{11}\,p_i(a_i)+O(h^2),\qquad
 \dot W_i=-S_i .                                                 \tag{5}
$$
In fast time the critical graph $a=a^*$ at $h=0$ is normally attracting. Its transverse derivative is diagonal with entries $-(G_i^{-1})_{11}<0$ uniformly separated from zero on the compact neighborhoods at fixed $n$.

The limiting slow equation is $\dot W_i=-L_i(u)$ on the critical graph. There $W_i=\gamma_n/(2b_i^2)$, with
$$
                     \gamma_n=sN(e^2+c/N^2)\to s .
$$
In time $\theta=t/\gamma_n$ the slow system becomes
$$
                  \frac{du_i}{d\theta}=b_i^3 Ne L_i(u).
$$
By (3) it converges in $C^1$ on compact sets to (1). Thus the attracting hyperbolic orbit and unstable hyperbolic equilibrium persist in the slow problem for all sufficiently large $n$.

For each such fixed $n$, the same orbit and equilibrium persist for all sufficiently small positive $h$. Here we use the standard normally hyperbolic slow manifold theorem and persistence of hyperbolic equilibria and periodic orbits. To detail its use, take compact neighborhoods in $W$ of the slow orbit and equilibrium, bounded away from $W_i=0$. Enlarge slightly, remaining in the coordinate domain. One can cut off the slow vector field outside these neighborhoods and extend in $W$ to a torus, joining the fast field there to $-(a-a^*)$ by a smooth cutoff. The critical graph then remains normally attracting everywhere as its fast derivative is a convex combination of strictly negative diagonal matrices. The smooth vector fields (5) in fast time satisfy the hypotheses of Fenichel's persistence theorem with parameter $h^2$. This gives an attracting invariant graph converging in $C^1$ to $a=a^*$. The slow field there converges in $C^1$ to the indicated limiting slow field on the original neighborhoods. The periodic orbit persists by the implicit function theorem for the return map on a local transverse section. Transverse contraction to the graph supplies the remaining three stable directions. Both continued invariant sets stay inside the unchanged neighborhoods. In particular on these orbits at each fixed $n$, as $h\to0$ the states and their time derivatives converge to the pinned slow motion, up to phase and constant rescaling of the time interval by the converging periods.

## 5. A nonconstant lead current

Let $\rho_i(x)$ be the hot weight fraction obtained by interpolating the effective occupation between those of the two leads,
$$
  \rho_i(x)=
   \frac{F(N[a_i^*+d_i(x-r_i)])-f_C(x)}{f_H(x)-f_C(x)} .
$$
Only its two values at $r_i\pm h$ are used. Write $A_i+B_i(x-r_i)$ for the affine interpolant there. The hot particle current equals a state-independent constant plus
$$
     -\sum_i\left[A_i(P_i-P_i^{\rm int})+
                         B_i(S_i-S_i^{\rm int})\right].           \tag{6}
$$
Indeed subtract and add the effective occupation in each hot contact. This identity needs no stationarity. At fixed $n$, $A_i\to\rho_i(r_i)$ and $B_i\to\rho_i'(r_i)$ as $h\to0$.

On the continued orbits $P_i=-\dot X_i$ tends as $h\to0$ to the derivative expression on the pinned motion,
$$
                  P_i\longrightarrow
                 \frac{s\sigma_i}{\gamma_n b_i^2}\frac{du_i}{d\theta}.
$$
Likewise $S_i$ tends to $L_i$. Now take $n\to\infty$. The internal particle currents are $O(1/(Ne))$, and the limiting external first moments $d_i-b_i$ are also $O(1/(Ne))$. At all three pins the hot occupation tends to zero and the cold one to one with exponentially small derivatives in $N$. The effective occupation tends to one at the first two pins and zero at the third. Its derivative has size $O(N e^{-n})$ since the $d_i$ are bounded. Hence the three values $\rho_i(r_i)$ tend to $(0,0,1)$ and all derivatives tend to zero. The state-dependent part (6) therefore converges on the orbits in the stated successive limits to
$$
                            \frac{du_3}{d\theta}
$$
on the orbit of (1), a nonconstant function. Fix sufficiently large finite $n$ and then sufficiently small positive $h$ so that strict nonconstancy holds. The total hot particle current is negative throughout the orbit by the strict lead bracketing and small motion of the intercepts at the contacts. Thus the positive bias consumes electrical power.

## 6. Fixed physical scatterers

At this stage all contact weights are finite and positive. The point masses can first be replaced by ordinary swap intervals of physical widths $\epsilon$ times the weights, taking the two external swaps at each shared site adjacent. There are three internal and twelve external swaps. For small $\epsilon>0$ the intervals have disjoint interiors. Dividing all currents by $\epsilon$ gives $C^1$ convergence to the point-mass currents on compact state neighborhoods by smoothness. Therefore both the orbit and unstable equilibrium persist with the same stability types. This division is just a constant change of time. The current sign and nonconstancy persist.

For the rational version use Sections 2–3 of [the weak-contact realization](../2026-12-20-multistability/poles.md) with five ports. It works in any fixed finite port count. Each internal contact needs one row with two active ports. Each external site uses one row with three active ports. Thus nine rows at distinct energies suffice. Their extra direct hot-to-cold weights shift the hot particle current by a state-independent negative constant before the small-width limit is reversed. They do not affect the limiting probe equations.

More explicitly, choose the dominant fraction at each row sufficiently near one for the desired uniform transmission bound in that proof. The row weights realize the point probe contacts exactly in the narrow-width limit. Shrink the common width scale $\lambda$ at those fixed row fractions. The resulting matrix is symmetric rational inner, and its nine determinant poles are simple for small enough positive $\lambda$. After division by $\lambda$ the currents and their first state derivatives converge uniformly on the required neighborhoods by the isolated-row estimates there. Multiplication by the smooth inverse capacity matrices preserves $C^1$ convergence. Thus the hyperbolic attracting orbit and the unstable equilibrium persist with the stated strict properties. The lead currents retain their signs. In either realization the average hot and cold particle currents are opposite since both probe inventories return to their starting values at the end of every cycle. The electrical power assertion may equivalently be read as a period average.

The successive limits only establish existence. For instance the pinning contacts can require very large masses before scaling, and the orbit period in physical model time grows inversely with the common scaling at the last step. A finite-frequency implementation requires separate analysis of the storage and delay assumptions.
