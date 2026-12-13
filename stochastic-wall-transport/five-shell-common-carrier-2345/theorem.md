# A common-carrier theorem on shells 33 and 2467

## 1. Statement

On $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$, put $e_p(x)=\exp(i p\cdot x)$ and $S_t=\{p\in\mathbb Z^3:|p|^2=t\}$. A field on shell $t$ has Fourier support in $S_t$, equivalently $-\Delta U=tU$. We allow zero fields unless ruled out. All orthogonality and norm identities are pointwise. The span of a real field is the real span of its values, equivalently of the real and imaginary parts of its Fourier coefficients.

**Theorem.** Let $D,B$ be real fields in a fixed four-space on shells $33,2467$ respectively. Let $g$ be a real scalar supported on a single pair of opposite coordinate units, and $h$ a real scalar on shell $1$ or $2026$ (the hypotheses concern the scalars, not their squares). Suppose
$$
       D\cdot B=0,\qquad |D|^2=1-g^2,\qquad |B|^2=1-h^2,
       \qquad \dim\operatorname{span}D\ge3.                    \tag{1}
$$
Then $D$ spans four dimensions. In suitable fixed orthogonal coordinates identifying the four-space with $\mathbb C^2$ with its real inner product, there are integral $v,k,w$, independent complex two-vectors $A,C$, and a constant $|\lambda|=1$ such that, writing $J(z_1,z_2)=(-z_2,z_1)$,
$$
 \begin{split}
  F&=A e_v+C e_{-v},\qquad
  D=e_k F,\qquad B=\lambda e_w J\bar F,\\
  k,w&\perp v,\qquad |v|^2\in\{1,8,17\},\quad
  |k|^2=33-|v|^2,\quad |w|^2=2467-|v|^2.                     \tag{2}
 \end{split}
$$
Here and below a bar on vector functions denotes conjugation of values. Exactly one of the following cases holds.

* **Unit pair.** $g=h=0$. We may take $F=(a e_v,b e_{-v})$ with $a,b>0$ and $a^2+b^2=1$. For **any** real four-space field $V$ on a shell $0<m<2467$, not necessarily unit, with $V\perp D,B$, we have $V=i fD$ with $f$ a real scalar supported on $S_{m-33}$ perpendicular in frequency to $k,v$. In particular $V=0$ if $m<33$.
* **Common defect.** $g\ne0$, $|v|^2=1$, $g$ is supported on $\pm v$, and $h=\pm g$ with one constant sign. Any field in this four-space on shell 441 perpendicular to $B$ vanishes, even without requiring perpendicularity to $D$.

**Application.** In a pointwise orthonormal real frame in $\mathbb R^8$ on shells $32,33,441,2466,2467$, a singleton means a column supported on one antipodal pair. Neither $\{32,441\}$ nor $\{32,2466\}$ can be the set of exactly two singleton shells.

The application addresses just two support patterns; no unrestricted dimension-nine lower bound, five-column construction or optimizer reduction is asserted. Sections 2–5 prove the four-space theorem without a singleton assumption. Sections 6–7 give the application, handling lower span separately.

## 2. The incidence graph

A star on a scalar Laurent polynomial means conjugation of values, reversing frequencies. We use the **bilinear** dot product when complexifying real coefficient spaces, and specify Hermitian products separately. A nonzero coefficient of $B$ is isotropic for the bilinear product: at twice its frequency there is only its own doubled term by strict convexity, and the right side $1-h^2$ has smaller Fourier radius. Also $B$ cannot vanish identically, since a real scalar on a positive shell cannot have constant square one. More generally a sum of squares of real scalars on distinct positive shells cannot equal one, by looking at twice an occupied frequency on the largest occupied shell. We call this the scalar test.

Join two distinct vertices $q,r$ of $S_{2467}$ if $q-r\in S_{33}-S_{33}$. The following exact facts are checked in §8.

1. The components are the signed coordinate permutations of the following three sets: 24 four-vertex paths in the displayed order, 24 edges and 24 isolates.
$$
\begin{split}
 &(-9,19,45),\ (-1,21,45),\ (1,21,45),\ (9,19,45);\\
 &(3,33,37),\ (3,37,33);\\
 &(17,33,33).
