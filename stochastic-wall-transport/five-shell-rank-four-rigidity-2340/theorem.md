# Four-dimensional rigidity at shell 32 and the two-singleton stratum

## 1. Results

On the standard torus $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$, write $e_p(x)=\exp(i p\cdot x)$. A field **on shell** $t$ satisfies $-\Delta F=tF$ componentwise, equivalently has support in $|p|^2=t$ in integral Fourier coordinates. We allow the zero field unless excluded. A singleton has exactly one antipodal frequency pair. Inner products of real fields are always pointwise. Identify a fixed real four-space with $\mathbb C^2$ by an orthogonal isometry, with real inner product $\operatorname{Re}(\bar z_1 w_1+\bar z_2 w_2)$.

**Four-space theorem.** Suppose $P:\mathbb T^3\to\mathbb R^4$ is a nonsingleton unit field on shell 32. For $T=2466$ or $2467$, let $Y:\mathbb T^3\to\mathbb R^4$ be on shell $T$ and let $h_s$ be real scalar fields on shells $T-s$, for $s\in\{33,441,2466\}$ with $s<T$. Suppose
$$
                 P\cdot Y=0,\qquad |Y|^2+\sum_s h_s^2=1. \tag{1}
$$
Then all $h_s=0$, and in suitable fixed coordinates, for some $a,b>0$ with $a^2+b^2=1$ and constant $|\lambda|=1$,
$$
 P=(a e_v,b e_{-v})e_u,\qquad Y=\lambda(b e_v,-a e_{-v})e_w, \tag{2}
$$
where $u,v,w$ are integral, $u,w$ are both perpendicular to $v$, and
$$
\begin{array}{c|ccc}
 T & |u|^2 & |v|^2 & |w|^2\\ \hline
 2466 &16&16&2450\\
 2467 &24&8&2459
\end{array}
$$
In particular $P$ has exactly two antipodal pairs; the absolute dot product between representatives is 0 for $T=2466$ and 16 for $T=2467$. In the coordinates of (2), the only unit single-shell fields in this four-space perpendicular to both $P$ and $Y$ are $\pm iP$ and $\pm iY$. Thus **no third distinct shell** is possible within this four-space.

**Eight-coordinate corollary.** Let five real pointwise orthonormal fields on shells $32,33,441,2466,2467$ take values in $\mathbb R^8$. If exactly two are singletons, one of those two is the shell-32 column.

