# Partial planar motions with rational cosine

For a finite set $P$ of at least two distinct sites in the plane
let $\Lambda(P)$ be its set of distinct positive **squared**
distances, $d=|\Lambda(P)|$, and
$$
          r=d-\dim_{\mathbb Q}\langle\Lambda(P)\rangle_{\mathbb Q}.
$$
For an orientation-preserving Euclidean isometry $g$ write
$$
 X_g=P\cap g^{-1}P,\qquad q_g=2\cos\theta ,
$$
where $\theta$ is the angle of the linear part. We count **all**
matches, including a fixed center if present. We exclude the
identity but allow nonzero translations.

**2979. Theorem.** Uniformly for $q_g\in\mathbb Q$,
$$
 |X_g|\le 2(5r+1)^2+1,\qquad
 |X_g|=O\big((r+1)\log(2+r)\big).                                  \tag{1}
$$
There is a sharper joint estimate. For each prime $p$, let
$\mathcal G_p$ consist of the motions with rational $q_g$ having
reduced denominator divisible by $p$. Then
$$
 \left|\bigcup_{g\in\mathcal G_p}\Lambda(X_g)\right|\le r.            \tag{2}
$$
In particular every individual nonintegral rational $q_g$
satisfies $|\Lambda(X_g)|\le r$, hence $|X_g|\le (r+1)^2$.
The common-prime condition is for (2), not (1).

At $r=0$ the exact maxima over finite sets, for each indicated
type of nonidentity motion, are
$$
\begin{array}{c|ccccc}
 q_g& \mathbb Q\setminus\mathbb Z & 2 & -2 & -1 & 0\text{ or }1\\ \hline
 \max |X_g| &1&1&2&3&2 .
\end{array}                                                        \tag{3}
$$
The nonintegral column concerns only $|q_g|<2$.
The rational-cosine restriction is essential: for example a
rotation by one step on a regular odd prime polygon has arbitrarily
many matches at $r=0$.

## 1. The sparse relation and a denominator test

Fix $g$ for the moment. For distinct $x,y\in X=X_g$ use the labels
$$
 s=|x-y|^2,\quad t_x=|x-gx|^2,\quad t_y=|y-gy|^2,\quad
 h=|x-gy|^2,\quad l=|y-gx|^2.
$$
Some labels other than $s$ can vanish. With $e_j$ the coordinate
at $j\in\Lambda(P)$ and $e_0=0$, put
$$
             D=e_{t_x}+e_{t_y}+q_g e_s-e_h-e_l.                      \tag{4}
$$
This row pairs to zero with the vector of squared distances:
expanding gives $h+l-t_x-t_y=2(x-y)\cdot(gx-gy)=q_gs$.
For rational $q_g$, all such rows across all motions belong to a
single rational relation space of dimension $r$. Their union of
supports $T$ has size $K\le5r$: take a basis from the rows, each
of which has at most five nonzero entries. A coordinate not in
the basis supports vanishes throughout. In particular if a label
outside $T$ occurs in (4), its total coefficient must vanish.

For (2) choose one row for each distinct $s$ in its union, with
a witnessing $g$. Write $q_g=a/b$ in lowest terms, $b>0$.
Multiply the row by $b$. Modulo $p$ it becomes $a e_s$, nonzero
even if $s$ also occurs in the other terms. The square minor on
the chosen labels is invertible modulo $p$, hence over the
rationals. This proves (2). Even without a common prime, every
such $s$ belongs to $T$ since a nonintegral coefficient cannot be
canceled by integers.

We use two consequences of translations. Relative to $g(z)=z+u$,
$u\ne0$, (4) is the parallelogram relation:
$t_x=t_y=|u|^2$ and $\max(h,l)\ge s+|u|^2>\max(s,|u|^2)$.
Thus every positive internal label of every parallelogram belongs
to $T$: even if the smaller diagonal agrees with a side, its
coefficient cannot cancel both side contributions to that label.
Here a side contributes at least two units, before subtraction.
This includes collinear configurations and progressions
($x+u=y$ or $y+u=x$). In particular $\Lambda(X)\subseteq T$
for translations.

## 2. The integral cases

