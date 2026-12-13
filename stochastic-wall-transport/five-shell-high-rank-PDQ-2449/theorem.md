# A sharp triple bound with a high-rank low field on shells 32, 33 and 2466

Use the standard torus $\mathbb R^3/(2\pi\mathbb Z)^3$, with $e_q(t)=\exp(iq\cdot t)$ and $S_m=\{q\in\mathbb Z^3:|q|^2=m\}$. A field on $m$ has Fourier support in $S_m$. Rank means dimension of the fixed real span of its values, equivalently of the real and imaginary parts of its Fourier coefficients.

**Theorem.** For three real pointwise orthonormal fields $P,D,Q$ on the respective shells $32,33,2466$ with $\operatorname{rank}P\ge6$, the minimum ambient real dimension is **eight**. There is no support or rank assumption on $D,Q$. The upper construction has $\operatorname{rank}P=6$; no assertion of attainment at all larger prescribed ranks is intended.

In particular a frame on $32,33,441,2466$ in seven coordinates must have its shell-32 field of rank at most five. This is a restriction on one field, not an unrestricted four-shell minimum. The argument is independent of any rank-five normal form.

## 1. Reducing the high shell to axial edges

Suppose the triple exists in at most seven coordinates and pad with zero coordinates to seven. The real span $V$ of $P$ has codimension at most one. Use the bilinear dot product on complexifications. Real fields have conjugate coefficients at opposite frequencies. Each coefficient of a unit field on a positive shell is isotropic (has zero bilinear square) by uniqueness of its doubled frequency in the squared norm. At a nonzero sum with one unordered representation by two distinct supported frequencies their coefficients are perpendicular. On a circle in a two-dimensional plane every nonzero sum determines its unordered pair by its midpoint and the perpendicular half-chord length. Thus the different antipodal pairs of a unit field on such a circle use mutually perpendicular real planes: each individual pair is a positive multiple of a unit circle by isotropy and reality.

No nonzero coefficient of $Q$ can annihilate $V$: it would be isotropic in the complexification of at most a real line. On $S_{2466}$ join two distinct frequencies when their difference is in $S_{32}-S_{32}$. The [integer check](verify.py) gives 720 vertices, with 600 isolates and a matching consisting of:

* 24 diameter edges of squared difference 128;
* 36 axial edges $w\pm d$, where $d$ is a signed coordinate vector of length four and $w\perp d$ has other two absolute coordinates $(7,49)$ in either order or $(35,35)$.

The restriction of $Q$ to each component is separately perpendicular to $P$ because a repeated mixed sum at different high frequencies joins them. Hence isolates vanish. If one endpoint of an edge is occupied, the other is too. The two coefficients are independent: otherwise the restricted field would be a nonzero scalar Laurent polynomial times a constant vector, which by cancellation would annihilate $P$. Here and below finite Fourier polynomials form a Laurent domain.

