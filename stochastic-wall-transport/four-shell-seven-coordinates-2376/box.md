# Rank four with a rectangular box

Use the [main proof](theorem.md). Here $P$ spans a real four-space $V$ and its support is the eight vertices
$$
           \pm j\pm f\pm g,\qquad
           j=(0,0,4),\quad f=(2,2,0),\quad g=(2,-2,0).
$$
We use the box coordinates and face argument of [four-dimensional rigidity, §§3–5](https://github.com/blakestone-x/math/blob/7d4a22c00bd0fcf4616f6e57e5b4e91c5f3e8ed1/stochastic-wall-transport/five-shell-rank-four-rigidity-2340/theorem.md), giving the needed projection details since here the projection of $Q$ to $V$ need not have unit length. It is nonzero by the rank of $Q$.

## 1. Projections permitted by the faces

On each face normal to a box axis, the four coefficients of $P$ are isotropic, adjacent coefficients pair to zero, and the two diagonal dot products sum to zero. Indeed only this face contributes at the corresponding extreme height of the norm square. Thus either the face spans all four complexified dimensions by its nonsingular Gram matrix, or it is totally isotropic. At least one face is full: otherwise all nonopposite vertices pair to zero because they share a face, requiring four perpendicular real planes.

The matching of $S_{2466}$ by $S_{32}$ differences, described in the [high-rank proof](high-rank.md), applies to the projection onto $V$ as well. Restrict to differences of the eight vertices. A diameter edge cannot contribute: deleting any one low coefficient leaves a full face, since full faces occur in opposite pairs by reality. An isolate vanishes by the span of $V$.

For squared length 64 write $u=(4,0,0),v=(0,4,0)$. The only possible differences are $\pm2j,\pm2u,\pm2v$. Consider first an edge of difference $2j$, with projected high coefficients $C,D$ in $V_{\mathbb C}$. Write $P=e_j M+e_{-j}N$ for the two faces and the high edge as $e_w(e_j C+e_{-j}D)$. By the outermost powers, $C,D$ annihilate the respective positive and negative faces. Full faces force zero. Otherwise the two face spans are complementary maximal isotropic planes $E,\bar E$, since they are isotropic and together span $V_{\mathbb C}$. Thus $C\in E,D\in\bar E$. The orthogonal transformation multiplying $E$ by $e_{-j}$ and $\bar E$ by $e_j$ sends the two fields to $M+N$ and $e_w(C+D)$. It is real and preserves their bilinear product. The first is unit and has four frequencies $\pm f\pm g$ without cancellation by complementarity. These two pairs span four dimensions. Hence $C+D=0$, forcing $C=D=0$.

Every other contributing difference is $2\sigma f+2\tau g$ with signs $\sigma,\tau$. At its first endpoint the projected coefficient must annihilate the whole $\sigma f$-face and $\tau g$-face by the same extreme-translate constraint, and at the second it must annihilate the opposite faces. A nonzero projection therefore makes both face families isotropic. Denote their complementary opposite planes by $E_\pm,F_\pm$ respectively. Each $E_\sigma\cap F_\tau$ is a line: the faces share a nonzero coefficient and $E_\sigma$ must meet both complementary $F$ planes. Opposite lines are conjugate. The $++$ and $+-$ lines and their conjugates give two perpendicular real planes, by isotropy of each shared face. Orient them so the positive lines correspond to $+u$ and $+v$ respectively. The stated annihilator conditions put the projected high coefficients in these same lines, since each maximal isotropic plane is its own perpendicular in $V_{\mathbb C}$.

Consequently in complex coordinates on $V$ and its complementary plane we have
$$
       P=(e_u J,e_v K,0),\qquad Q=(e_u C,e_v D',Z),
$$
where $J,K$ have only powers $\pm4$ in the third coordinate and both powers occur. Here $C,D'$ are on $S_{2450}\cap u^\perp$ and $S_{2450}\cap v^\perp$, respectively, since the signed high endpoints are at $\pm u$ or $\pm v$ from a transverse center.

The two contributions to $P\cdot Q$ are disjoint because the circle coordinates have absolute values $7,35,49$ in the two nonzero positions. Thus $\Re(J^* C)=0$ and $\Re(K^* D')=0$ separately. On either circle no frequencies differ by $2j$: at a fixed other coordinate the third coordinates are opposite with absolute value at least seven. At each mode $l$ of the first circle, $J^* C_l+J\overline{C_{-l}}=0$ as a polynomial in the two powers of $J$. Either $C=0$ or $J$ is a constant phase times a real polynomial, and then cancellation in $\Re(J^* C)=0$ gives $C$ real up to a constant phase. The second circle works identically.

## 2. No two scalar circles can be active

Thus $|Z|^2=1-C_0^2-D_0^2$ with real scalars on the two respective circles. Their supports are disjoint. If both are nonzero, an occupied $x$ on the $v$-transverse circle forces two frequencies of $Z$ at $v\pm x$ or $-v\pm x$: the coefficient of $D_0^2$ at $2x$ cannot cancel against $C_0^2$, and the only possible integral midpoints have squared length 16 and are perpendicular to $x$, hence are $\pm v$. Conjugate $Z$ to select $v\pm x$. Similarly an occupied $y$ on the other circle forces $\pm u$ as midpoint.

The scalar support test of the [main proof](theorem.md) takes the union of the two circle self-sums as allowed differences. All $12\cdot12\cdot2=288$ signed anchor choices $v\pm x$ together with $b\pm y$, $b\in\{u,-u\}$, fail in the first pass.

If just one scalar is nonzero, take it on the $v$-transverse circle by symmetry. The same forced endpoints and the width rule show that $Z$ has a single $v$-height and after conjugation $e_{-v}Z$ is on this same transverse circle. Its real and imaginary parts together with the active real scalar form a unit three-vector, hence a single pair by the circle observation. The original $Q$ therefore uses at most two antipodal pairs $w\pm v$ and negatives. It has rank at least four, so both occur, and their complexified real coefficients span a totally isotropic plane (a unit two-pair field has perpendicular coefficient planes).

The two-term edge $w\pm v$ is isolated for all lower fields: differences between this edge and its negative have length at least $2|w|=2\sqrt{2450}$, larger than all lower diameters. The [edge lemma](theorem.md) gives the contradiction. $\square$
