# The exact optimal filter just beyond the interval transition

## 1. An infinite array of full bands

Consider the [minimum-voltage design problem](../2026-12-20-optimal-bias/frontier.md) for one fixed measurable transmission $0\le f\le1$, optimizing power globally over both potentials and both polarities. At least one global maximum must have normalized voltage
$$
                 w=\frac{|\mu_C-\mu_H|}{T_H-T_C}\ge W.
$$
Fix $r=T_C/T_H>r_c$, with $r<1$, and let $w_\dagger$ be the [unique transition voltage](transition.md). We use hot-temperature units and the [critical mixed inequality](mixed.md) in Section 2.

**Theorem.** For every $W>w_\dagger$ sufficiently close to $w_\dagger$ the best possible power $P_*(W)$ is attained. Its unique optimizing transmission up to translation, reflection and null sets is unit transmission on a semi-infinite sequence of bounded disjoint intervals and zero elsewhere. More precisely,

* There is a power maximum at voltage $W$ in normalized units, supported primarily by the first band. Near every subsequent band both polarities have maxima tied in power with it.
* The widths and center spacings converge exponentially in the band index to positive constants for each such $W$. As $W\downarrow w_\dagger$ the widths tend uniformly to the critical width $\ell=\ell_\dagger$. The common leading center spacing is $L-x_{1\dagger}$, with uniform additive error $o(1)$, using the location $L$ of [the first gain law](opening.md) and the lower hot offset of the critical interval.
* The optimal power is given exactly by the convergent analytic equations below. The same value is a supremum over finite unions of bounded full intervals with **unique** power maxima. It is never attained by any integrable filter.

Together with the interval theorem this gives the exact frontier across the change in optimal shape. At $w_\dagger$ itself a single interval attains the optimum and is unique. Immediately above, the true optimum has infinitely many bands. The [first gain](opening.md) needs only two bands to leading order.


The proof constructs the filter and an inequality supporting it against every competitor simultaneously. The equal-power construction uses the sequence method of the [line-array result](chain.md). For the sharp bound, each later band has two active potential pairs. Their positive weights in the inequality will cancel the leading term far beyond that band, allowing the next one to appear.

## 2. Reference data and the mixed inequality

Use $V_w=(1-r)w$, $t=1/r-1<1$, $F(x)=(1+e^x)^{-1}$, $g=F(1-F)$ and $V_\dagger=V_{w_\dagger}$. Let $x_m,y_m$ be the hot and cold offsets of the **center** of the critical interval at its positive optimum. Set
$$
   a=e^{-x_m},\quad b=e^{-y_m},\qquad
   \Phi(z)=F(x_m+z)-F(y_m+z/r),\qquad
   \eta=\Phi(\ell/2)=\Phi(-\ell/2).
$$
Define
$$
 \begin{aligned}
       c&=\frac{1-e^{-\ell}}{1-e^{-\ell/r}},&
       m&=\frac{\eta}{a e^{\ell/2}(1-c)},&
       h_*&=\frac{e^{t\ell/2}}{c},\\
       \theta&=\frac{1-m}{1+a^{-2}},&
       \lambda_*&=\frac{h_* e^{\ell/2}(1-c)}{\eta},&
       \lambda_*^+&=(1-\theta)\lambda_*,\qquad
       \lambda_*^-=\theta\lambda_* .
 \end{aligned}
$$
Section 2 of the [first gain proof](opening.md) gives $0<m<1$, so both weights are positive. Direct substitution gives
$$
        -h_*+\lambda_*^+ a-\lambda_*^-/a=0,\qquad
        \beta_*:=1-\lambda_*^+ b+\lambda_*^-/b>0 .                 \tag{1}
$$


Indeed let $p_i,q_i$ be the hot and cold endpoint occupations at criticality, and $\rho=e^{-y_1+x_1}=(b/a)e^{t\ell/2}$. Then $\lambda_* b=\rho/(cm)$, while
$$
          cm/\rho=\frac{(1-q_1)(1-q_2)}{1-p_1-p_2+\eta}>1