This is a restriction on one support stratum, not an unrestricted dimension-nine bound, an existence claim, or a reduction from heat transport. It is independent of the earlier [unrestricted dimension-eight lower bound](https://github.com/blakestone-x/math/tree/107a6f14252092e3bc2f1ef0fe47844537ea5ea8/stochastic-wall-transport/sharp/driver-support/eight-driver-lower). The four-space statement allows *arbitrary* scalars on the indicated shells without additional transversality restrictions.

## 2. Preliminary facts

Complexify real vector coefficients using the **bilinear** dot product. A real field has conjugate coefficients at opposite frequencies. For a complex scalar polynomial $Z$, write $Z^*$ for conjugation of values, reversing frequencies. Laurent polynomials form a domain. A polynomial of constant modulus one is a single monomial times a constant phase: choosing a direction giving distinct projections, the maximal and minimal frequencies produce an uncancelled extremal difference in $ZZ^*$ if they differ.

If a sum of squares of real scalar fields on positive shells is one, some frequency must be shared between two nonzero fields on the largest occupied shell. Otherwise at twice any occupied frequency $q$ there, the coefficient is one nonzero square, since equality in the triangle inequality forces both summands to be $q$. If there are no nonzero fields the sum is zero. We will call this the **scalar test**. In particular it rules out pairwise distinct shells, or disjoint supports among fields sharing the same shell.

A unit vector field on one positive shell has isotropic coefficients: at $2p$ only $p+p$ contributes, so $P_p\cdot P_p=0$. Each nonzero such coefficient spans with its conjugate the complexification of a real plane, since its real and imaginary parts have equal positive length and are perpendicular. If two nonantipodal supported frequencies have a unique unordered representation of their sum, their coefficients are perpendicular. Two pairs alone therefore use four real coefficient directions, with orthogonal circular motions on fixed orthogonal planes. Here and throughout, uniqueness is for a nonzero sum.

## 3. The support of a unit shell-32 map into four-space

**Lemma.** Such a nonsingleton $P$ spans the four-space by its coefficients. It is either supported on two pairs, or on the eight vertices
$$
            \{\pm e\pm f\pm g\},\qquad
    e=(0,4,0),\quad f=(2,0,2),\quad g=(2,0,-2),                \tag{3}
$$
up to coordinate permutations.

*Proof.* The signed frequencies are permutations of $(\pm4,\pm4,0)$, giving six antipodal lines. In a repeated nonzero sum the four summands involved across the two distinct unordered representations must use four different lines. Indeed doubling is unique, opposite summands in one representation give zero, and opposite summands across the two would imply $|2p+q|=|p|=|q|$ and hence $q=-p$. Reducing the four-term relation divided by 4 modulo 2 shows that every zero-coordinate position occurs an even number of times. There are just two lines per zero position, so the counts are $2,2,0$ in some order.

Three pairs would thus use six real directions. With four pairs only the displayed box pattern can admit a repeated sum, and without repetition eight directions would be needed. With five pairs the line whose zero-coordinate position occurs only once cannot participate in a repetition. Its plane is orthogonal to the other four pairs. The latter would have constant positive norm in at most two real coordinates, impossible by the monomial argument.

We exclude all six pairs next. A **face** here consists of the frequencies with one given coordinate equal to $+4$ or $-4$. Its four coefficients are isotropic; adjacent vertices of the square of four points have perpendicular coefficients, and the two diagonal dot products sum to zero. This follows by taking extreme sums in the fixed coordinate: only that face can contribute. Thus either its diagonal dot products are both nonzero, in which case its Gram matrix has rank four, or the face spans a totally isotropic space. The same dichotomy holds on each four-vertex face of (3) normal to one of $e,f,g$, by the identical extreme-sum argument.

In complexified real four-space a totally isotropic subspace has dimension at most two and extends to such a plane. Indeed a nonzero isotropic line gives a real two-plane as above and we can choose a second isotropic line in its real orthogonal complement. A maximal isotropic plane $E$ is its own bilinear perpendicular and has $\mathbb C^4=E\oplus\bar E$, by positivity of the Hermitian norm.

If every face of the six-pair support is isotropic, choose maximal isotropic planes $E_x,E_y,E_z$ containing the respective positive faces and take their conjugates for the negative faces. Every choice of signs on any two axes shares a vertex. In particular $E_y$ meets both $E_x$ and $\bar E_x$ in lines and is their direct sum within these spaces, say $E_y=L_y\oplus\bar M_y$ with $L_y,M_y\subset E_x$. Here $M_y$ is the Hermitian orthogonal complement of $L_y$ in $E_x$. Similarly $E_z=L_z\oplus\bar M_z$. A nonzero intersection of $E_y$ and $E_z$ forces $L_y=L_z$ or $M_y=M_z$, either of which gives $E_y=E_z$. This contradicts $E_y\cap\bar E_z\ne0$.

Otherwise take a full-rank positive $x$-face, after relabeling. For signs $\sigma,\tau$ let $A_\sigma,B_\tau,C_\tau$ be the coefficients at $4(1,\sigma,0)$, $4(1,0,\tau)$, $4(0,1,\tau)$ respectively. The planes $E_{\sigma\tau}=\operatorname{span}(A_\sigma,B_\tau)$ are maximal isotropic, and $E_{\sigma\tau}$ and $E_{-\sigma,-\tau}$ are complementary. By adjacency in the $y$- and $z$-faces, $C_\tau$ belongs to both $E_{+,\tau}$ and $\overline{E_{-,-\tau}}$.

For complementary maximal isotropic planes $E,F$, if $E\cap\bar F\ne0$ then $E=\bar F$. Indeed $F$ is the graph of a map $L:\bar E\to E$ in $E\oplus\bar E$, and isotropy says that $(z,w)\mapsto (Lz)\cdot w$ on $\bar E$ is alternating. A nonzero element of $\bar E\cap F$ gives a nonzero kernel, so this two-dimensional alternating form vanishes; the pairing is nondegenerate, hence $L=0$.

Consequently $E_{+,\tau}=\overline{E_{-,-\tau}}$ for both signs. Intersecting the relations (and their conjugates) shows $A_+$ proportional to $\bar A_-$ and $B_+$ proportional to $\bar B_-$. The two coefficient pairs therefore give orthogonal real planes. Writing $\xi=4x_1,\eta=4x_2,\zeta=4x_3$ and choosing complex coordinates on them, $P$ takes the form
$$
 P=\big(e^{i\eta}(A(\xi)+C(\zeta)),\ e^{i\zeta}(B(\xi)+D(\eta))\big),
$$
where each scalar involves only the powers $\pm1$ of its variable, and $A,B$ are nonzero. This follows from $C_\tau\in\operatorname{span}(A_+,B_\tau)$ and reality. The mode $2\zeta$ of the norm forces $C$ to have at most one term, since only $|C|^2$ contributes. A single nonzero term would give uncancelled mixed $\xi,\zeta$ modes in $A C^*+A^* C$, impossible. Likewise $D=0$, contrary to the presence of both $C_\tau$. This excludes six pairs.

For the box at least one face has rank four: otherwise any two nonopposite vertices, sharing a face, have perpendicular coefficients, again requiring eight real directions. This also proves the asserted span in every remaining nonsingleton case. $\square$

## 4. The high-shell matching

Let $S=\operatorname{supp}P$. In the **entire** signed shell $T$, join $q$ to a distinct $q'$ if $q-q'\in S-S$. The finite geometry needed here is given below, with an exhaustive integer check in §8. For a two-pair support choose representatives $p,r$ with $p\cdot r\ge0$, called orthogonal if zero and oblique if 16. For each row the graph has maximum degree at most one. Entries count **vertices** according to the squared length of their unique edge, or list isolates.

| Support | $T$ | Isolates | 32 | 64 | 128 |
|---|---:|---:|---:|---:|---:|
| Orthogonal | 2466 | 656 | 0 | 48 | 16 |
| Orthogonal | 2467 | 168 | 0 | 0 | 0 |
| Oblique | 2466 | 704 | 0 | 0 | 16 |
| Oblique | 2467 | 160 | 8 | 0 | 0 |
| Box | 2466 | 616 | 0 | 72 | 32 |
| Box | 2467 | 152 | 16 | 0 | 0 |

In $P\cdot Y=0$ terms from different components of this matching cannot interact: equality of sums $p+q=p'+q'$ with $q\ne q'$ would be an edge. Thus the restriction of $Y$ to each edge or isolate remains perpendicular to $P$, as a complexified field, even if one coefficient on an edge is zero. Isolates vanish by the full span in §3.

## 5. Excluding the box

A box edge difference of squared length 128 couples only an antipodal pair of $P$ frequencies, by equality in the diameter bound. Each of the two $Y$ coefficients must be perpendicular to all but at most one of the eight $P$ coefficients. Deleting any one still leaves a full spanning face, since a full face and its opposite both have rank four. Thus this type vanishes.

Suppose $q-q'=2d$ where $d$ is a signed box axis ($e,f$ or $g$ with either sign). Write $P=e_d A+e_{-d}B$ by demodulating the two faces, and the restricted high field as $e_{q-d}(e_d C+e_{-d}D)$ for constant complexified vectors $C,D$. The extreme terms require $C$ perpendicular to the positive face, $D$ to the negative one. Full faces force zero. Otherwise the two face spans are complementary maximal isotropic planes $E,\bar E$: each is isotropic by §3 and they together span four dimensions. Thus $C\in E,D\in\bar E$.

Apply the pointwise orthogonal operator with multipliers $e_{-d}$ on $E$ and $e_d$ on $\bar E$. It preserves the bilinear pairing and is real since the two multipliers are conjugate. The transformed fields are $A+B$ and $e_{q-d}(C+D)$. The former has unit norm and exactly two antipodal pairs on the rectangle of the other two axes; each sign combination occurs, as nonzero contributions from $E,\bar E$ cannot cancel. These coefficients span four-space, forcing $C+D=0$, hence $C=D=0$.

For $T=2467$ these cases exhaust the matching: the only differences are $\pm2f,\pm2g$. For $T=2466$ the only remaining differences are $\pm2f\pm2g$, that is, signed vectors $(8,0,0)$ or $(0,0,8)$ up to sign. Suppose at least one corresponding coefficient is nonzero. For an edge with $q-q'=2\sigma f+2\tau g$ the coefficient $Y_q$ must be perpendicular to the entire $\sigma f$-face and the entire $\tau g$-face: a frequency on either of these faces cannot be translated further in that direction to match a frequency of $P$. Similarly $Y_{q'}$ is perpendicular to both opposite faces. Thus both face families are isotropic, with complementary opposite planes, say $E_\pm$ for the $f$-faces and $F_\pm$ for the $g$-faces.