It remains to handle rotations with $q_g\in\{-2,-1,0,1\}$.
Put their center at zero. Call a noncentral matched site
**exceptional** if $t_x\notin T$, and write $Z$ for those sites.

**Half-turn, $q_g=-2$.** The full match set is centrally
symmetric. For $|X|\ge3$ all positive labels on $X$ occur within
parallelograms: two different antipodal pairs form one, and
a paired site and the center give a progression with its antipode.
This covers an antipodal label by using any third matched site.
Hence $\Lambda(X)\subseteq T$ in this range.

**Turns by $\pm120$ degrees, $q_g=-1$.** If $s\notin T$, then
$s$ must be one of $t_x,t_y$ by (4). For two different sites
$x,y\in Z$, the two positive units $e_{t_x},e_{t_y}$ must both
be canceled by negative terms on the same labels. If $s,h,l$
were all positive, the remaining term would be a single negative
unit, not a relation. Thus $h=0$ or $l=0$; the two sites lie
in one rotation orbit and $t_x=t_y$. This proves
$|\Lambda(X)\setminus T|\le1$ without any bound on the number
of matched sites.

**Quarter-turn, $q_g=0$.** We claim $|Z|\le2$.
For two distinct exceptional sites the positive terms of (4)
must be canceled exactly as a multiset:
$$
 \{2|x|^2,2|y|^2\}
   =\{\, |x|^2+|y|^2+2\det(x,y),\
          |x|^2+|y|^2-2\det(x,y)\,\}.                              \tag{5}
$$
If their radii agree, the determinant is zero, so the sites
are antipodes. They and their images form a square, putting
$t_x,t_y$ in $T$ by §1. Thus the exceptional radii are distinct.
Writing $\phi_x$ for the polar angle and $b_x=\log |x|$, (5)
now gives
$$
     |\sin(\phi_x-\phi_y)|=\sinh |b_x-b_y|.
$$
Three exceptional sites ordered by $b_x$ are impossible: the
absolute sine of the sum of two angle differences is at most
the sum of their absolute sines, whereas
$\sinh(a+b)>\sinh a+\sinh b$ for $a,b>0$.

Write $Y=X\setminus Z$, retaining the center if present.
Every positive cross label between $Y$ and $gY$ belongs to $T$:
for distinct preimages use (4), and for a common preimage use
the definition of $Y$.

**Turns by $\pm60$ degrees, $q_g=1$.** Exclude the fixed center
temporarily. If $s\notin T$, (4) gives $s=h$ or $s=l$.
For $s=h$, $x$ is on the perpendicular bisector of $y,gy$,
a line through zero with angle $\phi_y+\theta/2$ modulo $\pi$.
Similarly $s=l$ gives the other sign. Thus the directions of
$x,y$ modulo $\pi$ differ by $\pm\pi/6$. Each orbit of the
step $\pi/6$ modulo $\pi$ is a six-cycle; color its directions
alternately. This bipartitions the noncentral sites so both
classes have all their internal labels in $T$.

## 3. Counts and the sharp zero-defect table

A set with $k$ positive labels has at most $(k+1)^2$ sites.
For each complex site $z$ take the product over these labels $j$
of $(w-z)(\bar w-\bar z)-j$. Bidegrees are at most $(k,k)$;
the products are independent by evaluating at the sites. For
a quarter-turn with $|Y|\ge2$, take two centers in $gY$. Sites
of $Y$ except possibly these centers are at intersections of
circles with positive labels from $T$, at most $2K^2$ candidates.
Hence $|X|\le 2K^2+4$ for a quarter-turn. For the other integral
cases the preceding sections give, respectively, $(K+1)^2$ for
translations, $\max\{2,(K+1)^2\}$ for half-turns, $(K+2)^2$
for $120$ degrees, and $2(K+1)^2+1$ for $60$ degrees. These imply
the finite bound in (1) for $r\ge1$.

For the logarithmic bound use [Guth–Katz, Proposition 2.2][gk]:
on $m$ planar sites the sum over positive labels of the squares
of their **ordered** pair counts is $O(m^3\log(2+m))$.
Therefore two sets of size $b\ge2$ with at most $k$ positive
cross labels satisfy
$$
       (b^2-b)^2\le O(k b^3\log(2+b)).