$$
by $q_i=p_i-\eta$.

The **mixed inequality** needed is that
$$
  M_*(z)=-h_* e^{-z}+e^{-z/r}
                +\lambda_*^+ \Phi(z)+\lambda_*^-\Phi(-z)           \tag{2}
$$
has just two zeros, both simple, at $z=\pm\ell/2$, and is strictly negative between them and strictly positive outside. The endpoints vanish directly by the choice of $c$.

It holds for every $r_c<r<1$ by [the two-polarity comparison](mixed.md), after replacing its coordinate by $z+\ell/2$ and multiplying its difference by $\lambda_*$. There is also a direct limiting check for $r>r_c$ sufficiently close to $r_c$. Indeed then $\ell\to0$ by [the endpoint law](endpoints.md). The data converge to the critical single-line data with $c\to r_c$, $h_*\to1/r_c$. Thus (2) at the limit, divided by $\lambda_*$ at the limit, is exactly the difference in the sharp translated inequality (8) of the [three-band proof](third.md) at its largest allowed negative fraction. It is strictly positive away from zero with strictly positive second derivative at zero. This gives the signs and simplicity on every fixed compact set for sufficiently close ratios, by strict convexity near zero and the two known zeros. The left tail is uniformly positive by dominance of $e^{-z/r}$. The right tail is $\beta_* e^{-z/r}+O(e^{-2z})$ by (1), with positive limiting coefficient by the same strict bound there (using $p_1=p_2$ at the limit). This proves the claim.


## 3. Constructing the equal-power filter

Let $J(d)$ denote the maximum power of a single full band of width $d$ and $w(d)$ its normalized voltage there. By [the interval proof](band-test.md), the positive-voltage optimum is nondegenerate, and $J,w$ are analytic with $w'(d)<0$ and $J'(d)>0$. The last derivative is the voltage times the positive endpoint current density.

Use band widths $\ell_i$ and centers $X_i$ for $i\ge0$. Prescribe
$$
    Q_i=e^{-(X_i-X_{i-1})}=Q u_i\quad (i\ge1),\qquad u_1=1.
$$
The parameter $Q$ is small and positive. Introduce $H=Q^t$, temporarily independent, so that the cold counterpart of $Q_i$ is represented by $QH u_i^{1/r}$. For $d$ near $\ell$, seek widths near $d$ and $u_i$ near one. Let $P_i^\pm$ be the powers maximized locally near the two isolated optimum settings at band $i$, using the entire device. Solve
$$
     P_i^+=J(d)\quad(i\ge0),\qquad
     (P_i^+-P_i^-)/Q=0\quad(i\ge1).                               \tag{3}
$$

**Analytic construction.** Equations (3) have a branch analytic in $d,Q,H$ near $\ell,0,0$ with $\ell_i=d$, $u_i=1$ at $Q=H=0$. The sequence spaces ensure exponential convergence of the widths and $u_i$ to constants.


Use the weighted variation norm on sequences starting at $j$,
$$
        \|v\|_j=|v_j|+\sum_{i\ge j}2^{i-j}|v_{i+1}-v_i|.
$$
Use $j=0$ for widths, $j=1$ for $u$ with first value fixed, $j=0$ for the first output of (3) after subtracting $J(d)$, and the norm $\sum_{i\ge1}2^{i-1}|v_i|$ on the second output.

Here are details justifying analytic dependence in these spaces, adapting Section 5 of the line-array proof. At band $i$ use relative center offsets $x,y$ in the two leads so that $V=x-r y$. For a band $k$ places to the right of $i$, let $U$ be the product of the $k$ intervening $u$ entries. Its power is the integral over $|z|\le\ell_{i+k}/2$ of
$$
       V\,[D_0(Q^k U e^{-x-z})-
                  D_0((QH)^k U^{1/r} e^{-y-z/r})],
                \qquad D_0(b)=b/(1+b).
