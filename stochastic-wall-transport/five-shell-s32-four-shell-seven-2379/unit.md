# Completion when the two-pair field has unit norm

Use the [two-pair formulas](two-pair.md) with $d=0$. Recall that $X,z$ are nonzero and at least one of $U,V$ is nonzero. Write $M=M_{2467}(v)$ and put
$$
               R=U+\eta^2 e_{k-v}V+\alpha^2 e_{k+v}V^* .
$$
The equations left for the present proof include
$$
          |X|^2+|z|^2=1,\qquad
                       \Re(X^*R+z^*t)=0.                     \tag{1}
$$
Here $X$ is supported in $M$, $z$ on 2467, and $t$ on 441. For $g\in M_{441}(k)$ put
$$
                  l_1(g)=k-v+g,\qquad l_2(g)=k+v-g,
$$
the two carriers in $R$ of $V_g$ and its conjugate. Every such carrier has $k$-height $|k|^2$. The checker verifies that these carriers are all distinct and disjoint from $M_{441}(v)$ and that their negatives are disjoint from all of them and from $M_{441}(v)$. Thus both carriers occur for every occupied $V_g$, without cancellations in $R$.

## 1. A signed-product test

For given exact supports $\mathcal X,\mathcal Y$ of $X,z$, the following deletion test will be used. Write $[h]=\{h,-h\}$. Form one list of keys for each possible coefficient indicated:
$$
 \begin{array}{c|l}
 U_u & [u-w]\quad(w\in\mathcal X)\\
 V_g & [l_1(g)-w],\ [l_2(g)-w]\quad(w\in\mathcal X)\\
 t_q & [q-y]\quad(y\in\mathcal Y).
 \end{array}
$$
Use the full lists of $u\in M_{441}(v),g\in M_{441}(k),q\in S_{441}$. No key is zero (also checked). A key with exactly one occurrence, counting multiplicities, forces that coefficient to vanish by the last equation of (1). Indeed the corresponding product, including the nonzero weight when applicable, would be the sole term at one signed frequency, with only its conjugate at the other. Delete the entire coefficient list and repeat until stable. Repeated keys give only necessary tests, not a presumption of cancellation.

### Monomial $X$

In this case $z$ is also a monomial by (1). Its frequency $y$ cannot be any of $\pm w\pm v$, where $w$ is the frequency of $X$, since $B$ would then have at most two antipodal pairs. For each of the three rows of the two-pair normalization, try every $w\in M$ and every $y\in S_{2467}$ outside these four points. The signed-product test leaves no $U,V$ coefficient. This contradicts the rank of $A$.

### Nonmonomial $X$ and unequal heights

Since $|z|^2$ is invariant along $v$, all frequencies $y$ of $z$ have a single height $h=y\cdot v$. Conjugate the last complex coordinate if needed so that $h\ge0$. Both $X,z$ are nonmonomials. Treat first $h\ne |v|^2$.

For each such $h$, put $\mathcal Y_h=\{y\in S_{2467}:y\cdot v=h\}$. Every difference of two points of $\mathcal X$ with a unique ordered representation in $\mathcal X$ must occur in $\mathcal Y_h-\mathcal Y_h$ by the first equation of (1). This test is applied to every subset of $M$ of size at least two. In all three rows every surviving subset has size two. Then $|z|^2$ has only one pair of nonconstant frequencies. By the width rule and the sphere, $\mathcal Y$ also consists of two points with that same difference up to sign. Enumerate all such pairs and apply the signed-product test. The counts of $(\mathcal X,\mathcal Y)$ are 36, 4 and 12 respectively. Only one case leaves any $U,V$ coefficient, in the first row:
$$
 \begin{split}
 \mathcal X&=\{(0,-21,45),(0,45,-21)\},\\
 \mathcal Y&=\{(17,-33,33),(17,33,-33)\}.
 \end{split}
$$

Here $U=0$ and the remaining coefficient lists split into two groups as follows:

| Possible $g$ of $V$ | Frequencies of $t$ required if $V_g\ne0$ |
|---|---|
| $(-11,-12,12)$ | $(5,-20,4),(5,-4,20)$ |
| $(-11,12,-12)$ | $(5,20,-4),(5,4,-20)$ |

These are **all** remaining $t$ frequencies. Each surviving key occurs once for its $V_g$ and once for one of the displayed $t$ coefficients in the same row. Hence an occupied row uses all three coefficients and an absent row uses none. Now $|A|^2=|V|^2+|t|^2$ is independent of the first coordinate, forcing $a=0$ by doubling: each point of $S_{409}\cap p^\perp$ has all coordinates nonzero, by signed permutation of $(\pm11,\pm12,\mp12)$. More precisely, for $p=(0,4,4)$ these are exactly the four possibilities, and signed permutations carry the assertion to other $p$.

