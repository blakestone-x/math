# Arbitrarily many stable states with only two floating probes

Use the currents and stability convention of [the finite examples](../2026-12-19-bistability/roots.md). The number of locally stable equilibria has **no finite upper bound** at fixed terminal and mode counts, even for one mode per terminal, deterministic reciprocal routing, two leads, and two positive-temperature probes. The number of routing intervals is allowed to grow. An indicated stable equilibrium will also be called a sink.

**Theorem.** Fix any two temperatures $T_H>T_C>0$ and any positive integer $n$.

1. With arbitrary fixed lead chemical potentials, there is a fixed reciprocal device with at least $n$ distinct regular, locally asymptotically stable probe equilibria. All their temperatures are strictly between the lead temperatures. This includes a pure thermal gradient.
2. If the bias can be chosen, all these equilibria can have both temperatures and chemical potentials strictly inside the respective lead ranges. Their output powers are pairwise distinct. For any prescribed $0\le k\le n$ a single optional direct band can make $k$ of these states positive-power heat engines and the other $n-k$ consume power.
3. For equal temperatures, any fixed nonzero pure bias suffices for $n$ stable states if no bounds are imposed on the probe chemical potentials. For sufficiently large pure bias the chemical potentials can all be kept strictly between those of the leads.

In all three claims we may simultaneously obtain at least $n-1$ additional regular saddles, each with one unstable direction for both dynamics of the finite examples. Thus there are at least $2n-1$ regular equilibria. The routing is a finite collection of pair swaps on disjoint energy intervals. The symmetric part of the negative outgoing-current Jacobian in affine logits is positive definite at each of the indicated stable equilibria. Consequently stability holds for both dynamics in the finite examples, and for any smooth positive definite symmetric capacity matrix in those coordinates.

## 1. Sliding an occupation gap across selected energies

Use a scaled energy $x$ and put $r_A=0$, $r_B=1$. For a large finite positive $N$ write the probe logits as
$$
     N[a_i+b_i(x-r_i)],\qquad a_A^*=-2,\quad a_B^*=-1 .
$$
The physical interpretation of $x$ is given below. For a first calculation let the intercepts equal $a_i^*$. The centers of the two Fermi steps are $2/b_A$ and $1+1/b_B$. We arrange a separate state for each of $n$ narrow gaps between these centers.

Choose small $\eta>0$, and set
$$
\begin{aligned}
 x_j&=2+4j\eta,\qquad j=1,\ldots,n,\\
 b(x)&=2/(x+\eta),\quad
 w_j=(b(x_j)+4)/x_j,\\
 c_0&=\frac{1}{1-\eta}+\frac{b(2)+4}{2},\qquad
 c(x)=c_0-\frac{x-1}{x}(b(x)+4).
\end{aligned}
$$
For the $j$th target slopes take $(b_A,b_B)=(b(x_j),c(x_j))$. As $\eta\to0$ both tend to one. The first center is $x_j+\eta$. The second is $x_j-\eta+O_n(\eta^2)$. Indeed $c(2)=1/(1-\eta)$ and $\partial_x c(2)=-1$ at $\eta=0$, matching the value and first $x$ derivative of $1/(x-1-\eta)$ there. Hence for sufficiently small $\eta$ the only sampled energy strictly between the two centers is $x_j$. All sampled energies stay strictly away from both centers.

Let $f_i(x)=F(N[a_i+b_i(x-r_i)])$. Consider the following two equations at the fixed intercepts.
$$
\begin{aligned}
 0&=-4-b_A+\sum_l w_l x_l(f_A-f_B)(x_l),\\
 0&= c_0-b_B-\sum_l w_l(x_l-1)(f_A-f_B)(x_l).
\end{aligned}                                                    \tag{1}
$$
On a sufficiently small closed neighborhood of each target, the occupation differences tend to $\mathbf 1_{l=j}$ in $C^1$ as $N\to\infty$. Indeed all logit arguments divided by $N$ at the sampled energies stay bounded away from zero, and derivatives are bounded by a constant times $N e^{-cN}$ for some $c>0$. Choose the neighborhoods disjoint. The limiting map in (1) is exactly the target minus the slope vector. For all sufficiently large finite $N$, each neighborhood has a regular zero with Jacobian arbitrarily close to $-I$. For example, adding the map to the slope vector gives a contraction of a small closed ball into itself. Fix such a finite $N$.

