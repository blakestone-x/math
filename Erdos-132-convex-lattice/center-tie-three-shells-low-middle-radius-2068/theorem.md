# The center tie with a low middle radius: compressed ears

**Theorem.** Let $n\ge19$ distinct planar points have shortest distance one and second-shortest distinct distance $d$. Suppose a point $O$ of the set sees exactly three positive radii
$$
           d<e<R,\qquad R-d\le\sqrt3/2,\qquad e^2\le d^2+1 .
$$
Then at least two distinct realized lengths each occur on at most $n$ unordered pairs. This includes equality in either non-strict hypothesis and permits $d=\sqrt{2+\sqrt3}$. This is a case of [Erdős #132](https://www.erdosproblems.com/132), not a statement that the first two lengths must themselves be rare.

## 1. Setup

Put $N=n-1$, $c=\sqrt3/2$, $d_0=2\cos15^\circ=\sqrt{2+\sqrt3}$. Suppose the conclusion fails. By [2065, Corollary 2 and §4](../center-tie-three-shell-reduction-2065/theorem.md), $1.06<d\le d_0<1.932$, the diameter exceeds $R$, and the realized lengths up to $R$ are precisely $1,d,e,R$, **each** of multiplicity at least $N+2$.

The $N$ positive sites have distinct rays, in cyclic counterclockwise order. By the [skipped-apex theorem](../radial-band-shortest-triangles-2039/theorem.md), each unit chord spans one or two gaps on its minor arc. For two gaps the middle radius strictly exceeds both endpoints and is at least
$$
                   h_d=\sqrt{d^2-1/4}+c>d+.74 .
$$
The last bound follows at 1.06 by squaring with $c>.866$, then by monotonicity of $h_d-d$. Since $e-d\le\sqrt{d^2+1}-d<.40$, the middle is necessarily on radius $R$, and the endpoints on the low radii $d,e$. The unit count exceeds $N$, so a skip occurs and $R\ge h_d$.

Call a positive pair **short** if its length is at most $e$, and orient along its counterclockwise minor arc, unique since $e<2d$. Denote low sites by L and radius-$R$ sites by H.

## 2. The angular gates

The following assertions use the integer certificate in §5.

1. Every subarc of a short arc between two distinct sites has short endpoints.
2. Three successive chords joining four low sites in order cannot fit on a short arc (the sites need not be consecutive).
3. A short arc of exactly three gaps has word LHHL, LHLL or LLHL. For LHLL or LLHL, $d\ge1.42$, the LHL forms an equilateral unit triangle, and the remaining gap also has unit endpoints.

By (1), any short arc of four or more gaps has its first two three-gap windows short. The only overlap permitted in (3) is LLHLL, contradicting (2) on the four low sites. Thus there are at most $2N$ short pairs other than the three-gap ones.

## 3. Polar width of a compressed ear

Consider a short LLHL with successive sites $A,B,H,C$. By gate 3,
$$
                AB=BC=BH=CH=1.
$$
We claim that the angular width from $A$ to $C$ at $O$ is **at least $60^\circ$**. Put $x=OA,y=OB,z=OC$. The signed turn from $AB$ to $BC$ is
$$
   s=\psi_y(x)+\psi_y(z),\qquad
   \psi_y(t)=\arcsin\frac{1+y^2-t^2}{2y}.
$$
Indeed both oriented unit edges have positive component along the counterclockwise tangent at $B$; their outward radial components are $\sin\psi_y(x)$ and $-\sin\psi_y(z)$. The arguments are nonnegative since $e^2-d^2\le1$, and at most $1/y\le1/1.42<1/\sqrt2$, so $0\le s<90^\circ$. The origin lies left of directed $BC$; the intermediate ray through $H$ meets segment $BC$ at smaller radius than $R$, so $H$ lies on the right and $BH$ turns $60^\circ$ clockwise from $BC$.

Now $AC$ and $AH$ are both short by gate 1 and neither is unit (three gaps, or two skipping a low site). Hence
$$
          u=AC=2\cos(s/2),\qquad v=AH=2\cos((s-60^\circ)/2)
               \quad\text{belong to }\{d,e\}.
$$
As $v^2-u^2=2\sin(s-30^\circ)\le1$, we have $s\le60^\circ$.

**Distinct $u,v$.** Put $a=2\arccos(d/2)$, $b=2\arccos(e/2)$. Then $a+b=60^\circ,\ b<30^\circ<a,\ s\in\{a,b\}$, so $\sqrt3\le d<d_0<e\le2$. We have
$$
                  d^2+e^2-\sqrt3\,de=1
$$
by the cosine expressions. Thus a mixed low unit chord subtends exactly $30^\circ$ at the origin. Moreover
$$
           \psi_d(e)=b/2,\qquad \psi_e(d)=a/2
$$
by substitution, using $a/2+b/2=30^\circ$. Both self values $\psi_d(d),\psi_e(e)$ lie strictly between $b/2$ and $a/2$. Indeed $\psi_d(d)>15^\circ>\psi_e(e)$, and comparison of $\arcsin(1/(2t))$ with $\arccos(t/2)$ reverses at $t=d_0$ on $[\sqrt3,2]$, by squaring the sines. For $s$ to be one of the two extreme sums, both steps $AB,BC$ must therefore be mixed. Their polar widths add to $60^\circ$.

**Equal $u,v$.** Then $s=30^\circ,\ u=v=d_0$. If $e=d_0$, both low self unit chords subtend at least $30^\circ$. A mixed one does too, since
$$
           d^2+e^2-\sqrt3\,de-1=(d-e)(d-\sqrt2)\le0
$$
by $d\ge1.42$. This proves the claim in that case. If $d=d_0$, at $y=d$ the two terms of $s$ are each at most $15^\circ$, strictly less for an $e$ neighbor. Thus $x=z=d$ and both steps subtend $30^\circ$. At $y=e>d_0$, two $e$ neighbors give a sum below $30^\circ$; one or two $d$ neighbors give a sum above it. In fact $\psi_y(d)+\psi_y(y)$ is strictly increasing from $30^\circ$ on $d\le y\le e$: in radians the first term has derivative at least $1/2$ and the second has derivative $-1/(2y^2\sqrt{1-1/(4y^2)})>-1/2$. This finishes the claim.

## 4. The count

Let $m$ be the number of H sites. The unit, $d$ and $e$ counts, with $N-m$ center pairs removed, require at least
$$
                   3(N+2)-(N-m)=2N+m+6
$$
short positive pairs. Each LHHL uses a whole maximal run of two H sites and contributes at most one per such run. Each isolated H can contribute at most two three-gap arcs, LHLL and LLHL. Call it productive if both occur, so it has the neighborhood LLHLL. With $p$ productive sites, there are at most $m+p$ three-gap short arcs. Hence $p\ge6$.

Distinct productive sites are separated by at least three cyclic steps in each direction. Their LLHL arcs of three gaps therefore have disjoint gap sets, including across the seam. Each consumes at least $60^\circ$ by §3. Thus $p=6$, and the six arcs cover all gaps since each gap has positive width. Every gap is unit by gate 3, and the six distinct unit bases across their H sites give at least $N+6$ unit pairs. But the short positive-pair upper bound $2N+m+6$ leaves no slack above $N+2$ for **any** of the three short lengths, a contradiction.

## 5. Exact reproduction of the angular gates

Run python3 -IB verify.py with assertions enabled; compare [replay.txt](replay.txt). This is a proof by closed rational intervals, not a sampling of configurations. The checker uses only Python integer arithmetic.

Write $F_p(i,j)$ for the minor angle between radii $d+i,d+j$ at chord length $p$:
$$
                \sin^2(F_p/2)=\frac{p^2-(i-j)^2}{4(d+i)(d+j)}.
$$
The possible offsets are $0,e-d,R-d$. Use closed boxes $[l,h]$ for $d$ in $[1.06,1.932]$, $[a,b]$ for $e-d$ in $[0,.40]$, and $[t,w]$ for $R-d$ in $[.74,.867]$, each of width .02 with terminal boxes clipped. Discard if $a(2l+a)>1$ or $(l+w-.866)^2<l^2-1/4$, by $e^2\le d^2+1$ and $R-d\ge h_d-d$, the latter increasing in $d$. These bounds are non-strict on retained endpoints.

For each pair of offset intervals $I,J$ in $\{[0,0],[a,b],[t,w]\}$, take lower bounds $P,D,T$ for $F_1,F_d,F_R$, respectively. Minimize over the four offset corners, with substitutions $(d,p)=(h,1),(l,l),(h,l+t)$, respectively. These are valid since the angle decreases with $d$ at fixed $p$ and offsets, increases with $p$, and $F_d$ is nondecreasing in $d$ at fixed offsets by dividing numerator and denominator by $d^2$. For fixed $p,d$ the corner minimum follows by successively maximizing the cosine, proportional in each varying radius $z$ to $z+A/z$, convex if $A\ge0$ and increasing otherwise. Upper bounds $E,U$ for $F_e,F_1$ use squared half-sine at most
$$
             \frac{q^2-\operatorname{dist}(I,J)^2}{4(l+\min I)(l+\min J)}
               \quad(q=h+b,\ 1\text{ respectively}).
$$

The seven comparisons, in replay order, are as follows. All letters in subscripts now index offset intervals, and all four-site tests use all assignments of the two low radii.

* $T_{xy}+P_{yz}>E_{xz}$ for every triple. If the last site of a short arc is dropped and the remaining pair is not short, its length is at least $R$, contradicting the comparison. By reversal this proves gate 1 inductively.
* $3\min_{\rm low}P>\max_{\rm low}E$, using low-low pairs, gives gate 2.
* For a word $xyzr$ put $p=P_{xy},q=P_{yz},s=P_{zr}$. A two-gap subword $ijk$ has width at least $B_{ijk}=\max(P_{ij}+P_{jk},D_{ik})$, except for a possible unit skip LHL where replace $D_{ik}$ by $P_{ik}$. Thus the full width is at least $G=\max(B_{xyz}+s,p+B_{yzr})$. The third test is $G>E_{xr}$ for every word except the three listed in gate 3.
* For LHLL only (LLHL by reversal), $G>E_{xr}$ if the first two gaps do not give a unit skip, i.e. use $D_{xz}$.
* For LHLL with unit skip, $G>E_{xr}$ when $l<1.42$ and $p+q\le U_{xz}$; the latter is necessary for the skip. So $d\ge1.42$.
* For LHLL with unit skip, $\max(B_{xyz}+D_{zr},p+B_{yzr})>E_{xr}$, ruling out a nonunit remaining gap.
* On boxes with $h>1.42$, $\min P+\min D>2\arcsin(1/(2l))$, so both subgaps within a unit skip must also be unit. At $1.42$ one may use the box starting there.

Angles use units $10^{-4}$ radians and input lengths $10^{-5}$. As in [2065 §3](../center-tie-three-shell-reduction-2065/theorem.md), invert the increasing function $(1-\cos z)/2$ for $z=j/10^4,\ 0\le j\le26000$ by degree-16 and degree-18 even Taylor truncations, bounding below and above by alternating terms and rounding outwards in units $10^{-12}$. For a lower angle use the last upper-table value at most the target rounded down; for an upper angle use the first lower-table value at least the target rounded up. Existence and table monotonicity are checked. The [checker](verify.py) verifies 4,094 boxes; the minimum positive slacks are $590,1655,89,265,659,1348,1858$ units, respectively. $\square$
