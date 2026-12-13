# A path-collapse argument for shells 33 and 2467 in five coordinates

On $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$ use $e_q(x)=\exp(iq\cdot x)$, $S_m=\{q\in\mathbb Z^3:|q|^2=m\}$, and
$$
                       T_m(s)=S_{m-|s|^2}\cap s^\perp,
$$
with negative shells empty. A shell-$m$ field has Fourier support in $S_m$. Rank means the dimension of its fixed real span, equivalently the real span of the real and imaginary parts of its Fourier coefficients.

## 1. The classification and application

**Theorem.** Suppose real fields $D,B$ in $\mathbb R^5$ on shells 33 and 2467 satisfy
$$
    D\cdot B=0,\quad |D|^2=1-d^2,\quad |B|^2=1-b^2,
                         \qquad \operatorname{rank}D\ge4,              \tag{1}
$$
pointwise for real scalar fields $d$ on shell 1 and $b$ on shell $j\in\{1,2026\}$. Either scalar may be zero. Then both fields span one fixed four-space $W$, and in complex coordinates there
$$
   D=e_l F,\qquad B=\zeta e_w G,\qquad
   F=C_+e_s+C_-e_{-s},\qquad G=(-F_2^*,F_1^*),                        \tag{2}
$$
where $C_\pm\in\mathbb C^2$ are independent, $|\zeta|=1$, $l\in T_{33}(s)$, $w\in T_{2467}(s)$, and $s$ is a signed permutation of $(1,0,0),(2,-2,0)$ or $(4,1,0)$. A star means conjugation of values, reversing frequencies. One has $|F|^2=1-d^2$, and exactly one of these alternatives holds:

1. $d=b=0$, with $C_+,C_-$ Hermitian perpendicular.
2. $|s|^2=1$, $d$ is nonzero on $\{\pm s\}$ and supported there, $j=1$, and $b=\pm d$.

Conversely the forms (2) under these conditions satisfy (1). Indeed the frequencies are on the indicated shells by transversality, the two factors are Hermitian perpendicular of equal norm, and independence yields rank four since the positive-center coefficients and their conjugates span complementary planes. The nonunit alternative is genuine. For $0<\delta<1$ take $s=(1,0,0)$, $l=(0,4,4)$, $w=(0,21,45)$,
$$
       d=b=\delta\cos x_1,\qquad
       F=(\sqrt{1-\delta^2}\cos x_1,\ \sin x_1).
$$

**Application.** A pointwise orthonormal real frame in $\mathbb R^9$ on the five shells $32,33,441,2466,2467$ cannot have singleton columns on both $32,441$, nor on both $32,2466$. A singleton has support exactly one antipodal pair. No other singleton cases or global dimension obstruction are asserted here.

