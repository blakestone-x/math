# A selected shared seam contracts all radii: an eleven-distance obstruction

Consider $n\ge23$ distinct planar sites realizing **exactly eleven**
positive distances. Normalize the two largest to $D>1$ and one,
and call a distance rare if at most $n$ unordered pairs realize it.
Suppose the diameter graph is a forest with $h\ge3$ nontrivial
components; no two isolates of this graph are at distance one.
Assume the strict minimum regime
$$
                  m< w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Say that $U$ has a *selected shared seam* if two different
diameter mates $L,R$ of $U$ have a common unit partner $Y$ that is
a diameter-graph isolate. We count actual sites, without any
leaf suppression.

**Theorem.** Suppose there are fewer than two rare distances.

1. Every selected shared seam has $q=UY>1/26$.
2. If $h\ge5$, there are **no selected shared seams**.

Thus the presence of even one such selection suffices for two rare
distances at $h\ge5$. This does not eliminate the cases with only
ordinary selections, or all smaller $h$. It is a restriction on
eleven realized lengths, not a padding argument for smaller palettes.

## 1. Contraction and the angle scale

Take a selection $U,L,R,Y$ and put $x=LR$, $p=D^2-1$.
We have $0<x<1$. Indeed a diameter $AB$ of another component
crosses both $UL$ and $UR$ (disjoint diameters cross by
[2199 §1](../only-low-deficit-diameter-forests-2199/theorem.md)).
Thus $L,R$ are on the same side of $AB$; the four endpoints
$A,B,L,R$ are strictly convex, with opposite sides $AB,LR$.
Their two diagonals have sum strictly exceeding $D+x$ and are
both at most one.

Put $f=\sqrt{1-x^2/4}$, $H=\sqrt{D^2-x^2/4}$. In appropriate
coordinates
$$
 U=(0,0),\quad L,R=(H,\pm x/2),\quad Y=(q,0),\quad
 q=H-f,\quad p=2Hq-q^2=2fq+q^2 .
$$
The other unit intersection has pivot distance $H+f>1$ and is not
an isolate. Here $D-1<q<w$ and $D-1\ge fq>.86q$; use
$D\ge1+fq$ by squaring. Every diameter mate of $U$ lies on
the short arc between $L,R$, since it must be within one of $Y$
and those are the two boundary intersections.

**Contraction lemma.** For every $T\ne U,Y$, put $r=UT,s=YT$.
Then $s<r\le s+q$. More precisely
$$
 r^2-s^2\ge\begin{cases}
 (q/H)(r^2+Hq-q^2),& TL,TR\le1,\\
 (q/H)(r^2-q^2/2),&\text{one of }TL,TR\text{ equals }D.
 \end{cases}                                                     \tag{1}
$$
Indeed write $T=(a,b)$. Then
$2Ha=r^2+D^2-(TL^2+TR^2)/2$, and $r^2-s^2=2qa-q^2$.
These identities give (1). Both support distances cannot equal
$D$, since the intersections would be $U$ and its reflection
at distance $2H>D$. If one is $D$, then
$2xr\ge2x|b|=|TL^2-TR^2|\ge p$, so
$r/q\ge(H+f)/(2x)>\sqrt3/2$. Both lower bounds are therefore
strictly positive. In the first case we also have
$a\ge(p+r^2)/(2H)$, so $a>q$ when $r\ge q$, and
$r^2-s^2>q^2$ when $r>q$. The other inequality is triangular.
This local argument needs neither a population nor rank richness.

**Angle bound.** Take one diameter from each other component
together with $UL,UR$, and read their directions modulo $\pi$.
No other chosen direction lies in the smaller angular interval
between the latter two: a line crossing the two spokes in their
interiors has direction given by a positive multiple of one
spoke minus a positive multiple of the other, up to sign. All
$h$ other gaps are between different components. If such a gap
is $\theta$, orient the two vectors with angle $\theta$.
Their sum, of norm $2D\cos(\theta/2)$, is the sum of two
cross-component vectors, each of length at most one, by
exchanging heads. Hence
$$
             2h\arctan\sqrt p+2\arcsin(x/(2D))\le\pi.          \tag{2}
$$

For $h\ge5$, (2) gives $p\le\tan^2(\pi/10)<.106$, $q<w<.06$.
Write $R_*=1/q$. We use
$$
 R_*>19;\qquad R_*\le26\ \Longrightarrow\ x<.47;\qquad
 R_*\le20.456\ \Longrightarrow\ x<.09.                        \tag{3}
