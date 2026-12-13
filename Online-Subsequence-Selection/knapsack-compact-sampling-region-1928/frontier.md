# Exact large-budget sampling frontier: one atom in a hole

Use the model, kernel $K$, discrepancy budget $M=2B/d$, constants $c,\gamma,C$ and limit-set formula (2) of the [compact-region theorem](theorem.md). Fix
$$
 0<R<\infty,\quad L>0,\quad
 A=\frac{K(0)}{K(R)},\quad h_0=\frac{L}{K(R)},\quad
 T=\frac{M+h_0}{2\gamma},\qquad I(z)=\int_z^\infty K(s)\,ds
 \quad (z\in\mathbb R).
$$
We consider only **fixed** $L$ as the budget increases.

**Theorem.** For $L\ge C$ and all sufficiently large $M$ depending on $d,R,L$,
$$
 \boxed{\quad
       \Psi_M(L)=hK(0)+2\gamma I(J),\qquad
       J=\frac{M+h}{2\gamma},\qquad
       hK(R)+\gamma[I(J-R)+I(J+R)]=L .
       \quad}                                                       \tag{1}
$$
Use the unique solution $h\in(h_0/2,h_0)$. In particular the result is independent of the sampling pattern except through its largest limiting hole radius $R$. Every maximizing pair in the local variational formula has sample points at $\pm R$, none strictly between, and exactly the measure
$$
                    \lambda=h\delta_0+\gamma\,1_{\{|x|>J\}}dx.        \tag{2}
$$
This concerns **translated limits** at full peaks, not uniqueness of a probability law. The gap has the sharp equivalent
$$
 AL-\Psi_M(L)\sim A\gamma I(T-R)
      \sim\frac{A\gamma c^{5/2}}{\sqrt{2\pi}(T-R)^3}
                           e^{-(T-R)^2/(2c)} .                      \tag{3}
$$
For $0<L<C$ attainable at some fixed finite budget we prove only
$$
          \log(AL-\Psi_M(L))=-\frac{M^2}{8c\gamma^2}+O(M)              \tag{4}
$$
as $M\to\infty$. In all cases the deficit coordinates are fractional. The statements concern the **upper** frontier, not the full optimization defining the lower one.

## 1. Candidate and localization

Let $\phi_c$ be the centered Gaussian density of variance $c$. For $x>0$,
$$
 K'(x)=-\int_x^\infty\phi_c(s)\,ds,\quad K''(x)=\phi_c(x),\quad
 K(x)=\int_0^\infty s\phi_c(x+s)\,ds,\quad
 I(x)=\tfrac12\int_0^\infty s^2\phi_c(x+s)\,ds .
$$
In particular, as $x\to\infty$,
$$
 -K'(x)\sim(c/x)\phi_c(x),\quad K(x)\sim(c/x)^2\phi_c(x),\quad
 I(x)\sim(c/x)^3\phi_c(x).                                          \tag{5}
$$
Substitute $s=cu/x$ and use domination by the corresponding exponential moment. For every fixed positive $L$ the left side of the last equation of (1) is strictly increasing on $[h_0/2,h_0]$ when $M$ is large: its derivative is $K(R)-[K(J-R)+K(J+R)]/2$. Its values at the endpoints straddle $L$, and $h_0-h$ is exponentially small in $M^2$. Thus $J=T+o(1/T)$.

The measure (2) has discrepancy at most $M$ for $h\le M$. On the positive ray the centered primitive of its excess over $\gamma\,dx$ is $h/2-\gamma x$ up to $J$ and $-M/2$ thereafter; use the odd extension and take the right limit at zero. Its potential is
$$
             P_\lambda(x)=hK(x)+\gamma[I(J-x)+I(J+x)] .
$$
It takes values $L$ at $\pm R$. For $x\ge J$ the deleted interval $[0,J]$ alone would contribute at least $\gamma J K(x)\ge hK(x)$, so $P_\lambda(x)\le C$ there. On $[R,J]$ it is convex: all the mass is off the open interval and $K$ is convex on either ray. Thus if $L\ge C$, all points with $|x|\ge R$ respect the sampled bound. A limiting set centered on a widest gap exists by compactness, so (2) gives a feasible candidate for the upper frontier.