\end{split}
$$
Each component is disjoint from its negative.
2. For two distinct vertices in the same component the sum is unique up to order in the full high shell, with squared length $>4\cdot2026$.
3. For a fixed $d\in S_{33}$ and a fixed component, there is at most **one ordered edge** $(q,r)$ in the component admitting $q-d=r-d'$ with $d'\in S_{33}$.
4. For an edge $q=w+v,\ r=w-v$, both $w,v$ are integral, $|v|^2\in\{1,8,17\}$. In each case the distinct vectors in
$$
                M_v=\{l\in S_{33-|v|^2}:l\cdot v=0\}
$$
have mutual squared distances at least 64. The primitive integral normal parallel to $v$ has squared length $1,2,17$, respectively.

## 3. From one active component to a common pair

The part $B_{\mathcal C}$ of $B$ supported in any one component $\mathcal C$ is itself bilinearly perpendicular to $D$ as a complexified field: equal cross sums using different high frequencies would join the vertices. By fact 2 and (1) the coefficients in an active component are pairwise perpendicular as well as isotropic. Their span is totally isotropic, hence has dimension at most two in complex dimension four. It cannot be one-dimensional: in that case the component is a nonzero scalar times one isotropic vector, so $D$ would be perpendicular to this vector by Laurent cancellation, and to its conjugate by reality. Their real and imaginary directions are orthogonal with equal positive norm, contradicting the lower bound on the span of $D$.

Fix one active component and denote its isotropic plane by $E$. Then $E$ and $\bar E$ are complementary by positivity of the Hermitian norm. Choose a Hermitian orthonormal basis of $E$. This identifies the real four-space isometrically with $\mathbb C^2$: a coordinate vector $z$ represents $(Z+\bar Z)/\sqrt2$ with $Z$ its lift to $E$. We use $D$ also for its complex coordinates. If $H_q$ denote the two-vector coordinates of the high coefficients in $E$ with the same scaling, the component identity becomes the complex equation
$$
          \sum_{q\in\mathcal C,\ d\in S_{33}}
                    D_d^\dagger H_q\, e_{q-d}=0,              \tag{3}
$$
where $\dagger$ is Hermitian transpose and $D_d$ now denotes the coefficient of the two complex coordinate functions. In particular $D_d$ need not be the conjugate of $D_{-d}$ in this notation.

Take any $D_d\ne0$. It pairs nontrivially with some $H_q$ since the latter span two dimensions. By fact 3 that term has just one possible partner, say $D_{d'}^\dagger H_r$, and this partner must be nonzero. All other $H$ vectors except $H_q$ are annihilated by $D_d^\dagger$, and all except $H_r$ by $D_{d'}^\dagger$. In particular $H_q,H_r$ are independent, and any further coefficient would have to lie simultaneously in their two distinct lines. Thus the only active high vertices here are the two ends of one edge, even in a four-vertex component.

Write these ends as $w\pm v$ and their coefficients as $H_\pm$. The corresponding low indices in (3) are $l+v,l-v$ for $l\in M_v$. All nonzero low coefficients arise this way, since each must pair with at least one end. The tests at a given $l$ read
$$
  D_{l+v}^\dagger H_-=D_{l-v}^\dagger H_+=0,\qquad
  D_{l+v}^\dagger H_+ + D_{l-v}^\dagger H_-=0 .
$$
Since $(H_+,H_-)$ is an invertible matrix, the two low coefficients are $z_l A,z_l C$ for a common scalar $z_l$ and two fixed independent vectors $A,C$. For example use as $A,C$ the two columns of the inverse Hermitian transpose of $(H_+,H_-)$, negating the second. Therefore
$$
       D=Z F,\qquad Z=\sum_{l\in M_v} z_l e_l,\qquad
       F=A e_v+C e_{-v}.
$$

The width of the frequency support of a nonzero Laurent product in any fixed direction is the sum of the two widths: the extreme face polynomials multiply without vanishing because the Laurent ring is a domain. Thus $|Z|^2$ has width twice that of $Z$. In $|Z|^2 |F|^2=1-g^2$ the right side has width at most 4 in every unit direction. Two distinct frequencies of $Z$ would have distance at least 8 by fact 4. Hence $Z$ has just one frequency $k$, and its nonzero constant multiplier can be absorbed into $A,C$.