$$
Indeed $G=10\arctan\sqrt p+x/D$ is at most $\pi$ and increases
in each of $x,q$ on $0\le x\le1$, $0<q<.06$ with
$p=2qf+q^2$. At fixed $x$ its derivative in $p$ is
$5/(\sqrt p D^2)-x/(2D^3)>0$. At fixed $q$ its derivative in
$x$ is at least
$$
 1/D-\frac{5qx}{2f\sqrt p D^2}>0,
 \qquad \frac{5qx}{2f\sqrt p}
 \le\frac{5\sqrt{.06}}{2f\sqrt{2f}}<1.
$$
The [checker](verify.py) compares $G$ to $22/7$ at
$(q,x)=(1/19,0),(1/26,.47),(1/20.456,.09)$.
For explicit lower bounds it rounds $f$ and then $\sqrt p$
down on the $10^{-9}$ grid, uses the alternating arctangent sum
through the negative seventh-power term, and uses $D\le1+q$
in $x/D$. All three lower bounds exceed $22/7$.

## 2. A rank-pair capacity bound

Use **zero-based indices**
$$
            m=\lambda_0<\lambda_1<\cdots<\lambda_8=d<
            \lambda_9=1<\lambda_{10}=D.
$$
The diameter is rare by acyclicity, so every other rank is rich.
By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
successive ratios are at most two, with the first ratio at most
$\sqrt{2+\sqrt3}<1.932$.
By [2199](../only-low-deficit-diameter-forests-2199/theorem.md)
$d^2>1-p$.

We count the $n-2\ge21$ sites $T\ne U,Y$, recording
$(YT,UT)=(\lambda_j,\lambda_i)$. Necessarily $j<i$ by (1).
Each pair of radii admits at most two sites (opposite sides
of the axis $UY$ if two). Write
$$
             e_i=\min\{j:\lambda_j\ge\lambda_i-q\}.
$$
Then $e_0=0$, $e_i\le i$, the $e_i$ are nondecreasing,
$e_{10}\le9$ since $D-1<q$, and $e_i\le j<i$ for any occupied
pair. We call the number of its sites its weight, zero to two.

For a fixed integer $M=26$ or $19$, under $q\le1/M$, the
following rules upper-bound the prefix populations $P_i$ with
$UT\le\lambda_i$. Both applications have $q\le1/19$.

* **Incoming.** Add at most $2(i-e_i)$ to the preceding bound,
  starting at zero before rank 0.
* **High labels.** On any $k$ ranks all at least $.8D$, pairs
  within these ranks have total weight at most
  $\lfloor k^2/2\rfloor$. In fact each occupied difference
  $r-s$ exceeds $.39q$ by (1), since
  $r\ge.8D$, $H\le D$, and $q\le1/19$.
  When two sites realize this pair, $2|b|\le D$ by the diameter,
  so $a\ge\sqrt{r^2-D^2/4}$ and
  $$
      (r-s)/q\ge (2a-q)/(2r)
         \ge\sqrt{39}/8-1/(2\cdot.8\cdot19)>.74.
  $$
  A doubled edge in a triangle of occupied pairs must therefore
  be the long edge (the other two differences sum to at most
  $q$), and the other edges have weight one. Delete the endpoints
  of a double edge: each other vertex sent them total weight
  at most two, so at most $2+2(k-2)$ is lost. Induct, or if
  no double edge exists use $\binom k2$. To use this bound on
  an interval of high ranks $j,\ldots,i$, add the preceding
  prefix bound $P_{j-1}$ and
  $2\sum_{\ell=j}^i\max(0,j-e_\ell)$ for crossing pairs.
* **Small radii.** When $\lambda_i<.85$, all the sites in the
  prefix are on the $U$ side of $LR$, since $H>\sqrt3/2$.
  Their ordered pairs $(TL,TR)$ are distinct by circle
  intersection. Both entries are at least $D-\lambda_i$.
  Thus with at most $k$ eligible ranks we can use $k^2-2$:
  the pairs $(D,D)$ and $(1,1)$ are unavailable, being used
  on this side by $U,Y$. Always include both high ranks in
  this overestimate even if $\lambda_i<q$.

## 3. The finite word sweep

