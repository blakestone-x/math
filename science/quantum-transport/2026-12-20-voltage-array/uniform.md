# The complete power frontier just above the temperature threshold

## 1. Classification for every voltage target

Use the [one-channel design problem](../2026-12-20-optimal-bias/frontier.md). Choose a fixed measurable transmission $0\le f\le1$ to maximize positive electrical power. The two potentials maximize power on this device without any restriction, including on polarity. Require that at least one of their global maxima have normalized voltage
$$
                  w=\frac{|\mu_C-\mu_H|}{T_H-T_C}\ge W.
$$
Denote the best power by $P_*(W)$ at temperature ratio $r=T_C/T_H$. Use hot-temperature units and a unit Landauer prefactor.

**Theorem.** For all $r>r_c$ sufficiently close to $r_c=0.860005510\ldots$, there are three boundaries
$$
           w_d<w_\dagger(r)<w_0(r)<W_{\max}(r)
$$
where $w_d$ is the step voltage, $w_\dagger$ the [interval transition](transition.md) and $w_0$ the single-line voltage. The optimal transmission is as follows.

| Requirement | Exact optimal transmission |
|---|---|
| $W\le w_d$ | A step. |
| $w_d<W\le w_\dagger$ | A finite full interval of the unique width with maximizing voltage $W$. |
| $w_\dagger<W<W_{\max}$ | A semi-infinite array of full intervals with first maximizing voltage $W$, prescribed by the analytic equations below. |
| $W\ge W_{\max}$ | No qualifying positive power. |

In the first three cases the optimum is unique up to translation, reflection and null sets. In the third case the widths and spacings converge exponentially in the band index to positive constants and no integrable filter attains the optimum. The same best power is a supremum over finite unions of bounded full intervals with unique maximizing settings in this third case.


As $W\uparrow W_{\max}(r)$ at any such **fixed** $r$,
$$
                P_*(W)\sim B(r)\sqrt{W_{\max}(r)-W},                \tag{1}
$$
with an explicit positive coefficient given below. The power is continuous across the interval transition but the optimizing spectrum changes there from one band to infinitely many.

At $W_{\max}$ itself, enlarging the class to positive transmission measures satisfying $\int e^{-|x|}\,d\sigma(x)<\infty$ gives a unique optimizer for **voltage**, up to translation, reflection and common rescaling. It is the semi-infinite line array of the [line-array theorem](chain.md). The proof here gives a second derivation of that voltage result by direct construction of a supporting inequality. This derivation only needs the local mass bound of the [finite-measure proof](infinite.md) for the enlarged class.

The main point is to allow the band widths to shrink all the way to zero in the [optimal array construction](array.md). The two endpoint equations would then coincide. Difference quotients instead let us reach the limit with an invertible derivative. Throughout, a statement for ratios sufficiently close to the threshold gives no explicit neighborhood of validity.


## 2. Normalize by an isolated band's width

Use the notation of the [array construction](array.md), with the following changes. The parameter $d$ is the reference width, near zero, and we let $r$ vary near $r_c$. Use $J_r(d)$ for the isolated band's maximum power and $w_r(d)$ for its maximizing voltage. The even functions
$$
                j_r(d^2)=J_r(d)/d,\qquad w_r(d)
$$
are real analytic in $(r,d^2)$ down to zero, by integrating over $z=d u$ for $-1/2\le u\le1/2$ and applying the implicit function theorem at the [nondegenerate single line](../2026-12-20-optimal-bias/voltage.md). The same holds for the maximizing center offsets. In particular, writing $x_*,y_*,V_0=(1-r)w_0$ for the single-line data,
$$
          j_r(0)=V_0^2 g(x_*),\qquad w_r(0)=w_0(r).
$$
Write $p=d^2$. At $r=r_c$,
$$
         \left.\partial_p w_r(\sqrt p)\right|_{p=0}=-K\chi<0
$$
by the small-width Taylor argument of Section 1 of [the endpoint laws](endpoints.md), using the constants of the [power cost law](../2026-12-20-optimal-bias/cost.md).


Use actual widths $d l_i$ with $l_i$ near one. Divide the powers of the array by $d$ in Section 3 of the array construction. Each band integral after this division uses
$$
                   l_i\int_{-1/2}^{1/2}(\cdots)(d l_i u)\,du .
