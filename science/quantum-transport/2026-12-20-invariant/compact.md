# The sharp moving-probe coefficient on common compact ranges

Use the one-mode setting of the [concentration result](concentration.md). For each efficiency shortfall $\delta$ fix one time-independent scatterer and a compact invariant probability measure of the two-probe inventory dynamics. Keep both lead temperatures fixed. Shift and reflect the energy axis so that $\mu_H=0$ and $\mu_C=V\ge0$.

**Proposed theorem.** Suppose all transmitting energies are in a common bounded interval and all lead and probe states are in a common compact subset of the finite-potential, positive-temperature range. Then
$$
  Q>0,\qquad P/Q\ge (1-\delta)(T_H-T_C)/T_H
          \quad\Longrightarrow\quad
  \limsup_{\delta\downarrow0}\frac{P}{K_*\delta^2}\le3
$$
along any such sequence. No variance condition or bound on the ratio of the two probe densities is required. The scattering probabilities need only be doubly stochastic. The [static result](../2026-12-19-directional-law/law.md) gives the matching leading coefficient for sufficiently large compact ranges.

The proof uses the [moving cut](../2026-12-20-moving-cut/cut.md) and the [concentration result](concentration.md). The issue here is the case when **both** probes still fluctuate in the limit. First we localize the transmitting energies using that the scattering rule is fixed throughout each run. Then we use the full invariance equations at different time scales.

## 1. Localization by fixed cycles

Write $\Delta=T_H-T_C$, $c=\beta_C-\beta_H$, $v=V/\Delta$, $U=T_H v$, $y=E-U$, $x_i=\beta_i(E-\mu_i)$ and $s_i=(\beta_i-\beta_H)/c$. Here $\beta_i=1/T_i$, $F(x)=(1+e^x)^{-1}$ and $g=-F'$. The lead logits coincide at $E=U$ with value $v$. Use bars for invariant means. Put $I=\overline{I_H}$ and $D=Q-UI=\Sigma/c$. As in the earlier arguments
$$
       P=VI=O(\delta^2),\qquad
       \Sigma=O(\delta^3),\qquad 0\le D\le \tfrac23 L I,\quad
       L=\tfrac32 U\delta/(1-\delta).
$$

Throughout take subsequences for limits. By the concentration result we can suppose both probes have sums of logit-coefficient variances bounded away from zero. Also we can suppose $\overline{|\beta_A-\beta_B|^2}$ stays bounded below. Otherwise the moving-cut proof suffices. Indeed the sum of the five separate clipped price distances excluding $AB$ is exactly three and the sixth tends to zero in mean. Section 3 of that proof uses only this sum before averaging.

Split the probability matrix $T_{ij}$, from $j$ to $i$, into weighted simple directed cycles as in the concentration proof. At each energy let $S_{ij}$ for $i\ne j$ be the sum of weights of all cycles containing both vertices, even when not adjacent. Then $0\le S_{ij}=S_{ji}\le1$ and
$$
      \int S_{ij}\overline{(x_i-x_j)^2}\,dE=O(\delta^3).       \tag{1}
$$
Indeed the squared difference is at most four times the sum along any path in the cycle, and entropy controls these edge squares on compact ranges. The matrix and its cycle choices are fixed during each run.

Each mass $\int S_{ij}$ is $O(\delta)$. For $HC$ and $AB$ the mean squared slope difference is bounded below, so the quadratic $\overline{(x_i-x_j)^2}$ dominates a fixed positive multiple of $(E-r_{ij})^2$ for its bounded minimizer $r_{ij}$. Split at $|E-r_{ij}|=\delta$. For a probe $i$ and either lead the same proof applies using just $\operatorname{Var} x_i$ if $\operatorname{Var}\beta_i$ has positive limit. This gives a **common** bounded center $r_i$ for both its lead contacts with
$$
                  \int (E-r_i)^2 S_{ij}\,dE=O(\delta^3).
$$
If $\operatorname{Var}\beta_i\to0$, the intercept variance stays positive and the lead masses are $O(\delta^3)$. We can then use any fixed bounded $r_i$.

Call a pair active if the limiting mass divided by $\delta$ is positive. On every active pair $\|x_i(r)-x_j(r)\|_2=O(\delta)$ at the specified center $r$ by (1), bounded slopes and the second moment estimate. Norms here use the invariant law. In particular if both lead contacts of a probe are active then $r_i=U+O(\delta)$.

## 2. The net through-current test