Each $E_\sigma\cap F_\tau$ is a line: the two faces share vertices, and $E_\sigma$ must meet both complementary $F$ planes. Opposite lines are conjugate. The lines with signs $++$ and $+-$ and their conjugates give two orthogonal real planes, since each of the first pair shares a face plane with either sign of the other. Orient the complex coordinates so that the $++$ line contributes frequencies with first coordinate $+4$, and $+-$ those with third coordinate $+4$ (the other two lines contribute their conjugates). The same face constraints on each $Y_q$ place it in the corresponding line, and the condition $|q|^2=|q'|^2$ gives the same signed coordinate of magnitude 4. In these coordinates
$$
 \begin{aligned}
 P&=(e^{4ix_1}A(x_2),\ e^{4ix_3}B(x_2)),\\
 Y&=(e^{4ix_1}C(x_2,x_3),\ e^{4ix_3}D(x_1,x_2)),
 \end{aligned}
$$
where $A,B$ have just the powers $\pm4$ and $C,D$ are on the planar circle of squared radius $2466-16=2450$. The absolute coordinate pairs on this circle are $(7,49),(35,35),(49,7)$.

In $\operatorname{Re}(A^* C+B^*D)=0$ the two summands have disjoint supports, because the circle has no zero coordinate. In $A^*C+AC^*=0$, the shifts by $\pm4$ in the second coordinate of distinct circle modes cannot collide: at a fixed third coordinate the two second coordinates are opposite with magnitude at least 7. Hence for each circle frequency $l$,
$$
                 A^* C_l+A\overline{C_{-l}}=0
