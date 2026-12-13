# The joint fourth and fifth spectra on a regular odd diameter cycle

Take $n$ distinct planar sites whose diameter endpoints form a regular
$h$-gon, $h=2m+1\ge7$ odd, of circumradius one. Thus there are no
other diameter endpoints. Assume the second and third largest
distinct distances are both **rich**, meaning more than $n$
unordered pairs realize each. All other sites are arbitrary subject
to these conditions.

We determine the fifth spectrum at **every fixed fourth length
and count**, jointly with the first three ranks, by a finite
polynomial support test. Its breakpoints in the fifth length are
explicit, so intervals and boundary values can be read separately.
We also give a closed formula for the sharp fifth multiplicity at
each feasible $(h,n)$. There is no claim without the two richness
hypotheses or for irregular active polygons.

## 1. Data and result

Use the [fourth-spectrum theorem, 2102](../regular-odd-diameter-cycle-fourth-spectrum-2102/theorem.md).
In its notation put
$$
 \alpha=\pi/h,\quad c=\cos\alpha,\quad C=\cos3\alpha,\quad
 x=\cos2\alpha,\quad f(y)=1+y^2+2cy ,
$$
$$
 D^2=2+2c,\quad L^2=2+2C,\quad f(r)=L^2,\quad
 B^2=1+r^2+2Cr,\quad f(q)=B^2,\quad M=Dr,\quad
 J^2=1+q^2+2Cq .
$$
Lengths and radii are positive, so $D>L>B>M>J>1$; in
particular $M,J$ denote lengths, not their squares.
The parameters, all integral, are exactly
$$
 n=2h+t,\quad 1\le t<h,\qquad
 (h+t)/2<j\le h,\quad i=h+t-j,\qquad 0\le w\le t-1 .
$$
The first three lengths and multiplicities are
$$
             (D,h),\qquad (L,h+2j),\qquad (B,2(h+t)-w).
$$

**Theorem 1.** For each such tuple a fourth length $e$ with
multiplicity $a>0$ and fifth length $v$ with multiplicity $b>0$
are attainable together exactly when
$$
          J\le v<e<B,\qquad M\in\{e,v\}\ \text{or}\ M<v,        \tag{1}
$$
and the coefficient of $X^aY^b$ in (5) below is positive.
All sets in this regime have a fifth length. For given fourth
data one retains precisely the $v,b$ passing this test.

**Theorem 2.** At fixed feasible $(h,n)$, without fixing the
second or third counts beyond richness, the maximum fifth
multiplicity is
$$
 \boxed{ h+t-1-
     \mathbf 1_{\{\,t\ {\rm odd}\ \text{and}\ (h\ge9\ \text{or}\ t=1)\,\}} .}   \tag{2}
$$

## 2. A local table

For $1<s\le B$ define
$$
 T(s)=\sqrt{s^2-2(s-1)(1-x)}.
$$
For $0\le\epsilon\le\alpha$ let $y>0$ solve
$1+y^2+2y\cos\epsilon=s^2$, and put
$$
 E_s(\epsilon)^2=1+y^2+2y\cos(2\alpha-\epsilon),\qquad
 F_s(\epsilon)^2=1+y^2+2y\cos(2\alpha+\epsilon).
$$
When $T(B)<e<B$ define $V(e)=F_B(\epsilon)$ at the unique
$\epsilon\in(0,\alpha)$ with $E_B(\epsilon)=e$.

Write $X$ for one contact at $e$, $Y$ for one at $v$. Introduce
the following one-variable polynomial, with zero meaning no
allowed choice:
$$
 U_s=
 \begin{cases}
 0&v<T(s),\\
 Y^2&v=T(s),\\
 1+Y&v>T(s).
 \end{cases}                                                  \tag{3}
