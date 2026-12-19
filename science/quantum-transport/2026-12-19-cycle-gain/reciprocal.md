# The reciprocal branch and the next directional advantage

Use the same assumptions as in [the directional uniqueness proof](branch.md). **Proposed theorem.** For all sufficiently small positive deficits $\delta$ the reciprocal maximizer is also unique in its state and probabilities almost everywhere, modulo probe labeling and particle-hole reflection. Its state parameters, cuts and normalized power have convergent expansions in $\sqrt\delta$. Both productive joints are genuine competition switches, with no intervening reflection gaps. The optimum is at the exact target efficiency. The same uniqueness holds at all sufficiently small prescribed positive heats or heat caps, with expansions in the fourth root of heat.

Write $N_{\rm D},N_{\rm R}$ for the maximal powers divided by $K_*\delta^2$. The next refinement of [the directional gain](third.md) is
$$
 N_{\rm D}-N_{\rm R}
 = 4(\mathcal C/12)^{3/2}\delta^{3/4}
     +\frac{\mathcal C^2}{192}\left(25(J/R)^2-2\right)\delta
     +O(\delta^{5/4}).                                               \tag{1}
$$
Here $J=C_B-C_A$ is the difference of the coefficients in (7) of the directional uniqueness proof, $R$ is the return cost there, and either limiting shape gives the same square. The second coefficient in (1) is temperature-independent and lies strictly between $-0.728162333$ and $-0.728162332$. There is no explicit onset scale for this asymptotic statement.

## 1. The size of the reciprocal overlap

Retain the notation $t^4=L_*\delta/(1-\delta)$, $\eta=t^4 v/v_*$, $s_i=s+u_i$, $\sum u_i=0$, $d=1-H$ and $b_A=d+l$, $b_B=-d+l$ of the directional uniqueness proof. Here $J$ always denotes the coefficient difference above. Existence, support and efficiency equality follow from Section 1 of that proof with reciprocal matchings and the [reciprocal support argument](small.md). For completeness, enlarging to symmetric probabilities first gives the same maximum by current projection. The supporting prices force a unique maximizing matching off the finitely many ties. Any individually optimal symmetric probabilities have the same terminal currents as this matching by projection. The matching is a single swap or reflection at each such point. In a swap the entire occupation gap is required from its two endpoints. A path through any distinct intermediate occupation would use strictly more than unit capacity at the source to carry the same amount. Thus the physical probabilities also agree, since all occupations are distinct away from the finite tie set. More explicitly, orient all currents down the occupation order and decompose into source-to-sink paths. A single source and sink remain, and every indirect path has strictly smaller first gap. In the reflection case the acyclic flow has zero divergence and is zero.

Describe a productive swap by its **actual** right endpoint $T_i=s_i$ in the coordinate $T_i=(x_C-x_i)/\eta$. Take its initial left endpoint at $T_i=0$. At the joint from earlier $i$ to later $j$ trim the start of $j$ if the end of $i$ extends beyond it. In $y=z/\eta$ units the trim length is
$$
 \gamma_{ij}=\left[\frac{b_i+s_i}{1-\eta a_i}
                         -\frac{b_j}{1-\eta a_j}\right]_+ .
$$
This describes every maximizing matching for small deficits by the monotone crossing of rewards in Section 2 of the single-cycle argument. In particular $s_i\to1$. Conversely all nearby choices produce physical swaps by this trimming rule. The three return swaps stay unchanged in form.

As in Section 2 of the directional uniqueness proof solve for $s,l$ and the three signed return currents using the four balances and efficiency equality. The removed integrals vanish quadratically in each positive trim length since they start at logit equality. Thus the five equations are continuously differentiable even at a touch, with the same nonsingular Jacobian at zero. Each choice of active trims also has its own analytic continuation in $t^2$ and the parameters. The bound (2) there holds with these corrections as well.

To control the scale of $H$ first note that if neither joint is trimmed, the derivative of the reduced normalized power with respect to $H$ is $t^2(R+o(1))>0$. Indeed on the untrimmed analytic continuation at $t=0$ the productive terms and the equation determining $s$ are independent of $H$ even for nearby $u$. At $v=v_*,u=0$ the order-$t^2$ term for each nearby $H$ is $-2\sqrt{1-H}\,R(v_*,f,r)$ by (1) there and stationarity of the independent productive contribution in each endpoint at one. This proves the derivative claim by continuity, also at a touch. Hence at least one trim is positive at the optimum. Using both trim formulas and (2) there gives
$$
           |H|\le C\left(\sum\gamma_{ij}+\|u\|+t^2\right).           \tag{2}
