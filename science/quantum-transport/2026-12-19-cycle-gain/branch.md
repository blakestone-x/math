# Which return crossings win near Carnot?

**Proposed uniqueness theorem.** In the setting of the [two-cycle expansion](third.md), for each fixed $T_H>T_C>0$ and all sufficiently small positive efficiency deficits $\delta$, the directional maximum is attained at efficiency exactly $(1-\delta)\eta_C$. Its state and its probabilities almost everywhere are unique up to probe relabeling and particle-hole reflection. The same holds at every sufficiently small positive heat, either prescribed or used as a cap. There are exactly two short three-cycle intervals in each maximizing permutation schedule.

More precisely, after the labeling below, the limiting minimizing pair of the [second-order theorem](../2026-12-19-second-order/second-order.md) has
$$
        f\simeq-1.54790458782816,\qquad r\simeq+0.29030316256649.
$$
The reflected pair $(-f,-r)$ in the minimization of $\Phi$ gives another local candidate. The two candidates agree through the first directional gain, but the one with $f<0$ wins at the following order. Every state parameter, switch location and the normalized power of the winning solution have convergent power series in $\delta^{1/4}$ near zero. No uniqueness of scattering phases or quantitative range in $\delta$ is asserted.

We use the cited second- and third-order proofs, the [directional extension](../2026-12-19-directional-law/order.md) and the [support argument for a single cycle](small.md). The last sign comparison is analytic. A [rational check](branch_check.py) gives a numerical enclosure as well. The optional [numerical test](compare.py) checks the split on a related pair of balanced families.

## 1. Reduction of the global problem

Use the notation $v,U,V,c,h,v_*,g,g_*,L_*,K_*,\mathcal C$ of the preceding papers, with $z=c(E-U)$ and $L_*=3cT_Hv_*/2$. Introduce a new small parameter $t$ by
$$
 t^4=L_*\delta/(1-\delta),\qquad
 \eta=\frac{3cU\delta}{2(1-\delta)}=t^4 v/v_* .
$$
Take $V>0$ by reflection. Work with all doubly stochastic probabilities. The maximum exists for every sufficiently small $\delta$. Indeed a competitor reaching the second-order coefficient is available at that threshold. By the directional rigidity theorem all states doing at least as well stay in a fixed compact subset of finite potentials, positive temperatures and positive biases, by contradiction along sequences tending to zero. The weak-star compactness argument in Section 1 of the single-cycle proof applies to mixtures of permutations with the heat condition replaced by $Q-P/((1-\delta)\eta_C)\le0$. Positive limiting power implies positive heat by the entropy inequality.

Along any sequence of maxima, pass to a subsequence and relabel as in the directional extension. For $G=\{0=H,A,B\}$ we have
$$
 x_C=v+(h+1)z,\qquad x_i=v+h z+\eta(a_i z+b_i)
       \quad (i\in G),\qquad a_0=b_0=0.
$$
Then $v\to v_*$, $b_A\to1$, $b_B\to-1$ and the three $a_i$ have pairwise distinct limits. The internal crossings $Z_{ij}=-(b_j-b_i)/(a_j-a_i)$ on $0A,0B,AB$ have finite, distinct, nonzero limits. In $dz$ units put
$$
 J_{\rm ref}=g(v)\eta^2/2,\qquad J'=J/J_{\rm ref},\qquad
 S'=3S/(g(v)\eta^3).
$$
Here $J$ is the hot particle current and $S$ total entropy in those units. The condition becomes $S'\le J'$. The normalized power is
$$
 N=\frac{P}{K_*\delta^2}=\frac{A(v)}{(1-\delta)^2}J',
 \qquad A(v)=\frac{v^3g(v)}{v_*^3g_*}.
$$

At fixed state take a nonzero supporting normal as in Section 2 of the single-cycle proof. This time
$$
 p_C=0,\qquad p_0=\theta V+\lambda(U\delta/(1-\delta)-z/c)
$$
with $\theta,\lambda\ge0$ and affine probe prices. Maximizing the priced current matches rows in increasing price order to columns in increasing logit order. Normalize $p_i=\eta P_i+R_i z$ with $\max_i(|P_i|,|R_i|)=1$. The same reflection and swap tests as there give
$$
 R_i\to-1/2,\qquad(P_B,P_0,P_A)\to(0,1/2,1).