$$
as a two-term polynomial identity. If $A,A^*$ are linearly independent, $C=0$; otherwise $A$ is a unit constant times a real function, so by cancellation $C$ is a constant phase times a real field. The same holds for $D$. These possible real fields on shell 2450 have disjoint supports, since the two coordinate planes meet in an axis missing the circle. The other scalars in (1) have distinct lower shells. This violates the scalar test. If all of $Y$ had vanished, the same test would already have finished the proof. The box case is excluded.

## 6. The two-pair computation

Write
$$
 P=(a e_p,b e_r),\qquad a,b>0,\quad a^2+b^2=1,\quad
 u=(p+r)/2,\quad v=(p-r)/2,\quad p\cdot r\ge0.
$$
Here $u,v$ are integral and perpendicular. With $L=e_{-p}Y_1$ and $K=e_{-r}Y_2$, the equation is
$$
                     a(L+L^*)+b(K+K^*)=0.                   \tag{4}
$$
At frequency $l$, the four respective high-shell tests are $l+p,l-p,l+r,l-r$ lying on shell $T$. At most two tests can pass, by the matching, and a single term must vanish. Pair the possible terms, including their conjugate equations at $-l$. We obtain exactly the following necessary form:
$$
          L=iG+bX+bW,\qquad K=iH-aX-aW^*.                   \tag{5}
$$
Here $G,H$ are real on shell $T-32$ perpendicular in frequency to $p,r$ respectively, from the pairs $(L,L^*)$ and $(K,K^*)$. The pair $(L,K)$ gives $X$ and $(L,K^*)$ gives $W$, with
$$
 \begin{array}{lll}
 l\in\operatorname{supp}X:& l\perp v,& |l+u|^2=T-|v|^2,\\
 l\in\operatorname{supp}W:& l\perp u,& |l+v|^2=T-|u|^2.
 \end{array}
$$
These assertions follow by adding and subtracting the two tested squared norms; the coefficient ratios follow directly from (4). The edge squares required are $128$ for $G,H$, $4|v|^2$ for $X$, and $4|u|^2$ for $W$.

In the orthogonal case $T=2467$ all components vanish by §4, contradicting (1). In the oblique case $T=2466$ only $G,H$ are possible. They have disjoint supports: a common frequency would be parallel to a signed $(1,1,1)$ and $2434$ is not three times a square. This too contradicts the scalar test. In the oblique case $T=2467$ only $X$ is possible, since $|v|^2=8, |u|^2=24$.

