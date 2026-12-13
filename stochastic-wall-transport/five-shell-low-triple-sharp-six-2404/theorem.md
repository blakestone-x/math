# Three torus shells that require six real coordinates

Let $S_m=\{q\in\mathbb Z^3:|q|^2=m\}$ and $e_q(x)=\exp(i q\cdot x)$ on the standard torus $\mathbb R^3/(2\pi\mathbb Z)^3$. A field on shell $m$ has Fourier support in $S_m$, equivalently it has eigenvalue $m$ for $-\Delta$ componentwise.

**Theorem.** The minimum $M$ for three real pointwise orthonormal fields $P,D,A$ in $\mathbb R^M$ on the respective shells $32,33,441$ is **six**.

Six suffice: in three disjoint coordinate planes use the circles $(\cos(q\cdot x),\sin(q\cdot x))$ at $q=(4,4,0),(1,4,4),(21,0,0)$ respectively. For necessity it suffices to exclude $M=5$, by padding. The argument below uses one earlier result to reduce to nonsingletons. A common two-term factor then obstructs the low pair. We obtain this factor either by splitting an eight-cycle into smaller matchings, or after a separate rigidity argument for an axial edge.

**Five-shell consequence.** Two singleton columns on $2466,2467$ are impossible in an ambient-nine frame on $32,33,441,2466,2467$. Indeed, a singleton (exactly one antipodal pair of frequencies) is a circle in a fixed plane by its unit norm. A perpendicular column on a smaller shell has zero projection onto this plane, since translating the smaller sphere by the two singleton frequencies gives disjoint sets. The two singleton planes are thus perpendicular to each other and both perpendicular to the three low columns, leaving just five coordinates. Conversely any low triple in five coordinates could be extended by two such circles in nine. This is only a particular support exclusion at dimension nine.

## 1. Preparations