The proof of the classification is self-contained. It extends the [two-term projection method in five coordinates](https://github.com/blakestone-x/math/blob/66e2d9fdffd8275c96a2d818e47476ae1ee4864f/stochastic-wall-transport/five-shell-low-triple-sharp-six-2404/theorem.md) to variable norms. The application uses two earlier singleton statements specified in §6.

## 2. Path collapse

Use the bilinear extension of the real dot product on coefficient spaces; opposite coefficients are conjugate. A totally isotropic subspace (all pairings zero) has at most half the ambient complex dimension and intersects its conjugate trivially by positivity of $z\cdot\bar z$ for $z\ne0$. In (1), each coefficient of $B$ is isotropic by comparing at its doubled frequency: the decomposition is unique by strict convexity and the scalar defect has strictly smaller radius. Also $B$ cannot vanish identically since a real scalar on a positive shell cannot have square one by this same doubling argument. No nonzero isotropic vector can annihilate $D$ identically, since its fixed real span has codimension at most one.

On $S_{2467}$ join distinct points with difference in $S_{33}-S_{33}$. The full [integer check](verify.py) gives the following components, with representatives up to signed permutations. The last row is in path order.

| Count | Vertices |
|---:|---|
| 24 | $(17,33,33)$ |
| 24 | $(37,33,3),(33,37,3)$ |
| 24 | $(-9,19,45),(-1,21,45),(1,21,45),(9,19,45)$ |

Each component polynomial is separately perpendicular to $D$ because mixed sums cannot repeat between components. Isolates therefore vanish. For **any two** distinct vertices within an edge or path their sum has just one unordered representation on the full high shell and has squared length greater than $4\cdot2026$. Thus the coefficients within each component pair to zero by (1) and span a totally isotropic space of dimension at most two.

Fix a component $C$ with a nonzero coefficient $B_x$. For each signed $q\in S_{33}$ at most one $x'\in C$ has $x'+q$ repeated among $C+S_{33}$, and when repeated the sum has exactly two representations. The number of signed $q$ with one such collision is four for a two-point component and sixteen for a path.

Choose $q$ with $B_x\cdot D_q\ne0$, possible by rank. Then $x+q=y+r$ for another vertex $y$ and low frequency $r$, with $B_y\cdot D_r\ne0$ by cancellation. The functional given by $D_q$ annihilates every coefficient of the component except $B_x$, and the one given by $D_r$ annihilates all except $B_y$, by the just-stated uniqueness for each fixed signed low point. Thus $B_x,B_y$ are independent and every other coefficient of this component vanishes, being annihilated by two independent functionals on their two-dimensional span. This also covers paths with only some coefficients initially present. Each occupied component therefore supplies exactly one edge, and
$$
                    (H_+e_s+H_-e_{-s})\cdot D=0                     \tag{3}
$$
after removal of the common center, with independent coefficients spanning a totally isotropic plane $E$. The half-difference $s$ has one of the three types from §1.

## 3. The one-dimensional remainder of $D$

The plane $E$ and its conjugate span the complexification of a real four-space $W$. Choose a Hermitian orthonormal basis of $E$ and identify $\mathbb C^2$ with $W$ by sending a coordinate vector to $(U+\bar U)/\sqrt2$ for its lift $U$ in $E$. The real inner product becomes the real part of the Hermitian product. If $h_\pm$ are the coordinates of $H_\pm$ and $Z_q$ the coefficients of the complex coordinates of $D_W$, equation (3) reads
$$
         \sum_{q\in S_{33},\ \sigma=\pm} Z_q^\dagger h_\sigma
                                            e_{\sigma s-q}=0.
$$
Collisions require a pair of points $t\pm s$ with $t\in T_{33}(s)$, by equality of their lengths. No point can play both roles by its height along $s$. The two coefficients annihilate $h_-,h_+$ respectively and their remaining two products sum to zero. All other coefficients annihilate both basis vectors. Consequently
$$
 D_W=F_0 L,\qquad F_0=A_+e_s+A_-e_{-s},\qquad
                  \operatorname{supp}L\subseteq T_{33}(s),
$$
with $A_\pm$ the independent columns of the inverse Hermitian transpose of $(h_+,h_-)$ with the second column negated. The scalar $L$ is nonzero by rank.

Let $r$ be the last real coordinate of $D$, on shell 33. Write $S=|s|^2$ and
$$
           1-d^2=r^2+\big(c+\gamma e_{2s}+\bar\gamma e_{-2s}\big)|L|^2,
                 \qquad c=|A_+|^2+|A_-|^2>2|\gamma| .              \tag{4}
$$
The strict inequality follows from independence and Cauchy–Schwarz. We use that nonzero scalar Laurent polynomials multiply without vanishing, so maximal heights add in any direction. Thus a scalar of positive constant modulus is a monomial times a constant. Also for **each** $s$ in §1, $T_{33}(s)-T_{33}(s)$ omits all points of squared length four, by the checker.

If $\gamma=0$, doubling any occupied frequency of $r$ contradicts (4), since both other squares have smaller support radii. Thus $r=0$. Doubling any occupied frequency of $d$ is then impossible by the difference test. Hence $d=0$ and $L$ is a monomial.

Suppose $\gamma\ne0$. First take $S>1$, or $S=1$ with $d$ having only zero height along $s$ (including $d=0$). Every frequency of $d^2$ has absolute $s$-height strictly less than $S$; for $S=8,17$ the bounds are 4 and 8 respectively. Therefore $r$ has extreme heights $\pm S$. An intermediate layer would make the second-highest height $h$ nonnegative by reality. The product of this layer with the top one would contribute a nonzero layer at $S+h$ in $r^2$, strictly between the defect bound and $2S$ with no other contribution. Thus
$$
 r=e_s R+e_{-s}R^*,\qquad
 \operatorname{supp}R\subseteq T_{33}(s),\qquad R^2=-\gamma|L|^2.
$$
The equation at height $2S$ gives the last identity. The remaining equation becomes $1-d^2=(c+2|\gamma|)|L|^2$. The difference test forces $d=0$ again. But then $R^2$ is a nonzero constant, impossible on the positive shell $33-S$.

There remains $S=1$ with an occupied $d$ mode at $s$ or $-s$. Now $r$ has heights at most one in absolute value, and zero height is absent from $S_{33}$ for this coordinate (33 is not a sum of two squares, also checked directly). Thus $r=e_s R+e_{-s}R^*$ as before, allowing $R=0$. In (4) the right-hand side has no layer of height one. Writing $d=d_s e_s+\bar d_s e_{-s}+d_0$ by heights, this gives $2d_s d_0=0$, hence $d_0=0$. At the top and central heights,
$$
 R^2=-\gamma |L|^2-d_s^2,\qquad
 2|R|^2=1-2|d_s|^2-c|L|^2.
$$
Consequently $z=|L|^2$ satisfies
$$
                 (1-2|d_s|^2-cz)^2=4|\gamma z+d_s^2|^2 .
$$
This real quadratic is nontrivial since $c^2>4|\gamma|^2$. Its finite root set and connectedness of the torus make $z$ constant. Thus $R^2$ is constant, forcing $R=0$ since its shell is positive. Again $L$ is a nonzero monomial.

In every case $D$ lies in $W$ and spans $W$ by rank. Absorb the monomial coefficient into $F_0$ to get $D=e_l F$ as in (2). Its support consists of both pairs represented by $l\pm s$: the coefficients are independent and $l,s$ are nonzero and perpendicular.

## 4. All the high edges together

Apply §3 to every occupied edge of $B$. Each four-space must be $W$, the span of $D$. Each edge offset is $\pm s$: for the same two pairs of $D$, choosing representatives and order can give only $\pm s$ or $\pm l$ as half-difference, and $33-S\in\{32,25,16\}$ misses $\{1,8,17\}$. Moreover the plane of the edge coefficients must be $E$ or $\bar E$: the complexified real coefficients of $D$ at $l\pm s$ span $E$, and those at $-l\pm s$ span $\bar E$. These are the only two choices since the half-difference has squared length $S$.

Opposite components are distinct by the census and their coefficients are conjugates. Orient each occupied edge together with its negative by choosing the one in $E$ and ordering its endpoints at $w'\pm s$. In the fixed complex coordinates on $W$ the pair of edges thus contributes
$$
                      e_{w'}(U_+ e_s+U_-e_{-s}),
                              \qquad w'\in T_{2467}(s),
$$
with independent $U_\pm$ (including the coordinate normalization). Equation (3) says exactly that the two-term factor is Hermitian perpendicular to $F$: the bilinear product of an $E$-valued edge with the real field reads the conjugate coordinates of $D$. Hence it is proportional over the Laurent fraction field to $G=(-F_2^*,F_1^*)$. This proportionality is constant. Indeed $G$ too has independent coefficients at $\pm s$; in their basis $G$ has coordinates $(e_s,e_{-s})$. Vanishing of the determinant at $2s,-2s,0$ forces the other two-term coefficient matrix to be diagonal with equal diagonal entries.

Thus $B=G Z$ on $W$ for a nonzero scalar $Z$ on $T_{2467}(s)$, and
$$
                         1-b^2=(1-d^2)|Z|^2 .                   \tag{5}
$$
If $d=0$, the following squared lengths of integral half-differences of points in $T_{2467}(s)$ exclude both 1 and 2026:

| $S$ | Squared lengths |
|---:|---|
| 1 | $0,288,441,1233,2025,2178,2466$ |
| 8 | $0,9,2450,2459$ |
| 17 | $0,425,2025,2450$ |

Therefore doubling any occupied $b$ frequency is impossible. We obtain $b=0$ and $Z=\zeta e_w$ of unit modulus.

If $d\ne0$, §3 gave $S=1$ and $d=d_s e_s+\bar d_s e_{-s}$ with $d_s\ne0$. Since $|Z|^2$ has only zero height along $s$, (5) forces $b$ to have extreme heights $\pm1$. Its zero-height part vanishes by comparison at height one as for $d$ in §3. Write $b=e_s\beta+e_{-s}\beta^*$ with $\beta$ on $T_j(s)$. Then
$$
         \beta^2=d_s^2|Z|^2,\qquad
           1-2|\beta|^2=(1-2|d_s|^2)|Z|^2.
$$
Taking absolute values in the first and substituting gives $|Z|^2=1$. Hence $\beta=\pm d_s$, a nonzero constant requiring $j=1$, and $b=\pm d$. Again $Z=\zeta e_w$. This proves the classification. $\square$

## 5. Orthogonality to the unit branch

Suppose first that $d=b=0$. Let $U$ be any shell-$m$ field in the same five-space perpendicular to $D$ and $B$, for $m=441$ or $2466$. Choose a unitary basis of $W$ using the perpendicular coefficients of $F$, absorbing constant phases, so that
$$
     D=\delta e_l(\alpha e_s,\rho e_{-s}),\qquad
     B=e_w(\rho e_s,-\alpha e_{-s}),\qquad
               \alpha,\rho>0,\quad\alpha^2+\rho^2=1,\quad |\delta|=1 .
$$
The formula for $B$ follows since a unitary change preserves the perpendicular line, and the two coefficients of the factor are matched as in §4. A common phase on both coordinates lets the arbitrary constant phase appear on $D$.

The projection of $U$ to $W$ necessarily has the form
$$
    U_W=(\alpha e_s X+\alpha e_w T,\ \rho e_{-s}X+\rho e_w T^*),
        \qquad
        \operatorname{supp}X\subseteq T_m(s),\quad
        \operatorname{supp}T\subseteq T_m(w).
$$
Indeed, writing the coordinates as $U_1,U_2$, the terms in twice the product with $B$ are $\rho e_{-w-s}U_1,-\alpha e_{-w+s}U_2$ and their conjugates. Neither initial term can meet its own conjugate list, since translating $S_m$ by opposite frequencies of squared length $2467>m$ gives disjoint sets. Thus no triple is possible. Matching the first two terms pairs the coefficients at $s+x,-s+x$ in ratio $\alpha:\rho$, while matching the first with the conjugate second pairs the coefficient at $w+t$ with the conjugate coefficient at $w-t$ in the same ratio. This gives the formula including all sign choices and zero terms.

By integer enumeration $T_m(w)$ is empty except possibly for $m=2466,S=1$, when it is $\{0\}$. In this case $T$ is constant. Perpendicularity to $D$ gives
$$
   0=\Re\big[\bar\delta(e_{-l}X+
                \alpha^2 e_{w-l-s} T+\rho^2 e_{w-l+s} T^*)\big].
$$
The last two frequencies and their negatives are four distinct nonzero-height points along $s$, since $w-l\perp s$ and $w\ne l$. The first term has only height zero. Thus $T=0$ also in this case.

We have $\Re(\bar\delta e_{-l}X)=0$, so $X=i\delta e_l f$ with real $f$. A frequency $q$ of $f$ requires $l\pm q\in T_m(s)$, hence $|q|^2=m-33$. Consequently
$$
                     |U|^2=f^2+K^2,                             \tag{6}
$$
where $K$ is the one real coordinate on $W^\perp$, on shell $m$. No constant-length assumption on $U$ entered this argument.

## 6. Two singleton rows in nine coordinates

A singleton on shell $a$ is a circle $C$ at a frequency $p\in S_a$ in a fixed real plane by unit norm. A perpendicular column on shell $m\ne a$ projects to this plane as $h JC$ with $J$ the quarter turn. Applying the Laplace equation in the rotating basis gives $-\Delta h=(m-a)h$ and $p\cdot\nabla h=0$. In particular the projection vanishes for $m<a$. Two singletons from different shells therefore have perpendicular planes.

Suppose the singleton labels are 32 and $a=441$ or $2466$. These are the only singletons by the [nine-coordinate three-singleton exclusion](https://github.com/blakestone-x/math/blob/635fea4d3441e032719acc5c7b16b649b3ee048b/stochastic-wall-transport/five-shell-three-dimensional-descent-2358/theorem.md). Remove their planes, leaving a fixed real five-space. Denote the projections there of the columns on 33 and 2467 by $D,B$, respectively. The first column projects only onto the shell-32 plane among the removed planes, with multiplier $d$ on shell 1. The second projects only onto the shell-$a$ plane, with multiplier $b$ on shell $2467-a$, because $T_{2467}(p)$ is empty for every $p\in S_{32}$. Thus (1) holds, including perpendicularity because the removed projections lie in different planes. Also $\operatorname{rank}D\ge4$: otherwise the [singleton lifting theorem](https://github.com/blakestone-x/math/blob/4211588b57bfefd784edb5c1c4de8f946ebbeb3e/stochastic-wall-transport/five-shell-singleton-lifting-2362/theorem.md), applied to the shell-32 singleton and the shell-33 column whose residual is precisely $D$, gives a third singleton or a frame with a third singleton preserving the other one, contradicting the same nine-coordinate exclusion.

Let $U$ be the projection to this five-space of the remaining column. Its removed components have the following real scalar squares, using independent names for different rows.

| Other singleton $a$ | Shell $j$ of $b$ | Shell $m$ of $U$ | $1-\lvert U\rvert^2$ |
|---:|---:|---:|---|
| 441 | 2026 | 2466 | $h_{2434}^2+h_{2025}^2$ |
| 2466 | 1 | 441 | $h_{409}^2$ |

In the **unit branch** $d=b=0$, so $U$ is perpendicular to both $D,B$. By (6) the total norm is a sum of scalar squares on shells $2466,2433,2434,2025$ in the first row and $441,408,409$ in the second. Such a sum cannot equal one: double an occupied frequency of the largest occupied shell to obtain a nonzero coefficient with no other contribution by strict convexity; if none is occupied the sum is zero.

The **nonunit branch** is impossible in the first row because §4 requires $j=1$, whereas this row has $j=2026$. In the second row the remaining column is on **441**, so it has no projection to the higher singleton plane on 2466. Since the column on 2467 has no projection on the singleton plane on 32, we still have $B\cdot U=0$. We do **not** assume $D\cdot U=0$.

Every frequency of $B^\dagger U_W$ in the coordinates (2) has strictly negative height along $w$, since $s\perp w$ and $|w|^2=2466>441$. Thus the vanishing real part forces $G^\dagger U_W=0$. For $G=(-F_2^*,F_1^*)$ this is the determinant equation making $U_W=F X$ over the Laurent fraction field. In fact $X$ is Laurent: apply the inverse of the constant matrix $(C_+,C_-)$ and remove $e_s$ from the first coordinate. The second coordinate after inversion is $e_{-s}X$. Thus both shifts of every frequency of $X$ must lie on shell 441, giving $\operatorname{supp}X\subseteq T_{441}(s)$. But $s$ is a coordinate unit vector and 440 is not a sum of two squares: the prime 11 divides 440 just once, whereas reducing a sum of two squares modulo 11 would force both entries divisible by 11. So $U_W=0$. Only the real scalar on shell 441 and $h_{409}$ remain in the norm, again impossible. This proves the application. $\square$

## 7. Exact replay

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The [checker](verify.py) lists integral spheres by scanning the first two coordinates up to both signed integer square-root bounds and testing the remaining exact square with both signs. It constructs every graph component, checks the complete signed-permutation orbits against those components, and tests all within-component sums against the entire high shell. For each component it counts the multiplicity of every mixed key, then for each signed low frequency counts all its high vertices with repeated keys. After the path collapse every half-difference is represented by one of the three offsets tested, and all carrier and layer checks are invariant under simultaneous signed coordinate permutations. Both signs of every carrier are retained. The arithmetic includes 96 third-field combinations and all twelve possible singleton directions on 32. This is an integer supplement to the proof, not formal verification.
