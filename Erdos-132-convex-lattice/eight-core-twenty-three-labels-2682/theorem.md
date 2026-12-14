# A nineteen-site eight-distance core forces two rare distances through 23 labels

**2682 · a conditional Erdős–Pach theorem, not the unrestricted conjecture.**

Call a positive distance **rare** in a finite planar set $X$ if it is realized by at most $|X|$ unordered pairs and at least one. A $(u,v)$-core is a subset of $u$ distinct sites with at most $v$ distinct positive distances.

**Theorem.** Let $X$ be any finite set of distinct Euclidean plane sites, with a $(19,8)$-core. If $X$ determines at most **23** distinct positive distances, it determines two distinct rare distances.

**Corollary.** The same conclusion holds with the core assumption and $|X|\le47$, without a separate bound on the number of distances. Equivalently, in any failure of the two-rare-distance assertion of [Erdős–Pach #132][EP] at order $19\le n\le47$, the total number $d$ of distances exceeds eight and any $d-8$ distance classes together have vertex-cover number at least $n-18$.

Indeed failure gives
$$
             1+(d-1)(n+1)\le \binom n2,\qquad 2d\le n.
$$
This uses at most one rare class; we need not know its identity or even assume one exists. For $n\le47$ this gives $d\le23$. If $d\le8$, any nineteen sites give the forbidden core. If some $d-8$ classes are covered by deleting at most $n-19$ sites, a forbidden core remains. Conversely, from a core one could choose $d-8$ classes absent from it. The multiplicities used in the theorem are always those of the **whole set**, not of the core or of a deletion.

The geometric input is the [nineteen-site classification, 2669][unique]; the rational case uses [2644, Theorem 1][field]. The new argument bounds the number of possible sites outside the rational span of the core or forces the whole configuration to have fewer sites than failure permits. The finite parts are exact and are proof steps; see [verify.py](verify.py) and [replay.txt](replay.txt).

[EP]: https://www.erdosproblems.com/132
[unique]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Planar-Distance-Sets/eight-distances-unique-nineteen-2669/theorem.md
[field]: https://github.com/blakestone-x/math/blob/7f74dc28d7b266c902fc19e4dabef69c97fbb774/Erdos-132-convex-lattice/forced-splitting-number-fields-2644/theorem.md

## 1. Two kinds of site

By [2669][unique], after a similarity we have $H\subseteq X$, where in axial coordinates
$$
 H=\{(i,j)\in\mathbb Z^2:\ \max(|i|,|j|,|i+j|)\le2\}.
$$
The physical coordinates of $(i,j)$ are $(i+j/2,\sqrt3\,j/2)$; the squared norm is $Q(i,j)=i^2+ij+j^2$. Use **squared** distances as labels. The old labels (those in $H$) are
$$
 C=\{1,3,4,7,9,12,13,16\}
$$
with respective multiplicities $42,30,27,36,12,9,12,3$ inside $H$. There are at most 15 new labels in all of $X$. Let $N(q)$ be the set of new labels from $q\in X\setminus H$ to $H$.

Call a site rational if **both axial coordinates** are rational. Let $Y$ consist of the other sites, and $y=|Y|$. If $y=0$, all labels are rational and [2644, Theorem 1][field] applies with $F=\mathbb Q$ and $a=-1$ (negative norm and zero valuation at every finite prime). Henceforth suppose $y>0$ and assume failure for contradiction.

Three noncollinear rational sites at rational squared distances from $q$ would make $q$ rational: subtract the three norm equations in pairs and solve the two independent rational linear equations. In particular any $q\in Y$ sees **at most two** rational sites at each fixed distance, even if its square is irrational: three would be noncollinear on the circle and subtraction again gives rational equations.

We shall prove:
* Each $q\in Y$ sees at least eight irrational labels and at least nine new labels on $H$.
* Under failure, $y\le12$.

These statements suffice. The first gives $d\ge17$, hence $n\ge34$. Choose seven distinct nonrare irrational labels among the eight or more. Each has at most $2y$ pairs across $Y$ and the rational sites, and none inside the rational sites. Within $Y$ they share a budget of $\binom y2$ pairs. This gives
$$
                  245\le7(n+1)\le14y+\binom y2\le234,
$$
a contradiction.

## 2. Lines and layers

First, each $q\in Y$ repeats some label on $H$. Otherwise at least four of its nineteen labels are old, hence their four sites are collinear by §1. A line through four lattice sites of $H$ must have unit primitive lattice step: the diameter is four, and any nonunit primitive step has length at least $\sqrt3$ by $Q$ (it never takes value 2 modulo 3). In coordinates along this unit direction, place the extreme two of the four sites at 0 and $s$, where $s=3$ or $4$. All integer sites in between belong to $H$ by convexity of the defining hexagon. Let $a$ be the longitudinal coordinate of $q$. Two of the old hits are consecutive, so $2a$ is integral by subtraction. The perpendicular height cannot be zero since this would make $q$ rational.

Distances to the two extremes are at most four, hence $s-4<a<4$. If $0<a<s$, then $2a$ is the sum of distinct integers in $[0,s]$, giving a repeat. This settles $s=4$. For $s=3$, after reflecting the row if necessary, only $a=0,-1/2$ remain. At $a=0$ all four old labels must be $b,b+1,b+4,b+9$, forcing $b=3$ from $C$. At $a=-1/2$ they must be $b,b+2,b+6,b+12$, forcing $b=1$. The perpendicular height has magnitude $\sqrt3$ or $\sqrt3/2$ respectively; both give rational axial coordinates since unit lattice rotations preserve the lattice. This too is impossible.

So $q$ lies on a rational perpendicular bisector of a pair in $H$. On any such line write $q=o+t u$ with $o$ the pair midpoint and $u$ a nonzero rational direction. Now $t$ is irrational. The labels to $H$ have the form
$$
              A t^2 + h t + r,\qquad
 A=Q(u),\quad h=2\langle u,o-p\rangle,\quad r=Q(o-p),\quad p\in H ,
$$
where the inner product is physical. Distinct pairs $(h,r)$ give distinct values by irrationality. Forms with the same $h$ make a **layer**. Two values differ by a rational number precisely in the same layer; in particular at most one layer consists of rational values.

Here is the complete line count. Each column gives the number $s$ of distinct forms, largest layer size $l$, and number of lines. For reproduction, a difference $(i,j)=p-p'$ gives the line with coefficients $2i+j,i+2j$ and right side $Q(p)-Q(p')$. Divide the three integers by their gcd and normalize the first nonzero coefficient positive. Count each of the resulting 78 lines once, using direction $(b,-a)$ for coefficients $a,b$. The choice of midpoint on a line does not affect the counts.
$$
\begin{array}{c|rrrrrrr}
 s&11&12&13&16&16&18&18\\
 l&3&2&3&2&4&2&4\\
 \#&3&3&6&6&6&48&6