$$
For a band to the left reflect $x,y$, exchanging $V$ with $-V$, and use the corresponding width and product. The central band uses the ordinary Fermi formulas. For small complex neighborhoods integrate with $z$ parametrized by the width times a real variable in $[-1/2,1/2]$. Take individual analytic powers of the $u$ entries near one.


Each remote contribution is bounded by $C(C'|Q|)^k$ there, including first derivatives in the band width or any intervening $u$ entry, and any fixed number of control derivatives. Thus the optimizing controls at each site continue analytically from its isolated optima, uniformly in $i$, by uniform invertibility of the isolated Hessians. For example, iteration with the inverse reference Hessian on a fixed small control ball is a uniform contraction. The displacement from the isolated controls is $O(Q)$.

After subtracting $J(\ell_i)$ and dividing by $Q$, the positive peak is a single function of the centered array. For two such arrays the change of this function is bounded by
$$
          C\sum_{k\in\mathbb Z}8^{-|k|}
                (|\Delta\ell_{i+k}|+|\Delta u_{i+k}|).            \tag{4}
$$
Extend the widths constantly to the left and the gap variables by zero, with any product crossing a zero interpreted as missing. To see (4), the optimized value derivative in a remote entry comes from its explicit derivative at the maximizing controls. Summing the stated bounds over all affected terms and dividing by $Q$ gives the geometric weights for small enough $|Q|$. The central width derivative after subtracting $J(\ell_i)$ is $O(Q)$ before division by the displacement estimate. Missing products in only one array cause no difficulty. At a changed zero entry the gap difference is bounded below, and the affected remote terms can be bounded directly. Equivalently, first compare arrays with identical masks of missing entries, and for differing masks compare each to the array omitting the union of missing entries. Removing terms changes the optimized value by at most a constant times their uniform small bound, by the control contraction or interpolation in their common prefactor.


Apply (4) to shifts by one site for the first output, accounting also for $J(\ell_i)-J(d)$, and to reflection about $i$ for the second, where the isolated terms cancel. Reflection changes the entries at $i+k$ to the widths at $i-k$ and gap variables at $i+1-k$. At each offset $k$ the sum over $i$ of the resulting differences weighted by $2^i$ costs at most a constant times $(1+|k|)2^{|k|+1}$ times the input norms plus the boundary jump, by summing successive differences. This is summable against $8^{-|k|}$. The outputs are therefore locally bounded in the required norms and analytic coordinatewise, including the removable division at $Q=0$. They are analytic in norm as well. Apply the Cauchy formula on complex lines through each base point, summing the absolute estimates in the output norms to bound all Taylor coefficients geometrically on a smaller ball. Polarization makes the coordinatewise homogeneous terms continuous polynomials in norm, giving convergent series.

At $Q=H=0$ the first output is $J(\ell_i)-J(d)$ and the second is
$$
   2 V_i(a_i+a_i^{-1})
    \left[\sinh(\ell_{i+1}/2)u_{i+1}
                    -\sinh(\ell_{i-1}/2)u_i\right] ,
$$
where $V_i$ and $a_i$ are the voltage and exponential of the negative hot center offset at the positive isolated optimum of width $\ell_i$. Indeed only the adjacent hot tails contribute to this derivative in $Q$. The derivative through the controls vanishes by stationarity. At constant widths $d$ and $u_i=1$ the derivative in the unknowns is triangular, with diagonal blocks $J'(d)$ times the identity and a positive multiple of the forward difference in $u$. The latter is an isomorphism to the indicated weighted summable sequences by summing from the fixed initial entry. The analytic implicit function theorem now gives the branch.


Since the normalized voltage near the first band is $w(d)$ at $Q=0$ and $w'(d)<0$, we can further solve analytically for $d=d(W,Q,H)$ so that this first positive peak has normalized voltage exactly $W$. This determines the array and its isolated-neighborhood controls for every small physical $Q$.

At such $Q$ the positive peaks in (3) and all the later negative peaks are global. Indeed the positive part of the power density at hot offset $x$ is bounded by $|x|F(|x|)$ and vanishes unless $|V|<(1-r)|x|$. Since $0\le f\le1$, the total contribution from $|x|>R$ is uniformly small for large $R$. Thus any controls yielding power at least $J(d)$ must have bounded voltage and hot potential within a bounded distance of a band center. In this range, all other bands give uniformly vanishing $C^2$ contributions as $Q\to0$ by the geometric gaps in the exponential variable. By nondegeneracy and uniqueness in each polarity on one band, only the designated local optima can compete. A negative peak near band zero loses strictly by reflecting the potentials about $X_0$, since all later bands contribute negatively there and positively after reflection.


## 4. Constructing the supporting inequality

Translate so that at the first positive peak the hot potential vanishes. Thus $X_0$ is the first center's hot offset and $x$ denotes energy. Let $s_i^\pm(x-X_i)$ be the power density at a positive or negative peak near band $i$, divided by $V_\dagger$. If $x_i^\pm,y_i^\pm,V_i^\pm$ denote its two center offsets and signed voltage, then
$$
       s_i^\pm(z)=\frac{V_i^\pm}{V_\dagger}
                   [F(x_i^\pm+z)-F(y_i^\pm+z/r)] .
$$
We seek coefficients $C,D$, and strictly positive summable weights $K_i\lambda_i^\pm$ for $i\ge1$, making
$$
 \begin{aligned}
   M(x)&=G_0(x-X_0)+\sum_{i\ge1}K_i G_i(x-X_i),\\
   G_0(x-X_0)&=C g(x)-D g((x-V_W)/r)
                          -[F(x)-F((x-V_W)/r)],\\
   G_i(z)&=\lambda_i^+ s_i^+(z)+\lambda_i^- s_i^-(z)
                       \qquad(i\ge1)
 \end{aligned}                                                     \tag{5}
$$
vanish at every endpoint. We will verify strict negative sign inside all the bands and strict positive sign outside.


### Normalizing the two right tails

For every $i\ge0$ write
$$
       G_i(z)=A_i e^{-z}+B_i e^{-z/r}+R_i(z),\qquad
       R_i(z)=O(e^{-2z})\quad(z\to+\infty).
$$
The remainders are analytic in $e^{-z},e^{-z/r}$ near zero and start at degree two. Explicitly,
$$
 \begin{aligned}
    A_0&=(C-1)e^{-X_0},\qquad
    B_0=(1-D)e^{-(X_0-V_W)/r},\\
    A_i&=\sum_\pm\lambda_i^\pm(V_i^\pm/V_\dagger)e^{-x_i^\pm},\qquad
    B_i=-\sum_\pm\lambda_i^\pm(V_i^\pm/V_\dagger)e^{-y_i^\pm}
                   \qquad (i\ge1).
 \end{aligned}
$$
Use
$$
   H_i=H u_i^t,\qquad \beta_0=B_0,\qquad \beta_i=1+B_i\quad(i\ge1),
   \qquad K_0=1,\qquad K_i=K_{i-1}\beta_{i-1} Q_i H_i\quad(i\ge1).
$$
The $\beta_i$ will be bounded uniformly above and away from zero. Introduce unknowns $h_i$ for $i\ge1$. The required cancellations are
$$
   A_0+h_1 H_1\beta_0=0,\qquad
        -h_i+A_i+h_{i+1} H_{i+1}\beta_i=0\quad(i\ge1).              \tag{6}
$$
Indeed on the physical curve these equations make the two linear tail terms from all sites before $i$, evaluated at $X_i+z$, sum to
$$
                    K_i(-h_i e^{-z}+e^{-z/r}).
$$
This follows by induction. After adding site $i$ the summed coefficients in this coordinate are $-K_i h_{i+1}H_{i+1}\beta_i$ and $K_i\beta_i$, which acquire factors $Q_{i+1}$ and $Q_{i+1}H_{i+1}$ at the next site.


### Endpoint equations

At each site $i$ define the local normalized expression
$$
 \begin{aligned}
    N_i(z)={}&G_i(z)+{\bf1}_{i\ge1}(-h_i e^{-z}+e^{-z/r})\\
      &+\sum_{j<i}\frac{K_j}{K_i}R_j(X_i-X_j+z)
       +\sum_{j>i}\frac{K_j}{K_i}G_j(X_i-X_j+z).
 \end{aligned}                                                     \tag{7}
$$
The term with $h_i$ is omitted for $i=0$. Thus $N_i(z)=M(X_i+z)/K_i$ on the physical curve under (6). Impose
$$
                     N_i(\ell_i/2)=N_i(-\ell_i/2)=0
                                  \qquad(i\ge0).                    \tag{8}
$$

Introduce a further parameter $T$ by $Q=HT$. On the physical curve $T=Q^{1-t}$. Equations (6)–(8) extend analytically to $H=T=0$, with bounded sequences of unknowns $h_i,\lambda_i^\pm$ near the constants of Section 2 and bounded sequences of outputs, all in supremum norm. Use $C,D$ near the critical endpoint coefficients $1,D_\dagger$ of the [first gain proof](opening.md). At these data $\beta_0>0$, and $\beta_i=\beta_*>0$ for $i\ge1$ by (1).


To see analyticity, in terms spanning $k$ spacings extend the two exponentials of minus the distance as $Q^k U$ and $(QH)^k U^{1/r}$ with the same product convention as in Section 3. Evaluate the future terms of (7) by their convergent left tail expansions, with $K_j/K_i$ bounded by $(C'|QH|)^k$ for $j=i+k$. For $j=i-k$ the weight ratio contributes $(QH)^{-k}$ times an analytic factor bounded by $(C')^k$. Every term of the earlier remainder starts with at least two factors chosen from $Q^k,(QH)^k$. Their products divided by $(QH)^k$ give $T^k,Q^k,(QH)^k$, respectively, removing the singularity. All remaining factors have analytic bounded expansions for small parameters and bounded $z$. Thus these sums extend by uniform geometric estimates, also for small complex neighborhoods and for $z$ derivatives on compact sets. As in Section 3 the uniform coordinate bounds give analyticity in the sequence norm by Cauchy estimates. In particular both sums vanish at $H=T=0$.

### Solving for the unknowns

Fix $W,T$ near $w_\dagger,0$. Solve for $C,D,H$ and $(h_i,\lambda_i^+,\lambda_i^-)_{i\ge1}$. At $W=w_\dagger,\ T=0$ take $H=0$ and the reference values just given. Equations (6) and (8) hold. The primary interval uses its usual two endpoint identities. At each later site $N_i=M_*$ of (2), and (6) is just the first identity of (1).


The derivative in the unknowns is invertible in triangular order.

1. At $T=0$ the primary endpoints depend on $W$ alone through the isolated band, since $Q=0$. The first two equations (8) at $i=0$ determine $C,D$ by the two rows $(g(x_j),-g(y_j))$ at distinct endpoints, independent since $g(y)/g(x)$ decreases for $x>W$.
2. The first equation (6) then has derivative $h_*\beta_0>0$ in $H$ and no sequence derivatives at the reference values.
3. The remaining equations separate into identical three-dimensional blocks with respect to the sequence variables. In (8) the two rows in each block are
$$
                (-e^{-z},\eta,\eta),\quad z=\pm\ell/2 .
$$
They determine $h_i$ and the sum of the weights at site $i$. The row of (6) is $(-1,a,-1/a)$, giving the split uniquely. This fixed invertible block gives a bounded inverse on bounded sequences.

The analytic implicit function theorem gives the desired solution near $w_\dagger,0$. It has all $h_i,\lambda_i^\pm,\beta_i$ positive and uniformly bounded above and away from zero. At $W=w_\dagger$ the solution has $H=0$ for all small $T$. Indeed at $H=0$ the primary endpoints fix $C=1,D=D_\dagger$, so the first equation (6) holds automatically, and the later equations alone continue by the same block derivative. Thus
$$
  H=(W-w_\dagger)\,F_0(W,T),\qquad
  F_0(w_\dagger,0)=\frac{-C'(w_\dagger)a}{h_*(1-D_\dagger)b}>0,       \tag{9}
$$
where $C'(w_\dagger)$ is the derivative of the single-interval endpoint coefficient in the target, strictly negative by the transition theorem. The formula follows from the primary equation (6) at $T=0$.


Finally let $\sigma=W-w_\dagger>0$ and $\gamma=(1-t)/t>0$. To impose the physical relation, solve
$$
         Y=F_0(W,\sigma^\gamma Y^\gamma),
              \qquad H=\sigma Y,\qquad Q=H^{1/t}.
$$
There is a unique nearby positive solution analytic in $\sigma,\sigma^\gamma$ as independent parameters, since the derivative in $Y$ of the right side vanishes at the base point. This gives the exact filter of Section 3 and the candidate power $J(d(W,Q,H))$.

For the spacings write $\delta=1-C(W)$ using the single-band coefficient from [the first gain law](opening.md), where also $D(W)$ and $L$ are defined. Then (9) gives
$$
  Q^t\sim\frac{\delta a}{h_*(1-D_\dagger)b}
          \sim\frac{c\delta}{1-D(W)}e^{t(x_{1\dagger}-W)}
          =e^{t(x_{1\dagger}-L)}.
$$
Since $u_i\to1$ uniformly as $\sigma\to0$, all spacings have the asserted form. Exponential convergence in the index follows from the weighted variation norm for $u_i,\ell_i$.

## 5. Strict signs on the whole line

For fixed $R$ inspect $|x-X_i|\le R$. On the primary neighborhood $M(X_0+z)$ converges in $C^1$ to the single-interval supporting density at criticality. That density has just the two simple zeros and strict signs by Section 3 of the [finite frontier proof](../2026-12-20-optimal-bias/frontier.md). On every later neighborhood $M(X_i+z)/K_i=N_i(z)$ converges uniformly in $i$ in $C^1$ to (2) by (7), with the same strict sign pattern. Hence by the simple zeros and exact endpoints (8), on all these neighborhoods $M$ is strictly negative inside the bands and strictly positive off their closures, for sufficiently small $\sigma$.


On the far left $x=X_0+z$, $z\le-R$, the primary term has leading term $(C+1)e^{X_0+z}$ and error $O(e^{z/r})$. Future terms cost $o(1)e^z$ by their left tails and the geometric bound on $K_i$. Thus positivity holds for large $R$.

In a gap write $D_i=X_{i+1}-X_i$ and $x=X_i+z$, $R\le z\le D_i-R$. By (6) the sum through band $i$ is
$$
      K_i\beta_i\,[e^{-z/r}-h_{i+1}H_{i+1}e^{-z}]
                          +O(K_i e^{-2z}).
$$
The remainder estimate is uniform. The earlier remainders have the geometric factors of (7) with the additional decay $e^{-2z}$, and the current one has this bound directly. Relative to $K_i\beta_i e^{-z/r}$ the negative hot term costs at most $C' e^{-tR}$ by $H_{i+1}=e^{-t D_i}$. The error costs at most $C'e^{-(2-1/r)R}$. Future terms cost in absolute value at most $C'K_{i+1}e^{z-D_i}$ by the left tails and geometric summation, or at most $C'e^{-(1+1/r)R}$ in the same relative units. All exponents are positive. Fixing $R$ sufficiently large before taking $\sigma$ small proves strict positivity in every gap.


## 6. Global certificate

Let $f_*$ be the constructed array, with $P_*=J(d)$ its maximum power. For any other device orient and translate a qualifying global maximum to positive voltage $V_w$ and hot potential zero, and write its transmission in that coordinate as $f$, its power as $P$. The [stationary ceiling](../2026-12-20-optimal-bias/voltage.md) gives $W\le w<2$. In (5) replace $V_W$ in the primary density alone by $V_w$, calling the result $M_w$. Since $D<1$ we have $M_w\ge M$ by monotonicity of $F(y)-Dg(y)$. Put
$$
    k=C-rD,\quad A_w=(V_w-k)/V_w^2,\qquad
    \Lambda=\sum_{i\ge1}K_i(\lambda_i^++\lambda_i^-)/V_\dagger .
$$
The primary integral of $M_w$ against $f$ is $-A_w P$ by stationarity. Each remaining power test earns at most $P$ and is an equality on $f_*$ at its own maximum power. All integrals are absolutely convergent since each translated Fermi difference has uniformly bounded integral in absolute value, the weights are summable, and $f$ is bounded. Therefore
$$
       (-A_w+\Lambda)P
         \ \ge\ \int M_w f
         \ \ge\ \int M f
         \ \ge\ \int M f_*
         \ =\ (-A_W+\Lambda)P_* .
$$
The third inequality is exactly the sign property of Section 5. Since $\Lambda\to0$ and $1-r<1-rD_\dagger<V_\dagger$ by the interval test, $A_w-\Lambda$ is bounded below by a positive constant and increases strictly over $W\le w\le2$ for all small $\sigma$. Consequently $P\le P_*$, with equality only at $w=W$ and $f=f_*$ almost everywhere by strict signs. This proves the optimality and uniqueness statements. In particular all other maximizing settings on this array have smaller normalized voltage magnitude, since the spectrum has a left edge and cannot coincide with a nontrivial translation or a reflection of itself.


## 7. Approximation by finite devices

Fix a target $W$ in the interval of the theorem and first use the array for a slightly larger target $W'$. Its optimal power tends to that for $W$ as $W'\downarrow W$ by the analytic construction. We show that the selected peak can be approximated by unique maxima of finite unions of full bands. This will keep the normalized voltage strictly above $W$.

Add a very narrow full band in the first gap just beyond the right endpoint of the initial band, at a fixed small distance from it. The first positive peak earns a strictly positive power contribution per unit added length, uniformly for the parameters under consideration, by positive endpoint current at criticality. Near all later centers the possible increase per unit length at bounded relative controls is uniformly small by the large separation, less than half that gain after restricting to sufficiently small $\sigma$. To make this precise, the argument after (3) restricts competing controls to fixed small neighborhoods of the isolated optima at the centers, with a strict uniform gap away from these neighborhoods. Indeed the width and control limits are uniform, and the tail bound there is uniform. A narrow addition changes power from above by at most a constant times its length everywhere, by the positive density bound. At this fixed device the primary negative peak already has a strict power gap, preserved after choosing the added width sufficiently small. Near the selected positive peak the powers change in $C^2$ by arbitrarily little, so this peak persists uniquely and nondegenerately. It now has a uniform positive power gap outside each of its neighborhoods for the fixed perturbed device.


Multiply the perturbed transmission by a Lipschitz taper $\psi_R$ equal to one on $[-R,R]$, zero outside $[-2R,2R]$, linear in between. At hot potential $h$ and bounded voltage the power changes from the old power times $\psi_R(h)$ by $O(1/R)$ uniformly, because the density is bounded by $C e^{-|x-h|}$ and $|\psi_R(x)-\psi_R(h)|\le |x-h|/R$. The compactly supported device has a maximum, its voltage is bounded by the threshold proof, and its powers converge in $C^2$ locally to those before tapering. The strict gap and nondegeneracy therefore give convergence and uniqueness of the maximizer.

For each fixed $R$ approximate the tapered transmission on a fine partition by filling a single subinterval of equal integrated transmission in each cell. The powers converge in $C^2$ on compact control sets by uniform continuity, and escaping controls have uniformly negligible positive power by the common compact support. This gives the desired full-band approximations and completes the proof.
