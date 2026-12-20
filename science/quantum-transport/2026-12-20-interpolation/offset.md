# Exact loss of uniqueness at a finite offset

[The positive-node bound](cost.md) gives uniqueness at small offsets. For one target and $q_1=1$ there is a sharp transition at a finite offset. This is a statement about the auxiliary moment equations. Different rules here specify different designs.

Use equation (1) of [the interpolation proof](compact.md) with $m=1$ and any scale $s>0$, center $t_1$ and
$$
           b=1+2\sigma_1/5>0,\qquad C=\cosh(a/s).
$$
Let $d_*>0$ solve $d_*\coth d_*=1+b$, and put
$$
             C_*=\frac{\cosh d_* - d_*/\sinh d_*}{b}.
$$
Then $C_*>1$. The minimum positive node count is two for every $a\ge0$. Up to ordering, the number of positive two-node rules is exactly
$$
                \begin{cases}
                1,& C\le C_*,\\
                3,& C>C_* .
                \end{cases}
$$
The symmetric rule always exists. Its moment Jacobian in the weights and positions is singular precisely at equality. The two extra rules are mirror images with nonsingular Jacobians.

## Reduction to a scalar map

With $\zeta=(z-t_1)/s$ one has
$$
 X(z)=\frac{\sinh(a/s)}{2a(\cosh \zeta+C)},\qquad
 \frac{sY(z)}{X(z)}=\phi(\zeta)=\frac{\sinh \zeta}{\cosh\zeta+C},
$$
with the first expression continued at zero offset. Absorb $X/5$ into the weights. This invertible change and an invertible recombination of the equations prescribe a probability measure with
$$
     \mathbb E\zeta=\mathbb E\phi(\zeta)=0,\qquad
     \mathbb E[\zeta\phi(\zeta)]=b>0 .
$$
This excludes a single point and forces a two-node rule to have nodes $-x,y$ with $x,y>0$. The probabilities must be $y/(x+y),x/(x+y)$. The two remaining equations are equivalent to $y\phi(x)=x\phi(y)=b$, hence to
$$
 y=R(x),\qquad x=R(y),\qquad R(z)=b/\phi(z).
$$
All eliminations preserve regularity. Indeed the weight equations have determinant $x+y$ up to sign. The remaining residuals are invertible combinations of $y\phi(x)-b,x\phi(y)-b$, and division by the positive $\phi(x),\phi(y)$ is harmless at a root.

The strictly decreasing map $R$ has a unique positive fixed point $d$, giving the symmetric rule. As $C$ increases, $d$ increases strictly. One has
$$
 C=d\sinh d/b-\cosh d,\qquad R'(d)=b-d\coth d.
$$
Equivalently $d\phi(d)=b$ with the left side strictly increasing in $d$ and decreasing in $C$. The reduced Jacobian is singular precisely when $R'(d)^2=1$, thus when $d=d_*$. Substitution gives $C_*$ above. It exceeds one because
$$
 b(C_*-1)=(1+\cosh d_*)(1-d_*/\sinh d_*)>0 .
$$

## Exactly one asymmetric pair above threshold

Take $x<y$, write $u=(x+y)/2$, $v=(y-x)/2$ and put $G(z)=z\coth z$, extended by $G(0)=1$. Equating the two expressions for $C$ from the scalar map gives
$$
       G(u)-G(v)=b,\qquad
       b C(v)=v\frac{\cosh u}{\sinh v}-u\frac{\cosh v}{\sinh u}.    \tag{1}
$$
For the first identity subtract $y\sinh x-b\cosh x$ and $x\sinh y-b\cosh y$ and use the addition formulas. For the second take their mean and substitute the first identity. These steps are reversible for $u>v>0$. Since $G$ is strictly increasing and unbounded with positive derivative for $z>0$, each $v>0$ gives a unique smooth $u(v)>v$ with $u'(v)>0$. As $v\to0$ we have $u\to d_*$ and $C(v)\to C_*$. As $v\to\infty$, $u-v\to b$ and $bC(v)/v\to2\sinh b>0$.

We prove $C'(v)$ never vanishes. At the corresponding solution put $U=u/\sinh^2u$ and $V=v/\sinh^2v$. Using (1) and the addition formulas,
$$
 -R'(x)=y\coth x-b=\frac {V+U}{\coth v-\coth u},\qquad
 -R'(y)=x\coth y-b=\frac {V-U}{\coth v+\coth u}.
$$
The product is strictly less than one. In fact
$$
  V^2-U^2< \frac1{\sinh^2 v}-\frac1{\sinh^2 u}.
$$
This follows from strict decrease of
$$
           \frac{\sinh^2z-z^2}{\sinh^4z}
$$
on $z>0$. By differentiation its derivative is negative precisely when $\sinh^2z+z\tanh z>2z^2$. This holds since $\sinh^2z>z^2+z^4/3$ and $\tanh z>z-z^3/3$, the latter by differentiating and using $0<\tanh z<z$.

