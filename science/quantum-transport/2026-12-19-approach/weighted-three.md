# Three probes with arbitrary mode counts

Use the [rigidity theorem](rigidity.md) and the assumptions of [the three-probe proof](three.md), now allowing fixed positive integer mode counts at **all five terminals**. The first correction has two possible exponents. The distinction depends on the two rows of capacities to the floating probes, and also on whether a lead can accept both rows simultaneously.

## 1. The cut test and sharp result

For each maximum cut separating the leads, label the two-terminal side by its lead $R$ and probe $A$. Label the three-terminal side by its lead $0$ and probes $1,2$. This split is forced by the first layer of the [mode law](../2026-12-19-directional-law/law.md), since a maximum cut must maximize the contribution of each layer. Put
$$
 c_{ij}=\min(n_i,n_j),\quad
 M_i=\sum_{j=0}^2 c_{ij}\quad(i=R,A),\qquad
 N_j=c_{Rj}+c_{Aj},\qquad C=M_R+M_A .
$$
Here $n_i$ is the mode count, and we also use $c_{ij}$ for pairs on the same side. Define the crowded columns
$$
 D=\{j\in\{0,1,2\}:n_j<n_R+n_A\}.
$$
Equivalently $j\in D$ if $N_j>n_j$. This set is nonempty. Otherwise at layer $1+\max(n_R,n_A)$ all three column terminals and neither row terminal would survive, violating layer optimality.

Assign the integer $k$ to the cut by the rule
$$
 k=\begin{cases}
 9 &\text{if }0\in D\text{ and }c_{R1}c_{A2}=c_{A1}c_{R2},\\
 8 &\text{otherwise}.
 \end{cases}                                                     \tag{1}
$$
Let $k_*$ be the smallest $k$ among the maximum cuts.

**Proposed sharp theorem.** For reciprocal or arbitrary directional scattering,
$$
 \boxed{\displaystyle
 C-\frac{P_{\max}(\delta)}{K_*\delta^2}
        =\mathcal B\,\delta^{2/k_*}+o(\delta^{2/k_*}) .}
$$
Here $\mathcal B$ is the minimum of the positive constants below over maximum cuts with $k=k_*$. In particular a cut with $k=8$ gives a strictly better order than any cut with $k=9$.

Examples illustrate both clauses in (1). With one mode everywhere only $k=9$ occurs. With one two-mode lead and all other counts one, a maximum cut placing that lead in the three-terminal group gives $k=8$ despite the proportional probe columns. With both leads one and probes of sizes $2,2,1$, use opposite groups for the two larger probes. The two floating columns then have rows $(1,1)$ and $(2,1)$, giving $k=8$ even though the lead column is crowded.

### A direct test from the five sorted counts

Write $l\le L$ for the lead counts and $a\le b\le c$ for the probe counts in this paragraph. The best exponent is $1/4$ exactly when at least one condition holds,
$$
 \boxed{\quad L<b\ \&\ a<b,\qquad
 L>b\ \&\ c>b,\qquad
 a\le l<b\le L,\qquad
 b\le l\ \&\ L\ge l+b .\quad}
$$
Otherwise it is $2/9$. In particular the exponent can be tested with just the median probe as the singleton. To minimize the constant one should still consider every maximum cut with the best exponent.

To verify the test, a proposed split with sorted row counts $r_1\ge r_2$ and column counts $s_1\ge s_2\ge s_3$ maximizes all layers exactly if $r_1\ge s_2$, $r_2\ge s_3$ and $s_1\ge r_2$. These inequalities exclude precisely the possible imbalances by at least two at some layer. The split with row counts $L,b$ and columns $l,a,c$ always works, giving nonproportional probe columns in the first two cases. For the last two cases after excluding the first two, take rows $l,b$ and columns $L,a,c$. This is again a maximum cut since $\min(L,c)=b$ and $a\le l$. The third case gives nonproportional probe columns and the fourth leaves the lead column uncrowded.