For each possible word $e$ compute upper and lower envelopes
$A_i,C_i$ for $\lambda_i/q$. Begin with $A_0=1$, since $q$
itself is a realized distance, and set
$$
 A_i=\min\{c_i A_{i-1},1+A_{e_i}\},\quad
 c_1=1.932,\quad c_i=2\ (i\ge2),
$$
omitting the second entry when $e_i=i$. The $A_i$ are at least
one. Start $C$ with eight zeroes followed by $M-1.1,M,M+.86$.
Indeed $D\le1+q$ and $d^2>1-p$ imply
$1-d<p/(1+d)<1.1q$ for $q\le1/19$.
For $i=10,\ldots,1$ raise $C_{i-1}$ to at least $C_i/2$ and,
when $e_i<i$, raise $C_{e_i}$ to at least $C_i-1$. Finally
make $C$ nondecreasing by prefix maxima. These valid (not
necessarily optimal) lower bounds also satisfy
$$
            C_i/M\le\lambda_i\le A_i/M\qquad(i\le9).
$$
For the lower bound here note that $C_{10}/M$ need **not**
bound $D$ below. But its first propagation by halving does not
raise $C_9$, and the other first propagation uses only
$\lambda_{e_{10}}\ge D-q>1-.14/M$. After that both propagations
are valid because $q\le1/M$. The high-label test therefore
applies starting at any $j\le9$ with $5C_j\ge4(M+1)$.
The small-radius test applies if $A_i<.85M$, with
$$
             k=\#\{\ell:A_\ell+A_i\ge M+.86\}.
$$
This includes the unit and diameter ranks.

First use $M=26$ and just these bounds. We enumerate every word
by appending at $i=1,\ldots,10$ each integer from $e_{i-1}$
to $\min(i,9)$ inclusive, after the initial 0. There are
41,990 such words. Discard words with
$\sum_i(i-e_i)<11$ or some $C_i>A_i$. Start each prefix with
its incoming bound and lower it by every applicable high-label
interval and small-radius bound. The [replay](replay.txt)
gives a maximum final bound 20 on the 137 words passing both
initial tests. This contradicts $n-2\ge21$, proving part 1.

For the rest let $h\ge5$. By part 1 and (3),
$19<R_*<26$ and $x<.47$. Take $M=19$. Here
$f>.97$, $H>.97$, and the following refinements are valid.

1. Put $t=e_{10}$. All ranks $t,\ldots,9$ are between
   $D-q>1-.14q$ and one, so all are high ($>.8D$), but
   no radial pair within them is occupied by the $.39q$ bound.
   In the incoming rule for $t\le i\le9$ replace $i-e_i$ by
   $\max(0,t-e_i)$.
2. In the small-radius test, if $.47 A_i<.97$, no counted
   site has $TL$ or $TR$ equal to $D$, since that would imply
   $xr\ge p/2> .97q$. Reduce $k$ by one and subtract just
   one rather than two from its square.