Put $f_i^m=\overline{F(x_i)}$. The averaged currents are exactly the currents for these occupations by fixed scattering. Moreover $\Sigma$ dominates their directional entropy by joint convexity of binary relative entropy. On each cycle separately apply the [occupation-level projection](../2026-12-19-directional-law/law.md). This expresses all averaged currents as sums of oriented pair currents
$$
                     j_{ij}=t_{ij}(f_i^m-f_j^m),\qquad
                0\le t_{ij}=t_{ji}\le S_{ij}.
$$
The entropy of these occupations is exactly the sum of pair integrals of $(x_j^m-x_i^m)j_{ij}$ for $x_i^m=F^{-1}(f_i^m)$. Each is nonnegative. By (1) and Cauchy–Schwarz every pair has integrated absolute current $O(\delta^2)$, improving to $o(\delta^2)$ on inactive pairs. Also
$$
                     \int |E-r|\,|j_{ij}|\,dE=O(\delta^3)
$$
at its center. Thus $I=O(\delta^2)$, so $v\to0$ is already settled.

Take limits $i_{ij}=\lim \delta^{-2}\int j_{ij}$ and $i=\lim I/\delta^2$. We can assume $v\to v_0>0$. First suppose $i_{AB}=0$. The probe balances give $i_{Hj}=i_{jC}=k_j$ for $j=A,B$. A nonzero $k_j$ forces both its lead contacts active, hence $\|x_j(U)-v\|_2=O(\delta)$, and both centers are within $O(\delta)$ of $U$.

For $HC$ and those nonzero paths take a further subsequence such that on each involved pair
$$
          \frac{x_j^m(U+\delta t)-x_i^m(U+\delta t)}{c\delta}
                    \longrightarrow d+bt,\qquad
           b=\lim(\bar s_j-\bar s_i).
$$
This holds uniformly on bounded $t$ intervals by Taylor expanding $F$ at $v$, using the $O(\delta^2)$ mean square of the logit deviations there, and then inverting. The scaled currents $j_{ij}(U+\delta t)/\delta$ are tight in absolute integral by the first moment estimate. For $b\ne0$ the limiting lower cost in $D/\delta^3$ of this pair is at least
$$
             \frac{2\sqrt2}{3\sqrt{c g(v_0)}}\sqrt{|b|}\,
                              |i_{ij}|^{3/2}.
$$
Indeed for any real price $R$, on bounded $t$ intervals bound price times scaled current minus scaled cost by $cg(v_0)[(R-d-bt)(d+bt)]_++o(1)$. Extend the positive bound to all $t$ and use tightness and nonnegative costs for the omitted tails. This gives lower bound $Ri_{ij}-cg(v_0)|R|^3/(6|b|)$, then optimize. Zero slope difference needs only the trivial zero bound. The two square-root factors along each path sum to at least one by the triangle inequality. Summing over the paths and direct pair, then using $i=i_{HC}+k_A+k_B$, gives
$$
      \liminf D/\delta^3\ge
           \frac{2\sqrt2}{3\sqrt{3c g(v_0)}}\,|i|^{3/2}.
$$
Together with $D\le(2/3)LI$ this proves the factor three. The same direct bound alone suffices whenever $i=i_{HC}$.

We can now suppose $i_{AB}\ne0$ and $i\ne i_{HC}$. Each probe has at least one active lead contact, and both leads occur. The zero mean particle and energy balances at probe $A$, combined as the moment about $r_A$, imply
$$
              (r_{AB}-r_A)\int j_{AB}\,dE=O(\delta^3).
$$
This uses the moment bounds even for inactive contacts. Hence $r_A,r_B$ are both within $O(\delta)$ of $r_{AB}$. Evaluating the active-pair logit matches there connects the two lead logits up to $O(\delta)$ in root mean square. Thus $r_{AB}=U+O(\delta)$, proving
$$
    \|x_i(U)-v\|_2=O(\delta),\qquad
    \int y^2 T_{ij}\,dE=O(\delta^3)\quad(i\ne j).                 \tag{2}
$$
The graph of the actual directed arcs with positive limiting mass divided by $\delta$, forgetting orientations, connects every probe to a lead. Indeed the graph of active $S$ pairs does so and each such pair shares at least one cycle of positive limiting scaled mass after extracting limits for the finitely many cycles.

## 3. The limiting particle and energy fields

Use the actual scattering probabilities. On off-diagonal entries take the following limits, using weak convergence of finite measures in $y$ for the last one,
$$
 M_{ij}=\lim\int T_{ij}\,dE/\delta,\qquad
 R_{ij}=\lim\int y T_{ij}\,dE/\delta^2,\qquad
 K_{ij}=\lim y^2 T_{ij}\,dE/\delta^3 .