$$
Indeed each expression inside its positive part is $H+O(\|u\|+H^2+t^2)$ and $H\to0$.

The independent productive terms in $3J'-2S'$ are $3s_i^2-2s_i^3+O(t^4)$ as before. Each trim loses at least a constant times $\gamma_{ij}^2$ there by integration from a simple zero. By (1)–(2) of the directional proof the internal cost is $t^2 R(v_*,f,r)$ up to $O(t^2(|H|+|v-v_*|+\|u\|+t^2))$. Thus for $X=\|u\|+\sum\gamma_{ij}+|v-v_*|$, the voltage quadratic and (2) give
$$
 N\le3-2t^2R(v_*,f,r)-cX^2+O(t^2 X+t^4),\qquad c>0 .
$$
The [reciprocal lower construction](third.md) achieves $3-2t^2R+O(t^4)$ with $R$ the shape minimum. Hence $X+|H|=O(t^2)$. Moreover $R(v_*,f,r)-R=O(t^2)$ and the shape tends along subsequences to one of the two limiting choices.

## 2. The two joints switch strictly

Write $H=t^2 k$, $v=v_*+t^2 V_2$, $s_i=1+t^2 w_i$, $l=t^2 l_2$. All scaled quantities are bounded by Section 1. Fix a converging subsequence and denote the limits by the same symbols in the following formulas. The normalized productive currents have second-order corrections $Q_i=2w_i$, since each trim removes only $O(t^4)$ in current. Thus
$$
                 w_0+w_A+w_B=-R.
$$
Inserting these $Q_i$ in (6) of the directional uniqueness proof gives $l_2=R/3-w_A+w_B$. In fact its Section 5 gives $l_2=(u d_1-w d_2)/2$ in that section's notation. Consequently $\gamma_{B0}/t^2\to[G_1]_+$ and $\gamma_{0A}/t^2\to[G_2]_+$, where
$$
 G_1=k+l_2+w_B,\qquad G_2=k-l_2+w_0 .
$$