$$
To see that the reflection tests still apply, on fixed $z$ intervals away from zero and the internal crossing limits the gaps of occupations are at least a constant times $\eta$. Each nonidentity permutation then costs at least a constant times $\eta^2$ in entropy density. Indeed the entropy density for a permutation $\pi$ is $\sum_i x_i(f_{\pi(i)}-f_i)\ge 2\sum_i(f_{\pi(i)}-f_i)^2$ by strong convexity of $u\log u+(1-u)\log(1-u)$. Total entropy is $O(\eta^3)$. On bounded intervals of $y=z/\eta$ avoiding the scaled endpoints, the directional extension gives convergence in mean to the indicated swap and likewise to reflection outside the windows, by its row-error identity. Thus reflection is optimal somewhere on each flanking interval in $z$ and the limiting productive comparisons in $y$ apply. In particular $\lambda>0$ eventually, and $\theta V/\eta=P_0+2R_0/3\to1/6$. This proves $S'=J'$.

As in the single-cycle proof, every internal rank inversion is confined to the interval between its logit and price crossings, both tending to the same nonzero limit. These intervals are isolated from each other and the productive region. The only productive inversions are the three intervals
$$
 0<T_i<s_i,\qquad T_i=(x_C-x_i)/\eta=(1-\eta a_i)y-b_i,\qquad s_i\to1 .
$$
Each ends at its price zero. The two rank orders are strict off a finite set, so the maximizing permutation is unique there. A single inversion gives the corresponding swap. On two overlapping productive inversions, from an earlier $i$ to a later $j$ in order $B,0,A$, rows $C,i,j$ receive columns $i,j,C$. All other modes reflect. This follows from $f_i>f_j>f_C$ and $p_j>p_i>0$. Equivalently the correction to independent swaps subtracts $f_j-f_C$ from the earlier current into $C$. This decomposition also agrees with the occupation-level pairing of the directional extension, since at each contributing level there is just one source and one sink. The three internal swaps thus have the nonzero limiting currents and sides specified by rigidity.

By the joint spacing result in Section 5 of the two-cycle expansion, both successive starting spacings in $y$ are
$$
 1-\kappa t+o(t),\qquad R=\frac{\mathcal C}{2\sqrt{L_*}},\quad
 \kappa=\sqrt{R/6}.
$$
Indeed the particle scale there divided by $\eta$ is $1+O(t^2)$ by (8) there and the retained bias quadratic $|v-v_*|^2=O(t^4)$ at the optimum. The normalized productive currents in units $J_{\rm ref}$ are $1+o(t)$ by the same estimates. They equal $s_i^2+O(t^4)$ minus at most $O((t+|s_i-1|)^2)$ from the next joint, because the missing density starts at a zero. Thus $s_i=1+o(t)$ and both actual overlaps are positive, of lengths $\kappa t+o(t)$. This gives exactly the schedule described above, without assuming differentiability of any optimal state.

## 2. Five implicit equations and six free coordinates

Use the following local coordinates, with $F=f/h$:
$$
 d=(b_A-b_B)/2,\quad b_A=d+l,\quad b_B=-d+l,\qquad
 a_A=-d(1+r)/F,\quad a_B=-d(1-r)/F .
$$
They are invertible since $a_A+a_B$ has nonzero limit. The shape variables $(f,r)$ tend to one of the two sign choices of the minimizing pair by the second-order theorem. For $s_i=s+u_i$ impose $\sum_i u_i=0$. The six free variables are $v,f,r,d$ and two independent $u_i$. The five dependent variables are $s,l$ and the three **actual signed** internal currents $q_1,q_2,q_3$ on $0A,0B,AB$ respectively, divided by $J_{\rm ref}$.

At fixed state an internal interval starts at $Z_{ij}$ and extends to one side selected by the sign of $q_{ij}/(a_j-a_i)$. Its width divided by $\sqrt\eta$ is analytic in the current and the state parameters, including at $t=0$ in the scaled equation. Indeed on writing $z=Z_{ij}\pm\sqrt\eta\,w$ the current integrand after normalization extends analytically by canceling the powers at the crossing. The leading absolute integrated current is $g(v+hZ_{ij})|a_j-a_i|w^2/g(v)$ for scaled width $w$, with nonzero derivative at the positive limiting width. The moment and entropy integrals extend in the same way. In particular the normalized entropy of the returns satisfies
$$
 S'_{\rm int}=\sqrt\eta\sum_{ij}
      \sqrt{\frac{|a_j-a_i|g(v)}{g(v+hZ_{ij})}}\,|q_{ij}|^{3/2}+O(\eta).
                                                                    \tag{1}
