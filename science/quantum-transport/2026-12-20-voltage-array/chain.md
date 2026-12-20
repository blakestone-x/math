# The exact voltage ceiling and its semi-infinite optimizing spectrum

## 1. Statement

Use the direct two-terminal problem of the [temperature threshold](../2026-12-20-optimal-bias/voltage.md). Both potentials are free, the spectrum is fixed during operation, and no heat constraint is imposed. We take the supremum of normalized voltages
$$
             w=\frac{|\mu_C-\mu_H|}{T_H-T_C}
$$
at global positive power maxima. When maxima tie, any of them is eligible. Enlarge the class of spectra to nonnegative measures $\sigma$ satisfying
$$
                   \int e^{-|x|}\,d\sigma(x)<\infty                \tag{1}
$$
in hot temperature units. This includes bounded measurable transmissions, finite positive measures and certain infinite arrays of lines. It ensures absolute convergence of the power and all derivatives on bounded control sets.

**Theorem.** For all $r=T_C/T_H>r_c$ sufficiently close to $r_c$, the following hold.

1. The voltage supremum in (1) is a maximum. Its value is exactly $W_{\rm global}$ of the [stationary comparison](../2026-12-20-optimal-bias/stationary.md), even when the latter is computed using only finite collections of bounded full-transmission intervals with a unique power maximum.
2. The spectrum attaining the enlarged maximum is unique up to translation, reflection and multiplication by a positive constant. It is an infinite array of point masses
   $$
                    \sum_{i=0}^\infty \alpha_i\delta_{X_i},
                       \qquad X_0<X_1<\cdots .
   $$
   The masses and consecutive spacings converge exponentially in the index to positive constants. The selected voltage occurs at the positive-voltage peak near the left endpoint line in these coordinates. At every later line, both polarities have peaks tied in power with it. Thus no bounded measurable transmission attains the ceiling.
3. There is a convergent analytic prescription for the exact ceiling. It involves solving the equal-power equations in Section 5 near a constant sequence, followed by a single scalar root in Section 6. With $q_i=\exp(-(X_i-X_{i-1}))$, one has uniformly in $i\ge1$
   $$
          q_i=q_1+O(q_1^2),\qquad q_1\sim e^{x_*}\tau ,
   $$
   using the [onset law](../2026-12-20-optimal-bias/onset.md). In particular the limiting spacing for a fixed $r$ diverges as $r\downarrow r_c$.

We build on the [finite-component proof](cascade.md) and [nonattainment for finite measures](infinite.md), referring to the latter as the finite-measure proof. The additional ingredients are compactness and approximation for (1), a discount argument for rival controls at unbounded potentials, and a sequence-space implicit function theorem. All claims about a transmission array are for ideal spectra of lines. The approximation in part 1 need not preserve a positive lower bound on power.

## 2. Existence and approximation by finite spectra

Let $\widetilde W$ be the supremum under (1). By the threshold theorem and the onset estimates it is finite and exceeds $w_0$ for $r>r_c$. Those upper proofs only use finite weighted integrals as in (1). As before translate and orient a selected maximum at $h=0,v=V_w=(1-r)w>0$ and normalize $G_H=g_c$, with $g_c=g(x_c)$ from the threshold. For a maximizing sequence at fixed $r$, the powers $P=V_w^2g_c$ stay bounded above and away from zero.

The local mass estimate (1) of the finite-measure proof applies unchanged, since all its integrals converge under (1) here. In particular, with $m(h)=\int g(x-h)d\sigma$,
$$
          m(h+y)+\sigma([h+y,h+y+1])\le C[m(h)+y^2] .            \tag{2}
$$
Thus the sequence has a locally weakly converging subsequence, and uniform polynomial growth gives convergence of all power derivatives locally in the controls. The limit satisfies (1) and $G_H=g_c$. The selected peak converges to a global maximum since all fixed competitors pass to the limit. This proves existence at fixed $r$.

### Finite approximation of a strictly selected peak

We give a truncation argument for a measure satisfying (1) with positive maximum power $P$. Suppose its selected peak is nondegenerate and has a strict power gap outside each neighborhood of its controls. It can be approximated in maximizing voltage by compactly supported spectra with a unique nondegenerate maximum.

Choose a Lipschitz cutoff $0\le\psi\le1$, equal to one through argument $1$ and zero from $2$ on. Put
$$
       a_R(x)=\psi\left(\frac{\log(1+|x|)}{\log R}\right),\qquad
                     d\sigma_R=a_R^2\,d\sigma,\qquad R>2 .