The two complex frequencies $k\pm v$ are distinct and not opposite. In the original complexified real four-space the corresponding two coefficients span $E$ by independence of $A,C$; their negatives span $\bar E$. Thus the real span is four. This also controls all other active high components. Indeed the two real-support lines of $D$ fix the two half-sum and half-difference directions up to sign and interchange. Only $v$ can be the edge half-difference, since $|k|^2$ belongs to $\{32,25,16\}$, disjoint from $\{1,8,17\}$. Accordingly each active component gives the same $v$ up to sign, and either $k$ or $-k$. Its plane must be $E$ in the first case and $\bar E$ in the second, by the two coefficients just identified. Opposite components are conjugate, so in our fixed complex coordinates we need exactly the components of the first kind.

Their two-term fields are all scalar multiples of $e_w J\bar F$ for their respective centers $w$. Indeed after removing $e_w$ their coefficients satisfy $A^\dagger H_-=C^\dagger H_+=0$ and $A^\dagger H_++C^\dagger H_-=0$, with one-dimensional solution space generated by $(J\bar C,J\bar A)$ in the order $(H_+,H_-)$. Consequently
$$
       B=L\,J\bar F,\qquad
       \operatorname{supp}L\subset\{w\in S_{2467-|v|^2}:w\cdot v=0\},
       \qquad 1-h^2=|L|^2(1-g^2).                             \tag{4}
$$
This argument permits arbitrarily many active components before the norm identity is used.

## 4. The norm identity

Suppose first $g=0$. If $h\ne0$, at twice any occupied frequency $q$ of $h$ the nonzero square in $h^2$ forces two frequencies of $L$ at difference $2q$. Put $r=|q|^2\in\{1,2026\}$ and $R=2467-|v|^2$. The two frequencies have form $l\pm q$, with $l$ integral, $l\cdot q=0$, $|l|^2=R-r$, and $l,q\perp v$. The integral cross product $l\times q$ is parallel to the primitive normal of fact 4. Thus $r(R-r)$ must be that normal's squared length times a square. The table gives the raw integers in the last two columns; neither has the indicated form.

| Squared edge half-length | Required factor | $r=1$ | $r=2026$ |
|---:|---:|---:|---:|
| 1 | 1 | 2465 | 891440 |
| 8 | 2 | 2458 | 877258 |
| 17 | 17 | 2449 | 859024 |

Therefore $h=0$ and $|L|=1$. Also $|F|=1$ implies $A^\dagger C=0$. In a unitary basis of the two complex coordinates the independent vectors now have the form $(a,0),(0,b)$ with $a,b>0$ and $a^2+b^2=1$. This change preserves the form $J\bar F$ up to a constant phase, since $U J U^{\mathsf T}=(\det U)J$ for a two-by-two unitary $U$.

Suppose instead $g\ne0$. The only possible nonzero frequencies of $|F|^2$ besides zero are $\pm2v$. Since $|F|^2=1-g^2$, $v$ must be the given coordinate unit up to sign, and $g=c e_v+\bar c e_{-v}$ for $c\ne0$. By (4), $|L|^2$ has longitudinal degree zero along $v$, and $h^2$ has top degree exactly 2 there. The top face of a nonzero Laurent square cannot vanish, so $h=H e_v+H^*e_{-v}+K$ with $H\ne0$ and $H,K$ independent of the $v$ coordinate. Comparing the power 1 in (4) gives $2HK=0$, hence $K=0$. Comparing powers 2 and 0 gives
$$
              H^2=c^2|L|^2,\qquad
              1-2|H|^2=(1-2|c|^2)|L|^2 .
$$
Taking absolute values in the first and substituting in the second shows $|L|^2=1$, without division by $1-2|c|^2$. Hence $H^2=c^2$ and $H=\pm c$ with a single sign by the domain property. This yields $h=\pm g$, excluding shell 2026 for nonzero $h$ in this case.

In both cases the unit-modulus polynomial $L$ has one frequency by the width argument of §3. This proves (2). The alternatives are not vacuous: the triples $(v,k,w)$ below realize all three lengths in the unit case with $F=(e_v,e_{-v})/\sqrt2$ and $\lambda=1$:
$$
\begin{split}
 &((1,0,0),(0,4,4),(0,21,45)),\\
 &((0,2,-2),(5,0,0),(3,35,35)),\\
 &((4,1,0),(0,0,4),(5,-20,45)).