$$
For productive intervals use $y=z/\eta$. On an overlap the correction to the integrals for independent swaps is analytic if we integrate it from the later start to the earlier end with orientation, allowing reversed endpoints for continuation only. The correction vanishes quadratically in the signed overlap because the subtracted occupation difference vanishes at the later start. All integrals just used have analytic integrands on compact rescaled intervals with analytic endpoints, away from complex singularities in a neighborhood of the limiting parameters.

Impose the four normalized probe equations and $S'=J'$, using the total current to $C$ for $J'$ before balance. At $t=0,d=1,u_i=0$, the reference solution is
$$
        s=1,\qquad l=0,\qquad (q_1,q_2,q_3)=(1+r,1-r,r)
$$
for every nearby $v,f,r$. The efficiency equation reduces to $3(s^3-s^2)=0$ to first order at the reference, with $s$ derivative three. With $s=1$ the charge equations give $q_1=1+q_3$, $q_2=1-q_3$. The two first moments read $Z_1 q_1=Z_3 q_3=-Z_2 q_2$, with subscripts in the edge order above. Divide the first and second equalities separately by the common nonzero reference moment with signs chosen so their derivatives in $(q_3,l)$ are the rows of
$$
 \begin{pmatrix}
 1/(1+r)-1/r&1\\
 -1/(1-r)-1/r&-1
 \end{pmatrix}.
$$
Its determinant is $2/(r(1-r^2))\ne0$. The analytic implicit function theorem gives the five dependent variables. Their difference from the reference is
$$
                   O(t^2+\|u\|+(1-d)^2).                          \tag{2}
$$
Indeed at $t=u=0$ the uncorrected reference solves the equations for all $d$ near one, and the only correction is quadratic. Near each actual optimum for $t>0$ the overlaps stay positive, so the continuation agrees on an open set with feasible permutations. Every maximum therefore satisfies the ordinary stationarity equations in the six free variables.

## 3. Exactly two candidate branches

Write $H=1-d$ and
$$
 R(v,f,r)=\sqrt{h g(v)}
      \sum_{j=-1}^1\frac{c_j(r+j)^2}
                    {\sqrt{|f|g(v+f/(r+j))}},\qquad
 c_0=\sqrt2,\quad c_{\pm1}=1 .
$$
At either limiting shape with $v=v_*$ this equals $R$ defined in Section 1. To expand $J'$ use $3J'-2S'=J'$. Each independent productive interval contributes
$$
 6\int_{0<T_i<s_i}(1-T_i)\frac{f_i-f_C}{g(v)\eta}\,dy
       =3s_i^2-2s_i^3+O(\eta).
$$
An overlap from $i$ to $j$ subtracts
$$
 6\int_{X}^{Y}(1-T_i)\frac{f_j-f_C}{g(v)\eta}\,dy
    = (Y-X)^3+3(1-s_i)(Y-X)^2+O(\eta),                           \tag{3}
$$
where $X,Y$ are its oriented endpoints in $y$. For this identity use $1-T_i=(1-s_i)+(1-\eta a_i)(Y-y)$ and $(f_j-f_C)/(g(v)\eta)=(1-\eta a_j)(y-X)(1+O(\eta))$. With $u=0$ each length equals $H+O(t^2+H^2)$. Thus (1)–(3) at $u=0$ give
$$
 N=A(v)\left[3-2t^2\sqrt{v/v_*}\,R(v,f,r)\sqrt{1-H}
                    -2H^3+O((|t|+|H|)^4)\right].
$$
The $u$ gradient there is $O(t^2+H^2)$ by (1)–(3). At $t=H=0,v=v_*$ the quadratic terms in $v-v_*,u$ are $3A''(v_*)(v-v_*)^2/2-3\sum u_i^2$. Indeed $s-1$ has zero linear part in $u$ by the efficiency equation and $\sum u_i=0$. This quadratic is negative definite. Solve stationarity in $v,u$ analytically, obtaining
$$
             |v-v_*|+\|u\|=O(t^2+H^2).