Define the common voltage contribution
$$
 D(V_2)=\frac6{L_*}+\frac32 A''(v_*)V_2^2
   -2V_2\left.\partial_v(\sqrt{v/v_*}R(v,f,r))\right|_{v_*}
              +3\frac{g'(v_*)}{g_*}(h/2+1/4).
$$
The expansion of Section 4 of the directional uniqueness proof now gives
$$
 N=3-2t^2 R(v_*,f_{\rm act},r_{\rm act})+
      t^4\left[D(V_2)-2/F+\mathcal Q\right]+o(t^4),
$$
where the leading shape term keeps the actual coordinates. The remaining coefficients use limiting shape data, and
$$
 \begin{aligned}
 \mathcal Q={}&-3\sum_i w_i^2-4C_A w_A-4C_B w_B-2C_0+R k\\
              &-3[G_1]_+^2-3[G_2]_+^2 .                          \end{aligned}\tag{3}
$$
Indeed the returns still use (6)–(7) there, now with the above $Q_i$. The spacing enters through $-2R t^2\sqrt{1-t^2 k}$. The last line is exactly the leading cost from integrating the productive weight $6(1-T)T$ on each removed starting segment. Every trial $k,V_2,w_i$ obeying the one sum condition is available by prescribing the two width differences at order $t^2$ and using the implicit solution. At the exact limiting shape the leading term then has $R(v_*,f_{\rm act},r_{\rm act})=R$.

The [shape identities](branch.md) give
$$
 C_0=RJ/12,\qquad C_A=3R/4-J/2,\qquad C_B=3R/4+J/2 .
$$
The [rational check](branch_check.py) gives $0.098<|J|/R<0.099$. This ratio is temperature-independent since $C_A,C_B,R$ all scale as $\sqrt h$ with $h=1/(cT_H)$. Optimizing (3) under the sum condition gives
$$
 \begin{gathered}
 w_A=(9J-32R)/72,\qquad w_B=-(3J+76R)/144,\qquad
 w_0=-(15J+4R)/144,\\
 k=(9J+52R)/144,\qquad
 G_1=(4R-5J)/48,\qquad G_2=(4R+5J)/48,\\
                  \max\mathcal Q=(21J^2+260R^2)/144 .              \end{gathered}\tag{4}
$$
To check the solution, substitute $w_0=-R-w_A-w_B$ and differentiate in $w_A,w_B,k$ with both positive parts active. The three derivatives vanish at (4), and both $G_i$ are strictly positive by the bound on $J/R$. The objective is concave everywhere and has negative definite Hessian there, by the three width squares and at least one active trim square. Thus the maximum is unique.

The common voltage maximum and (4) are invariant across signs. The only difference between the two limiting choices is again $-2/F$, favoring $f<0$ by $4h/f_+$. Comparing with the trial just described forces this shape, the unique voltage correction, and (4) on every maximizing subsequence. In particular both actual trim lengths are positive for all sufficiently small deficits. As a trim starts at a logit zero and the preceding winning swap ends strictly after that point, the reciprocal switch is inside a positive-reward overlap. Indeed the later reward is strictly positive at the switch by its positive interior width. Equality of rewards there then requires a positive earlier reward as well.

## 3. Analyticity and the gain

Both trims being active, continue their oriented integrals analytically. Use $\epsilon=t^2$ and coordinates $v=v_*+\epsilon V_2$, $H=\epsilon k$, $u_i=\epsilon U_i$ with $\sum U_i=0$, and the two shape coordinates. The objective is analytic after solving the five equations in this chart. Its term of order $\epsilon$ is $-2R(v_*,f,r)$ independently of the scaled voltage, widths and spacing. Its term of order $\epsilon^2$ at the limiting shape is the explicit quadratic $D(V_2)-2/F+\mathcal Q$, with independent $U_i$ corresponding to the two free width differences. The stationarity equations in shape divided by $\epsilon$, and in the other four variables divided by $\epsilon^2$, thus extend analytically to zero. The limiting derivative is block triangular. Its diagonal blocks are nonsingular by strict shape Hessian positivity, $A''(v_*)<0$ and (4). The analytic implicit function theorem gives a unique stationary branch covering all maxima for sufficiently small $\epsilon>0$. Shape shifts of order $\epsilon$ leave the value through $\epsilon^2$ unchanged. Therefore
$$
 N_{\rm R}=3-2Rt^2+
    t^4\left[\max D-2/F+(21J^2+260R^2)/144\right]+O(t^6).
$$
Inverting the attained heat as in the directional uniqueness proof establishes the heat assertions.

For the directional value in (8) there, optimizing under $\sum w_i=-5R/6$ gives
$$
 w_A=(3J-4R)/9,\qquad w_B=-(3J+4R)/9,\qquad w_0=R/18.
$$
Substitution gives the fourth coefficient $\max D-2/F+(48J^2+127R^2)/72$. Thus the difference of the fourth coefficients is $(25J^2-2R^2)/48$. Using $t^4=L_*\delta/(1-\delta)$ and $2R\sqrt{L_*}=\mathcal C$ proves (1). The [interval output](branch_check.txt) records the numerical bound.

For the corresponding power difference at fixed heat $q$ or its cap, put $A_0=3K_*/(\eta_C L_*^2)$, $\tau=\sqrt{q/A_0}$ and $\kappa=\sqrt{R/6}$. Then
$$
 P_{\rm D}(q)-P_{\rm R}(q)
   =\frac{\eta_C q}{L_*}\left[
      \frac{2\kappa^3}3\tau^{7/4}
        +\frac{25J^2-2R^2}{288}\tau^2+O(\tau^{9/4})\right].
$$
Indeed writing $x=t^4$ gives $\tau=x\sqrt{N/[3(1+x/L_*)]}$ exactly on either branch. At the same $x$ the directional minus reciprocal difference on the right is $(2\kappa^3/3)x^{7/4}+[(25J^2-2R^2)/288]x^2+O(x^{9/4})$. Inverting costs only the indicated remainder since the two derivatives are $1+O(\sqrt x)$ and $x=\tau+O(\tau^{3/2})$. Use $P=\eta_C q(1-\delta)$ with $\delta=x/(L_*+x)$.

The optional [numerical diagnostic](reciprocal.py) checks the reciprocal fourth coefficient with two successive quadrature orders on actual swap intervals. At temperature ratio two the [observed values](reciprocal.txt) approach $5.3490007391$ for positive $f$ and $7.9331393426$ for negative $f$. This test uses the neighboring [quartic module](quartic.py) and mpmath. The finite-deficit tests enter no asymptotic inference.