$$
On fixed bounded control sets the powers converge in $C^2$. The issue is exclusion of distant maximizing controls. At any positive power maximum of $\sigma_R$ one has $|V|\le V_{\max}$ by Section 6 of the threshold theorem. For all controls with this bound, write $s(x)$ for the power density and $P(h,V)$ for the original power. We claim
$$
 \left|\int s\,d\sigma_R-a_R(h)^2 P(h,V)\right|
     \le \frac{C}{\log R}(1+U),\qquad
          U=a_R(h)|V|\sqrt{m(h)} .                              \tag{3}
$$
Indeed $|s(x)|\le C|V|e^{-|x-h|}$. The logarithmic difference is bounded by $C(1+|x-h|)^2/(1+|h|)$ before division by $\log R$. For $|x-h|\le(1+|h|)/2$ use the logarithmic derivative bound, and outside this range use $|\log(1+|x|)-\log(1+|h|)|\le |x-h|$. Expand the difference of the squared cutoffs as $2a_R(h)(a_R(x)-a_R(h))+(a_R(x)-a_R(h))^2$. By (2), integrating a kernel $e^{-|x-h|}$ times any fixed polynomial in $|x-h|$ costs at most $C(1+m(h))$, and $m(h)\le C(1+h^2)$. These estimates give (3).

For $m(h)\ge1$ and $|V|\le V_{\max}$ we have
$$
               P(h,V)\le C|V|\sqrt{m(h)}-c V^2m(h),\qquad c>0 .
$$
The zero-voltage current bound is the small-voltage estimate of the finite-measure proof. For the second term, the derivative of the current in $V$ is $-r^{-1}\int g((x-h-V)/r)d\sigma$. On a sufficiently large fixed interval about $h$, the integral of $g(x-h)$ is at least $m(h)/2$ by (2) and $m(h)\ge1$. There the shifted cold kernel is bounded below by a fixed positive multiple of the hot kernel. Integration in voltage proves the inequality for either sign.

Hence at controls giving positive power on the truncation and with bounded voltage, $U$ is bounded uniformly in $R$. For $m(h)\ge1$ use (3) and the upper bound $C U-cU^2$ on the scaled original power, and otherwise this is immediate. Thus (3) costs $o(1)$ at every maximizing control of $\sigma_R$. Outside a fixed small neighborhood of the selected peak the positive part of $P(h,V)$ is uniformly below $P$ by hypothesis. Multiplication by the squared cutoff preserves this upper bound. The truncated maximizer must therefore converge to the selected controls and is unique by nondegeneracy. The usual approximations by finite atoms and then by shrinking disjoint full intervals preserve convergence and uniqueness at each fixed truncation.

### Selecting a peak by a small addition

Now let $r\downarrow r_c$ and take any enlarged optimizers. As in Section 2 of the finite-measure proof, on compact sets of controls we have $C^2$ convergence to the critical single-line power. This uses (2), stationarity and the weak concentration of the onset law. Thus the selected peak is nondegenerate, and the only possible other maximizing controls in any fixed bounded range approach its negative-polarity reflection. A point mass at $x_c+a$ for fixed small $a>0$ strictly favors the selected peak over every rival, uniformly along the sequence. This uses $\Phi(a)>\Phi(-a)$ from the [three-band result](third.md) for the reflected peak, and the voltage bound at remote rivals. The added mass also contributes strictly positive power at the selected peak.

For each fixed such device, add a sufficiently small positive multiple of that atom. The selected peak persists and its power increases to first order. On escaping controls the positive part of the power contribution of the atom tends uniformly to zero, by the bound $|x-h|F(|x-h|)$ and the necessary voltage condition for positive density. Thus the perturbed peak strictly beats all escaping controls with a uniform gap. On compact sets the strict first-variation advantage over tied rivals and local nondegeneracy give the same conclusion away from any neighborhood of the new peak. This produces the strict selection needed for truncation. Letting the perturbation tend to zero gives part 1 of the theorem.

## 3. Complementarity with unbounded rival controls