Suppose $M=5$. Append disjoint circles at $(0,21,45)$ and $(1,21,45)$ in four new coordinates, on shells 2466 and 2467. By the [three-singleton exclusion](https://github.com/blakestone-x/math/blob/635fea4d3441e032719acc5c7b16b649b3ee048b/stochastic-wall-transport/five-shell-three-dimensional-descent-2358/theorem.md) for exactly this nine-coordinate frame, none of $P,D,A$ can be a singleton.

The rank of a field is the dimension of the fixed real span of its values, equivalently the real span of the real and imaginary parts of its Fourier coefficients. Use the bilinear extension of the real dot product on complexifications. Opposite coefficients are conjugate. For a unit field on a positive shell each coefficient is isotropic: twice a shell point has just the doubled decomposition by strict convexity. At a nonzero sum with just one unordered decomposition into two different supported points the corresponding coefficients are perpendicular as well. The analogous rule for two perpendicular fields uses uniqueness of a mixed sum.

A totally isotropic space, one on which all products vanish, lies in its perpendicular and has dimension at most half the ambient complex dimension. It intersects its conjugate trivially by positivity of $z\cdot\bar z$ for $z\ne0$. A real unit positive-shell field of rank at most three must be a singleton. Indeed order its signed support in strictly decreasing generic height from $q$ to $-q$. For any intermediate $r$, all other decompositions of $q+r$ use points earlier than $r$, since otherwise one point must exceed the top or the pair is unchanged. Inductively earlier coefficients are proportional to the first and pair to zero; therefore the new coefficient is perpendicular to the first, and by isotropy also proportional. An intermediate point and its negative would then give a nonzero vector and its conjugate on this isotropic line, impossible.

Consequently all three fields have rank at least four. In particular no nonzero isotropic vector in $\mathbb C^5$ can annihilate any one of these fields identically: its span has real codimension at most one. We use also the Laurent domain property: nonzero scalar Laurent polynomials have nonzero product, so maximal heights add in any direction, by multiplying their top layers. Thus a scalar of constant positive modulus is a monomial times a constant, since the width of its modulus squared is twice its width. A star denotes conjugation of values, reversing frequencies.

## 2. Two-term rigidity in five coordinates

Suppose $Y$ is a real unit field on shell $m$ in $\mathbb R^5$ of rank at least four. Suppose $s\in\mathbb Z^3$ is nonzero, and $H_+,H_-\in\mathbb C^5$ are independent and span a totally isotropic plane $E$ with
$$
                    (H_+ e_s+H_- e_{-s})\cdot Y=0.                 \tag{1}
$$
A common center exponential can always be removed from such an identity. We prove:

* $Y$ lies in the real four-space $W$ complexified by $E+\bar E$. It has exactly two pairs, represented by $l+s,l-s$ with $l\ne0,\ l\perp s,\ |l|^2=m-|s|^2$.
* The **same** two-term expression cannot annihilate another such field on a distinct shell perpendicular pointwise to $Y$.

Choose a Hermitian orthonormal basis of $E$. In associated complex coordinates on $W$, a two-vector denotes $(Z+\bar Z)/\sqrt2$ where $Z$ is its lift to $E$. The real metric is the real part of the Hermitian product. Write $h_\pm$ for the coordinates of $H_\pm$ in $E$ and $Z_q$ for the Fourier coefficients of the two complex coordinate functions of $Y_W$. Equation (1) gives
$$
          \sum_{q\in S_m,\ \epsilon=\pm} Z_q^\dagger h_\epsilon
                                     e_{\epsilon s-q}=0 ,
$$
where a dagger is Hermitian transpose. The only possible collisions are at $q=l\pm s$ with
$$
                       l\in T_m(s)=\{l\in S_{m-|s|^2}:l\cdot s=0\},
$$
using the empty set for a negative shell. The two shifted sets are disjoint by height. For each such $l$ the two coefficients annihilate $h_-,h_+$ respectively and their other products sum to zero. All other coefficients annihilate both basis vectors. Hence
$$
              Y_W=F L,\qquad F=C_+ e_s+C_-e_{-s},\qquad
                          \operatorname{supp}L\subseteq T_m(s),        \tag{2}
$$
where $C_\pm$ are the columns of the inverse Hermitian transpose of $(h_+,h_-)$ with the second column negated. In particular $F$ depends only on the edge. The scalar $L$ is nonzero by rank. Also $m>|s|^2$: equality would give only $\pm s$ in the real projection and at most one extra coordinate, contradicting rank.

Let $r$ be the remaining real coordinate, on shell $m$. Then
$$
             1=r^2+(c+\gamma e_{2s}+\bar\gamma e_{-2s})|L|^2,
                  \qquad c=|C_+|^2+|C_-|^2>0 .
$$
If $\gamma\ne0$, look at heights along $s$. Since $|L|^2$ has only height zero, $r$ has top height $|s|^2$ and bottom $-|s|^2$. No intermediate layer can occur: the product of the top and second-highest layers in $r^2$, counted twice, would be a nonzero layer strictly between $0$ and $2|s|^2$ with no other contribution. Thus $r=e_s R+e_{-s}R^*$ with $R$ on $T_m(s)$. The upper and central layers give
$$
            R^2=-\gamma |L|^2,\qquad 2|R|^2+c|L|^2=1 .
$$
Taking absolute values in the first shows that $|L|^2$ is constant positive. Then $R^2$ is a nonzero constant, forcing $R$ constant, impossible on the strictly positive shell $m-|s|^2$.

Therefore $|F|^2=c$ is constant. Now $r=0$: at twice any occupied frequency of $r$ its square would be nonzero and beyond the radius of $|L|^2$. Thus $L$ is a nonzero monomial. This proves the first assertion since $C_\pm$ are nonzero and $l\ne0$. For two fields annihilated by the same expression, their real product is $c\Re(L^*L')$. The two monomial frequencies have different squared lengths, so this cannot vanish identically. This proves the second assertion.

## 3. The shell-441 interaction graph

On $S_{441}$ join different vertices with difference in $S_{32}-S_{32}$. In $A\cdot P=0$ no mixed sum can repeat across different components. Thus each component polynomial separately annihilates $P$. In particular isolated vertices have zero coefficient by §1. The complete graph census from the [checker](verify.py) is:

| Sorted absolute coordinates | Vertices | Components |
|---|---:|---|
| $(0,0,21),(6,9,18),(7,14,14)$ | $6+48+24$ | isolates |
| $(8,11,16)$ | 48 | 24 edges of squared length 128 |
| $(4,5,20),(4,13,16)$ | $48+48$ | 48 edges of squared length 64 |
| $(4,8,19)$ | 48 | six cycles of length eight |

For any two-vertex component the endpoint sum is unique up to order on the full shell. If the component is occupied its two coefficients must be independent: otherwise its polynomial would be a nonzero scalar times a fixed isotropic vector, which cannot annihilate $P$ by §1. They span a totally isotropic plane. Their half-difference $s$ is integral. An edge of squared length 128 is impossible by §2 since $|s|^2=32$. If an edge of squared length 64 is occupied, $s$ is a signed coordinate vector of length four. Then §2 puts $P$ on two pairs represented by $l\pm s$, with $l$ also a signed coordinate vector of length four, perpendicular to $s$. We treat that possibility in §5.

## 4. Support on cycles only

Suppose there is no occupied two-vertex component. Choose any occupied cycle, and normalize by a signed permutation to vertical coordinate 19. Its horizontal coordinates in cyclic order are
$$
 (8,4),(4,8),(-4,8),(-8,4),(-8,-4),(-4,-8),(4,-8),(8,-4).
$$
On the union of the six cycles the graph using differences in $S_{33}-S_{33}$ is **the same** as the one using $S_{32}-S_{32}$, by the checker. Thus the chosen cycle polynomial annihilates $P$ and $D$ separately. This uses the support restriction just obtained; it need not hold against the entire shell 441.

In the norm identity at vertical height 38 only this cycle contributes. The horizontal points lie on a circle. Each nonzero horizontal sum on a circle fixes its two summands up to order: it determines a midpoint and a perpendicular half-chord of prescribed length. Therefore all products on the cycle vanish except possibly those at opposite **horizontal** points. These latter products sum to zero, counting each unordered pair once.

If any of the latter products is nonzero, at least two are. Their four coefficients have a nonsingular Gram matrix because only the two opposite pairings are nonzero. Every other coefficient of the cycle annihilates these four and is isotropic, hence vanishes in their nondegenerate one-dimensional perpendicular. The four occupied vertices, two opposite horizontal pairs, induce either no edges or two disjoint edges of the cycle. No vertex can be isolated in the occupied graph since its coefficient would annihilate $P$. In the matching case either edge polynomial separately annihilates **both** fields. Its endpoint coefficients are perpendicular by the circle argument, and independent by §1. Their integral half-difference gives a common two-term expression as in §2, impossible.

Otherwise the cycle coefficients span a totally isotropic space $E$. Its dimension is exactly two: at most two by isotropy and not one since a fixed isotropic direction cannot annihilate $P$. Remove the common vertical phase and denote the horizontal vector polynomial in $E$ by $C$. Write $D=\sum_h e_{(0,0,h)}D_h$ with horizontal vector polynomials $D_h$. Then $C\cdot D_h=0$ for each $h$. Choose a layer for which $Z\mapsto Z\cdot D_h$ on $E$ is not identically zero; otherwise any nonzero element of $E$ annihilates $D$, impossible by §1.

Restrict the cycle graph to differences of frequencies **within this layer of shell 33**. The full lists are as follows; an axial edge here has squared length 64 and a diagonal edge 32.

| Absolute height | Possible graph |
|---:|---|
| 1 or 4 | four disjoint axial edges |
| 2 | no edges |
| 5 | four disjoint diagonal edges |

Each component polynomial of $C$ in this smaller graph separately annihilates $D_h$, since different components cannot contribute to the same mixed sum. Over the fraction field of horizontal Laurent polynomials the chosen functional on $E$ has a one-dimensional kernel. Therefore every nonzero component polynomial is proportional to $C$ over that field. Since $C$ annihilates both full fields $P,D$, so does every such component (or clear the nonzero denominator). A singleton or dependent pair would again give a fixed isotropic annihilator. Hence a two-term component with independent coefficients in $E$ exists. It contradicts §2, as its half-difference is integral. This exhausts support on the cycles alone.

## 5. The orthogonal two-pair first column

We are left with the axial-edge conclusion of §3. By signed permutations and choice of representatives write
$$
 u=(4,0,0),\qquad v=(0,0,4),\qquad p=u+v,\quad r=u-v .
$$
The two antipodal pairs of $P$ at $\pm p,\pm r$ have perpendicular circular planes: each pair is circular by isotropy, and all signed cross sums are unique within this support. In complex coordinates on their real four-space $V$, we can write
$$
                        P=(a e_p,b e_r),\qquad
                         a,b>0,\quad a^2+b^2=1.
$$

### 5.1 The remaining high projection

For the complex coordinates $(A_1,A_2)$ of $A_V$, orthogonality gives
$$
            a e_{-p} A_1+b e_{-r} A_2+
                      a e_p A_1^*+b e_r A_2^*=0.
$$
The four lists $S_{441}-p,S_{441}-r,S_{441}+p,S_{441}+r$ have no triple intersections. In order $12,13,14,23,24,34$ their intersections are
$$
       T_{441}(v)-u,\quad T_{441}(p),\quad T_{441}(u)-v,\quad
       T_{441}(u)+v,\quad T_{441}(r),\quad T_{441}(v)+u .
$$
The opposite-shift matches on $p$ or $r$ would require high frequencies of type $(8,11,16)$, already excluded in §3. Unmatched entries vanish. Matching lists 1 and 2 pairs coefficients of $A_1,A_2$ at $l+v,l-v$ with ratio $b:-a$. Matching 1 and 4 pairs the coefficient of $A_1$ at $u+t$ with the conjugate coefficient of $A_2$ at $u-t$ in the same ratio. The remaining matches are the conjugates. Thus
$$
       A_V=(b e_v X+b e_u T,\ -a e_{-v}X-a e_u T^*),\qquad
       \operatorname{supp}X\subseteq T_{441}(v),\quad
       \operatorname{supp}T\subseteq T_{441}(u).                    \tag{3}
$$

The four translated sets $T_{441}(v)\pm v,T_{441}(u)\pm u$ are disjoint. Indeed the two-dimensional offsets of squared length 425 have absolute types $(5,20),(8,19),(13,16)$, none with a 4. Each coefficient of the real projection in (3) is isotropic. To see this, use the two polarizations $E_i=(f_{2i-1}-i f_{2i})/\sqrt2$ in the real orthonormal coordinate basis of $V$, so $E_i\cdot\bar E_j=\delta_{ij}$ and $E_i\cdot E_j=0$. A complex coordinate function $Z$ contributes $(Z_q E_i+\overline{Z_{-q}}\bar E_i)/\sqrt2$ at $q$. Thus on $T_{441}(v)+v$ only $E_1,\bar E_2$ can occur, and on $T_{441}(u)+u$ only $E_1,E_2$, with conjugates on the other two sets. Outside the four sets the projection vanishes. Since the full coefficients are isotropic as well, the one remaining scalar coordinate has each coefficient of square zero and is identically zero.

### 5.2 One orientation only

Expand $|A_V|^2=1$:
$$
 1=|X|^2+|T|^2+
         2\Re\left(b^2 e_{u-v} X^* T + a^2 e_{u+v} X^* T^*\right).  \tag{4}
$$
The squared moduli lie on the coordinate planes of zero third and zero first frequency, respectively. Every frequency in the cross terms misses both planes since the first coordinate of an $X$ frequency and the third of a $T$ frequency are never $\pm4$. Hence $|X|^2+|T|^2=1$ and each squared modulus uses only the second coordinate.

If both scalars are nonzero, the width rule implies that all $X$ frequencies have a common first coordinate $i$ and all $T$ frequencies a common third coordinate $j$. The two terms inside the real part and their conjugates lie at four different ordered pairs of first and third coordinates $(\pm(4-i),\pm(4-j))$ with independent signs. Each polynomial is nonzero by the Laurent domain property, contradicting (4). Thus just one scalar is present, a unit monomial.

If necessary conjugate the second complex coordinate on $V$ and interchange $u,v$; this replaces $r$ by $-r$ and turns the $T$-only formula into the $X$-only one. Now $A=e_l(b e_v,-a e_{-v})$ up to a constant phase, where $|l|^2=425,\ l\perp v$. Orthogonality of $D$ to $A$ implies complex orthogonality of $D_V$ to $(b e_v,-a e_{-v})$: in the Hermitian product $A^\dagger D_V$ every frequency has strictly negative height along $l$ since $\sqrt{425}>\sqrt{33}$. Its real part can vanish only if the product itself vanishes.

It follows that $D_V=(a e_v Z,b e_{-v} Z)$ for a Laurent scalar $Z$ on $T_{33}(v)$, since both translates by $\pm v$ are on shell 33. Its squared norm is $|Z|^2$. The remaining real coordinate of $D$ vanishes by the doubled-frequency argument, since $Z$ is on shell 17. Hence $Z$ is a unit monomial. But $P\cdot D=\Re(e_{-u}Z)$ cannot vanish since $|u|^2=16\ne17$. This final contradiction proves the theorem. $\square$

## 6. Exact verification

Run `python3 -IB verify.py` in this directory and compare with [replay.txt](replay.txt). The [checker](verify.py) uses integer arithmetic only. It lists spheres by bounding the first two coordinates by the integer square root and taking both signs of every exact remaining square root. It constructs the full signed difference sets, tests both directions at the isolated edges and all unordered representations of their sums, and checks the six cycles including all layer graphs and induced selections in §4. For §5 it computes the four lists and all intersections, then the shifted sets and their disjointness. The finite checks supplement the analytic argument and do not constitute formal verification.