We detail the diameter and interfering-axis arguments, related to the [six-coordinate high-rank obstruction](https://github.com/blakestone-x/math/blob/12d0d423987bcc7b69404a42e31e55df68d2554e/stochastic-wall-transport/four-shell-seven-coordinates-2376/high-rank.md). The ambient space here is **seven** and all occupied axial edges will be considered, not just those having interference on shell 33.

On a diameter edge the only low collision uses one opposite pair $p,-p$ in $S_{32}$. Each high endpoint annihilates every low coefficient except possibly one, with opposite exceptions. Deleting one coefficient from a spanning family of $V_{\mathbb C}$ leaves an annihilator of dimension at most one within $V_{\mathbb C}$. The two resulting annihilators are conjugate by reality. Since the projections to $V_{\mathbb C}$ are nonzero, after separate nonzero rescalings the two endpoint coefficients are
$$
                         Z+\lambda n,\qquad \bar Z+\mu n,
                              \qquad Z\in V_{\mathbb C}\setminus\{0\},
$$
where $n$ is a real unit normal if one is available; omit both normal terms if $V=\mathbb R^7$.

Their product vanishes: for these particular diameter edges the sum has a unique unordered representation on the full high sphere, as checked below. Indeed the midpoint is integral, of squared length $2466-32=2434$, and the only half-differences on $S_{32}$ perpendicular to it are the displayed opposite pair. In the case without a normal this already contradicts $Z\cdot\bar Z>0$. Otherwise isotropy and perpendicularity give
$$
       \lambda^2=-Z\cdot Z,\qquad\mu^2=-\bar Z\cdot\bar Z,\qquad
                       \lambda\mu=-Z\cdot\bar Z .
$$
Hence $|Z\cdot Z|=Z\cdot\bar Z$. Equality in the triangle inequality for squares of coordinates in a real orthonormal basis makes $Z$ a complex phase times a real vector. If the exception is $p$, then $Z$ annihilates $P_{-p}$. Conjugation and the real direction of $Z$ make it annihilate $P_p$ as well. This is impossible. Thus **every** occupied frequency belongs to an axial edge.

## 2. All occupied edges share one axis

For an occupied edge $w\pm d$ its two coefficients span a totally isotropic plane $E_w$. Indeed the sum $2w$ has a unique unordered representation on the high sphere, since the half-difference must be a point of $S_{16}$ perpendicular to $w$, necessarily $\pm d$.

For a constant vector $Z$ in the complexified ambient space put $T(Z)=Z\cdot P$, a scalar Laurent polynomial. On an occupied axial edge,
$$
 T(Q_{w+d})=e_{-d} L_w,\qquad T(Q_{w-d})=-e_d L_w,\qquad
 0\ne L_w,\quad\operatorname{supp} L_w\subset S_{16}\cap d^\perp.  \tag{1}
$$
Indeed after canceling $e_w$, the separated equation multiplies these images by $e_d,e_{-d}$ respectively; equal-length low frequencies differing by $2d$ are exactly $a\pm d$ with $a\perp d$ of squared length 16. No unpaired frequency contributes, and both images are nonzero as above.

Suppose two axes $d,d'$ are different up to sign. Orient the corresponding centers $w,v$ by replacing edges by their negatives if necessary so their third, common transverse coordinate has the same sign. It is nonzero. All four cross sums between their endpoints are unique among **all axial endpoints**. In fact the two axes and signs of $\pm4$ are visible modulo seven since center coordinates are multiples of seven. The two axial coordinates of the sum now determine one transverse coordinate of each center. The sphere determines the two remaining absolute values, and the same-sign sum determines both signs uniquely. No edges outside the axial set remain.

Thus $E_w+E_v$ is totally isotropic, of dimension at most three since it lies in its own perpendicular in complex dimension seven. The map $T$ is injective on this sum, because its kernel is the complexification of the at-most-one-dimensional real $V^\perp$, with no nonzero isotropic vector. The two planes intersect nontrivially. Their images in (1) therefore share a nonzero polynomial supported only on the rectangle
$$
                              \{\pm d\pm d'\}.
$$
Indeed the two axial coordinates must both have absolute value four on shell 32. This forces all of $L_w$ onto $\{\pm d'\}$, since the two translates by $\pm d$ are disjoint and at least one is used. Likewise $L_v$ is on $\{\pm d\}$. In the two-by-two coefficient array on this rectangle, one image consists of arbitrary columns times a fixed nonzero row and the other of a fixed nonzero column times arbitrary rows. Their intersection is exactly the line of the outer product of these fixed factors. Therefore $E_w+E_v$ has dimension three. Together with its conjugate it spans a conjugation-invariant six-space: a totally isotropic space meets its conjugate trivially by positivity of $Z\cdot\bar Z$.

All these six directions pair with $P$ only on the rectangle. Any low coefficient off it would be isotropic in the complexification of the remaining real line, hence zero. But two antipodal pairs give rank at most four, a contradiction. This proves the one-axis assertion.

## 3. The top axial layer is isotropic

Fix the surviving axis $d=(4,0,0)$ after coordinate permutation and sign change. Write $\theta=t_1$ and call the first coordinate of a frequency its height, so $e_d=\exp(4i\theta)$. The occupied centers form a nonempty symmetric set $\mathcal C\subset S_{2450}\cap d^\perp$. Define
$$
          X=\operatorname{span}_{\mathbb C}\{Q_{d+w}:w\in\mathcal C\},
          \quad
          Y=\operatorname{span}_{\mathbb C}\{P_{d+a}:a\in S_{16}\cap d^\perp\}.
$$
By (1), $X$ annihilates $Y$ and all low terms of height zero. It pairs only with the conjugate layer $\bar Y$, so $\dim T(X)\le\dim Y$.

Within the top layer of $Q$, distinct transverse points not opposite have perpendicular coefficients. Indeed their sum has height eight and the transverse circle gives uniqueness. The only potentially nonzero products within that layer pair opposite transverse points. If one is nonzero then at least two such pairs are nonzero by the norm equation at $2d$. These four coefficients span a **nondegenerate** four-space $E$ in $X$: its bilinear Gram matrix consists of two nonsingular off-diagonal two-by-two blocks.

This would put $Y$ in the nondegenerate three-space $E^\perp$. The same circle argument at height eight applies to $P$; its only possible heights are $0,\pm4$. If any product in $Y$ were nonzero, two nonzero opposite-transverse pairings would again require a nondegenerate four-space, impossible. Hence $Y$ would be totally isotropic of dimension at most one in this three-space. But
$$
                  3\le\dim T(E)\le\dim T(X)\le\dim Y
$$
since the kernel of $T$ has dimension at most one. This contradiction proves that $X$ is totally isotropic.

We have $2\le k:=\dim X\le3$. The upper bound follows by isotropy. The lower bound follows since $Q_{d+w}$ and $Q_{d-w}$ are nonzero and Hermitian perpendicular, by the bilinear vanishing between the two endpoints of the edge centered at $w$.

## 4. Removing one common phase

Let $W$ be the real $2k$-space with complexification $X\oplus\bar X$, a direct sum by positivity. Identify $W$ isometrically with $\mathbb C^k$ with real metric $\Re(\xi^\dagger\eta)$. Explicitly, take a Hermitian orthonormal basis of $X$ and send $\xi$ to $(\widehat\xi+\overline{\widehat\xi})/\sqrt2$ with $\widehat\xi$ its lift to $X$. In these coordinates a real field in $W$ whose positive height-four terms lie in $X$ and whose negative ones are their conjugates, with no other terms, is $e_d$ times a complex coordinate field independent of $\theta$.

Thus
$$
              Q=e_d U,\qquad P_W=e_d L,                            \tag{2}
$$
where $P_W$ denotes projection and $U,L$ are transverse fields on shells $2450,16$ respectively. For $P_W$, this follows because (1) makes every coefficient of $P$ of height different from $-4$ annihilate $X$, so its $\bar X$ component is zero, and conjugation gives the counterpart for $X$. Here the dimension of the span of $U$ or $L$ is taken over the reals in $W$.

The unit $U$ consists of circles on transverse antipodal pairs in mutually perpendicular real planes, by §1. Its real Fourier support is exactly $\mathcal C$: the two contributions at a given $w$ after removal of the phase come from the two edge endpoints and lie in the complementary spaces $X,\bar X$, so they do not cancel. The field $L$ is pointwise perpendicular to the **fixed real span** of $U$. Indeed apply the same real orthogonal multiplication by $e_{-d}$ in $W$ to the two-term complexified edge restriction and to $P_W$. The former becomes a constant vector (the real-field Fourier coefficient of $U$ at $w$) times $e_w$, while the latter becomes $L$. Their bilinear product vanishes by the separated edge equation. This works at every center, including its negative.

If $\mathcal C$ consists of $r$ transverse antipodal pairs, its circle planes occupy $2r$ real dimensions. Thus $L$ lies in a fixed real space of dimension $2k-2r$; multiplying by $e_d$ increases the possible dimension to at most $2(2k-2r)$, by allowing this space and its multiple by $i$. Consequently
$$
           \operatorname{rank}P\le (7-2k)+2(2k-2r)=7+2k-4r .
$$
For $r\ge2$ the right side is at most five. Thus $r=1$, and $k=2$ since the top layer now has just two vectors. We are left with one center pair $\pm w$, a real four-space $W$, its real three-dimensional perpendicular $N$, and a real two-plane
$$
                     H=W\ominus\operatorname{span}_{\mathbb R}U
$$
containing the values of $L$. In particular $L\ne0$ since $P$ does not fit in $N$.

The same argument now applies to $D$ in place of $P$. There can be no interference between its mixed sums for the two different centers: the transverse separation of their endpoints is $2\sqrt{2450}>2\sqrt{33}$. Within a single edge the low collision for the $d+w$ endpoint requires height $-4$ on $D$ by equality of lengths across the shift $2d$; likewise the $-d+w$ endpoint requires height $4$. This proves the analogue of (1), allowing zero image. Since the top edge coefficients span $X$, and the edge restrictions separately annihilate $D$, we obtain
$$
                       D_W=e_d M,\qquad M(t)\in H,                 \tag{3}
$$
where $M$ is transverse on shell $33-16=17$.

## 5. The three remaining real coordinates

Both $|P_N|^2=1-|L|^2$ and $|D_N|^2=1-|M|^2$ are independent of $\theta$. Orthogonality and (2)–(3) show that $P_N\cdot D_N=-L\cdot M$ is independent of $\theta$ as well.

First $D_N\ne0$. Otherwise $M$ is a unit circle in $H$ on shell 17: a unit field in a plane is a singleton since a scalar Fourier polynomial of constant positive modulus has just one frequency, by taking the extreme difference in a generic order. Orthogonality would make $L$ pointwise perpendicular in $H$ to this circle. The two translates of the smaller shell 16 by its opposite frequencies are disjoint, forcing $L=0$.

Shell 33 has first coordinates only $\pm1,\pm2,\pm4,\pm5$, in particular none zero. Every coefficient of $D_N$ is isotropic: its doubled frequency has nonzero height and is uniquely represented on the shell, while the squared norm has height zero. Apply the [three-coordinate descent, §2](https://github.com/blakestone-x/math/blob/635fea4d3441e032719acc5c7b16b649b3ee048b/stochastic-wall-transport/five-shell-three-dimensional-descent-2358/theorem.md). Its hypotheses are a nonzero real three-vector polynomial with individually isotropic coefficients, invariant squared norm along the axis and at least one frequency of nonzero height; all have just been checked. The lemma also works for a smaller residual span by padding inside $N$.

Concretely the conclusion is
$$
         D_N=e^{ih\theta}\eta f+e^{-ih\theta}\bar\eta\bar f,\qquad
                 h>0,\quad \eta\cdot\eta=0,\quad \eta\ne0,
                                                                    \tag{4}
$$
with a nonzero transverse complex scalar $f$. To recall the argument, order the occupied frequencies by decreasing height with a generic linear tie breaker; take the top coefficient. Pair it successively with each coefficient strictly above the bottom **primary** height. The sum has positive height, and every other representation would require two earlier terms. Inductively those lie on the top isotropic line. The next coefficient is therefore perpendicular to that line, hence on it by isotropy in three dimensions. An interior layer would put both a coefficient and its conjugate on that line, impossible. This proves (4) without requiring the residual to use all three directions.

For $P$ the zero-height layer may occur, so write
$$
            P_N=e^{4i\theta}R+e^{-4i\theta}\bar R+B
$$
with $R$ transverse on 16 and $B$ real transverse on 32. All coefficients of $B$ are isotropic: at height zero these are precisely the full $P$ coefficients by (2). If $R=0$, independence of $P_N\cdot D_N$ from $\theta$ and (4) give $B\cdot\eta=0$ by cancellation of $f$. Reality forces $B$ into the real line perpendicular to the plane of $\eta,\bar\eta$, so all its isotropic coefficients vanish. This makes $P$ take values in $W$, impossible.

Thus $R\ne0$. From the height-eight term of $|P_N|^2$ we have $R\cdot R=0$ identically. The transverse circle argument of §3 shows that all its coefficients lie on one isotropic line: a nonzero opposite pairing would require two such pairs, spanning a nondegenerate four-space, and all other products vanish by uniqueness. Hence $R=\zeta g$ with $\zeta$ nonzero isotropic and $g$ a nonzero transverse scalar. The height-four term gives $B\cdot\zeta=0$ and again $B=0$.

In $P_N\cdot D_N$ the height $4+h$ now gives $\zeta\cdot\eta=0$. Two perpendicular isotropic vectors in a nondegenerate three-space are proportional. Thus $\eta$ is a nonzero multiple of $\zeta$ and $\zeta\cdot\bar\eta\ne0$. If $h\ne4$, the coefficient layer at $4-h$ would be the nonzero product $(\zeta\cdot\bar\eta)g\bar f$, a contradiction. Consequently $h=4$ and both residuals rotate with the same orientation in the same fixed real plane $J\subset N$.

## 6. The transverse contradiction

In the complex coordinates on $W$ and in a complex coordinate on $J$ oriented by $\zeta$, remove $e_d$ from both fields $P,D$. This is a pointwise real orthogonal change in these six coordinates, leaving the remaining unused direction unchanged. The result is two pointwise orthonormal real fields $P_0,D_0$ in the fixed real four-space $H\oplus J$, on transverse shells 16 and 17. Indeed the complex frequencies before removal have height four and subtracting $d$ lowers their squared lengths by 16.

The two antipodal pairs available on transverse shell 16 are its two coordinate axes of length four. If $P_0$ used just one pair, before restoring the real structure the complex coordinate frequencies of $P$ would come from just two shifts $d\pm a$. Realification adds their negatives, giving at most two antipodal pairs and rank at most four. Thus both pairs occur. They provide two unit circles up to positive weights in perpendicular real planes spanning $H\oplus J$.

The transverse shell 17 consists of the signed permutations of $(1,4)$ in the two transverse coordinates. Its nonzero differences in common with transverse shell 16 are exactly the two signed diameters of the latter: differences between its different orientations have both absolute values in $\{3,5\}$, and within one orientation each coordinate difference is zero or of magnitude 2 or 8. In particular none equals a cross-pair difference $(\pm4,\pm4)$ of shell 16.

Consequently the two circle components of $P_0$ are separately perpendicular to $D_0$, since the two sets of mixed sums cannot meet. The projection of $D_0$ into either circle plane is a real scalar times that circle's unit quarter turn. Its scalar frequencies $q$ satisfy $|q\pm a|^2=17$ for the corresponding circle frequency $a$: in one complex coordinate multiplication by $e_a$ shifts the scalar support, and the scalar is real. Thus $q\perp a$ and $|q|^2=1$. The two scalar multipliers use disjoint perpendicular unit axes. Their squares cannot sum to one: at any occupied doubled unit frequency only the corresponding scalar square contributes and its coefficient is nonzero. This proves the lower bound.

## 7. Exact attainment and checks

Use $\mathbb C^4$ with its real Euclidean metric and put
$$
    p=(0,4,4),\quad r=(0,4,-4),\quad s=(4,0,4),\quad
            a=(1,0,0),\quad q=(0,21,45).
$$
Set
$$
       P=(9e_p,12e_r,20e_s,0)/25,\qquad
       D=(4e_{p+a},-3e_{r+a},0,0)/5,\qquad
       Q=(0,0,0,e_q).
$$
The shells are $32,33,2466$. The norms are one since $9^2+12^2+20^2=25^2$ and $4^2+3^2=5^2$. Even the Hermitian products vanish, since $9\cdot4-12\cdot3=0$ and the two phases in $P^\dagger D$ coincide. Three distinct antipodal pairs in the separate complex coordinates give rank six for $P$. Here $Q$ is a singleton, as permitted in the theorem.

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The [checker](verify.py) lists each full sphere by signed integer coordinates and exact integer square roots. It tests all matching edges, all their endpoint-sum uniqueness assertions, all 1728 oriented cross-axis sums used after diameter removal, the transverse lists and their common differences, the separation between the two centers against shell 33, and the witness arithmetic. No numerical tolerance is used. The proof does not assert formal verification, external review or priority.