$$
Define the polynomials
$$
 \begin{split}
 \mathcal F &= 1+Y+Y^2+X^2+XU_e,\\
 \mathcal S &= U_B+
  \begin{cases}
    0&e<T(B),\\
    X^2&e=T(B),\\
    0&e>T(B),\ v<V(e),\\
    XY&e>T(B),\ v=V(e),\\
    X&e>T(B),\ v>V(e).
  \end{cases}                                                  \tag{4}
 \end{split}
$$
Here $\mathcal F$ represents a free inner site (outer maximum
strictly below $B$); $\mathcal S$ is a single (one outer
contact at $B$). A double has two outer contacts at $B$.

Set $g_j=j-1+\mathbf 1_{\{j=h\}}$ and let $Z=X$ if $e=M$,
$Z=Y$ if $v=M$, $Z=1$ otherwise. The test polynomial is
$$
 \boxed{\displaystyle
  \left(\sum_{\ell=2j-h}^{g_j} Z^\ell\right)
  \sum_{k=0}^{\lfloor w/2\rfloor}
      Y^{\,2(i-w+k)\mathbf 1_{\{v=J\}}}
      \mathcal S^{w-2k}\mathcal F^k .}                         \tag{5}
$$
Zeroth powers, including $0^0$ here, are one. Only support is
intended; the coefficients do not count point sets. For fixed
$e$, split (1) at $J,M,T(e),T(B)$ and, when defined, $V(e)$,
keeping $e$ as an excluded endpoint. On each open piece the
test is constant; test each included endpoint separately.

## 3. Why the contact table is exact

As established in [2099](../regular-odd-diameter-cycle-fourth-rank-2099/theorem.md)
and 2102 there are $j$ selected middle sites in the aligned
radius-$r$ polygon, and $i$ inner sites in
$K_B=\bigcap_{P\in A}\overline B(P,B)$, where $A$ is the
outer polygon. If there are $k$ free sites, the deficit $w$
forces $w-2k$ singles and $i-w+k$ doubles. Conversely each
$k$ in (5) gives admissible populations, and $i>w$ guarantees
a double. The doubles are aligned at radius $q$; each supplies
two outer contacts at $J$ and no others in $[J,B)$.

No pair between inner sites or between inner and middle sites
can reach $J$. To see the second assertion, for an inner point $Q$
of radius $y\le q$ and any $P\in A$, the corresponding middle
position $rP$ satisfies
$$
 \begin{aligned}
 |rP-Q|^2&=r|P-Q|^2+r^2-r+(1-r)y^2\\
          &\le rB^2+r^2-r+(1-r)q^2=r^2+q^2+2crq<J^2,
 \end{aligned}
$$
where the last difference is $(1-r^2)(1-q)$. Also
$\operatorname{diam}(K_B)=Dq$ by 2099 §1, strictly smaller
than the last mixed bound in length since $q<r$.
By [2098](../third-ring-fourth-and-fifth-ranks-2098/theorem.md)
the outer-outer and outer-middle residuals and the remaining
middle chord classes are strictly below $J$, except for the
middle diameter $M$. The latter occurs with any prescribed
count $\ell$ in $[2j-h,g_j]$, by choosing the runs of selected
vertices along the diameter cycle as in 2102. Thus $M,J$ are
both present. This proves (1), gives the first factor in (5)
and the double term, and reduces all other choices to individual
outer contacts.

On the boundary of $K_s$ for $1<s\le B$ use the error
$\epsilon$ of the nearest outer vertex to the antipodal direction
of a boundary point. This gives the radius $y$ in §2. At
$\epsilon=\alpha$ there are two contacts at $s$ and the
remaining lengths are at most $\sqrt{1+y^2+2Cy}$, strictly
below $J$ when $s<B$. For $\epsilon<\alpha$ there is one
contact at $s$; the next two lengths, with ties, are
$E_s(\epsilon),F_s(\epsilon)$. All subsequent lengths are
strictly below $J$: the angular errors are at least
$4\alpha-\epsilon>3\alpha$, and $y\le q$, $C>0$.
The two functions start at $T(s)$; $E_s$ increases strictly
to $s$ and $F_s$ decreases strictly to the residual at the
junction. For example, on the supporting circle of radius $s$
at the nearest vertex $P$, the direction from $P$ to the
boundary point moves strictly away from $PO$ toward one
side as $\epsilon$ increases: its deviation is
$\arctan(y\sin\epsilon/(1+y\cos\epsilon))$, strictly increasing
since $y$ increases and $0\le\epsilon\le\alpha<\pi/2$.
This deviation stays below $\alpha$. The two neighboring outer
vertices make angles $\pi/2-\alpha>\alpha$ with $PO$ on
opposite sides; one distance therefore increases and the
other decreases strictly. This also proves the unique inverse
in the definition of $V(e)$.