$$
It is analytic in $p$ at zero by evenness, where it becomes a line of mass $l_i$. The same bounds on remote terms hold uniformly, including derivatives in $l_i$. These follow directly from the bounded integration range and the small complex parameter bounds in that proof.


Solve (3) there with powers divided by $d$ and right side $j_r(p)$ in the first set. The parameters $Q,H$ are again independent for the analytic equations. At $p=Q=H=0$, $r=r_c$, the reference solution is $l_i=u_i=1$. The diagonal derivative blocks are $j_{r_c}(0)$ times the identity and
$$
      V_c(e^{-x_c}+e^{x_c})\,(\Delta u_{i+1}-\Delta u_i)_{i\ge1},
$$
where $x_c,y_c,V_c$ denote the single-line data at $r_c$. The latter follows either from integrating the neighboring hot contributions or from $2\sinh(d/2)/d\to1$. The variation-norm argument in Section 3 there therefore applies unchanged, giving analytic sequences in $(r,p,Q,H)$. With $d$ now prescribed, keep the first positive maximizing voltage parameter as an output, denoted by
$$
                 \mathcal W=\mathcal W(r,p,Q,H).
$$
In particular $\mathcal W(r,p,0,H)=w_r(\sqrt p)$ independently of $H$, since all remote terms vanish at $Q=0$.

The proof that all the designated positive peaks and later negative peaks are global applies uniformly to the normalized powers. Indeed each interval of length one on the energy axis meets normalized mass bounded by a fixed constant, since the $l_i$ stay bounded and the spacings are uniformly large. This bounds the sum of positive density contributions from $|x|>R$ by a constant times $(1+R)e^{-R}$, also in the line limit. All isolated neighborhoods have the uniform nondegeneracy and strict separation needed in that proof by the single-line limit.


## 3. A nonsingular limit of the supporting inequality

In Sections 4–5 of the array construction use $W=\mathcal W$ and replace the positive reference divisor $V_\dagger$ of all secondary power densities by the constant $V_c$. Use $Q=HT$ as there. In place of the two equations (8) at each site use
$$
      \frac{N_i(d l_i/2)+N_i(-d l_i/2)}2=0,\qquad
      \frac{N_i(d l_i/2)-N_i(-d l_i/2)}{d l_i}=0.                   \tag{2}
$$
The second expression limits to $N_i'(0)$. Both equations are analytic in $p=d^2$, uniformly in the supremum sequence norm. Indeed the fixed-radius analytic bounds in $z$ on (7) there give convergent even power series for (2). The geometric remainder estimates are uniform in $r$ near $r_c$, since the independent tail variables are $Q,H,T$ and powers of the $u_i$ near one are analytic also in $r$.

At $r=r_c,p=H=T=0$, the primary reference density is the threshold supporting density
$$
    D_{w_c}(x)=g(x)-d_c g((x-V_c)/r_c)
                       -[F(x)-F((x-V_c)/r_c)] ,
$$
where $d_c$ denotes the threshold coefficient of the single-line proof. Thus $C=1,D=d_c$, and the double-zero conditions hold at $x_c$ with positive second derivative. For each later site take exactly the limiting reference values described in Section 2 of the array proof, in particular $h_*=1/r_c$. The limiting mixed density (2) of that proof is strictly positive except at zero and has strictly positive second derivative there, by the [two-polarity single-line inequality](third.md). All its reference weights are strictly positive and the normalized cold coefficients $\beta_i$ are bounded away from zero.


The derivative remains invertible. In the primary block, the two rows are now the density coefficients $(g(x),-g(y))$ at $x_c$ and their $x$ derivatives. The ratio $g(y)/g(x)$ has strictly negative derivative there since its log derivative is $a_c-b_c/r_c<0$, with $a_c=\tanh(x_c/2)$ and $b_c=\tanh(y_c/2)$. The primary cancellation equation has the same positive derivative in $H$ as before. At each later site, the three derivative rows in $(h_i,\lambda_i^+,\lambda_i^-)$ are
$$
          (-1,\eta_c,\eta_c),\qquad
          (1,0,0),\qquad
          (-1,e^{-x_c},-e^{x_c}),
$$
where $\eta_c=F(x_c)-F(y_c)>0$. The middle row uses stationarity in the position of the single line. These rows are independent. This proves invertibility by the same triangular order as before.

