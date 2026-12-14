# From the split metric to the four-element board

This file supplies the residue arguments for the [main theorem](theorem.md).
Write $\mathcal O$ for the valuation ring of $K$, $v$ for its normalized
discrete valuation and $k=\mathbb F_4$ for its residue field. Bars denote
reduction. We suppress the embedding of the given real coefficient
field $F$ into $K$ when applying it to elements of $F$.

## 1. Coordinates and the pentagon

Normalize a squared distance to one and put the corresponding sites
at $(0,0),(1,0)$. Polarization gives all scalar products in $F$.
Take $\delta$ to be the square of a nonzero vertical coordinate:
it is in $F$ by subtracting the squared horizontal projection. Every
site has coordinates $(x_j,\sqrt\delta\, y_j)$ with $x_j,y_j\in F$,
by taking dot products with the two chosen basis differences.
Any other independent pair changes the Gram determinant by a nonzero
square in $F$, as does changing the initial squared-distance scale.

In the split case choose $s\in K$ with $s^2=-\delta$. The complex
coordinate field $F(i\sqrt\delta)$ admits embeddings over the given
embedding of $F$ by $i\sqrt\delta\mapsto \pm s$: the polynomial
$X^2+\delta$ is irreducible over the real field $F$. In particular
there is **no regular pentagon** among the sites. Otherwise the ratio
of successive consistently oriented side vectors, in these complex
coordinates, is a primitive fifth root of unity. Its image in $K$
is a unit whose reduction has order dividing both five and three,
so it reduces to one. But $1+X+X^2+X^3+X^4$ does not vanish at one
in characteristic two.

The two coordinate lists $x_j+s y_j$ and $x_j-s y_j$ have products
of corresponding differences equal to the embedded normalized squared
lengths. Thus neither list has repetitions. Translate each list by
its first entry and multiply each independently by a power of a
uniformizer so that the least valuation of a difference in that list
is zero. Call the resulting lists $U_j,V_j$. They are integral,
each with at least two residues, and for a pair of squared length $q$
we have
$$
             (U_j-U_i)(V_j-V_i)=\Lambda q
$$
for a common $\Lambda\in K^\times$. The two minima need not initially
be achieved by the same pair.

## 2. Lines and labels

The cell coordinates are
$$
                    (X_j,Y_j)=(\overline U_j,\overline V_j^{\,2}).
$$
Squaring is a bijection on $k$. A pair is **deep** if it is in one row
or one column (including in one cell); these are exactly the pairs
with $v(\Lambda q)>0$. Otherwise it is a **root** pair of color
$c=\overline{\Lambda q}\in k^\times$. Equal actual distances always
belong to the same category and, for root pairs, the same color.

For a root pair, the slope in these coordinates is
$$
 \frac{Y_j-Y_i}{X_j-X_i}
   =\frac{(\overline V_j-\overline V_i)^2}{X_j-X_i}
   =c^2 ,
$$
since $(X_j-X_i)^3=1$. Conversely, between distinct cells of
$Y=c^2 X+b$ all pairs have color $c$. A **block** consists of the
cells on one such line, with all cross pairs but not within-cell
pairs. Each nonzero slope partitions the board into four blocks.
We index rows by $X$ and columns by $Y$.

## 3. Why a third cell distinguishes the two intersections

Take anchors $P,Q$ in different cells of one block. A candidate point
$Z$ in a third cell of the block gives integral coordinates
$$
       u=\frac{U_Z-U_P}{U_Q-U_P},\qquad
       v'=\frac{V_Z-V_P}{V_Q-V_P},
$$
since both denominators are units. Write
$\alpha=|Z-P|^2/|Q-P|^2$, $\beta=|Z-Q|^2/|Q-P|^2$, interpreted in $K$.
All three scaled squares have the same nonzero residue, so
$\bar\alpha=\bar\beta=1$. We have
$$
 u v'=\alpha,\qquad (u-1)(v'-1)=\beta,\qquad
 u+v'=1+\alpha-\beta .