\end{split}
$$
For the first triple one may instead take $A=(1/2,0)$, $C=(-1/4,\sqrt7/4)$; then $|F|^2=3/4-\cos(2x_1)/4$ and $g=h=\cos(x_1)/\sqrt2$. These are examples for (1), not for the full five-column problem.

## 5. A lower field: reflection and separation

**Unit pair.** The unit normal form gives a complex orthonormal basis $D,B$ pointwise, with
$$
 D=e_k(a e_v,b e_{-v}),\qquad
 B=\lambda e_w(-b e_v,a e_{-v}).
$$
The amplitudes cannot vanish by the independence proved in §3. If $V$ is a shell-$m$ field perpendicular to both for the real inner product, write
$$
                        V=i fD+i jB
$$
with real Laurent scalars $f,j$ obtained by real dot products with $iD,iB$. No norm assumption on $V$ is used. At an index $\alpha$ put $X_\alpha=\widehat f(\alpha-k)$ and $Y_\alpha=\lambda\widehat j(\alpha-w)$. The first coordinate's coefficient at $\alpha+v$ and the second's at $\alpha-v$, after dividing by $i$, are respectively
$$
                   a X_\alpha-b Y_\alpha,\qquad
                   b X_\alpha+a Y_\alpha .                    \tag{5}
$$
Off $v^\perp$ the two squared lengths differ. At least one of the two expressions must therefore vanish, and if both vanish then both unknowns vanish by invertibility. Since $a,b$ are nonzero, the off-plane supports of $X,Y$ are identical, even allowing cancellation of the forbidden expression. By reality of $f,j$ these supports are invariant under $\alpha\mapsto 2k-\alpha$ and $\alpha\mapsto 2w-\alpha$, respectively. Both reflections negate $\alpha\cdot v$ since $k,w\perp v$. Hence the common off-plane support is invariant under translation by $2(w-k)\ne0$. Such a finite set is empty.

On $v^\perp$ a nonzero pair in (5) requires $|\alpha|^2=m-|v|^2$. A nonzero $Y_\alpha$ would place both $\alpha$ and $2w-\alpha$ on that sphere, with midpoint $w$ of squared length $2467-|v|^2>m-|v|^2$. This is impossible, including the empty-sphere case. Thus $j=0$. The two reflected indices $k\pm q$ from each frequency $q$ of $f$ lie on that sphere, so $q\perp k,v$ and $|q|^2=m-33$, proving the assertion.

**Common defect.** If $V$ on shell 441 is perpendicular to $B$, then
$$
            \operatorname{Re}\big[\bar\lambda e_{-w}
                       (J\bar F)^\dagger V\big]=0 .
$$
Since $w\perp v$ and $|w|^2=2466>441$, all frequencies of the bracket have strictly negative dot product with $w$. They cannot cancel those of its conjugate, so $(J\bar F)^\dagger V=0$. This is the vanishing two-by-two determinant of $F,V$. The two entries of $F$ have a Laurent linear combination equal to 1: the constant invertible matrix $(A,C)$ reduces them to $e_v,e_{-v}$. Thus $V=Z F$ for a Laurent scalar $Z$ (use that combination of the entries of $V$). The same matrix inverse shows $Z e_v$ and $Z e_{-v}$ are on shell 441. Each frequency of $Z$ must be perpendicular to the coordinate unit $v$ and of squared length 440. No two integer squares sum to 440, as checked in §8. Therefore $V=0$. This concludes the four-space theorem. $\square$

## 6. Two singleton shells: reduction and span at least three

Assume the singleton shells in the eight-coordinate problem are precisely $32,s$ with $s=441$ or $2466$. A unit singleton $S_p$ is a circular motion in a fixed real plane, since the cosine and sine coefficient vectors are orthonormal. Distinct singleton planes are perpendicular by uniqueness of the four signed sums. An orthogonal column on a different shell $t$ projects to this plane as $u\,J_0 S_p$, where $J_0$ is a quarter-turn and $u$ a real scalar. Comparing the components in the Laplace equation gives
$$
                     -\Delta u=(t-|p|^2)u,\qquad p\cdot\nabla u=0.
$$
In particular higher singleton planes receive no projection from lower shells.