Apply the first-variation argument of Section 2 of the finite-component proof with the competing controls compactified by adding a point $\infty$ of density $s_\infty(x)=0$. Indeed at maximizing controls the voltage magnitude is bounded, so the densities vanish uniformly on compact sets of $x$ at this endpoint. Add the point as isolated if the rival set is compact. The extra strict inequality for an improving perturbation $\nu$ would be $\int s_0 d\nu>0$, exactly what is needed against escaping controls by the preceding selection argument. The uniform test at $x_c+a$ includes this extra inequality. Thus separation still gives
$$
 M=J-\|\Lambda\|s_0+\int s_\gamma\,d\Lambda(\gamma)\ge0,\qquad
                         \|\Lambda\|=o(1),                         \tag{4}
$$
where $\Lambda$ is on the compactified rival set. The argument at $x_c$ forcing small remote multiplier mass counts the point at infinity as remote too. The functions are analytic in $x$ on a common strip by bounded voltages and the Fermi formulas, uniformly bounded on a smaller strip, so the multiplier term is analytic as before.

We must still show $M=0$ on the spectrum. For finite rivals use the argument preceding (9) of the finite-measure proof, with discount $e^{-\beta|x|}$ for $0<\beta<1/2$. In detail (2), the exponential tails, $|V|\le V_{\max}$ and $V^2m(h)=P$ give
$$
   \int (1+|x-h|) e^{\beta|x-h|}|s_\gamma(x)|d\sigma
          \le C |V|(1+m(h))\le C'(1+|h|).
$$
Consequently
$$
 \left|\int e^{-\beta |x|}s_\gamma(x)d\sigma
                -e^{-\beta |h|}P\right|
       \le C'\beta (1+|h|)e^{-\beta |h|}.
$$
Fubini applies for fixed $\beta$ by absolute convergence after discount. The error is uniformly bounded and tends pointwise to zero as $\beta\downarrow0$. Since $\int Jd\sigma=0$, integration of (4) and monotone convergence give
$$
                  0\le\int M d\sigma=-\Lambda(\{\infty\})P .
$$
This excludes a multiplier at infinity and proves complementarity.

The same discount justifies all uses of integrated rival earnings over a tail in Sections 2–3 of the finite-measure proof. For rivals assigned to such a tail, the discounted integral over the whole spectrum converges in multiplier mean to $P$ per rival. On the complement, which lies on the other side of the separating gap, ordinary dominated convergence applies since the absolute contributions are uniformly small by the bounds there. Subtracting the two integrals gives the required lower bound on integrated tail earnings. The other terms are absolutely integrable by (2).

## 4. Structure forced at an optimizer

We detail how the preceding results give the hypotheses of the analytic construction below. The finite-measure proof from its Section 2 after (3) through its Section 3 uses no further finiteness assumption. Analyticity, complementarity and primary curvature leave a discrete spectrum, one primary atom, and no atoms to its left, by the same left-tail test. The local growth estimate (2) gives precisely the translated compactness used in the uniform gap step. That step therefore applies under its conditions (4)–(5), with no last atom allowed and with both polarities maximizing at every newly treated atom.

Write $X_0<X_1<\cdots$ for these atoms and $q_i=e^{-(X_i-X_{i-1})}$. The first remaining atom exists since $w>w_0$, and $q_1\to0$. Use $\delta=\sqrt{q_1}$ as in Section 4 of the finite-measure proof. For all sufficiently close $r$, a first $J$ with $q_J>\delta$ is impossible. Indeed along any sequence with such a failure, the identical first-failure argument there gives both polarities through $J-1$, masses tending uniformly to one through $J$, and a tail beyond $J$ of exponentially weighted size $o(1)$ relative to $X_J$. Equations (10)–(14) there and their total variation contradiction use only these bounds. The only earlier use of finite total mass at that stage was to force a first failure, which is unnecessary here. There can be no terminating atom either by the uniform step. We obtain an infinite array, with
$$
           \sup_i q_i\le\delta,\qquad
           \sup_i|\alpha_i-1|\to0 .
$$
Uniformity of the mass convergence follows by applying the sequential step at any selected indices. All positive peaks and all negative peaks except that at $X_0$ give the same power $P$. Here and below a peak near a line refers to the unique local maximum in a small control neighborhood of its corresponding isolated optimum.