It remains to simplify the orthogonal case $T=2466$. Choose axes so $u=(0,4,0), v=(0,0,4)$. The frequencies of $G,H$ are of types
$$
              (\pm16,k,k),\quad(\pm16,k,-k),\qquad |k|=33
$$
in some order. Those of $X,W$ have the forms $(x,y-4,0)$ and $(x,0,z-4)$ with $(x,y)$ or $(x,z)$ on the circle of squared radius 2450. At twice a frequency of $G$ or $H$, the last two absolute coordinates are both 66. In $|L|^2+|K|^2$ no term involving $X$ or $W$ can reach both: products within one of these two have a zero coordinate, products between them have the last two coordinates bounded by 53, and products with $G,H$ have one of those coordinates of magnitude 33. The extras in (1) lie on smaller shells before squaring. The two real supports are disjoint, so the doubled-frequency argument forces $G=H=0$.

### The extra scalars must vanish

In either remaining case $|Y|^2$ consists of $|X|^2$ and, if $W$ is available, $|W|^2$ and mixed terms. In the latter case the mixed terms have odd second and third coordinates, since the circle coordinates are odd. They cannot contribute at a doubled frequency. Suppose one of the extra scalars is nonzero and choose a frequency $q$ on the largest occupied extra shell $r_0=T-s$. At $2q$ its nonzero square must be cancelled by a difference between two frequencies of $X$ or two of $W$.

After the common integral shift, such a pair would be $k+q,k-q$ in a plane through zero, with squared radius $R=T-|v|^2$ (the same for $W$ when present). Thus $k$ is integral, $k\cdot q=0$, and $|k|^2=R-r_0$. The squared length of $k\times q$ is $r_0(R-r_0)$. In the orthogonal case this must be a square, since the plane is a coordinate plane. In the oblique case it must be twice a square: the plane is normal to $v$, a signed permutation of $(2,2,0)$, and the cross product is integral. The following entries list $r_0(R-r_0)$ divided by the required factor, in increasing order of $s$. None is a square.

| $T$ | $R$ | Factor | Tested integers |
|---|---:|---:|---|
| 2466 | 2450 | 1 | 41361, 860625 |
| 2467 | 2459 | 2 | 30425, 438629, 1229 |

Hence every extra scalar vanishes.

### A single high carrier

If $W$ is available, the second-coordinate projection of $\operatorname{supp}X$ and the third-coordinate projection of $\operatorname{supp}W$ are contained in
$$
                     J=\{-53,-39,-11,3,31,45\}.
$$
This set misses both 0 and $-J$. The mixed term $a^2 XW$ in the expansion of (5) has second and third coordinates in $J\times J$, disjoint from the other three mixed terms, from the two modulus squares, and from zero. Therefore $XW=0$ in the Laurent domain. If only $W$ survives, conjugate the second complex coordinate and replace $r$ by $-r$, interchanging $u,v$ of equal length. We are left with $X$ alone. It has modulus one; thus $e_u X=\lambda e_w$ is a single monomial times a constant phase. Its support test gives (2), including all the claimed lengths.

## 7. Lower fields and the eight-coordinate corollary

The pair alternatives themselves are nonvacuous. For $T=2466$ take
$(u,v,w)=((0,4,0),(0,0,4),(7,49,0))$, and for $T=2467$ take
$((2,2,4),(-2,2,0),(35,35,3))$. With the stated amplitudes and phase, (2) is a unit orthogonal pair in each case. These are not five-column examples.

Only now, after every $h_s$ has vanished so (1) gives $|Y|=1$ everywhere, do we use the unit normal form (2). The fields $P,Y$ form a pointwise **complex** orthonormal basis of $\mathbb C^2$, not merely a real orthonormal pair. Thus every unit real field $U$ in that four-space perpendicular to both has the form
$$
                         U=i h P+i k Y,\qquad h^2+k^2=1
$$
for real scalar functions $h,k$. If $U$ is on a single shell, these functions are Laurent polynomials by taking real dot products against $iP,iY$. Consequently $h+i k$ is a single monomial times a phase. If constant, the two distinct shells force $U=\pm iP$ or $U=\pm iY$.

Otherwise let $d\ne0$ be the frequency of that monomial. Both $h$ and $k$ have nonzero coefficients at both $d,-d$. In the first complex coordinate of $U$ the candidate frequencies are
$$
                         p\pm d,\qquad r'\pm d,\qquad
                    p=u+v,\quad r'=w+v.