$$
Existence along a subsequence follows from (2) and the mass bounds. All arrays have equal row and column sums. Write $K^0$ for the matrix of atoms at zero and $K^r$ for the remaining measures. A matrix $B$ acts below by $\mathcal L_B z=(\sum_{j\ne i} B_{ij}(z_i-z_j))_i$. Use the lead values when evaluating forces, and hold them fixed when forming derivatives.

Let $c_0=\pi^2/3$. Use coordinates
$$
 u_i=\frac{x_i(U)-v}{\delta},\quad
 Y_i=\frac{(\mu_i-U)^2+c_0 T_i^2}{2},\quad
 p_i=\sqrt{\frac{c_0+v^2}{2Y_i}} .
$$
In particular $u_H=u_C=0$, $p_H=\beta_H$, $p_C=\beta_C$. On the chosen compact range $p_i$ lies in a compact positive interval and $|\beta_i-p_i|\le C\delta |u_i|$. The invariant laws in $(u,p)$ coordinates are tight with uniformly bounded second moments by (2). Extract a weak limit $\nu$.

Define the fields on all four terminals by
$$
 \begin{aligned}
 B(u,p)&=g(v_0)(\mathcal L_M u+\mathcal L_R p),\\
 G(u,p)&=g(v_0)(\mathcal L_R u+\mathcal L_{K^0} p)+H(p),\\
 H_i(p)&=\sum_{j\ne i}\int
          \frac{F(v_0+y p_j)-F(v_0+y p_i)}{y}\,dK^r_{ij}(y).
 \end{aligned}                                                    \tag{3}
$$
Writing $J_i^n,J_i^e$ for instantaneous outward currents, we claim
$$
        -J_i^n/\delta^2=B_i+o(1),\qquad
        -(J_i^e-UJ_i^n)/\delta^3=G_i+o(1) .                      \tag{4}
$$
The errors tend to zero uniformly for bounded $u$ on the compact $p$ range, and in invariant mean absolute value.

Indeed expand each occupation at $v+y\beta_i$ in $\delta u_i$. In the particle field one may replace the derivative by $-g(v)$ and expand the remaining difference to first order in $y$. The error inside the current integral is $O((1+|u|^2)(\delta^2+y^2))$, enough by (2). Here and below $|u|$ denotes the norm of the two probe coordinates together.

For the energy moment, in the linear term in $\delta u_i$ replace $g(v+y\beta_i)$ by $g(v)$ at cost $O(\delta |u|)$ after scaling, since $y^2 T_{ij}$ has integral $O(\delta^3)$. The quadratic remainder costs $O(\delta |u|^2)$ since $\int |y| T_{ij}=O(\delta^2)$. The remaining term uses exactly the difference quotient of (3), continuously extended to $y=0$. Weak convergence applies uniformly on compact parameter sets by uniform continuity. Replacing $\beta$ by $p$ gives an additional $O(\delta |u|)$ error. This proves (4), including mean convergence. In particular the scaled currents are uniformly integrable, also directly bounded by $C(1+|u|)$ by the Lipschitz bound on $F$.

### Positivity of the linear part

Denote the linear part in (3), omitting $H$ and restricting rows and columns to probes, by
$$
     \mathcal A=g(v_0)
           \begin{pmatrix}
             \mathcal L_M&\mathcal L_R\\
             \mathcal L_R&\mathcal L_{K^0}
           \end{pmatrix}_{\rm probes}.
$$
Then $z^T\mathcal A z>0$ for every real $z\ne0$. To see this, pass to a further subsequence of the measures $T_{ij}(U+\delta t)\,dt$ off the diagonal. Their masses and first moments converge to $M_{ij},R_{ij}$ by the bounded second moments. Their weak limits have densities at most one and second moments at most $K^0_{ij}$, by restricting first to bounded $t$ and then shrinking the neighborhood of zero in $y$. All limiting sums are balanced, including the nonnegative matrix of excess second moments. For probe directions $(l_i,m_i)$ extended by zero at the leads the quadratic form divided by $g(v_0)$ is therefore bounded below by half the sum over edges of
$$
               \int[(l_i-l_j)+t(m_i-m_j)]^2
$$
against these limiting densities. This uses the usual squared-difference identity for balanced matrices. Vanishing would give identical affine functions on each positive-mass edge, impossible by connectivity to the fixed leads.

Every principal block of $\mathcal A$ and every Schur complement obtained by eliminating a principal block has the same strict positivity. For the latter evaluate the original form on vectors whose eliminated rows give zero. No symmetry is needed. Also $\partial H_i/\partial p_i\ge0$ directly from (3).

## 4. Invariance at the separate time scales