Conversely, suppose the floating columns are nonproportional at some maximum cut. If $n_R>n_A$, their larger count must exceed $n_A$ and the smaller must lie below $n_R$, with distinct counts. Thus $L>b$ and $c>b$. If $n_R<n_A$, the smaller column count must lie below $n_A$ and the larger must exceed $n_R$, again with distinct counts. Hence $n_R<b$ and $a<b$. If $L<b$ this is the first case. Otherwise $n_R=l<L$, and $r_2\ge s_3$ forces $l\ge a$, the third case. Finally an uncrowded lead column requires $n_R=l<L$ and $L\ge l+n_A$, with $l\ge a$ by the same layer test. For $l<b$ either the first or the third case applies. For $l\ge b$ we must have $n_A\ge b$, since otherwise every column exceeds $n_A$, contradicting $r_2\ge s_3$. This gives the fourth case.

### Constants for one cut

Use $v_*,w,h$ of the rigidity theorem. Write $m=1$ if lead $0$ is hot and $m=-1$ if cold, and put $h_0=h$ or $h+1$ respectively. Set
$$
 L_*=\frac{3v_*}{2h},\qquad
 \nu=\frac{N_1}{N_2},\qquad
 (\theta_0,\theta_1,\theta_2)=(0,1,-\nu),\qquad
 \bar\theta=\frac{\sum_j c_{Aj}\theta_j}{M_A} .
$$
The strict average satisfies $-\nu<\bar\theta<1$, and $\bar\theta=0$ exactly when the displayed determinant in (1) vanishes.

For the pairs $01,02,12$ in this order set
$$
 u=(N_1+Y,\ Y-N_2,\ Y),\qquad \kappa=(1,\nu,1+\nu).
$$
Define
$$
 \begin{aligned}
 A_0&=2 M_A^{3/2}/\sqrt{c_{RA}},\\
 A_1&=2\sqrt{h_0 L_* w(v_*)}\,
 \min_{f,Y}\ \frac1{\sqrt{|f|}}\sum_e
      \sqrt{\frac{\kappa_e}{c_e}}\,
                \frac{u_e^2}{\sqrt{w(v_*+f/u_e)}} .
 \end{aligned}                                                   \tag{2}
$$
The minimum is over real $f\ne0$, $Y\notin\{-N_1,0,N_2\}$. It is positive and attained. Indeed at least one $|u_e|$ is bounded below by a positive constant, which excludes $f\to0$ on a bounded sublevel. Because $x^2\sqrt{w(v_*+x)}$ is bounded, the objective is bounded below by a positive constant times $|f|^{3/2}$, excluding $|f|\to\infty$. With $|f|$ bounded above and below, escape of $Y$ or approach to any excluded value makes at least one term diverge. Both signs of $f$ must be allowed.

In fact (2) requires just eight strictly convex minimizations, one per sign of $f$ and interval of $Y$. Each has a unique critical point. On a fixed chamber expand $1/\sqrt{w}$ as the sum of two exponentials. Each summand of the objective, up to a positive constant, is
$$
        g(r,u)=r^{3/2}\phi(u/r),\qquad
        \phi(z)=z^2 e^{a/z},\quad a=\pm1/2,\qquad r=|f|.