\end{array}
$$
Thus $s-l\ge8$. The only possible obstruction to nine **new** labels is $s=11$ with all three entries in the largest layer old.

The lines with $s\le15$ form three symmetry orbits of $H$. Their representatives in physical coordinates, now using convenient irrational parameters $t$, are
$$
 A:(0,\sqrt3\,t/2),\qquad B:(t/2,0),\qquad C':(1/2,\sqrt3\,t/2).
$$
Their axial equations are $2i+j=0$, $j=0$ and $2i+j=1$. The verifier checks the three orbits of respective sizes $3,3,6$ against the line census, using the rotation $(i,j)\mapsto(-j,i+j)$ and swap $(i,j)\mapsto(j,i)$. On each representative the values in layer $j$ are $\lambda(t-j)^2+S_j$ with the following offsets, symmetric in $j$:
$$
\begin{array}{c|c|ccc}
 &\lambda&S_0&S_{\pm1}&S_{\pm2}\\ \hline
 A&3/4&\{0,1,4\}&\{1/4,9/4\}&\{0,1\}\\
 C'&3/4&\{1/4,9/4,25/4\}&\{0,1,4\}&\{1/4,9/4\}
\end{array}
$$
For $B$, $\lambda=1/4$, $-4\le j\le4$, and $S_{\pm4}=\{0\}$, $S_0=S_{\pm2}=\{0,3\}$, $S_j=\{3/4\}$ for odd $j$. These formulas follow by using the physical height of a site of $H$ for the first two rows and its horizontal projection for $B$.

The $s=11$ obstruction would be on $A$, with $b,b+1,b+4$ old for $b=3t^2/4$. Then $b=3$ or $12$, giving rational $t$. This proves both required lower bounds on the labels seen by every $q\in Y$.