$$
Substitution thus costs only fourth order relative to the evaluation at $v_*,u=0$.

Now set $H=t k$, with $k\to\kappa$. The reduced objective has the analytic expansion
$$
 N=3-2t^2 R(v_*,f,r)+t^3\big(kR(v_*,f,r)-2k^3\big)+O(t^4).      \tag{4}
$$
All remainders here permit differentiation in the unscaled parameters by analyticity. Divide its shape gradient by $t^2$ and its $k$ derivative by $t^3$. The limiting system has invertible derivative at either choice of minimizing shape and $k=\kappa$, since the Hessian of $\Phi$ there is positive definite by the second-order theorem and the $kk$ entry after scaling is $-12\kappa$. Hence there is just one analytic stationary branch near each choice. Both are feasible for small $t>0$, with positive overlaps by (2). The two shape variables differ from their limits by $O(t^2)$, since the order-$t$ term of the scaled shape gradient also vanishes at the limiting shape. We have $k=\kappa+O(t)$. To obtain values through order $t^4$, (4) therefore permits freezing all three at their limiting values, with error $O(t^5)$.

## 4. The fourth-order comparison

In this section $v=v_*+t^2 V_2+O(t^3)$, $s_i=1+t^2 w_i+O(t^3)$ and $l=t^2 l_2+O(t^3)$. Use the limiting $f,r,k=\kappa$ as just justified. Label the three internal edges by $e=1,2,3$ and set
$$
 \begin{aligned}
 u&=1+r,\quad w=1-r,\quad q^0=(u,w,r),\\
 Z&=(F/u,-F/w,F/r),\quad G=(-u/F,-w/F,2r/F),\qquad F=f/h .
 \end{aligned}
$$
Here $Z,G$ are the crossings and slope gaps at $t=0$. The actual slope gaps are $dG$. The actual crossings are $Z+t^2\Delta Z+O(t^3)$ with $\Delta Z=(l_2 Z_1,-l_2 Z_2,0)$. Write
$$
 \begin{gathered}
 g_e=g(v_*+hZ_e),\qquad T_e=h g'(v_*+hZ_e)/g_e,\\
 R_e=\sqrt{|G_e|g_*/g_e}\,|q^0_e|^{3/2},\qquad
 L_e=\operatorname{sign}(q^0_e/G_e)
         \sqrt{g_*|q^0_e|/(g_e |G_e|)},\qquad
 m_e=2L_e/(3Z_e).
 \end{gathered}
$$
Thus $L_e$ is the signed leading scaled width, $\sum R_e=R$ and $\kappa^2=R/6$.

The actual normalized productive currents equal $1+t^2 Q_i+O(t^3)$, where
$$
        Q_A=2w_A,\quad Q_B=2w_B-\kappa^2,\quad Q_0=2w_0-\kappa^2 .
$$
Each earlier edge loses the integral of the later-edge density, namely $\kappa^2t^2+O(t^3)$ in current units. By (4) the sum of these three coefficients is $-2R$, so
$$
                     \sum_i w_i=\kappa^2-R .                     \tag{5}
$$
In the internal currents $q=q^0+t^2 p+O(t^3)$ we have
$$
 p=(Q_A+P_2,Q_B-P_2,P_2).
$$
The mean location of the current on an internal interval relative to its actual crossing is $2L_e t^2/3+O(t^3)$, by its leading linear density. The productive first moments are $O(t^4)$ in normalized units. Thus the two probe first moments give
$$
 \begin{pmatrix}
 1/u-1/r&1\\
 -1/w-1/r&-1
 \end{pmatrix}
 \binom{P_2}{l_2}
 =\binom{m_3-m_1-Q_A/u}{m_3-m_2-Q_B/w}.                           \tag{6}
$$
The terms $m_e$ matter for deciding which shape wins.

Define the affine function $C_0+C_A Q_A+C_B Q_B$ by
$$
 \mathcal T(Q_A,Q_B)=\sum_e R_e
   \left(\frac{3p_e}{2q^0_e}-\frac{T_e\Delta Z_e}{2}
                              -\frac{T_e L_e}{4}\right),           \tag{7}
$$
using (6). Then
$$
 S'_{\rm int}=t^2\sqrt{v/v_*}\sqrt d\,R(v,f,r)
                         +t^4\mathcal T(Q_A,Q_B)+O(t^5).