Let $C_{\rm iso}(r,p)$ be the coefficient $C$ for the isolated interval of width $\sqrt p$ at its maximum-power setting, using the [interval test](band-test.md). It extends analytically to $p=0$ by the primary equations (2), with $C_{\rm iso}(r,0)=c(r)$ the single-line coefficient in the [threshold proof](../2026-12-20-optimal-bias/voltage.md). Set
$$
                    \delta=1-C_{\rm iso}(r,p).
$$
Then solving for the supporting coefficients and $H$ gives
$$
                       H=\delta F_1(r,p,T)
$$
with $F_1$ analytic and positive near the reference point.


For this factorization, solve all equations except the first cancellation equation of (6) in the array proof, keeping $H$ as a parameter. At $H=0$ all future weights in the primary endpoint equations vanish and $Q=0$, so $C=C_{\rm iso}$ for every small $T$. At $T=0$ this same equality holds for every small $H$, again by $Q=0$. Thus after multiplying the first cancellation equation by $e^{X_0}$ we obtain
$$
                  -\delta+H\,B(r,p,H,T)=0
$$
with analytic $B$ strictly positive at the base point, where its value is $e^{x_c} h_*(1-d_c)e^{-y_c}$. Solving and taking $F_1$ to be the reciprocal of $B$ at the solution proves the factorization.

For $\delta>0$ impose $H=Q^t$ as in Section 4 of the array proof. With $\gamma=(1-t)/t$, the positive quantities are given by
$$
        H=\delta Y,\qquad Q=H^{1/t},\qquad
        Y=F_1(r,p,\delta^\gamma Y^\gamma).
$$
The solution $Y$ is analytic in $(r,p,\delta^\gamma)$ treated as independent parameters near the reference point. In particular it stays bounded above and below by positive constants.

For all $r>r_c$ sufficiently close to $r_c$ this construction covers
$$
                  0\le p<p_\dagger(r):=\ell_\dagger(r)^2 .
$$
Indeed $p_\dagger(r)\to0$ by the endpoint law and $\delta>0$ on this range by the transition theorem and the threshold theorem at zero. We extend $H,Q$ by zero at $p=p_\dagger(r)$.


## 4. Exact power and the square-root law

Define
$$
       W_r(p)=\mathcal W(r,p,Q,H),\qquad
       W_{\max}(r)=W_r(0)
$$
using the physical parameters just found. Then
$$
         W_r(p_\dagger(r))=w_\dagger(r),\qquad
         W_r'(p)=-K\chi+o(1)                                      \tag{3}
$$
uniformly for $0\le p\le p_\dagger(r)$ as $r\downarrow r_c$. In fact $\gamma>1$ uniformly there so $Y$ and $H$ have bounded $p$ derivatives, and $Q_p=O(H^{1/t-1})\to0$ uniformly. Also $\mathcal W_H=O(Q)$ since $\mathcal W$ at $Q=0$ is independent of $H$. Equation (3) now follows from the analytic construction and the isolated derivative in Section 2. Endpoints use one-sided derivatives. In particular $W_r$ is strictly decreasing for sufficiently close ratios.

For $0<p<p_\dagger(r)$ the signs proved in Section 5 of the array proof persist uniformly for these arrays. The only modification concerns vanishing widths. In a fixed neighborhood of zero each normalized density converges locally in $C^2$, uniformly over its site type, to the corresponding reference density of Section 3 above. Thus it is strictly convex near zero, with the two prescribed simple zeros for $p>0$. The rest of the compact neighborhoods are strictly positive in the limit. The gap and left-tail bounds apply uniformly since $\beta_i$ stay positive, all $h_i$ bounded and $t$ stays bounded away from both zero and one.


The global certificate of Section 6 there now gives
$$
                  P_*(W_r(p))=\sqrt p\, j_r(p).                    \tag{4}