Call $q\in Y$ a **hit** if some label to $H$ is old, and **free** otherwise. Every free point has type $A,B$ or $C'$ as above.

## 3. A hit anchors a finite search

Fix a hit $a$. Its old label gives a rational quadratic with an irrational real root $t$. Thus its axial coordinates and all of $N(a)$ belong to $K=\mathbb Q(\sqrt D)$ for a squarefree integer $D>1$. Any other hit has the same field: of its at least eight irrational labels, at most $15-|N(a)|\le6$ lie outside $N(a)$. The two real quadratic fields therefore share an irrational value.

A free site $q$ has at least $s-6\ge5$ of its forms in $N(a)$. They cannot all be in a single layer. Two matched forms in different layers determine the line parameter by linear subtraction, hence again in $K$.

Here is the exact enumeration in the verifier.

1. On all 78 lines solve every form equal to every old label. For discriminant $\Delta>0$ nonsquare, write $\Delta=m/b^2$ using $m=\operatorname{num}(\Delta)\operatorname{den}(\Delta)$ and $b=\operatorname{den}(\Delta)$. Divide out all square factors of $m$ to obtain $D$. Keep **both** signs and retain every position with at most 15 new labels. Each coordinate or label in the field is stored as an exact rational pair $(u,v)$ for $u+v\sqrt D$. Group by $(D,N(a))$ for reuse, without dropping any positions.
2. For such a record, include all hits of that field with $|N(a)\cup N(q)|\le15$. To include the free sites, on each representative take the sorted list of its $s$ forms, sorted by $(h,r)$. Put $f=15-|N(a)|$, $g=s-f-1$. Split list indices into $g$ residue classes modulo $g$. Since $g\ge4$ and each layer has size at most three, all forms within a class have different slopes. At least $g+1$ forms must match $N(a)$, forcing two in one class. For every such candidate pair try every ordered assignment of values in $N(a)$ with different irrational coefficients; equal coefficients would give rational $t$. Determine $t$ by subtraction and check the full form list, requiring no old label and union size at most 15. Apply all twelve symmetries to the resulting sites, since only their individual labels to $H$ have been tested. This is not a simultaneous rotation of the configuration fixing the anchor.
3. For **each** anchor position, maintain the selected irrational sites starting with the anchor. Each remaining option $q$ carries the set $R_q$ of all non-old labels on $H$ together with the selected sites and $q$, including all mutual edges. Discard options with $|R_q|>15$. For a chosen next site $q$, each other remaining option $r$ gets
$$
 R'_r= R_q\cup R_r\cup\bigl(\{Q(q-r)\}\setminus C\bigr),
$$
which is exactly the updated set. Recurse on inclusion of $q$, then continue without $q$, stopping if fewer than thirteen sites could be selected in total. This covers every thirteen-site subset containing the anchor. Rational sites outside $H$ are ignored, a relaxation.

The calculation finds 266 hit records representing 2,604 positions. The pools before mutual-edge testing have the following sizes:
$$
\begin{array}{c|rrrrrr}
\text{pool size}&12&18&24&30&42&54\\
\text{records}&46&97&62&2&3&56 .
\end{array}
$$
None permits thirteen irrational sites containing a hit. Thus $y\le12$ in this branch.

## 4. If every irrational site is free

For sites with respective form counts $s,s'$, at least $s+s'-15$ labels match. By rational differences, any matching layer corresponds to just one layer on the other site and conversely. Type $B$ cannot coexist with $C'$: ten matches are required, whereas five layers of $B$ give at most eight values. Nor can $B$ coexist with $A$: eight matches would require full use of the three double layers of $B$, each with a gap of three. Only one layer of $A$ contains two entries with that gap.

For the remaining type pairs, $\lambda$ is the same. We show that, possibly negating the second parameter and reversing its layer indices, matches occur only by an integer shift:
$$
                j'=j+k,\qquad t'=t+k .