Use the fixed orthogonal complement of the two singleton planes as our real four-space. The shell-33 column has projection $g$ times the quarter-turn of the 32 singleton and residual $D$. The shell-2467 column has zero projection to the 32 plane, since there is no transverse shell-2435 mode for a shell-32 direction (§8); write its projection on the $s$ plane as $h$ times the quarter-turn, with residual $B$. Thus the residuals satisfy the orthogonality and norm equations of (1). Indeed shell-32 vectors are signed permutations of $(0,4,4)$, so $g$ is supported on a single pair of opposite coordinate units, if present. The remaining column has shell $m$ and residual $V$ with two possible scalar projections $u_{32},u_s$:

| Singleton shells | $h$ shell | $m$ | $u_{32}$ shell | $u_s$ shell |
|---|---:|---:|---:|---|
| 32,441 | 2026 | 2466 | 2434 | 2025 |
| 32,2466 | 1 | 441 | 409 | absent |

If $D$ spans at least three dimensions, apply the theorem. In the unit case both $g$ and $h$ vanish, so $V$ is perpendicular to both $D,B$ within the four-space. The identity $|V|^2=f^2$ gives
$$
                     f^2+u_{32}^2+u_s^2=1.
$$
The $f$ shell is 2433 or 408 respectively, distinct from all active projection shells. The scalar test rules out each row.

In the common-defect case only the second row is possible, since $h=\pm g\ne0$ has shell 1. The remaining column has no projection to the shell-2466 plane, so $V\perp B$ even though $V$ need not be perpendicular to $D$. The theorem forces $V=0$ and the norm equation becomes $u_{32}^2=1$, impossible.

## 7. Separate lower-span case

