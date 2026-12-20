# When a single passband stops being optimal

## 1. A criterion at every temperature ratio

Use the [minimum-voltage design problem](../2026-12-20-optimal-bias/frontier.md), with a fixed one-channel direct transmission, freely optimized lead potentials and $r=T_C/T_H$. The required normalized voltage $W$ applies at global maximum power. Let $w_d$ be the step optimum and $w_0(r)$ the single-line optimum.

**Theorem.** For every $0<r<1$ the normalized voltage $w(\ell,r)$ at maximum power of a full interval of width $\ell$ is strictly decreasing in $\ell$, with strictly negative derivative, from $w_0(r)$ to $w_d$.

Thus each $w_d<W<w_0(r)$ selects exactly one interval width whose maximizing voltage is $W$. Orient the voltage positively and, at this optimum, let $p_i,q_i$ denote the hot and cold Fermi occupations at the lower and upper endpoints $i=1,2$. They satisfy $p_1-q_1=p_2-q_2=\eta$. There is a sharp test for the power frontier at this target.

* If $\eta(1+p_1+p_2)\ge2p_1p_2$, the selected interval gives the largest possible power among all measurable filters $0\le f\le1$ reaching their global maximum at $w\ge W$. It is unique up to translation, simultaneous reflection and null sets.
* If $\eta(1+p_1+p_2)<2p_1p_2$, there is a two-interval filter with larger power than **every** single interval meeting the voltage requirement. It has a unique global maximum at exactly $W$ in magnitude.

The first case holds everywhere below and at the [temperature threshold](../2026-12-20-optimal-bias/voltage.md) by the [finite frontier proof](../2026-12-20-optimal-bias/frontier.md). For every higher temperature ratio the first case still holds near $w_d$, while the second holds near $w_0$. Thus the same temperature threshold marks the failure of single-interval optimality even for targets strictly **below** the narrow-line benchmark. The criterion only needs the optimizer within one interval, obtainable from the two scalar endpoint equations. It does not give the exact best unrestricted power in the second case.


## 2. A derivative at optimal interval placement

Use $V=(1-r)w$, $x=E-h$, $y=(x-V)/r$, $g(x)=F(x)(1-F(x))$, and $\phi=F(x)-F(y)$. At given positive $w,\ell$ maximize $I=\int_{x_1}^{x_2}\phi\,dx$ over the placement of an interval of length $\ell$. The optimum has $w<x_1<x_2$ with $\phi(x_1)=\phi(x_2)=\eta$. On $x>w$ the density is positive and strictly log concave. Consequently $\phi'(x_1)>0>\phi'(x_2)$, so the placement is smooth by the implicit function theorem.

Write $G=\int_{x_1}^{x_2}g(x)\,dx=p_1-p_2$. At optimal placement $\int g(y)\,dx=rG$, by integrating $\phi'$. For the resulting functions of $w,\ell$ we have
$$
    I_w=-(1-r)G,\qquad I_\ell=\eta,\qquad
    \partial_w(VI)=(1-r)(I-VG).
$$
The placement term cancels in the first derivative by the equal endpoint values. Each endpoint moves outward as $\ell$ increases at fixed $w$, by differentiating the endpoint equality and $x_2-x_1=\ell$. In particular $G_\ell>0$.

Use $C,D$ of Section 3 of the finite frontier proof. Their endpoint identities $Cg(x_i)-Dg(y_i)=\eta$ give
$$
           I_\ell=(C-rD)G_\ell ,
$$
by multiplying by the respective outward speeds and summing. The key strict inequality is
$$
                     I/G>C-rD\qquad (p_1<1/4).                      \tag{1}
$$
We prove it next. At a maximizing voltage $I/G=V$, so (1) implies $\partial_\ell\partial_w(VI)<0$ whenever $w\ge\log 3$.


## 3. A moment inequality on the occupation intervals

Put $p_i=p\pm a,\ q_i=q\pm a$, so $0<a<q<p$, $p+a<1/4$ and $a<1/8$. Set $v=a^2$ and
$$
      N=1-p-q+2pq-2v,\qquad C=\frac{1-2q}{N},\qquad D=\frac{1-2p}{N}.