Here is a localization bound to exclude remote configurations. Any limiting sample set has a sample on either side of a nonsample point, the two distances $a,b$ positive with $a+b\le2R$. For $Y$ taking values $-a,b$ with mean zero, write $G(x)=e^{x^2/(2c)}K(x)$ for $x\ge0$. The Laplace integral above makes $G$ decreasing and strictly log convex (strict Hölder inequality). As in [the sampling inequality, §4](https://github.com/blakestone-x/math/blob/6a7b3af86710682b2afb44654a6e7cc71529624d/Online-Subsequence-Selection/knapsack-sharp-sampling-amplification-1885/theorem.md), Jensen's inequality for the logarithm and then convexity of $\log G$ give
$$
 \frac{\mathbb E K(x-Y)}{K(x)}
   \ge e^{-ab/(2c)}
      \frac{G(|x|+R)}{G(|x|)}
   \ge \frac1A e^{(R^2-ab)/(2c)} .                                  \tag{6}
$$
Indeed $\mathbb E|x-Y|\le |x|+2ab/(a+b)\le|x|+R$, and fixed-shift log increments are increasing. Integrating with origin at the point being tested shows its height is at most $AL\exp(-(R^2-ab)/(2c))$ for any feasible measure. If that height is at least $P_\lambda(0)=AL-o(1)$ as $M\to\infty$, the point cannot itself be sampled and necessarily $a,b\to R$. This localization also holds for $L<C$ when merely comparing to the candidate height without assuming (2) feasible.

## 2. A clipped integral bound

For a gap centered at zero with endpoints $\pm r$, evaluate the potential at $t\in(-r,r)$, not necessarily its midpoint. The preceding reduction puts $r\le R$ as close as desired to $R$ and $t$ as close as desired to zero. Set
$$
 \begin{split}
 S_r(x)&=\tfrac12[K(x-r)+K(x+r)],\\
 \alpha&=\frac{K(R)-S_R(J)}{K(0)-K(J)},\\
 H_{r,t}(x)&=S_r(x)-\alpha K(x-t),\qquad
 z_{r,t}=H_{r,t}(t)=S_r(t)-\alpha K(0),\\
 H_*&=H_{R,0},\qquad z_*=H_*(0)=H_*(J).
 \end{split}                                                        \tag{7}
$$
By (5), $0<\alpha<1/A$, $\alpha\to1/A$ and $z_*\sim K(J-R)/2>0$. For all parameters in a sufficiently small fixed neighborhood, with $r\le R$,
$$
            z_{r,t}-z_*\ge c_1(R-r+t^2)                              \tag{8}
$$
for some $c_1>0$, since $-K'$ and $K''$ are bounded below by positive constants near $R$.

For a sufficiently small fixed neighborhood and all sufficiently large $M$, the function
$$
                   W_{r,t}=\min(H_{r,t},z_{r,t})
$$
has a single plateau at height $z_{r,t}$ and decreases strictly to zero on either side as one moves outward. We give details of the uniformity, needed since the plateau height can be exponentially small.

* Near zero the cusp term $-\alpha K(x-t)$ has derivative bounded away from zero with the sign of $x-t$, while $S'_r(x)$ is uniformly small. Thus $H_{r,t}$ has a strict local minimum at $t$, increasing on either side within this fixed central neighborhood.
* On the remaining part of any fixed compact interval the limiting $H_*$ as $M\to\infty$ is strictly positive. Indeed (6) at $a=b=R$ is strict for $x\ne0$ by strict log convexity. Since $z_{r,t}\to0$ jointly as $(M,r,t)\to(\infty,R,0)$, on that part $H_{r,t}>z_{r,t}$ after shrinking the neighborhood.
* Choose the fixed interval large enough that outside it $H_{r,t}$ is positive and strictly decreasing outwards. In fact for $x$ large positive it and its derivative are uniformly asymptotic to $K(x-r)/2$ and $K'(x-r)/2$ by (5), since $r$ stays bounded away from $|t|$ and zero. On the negative side replace $t$ by $-t$ and reflect. The comparison is uniform in any sufficiently small initial neighborhood and for bounded $\alpha$, so the preceding compact-interval step still applies.

Consequently for every measure $\nu\in\mathcal M_M$,
$$
 \begin{split}
 L-\alpha P_\nu(t)
 &\ge\int H_{r,t}\,d\nu
 \ge\int W_{r,t}\,d\nu
 \ge \gamma\int W_{r,t}(x)\,dx-Mz_{r,t}
 =:\mathcal B(r,t),                                                  \tag{9}
 \end{split}
$$
provided the two sample values are at most $L$. The final inequality integrates the interval discrepancy lower bound on the superlevel intervals of $W_{r,t}$. At $(R,0)$ with $\nu=\lambda$ this is equality throughout, even if other sample constraints are not imposed: $H_*=W_{R,0}$ on the support of $\lambda$, and its positive superlevel intervals below height $z_*$ have radius $s>J$ and mass $h+2\gamma(s-J)=2\gamma s-M$.

## 3. Why a small displacement or a shorter gap cannot help

We prove
$$
               \mathcal B(r,t)>\mathcal B(R,0)
               \quad\text{unless }(r,t)=(R,0)                         \tag{10}
$$
for the potentially competing heights specified in (12) below, for all large $M$. A linear tail-error estimate in $|t|$ alone would not suffice here.

Choose a fixed $0<\eta<h_0/(8\gamma)$ and put $X=J-\eta$. For $|x|\le X$, $H_*(x)\ge z_*$. This does **not** imply $H_{r,t}(x)\ge z_{r,t}$ over the same entire interval for parameters in a fixed neighborhood. To compare the integrals we therefore first localize more finely **only for potential competitors**, and use (10) in this finer range.

Indeed, by (1) as an equation defining $h$ and by (5),
$$
      0< AL-P_\lambda(0)
          =A\gamma[I(J-R)+I(J+R)]-2\gamma I(J)
          \sim A\gamma I(J-R).                                      \tag{11}
$$
Any point of height at least $P_\lambda(0)$ has $a=r+t,\ b=r-t$ and by (6)
$$
       R-r+t^2=O(I(J-R)),\qquad z_{r,t}-z_*=O(I(J-R))=o(z_*).         \tag{12}
$$
Here $R^2-ab=(R+r)(R-r)+t^2$, and the second estimate follows from Taylor expansion at $R$. Thus (10) is needed, and asserted, only under (12) with the fixed implied constant from this height test. Under (12), $H_{r,\pm t}(X)\sim K(X-r)/2\gg z_{r,t}$, where the ratio tends to infinity by (5). The plateau property now shows $W_{r,t}=z_{r,t}$ throughout $[-X,X]$.

To bound the rest of the integral, clip at the **old** height $z_*$, which is no larger than $z_{r,t}$. Define
$$
       V(r,t)=\int_X^\infty\min(H_{r,t}(x),z_*)\,dx .
$$
For the following derivative estimates use the whole small rectangle $R-\epsilon\le r\le R$, $|t|\le\epsilon$ with $\epsilon<\eta/2$ sufficiently small. On this rectangle $H_{r,t}(X)>z_*$ uniformly for large $M$ by the tail comparison, since $X-r\le J-R-\eta/2$. There is a unique crossing $Y=Y(r,t)>X$ of $z_*$ on this ray. The derivative with respect to $x$ is nonzero there. Hence
$$
 V=z_*(Y-X)+\int_Y^\infty H_{r,t}(x)\,dx,\qquad
 V_r=\int_Y^\infty \partial_r H_{r,t}(x)\,dx ,
$$
and analogously for $V_t$. Further,
$$
 V_{tt}=\int_Y^\infty\partial_{tt}H_{r,t}(x)\,dx
                     -\partial_t H_{r,t}(Y)\,Y_t,\qquad
 Y_t=-\frac{\partial_t H_{r,t}(Y)}{\partial_x H_{r,t}(Y)} .
$$
All differentiations concern smooth Gaussian tails. Uniformly on this rectangle $V_r=o(1)$ by integrating the derivative tails beyond $X$, and $V_{tt}=o(1)$: the integral is bounded by $\alpha\int_X^\infty\phi_c(x-t)\,dx$, while $|Y_t|$ is bounded by a constant times $|K'(Y-t)/K'(Y-r)|=o(1)$ by (5). Thus, adding the reflected ray,
$$
           V(r,t)+V(r,-t)-2V(R,0)\ge-o(1)(R-r+t^2).
$$
Using the true plateaus on $[-X,X]$ for competitors satisfying (12), and the smaller clipping height on its complement, gives
$$
 \mathcal B(r,t)-\mathcal B(R,0)
 \ge(2\gamma X-M)(z_{r,t}-z_*)-o(1)(R-r+t^2).
$$
Since $2\gamma X-M=h-2\gamma\eta>h_0/4$, (8) proves (10) in the required range.

## 4. Sharpness, uniqueness and the small-sample case

Any feasible height at least $P_\lambda(0)$ is now at most that value by (9)–(10), and forces $r=R,\ t=0$. If equal, the two sample constraints saturate. Moreover $\nu$ gives no mass to $0<|x|<J$ because $H_*(x)>z_*$ there. Layer-cake equality gives
$$
                       \nu([-s,s])=2\gamma s-M\qquad(s>J).
$$
Indeed equality holds almost everywhere in level, the positive levels below $z_*$ have a strictly monotone continuous radius with range $(J,\infty)$, and one passes to closed intervals by limits from above. By discrepancy on $(-J,J)$ the atom at zero has mass at least $2\gamma J-M=h$. By taking $s\downarrow J$ it has mass exactly $h$ with no atoms at $\pm J$. On the two tails the separate masses up to $s$ are each $\gamma(s-J)$: apply the lower discrepancy bound to $(-J,s]$ and $[-s,J)$ and sum, counting the atom twice. This forces $\nu=\lambda$. In particular for $L\ge C$ we have proved the claimed uniqueness and formula. Equation (11) and (5) yield (3) since $J=T+o(1/T)$.

Finally suppose $L<C$ is attainable at a fixed finite discrepancy budget $M_0$. The height bound just proved still gives
$$
                  AL-\Psi_M(L)\ge (1+o(1))A\gamma I(T-R).
$$
For the opposite estimate take a limiting set with a widest centered gap and a measure $\nu_0\in\mathcal M_{M_0}$ respecting the sampled bound there, available by the [compact-region theorem](theorem.md). Delete its mass on $[-J_0,J_0]$ with $J_0=(M-2M_0)/(2\gamma)$ and put mass $(L-\epsilon)/K(R)$ at zero, for
$$
                     \epsilon=C_0\exp(-(J_0-R)^2/(2c)).
$$
For large $M$ the discrepancy stays within $M$: the removed mass is at most $2\gamma J_0+M_0=M-M_0$, and the inserted mass is bounded. This uses the maximum, not the sum, of the two one-signed changes on any interval. At $R$ and $-R$ the retained tails contribute at most $\epsilon$ for a fixed large enough $C_0$ by uniform unit masses and (5). At $\pm J_0/2$ the entire new potential is $o(1)$. Convexity on each side therefore controls $R\le|x|\le J_0/2$. For $|x|\ge J_0/2$, the entire same-side deleted half has distance from $x$ at most $|x|$, and its mass exceeds the new atom. Thus the new potential is no greater than the old one there, so every sample constraint holds. Evaluating at zero gives $AL-\Psi_M(L)\le A\epsilon$. This and the preceding lower bound prove (4).