All contacts in $(v,B)$ must be at $e$. For one boundary
contact at $s=e$ or $B$, the choices with $E_s\le v$ give
exactly (3) as the contribution of the **remaining**
contacts: equality $v=T(s)$ forces error zero, giving two
next contacts at $v$; for $v>T(s)$ use error zero or the
unique error with $E_s=v$.

For a single at $B$ there is the further option $E_B=e$.
At $e=T(B)$ it gives two contacts at $e$, and otherwise
requires $e>T(B)$, with remaining length $V(e)$ that must
be at most $v$. This is precisely $\mathcal S$.
For a free site the outer maximum is either at most $v$
or equal to $e$. The first possibility realizes $1,Y,Y^2$
via sites near the center, single contacts on $K_v$, or its
junctions respectively. The second realizes $X^2$ at a
junction of $K_e$ or $XU_e$ at a nonjunction position.
These give $\mathcal F$ and exhaust the possibilities.

These choices combine freely. Every required position type
has at least $h$ copies under rotation or, for sites near
the center, an open set of choices. Fewer than $h$ inner
positions in total are requested. Distinct positions can
therefore be chosen in succession, regardless of the middle
subset, and the strict inner-pair and mixed bounds above
prevent any new length at least $J$ from such interactions.
The conditions $a,b>0$ ensure the two proposed labels really
occur. This proves both directions of Theorem 1.

## 4. The sharp fifth count

If $v\ne M$, then the only pairs at $v$ are outer-inner
contacts, at most
$$
  2i\le 2\lfloor(h+t-1)/2\rfloor
                =h+t-1-\mathbf 1_{\{t\ {\rm odd}\}} .         \tag{6}
$$
If $v=M$, then $e>M$. A double does not contribute at $M$;
a single contributes at most one, by (7) of 2102 and the
strict alternatives $T(B)<M$ for $h\ge9$ and $T(B)>M$
for $h=7$. Free sites contribute at most two each. This gives
$b\le j+w\le h+t-1$.
When $h\ge9$ this last bound loses at least one: an inner
site must supply $e$, and such a single has its next distance
$F_B\le T(B)<M$, while a free site supplying $e$ cannot
supply two at $M$ since $T(e)<T(B)<M$. Here $T$ increases
strictly for $s>1$ by its formula. Also $t=1$ implies $w=0$,
so $e>M$ is then impossible at any order. This proves (2)
as an upper bound.

To attain (6), choose the smallest allowed $j$, namely
$\lfloor(h+t)/2\rfloor+1$, and all $i$ inner sites doubles.
Then $w=0$, $e=M$, $v=J$, and $b=2i$, as required.
This leaves only $h=7$ and odd $t>1$. In that case
$F_B(0)=T(B)>M>J=F_B(\alpha)$, so an interior error gives
$F_B=M$ and $E_B=e>T(B)$. Choose all $h$ middle sites, one
double and $t-1$ singles at this error, so $w=t-1$. The fourth
count is $t-1>0$, and the fifth length is $M$ with exactly
$h+t-1$ pairs. This proves Theorem 2. $\square$

The [diagnostic](verify.py) checks local endpoint choices,
finite parameter spectra and peak comparisons. The conclusions
for all orders and real lengths use the analytic proof.