We now suppose $D$ spans at most two dimensions. The following two-plane argument is included to give a self-contained proof. It uses the carrier and fiber method of the [earlier two-singleton bound](https://github.com/blakestone-x/math/blob/58ad14304f9716c169d412134e6a117be560f26e/stochastic-wall-transport/five-shell-two-singletons-eight-2335/theorem.md).

Choose a fixed real plane containing $D$ in the residual four-space. We first describe a block consisting of a singleton of frequency $p$ on shell $r$ and a column on shell $t$ of the form $(g_0 J_0 S_p,y)$, where the second coordinate is complex in a fixed additional real plane. We may use this description for the 33 column with $(r,t)=(32,33)$. Later it will also apply to the 2467 column with $(r,t)=(s,2467)$. The columns have norm one. We require $g_0\ne0$: if it were zero, $y$ would have constant modulus one and be a monomial, making the column a singleton. And $y=0$ would violate the scalar test.

**Carrier.** For these three choices of $(r,t)$ one has
$$
             y=e_b\gamma,\qquad \gamma=C_+e_v+C_-e_{-v},
             \qquad \operatorname{supp}g_0=\{\pm v\},
$$
where $C_+C_-\ne0$, $v\perp p,b$, $|v|^2=t-r$ and $|b|^2=r$. To see this, take any frequency $v$ of $g_0$. Since $|y|^2=1-g_0^2$ has a nonzero term at $2v$, there are frequencies $b+v,b-v$ of $y$ with **integral** center $b$, perpendicular to $v$ with the stated norm. If $t-r=1$, there is only one transverse coordinate direction up to sign (§8). The width rule puts all of $y$ on the line through $b$ parallel to $v$, which meets its sphere only at the two displayed endpoints.

For $(r,t)=(441,2467)$ the integer check gives $b=\pm p$. Since $|y|^2$ has zero width along $p$, every frequency of $y$ has the same projection there as $b$. Thus $g_0,\operatorname{Re}(e_{-b}y),\operatorname{Im}(e_{-b}y)$ form a unit real triple with all frequencies on a single circle in $p^\perp$. On this circle a nonzero sum determines its summands up to order, by the midpoint and perpendicular half-chord. Consequently each occupied pair gives an isotropic coefficient and its conjugate, spanning a real plane; different pairs have orthogonal planes by uniqueness for both signs. Only one pair fits in three dimensions, proving the carrier assertion.

**Transfer.** For another column on shell $m$ write its projection on this block as $(H J_0S_p,z)$ and set $Z=e_{-b}z$. The column may have components outside the block. Orthogonality to the displayed block column says
$$
                \gamma^*Z+\gamma Z^*=-2g_0 H .               \tag{6}
$$
The following rows are the only ones needed:
$$
 \begin{aligned}
 (r,t,m)={}&(32,33,2467),\ (32,33,441),\ (32,33,2466),\\
          &(441,2467,2466),\ (2466,2467,441).
 \end{aligned}
$$
We claim both $H$ and $Z$ have support in $\Gamma_b=\{q\in S_{m-r}:q\perp b\}$. This set is empty in the first and last rows.

Group frequencies by their orthogonal projection $l$ onto $v^\perp$, writing them $l+\alpha v$. In a fixed group, for $Z$ and $Z^*$ respectively the possible squared exponents are
$$
             \alpha^2=(m-|l+b|^2)/|v|^2,\qquad
             \alpha^2=(m-|l-b|^2)/|v|^2 .
$$
Multiplication by $\gamma$ or $\gamma^*$ increases the largest absolute exponent in a nonzero group by exactly 1, because both extreme multiplier coefficients are nonzero. These exponents need not be integers. Where the $H$ group is zero the two left groups of (6) both vanish or must have matching largest absolute exponents, forcing $l\perp b$ in the nonzero case. Where $H$ is present and $b=\pm p$, its transversality gives the same conclusion directly. Now $l\perp b$ puts $Z$ in the asserted shell as well. For $m<r$ we have $H=0$ throughout.

The only remaining possibility is $(r,t)=(32,33)$ with $b\ne\pm p$. In coordinates taking $v$ vertical, $p,b$ are perpendicular horizontal diagonals with entries $\pm4$. The exact checks for nonzero $H$ groups give no group for $m=2467$; for $m=441$ the absolute vertical exponent is 11 and the two candidate squared exponents on the left are $-71,313$, neither an integral square. For $m=2466$ the absolute exponent is 16 and the candidate squares are $-272,784$; a nonzero left side would have absolute degree $28+1=29$ instead of $16+1=17$. Vertical exponents here are integral, and $g_0$ has both signs. Thus no such nonzero $H$ group is possible, proving the claim.

No two points of $\Gamma_b$ differ by $2v$ in these rows (§8). Hence comparing the two shifted frequencies for any $q\in\Gamma_b$ gives the polynomial identity
$$
                 \gamma^*Z_q+\gamma\overline{Z_{-q}}=-2g_0H_q .
$$
If $\gamma,\gamma^*$ are linearly independent then $Z=\kappa H$ for a constant $\kappa$. Otherwise $\gamma$ is a constant phase times a real function $f_0$, which is independent of $g_0$ since $f_0^2+g_0^2=1$ and $g_0$ is a nonconstant real sinusoid. Thus $H=0$ and (6), by cancellation of $f_0$, makes $Z$ a constant phase times a real scalar. In both alternatives the squared norm $H^2+|z|^2$ is a single real scalar square on shell $m-r$ (rescale $H$ in the first alternative), or zero if that shell is absent.

**Use of the two blocks.** First apply the transfer to the 33 block with $m=2467$. Its empty $\Gamma_b$ forces the projection of $B$ onto the chosen $D$ plane to vanish. Therefore $B$ lies in the other fixed residual plane. The 2467 column now forms the second block with the $s$ singleton, and $h\ne0$ since otherwise 2467 would be single. The remaining column projects onto two orthogonal four-dimensional blocks filling the eight-space. By transfer, their two squared projection norms are real scalar squares on shells $m-32$ and $m-s$ when present. These are distinct and positive whenever occupied. The scalar test contradicts unit norm, completing the application. $\square$

## 8. Reproduction

Run the [checker](verify.py) with Python 3.9+ and assertions enabled, and compare to the [expected output](replay.txt), for instance in Bash:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

Every integer shell is enumerated by sorting absolute coordinates $0\le a\le b\le c$, scanning $3a^2\le t$ and $2b^2\le t-a^2$, and checking the remaining square by integer square root. All signs and permutations are restored. The five shell sizes are 12, 48, 270, 720 and 168. The program constructs the graph from the entire signed difference set, checks every component and all 168 unordered high pairs internal to components, and tests each signed low index against every ordered edge within each component. It checks the center spacing, chord arithmetic, example frequencies, and the empty planar shell 440. The transfer replay loops over every signed singleton frequency, transverse shift and integral carrier center. For each it tests all the shifted-circle collisions and all off-axis group powers. No numerical tolerance, optimizer hypothesis, formal verification or priority claim is involved.
