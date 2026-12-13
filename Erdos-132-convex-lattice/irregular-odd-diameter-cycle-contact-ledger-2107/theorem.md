# Endpoint order and a deficit identity on an odd diameter cycle

Let the whole diameter graph of $n$ distinct planar sites consist of
one simple odd cycle of length $h=2m+1\ge7$ and isolated vertices.
There are no attached edges. Scale the three largest distinct lengths
to $D>1>d$. Write $\mu$ for multiplicity on unordered pairs, and assume
$\mu(1)>n$. Set $p=D^2-1,\ \sigma=D-1$.

This note gives necessary conditions for $\mu(d)>n$. It does not
exclude that inequality, which is possible even for a regular cycle
by [2089](../top-three-rank-obstruction-2089/theorem.md).
The geometric starting points are
[2095](../simple-odd-diameter-cycle-structure-2095/theorem.md) and
[2096 §2](../simple-odd-diameter-cycle-joint-bound-2096/theorem.md).

## 1. Indices and statements

Index the active vertices $T_i$ in **diameter traversal**, stepping
by $m+1$ in polygon order. Thus the pairs of index difference
$\pm1$ are the diameters, those of difference $\pm2$ are polygon
sides. Subscripts are modulo $h$. At a fixed index $i$ use the
names
$$
 P=T_{i-2},\quad T=T_i,\quad Q=T_{i+2},\qquad
 U=T_{i-1},\quad V=T_{i+1},\quad Z=T_{i+3}.
$$
Put $\theta_i=\angle UTV$ and $z_i=UV=2D\sin(\theta_i/2)$.
The $h$ undirected legs, of polygon offset $m-1$, are
$$
 \ell_i=T_{i-1}T_{i+2},\quad
 PV=\ell_{i-1},\quad QU=\ell_i,\quad TZ=\ell_{i+1}.
$$
Here and below pair names can denote lengths. Write $k$ for
the number of subunit legs, $k_d$ for the number at $d$.
By 2095,
$$
 D<5/4,\qquad d>2-D,\qquad
 0<\theta_i<\pi/3,\qquad \sum_i\theta_i=\pi,
$$
and
$$
 D^2-\ell_i^2=F(\theta_i,\theta_{i+1})\ge p,\qquad
 F(v,w)=8D^2\sin(v/2)\sin(w/2)\cos((v+w)/2).               \tag{1}
$$
$F$ is strictly increasing separately for these angles;
for example the derivative of the last two factors in $w$
is $\tfrac12\cos(w+v/2)>0$.

In the unit-disk intersection at the actives let $C_i$ be the
arc centered at $T_i$, and $X_i$ the junction supported by
$T_{i-1},T_{i+1}$. These are geometric positions; a selected
junction is one actually present. The arc $C_i$ runs from
$X_{i-1}$ to $X_{i+1}$ inside the mate wedge $UTV$.
Define its opposite endpoint lengths
$$
                  B_i^-=PX_{i+1},\qquad B_i^+=QX_{i-1}.
$$
Let $s_i$ be the number of singles (sites in the open arc).
Let $c_i$ be the number of mixed $d$-pairs charged to the
two slots of $C_i$: a site on the closed arc paired with $P$
or with $Q$ at distance $d$. By 2096 §2 these charges are
exhaustive and disjoint for mixed pairs involving a unit-supported
isolate, even at selected junctions, and $c_i\le2$.
Set
$$
 v_i=c_i-s_i,\qquad
 \mathcal R=\{i:v_i=2\},\quad r=|\mathcal R|,\qquad
 L=\sum_i\max(0,1-v_i).
$$
Of the unsupported sites, those without any unit contact, let
$u_b$ count those with $b$ neighbors at $d$, $b=0,1,2$.
This list is exhaustive by 2095. Let $q=\mu(1)-n\ge1$.

**Theorem.**

1. Only legs can be active-active pairs at $d$. More precisely
   if $PV=TZ=1$ then $PZ<2-D$.
2. The endpoint order satisfies
   $$
             \operatorname{sgn}(B_i^--B_i^+)
               =\operatorname{sgn}(\ell_{i-1}-\ell_i).
   $$
   If both incident legs are unit, then
   $\theta_{i-1}=\theta_{i+1}$ and the common endpoint
   length is strictly increasing in this neighboring angle
   at fixed $D$. The one-unit comparison is in §3.