We need a strengthened variation estimate. Rescale masses so $P=P_{\rm line}=V_0\Phi_r(0)$, the single-line power per unit mass. This keeps the masses uniformly close to one. Put $d=\sup_i q_i\le\delta$. Equation (11) of the finite-measure proof on the infinite array gives $\alpha_i=1+O(d)$ uniformly, by the geometric sum of the remote densities. Apply its variation estimates to a truncation through any $J\ge2$, now with $d$ replacing $\delta$. The tail quantity $T$ in (10) there is $O(d)$ uniformly by bounded masses and the geometric sum. Hence the total errors (12) cost $O(d^2)$. In the notation $S_J=\sum_{i=1}^J|\alpha_i-\alpha_{i-1}|$ and $Q_J=\sum_{i=1}^{J-1}|q_{i+1}-q_i|$, the two comparisons give
$$
            S_J\le C(Q_J+d),\qquad
            Q_J\le C d(S_J+Q_J+d).
$$
The terminal mass difference included in the first comparison costs $O(d)$ as well. Thus $Q_J=O(d^2)$ and $S_J=O(d)$ independently of $J$. Letting $J$ tend to infinity gives $d\le q_1+C d^2$, so with $Q=q_1$
$$
 \sum_{i\ge1}|\alpha_i-\alpha_{i-1}|=O(Q),\qquad
 \sum_{i\ge1}|q_{i+1}-q_i|=O(Q^2).                                \tag{5}
$$
In particular all $q_i$ lie within $O(Q^2)$ of $Q$.

## 5. Solving the equal-power equations analytically

Choose $Q>0$ small, set $q_i=Q u_i$ for $i\ge1$ with $u_1=1$, and let $t=1/r-1$. Treat
$$
                    H=Q^t
$$
as an independent small parameter initially. This allows ordinary analytic functions in the two variables $Q,H$ despite the cold powers $q_i^{1/r}$. The physical relation is imposed after solving.

Let $P_i^+,P_i^-$ denote the two optimized powers near line $i$ for the array. The desired equations are
$$
  \begin{aligned}
         P_i^+-P_{\rm line}&=0 &&(i\ge0),\\
         (P_i^+-P_i^-)/Q&=0 &&(i\ge1).
  \end{aligned}                                                     \tag{6}
$$
They determine $\alpha_i$ for $i\ge0$ and $u_i$ for $i\ge2$. We show that near $r_c,Q=H=0$ there is a unique branch near the constant sequences in the bounded variation norm. Moreover its approach to the constants at infinity is exponentially fast.

For $b=1$ or $b=2$, use the Banach space of sequences $a$ starting at index $i_0$ with norm
$$
           |a_{i_0}|+\sum_{i\ge i_0} b^{i-i_0}|a_{i+1}-a_i|.
$$
Take $i_0=0$ for $\alpha$ and $i_0=1$ for $u$ restricted by $u_1=1$. The first output of (6) uses this same norm starting at zero. The second uses $\ell^1$ with weights $b^{i-1}$, starting at one. First consider bounded variation, $b=1$. By (5) every optimizer lies close in these input norms to $\alpha_i=u_i=1$.

### Analyticity on these spaces

Use relative potentials $h,v$ measured from line $i$. At the central line the density is
$$
             (v-h)\,[F(-h)-F(-v/r)] .
$$
For the line $k\ge1$ places to the right let $U$ be the product of the intervening $u$ entries. Put
$$
        p=Q^k U,\quad p_c=(QH)^k U^{1/r},\qquad
        D(z)=z/(1+z).
$$
Its density is
$$
           (v-h)\,[D(p e^h)-D(p_c e^{v/r})] .