## 2. Lead choices and bracketing

Write physical energy as $E=E_0+sN(x-2)$ with $s>0$. Then
$$
 T_i=s/b_i,\qquad \mu_i=E_0+sN(r_i-a_i/b_i-2).
$$
For unequal temperatures take $T_C<s<T_H$. All target slopes are sufficiently close to one for strict temperature inclusion, by taking $\eta$ small.

First fix the two lead chemical potentials arbitrarily and take $E_0=0$. At $x=r_i$ the lead logits divided by $N$ tend to $-s(2-r_i)/T_H$ and $-s(2-r_i)/T_C$. These strictly bracket $a_i^*=-(2-r_i)$. Thus the lead occupations strictly bracket $F(Na_i^*)$ for sufficiently large $N$.

For the second claim use $\mu_H=E_0-sN\delta$, $\mu_C=E_0+sN\delta$ with fixed small $\delta>0$ satisfying
$$
                      s(1+\delta)<T_H,\qquad s(1-\delta)>T_C.
$$
The same strict bracketing holds. Choose $\eta$ sufficiently small, then the neighborhoods sufficiently small, so both step centers lie in $(2-\delta,2+\delta)$. This gives strict chemical potential inclusion as well.

For equal lead temperatures take $s$ equal to that temperature and $E_0$ the mean of the lead chemical potentials. The two lead logits at $r_i$ are $N a_i^*\pm|\mu_H-\mu_C|/(2s)$. Thus even a fixed nonzero bias gives strict bracketing at every finite $N$. To ensure inclusion as well, take the bias of magnitude $2sN\delta$ with fixed $0<\delta<1$ and again keep the centers in $(2-\delta,2+\delta)$.

## 3. Realizing the two equations by positive contacts

Use point masses as an intermediate representation. Put an internal $AB$ contact of weight $w_l$ at each $x_l$. Write $g(t)=F(t)(1-F(t))$. At each $r_i\pm h$ put external weight
$$
             M_i=\frac{1}{2 h^2 N g(Na_i^*)}
$$
and split it between the two leads to give effective occupation
$$
       F(N[a_i^*\pm d_i h]),\qquad (d_A,d_B)=(-4,c_0).
$$
This is possible with both weights positive by the strict bracketing just proved, for all sufficiently small $h>0$ after fixing $N$. The number $d_A<0$ specifies two mixing ratios. All bath and probe temperatures are positive.

Use moments $1,x-r_i$ at probe $i$. Denote the two particle residuals by $P$ and the two centered first moments by $S$, ordering coordinates as all intercepts and then all slopes. The map $(h^2P,S)$ has a smooth extension through $h=0$. Its first block there is
$$
    \frac{F(Na_i)-F(Na_i^*)}{N g(Na_i^*)},\qquad i=A,B .
$$
The external part of its second block is
$$
          d_i-b_i\frac{g(Na_i)}{g(Na_i^*)}.
$$
Both expressions follow by the symmetric sum and divided difference of the occupations. The internal part of the second block is exactly the sum in (1) for each probe, evaluated with the current intercepts. At $a=a^*$ the first block vanishes and has derivative $-I$ in intercepts and zero in slopes. The second block reduces to (1). Thus the full Jacobian is invertible at each of the $n$ indicated zeros. The implicit function theorem gives nearby exact zeros for every sufficiently small positive $h$.

For stability use the **unscaled** map $(P,S)$. Its negative Jacobian at the continued zeros has block form
$$
       \begin{pmatrix}
            h^{-2}(I+o(1)) & O(1) \\
            O(1) & I+D_N+o(1)
       \end{pmatrix},
       \qquad \|D_N\|<1/4 .
$$
The bound on $D_N$ holds by the choice of $N$ in Section 1. For the upper right block, the symmetric sum defining $h^2P$ is even in $h$, with slope derivative zero at $h=0$, so that derivative is $O(h^2)$. The constants may depend on the fixed $N$. Consequently the symmetric part of the displayed matrix is positive definite for sufficiently small $h$, by the Schur complement.