$$
Thus the actual pair $u,v'$ gives both roots of
$T^2-(1+\alpha-\beta)T+\alpha$. Modulo the maximal ideal this is
$T^2+T+1$, with derivative one and two distinct roots in $k$.
There is at most one lifted root for a given residue: indeed the
two actual roots already have distinct residues. For fixed ordered
radii and a fixed cell, $\bar u$ is fixed by $X_Z,X_P,X_Q$, so $u$
and hence $U_Z$ are unique. The list $U$ has no repetitions. This
proves hypothesis 3 of the [geometry lemmas](geometry.md), without
assuming a priori that either candidate is realized. The other two
hypotheses hold in a two-label color by §2.

## 4. Decoding a doubled cell

Suppose a block in a two-label color $c$ contains a selection of
$2,2,2,1$ sites from four cells. Let $q$ be the actual squared length
of any of these doubled pairs and $e=v(2)>0$. By [Lemma B](geometry.md),
$q=2^j r$ for $j=1$ or $2$ and some squared root label $r$ of this
color. This is a statement about physical squared lengths in the
common normalization, before the factor $\Lambda$. In particular
$$
          v(\Lambda q)=j e,\qquad
          \overline{\Lambda q/2^j}=c .
$$
Thus the pair itself determines first $j$ and then $c$, even when $K$
is arbitrarily ramified over $2$. Two such blocks of distinct slopes
cannot use the same doubled pair. We need no equality of the two
physical root palettes and no fixed value of $j$ across blocks.

## An exact mixed fixture

The second case of Lemma B cannot simply be discarded in the split
setting. Put $r=\sqrt3$ and $t=2+r$ in the real plane. Take the cells
$$
\begin{aligned}
 C&=\{(0,0)\}, & A&=\{(1,0),(0,1)\},\\
 B&=\{(1/2,-r/2),(1/2,t/2)\},&
 E&=\{(t/2,1/2),(-r/2,1/2)\}.
\end{aligned}
$$
The cross squares are $1,t$ (eight and ten pairs), and the three
internal squares in order $A,B,E$ are $2,2t,2t$, by direct subtraction
using $t^2-4t+1=0$. This is only a local example.

For an explicit place take $K=\mathbb Q_2(\omega,i)$ where
$\omega^2+\omega+1=0$ and $i^2=-1$. Adjoining $\omega$ gives residue
degree two since its quadratic is irreducible modulo two. Over this
unramified quadratic field $i+1$ satisfies the Eisenstein equation
$X^2-2X+2=0$, so the further extension is totally ramified of degree
two. Equivalently the equation forces the normalized downstairs
valuation of $i+1$ to be $1/2$ by $(i+1)^2=2i$; the degree formula
$ef=[L:K_0]$ for finite extensions of complete discretely valued
fields gives the assertions in both steps ([Stacks, Remark 15.113.6][dvr]).
The final residue field is therefore $k$, and $\bar i=1$.

Embed $\mathbb Q(\sqrt3)$ by $r\mapsto i(2\omega+1)$, whose square
is three. The determinant class is one using the coordinate axes.
Use $U=x+i y,\ V=x-i y$ for the displayed physical coordinates
(with this embedding). For example the first $B$ point has
$(U,V)=(1+\omega,-\omega)$ and the second has
$(i-\omega,1-i+\omega)$. For the two $E$ points these pairs are
$(1+i(\omega+1),1+i\omega)$ and $(-i\omega,-i(\omega+1))$.
Thus all entries are integral and the minima of difference valuations
are already zero. With $w=\bar\omega$, the pairs
$(\bar U,\bar V)$ for $C,A,B,E$ are respectively
$(0,0),(1,1),(w^2,w),(w,w^2)$. Squaring the second entry places
all four distinct cells on $Y=X$. So the example meets the actual
residue conditions as well as the real two-radius conditions.

[dvr]: https://stacks.math.columbia.edu/tag/0EXQ