Thus every asymmetric solution is regular in $x,y$. If $C'(v)=0$, differentiation of the two scalar equations would force both $x'$ and $y'$ to vanish, in contradiction with $y'-x'=2$. Consequently $C(v)$ is strictly increasing by its endpoint limits. Its range is $(C_*,\infty)$ and each value occurs once with $x<y$. Reflection supplies the other asymmetric solution. This proves all claims.

## Exact product law for separated targets

Fix $m,s,a$ and individual $b_j=1+2\sigma_j/5>0$, keeping every $q_j=1$. Suppose $C=\cosh(a/s)$ differs from all $C_*(b_j)$ and let $k$ count the indices where $C>C_*(b_j)$. For all sufficiently large minimum spacings between consecutive ordered centers $t_j$, the minimum positive node count in the simultaneous moment equations is $2m$, and there are **exactly $3^k$ positive rules** with that count, up to ordering. Every such rule has an invertible weight and position derivative and an invertible weight derivative on just the $X_j,zX_j$ rows.

We give both the compactness and existence arguments, since local continuation alone would give only a lower bound on the number of rules. Write $T_j=t_j/s$, $Z_l=z_l/s$, $\xi_{jl}=Z_l-T_j$, and $X_j(z_l)=A(\xi_{jl})$ with $A(x)=c/(\cosh x+C)$ for a fixed $c>0$. At each $j$ the above probability formulation applies with masses
$$
          p_{jl}=w_l A(\xi_{jl})/5 .
$$
For $m=1$ the result follows from the single-center argument. Take $m\ge2$ and let the minimum scaled spacing be $3R\to\infty$. Consider any sequence of solutions on at most $2m$ nodes. Each $j$ has a node in its local region $|\xi_{jl}|<R$, since the total probability outside is at most $b_j/(R\phi(R))$ by the positive last moment. Uniformly in $j$ the absolute first moments are bounded, by splitting at $|\xi|=1$.

If there is only one node in a local region, its probability tends to one. The zero $\phi$ moment forces its displacement to tend to zero. The two exterior absolute first moments, on $\xi\ge R$ and $\xi\le -R$ separately, must then both tend to $b_j/2$. Indeed their difference tends to zero by the zero mean and their sum tends to $b_j$ since $|\phi|\to1$ uniformly there. Subsequences with fixed counts in the local regions suffice throughout.

The right exterior contribution must include a node in the immediate gap
$$
             [T_j+R,T_{j+1}-R)
$$
or, at the last center, to its right beyond the local region. To see this, put $D=T_{j+1}-T_j\ge3R$. At all nodes with $y=Z_l-T_{j+1}\ge-R$ we have
$$
 \frac{p_{jl}}{p_{j+1,l}}=\frac{A(y+D)}{A(y)}
                  \le C_0 e^{-D+2R}.
$$
Their total contribution to the right absolute moment is at most $C_0 e^{-D+2R}(D+O(1))=o(1)$, using the adjacent probability's bounded absolute first moment. The left gap is likewise necessary, with the corresponding reversed half-open interval.

If $r$ local regions have a single node, at least $2m-r$ nodes are local. The $r$ required right gaps are distinct and disjoint from all local regions. When $r>0$, the left gap required by the first single-node region is another such region, so the total exceeds $2m$. Thus there are exactly two nodes in each local region and none elsewhere.

Every other region's contributions to the four moments at $j$ now vanish by the gap estimates on both sides. The two local displacements must stay bounded. Otherwise along a subsequence at most one stays bounded, with the other probability tending to zero by the last moment bound. At least one must stay bounded by normalization. The bounded displacement then tends to zero by the $\phi$ moment. The escaping node's absolute first moment tends to zero by the zero mean, contradicting $b_j>0$. The local weights are consequently bounded since $A$ is positive on compact sets. Passing to a subsequence in all local coordinates gives a positive two-node solution for every center. A collision or vanishing weight would leave one effective node, already excluded.

Conversely place any of the products of these isolated solutions at the respective centers. Use local displacements and original weights as variables and the four recentered moments per target as residuals. On bounded neighborhoods of each product they converge in $C^1$ to the decoupled residuals as $R\to\infty$, since all cross terms and first derivatives decay exponentially times at most a linear factor in the separation. The limiting derivative is block diagonal and invertible. A fixed-inverse contraction on sufficiently small disjoint closed balls yields exactly one solution near each product for sufficiently large spacings. Compactness as proved above excludes every other solution. The full derivative stays invertible. So does the restricted weight derivative, since each limiting two-by-two block on the mass and first moment rows has determinant proportional to the positive product of the two $A$ values and the nonzero local node spacing.

This exact count concerns positive rules for the auxiliary system. It gives no upper bound on the number of physical devices or equilibria. The distinct branches persist under sufficiently small changes of the interpolation parameters at fixed separated centers by their nonsingular derivatives.