Write $a_i>0$ for probe density. The physical equations in these coordinates satisfy
$$
 \begin{aligned}
 \dot u_i&=\frac{\delta}{a_i}
                    [-b(p_i) B_i(u,p)+o(1)],&
       b(p)&=(1+v_0^2/c_0)p,\\
 \dot p_i&=\frac{\delta^3}{a_i}
                    [-d(p_i) G_i(u,p)+o(1)],&
       d(p)&=p^3/(c_0+v_0^2).
 \end{aligned}                                                     \tag{5}
$$
The errors inside brackets tend to zero in mean absolute value. In fact $\dot\mu_i=-J_i^n/a_i$ and $\dot Y_i=-(J_i^e-UJ_i^n)/a_i$. At fixed $Y_i$ the derivative of $x_i(U)$ in $\mu_i$ is $-(1+x_i(U)^2/c_0)/T_i$ and its derivative in $Y_i$ is bounded. Use (4), uniform integrability and boundedness of the coefficients to get (5).

The following procedure applies to (5). Invariance means the integral of the derivative of any smooth compactly supported test function vanishes. After fixing a subsequence of density ratios, take the fastest common scale among coordinates on which a test depends and divide by that rate. Terms with slower rates disappear. Passing to the limit is justified by (4)–(5) and uniform integrability. The result is the stationary transport identity for the displayed fastest vector field, conditional on the slower coordinates, by testing also against arbitrary functions of those coordinates. More precisely this applies first to countable dense smooth tests and then to all compactly supported smooth tests. After proving that some coordinates are functions of the slower ones under $\nu$, omit those coordinates from the next tests and substitute the functions in the limiting identities. This step multiplies no approximation error by a diverging ratio of rates.

We use three elementary facts about these identities.

1. The conditional law is invariant for the corresponding flow. Extend coefficients depending on $p$ smoothly outside a slightly larger compact positive interval so that the vector field is smooth with at most linear growth in all variables. Such a field is complete. Composing any test with its flow for a fixed time gives another compactly supported smooth test, so integration of the transport identity proves invariance. Almost every trajectory stays in the closed support for all time by invariance and continuity.
2. In one dimension the law is supported on zeros of the field, by recurrence. The same holds in the plane if, after separate changes of the two coordinates, the field has strictly negative divergence in a strip or rectangle containing the support. Indeed a recurrent regular orbit in the plane must be periodic by the planar return-section theorem (distinct successive crossings of a small transverse segment occur in strict order). Negative divergence rules out periodic orbits by the divergence theorem on the enclosed region. The interval restrictions here are convex in the transformed coordinates. Equivalently one may use Poincaré–Bendixson on bounded recurrent trajectories. In the applications with an unbounded $u$ coordinate the equation in that coordinate is scalar linearly damped with bounded forcing when $p$ is bounded and the conditioning parameters are fixed.
3. A strictly positive scalar multiplying a row and depending only on its own coordinate can be removed by replacing the coordinate by an antiderivative of the reciprocal. For a row $-\omega(x_i)F_i(x)$ the diagonal derivative in transformed coordinates is $-\omega(x_i)\partial_i F_i$. We will apply this with temperature rows having factors proportional to $d(p_i)$ and particle rows with fixed positive factors after conditioning.

We claim that almost surely under $\nu$ both particle and both energy forces vanish,
$$
                     B_A=B_B=G_A=G_B=0 .                           \tag{6}
$$
Relabel so $r=a_A/a_B\le1$. Relative to the first particle rate the four rates in order $u_A,u_B,p_A,p_B$ are
$$
                               1,\quad r,\quad \delta^2,\quad r\delta^2 .
$$

**Comparable densities.** If $r$ has a positive limit, first freeze $p$ and equilibrate both particle coordinates. The limiting linear field with constant forcing is strictly stable. Its matrix is minus a positive diagonal times the positive particle block of $\mathcal A$, hence similar to a matrix with negative definite symmetric part. Thus the conditional invariant law is supported at its unique zero. Substitute this solution $u=u(p)$ in the energy rows. Their forces are now a linear function with positive Schur complement matrix, a constant and the original $H(p)$. Both own-coordinate derivatives are strictly positive. The two temperature rows at the next scale therefore have strictly negative divergence after the changes in item 3. This proves (6).

**Separated densities.** If $r\to0$, first freeze $u_B,p$ and equilibrate $u_A$ by its scalar strictly stable equation. Substitute into the remaining rows. The linear part on $(u_B,p_A,p_B)$ is a strictly positive Schur complement and $H$ is unchanged. Freeze $p_B$ next. The pair $(u_B,p_A)$ has linear force matrix the corresponding two-by-two principal block, with the only nonlinear term $H_A(p_A,p_B)$ in the second row. This pair of forces has at most one simultaneous zero for fixed $p_B$. Indeed the difference between two force vectors has strictly positive dot product with the coordinate difference by matrix positivity and monotonicity of $H_A$.