3. There is the exact identity
   $$
       \mu(d)-n=r-L-(k-k_d)-2u_0-u_1-q.                    \tag{2}
   $$
   In particular if $\mu(d)>n$, then
   $$
                    r\ge L+(k-k_d)+2u_0+u_1+2.
   $$
   For every $i\in\mathcal R$ both junctions of $C_i$ are
   selected, both incident legs are unit, and both endpoint
   lengths equal $d$. There are then fixed angles
   $\lambda,\tau$ with
   $$
       (\theta_{i-1},\theta_i,\theta_{i+1})=(\lambda,\tau,\lambda)
       \quad(i\in\mathcal R).
   $$
   Under $\mu(d)>n$ they satisfy $\lambda\ge\tau$.
   Adjacent members of $\mathcal R$ force equality.
   Along any run of unit legs, the angles alternate between
   at most two values.

## 2. The next active chord is too short

By 2096 §2 the only active candidates besides legs are chords
such as $PZ$, at polygon offset $m-2$, and equality $PZ=d$
requires $PV=TZ=1$. We prove the stronger comparison in the
theorem. First every polygon side $b$ lies in
$$
                        2\sigma/\sqrt3<b<1.                  \tag{3}
$$
The upper bound holds by 2095. For the lower bound use (1)
with one adjacent spacing $b$ and the other spacing $z<1$:
$$
 p< 2bz\sqrt{1-z^2/(4D^2)}
   \le 2b\sqrt{1-1/(4D^2)}.
$$
The product in $z$ is increasing up to one. Also
$$
 (D+1)^2-\frac{16}3\left(1-\frac1{4D^2}\right)
 =\frac{(D-1)(3D^3+9D^2-4D-4)}{3D^2}>0.
$$
The cubic is positive and increasing from $D=1$, proving (3).

Now suppose $PV=TZ=1$ and put $b=PT,\ e=VZ$.
Take $T=(0,0), V=(D,0)$ with $P,Z$ on the same upper
side by polygon order. For $b$ and likewise $e$ set
$$
 r_b=(b^2-\sigma^2)/(2D),\qquad
 y_b=\sqrt{r_b(2-r_b)},\qquad s_b=\sqrt{r_b/(2-r_b)}.
$$
The circle equations give
$$
 P=(\sigma+r_b,y_b), \qquad Z=(1-r_e,y_e).
$$
Subtracting $(2-D)^2$ from $PZ^2$ gives
$2[\sigma(r_b+r_e)+r_b r_e-y_b y_e]$. Thus it is enough to prove
$$
       G(s_b,s_e)<1,\qquad
       G(s,t)=\frac{\sigma}2(s/t+t/s)+D st.
$$
Indeed divide the bracket by $y_b y_e$.
By (3) each argument lies between
$$
                 a=\frac{\sigma}{\sqrt{12D-\sigma^2}},
       \qquad b_*=\sqrt{\frac{2-D}{2+D}}.
$$
The function is separately convex on the positive rectangle,
so its maximum is at a corner. The larger equal corner gives
$G(b_*,b_*)=\sigma+D(2-D)/(2+D)<1$ as $D<2$.
At either mixed corner, substitution gives
$$
          1-G(a,b_*)^2
            =\frac{4\sigma^2(5-6\sigma^2)}
                   {(4-D^2)(12D-\sigma^2)}>0.
$$
This proves $PZ<2-D<d$, also when $h=7$.

## 3. Endpoint order and strict comparisons

Put $b=z_{i-1}=PT,\ e=z_{i+1}=QT$ and let $\omega$ be the
angular length of $C_i$ at $T$. By the strict mate wedge
$0<\omega<\pi/3$. The angle between $TP$ and $TX_{i-1}$ is
$\arccos(b/2)$ since $PX_{i-1}=1$, and moving along the
arc toward $X_{i+1}$ decreases it by $\omega$.
Thus
$$
 1-(B_i^-)^2=H_\omega(b),\quad 1-(B_i^+)^2=H_\omega(e),\qquad
 H_\omega(b)=2b\sqrt{1-b^2/4}\sin\omega-b^2(1-\cos\omega).
$$
The function is strictly increasing in $0<b\le1$:
after division by $2\sin\omega$ its derivative is
$$
       \frac{1-b^2/2}{\sqrt{1-b^2/4}}-b\tan(\omega/2)>0,
$$
as the first term decreases to $1/\sqrt3$ and the subtracted
one is smaller. By (1), $b<e$ precisely when
$\ell_{i-1}>\ell_i$, proving the sign claim.

Here is a second formula at a unit leg. If $\ell_{i-1}=PV=1$,
then
$$
              B_i^-=\Phi(\theta_{i+1},\theta_{i-1}),