$$
For $j=p,q$ define
$$
 B(j)=\frac{\operatorname{atanh}(a/(1-j))}{a},\qquad
 T(j)=\frac{\operatorname{atanh}(a/j)}a+B(j).
$$
Direct integration gives $r=T(p)/T(q)$ and $I/G=B(p)-rB(q)$. Thus (1) is equivalent to
$$
       \Delta(q,p)>\Delta(p,q),\qquad
       \Delta(j,k)=jk-\frac{NB(j)-(1-2k)}{T(j)}
$$
for $(j,k)=(p,q),(q,p)$.

Take $u$ uniform on $[0,a]$, let $z=u^2$, and denote $d_j=j(1-j)$. Use the positive weight
$$
 K_j(z)=\frac{j}{j^2-z}+\frac{1-j}{(1-j)^2-z}
       =\frac{d_j-z}{(j^2-z)((1-j)^2-z)} .
$$
Its mean is $T(j)$. Write $\mathbb E_j$ for expectation after reweighting by $K_j/T(j)$. Then
$$
 \begin{aligned}
 \Delta(j,k)&=\mathbb E_j F_{j,k}(z),\\
 F_{j,k}(z)&=\frac{kz(1-2d_j-2z)+[2v(1-j)-z]\,(j^2-z)}{d_j-z}.
 \end{aligned}                                                       \tag{2}
$$
To check (2), multiply the rational expression by $K_j$ to obtain $jkK_j-N(1-j)/((1-j)^2-z)+1-2k$.


We compare the two expectations in stages. First, $K_q/K_p$ increases in $z$. Indeed for $q\le j\le p$,
$$
 \partial_j\partial_z\log K_j
   =\frac{1-2j}{(d_j-z)^2}
          -\frac{2j}{(j^2-z)^2}
          +\frac{2(1-j)}{((1-j)^2-z)^2}<0 .
$$
After multiplication by $(j^2-z)^2$ the two positive terms sum to at most $[j/(1-j)]^2+2j^4/(1-j)^3<2j$ since $j<1/4$. Also $F_{q,p}$ increases in $z$. Its derivative multiplied by $(d_q-z)^2$ equals
$$
 d_q[p(1-2d_q)-q^2-2v(1-2q)]+(1-2p)(2d_q z-z^2).
$$
The bracket is at least $(1-2q)(d_q-2v)>0$. The covariance of increasing functions is nonnegative, by averaging paired differences. Applying this with weight $K_p$ gives
$$
            \mathbb E_q F_{q,p}\ge\mathbb E_p F_{q,p}.
$$

Second, pointwise for $0<z\le v$,
$$
         F_{q,p}-F_{p,q}>(p-q)(6z-2v).                              \tag{3}
$$
To verify this write $s=p+q<1/2$ and $b=pq$. Expansion gives
$$
  \frac{F_{q,p}-F_{p,q}}{p-q}-(6z-2v)
    =\frac{z[R+Sz-4z^2]}{(d_p-z)(d_q-z)}
$$
with
$$
 \begin{aligned}
 R&=s-s^2-6b+8bs-8b^2-2v(1-s+2b),\\
 S&=2s-4s^2+12b+4v .
 \end{aligned}
$$


Here $S\ge4v$. The part $-6b+8bs-8b^2$ decreases in $b$, so $b\le s^2/4$ gives
$$
       R\ge s(1-s)^2(1-s/2)-2v>0,
$$
using $2v=2a^2< s/8$. This proves (3). Since $K_p$ increases in $z$, another application of the covariance inequality gives $\mathbb E_p z\ge v/3$. Hence
$$
 \Delta(q,p)-\Delta(p,q)
   \ge\mathbb E_p(F_{q,p}-F_{p,q})>0 ,
$$
as required.

## 4. Strict width monotonicity

At each fixed $\ell$ the joint optimum of interval placement and voltage is nondegenerate. To see this, on any compact neighborhood of the optimum in $x_1>w>0$, the negative Hessian of $\log(sw\phi)$ in the integrand variables $(x,w)$ has a uniformly positive lower bound for $x_1\le x\le x_1+\ell$, where $s=1-r$. This follows from the two independent log-cosh terms in the [interval proof](../2026-12-20-optimal-bias/frontier.md). Multiplying the integrand by $\exp(\delta w^2)$ with small $\delta>0$ therefore preserves log concavity locally throughout the integration range. The same quantile argument in that proof shows that $\exp(\delta w^2)VI$ stays log concave in $w$ locally after optimizing the placement. Indeed the interpolated intervals are admissible, and the optimal placements vary continuously. Thus the optimized power has strictly negative second derivative at its maximizing $w$. The second placement derivative at fixed $w$ is also strictly negative by the endpoint slopes. This gives negative definiteness by the Schur complement.