$$
For the line $k$ places to the left use the same formula with $h,v$ replaced by $-h,-v$ and the corresponding left product. Omit missing lines. These formulas define the extension off the physical curve. For complex parameters in small neighborhoods use the product of the individual $u_j^{1/r}$ near one for $U^{1/r}$. All kernels are analytic there and the terms for distance $k$ and any fixed number of control derivatives cost at most $C(C'|Q|)^k$. Their derivatives in an intervening $u_j$ satisfy the same type of bound. The masses enter linearly.

Thus the two neighboring control optima at each site, continued from the isolated line, are analytic with common neighborhoods and uniform bounds. This follows from the implicit function theorem for the two control derivatives, with the same invertible Hessian at the constant reference array at every site. Equivalently, a fixed inverse Hessian iteration on a small control ball is a uniform contraction by the derivative bounds. For real physical parameters these optima are strictly nondegenerate local maxima.

Here are details verifying analyticity with the stated sequence norms. Extend $\alpha$ constantly to the left of zero and $u$ by zero at indices $\le0$, treating any product crossing this zero region as missing. The two powers at each site can be computed with the **same** positive-peak function on the array as seen in its original or reflected orientation. The reflected array about $i$ has relative mass and gap entries $\alpha_{i-k}$ and $u_{i+1-k}$ in place of $\alpha_{i+k}$ and $u_{i+k}$. Each optimized value is the central mass times $P_{\rm line}$ plus an error of order $Q$. After dividing this error by $Q$, differences between values for two centered arrays satisfy
$$
 C\sum_{k\in\mathbb Z} 8^{-|k|}
                   (|\Delta\alpha_{i+k}|+|\Delta u_{i+k}|)        \tag{7}
$$
as an upper bound in absolute value, for sufficiently small fixed neighborhoods. Indeed remote terms at distance $l$ after division are bounded with first array derivatives by $C(C'|Q|)^{l-1}$, and summing over distances at least $|k|$ gives (7) for remote coordinates. If a factor is missing on only one side of a comparison, the corresponding gap change has magnitude bounded below, so this bound follows directly for that term. The same estimates apply to control gradients. At the optimizing controls the displacement from the isolated optimum is $O(Q)$ uniformly. The central contribution after subtracting the isolated value has zero first control derivative at the isolated optimum and costs $O(Q^2)$. The difference in displacements is at most $C|Q|$ times the weighted sum in (7), by comparing the two gradient equations after division by their central masses, using the uniform contraction. This proves (7) including the effect of optimizing and changes at the center. These bounds hold for complex entries near one as well.

For the first output use (7) with a shift by one site and include the central mass term. For the second use reflection, which cancels the central mass term. In sums over $i$ with weight $b^i$, a shift by one in the input entries at offset $k$ costs at most a constant times $b^{|k|+1}$ times the weighted variation, including the left boundary jump. A reflection difference costs at most $C(1+|k|)b^{|k|+1}$ times the same norm by summing successive differences. Both estimates are summable against $8^{-|k|}$. Hence the outputs are locally bounded in the required norms. Divisibility by $Q$ in the second output is analytic coordinatewise since the two central values agree at $Q=0$. These coordinate estimates imply Banach-space analyticity. For example apply the one-variable Cauchy formula along complex lines to the initial entries and weighted differences for the first output and to the weighted entries for the second. Summing absolute values gives geometric norm bounds on Taylor coefficients on smaller balls. The coordinatewise Taylor polynomials are continuous homogeneous polynomials there by polarization and these bounds, so the series converges in norm. This argument works for both $b=1$ and $b=2$.

### The derivative and the physical branch

At $Q=H=0$, with $A_r=e^{-x_*}$, the two outputs are
$$
 (\alpha_i-1)P_{\rm line},\qquad
 V_0(A_r+A_r^{-1})
            (\alpha_{i+1}u_{i+1}-\alpha_{i-1}u_i).
$$
Indeed at first order only the hot tails of the two immediate neighbors contribute, and the derivative through the optimizing controls vanishes by stationarity. Thus the constant arrays solve (6). The derivative in the unknowns has an invertible triangular form. The first row is $P_{\rm line}$ times the identity on mass variations, and the second row on gap variations with first value zero is a nonzero multiple of
$$
                 \Delta u\longmapsto
                          (\Delta u_{i+1}-\Delta u_i)_{i\ge1}.
$$
The latter is an isomorphism to the weighted $\ell^1$ space by summing from the prescribed initial value. The mass part of that row is bounded into the same space by the definition of the norm.

The analytic implicit function theorem now gives the unique branch in either norm. The $b=2$ solution belongs to the $b=1$ neighborhood and hence agrees with that branch. In particular both the masses and the rescaled gaps converge exponentially to their limiting values, which are near one and positive. For physical $Q,H$ this also holds for the spacings $-\log(Q u_i)$ at each fixed $Q>0$.

Conversely, for every sufficiently small positive $Q$ and $r$ near $r_c$ on the physical curve, the solution just constructed gives an admissible array with these peaks globally maximizing power. The positive power density bound $|x-h|F(|x-h|)$ and the necessary condition $|V|<(1-r)|x-h|$ at positive density confine any controls with power at least $P_{\rm line}$ to within a fixed distance of some line and to bounded voltage. Indeed masses are uniformly bounded and the gaps are uniformly large, so the sum of contributions from hot offsets of magnitude above $R$ tends uniformly to zero as $R$ grows. In such a neighborhood all other lines give vanishing $C^2$ contributions as $Q\to0$, uniformly in the center. Thus only the two isolated optimum neighborhoods can compete, each having a unique strict local maximum. The positive peaks and all interior negative peaks tie by (6). A negative peak near $X_0$ loses strictly on reflection about $X_0$, since every other line lies far to the right. This proves the converse. By (5) and uniqueness in the bounded variation norm, all enlarged optimizers are among these arrays for sufficiently close $r$.

## 6. One remaining scalar maximum

Let $\mathcal W(r,Q,H)$ be the analytic normalized voltage at the positive peak of line zero from the preceding construction. Write $A_r=e^{-x_*}$, $B_r=e^{-y_*}$ and
$$
 C_r^*=(1-r)g(x_*)(2-db_*),\qquad b_*=\tanh(y_*/2),\qquad
 \epsilon=1-c(r),
$$
with $c,d$ as in the threshold theorem. Then
$$
 \mathcal W(r,Q,H)=w_0+
       \frac{Q}{C_r^*}\,[\epsilon A_r-(1-d)B_r H]
                      +Q^2 R(r,Q,H)                              \tag{8}
$$
for an analytic $R$ near $(r_c,0,0)$.

Indeed at $Q=0$ the mass equations give $\alpha_i=1$ independently of small $H$. At the first line the signed stationary density $A_w$ from Section 2 of the three-band result vanishes at the isolated optimum, its position derivative vanishes there, and its $w$ derivative is $C_r^*$. Multipliers from the change of the first mass thus give no first-order term. Only the next line contributes at first order, with $u_1=1$. Its hot and cold terms in $A_w$ are $-\epsilon A_r Q$ and $(1-d)B_r QH$. This stationary computation applies also off the physical curve. The extensions of the Fermi tails in Section 5 have the usual control derivatives since $Q,H$ and the products of the gap entries are held fixed when varying the controls. This proves (8).

Set $W(Q)=\mathcal W(r,Q,Q^t)$ for fixed $r$. Then uniformly for small $Q>0$,
$$
 \begin{aligned}
 W'(Q)&=\frac{\epsilon A_r-(1-d)B_r Q^t/r}{C_r^*}+O(Q),\\
 W''(Q)&=-\frac{(1-d)B_r t}{r C_r^*}Q^{t-1}+O(1).
 \end{aligned}
$$
The remainder bounds follow by differentiating the analytic last term of (8) on the physical curve. Since $0<t_c<1$, $W$ is strictly concave for all sufficiently small $Q>0$, uniformly near $r_c$. For $r>r_c$ its initial slope is positive. There is a unique root of $W'(Q)=0$ in this small interval for all sufficiently close $r$, and that root satisfies
$$
 Q\sim Q_*=\left(\frac{r\epsilon A_r}{(1-d)B_r}\right)^{1/t}
             =e^{x_*}\tau.
$$
For instance compare the signs of $W'$ at fixed multiples of $Q_*$ less than and greater than one, using $Q_*=o(\epsilon)$.

All enlarged maximizers are represented by this branch with $Q\to0$. Conversely every small physical $Q$ on the branch gives the displayed voltage at a global power maximum. Thus the unique root prescribes the exact value $W_{\rm global}=W(Q)$ and proves uniqueness of the optimizing spectrum up to the stated symmetries.

The scalar prescription itself can be made analytic in small independent parameters. Write $Q=Q_* U$, divide the equation for $W'$ by $\epsilon A_r/C_r^*$ and use $Q_*^t=r\epsilon A_r/((1-d)B_r)$. It becomes
$$
    1-U^t+(Q_*/\epsilon)\,U\,
           \mathcal R\!\left(r,Q_* U,\frac{r\epsilon A_r U^t}{(1-d)B_r}\right)=0
$$
with analytic $\mathcal R$ from the remainder in (8). Treat $Q_*/\epsilon$ as a small independent variable and $Q_*=\epsilon(Q_*/\epsilon)$. The derivative at $U=1$ in the limiting equation is $-t_c\ne0$. Hence $U$ and the value in (8) are given by convergent series in $r-r_c$ and $Q_*/\epsilon$ near zero. The implicitly defined sequences in Section 5 can likewise be expanded recursively using the triangular derivative there. This describes more than a leading-order spacing or voltage law.