$$
where, writing $\gamma=\theta_{i+1}/2$ and
$b=2D\sin(\theta_{i-1}/2)$,
$$
 \begin{aligned}
 a&=\sqrt{1-D^2\sin^2\gamma},&
 w&=D\cos\gamma-a,&
 \psi&=\arccos\frac{D^2+1-b^2}{2D},\\
 \Phi^2&=1+w^2-2w\cos(\psi+\gamma).                        \tag{4}
 \end{aligned}
$$
Indeed $w=VX_{i+1}$, $\psi=\angle TVP$, and the ray
$VX_{i+1}$ bisects $TVQ$, on the side of $VT$ away from
$VP$. Reflect for the other endpoint when $\ell_i=1$.
If the leg $\ell_{i-1}$ is subunit then $B_i^-<PV\le d$
by the junction comparison of 2095; reflect again.

At fixed $D$ the positive length in (4) increases strictly
in **each** argument, even when those two arguments are
compared separately. Use the whole product domain of angles
with corresponding spacings in $(2\sigma/\sqrt3,1)$.
There $0<\gamma<\pi/6$, $0<\psi<\pi/3$, and $w>0$.
Increase in $b$ is immediate. Also
$dw/d\gamma=Dw\sin\gamma/a$ and
$$
 \frac1{2w}\frac{\partial\Phi^2}{\partial\gamma}
   =\sin(\psi+\gamma)
       -\frac{D\sin\gamma}{a}(\cos(\psi+\gamma)-w)>0
$$
because $D(\cos\gamma-w)=a-\sigma w<a$.
In particular a two-unit arc has equal neighbors by (1) and
common endpoint length $\Phi(\theta_{i-1},\theta_{i-1})$.
At a one-unit arc with $\ell_{i-1}=1>\ell_i$, (1) gives
$\theta_{i-1}<\theta_{i+1}$. The potentially contributing
endpoint $B_i^-$ lies strictly between the two diagonal
values of $\Phi$ at those angles. The other endpoint is
strictly below $d$.

## 4. The deficit and direction of the alternating pattern

If $v_i=2$, there is no single, and the two loads must
come from opposite junctions: $PX_{i-1}=QX_{i+1}=1$.
The two remaining endpoint distances equal $d$, so both
incident legs are unit by §3. The neighboring angles agree;
their common value $\lambda$ is fixed by
$\Phi(\lambda,\lambda)=d$, and $\theta_i=\tau$ is fixed
by $F(\lambda,\tau)=p$. These comparisons at a member of
$\mathcal R$ need only $\mathcal R\ne\varnothing$.
Also (1) at any two consecutive unit legs forces the
angles two steps apart to agree, proving the alternation.

Let $j$ count all selected junctions, $s=\sum s_i$, and
$t=u_0+u_1+u_2$. By 2095,
$n=h+j+s+t,\ q=j-k-t$. Since the isolates have pairwise
distance strictly below $d$, §2 and the slot partition give
$$
 \mu(d)=k_d+\sum_i c_i+u_1+2u_2,\qquad
 \sum_i c_i=s+h+r-L.
$$
Subtracting $n$ gives precisely (2).

Finally suppose $\mu(d)>n$ and $\lambda<\tau$. For each
$i\in\mathcal R$, on $C_{i+1}$ the incident leg $\ell_i$ is
unit, and (1) on $\ell_{i+1}$ forces $\theta_{i+2}\ge\tau$
since $\theta_{i+1}=\lambda$. Therefore
$$
 B_{i+1}^-=\Phi(\theta_{i+2},\tau)
       \ge\Phi(\tau,\tau)>\Phi(\lambda,\lambda)=d.
$$
This rules out its contributing endpoint and all singles of
$C_{i+1}$: in the open arc the distance to $T_{i-1}$ is
strictly between $B_{i+1}^-$ and one. For the other load,
if $\ell_{i+1}=1$ then $B_{i+1}^+=B_{i+1}^->d$;
otherwise $B_{i+1}^+<d$. So $v_{i+1}=0$. The translation
$i\mapsto i+1$ is injective on the cyclic index set even
if two members share other neighbors. Consequently $L\ge r$,
contrary to (2). This proves $\lambda\ge\tau$; equality was
not excluded, and follows immediately when two members of
$\mathcal R$ are consecutive. $\square$

The companion [diagnostic](verify.py) checks the corner identities
over rational polynomials and finite instances of the cyclic
deficit bookkeeping. The proof is analytic.