$$
If the two sets do not meet, all four are present, since $a,b>0$. The averages of the squared lengths within the two sets are $32+|d|^2$ and $T+|d|^2$, unequal. If they meet, reversing $d$ if necessary gives $p+d=r'-d$; there cannot be another meeting since $p\ne r'$. The frequencies $p-d$ and $r'+d$ remain present, and
$$
                   |p-d|^2-|r'+d|^2=2(32-T)\ne0.
$$
In either case $U$ cannot lie on a single shell. This proves the four-space theorem.

For the corollary, assume neither singleton is on shell 32. Each singleton on shell $s$ is a unit circular motion $S_p$ in a fixed plane, by the coefficient calculation in §2. The two planes are orthogonal since the signed sums from distinct singleton shells are unique. An orthogonal field on another shell $t$ projects to the first plane as $h_s J S_p$ where $J$ is a quarter-turn and $h_s$ a real scalar. Separating the two components of the Laplace equation gives
$$
                   -\Delta h_s=(t-s)h_s,\qquad p\cdot\nabla h_s=0.
$$
In particular projections to higher singleton planes are zero. A shell-441 field cannot project to a shell-33 singleton plane either, since no integral $p,q$ with $|p|^2=33$, $|q|^2=408$, $p\cdot q=0$ exist (see §8).

Thus $P$ on shell 32 is a nonsingleton unit field in the fixed residual four-space, and each nonsingle high shell supplies a $Y$ satisfying (1), by orthogonality to $P$ and the norm identity. In each mixed row below the remaining low field $U$ lies entirely in this same four-space by the projection facts, is unit, and is therefore perpendicular to $Y$ there.

| Two singleton shells | High $Y$ shells | Remaining low $U$ | Contradiction |
|---|---|---|---|
| 33,441 | 2466 and 2467 | none | incompatible absolute dot products 0 and 16 for the same $P$ |
| 33,2466 | 2467 | 441 | lower-field conclusion |
| 33,2467 | 2466 | 441 | lower-field conclusion |
| 441,2466 | 2467 | 33 | lower-field conclusion |
| 441,2467 | 2466 | 33 | lower-field conclusion |
| 2466,2467 | none | 33 and 441 | cofactor parity below |

In the last row the three low columns form an orthonormal triple in a fixed real four-space. Their signed three-by-three minors form a unit normal $N$ by determinant expansion and Cauchy–Binet. Thus the sum of the four column outer products is the identity. Translation by $(\pi,\pi,\pi)$ acts on each pure column by $(-1)^t$ because coordinate sums have the parity of squared length. By multilinearity $N$ has even parity, since $32+33+441$ is even. No frequency of $N$ can have squared length greater than 441: at twice a maximal such frequency its coefficient outer square would be nonzero and uncancelled. But parity now excludes all its frequencies on shell 441 as well. At twice any occupied shell-441 frequency, the corresponding column's nonzero outer square has no possible cancellation. Here a complex nonzero vector has nonzero bilinear **outer** square even when isotropic, by any nonzero diagonal coordinate square. This proves the last contradiction and the corollary. $\square$

## 8. Finite checks and scope

The [integer checker](verify.py) and [expected output](replay.txt) require no third-party modules. For example, in Bash with Python 3.9 or later and assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

For every shell the checker loops over each integer first coordinate from minus to plus the integer square root of the squared radius, then similarly over the second coordinate using the remainder. Both signs of an integral last root are included, with sets removing a possible duplicate at zero. This gives respectively 12, 48, 270, 720 and 168 signed vectors on the five main shells. It checks the 33-to-441 projection exclusion and all 63 nonempty subsets of the six antipodal lines on shell 32 for the repeated-sum condition. For each of the three orthogonal two-pair choices, twelve oblique choices and three box orientations, **both** entire high shells are scanned. For each signed high $q$ all distinct nonzero signed differences $d\in S-S$ are tested for $q-d$ on that shell; no filtering by presumed high support is made. This proves the matching and produces the table in §4. The checker also tests the box-axis description, small planar circle lists, separated shifts and nonsquare tests. The argument uses no numerical tolerances.

This is an exact arithmetic supplement, not a formal verification of the analytic proof. No external review, priority or unrestricted exclusion is asserted.