Consequently $w(\ell,r)$ is differentiable, and the mixed derivative in Section 2 shows its width derivative is strictly negative whenever $w\ge\log 3$. As $\ell\to\infty$ it tends to $w_d>\log 3$ by the interval argument in the finite frontier proof. It cannot be at or below $\log 3$ anywhere, since a later upward crossing would be required. Thus it decreases strictly everywhere. The small-width limit is $w_0$.


## 5. The exact test

At the selected width write $V=(1-r)W$, $k=C-rD<V$ by (1), and
$$
       B_w(x)=Cg(x)-Dg(y)-\phi,\qquad y=(x-(1-r)w)/r .
$$
The constants $C,D$ refer throughout to the selected interval at $W$. At a stationary point with voltage parameter $w$ and transmission $f$,
$$
              \int B_w f\,dE=(k-V_w)\frac{P}{V_w^2},
                     \qquad V_w=(1-r)w .                            \tag{4}
$$
This is the pair of stationary identities in the threshold proof. For fixed $x$ the density $B_w$ increases strictly with $w$ since $D<1$.

If the first inequality of the theorem holds, $C\ge1$ and the sign argument in Section 3 of the finite frontier proof applies. The integral at $W$ is minimized uniquely by the selected interval. By (4), writing $P_0$ for its power, every positive stationary point with $w\ge W$ satisfies
$$
                   P\le P_0\,\frac{V_w^2}{V_w-k}\frac{V-k}{V^2}.
$$
Here $k\ge1-r$. Also $w<2$ by Section 6 of the threshold proof. Thus $V\le V_w<2k$, and $z^2/(z-k)$ decreases strictly in this range. This proves the claim, even against all such stationary points.

If the second inequality holds, $C<1$ and $B_W(x)/g(x)\to C-1<0$ as $x\to+\infty$. Fix a sufficiently distant energy above the band where $B_W<0$. Add a full interval there of small width $\delta>0$. Adjust both original endpoints so the initial pair of potentials stays stationary. This is possible by the implicit function theorem applied to the two zero integrals of
$$
                     \phi-Vg(x),\qquad g(y)-r g(x).
$$
Indeed at each endpoint the first density plus $D$ times the second equals $(k-V)g(x)$. Since $k<V$ and $g(y)/g(x)$ decreases strictly for $x>W$, the two endpoint columns are independent. Integrals in the width parameter are smooth at zero by allowing signed integrals.


The first variation of $\int B_W f\,dE$ is strictly negative since the adjusted endpoints give no boundary term. By (4), power increases strictly. The stationary point is the unique global maximum for sufficiently small $\delta$. Indeed the original interval has just the two reflected maxima and both are nondegenerate. Uniform $C^2$ convergence on compact sets and the uniform bound on escaping controls for bounded spectral support in Section 4 of the threshold proof leave only these two neighborhoods. The first variation of optimized power in each is its partial variation at the original controls by stationarity. Endpoint adjustments give the same contribution in both neighborhoods, since reflection exchanges the two equal positive endpoint densities. The distant added interval contributes positively at the positive-voltage setting and negatively at the reflected one. Hence the specified stationary setting wins strictly. By Section 4 and strict increase of optimal interval power with width, the original interval already beat every other width qualifying for $W$. This proves the strict improvement.

Finally, for $\ell\to0$ the selected coefficient $C$ tends to $c=2b/(1+ab)$ of the threshold proof by the endpoint formula. This limit is strictly below one for $r>r_c$. For $\ell\to\infty$, $x_1$ remains bounded because the step power limit is positive. Then $x_2\to\infty$ and $\eta/p_2\to1$ by the faster cold tail. Since $p_1<1/4$, this implies $\eta(1+p_1+p_2)>2p_1p_2$ eventually. These two limits prove the endpoint claims.
