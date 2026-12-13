# Scarcity of exceptional arrays between ordered Euclidean classes

These finite planar lemmas concern squared-distance arrays; order is the only hypothesis on the local shape. They do not in themselves assert a rare distance for any ambient set.

## Definitions and statements

A family of lists of distinct planar points is **acute ordered** if every pair of forward strides, including within the same list, has positive dot product. A forward stride of $(X_1,\ldots,X_s)$ is $X_j-X_i$ for $i<j$. For a pair of lists $U,V$ let
$$
                   M_{ij}(U,V)=|U_i-V_j|^2.
$$
A table uses at most $k$ labels if its entries take at most $k$ different values, independently of all other tables unless specified.

**Lemma A (large lists).** For $k\ge1$, let an acute ordered family consist of disjoint lists each with at least $k+1$ points. If every two different lists give a table with at most $k$ labels, the number of lists is at most
$$
           1+p(p+1),\qquad p=\binom{k+1}{2}.
$$

**Lemma B (exceptional steps).** Let $k\ge3$. Consider any finite collection of ordered pairs of lists $(U^a,V^a)$, each list of size $k$. Assume:

1. The family of source lists $U^a$ is acute ordered; the family of targets $V^a$ is acute ordered. Within each family the lists are disjoint, and for any $i<k$ the midpoints of positions $i,i+1$ are distinct between lists.
2. For $a\ne b$, each of $M(U^a,U^b)$ and $M(V^a,V^b)$ uses at most $k$ labels.
3. All step tables $M(U^a,V^a)$ take entries in one common set of $k$ real numbers. In each step table the largest of those $k$ numbers occurs at least $k$ times.

Write
$$
                  R=\binom{3k+k^4}{3k}.
$$
Then there are at most $2R+4k^4R^2$ steps. No relation between the source and target families other than condition 3 is needed. The constants are coarse.

## A. Bisectors

Retain only the first $k+1$ points per list. For a fixed list $T$, every point of any other list lies on one of the at most $p$ perpendicular bisectors of pairs in $T$: among its $k+1$ distances there must be a tie. The first point of any list lies on none of that list's own bisectors. Indeed lengths from the first point along the list, starting with zero, strictly increase by the dot product condition.

Choose one reference list. On any of its bisectors $\ell$ containing some other list's first point, choose such a list $U$. None of the bisectors of $U$ is $\ell$. They cover all other first points on $\ell$ (apart from that of $U$), contributing at most $p$ more by line intersection and disjointness. This proves Lemma A.

## B. The self-table and its algebraic transfer

Consider either family in Lemma B, writing $X$ for a list. Its self-table $M(X,X)$ has at least $k$ labels. In fact any strictly nested chain of index intervals from a singleton to $[1,k]$, adding one position at each step, gives strictly increasing squared lengths between the interval endpoints: each enlargement adds a stride having positive dot product with the previous nonzero displacement, or starts at zero. Call $X$ **regular** if its self-table has exactly $k$ labels. Such a table depends exactly on $|i-j|$, since $[i,j]$ with $i\le j$ belongs to a chain as above and its position, counting from zero, is $j-i$.

There are at most $R$ irregular lists. For each irregular $X$ choose $k+1$ index pairs giving distinct self-table values. For a variable list $Z$, form the product of all pairwise differences of those entries in $M(Z,X)$. On lifting $Z$ to the $3k$ coordinates consisting of the two coordinates and squared norm at each position, each entry is affine linear. The product is a polynomial of degree at most $\binom{k+1}{2}\le k^4$, nonzero at $Z=X$ and zero at every other list by condition 2. Evaluation on the lifted list points proves linear independence of these polynomials, in a space of dimension $R$.

For regular lists $X,Z$ say that they match if $M(Z,X)$ depends exactly on $|i-j|$ (equal entries if and only if the index differences in absolute value agree). This is symmetric and reflexive. We next show it is transitive by identifying the possible geometries.

For two distinct matching lists, write $a,b$ for their corresponding half-strides at consecutive positions $i,i+1$, and $t$ for the displacement of the two corresponding midpoints. Equality of the two diagonal entries and equality of the two off-diagonal entries give respectively
$$
                      t\cdot(a-b)=t\cdot(a+b)=0 .
$$
By condition 1, $t\ne0$. Thus $a,b$ are parallel in the plane and point the same way by acuteness. Each regular list has constant stride length at consecutive positions, so $Z_i=\lambda X_i+w$ for all $i$, with a common $\lambda>0$. For every consecutive midpoint $M_i$ of $X$, the vector $(\lambda-1)M_i+w$ is perpendicular to the stride.