This property also holds in physical coordinates. Let $C$ be the invertible derivative of the physical logit coefficients with respect to the scaled coefficients $(a,b)$. At probe $i$ the physical logit equals $N[a_i+b_i(x-r_i)]$, so the physical residual vector transforms to the scaled moments as $C^\top R/N$. The two Jacobians are therefore related by congruence and a positive scalar. For any symmetric positive definite capacity $G$, $G^{-1}(-R')$ is similar to $G^{-1/2}(-R')G^{-1/2}$, whose symmetric part is positive definite. Its eigenvalues have strictly positive real part. The flow $G\dot z=R$ has a locally asymptotically stable equilibrium.

## 4. Deterministic reciprocal intervals

Fix the parameters above. Replace each contact of weight $w$ by a swap of physical width $\epsilon w$ tending to that contact's physical center. At a shared external center place its two swaps adjacently. For sufficiently small positive $\epsilon$ all intervals have disjoint interiors. After division by $\epsilon$, the resulting balances and their first derivatives converge uniformly on compact coefficient neighborhoods to the point-mass balances, since the integrands and derivatives are continuous. Equivalently the interval averages extend smoothly to $\epsilon=0$ by integration on a fixed rescaled interval. Every regular zero persists, as do strict inclusion and positive definiteness of the symmetric part. This proves the claims with only $n+8$ probe intervals.

## 5. Distinguishing the states by output power

Consider the positive-bias choice in Section 2, with unequal temperatures. Keep the order of choices in the proof. First fix sufficiently small $\delta,\eta$, then choose large $N$, then small $h$, then small $\epsilon$. We compare the hot currents of the different states before adding the direct band.

For the point masses the fraction coupled to the hot lead near $r_i$ is
$$
 p_i(x)=\frac{F(N[a_i^*+d_i(x-r_i)])-f_C(x)}
                {f_H(x)-f_C(x)}.
$$
Write $\ell_i$ for the affine interpolant through $p_i(r_i\pm h)$. At a balanced state the hot particle current differs from a common, state-independent constant by exactly
$$
            \sum_l w_l[\ell_A(x_l)-\ell_B(x_l)]\,(f_A-f_B)(x_l).    \tag{2}
$$
Indeed split the hot current at each external center into its value at the effective occupation and minus the fraction $p_i$ times the total external outgoing probe current there. The fraction equals $\ell_i$ on the two centers. The two probe balances replace this last weighted external sum by the corresponding internal sum with reversed sign.