$$
One detail matters for the sign of the power multiplier. The difference $A_W-\Lambda$ of that proof can tend to zero with $p$, with $V_c$ used in place of $V_\dagger$ in $\Lambda$. But it is strictly positive for every $p>0$ in the range. Indeed integration against the constructed array has strictly negative value since $M<0$ throughout the band interiors. At the same time the integral equals $(-A_W+\Lambda)J_r(\sqrt p)$. Also $k=C-rD>1-r$ uniformly near the limiting $1-r_c d_c$, so $A_w$ is strictly increasing throughout $W\le w\le2$. These signs suffice for the global bound and uniqueness. The approximation by finite full intervals with unique maxima in Section 7 there works for each fixed target in this open range, by taking a slightly higher voltage on the same branch.

Since (4) tends to zero at $p=0$, no single bounded transmission can have positive maximum power with voltage at least $W_{\max}$. Otherwise it would qualify as a competitor throughout this branch with fixed positive power. Conversely (3)–(4) realize every target strictly between $w_\dagger$ and $W_{\max}$. By the two-interval construction of the threshold theorem we must have $W_{\max}>w_0$. The [interval theorem](band-test.md) and [transition proof](transition.md) give the rest of the classification. Equations (3)–(4) also give the sharp coefficient of (1),
$$
                 B(r)=\frac{V_0^2 g(x_*)}{\sqrt{-W_r'(0)}} .
$$
In particular $B(r)\to V_c^2 g(x_c)/\sqrt{K\chi}$ as $r\downarrow r_c$.


## 5. Limiting certificate and uniqueness for measures

At $p=0$, with $r>r_c$ fixed sufficiently close to threshold, the normalized array consists of the point masses $l_i$ at $X_i$. These form a positive measure with bounded mass in each unit interval and with maximum power $j_r(0)$, by Section 2. The distinguished voltage is $W=W_{\max}(r)$. Section 3 gives a supporting function $M$ with double zeros at every $X_i$ by (2), strictly positive elsewhere by the same convexity and gap bounds as in Section 4. At this endpoint
$$
                       -A_W+\Lambda=0,                             \tag{5}
$$
since the integral against the line array is zero and its power is positive. All series of integrated tests here converge absolutely since the weights decay geometrically, the reference array has bounded local masses, and the test kernels have uniformly exponential tails about their respective centers.

Consider any nonnegative measure $\sigma$ with $\int e^{-|x|}\,d\sigma(x)<\infty$ having positive global maximum power $P$ at $w\ge W$. Orient and translate to hot potential zero and positive voltage. Stationarity and $w<2$ follow from the same differentiations and estimates in the [threshold proof](../2026-12-20-optimal-bias/voltage.md). To justify integration against $M$, use the local mass bound of Section 1 of the [finite-measure proof](infinite.md), which applies here since all its integrals converge. Namely, $\sigma([h,h+1])\le C(1+h^2)$ for fixed $\sigma$ and all $h$. This follows by testing small voltages against the global power bound to obtain a Lipschitz bound on the square root of the convolution there. The $X_i$ grow at most linearly with $i$ for this fixed $r$, since the spacings converge. Thus integrating absolute test kernels now costs at most $C'(1+i^2)$ at site $i$, still summable with their geometric weights.


We conclude
$$
       (-A_w+\Lambda)P\ge\int M_w\,d\sigma
                            \ge\int M\,d\sigma\ge0 .
$$
By (5) and strict increase of $A_w$, necessarily $w=W$. Equality forces support on the prescribed centers and equality of the powers of every tested rival with $P$, because all weights are positive.

Rescale to $P=j_r(0)$. Write the masses as $b_i$ at $X_i$, allowing zeros. Equality of the positive powers at all sites gives a linear system for the masses, including the primary test at site zero. Its row $i$ has diagonal entry bounded below by a common positive constant by the isolated optimum limit. Off-diagonal entries in column $j$ are bounded by $C\rho^{|i-j|}$ for $j\ne i$, where $\rho=\sup_i Q_i\to0$ as $r\downarrow r_c$. Indeed the controls have bounded offsets relative to their own centers and the kernels have exponential tails. There is at most one solution with at most quadratic growth. Subtract two solutions and use the norm
$$
                  \|b\|=\sup_{i\ge0}\frac{|b_i|}{(1+i)^2}.
$$
After division by the diagonal, the norm of the off-diagonal operator is at most $C'\sum_{k\ge1}(1+k)^2\rho^k<1$ for sufficiently close ratios. The local mass bound gives this growth condition for every candidate. Since the constructed masses $l_i$ solve the system, they are the only possibility. This proves the enlarged-class assertion.