If both rows occur, $|t|^2$ has a nonzero term at $(0,40,-8)$ from the unique difference between the points with second coordinate $20$ and $-20$. No such difference occurs in $|V|^2$. If only one row occurs, $V$ is a monomial and $t$ is a nonmonomial, again impossible for constant norm. This excludes unequal heights.

## 2. Equal heights and the moving four-space

Let $h=|v|^2$ and put
$$
            Z=e_{-v} z,\qquad T=e_{-v}t,\qquad
               C=(X,Z),\quad P=(R,T)
$$
in two complex coordinates, with the real Euclidean metric. By (1), $C$ is a real unit four-space field on the circle $M$ and $C\cdot P=0$. The signed real support of $C$ has exactly two pairs. Indeed it has at most two by circle uniqueness; one would put the original $B$ on at most four signed points after restoring the shifts by $\pm v$, contrary to rank at least five. Write the support as $G=\{\pm b_1,\pm b_2\}$. The four complexified real coefficients $C_b$, $b\in G$, form a basis with nonzero pairings precisely between opposites.

For the real four-space field $P$ use the equivalent complexified coordinates
$$
                     (R_l,(R^*)_l,T_l,(T^*)_l)
$$
at each frequency $l$; the bilinear metric pairs coordinates $1,2$ and $3,4$ with common factor $1/2$. All possible frequencies lie in
$$
               \mathcal T=(S_{441}-v)\cup(S_{441}+v).
$$
Indeed $l_1+v,l_2-v$ lie on 441, each $u$ in the $U$ list admits both signs, and the last two coordinates have the respective tests $l+v,l-v\in S_{441}$. Define the collision list
$$
    I_l=\{b\in G:\ \exists\, b'\in G\setminus\{b\},\
                              l+b-b'\in\mathcal T\}.
$$
For $b\notin I_l$, the sum $l+b$ has no other high carrier, so $P_l\cdot C_b=0$. By the opposite-pair basis just described,
$$
                P_l\in J_l=\operatorname{span}_{\mathbb C}
                                    \{C_{-b}: b\in I_l\}.     \tag{2}
$$
This uses actual coefficients of $C$ but only a support upper bound for $P$.

The checker tests every choice of two antipodal pairs in $M$ and computes the indicated sums for all lists. It gives the following facts.

* Each possible $u$ of $U$ has $I_u=\varnothing$, so $U=0$.
* Consider any $g$ with both $I_{l_i(g)}$ nonempty. There are four such $(G,g)$ in row one of the two-pair normalization, two in row two and two in row three. Each $I_{l_i}$ consists of two nonopposite points. At $l_1$ only the $l_1+v$ test holds, at $l_2$ only the $l_2-v$ test holds.
* In rows one and three, $I_{l_2}=-I_{l_1}$. In row two, $I_{l_2}=I_{l_1}$. In that row, for each $i$ all alternatives $l_i+b-b'$ with $b'\ne b$ lying in $\mathcal T$ give one common point $l'_i$. This point has $I_{l'_i}=-I_{l_i}$, is outside every possible frequency of $R,R^*$, and passes only the opposite one of the two tests from $l_i$.

Each of the planes $J_{l_i}$ here is totally isotropic, and negating its index set gives its conjugate plane. Suppose $V_g\ne0$. Both $P_{l_i}$ have nonzero first coordinate and zero second coordinate by the carrier disjointness. Their last two coordinates are respectively confined to the third and fourth slots by the two tests.

In rows one and three, $P_{l_1}$ and the real-space conjugate of $P_{l_2}$ both lie in $J_{l_1}$. In the displayed four coordinates that conjugation conjugates the entries and swaps $1,2$ and $3,4$. Thus the first two slots give a nonzero bilinear product and the last two give zero. This contradicts total isotropy.

In row two the two vectors lie in the same isotropic plane $J$. Their bilinear product forces at least one of their last-slot contributions to vanish. Thus $J$ contains the first coordinate line. Its perpendicularity to that line forces the second coordinate of every vector in $J$ to vanish. A second independent vector, after subtracting its first coordinate, has only slots $3,4$ and is isotropic, so only one of those slots is nonzero. Consequently $J$ consists of the first coordinate line and one of the last two coordinate lines. Choose $i$ for which the permitted last slot at $l_i$ is opposite to this latter line. At $l'_i$ the only possible slot is then the last-slot line of $J$, since the first two slots are absent and the last-slot test reverses. But (2) puts the vector at $l'_i$ in $\bar J$, which has the opposite slot, forcing $P_{l'_i}=0$. Therefore no actual alternative to any of the sums at $l_i$ exists. Now $P_{l_i}$ is perpendicular to the whole basis and zero, again impossible.

This forces $V=0$ in every row, contradicting the rank of $A$. Along with the unequal-height and monomial cases this completes the unit case and the six-space theorem. $\square$