$$
The first two contributions in (7) differentiate (1) in current and crossing. To verify the last term, at fixed current and actual crossing use the scaled distance $x$ from the crossing, positive on the chosen side. Relative to the leading linear current density the correction is $1+\operatorname{sign}(L_e)\sqrt\eta\,T_e x+O(t^3)$. Thus at fixed width the relative changes in current and entropy are $2T_e L_e t^2/3$ and $3T_e L_e t^2/4$. At fixed current the change in width subtracts $3/2$ times the former from the latter, giving $-T_e L_e t^2/4$.

For the productive terms, in the variable $T_i$ the additional relative density factor including the Jacobian is
$$
 1+\eta\left[a_i+\frac{g'(v)}{g(v)}
                 ((1+h)b_i+(h+1/2)T_i)\right]+O(\eta^2)
$$
uniformly on each bounded interval. This follows by averaging $g$ between the two logits. The weight $6(1-T_i)T_i$ on $[0,1]$ has mass one and mean $1/2$. Thus the three independent contributions to $3J'-2S'$ sum to
$$
 3+t^4\left[-2/F+3\frac{g'(v_*)}{g_*}(h/2+1/4)
                            -3\sum_i w_i^2\right]+O(t^5).
$$
The signed overlap lengths are $\kappa t+t^2(w_B+l_2)+O(t^3)$ and $\kappa t+t^2(w_0-l_2)+O(t^3)$. In (3) the order-four contributions from $w_B,w_0$ cancel against the terms in $1-s_i$, and those from $l_2$ cancel between the joints. The remainder in (3) here improves to $O(t^5)$ since the intervals have length $O(t)$ and the relative density error is $O(\eta)$. The total subtraction is $2\kappa^3 t^3+O(t^5)$.

Combining and expanding the power factor gives the explicit result
$$
 N=3-2Rt^2+4\kappa^3t^3+t^4\max_{V_2,\,w_i\ \mathrm{in}\ (5)}
                 \mathcal B+O(t^5),                                \tag{8}
$$
on each optimized branch, with
$$
 \begin{aligned}
 \mathcal B={}&\frac6{L_*}+\frac32 A''(v_*)V_2^2
   -2V_2\left.\partial_v(\sqrt{v/v_*}R(v,f,r))\right|_{v_*}
      +\frac{R\kappa^2}4+3\frac{g'(v_*)}{g_*}(h/2+1/4)\\
   &-3\sum_i w_i^2-2/F-2C_0-4C_A w_A-4C_B w_B+2\kappa^2 C_B .
 \end{aligned}
$$
Indeed $1/(1-\delta)^2=(1+t^4/L_*)^2$. Every vector in (5) is available to first order by the two independent width differences. Stationarity in $v$ and those differences therefore gives the maximum of the displayed strictly concave quadratic.

Under $(f,r)\mapsto(-f,-r)$ the edges 1 and 2 exchange, the third current reverses, and all signed widths $L_e$ reverse after this exchange. Consequently $\mathcal T_{-f,-r}(X,Y)=-\mathcal T_{f,r}(-Y,-X)$ by (6)–(7). In particular $C_A,C_B$ interchange. The maximum over widths in (5) of $-3\sum w_i^2-4C_A w_A-4C_B w_B$ is invariant by exchanging $w_A,w_B$. The bias-dependent part is also invariant since $R(v,f,r)$ is the same at the two shapes for every $v$. The only difference in the optimized fourth coefficient therefore comes from
$$
                     M(f,r)=-2/F-2C_0+2\kappa^2 C_B .
$$

## 5. Sign and uniqueness

At the stationary shape the apparent return bias in the sign comparison simplifies exactly. To verify this put
$$
    a=R_1/u,\quad b=R_2/w,\quad c'=R_3/r,\quad
    (x,y,z')=(T_1 Z_1,T_2 Z_2,T_3 Z_3).
$$
Then $m=(-2a/3,2b/3,c'/3)$ by the definitions. Differentiating $R(v_*,f,r)$ in the shape coordinates gives
$$
 \begin{aligned}
 F_1&=-2 f\partial_f R=ua(x+1)+wb(y+1)+rc'(z'+1),\\
 F_2&=2\partial_r R=a(x+4)-b(y+4)+c'(z'+4).
 \end{aligned}
$$
Before imposing stationarity we have
$$
 8\left(C_0-\frac{R}{12}(C_B-C_A)\right)
   =[(1-r^2)(a-b)-c'r^2] F_1+r(r^2-1)(a-b+c')F_2.               \tag{9}
$$
Here is a direct expansion rule to check (9). For $X=Q_A,Y=Q_B$ solve (6) by putting $d_1=(c'+2a)/3-X/u$, $d_2=(c'-2b)/3-Y/w$,
$$
 P_2=-r u w(d_1+d_2)/2,\qquad l_2=d_1+P_2/(ru).
$$
Insert these in (7), which becomes
$$
 \begin{aligned}
 \mathcal T(X,Y)={}&\tfrac32(aX+bY+(a-b+c')P_2)
       -(uax-wby)l_2/2\\
       &+(ua^2x-wb^2 y-r(c')^2z'/2)/4.
 \end{aligned}
$$
Taking $8\mathcal T(0,0)-(2R/3)[\mathcal T(0,1)-\mathcal T(1,0)]$ and collecting $x,y,z'$ and the constant gives (9). A simultaneous unit increase in $X,Y$ increases $P_2$ by $r$ and leaves $l_2$ unchanged, so $C_A+C_B=3R/2$. Since both $F_1,F_2$ vanish at either minimizing shape and $\kappa^2=R/6$, we get
$$
           M(f,r)=-2h/f+R^2/4 .
$$
Thus the advantage of the negative-$f$ shape in the fourth coefficient is exactly $4h/f_+>0$.

For the positive-$f$ minimizer $(f_+,r_-)$ the [rational replay](branch_check.py) proves
$$
   2.58413860 < \frac{M(-f_+,-r_-)-M(f_+,r_-)}{h} < 2.58413861.
$$
Run the script with assertions enabled and the second-order paper in the sibling directory. It imports that paper's interval operations and the verified bracket on $v_*$. For clarity on localization, a square of radius $10^{-13}$ around $(1.547904587828160832,-0.290303162566490029)$ lies inside the winning convex strip. On each face the tangent plane to $\Phi$ one eighth of the way from the center to the face midpoint exceeds the center value everywhere on the face. Convexity excludes every point outside the square in that strip by intersecting its ray from the center with the boundary. The other strips are excluded by the second-order theorem. The remaining rational operations in the [replay log](branch_check.txt) enclose (6)–(7) by signed interval arithmetic, using $g(x)^{-1}=(e^{x/2}+e^{-x/2})^2$.

The negative-$f$ branch therefore wins strictly for all sufficiently small $t>0$. All maxima are covered by the subsequence argument of Sections 1–3. Their permutations are unique off the finite tie set. This proves the uniqueness and analyticity statements in the deficit formulation.

Finally let $P(\delta)$ denote the attained power and $Q(\delta)=P(\delta)/((1-\delta)\eta_C)$. This heat is strictly increasing near zero, since it is analytic in $t$ with a positive leading term of order eight. Every sufficiently small heat $q$ is therefore attained at a unique such parameter. Any design with heat at most that $q$ and at least the corresponding power meets the same efficiency threshold. Thus it is the same optimum up to the stated symmetries. Inversion also gives convergent expansions of the states and powers in $q^{1/8}$.

For a floating-point comparison independent of the sign certificate, [compare.py](compare.py) uses the equal-width construction of [cubic.py](cubic.py) at the two signed shapes, without optimizing the free width differences. Its widths agree to second order in $t$ across the three productive edges, so the width-dependent difference still cancels. That construction fixes $b_A$ instead of the mean spacing. Its induced $O(t^2)$ change in $d$ and the shapes leaves the coefficient unchanged by (4). The [saved values](compare.txt) approach the predicted split for three temperature ratios.

A second [numerical test](quartic.py) also checks the **absolute** fourth coefficient on each branch. It calculates the maximizing bias and width corrections in (8), uses them at finite $t$, solves the five balance equations and integrates the permutation rows with a higher quadrature order. At $T_H/T_C=2$ the coefficients in (8) for positive and negative $f$ are approximately $5.19934111$ and $7.78347972$. The [output](quartic.txt) shows the errors tending to zero for three temperature ratios. Neither numerical experiment is needed in the proof.