$$
Indeed, modulo $\mathbb Q$, subtracting matches with one fixed matched layer pair $(j_0,j'_0)$ gives
$$
                 (j-j_0)t\equiv(j'-j'_0)t'\pmod{\mathbb Q}.
$$
There are at least two matched layers. Irrationality forces the ratios $(j'-j'_0)/(j-j_0)$ all equal for $j\ne j_0$, so the layer correspondence is affine of nonzero rational slope. For four matched indices out of five, or six out of nine, the slope can only be $\pm1$: in lowest terms its denominator divides every source-index difference and its numerator every target-index difference, while even spacing two cannot fit that many indices in either range.

* For $C',C'$ or $A,C'$ the required eleven or nine matches need four or more layers: three give at most nine or seven respectively.
* For $B,B$ nine matches need at least six layers, since there are only three double layers.
* For $A,A$ seven matches need at least three layers. In the three-layer case, both central layers must match in full, as must two other layer pairs. The noncentral layers have offset gaps two at $|j|=1$ and one at $|j|=2$, so each such matched pair preserves $|j|$. Since zero maps to zero this again forces slope $\pm1$.

Negate as needed to get slope one. Then $j'=j+k$ with $k$ integral and $t'-t$ rational by the congruence. In one actual equality of labels the difference of the quadratic terms has a rational constant and coefficient $2\lambda(t'-t-k)$ on irrational $t$. That coefficient must vanish. This proves the claim.

It remains to count common offsets. Odd shifts are impossible for equal types by their fractional parts. For $C',C'$ at least four layers must match, so $k=0$. For $A,A$ the only further possible shifts are $\pm2$, giving at most $2+2+2=6$ matches. Thus in either type there is only one parameter magnitude. This permits at most six sites of type $A$ (three lines, two signs) and twelve of type $C'$ (six lines, two signs). For $B,B$, six matched layers permit just $k=0,\pm2$. Orient the other parameters relative to one fixed $t$, so each is $t+2e$ for $e\in\{-1,0,1\}$. No two of these signed parameters can match with a reversal, since their sum is irrational. Thus the chosen integers differ pairwise by at most one. There are at most two magnitudes and twelve sites of type $B$.

### The mixed case

Suppose both $A$ and $C'$ occur. Four matched layers require $|k|\le1$, and $k=0$ gives disjoint fractional parts, so $k=\pm1$. This loses a two-entry extreme layer of $A$, hence gives at most nine matches. Exactly nine are required, and $11+13-9=15$ exhausts all new labels. Thus $d=23$ and failure forces $n\ge46$. Since $y\le6+12=18$, there is a rational site $p$ outside $H$.

Using the $A$ parameter $t$, reindex the second site's layers by $j=j'-k$. The combined labels have the form
$$
       \tfrac34(t-j)^2+r,\qquad r\in
       \begin{cases}
           \{0,1,4\} & j\ \text{even},\\
           \{1/4,9/4,25/4\} & j\ \text{odd}.
       \end{cases}
$$
Only one layer can contain rational labels. In particular $p$ sees at most three new labels to $H$.

We check that **any rational site outside $H$ seeing at most three new labels to $H$ must see both 19 and 21**. It repeats a label since there are at most eleven in all. It must also see an old label: otherwise it sees only three or fewer in total, impossible on the two concentric regular hexagons of radii one and two in $H$. Indeed $p$ is not their center, so each value on either hexagon occurs at most twice by circle intersection. The same three squared values would each occur twice on both hexagons, contradicting their different means $Q(p)+1$ and $Q(p)+4$.

Consequently this check is covered by step 1 of §3 with **rational** roots, including a zero discriminant. The verifier takes every such position outside $H$, recomputes its full label set to $H$ directly, and retains those with at most three new labels. It finds exactly twelve with $\{19,21\}$ and six with $\{19,21,25\}$, no others.

Yet the only offset pair with difference two in one displayed layer is $1/4,9/4$. Thus $19=3(t-j)^2/4+1/4$, forcing $(t-j)^2=25$, impossible. This excludes the mixed case under failure and completes $y\le12$. Section 1 now proves the theorem.

## Reproduction and scope

Run from this directory with standard-library Python 3.10 or later, assertions enabled:
~~~sh
python3 -B verify.py > check.txt
cmp check.txt replay.txt
~~~
Every equality, sign and containment test uses only integers or exact rational arithmetic. No search over numerical approximations or use of a generic-position hypothesis is made. The mixed case is the only place requiring the extra rational-site check: with at most 22 labels even the two free types $A,C'$ already need ten matches and hence cannot coexist.

The proof uses only the stated public results and the supplied finite checks. It does not exclude configurations without a $(19,8)$-core, prove the unrestricted assertion of #132 at higher orders, or bound the number of sites of an arbitrary 23-distance set. No external review, formal verification or priority claim is made.