$$
Indeed they have at most $b$ common sites, and Cauchy–Schwarz
applies to the positive cross counts inside their union.
This also applies to one set taken twice, giving
$b=O((k+1)\log(2+k))$ by inversion (or first using
$\log(2+b)=O(\sqrt b)$ and then substituting).
Apply this to the two classes separately for $60$ degrees,
to $Y,gY$ for the quarter-turn, or to $X$ itself otherwise.
This proves the second estimate of (1).

Now suppose $r=0$. Then $T=\varnothing$ and every row (4)
vanishes identically. A fixed center and a noncentral match $x$
would give
$t_x=(2-q_g)|x|^2$, a nonzero two-label relation unless
$q_g=1$ (the identity is excluded). Thus in the other rotation
cases a matched center is the **only** match. Formula (2) and
the translation and half-turn arguments already imply their
columns of (3). For $q_g=-1$ all noncentral matches are exceptional,
so they lie in one orbit of size three by §2; for $q_g=0$ there
are at most two. For $q_g=1$, two distinct noncentral matches
would give a row with coefficient sum at least one: its three
positive terms are present and there are at most two negative
units. Thus at most one noncentral match is possible, in addition
to the center. This also proves (1) for $r=0$.

All maxima are attained. A single pair shows the one-match
bounds are sharp: take a site and its distinct image. For a
half-turn take an antipodal pair. For $120$ degrees use an
equilateral triangle centered at zero; for $60$ degrees use an
equilateral triangle with the rotation centered at one vertex.
All these sets have just one positive label.

For the quarter-turn take $g(x,y)=(-y,x)$, $x=(1,0)$ and
$y=(a,b)$ where $0<b<\sqrt2-1$ is transcendental and
$a=\sqrt{1-2b-b^2}$. Use $x,y,gx,gy$. The radii are distinct,
and the two matches have
$$
        t_x=2,\qquad t_y=2-4b,\qquad s=2-2b-2a .
$$
These are all the positive labels: the two crossed labels are
$t_x,t_y$ by direct substitution. The numbers $1,b,a$ are
rationally independent, since an affine rational expression
for $a$ would square to a polynomial identity with leading
quadratic coefficient $-1$. The three displayed labels
are independent as well. Reflection treats the other quarter-turn.

Finally, on a regular $p$-gon of odd prime order and unit radius,
the $(p-1)/2$ squared chord labels
$2-\zeta^j-\zeta^{-j}$, $1\le j\le(p-1)/2$, for a primitive
$p$th root $\zeta$ are independent. Indeed any relation gives
a polynomial of degree at most $p-1$ vanishing at $\zeta$ and
at $1$, necessarily zero by the prime cyclotomic polynomial.
For $p\ge5$ the one-step $q_g=\zeta+\zeta^{-1}$ is irrational
by the same minimal polynomial. All $p$ sites match.

## Scope and checks

The theorem is about individual and common-denominator **partial
motions**, not a bound on the sum over motions. The classical
incidence setting is that of [Guth–Katz][gk]. The rational-angle
condition of [Schwartz–Solymosi–de Zeeuw][ssz] is rationality in
degrees, not the rationality of the cosine used here. Neither
condition implies the other: consider $72$ degrees or a turn with
cosine $3/5$ (twice the cosine of a rational-degree angle is an
algebraic integer). No historical priority claim. Literature
checked December 14, 2026.

The proof is analytic. With assertions enabled run
**python3 -IB verify.py** (Python 3.10+) and compare with
[replay.txt](replay.txt). The diagnostic enumerates direct motions
with at least two matches from equal directed segments on integer
square/triangular coordinate rosters. It checks the exact rows,
prime pools, overlapping images, integral cases and support
bounds. Its coefficient test for the quarter-turn example is
supplementary to the transcendence argument.

[gk]: https://arxiv.org/pdf/1011.4105v3#page=5
[ssz]: https://www.cambridge.org/core/journals/mathematika/article/abs/rational-distances-with-rational-angles/52BE4EE39B56DB483D87E2F13AB3EF00