For fixed $N$, as $h\to0$, each $\ell_i(x)$ tends to $p_i(r_i)+p_i'(r_i)(x-r_i)$. To compare these tangent lines as $N\to\infty$, let $u=s/T_H<1$. Then
$$
 p_i(r_i)\sim \exp\{-N[(1-u)(2-r_i)+u\delta]\},\qquad
 \frac{p_i'(r_i)}{N p_i(r_i)}\longrightarrow d_i-u .
$$
These follow by writing each difference in terms of vacancies $1-F$. In both numerator and denominator the cold vacancy and its scaled derivative are exponentially smaller than the other vacancy and its scale, by strict bracketing with a fixed gap in logits divided by $N$. The effective vacancy has logarithmic derivative divided by $N$ tending to $d_i$, and the hot one to $u$.

In particular $p_A(r_A)/p_B(r_B)\to0$. For state $j$, divide (2) by $N p_B(r_B)$ and take $h\to0$ followed by $N\to\infty$. The result is
$$
          -(c_0-u)w_j(x_j-1)=-(c_0-u)[c_0-c(x_j)] .
$$
These values strictly decrease with $j$, because $c_0>u$ and $c'(x)<0$ throughout the cluster for small $\eta$. This is the order of the hot currents for a sufficiently large finite $N$ and then sufficiently small positive $h$. The order persists after replacing the point masses by actual intervals and dividing the currents by $\epsilon$. No size of the differences independent of $n$ is asserted.

At the external contacts, $f_H<f_i$ and $E<\mu_H$ for all indicated states, by the strict inequalities at $r_i$ and continuity. Thus all these probe-mediated hot currents are negative and all hot heat inputs positive. Choose a spare direct interval strictly above the lead logit crossing and above $\mu_H$. The direct hot particle current increases continuously from zero as its width increases from zero, and the direct hot heat is positive. The negative probe contributions are $O(\epsilon)$, so a sufficiently small fixed $\epsilon$ permits the direct current to exceed every required offset. Their strict ordering permits a fixed direct width to place zero between any two consecutive total currents, or to put all currents on either side. This gives the claimed signs and distinct powers at one routing for each prescribed $k$. The direct interval does not appear in the probe equations.

## 6. Extra equilibria between the sinks

Fix the parameters through $N$ as above, taking $N$ large enough that the limits in Section 5 already give strict separation when that conclusion is required. Work first with the two equations (1), and denote their left residuals by $U(b,c),V(b,c)$ with $b=b_A,c=b_B$. The $n$ roots constructed in Section 1 have distinct $c$ coordinates. Both coordinates are ordered the same way since $b(x),c(x)$ are strictly decreasing on the cluster and the neighborhoods may be taken sufficiently small.

One has $U_b<0$ and $U_c>0$ throughout, since $x_l>1$. On the closed interval between the extreme $c$ coordinates there is therefore a unique $b=B(c)$ on the zero set of $U$, between the extreme $b$ coordinates. Indeed the extreme $b$ values bracket the zero for each such $c$. The function $B$ is increasing and real analytic, extending just beyond these endpoints. The remaining scalar equation is $v(c)=V(B(c),c)=0$. At each sink target, meaning the finite-$N$ root near the corresponding target, one has
$$
 v'(c)=\frac{\det D(U,V)}{U_b}<0,
$$
since the two-dimensional Jacobian is close to $-I$. Thus between each pair of successive such roots, $v$ takes a negative value and then a positive one.

Add an arbitrarily small constant to $d_B$ in Section 3. This leaves $U$ unchanged and adds just that constant to $v$. Choose it small enough to preserve the $n$ roots with negative derivative by continuation and the intervening sign tests. Also avoid the finitely many critical values with reversed sign on a slightly enlarged compact interval. Finiteness holds by analyticity and the nonzero derivative at the original roots. The shifted scalar function has at least one regular root with positive derivative in each intervening gap. At these $n-1$ additional roots the two-dimensional Jacobian has negative determinant. This small change preserves every earlier strict condition, including bracketing and the current order when needed. In particular for fixed $N$ the limit as $h\to0$ of the state-dependent part (2) varies continuously with $d_B$ on the selected regular branches. The new roots also obey any imposed strict parameter bounds, since both slope coordinates stay between the extremes and the intercepts are pinned at this stage.

The extension and implicit function argument in Section 3 works unchanged for all these regular roots. For the additional ones, the negative Jacobian of the unscaled balances has the same block form there except that the lower right block tends to a real matrix $D$ of negative determinant. In the scaled coordinates let $G_h$ be the capacity matrix, transformed by the same congruence and positive scalar as the residuals. It tends to a positive definite $G_0$ as $h\to0$. Denote the negative Jacobian by $L_h$. Two eigenvalues of $h^2G_h^{-1}L_h$ converge, counting multiplicity, to the strictly positive eigenvalues of $G_0^{-1}\operatorname{diag}(I,0)$. The remaining two eigenvalues of $G_h^{-1}L_h$ tend to the opposite-sign real roots of
$$
                      \det(D-\lambda (G_0)_{bb})=0 ,
$$
where $bb$ denotes the two slope coordinates. To see this, multiply the first two rows of $L_h-\lambda G_h$ by $h^2$. On bounded $\lambda$ the determinant converges to the displayed polynomial, which has distinct real roots since its leading coefficient is positive and its constant negative. Sign changes give two nearby real eigenvalues. Thus exactly one dynamical eigenvalue has positive real part. This argument applies to both capacities in [the finite examples](../2026-12-19-bistability/roots.md). Passage to sufficiently short swap intervals preserves these hyperbolic saddles together with the sinks.

## 7. Coincident leads

If the lead states are identical, multiply each terminal's two residuals by the differences between its two affine logit coefficients and the common lead coefficients, and sum. At a balanced state the result is zero. The same sum is
$$
         \sum_{i<j}\int t_{ij}(E)(x_i(E)-x_j(E))(F(x_i(E))-F(x_j(E)))\,dE,
$$
where $x_i(E)$ here denotes the physical logit. Every term is nonpositive, and any coupling of positive measure forces equality of the two affine logits. Thus whenever each probe is connected to a lead through positive-measure couplings, the unique solution is the common lead state. In contrast, Sections 1–4 give unbounded multiplicity of regular sinks for every fixed pair of distinct lead states.

## 8. How much bias suffices for chemical potential inclusion?

With fixed temperatures the voltage magnitude needed in these constructions for strict chemical potential inclusion can be taken to be $O(n\log(2+n))$. This is an upper bound for this construction only. The arbitrarily small interval widths in Section 4 are not controlled by this estimate.

To see it, take
$$
 \eta=c/n^2,\qquad \delta=10n\eta,\qquad
 N=C n^2\log(2+n),
$$
with $c>0$ sufficiently small and then $C$ sufficiently large, depending on the temperatures. In a fixed neighborhood of $(x,\eta)=(2,0)$ all derivatives of the rational functions used in Section 1 are bounded to any fixed order. The error in the second center is $O((x-2)^2+\eta|x-2|)$, since it vanishes at $x=2$ for every $\eta$ and its first $x$ derivative there vanishes at $\eta=0$ after subtracting $x-\eta$. Thus at all sample points the error is $O(n^2\eta^2)$, less than $\eta/4$ for small enough $c$. The order and sign conclusions of Section 1 hold on slope balls of radius $c_1\eta$ for a sufficiently small fixed $c_1>0$. Throughout them the sampled logit arguments divided by $N$ have magnitude at least $c_2\eta$ for a fixed $c_2>0$. The step centers are within $\delta$ of 2. Both $b'$ and $c'$ are bounded away from zero in magnitude, so target slope separations are bounded below by a fixed multiple of $\eta$.

The error of the two-dimensional map compared with the limiting affine maps on these balls is $O(n e^{-c_2 N\eta})$, with derivative error $O(nN e^{-c_2N\eta})$. Taking $C$ large makes the first less than $c_1\eta/2$ and the second less than $1/4$, uniformly in $n$. The bracketing arguments still apply. For the equal-temperature case the two scaled lead logits at the pinning energies differ from the desired ones by $\pm\delta$, which is positive in magnitude for each $n$. The width parameter $h$ is chosen only after $n,N$ are fixed.

For unequal temperatures the scaled logit gaps in Section 5 remain bounded below by positive constants independent of $n$, since $\delta\le10c$ can be kept sufficiently small. The two vacancy estimates there have exponentially small relative errors, uniform for this choice of $\delta$. For the derivative estimate use an absolute error $O(e^{-c_3N})$ in $p_i'/(Np_i)$, with fixed $c_3>0$. Also $p_A/p_B=O(e^{-c_4N})$ at the respective pinning energies for some $c_4>0$. Thus after $h\to0$ the error in the normalized state-dependent hot current compared with the expression in Section 5 is
$$
             O(1/N+n e^{-c_2N\eta}+n e^{-c_5 N})
$$
for some $c_5>0$. Here the $1/N$ term of the affine tangent line is needed only for the one active sample. For the others the normalized line coefficients are bounded and the occupation differences exponentially small. The error can be made smaller than one third of the minimum neighboring separation, a fixed multiple of $\eta$. Therefore all strict conclusions persist for sufficiently small $h,\epsilon$ and any needed sufficiently small perturbation in Section 6. The claimed voltage bound follows from $2sN\delta=O(n\log(2+n))$.

The optional [exact parameter check](many_check.py) tests the two-slope stage for $2,5,10,100,1000$ targets, at $T_H=2,T_C=1$. Run `python3 many_check.py` with assertions enabled to reproduce the [log](many_check.txt). It verifies the signs throughout each slope box by monotonicity, then certifies contraction using $e^{-t}\le2^{-\lfloor t\rfloor}$ for $t\ge0$. The continuation in $h$ and $\epsilon$ remains analytic. For independent numerical certificates on explicit finite bands see [the two stable states](../2026-12-19-bistability/roots.md).