* If $r/\delta^2$ tends to a finite positive number, use the two-dimensional argument. The factor $b(p_B)$ is constant after conditioning, and the other factor depends only on $p_A$. Both own derivatives of the forces are strictly positive, proving negative divergence after item 3.
* If $r/\delta^2$ tends to infinity or zero, first equilibrate the faster of these two coordinates conditional on the other and $p_B$. Its force is strictly increasing in its own variable, hence has at most one zero. Substitute this solution and apply the scalar argument to the other coordinate.

In either case all three faster coordinates are now uniquely determined almost surely by $p_B$. Finally apply invariance testing $p_B$ alone. The scalar force after substitution must vanish too.

For clarity, when one coordinate remains after a substitution the scalar argument does not require a global smooth selection. The signed measure equal to the remaining velocity times the conditional law is finite by integrability. It has zero distributional derivative by the tests, so is constant Lebesgue measure, hence zero. All selections of unique zeros are measurable, also seen here by the implicit function theorem. For the mixed pair one can first solve the linear row for $u_B$, leaving a strictly increasing function of $p_A$ by Schur positivity. This completes (6).

## 5. Applying the static prices to the limiting zeros

Fix a point $(u,p)$ of (6) with $p_i>0$. For the given scattering sequence take the corresponding deterministic probe states, setting $x_i(U)=v+\delta u_i$ and $Y_i=(c_0+v^2)/(2p_i^2)$. Their actual inverse temperatures tend to $p_i$. By (4), the probe particle currents are $o(\delta^2)$ and their energy moments about $U$ are $o(\delta^3)$. Thus any affine prices bounded by $C(\delta+|y|)$ on the fixed interval cost only $o(\delta^3)$ in the two probe balance substitutions. Here one can use a larger fixed interval containing $U$, so the statement means an intercept of order $\delta$ at $U$ and bounded slope.

The [static two-probe proof](../2026-12-19-directional-law/law.md) in fact gives the following support inequality at this point,
$$
  \limsup\frac{L J_H^n-(J_H^e-U J_H^n)}{\delta^3}
             \le \frac{3 c g(v_0)}6 \left(\frac{3T_H v_0}{2}\right)^3 .
                                                                    \tag{7}
$$
It requires no efficiency hypothesis at an individual point. Here is the verification of the two price choices.

Order the probes here by limiting slope and use the actual lines $z_i=(x_i-x_H)/c$. Their displacements at $U$ are $O(\delta)$ by construction. For constants $\chi_H=0,\chi_C=1$ and $\chi$ equal on each equal limiting slope class, take prices $\pi_i=L\chi_i-z_i$. They have exactly the required affine bounds. Testing $-\sum_i\pi_i j_i$ gives the numerator on the left of (7) up to $o(\delta^3)$ by conservation and the probe substitutions. Each edge of distinct limiting slopes contributes at most
$$
      \frac{cL^3}{6}(g(v_0)+o(1))
             \frac{|\chi_i-\chi_j|^3}{|s_i-s_j|}
$$
by integrating the positive part of
$(L(\chi_j-\chi_i)-(z_j-z_i))(z_j-z_i)$, supported within $O(\delta)$ of $U$ when nonzero. Equal-price edges give no positive part. The [outer slope reduction](../2026-12-19-two-probes/outer.md) bounds the sum of these slope fractions by three unless the limiting slopes in order $a,b$ satisfy $|a|+|1-b|<1/4$.

In that remaining case apply the [local prices](../2026-12-19-two-probes/analytic.md) times $L$, with the two normalized displacements bounded since $v_0>0$. These prices also have intercepts $O(\delta)$ at $U$ and bounded slopes. The two-price directional projection when both lines are of type G, and the separate pair bounds otherwise, give exactly (7) by Section 3 of the directional proof. The prices may depend on the chosen limiting zero because the probe substitutions have already been justified at each such point.

By (4) the left side of (7) is the continuous function $G_H-(3T_H v_0/2)B_H$ at that point. Its integral against $\nu$ equals the limit of $(LI-D)/\delta^3$ by the mean convergence and uniform integrability in Section 3. Therefore (7) also bounds the mean objective. Since $LI-D\ge LI/3$, this proves the claimed coefficient by multiplication by $3V/L$ and $v_0^3 g(v_0)\le \max_x x^3 g(x)$. This finishes all cases.