$$
Its $uu$ derivative is positive since $\phi''(z)=e^{a/z}[(a/z-1)^2+1]$. Its Hessian determinant has the sign of $3\phi\phi''-(\phi')^2$, equivalently of $(\phi^{2/3})''$. The latter derivative is positive since, writing $b=2a/(3z)$,
$$
       \frac{z^2(\phi^{2/3})''}{\phi^{2/3}}
             =b^2-\tfrac23 b+\tfrac49 >0 .
$$
The map $(f,Y)\mapsto(r,u_e)$ is affine and nonsingular in that chamber, proving the claim.

For $k=8$ put $d=\min_{j\in D}|\theta_j-\bar\theta|>0$. For $k=9$ put $p=c_{A1}/N_1=c_{A2}/N_2$ and $V=p(1-p)N_1(1+\nu)$. The respective constants are
$$
 B_{\rm cut}=\begin{cases}
   2\sqrt{A_0 A_1}\ d^{-1/4}, & k=8,\\[2mm]
   9\left[\dfrac{3M_A^2}{4V}\dfrac{(A_0 A_1)^4}{4^8}\right]^{1/9},& k=9 .
 \end{cases}                                                     \tag{3}
$$
Swapping the floating columns sends $(f,Y)$ to $(-f,-Y)$ and $A_1$ to $A_1/\sqrt\nu$, since $u$ changes sign with the first two entries exchanged and $\kappa$ is similarly permuted and divided by $\nu$. It sends $d$ to $d/\nu$ or $V$ to $V/\nu^2$, leaving (3) unchanged. With one mode everywhere the hot three-terminal choice recovers the constant of the three-probe theorem.

## 2. Necessity of the exponents

Pass to a subsequence with fixed maximum cut as in [rigidity](rigidity.md), and write $\xi$ as there. Its Sections 1–3 already allow all the mode counts here. We explain the change to the overlap test. Consider the two cross pairs in column $j$ of the occupation-level representation. Wherever their signed occupation differences from terminal $j$ have the same sign, the two intervals of occupation levels are nested. At each level of the smaller interval, the two currents together can use at most $n_j$ units of capacity at $j$. Thus the sum of the two absolute current deficiencies from full pair capacities is at least
$$
 (N_j-n_j)_+\min_{i=R,A}|F(x_i)-F(x_j)|.
$$
On the common interior of two productive intervals, with a fixed fractional margin from each endpoint, the minimum is at least a constant times $\delta$. The integrated deficiencies are $o(\delta^2)$ there by rigidity. Hence the two crossing centers in each $j\in D$ have separation at least $(L_*-o(1))\delta$.

Write $x_A-x_R=a+s z$. Let $Z_{ij}$ be the cross centers and $Z_A$ the current-weighted mean energy in row $A$ measured in the $z$ coordinate, using integrated signed moments divided by signed particle current. Use cross currents oriented from the hot side to the cold side throughout. By (4)–(5) of rigidity and the two balances at $A$,
$$
 |a+s Z_A|\lesssim\xi\delta,\qquad
 |Z_A|\lesssim\xi^2+\delta .
$$
For the second bound use the center estimate $O(\xi^2)$ on every pair. Thus $|a|\lesssim \xi\delta+\xi^4$. The exact vertical difference follows by evaluating $x_A-x_j$ at $Z_{Rj}$ and dividing by the signed slope gap,
$$
 |Z_{Aj}-Z_{Rj}|=\frac{|a+s Z_{Rj}|}{1+O(\xi^2)} .                \tag{4}
$$
Since $D$ is nonempty, $\delta\lesssim\xi^4$.

If $k=9$ a stronger estimate follows by subtracting $p$ times the total cross moment from the moment of row $A$. The total moment in units of $J_*$ from rigidity is $O(\delta)$ by probe balance and the entropy identity. Each cross current in those units equals $c_{ij}+O(\sqrt\xi)$ and its moment equals the current times $Z_{ij}$ up to $O(\delta)$. For columns 1 and 2 the terms at the reference centers $Z_{Rj}$ cancel at capacities, and $Z_{R0}=0$. All changes of center cost $O(\xi\delta+\xi^4)$ by (4). It follows that
$$
 |Z_A|\lesssim \delta+\xi^{5/2},\qquad
 |a|\lesssim \xi\delta+\xi^{9/2}.
$$
But $0\in D$, so (4) gives $|a|\gtrsim\delta$ and hence $\delta\lesssim\xi^{9/2}$. In both cases the finite-gap upper bound $P/(K_*\delta^2)\le C+O(\delta)$ shows that the deviation forced by these estimates must be a loss.

## 3. The limiting moments and sharp cost

Put $t=\delta^{1/k}$ for the fixed cut and restrict to losses $O(t^2)$. Follow [the unit-mode calculation](three.md) with
$$
 \eta=\frac{3v}{2h}\frac{t^k}{1-t^k},\qquad J_0=w(v)\eta^2/2 .
$$
Normalize particles and $z$ moments integrated in $dz$ by $J_0$, and entropy by $(2/3)\eta J_0$. Extract limits as needed. The cross currents and moments satisfy
$$
 \begin{aligned}
 q_{ij}&=c_{ij}+t d_{ij}+o(t),\qquad
 m_{ij}=q_{ij} Z_{ij}+O(t^k),\\
 Q_c&=\sum q_{ij}=C+O(t^2),\qquad \sum m_{ij}=O(t^k),\\
 \frac{P}{K_*\delta^2}
   &=\frac{v^3w(v)}{v_*^3w(v_*)}\frac{Q_c}{(1-t^k)^2}.
 \end{aligned}                                                    \tag{5}
$$
Indeed $v-v_*=O(t)$ and the bias factor is stationary at $v_*$. All deviations in slope and intercept from the respective lead are $O(t^4)$. We have $a=O(t^k)$ by Section 2. Write
$$
 \frac{a}{t^k}\to l,\qquad \frac{s}{t^4}\to\alpha,\qquad
 x_j-x_0=t^4(\lambda_j(t)z+b_j(t)),
 \qquad (\lambda_j(t),b_j(t))\to(\lambda_j,b_j) .
$$
Here $b_0=\lambda_0=0$. Since $Z_{ij}/t^4\to m b_j$, the total moment gives $N_1 b_1+N_2 b_2=0$. Write $b_j=B\theta_j$, choosing the labeling so $B\ge0$.

**Case $k=8$.** We have $Z_A/t^4\to m B\bar\theta$. The singleton entropy bound gives $l=-m\alpha B\bar\theta$. By (4) and the overlap estimate,
$$
                     |\alpha| B d\ge L_* .                      \tag{6}
$$

**Case $k=9$.** We have $|l|\ge L_*$. Subtract $p$ times the total moment as before. The $O(t^8)$ differences of centers are $o(t^5)$, and the unknown common leading-center errors cancel exactly at the capacity weights. Thus
$$
 \frac{M_A Z_A}{t^5}\longrightarrow
       m B\sum_j \theta_j\big((1-p)d_{Aj}-p d_{Rj}\big).
$$
The equation $a+s Z_A=O(t^{k+2})$ now yields
$$
 M_A l+m\alpha B\sum_j\theta_j\big((1-p)d_{Aj}-p d_{Rj}\big)=0 .
$$
By weighted Cauchy–Schwarz,
$$
             \sum_{ij}\frac{d_{ij}^2}{c_{ij}}
                     \ge \frac{M_A^2 L_*^2}{\alpha^2 B^2 V}.       \tag{7}
$$
Indeed the dual squared norm is
$\sum_j\theta_j^2[(1-p)^2c_{Aj}+p^2 c_{Rj}]=V$.

In either case $\alpha\ne0$ and $B>0$. The three internal pairs on the larger side all have intercept gaps of order $t^4$. Orient them $01,02,12$ and multiply the signed currents and signed moments by $m$. Their limiting values have the form
$$
 (N_1+Y,N_2-Y,Y),\qquad (F,-F,F) .
$$
Here are details of the limiting argument. Total internal entropy in $dz$ is $O(t^{3k+2})$ by rigidity. For slope gap comparable to $t^4$ the absolute first moment around the crossing is $O(t^{3k-2})$. Outside radius $t^{k-2}$ this bounds absolute current by $O(t^{2k})$, and inside use the occupation difference bound $O(t^4)$ times distance to the crossing. The limiting moment is therefore the limiting current times the limiting center. An escaping crossing gives zero for both normalized moments by the shell argument of [Section 2 of the unit-mode proof](three.md). Explicitly, with logit gap $t^4(e z+b)$, $e\to0$, $|b|$ bounded below, use the sublevel $|e z+b|\le R' t^{k-2}(1+|z|)$. Entropy bounds the complementary weighted current by $O(t^{2k}/R')$. Truncate at $|z|=1/t$ with exponentially small error. In the sublevel on shell $n\le |z|<n+1$, the slope magnitude $|e|$ must be at least $c/(n+2)$, the length is $O(R't^{k-2}(n+2)^2)$, and the current density is $O(R't^{k+2}(n+2)e^{-c'n})$. Each fixed shell eventually contributes zero. Sum by domination, then send $R'\to\infty$.

Particle and moment balance thus give the two displayed triples, since the probe loads approach $N_1,N_2$ at vanishing first moments. At least one internal current is nonzero and its crossing has a nonzero finite limit. Thus $F\ne0$, and all three currents are nonzero with finite limiting crossings. In the notation of (2) the crossings are $F/u_e$, and
$$
       \lambda_1=-B(N_1+Y)/F,\qquad
       \lambda_2=-\nu B(N_2-Y)/F .
$$
In particular $|\lambda_j-\lambda_i|=B\kappa_e |u_e|/|F|$ on all three edges, using $\nu N_2=N_1$.

The pair entropy inequality (5) of [the unit-mode proof](three.md) holds with the extra factor $1/\sqrt{c_{ij}}$ on the right, by applying it to the current and entropy divided by capacity. Thus the cross contributions in normalized entropy units are at least
$$
            \sum q_{ij}^{3/2}/\sqrt{c_{ij}} - O(t^4).
$$
On each internal pair the contribution is at least
$$
 t^2\left[\sqrt{\frac{D_e^0 w(v_*)}{c_e w(X_e^0)}}\,
              |q_e^0|^{3/2}+o(1)\right],
$$
where $D_e^0$ is the limiting absolute slope difference divided by $t^4$, $X_e^0$ the limiting crossing logit and $q_e^0$ the limiting normalized current. All internal slope differences have nonzero scaled limits. For the singleton, $D_e^0=|\alpha|$, $X_e^0=v_*$ and $|q_e^0|=M_A$. On the larger side $X_e^0=v_*+h_0 F/u_e$. These estimates have vanishing relative errors since the optimal dual width in the entropy inequality divided by the slope gap is $O(t^{k-2})$ internally and $O(t^k)$ externally.

Efficiency bounds normalized entropy by $Q_c$. Expand the cross terms about $c_{ij}$, keeping the linear term $\tfrac32(Q_c-C)$ exactly. Move it to the other side and multiply by two. With $x=\sqrt{|\alpha|}$ and $y=\sqrt{B/L_*}$ one obtains
$$
 \liminf \frac{C-Q_c}{t^2}
 \ge \frac34\sum_{ij}\frac{d_{ij}^2}{c_{ij}}+A_0 x+A_1 y,       \tag{8}
$$
where the minimum in (2) bounds the actual choice $f=h_0 F$. Replacing $Q_c$ on the left by normalized power can only increase the lower limit by (5).

For $k=8$ minimize $A_0 x+A_1 y$ under $xy\ge1/\sqrt d$ from (6). For $k=9$ use (7) and minimize
$$
        \frac{3M_A^2}{4V x^4 y^4}+A_0 x+A_1 y .
$$
The first minimum is by equality of the last two terms. In the second, use arithmetic-geometric mean on the first term and four copies of each of $A_0x/4,A_1 y/4$. This proves the constants (3) as lower bounds for the loss.

## 4. Realizing the sharp constants

We construct exactly balanced reciprocal permutations. Use $v=v_*$ and choose a minimizing pair $(f,Y_*)$ in (2), $F=f/h_0$, with $\lambda_1,\lambda_2$ as in Section 3 at $Y=Y_*$. Put $\alpha=x^2>0$, $B=L_* y^2$ and $b_j=B\theta_j$. For $k=8$ choose $xy>1/\sqrt d$ arbitrarily close to the optimal boundary point. For $k=9$ choose the minimizing $x,y$ above and fix $L>L_*$ arbitrarily close to $L_*$. Use logits
$$
  x_j=x_0+t^4(\lambda_j z+b_j),\qquad
  x_A=x_R+\alpha t^4(z-Z),\qquad
  x_0=v_*+h_0 z ,
$$
where $Z$ is the singleton's internal crossing. All slopes stay positive. The choice of $Z$ and two cross-current controls will differ between the cases.

Use particle units $\Gamma t^{2k}$ in $dz$ for $\Gamma$ close to $\Gamma_*=w(v_*) L_*^2/2$. In the nominal orientations $j\to i$ across the cut, $A\to R$ on the singleton, and $01,02,12$ on the larger side, specify currents **multiplied by $m$**. Thus the actual signed currents in these orientations are $m$ times the values specified below. Write $\rho=(0,1,-1)$. Set
$$
 \begin{array}{c|ccc}
   &Z & Q_{Aj}& Q_{Rj} \\ \hline
 k=8 & mB\bar\theta\,t^4+U t^{11/2}
       &c_{Aj}+t^{3/2}\rho_j&c_{Rj}+t^{3/2}W\rho_j\\
 k=9 & -L t^5/\alpha
       &c_{Aj}+t U\rho_j&c_{Rj}+t W\rho_j
 \end{array}                                                     \tag{9}
$$
The small perturbation in the first row is useful when $\bar\theta=0$. It moves the singleton's return away from the central productive intervals with a cost $o(t^2)$.

Write $R_j=Q_{Aj}+Q_{Rj}$. On $A\to R$ assign $M_A$, and on $01,02,12$ assign $R_1+Y,R_2-Y,Y$ with $Y$ close to $Y_*$. Particle balances are automatic for all controls, and no assigned current tends to zero. The fourth control is $\Gamma$.

Each pair uses $c_e$ simultaneous transpositions on an interval starting at its actual crossing $Z_e$. Write $D_e$ for the absolute slope gap, $\sigma_e$ for the sign of receiving minus sending slope, and $Q_e$ for the specified number. From the crossing extend the interval in direction $m\sigma_e\operatorname{sign} Q_e$. As in [Section 4 of the three-probe construction](three.md), its width is $t^\ell$ times a smooth positive factor
$$
 l_e=\sqrt{\frac{2\Gamma|Q_e|}{c_e \omega_e w(X_e)}}+O(t^\ell),
 \qquad
 (\ell,\omega_e)=
 \begin{cases}
 (k,D_e)&\text{across the cut},\\
 (k-2,D_e/t^4)&\text{internally}.
 \end{cases}
$$
Here $X_e$ is the actual crossing logit. The integrated signed moment multiplied by $m$ in the chosen units equals
$$
        Z_e Q_e+m\sigma_e e_e,\qquad
 e_e=t^\ell\left(\tfrac23\sqrt{\frac{2\Gamma}{c_e\omega_e w(X_e)}}
                      |Q_e|^{3/2}+O(t^\ell)\right)>0 .
$$
The entropy in those same units is $D_e e_e$. These formulas follow by Taylor expansion in the interval coordinate and the implicit function theorem with nonzero derivative in $l_e$. The remainders after division by the indicated powers are smooth, using $\sqrt t$ as parameter for the half-integer powers.

Denote the specified-orientation moments multiplied by $m$ by $H_{ij}$ on cross pairs and $H_e^{\rm int}$ internally. Let
$$
 \begin{aligned}
 F_A&=\sum_j H_{Aj}-H_{AR}^{\rm int},\\
 F_1&=H_{A1}+H_{R1}+H_{12}^{\rm int}-H_{01}^{\rm int},\\
 F_2&=H_{A2}+H_{R2}-H_{12}^{\rm int}-H_{02}^{\rm int}.
 \end{aligned}
$$
Use the first two equations
$$
   F_A/t^{4+\gamma}=0,\qquad
   (\lambda_1 F_1+\lambda_2 F_2)/t^\gamma=0,
 \qquad
 \gamma=\begin{cases}3/2&k=8,\\1&k=9.\end{cases}
$$
Their smooth limits on the left are
$$
 \begin{array}{c|cc}
 k=8 & mB(1+\nu)-M_A U & B(1+\nu)(1+W)\\
 k=9 & mB(1+\nu)U+M_A L/\alpha & B(1+\nu)(U+W) .
 \end{array}                                                     \tag{10}
$$
Indeed all cross centers equal $m b_j t^4+O(t^8)$. In the first equation the order-$t^4$ terms cancel by (9), using $\bar\theta=0$ for $k=9$. The singleton width error starts at order $t^{k-2}$, strictly higher than $t^{4+\gamma}$. In the second equation the internal center terms reduce exactly to $B(R_1-\nu R_2)$ by the crossing equations, and cross moments are $O(t^4)$. This proves the divisions and the nonsingularity in $U,W$.

Use $F_1=0$ as the third equation, with limit
$$
             Y Z_{12}^{\rm int}-(N_1+Y) Z_{01}^{\rm int}=0 .
$$
Here $Z_e^{\rm int}=F/u_e$ is evaluated at the fixed $Y_*$ in the logits. Thus the equation holds at $Y=Y_*$ with nonzero derivative since these two centers are distinct. The second moment equation implies $F_2=0$ when $F_1=0$, since $\lambda_2\ne0$. Finally impose
$$
       (1-t^k)\frac{\sum_e D_e e_e}{t^k}-C v_*/h=0 .
$$
This is exact efficiency equality after balances, because the total cross current is $C$ in the specified units and $g T_H=1/h$. At zero the left side is $(2/3)C\sqrt{2\Gamma/w(v_*)}-C v_*/h$, vanishing simply at $\Gamma_*$. The four limiting equations have nonsingular derivative in $U,W,Y,\Gamma$. The implicit function theorem gives exact solutions for all sufficiently small positive $t$. Also $\Gamma/\Gamma_*=1+O(t^2)$ by the entropy expansion, since the sum of the cross-current perturbations is exactly zero and the internal contributions start at relative order $t^2$.

### Checking simultaneous mode use

The three internal crossings on the larger side are distinct nonzero constants. The cross columns lie apart on scale $t^4$. The singleton crossing has distance comparable to $t^4$ from columns 1 and 2 by the strict average. For column 0 the distance is comparable to $t^4$ if $\bar\theta\ne0$. Otherwise it is of order $t^{11/2}$ for $k=8$, since (10) gives $U\to mB(1+\nu)/M_A\ne0$, and of order $t^5$ for $k=9$. Each is much larger than the singleton return width $O(t^{k-2})$.

Within a column the two cross intervals point right and have widths asymptotic to $L_* t^k$. For $k=8$ the center separation divided by $t^8$ tends to $\alpha B|\theta_j-\bar\theta|$ by (4). This exceeds $L_*$ on every crowded column by the strict choice of $xy$. For $k=9$ columns 1 and 2 have separations comparable to $t^8$, and column 0 has separation asymptotic to $L t^9$ with $L>L_*$. Finally, within an uncrowded column the two intervals may overlap. Assign disjoint sets of $c_{Rj},c_{Aj}$ modes at $j$, allowed because their sum is at most $n_j$. No other pair is active in that region. This checks the reciprocal scattering implementation.

### Equality of the costs

In the units of (5) the current scale change is $1+O(t^2)$. For $k=8$ all the $d_{ij}$ vanish. For $k=9$ the coefficients in the two rows are $U_0\rho_j,-U_0\rho_j$ in order $A,R$, where $U_0=-m M_A L/(\alpha B(1+\nu))$. These saturate weighted Cauchy–Schwarz because the entries $c_{Aj}(1-p)\theta_j$ and $-c_{Rj}p\theta_j$ are opposite multiples of $\rho_j$ with common magnitude factor $p(1-p)N_1$. The entropy expansion of the actual intervals attains the pair inequalities through order $t^2$ by the width and moment formulas. Consequently (8) holds with equality in the limit for the chosen scales, with $L$ replacing $L_*$ in (7) when $k=9$. Taking the strict margins to zero yields (3). There are finitely many cuts, so choosing the smallest cost among those with the best exponent finishes the proof. As in the unit-mode case, an arbitrarily small common fractional loss $o(t^2)$ allows the [single prescribed pole location](../2026-12-19-prescribed/one.md) with unbounded multiplicity, preserving the balances and efficiency exactly.

## Reproduction and scope

Run `python3 weighted_check.py` with `mpmath` installed. The saved output is [weighted_check.txt](weighted_check.txt). The script checks the direct exponent test and the cut and weighted-norm identities in exact rational arithmetic for all 1,024 ordered mode tuples with counts from 1 to 4. Of these 794 have best exponent $1/4$ and 230 have $2/9$.

The remaining checks are numerical diagnostics. With $T_H=2$, $T_C=1$, the script solves all eight convex problems per example and computes the balances from finite swap intervals by quadrature. It separately replays the integrated occupations and energy moments using logarithm and dilogarithm antiderivatives, and checks the simultaneous mode budgets in every interval cell. Four labeled cut examples are exercised at both orientations and $t=2^{-8},2^{-14}$. These are comparisons against the constants of the indicated **cut**, before minimizing over all cuts. The analytic result concerns the asymptotic correction. The numerical runs give no uniform error estimate for a prescribed finite deficit.