3. Also in the small-radius test, when $A_i\le M/4$ and
   $C_0\ge.18$, merge ranks $t,\ldots,9$ in each coordinate,
   reducing $k$ by $9-t$. These ranks were included because
   $A_i\ge1$ and $\lambda_t/q>M-.14$.
   To prove injectivity after merging, the squared spread of
   the merged ranks is at most
   $$
       1-(D-q)^2=2q(D-H)=\frac{qx^2}{2(D+H)}<.27 qx^2=:\kappa .
   $$
   If $T=(a,b)$ and $T'=(a',b')$ in this prefix have the
   same merged record, both coordinate distances squared to
   $L,R$ change by at most $\kappa$. The same holds if one
   site is $Y$, which is within radius $1/4$ and uses the
   merged unit-unit pair. Taking the difference and the
   average of the two squared contacts gives
   $$
    |b-b'|\le\kappa/x<.127q,\qquad
    (2H-a-a')|a-a'|\le\kappa+|b+b'||b-b'|.
   $$
   Since both radii are at most $1/4$,
   $|a-a'|<(.27\cdot.47^2+.5\cdot.127)q/1.44<.086q$.
   The resulting distance is below $.18q\le m$.
   Thus merging loses no injectivity, including exclusion
   of the merged unit-unit pair. The diameter-diameter pair
   remains excluded unless the diameter label is already omitted.

All numerical comparisons in the sweep use integers scaled by
$1024000$, divisible by 1000 and allowing all ten halvings.
The calculation is reproducible by

```sh
python3 -IB verify.py > actual.txt && diff -u replay.txt actual.txt
```

Of the same 41,990 words, 627 pass both initial tests. Only four
have final bound at least 21 (all have 22), shown below. The
entries at right split the population between an initial prefix
and the last $k$ high labels; each such suffix starts at
$j=11-k$ with $e_j=j$ and $5C_j\ge4(M+1)$, so there are no
crossing pairs.

| word | prefix cap | high-label count $k$ | high cap |
|---|---:|---:|---:|
| `00014566668` | 10 | 5 | 12 |
| `00134555557` | 4 | 6 | 18 |
| `00222267778` | 14 | 4 | 8 |
| `00224555557` | 4 | 6 | 18 |

## 4. Four terminal rejections

Each word has $C_1>1$, so **$m=q$**, since $q$ is realized.
We use equality, not an assumption that the minimum lies
strictly below the pivot distance.

**First word: the forward semicircle.** Here $A_2=2$,
$C_3>2$. Of the prefix cap 10, six places come from
$r\le\lambda_2\le2m$, and four from the following rank.
We show the first six can contribute at most four. No such
site has $TL$ or $TR$ equal to $D$ (use $.47\cdot2<.97$).
Then $r>s\ge m=q$, so (1) gives
$r^2-s^2>m^2$ and $a>m$. In particular $r>\sqrt2 m$,
strict even when an available label is exactly $\sqrt2 m$.

For $s=m$ the sites lie on the open forward semicircle at $Y$
(the first coordinate is larger than $m$). By minimum separation
the angles are spaced by at least $60^\circ$, so there are at
most three. For $s=\lambda_1$ only $r=\lambda_2$ is possible,
allowing two sites. If there are three of the former, two have
the same $r$ and hence directions $\pm\theta$ about the forward
ray. The third must be between them: otherwise $\theta\ge30^\circ$
and its absolute angle is at least $\theta+60^\circ\ge90^\circ$.
Thus $60^\circ\le\theta<90^\circ$. The third site has smaller
absolute angle and hence larger $r$, so
$\sqrt2m<\lambda_1=2m\cos(\theta/2)\le\sqrt3m$.
Now any site with $s=\lambda_1$, $r=\lambda_2$ would make absolute
angle $\beta<90^\circ$ with
$$
 \cos\beta=\frac{\lambda_2^2-m^2-\lambda_1^2}{2m\lambda_1}
       <\frac1{2\sqrt2}<\frac12.
$$
It is within strictly less than $30^\circ$ of one of the
$\pm\theta$ directions. Its distance squared to that $m$-neighbor
is then strictly less than
$m^2+\lambda_1^2-\sqrt3m\lambda_1\le m^2$, impossible.
This gives the promised cap four, saving two.

**Second word: five mates force equal spacing.**
The high suffix needs at least $21-4=17$ sites. Without the
diameter rank, its other five ranks contribute at most 12.
Thus $U$ has at least five diameter mates, all on the short
arc with extreme chord $x<.47$. But $C_4=9$ gives
$\lambda_4\ge9/19>.47$, so there are at most four distinct
chord lengths on this arc. Distances from one extreme strictly
increase. Thus there are exactly five mates, using every one
of the first four labels as chord lengths. Writing their angles
from the first as $0<z_1<z_2<z_3<z_4$ after the initial zero,
the three differences $z_i-z_1$, $i=2,3,4$, have to be
$z_1,z_2,z_3$ in order. Indeed all angular differences lie
in $[0,\pi)$ so correspond injectively to chord lengths.
This gives equal spacing. As $z_4<\pi/3$,
$\lambda_1/\lambda_0=2\cos(z_1/2)>2\cos(\pi/24)>1.932$,
a contradiction.

**Third and fourth words: three mates do not fit.**
On deleting the diameter rank from the count (not the set),
the bounds become $14+\lfloor3^2/2\rfloor=18$ and
$4+\lfloor5^2/2\rfloor=16$. In either case there must be
at least three actual diameter mates of $U$. Both words have
$A_9=20.456$, whence $R_*\le20.456$ and $x<.09$ by (3).
Each of the two subchords from an interior mate to the extremes
has length at least $m=q\ge1/20.456$. Its projection on the
extreme chord is at least its length times
$\sqrt{1-x^2/(4D^2)}>.99$ (the angle between the chords is at
most half the full central angle). The two projections sum to
$x$, giving $x>1.98/20.456>.09$. This is the last contradiction.