* If $\lambda=1$, the nonzero translation is normal to all strides. The lists are equally spaced straight progressions translated along their common normal.
* If $\lambda\ne1$, all consecutive perpendicular bisectors of $X$ contain $O=-w/(\lambda-1)$. Thus all $X_i$ lie on one circle about $O$, and the $Z_i$ are their positive homothetic images about $O$. A straight list of at least three points is impossible here; the center is unique.

Conversely normal translations of a regular straight progression give matching lists by Pythagoras, and in the second geometry the cross entries are
$$
             |X_i-Z_j|^2=(1-\lambda)^2|X_i-O|^2
                                        +\lambda |X_i-X_j|^2 .
$$
Normal translations compose, as do positive homotheties about the same unique center. This proves transitivity, including the possibility of singleton classes. In particular no assertion that a regular self-table alone implies circularity is needed.

The number of matching classes is at most $R$. Choose one representative $X$ per class and this time form the polynomial in the lift of $Z$ given by the product of
$$
                  M_{ij}(Z,X)-M_{pq}(Z,X)
$$
over unordered pairs of entries with $|i-j|\ne|p-q|$, in arbitrary fixed orientations. This product has degree below $k^4$ and is nonzero at $Z=X$. If nonzero at another representative, values at different index-difference groups would all be disjoint. With $k$ nonempty groups but at most $k$ labels by condition 2, every group would be constant, giving a match. Hence evaluation again gives a diagonal matrix with nonzero diagonal. This proves the bound.

## C. Steps inside two matching classes

Discard steps having either list irregular, losing at most $2R$. Group the rest according to the two matching classes, hence in at most $R^2$ groups. Fix one group. If it contains at least two steps, each family in the group consists of either straight progressions as above, or mutually homothetic circular lists with distinct scale factors. We prove the bound $4k^4$ within this group.

For any step, its four squared lengths in the first two rows and columns determine the dot product of the first source stride and first target stride by
$$
   M_{12}+M_{21}-M_{11}-M_{22}
       =2(U_2-U_1)\cdot(V_2-V_1).
$$
There are at most $k^4$ choices of these four entries. We first address a point about orientation: condition 1 alone does not impose acuteness **between** the two families.

If either family is circular, its consecutive strides span the plane (a line meets a circle at most twice). Choose fixed consecutive positions in both lists giving nonzero stride dot product, possible by this spanning and preserved under positive homotheties and translations. Use the four entries at **these** positions instead of the first two; the same difference formula applies. For any fixed four-entry choice the product of the two scale factors is fixed, counting a translation family as scale one and taking any one base list in each family. With exactly one circular family its scale is thus fixed; by disjointness this permits at most one step. With two circular families write their scales as $z$ and $c/z$ with fixed $c>0$. The first of the chosen four entries has the form
$$
                 |O_1-O_2+z x-(c/z)y|^2 ,
$$
where $x,y$ are the corresponding nonzero base radius vectors. Equating this to its prescribed value and multiplying by $z^2$ gives a polynomial of degree four with leading coefficient $|x|^2>0$. There are at most four possible scales and hence at most four steps with the fixed entries.

Suppose both families are straight, with respective fixed strides $a,b$, and two steps share the first four entries. Let $\Delta U,\Delta V$ be the respective translation vectors between these steps. Subtracting the row difference $M_{21}-M_{11}$ between the steps gives $a\cdot(\Delta U-\Delta V)=0$. Since $a\cdot\Delta U=b\cdot\Delta V=0$ and $\Delta V\ne0$, the strides are parallel. Thus if the strides are not parallel, there is at most one step for each choice of entries.

Finally parallel progressions, after reversing one order if necessary, have positive spacings $\ell,h$. Each squared distance is a fixed normal separation squared plus the square of a signed longitudinal difference. The number of different signed differences is therefore at most $2k$. If the two spacings differ, take the $k$ translates of the progression of smaller spacing by successive increments of the larger spacing (an initial shift and reversal are harmless). Each new translate adds at least the last two points beyond the previous maximum, giving at least $3k-2>2k$ different signed differences. Thus both spacings equal $\ell$. The signed differences are now
$$
               x+j\ell,\qquad -(k-1)\le j\le k-1.
$$
There are $2k-1$ terms and at most $k$ different squares. All but at most one term must belong to two-element opposite-sign pairs. Thus $2x/\ell$ must be an integer, of absolute value at most one (otherwise at least two terms at one end lack opposites). The maximum square occurs only at one or both extreme indices, each supplied by just one ordered pair of positions. Its multiplicity is at most two, contradicting condition 3 since $k\ge3$. This finishes Lemma B. $\square$

The last step fails intentionally for $k=2$: the two parallel two-site lists $(0,0),(0,1)$ and $(a,0),(a,1)$ with $a>0$ have exactly two labels and attain the larger twice. Translating both lists together by different multiples of $(2a,0)$ gives arbitrarily many steps meeting all the other hypotheses.
