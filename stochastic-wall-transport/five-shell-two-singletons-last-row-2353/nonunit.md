# Nonunit branch: an occupied chord and two moving planes

Use the [reduction and conventions](theorem.md) with $c\ne0$. Thus $Q$ has squared norm $1-c^2$, where the **scalar** $c$ is on shell 2434, while $Q$ is on 2466. Recall that $p=(0,4,4)$, $e=(1,0,0)$, and write $r=(0,4,-4)$. Call the first frequency coordinate vertical. We use the [nonunit checker](nonunit_verify.py) for the small signed incidence lists below.

## 1. An occupied chord

Choose $h$ with $c_h\ne0$; we are not just choosing a point of the possible shell. By signed permutation fixing the form of $p$, take $h=(16,33,-33)$. The 48 signed $(p,h)$ possibilities form one orbit. At $2h$ the coefficient of $c^2$ is $c_h^2\ne0$. The only unordered pair on shell 2466 summing to $2h$ is $h+p,h-p$: any such pair would be $h\pm z$ with $z\in S_{32}$ perpendicular to $h$, hence $z=\pm p$. Put
$$
               X=Q_{h+p},\qquad Y=Q_{h-p}.
$$
These coefficients are isotropic, and
$$
                    2 X\cdot Y=-c_h^2\ne0.                   \tag{1}
$$
In particular both are nonzero. We treat $\dim\operatorname{span}D\ge3$ in §§2–4 and lower real span in §5.

## 2. Contacts and a rank-one restriction

For $z\in S_{33}$ the coefficient $D_z$ must pair trivially with an endpoint $E$ among $X,Y,\bar X,\bar Y$ unless their sum frequency either has another decomposition in $S_{33}+S_{2466}$ or lies in $H_{33}+H_{2466}$. This follows from $D\cdot Q=-dc$. The complete list of possible exceptions is as follows:
$$
 \begin{aligned}
       L&=\{p+e,p-e\},\\
       J_1&=\{(-5,2,2),(-2,5,2)\},\\
       J_2&=\{(2,2,5),(5,2,2)\}.
 \end{aligned}
$$

| $z$ | Potential nonzero pairings |
|---|---|
| $L$ | $Y,\bar X$ |
| $-L$ | $X,\bar Y$ |
| $J_1$ | $Y$ |
| $J_2$ | $\bar X$ |
| $-J_1,-J_2$ | conjugates of the corresponding rows |
| remaining 36 points | none |

The 30 ordered nonzero differences on the six points $L\cup J_1\cup J_2$ are all distinct. There is a further useful exact fact: for each $\epsilon=\pm e$, the only two decompositions of $h+\epsilon$ in $S_{33}+S_{2466}$ are
$$
             (-p+\epsilon)+(h+p),\qquad (p+\epsilon)+(h-p).
$$
The only decomposition in $H_{33}+H_{2466}$ is $\epsilon+h$.

We will use the following observation twice. Let $T$ be a fixed real two-plane with complex coordinate $Z$. In the complexification use $t=(1,-i)/\sqrt2$ in orthonormal real coordinates so a real field with complex coordinate $Z$ has vector form $(Z t+Z^*\bar t)/\sqrt2$, with $t\cdot\bar t=1$. Suppose:
* the projection of $D$ to $T$ is $e_p\gamma$ in this coordinate, $\gamma$ supported on $\pm e$;
* at $h\pm p$ the projected coefficients of $Q$ are $x t,y\bar t$, respectively;
* the products $X\cdot Y$ and the two endpoint products in the coefficient of $D\cdot Q$ at each $h\pm e$ are unchanged by projecting to $T$.

Then the real three-vector
$$
                         U=(d,\operatorname{Re}\gamma,\operatorname{Im}\gamma)
$$
has span at most one. Indeed in the scalar-plus-plane space the nonzero vector $\zeta=(c_h,x t+y\bar t)$ is isotropic by (1). Removing the $p$ rotation translates the two opposite polarizations to the same frequency $h$. Direct expansion using $t\cdot t=\bar t\cdot\bar t=0$ gives
$$
       U_\epsilon\cdot\zeta
         =d_\epsilon c_h+D_{-p+\epsilon}\cdot X+
                         D_{p+\epsilon}\cdot Y=0
            \qquad(\epsilon=\pm e).
$$
If $U$ spanned at least two real dimensions, their complexified perpendicular in real three-space would be zero or the complexification of a real line, containing no nonzero isotropic vector. This proves the observation.

## 3. Restricting the shell-33 residual when its real span is at least three

In this section assume $\dim\operatorname{span}D\ge3$.

### Case I: $X\cdot\bar Y\ne0$

Every three of the four endpoint vectors have nonsingular Gram matrix: the three diagonal entries are zero and the three distinct off-diagonal entries are nonzero by (1), the case assumption, their conjugates and positivity of Hermitian norms. Thus a nonzero isotropic $D_z$ cannot be perpendicular to three of them. Only $L,-L$ remain by the contact table. On $L$ the two coefficients are perpendicular to both $X,\bar Y$ and are mutually perpendicular: their sum $2p$ is unique and absent from $d^2$. They are isotropic in the nondegenerate two-dimensional perpendicular to $X,\bar Y$, hence proportional if both present. With their conjugates this gives real span at most two, impossible.

### Case II: $X,\bar Y$ independent and $X\cdot\bar Y=0$

Their span $E$ is a maximal isotropic plane, with conjugate complement $\bar E$. We use the complex coordinates of $E$: if $Z$ is the lift of a complex two-vector to a Hermitian orthonormal basis of $E$, its real vector is $(Z+\bar Z)/\sqrt2$. From the contact table, each coefficient on $L\cup J_1\cup J_2$ is perpendicular to $X,\bar Y$, hence belongs to $E$. Opposite signs belong to $\bar E$; all others vanish. Thus the two complex coordinates of $D$ are supported in the six-point list.

The identity $|D|^2=1-d^2$ gives Hermitian orthogonality for vectors at any two different list points except the pair in $L$, by distinctness of all 30 ordered differences and the fact that $d^2$ permits only $\pm2e$ off zero. Vectors at $J_1$ are Hermitian-perpendicular to $X$ (they annihilate $\bar X$), and those at $J_2$ to $\bar Y$. The two resulting lines are not perpendicular to each other, since $X,\bar Y$ have nonzero Hermitian pairing by (1). Thus at most one extra coefficient on $J_1\cup J_2$ is present.

If an extra occurs, take as $T$ the complex coordinate line perpendicular to that extra vector, viewed as a fixed real two-plane. The coefficients on $L$ lie in $T$ in these coordinates, so its projection is $e_p\gamma$ as in §2. At least one of $X,\bar Y$ is entirely on that line, by the $J_1,J_2$ orthogonalities. Hence projecting both endpoints onto the real $T$ preserves $X\cdot Y$, and preserves both products with the coefficients on $\pm L$ since those are already in $T$. The projected $X,Y$ have the indicated opposite polarizations. The observation now forces $(d,\operatorname{Re}\gamma,\operatorname{Im}\gamma)$ to have span at most one. But its norm square is constant, since the extra term is a single complex monomial of constant length perpendicular to $T$. The constant must be positive, or $D$ would span at most two dimensions. A real single-direction sinusoid cannot have constant positive norm in a fixed real line. This contradiction excludes every extra.

We are left with **form I**:
$$
                      D=e_p F,\qquad F=F_+ e_e+F_- e_{-e},
$$
in two complex coordinates, with $F_+,F_-$ independent. Otherwise $D$ would lie in a single complex line. Here $X\in E$ and $Y\in\bar E$.

### Case III: $X,\bar Y$ proportional

Let $T$ be the real plane corresponding to this isotropic line and its conjugate. Now $X,Y$ lie entirely in its complexification, on opposite polarizations. All contacts except $\pm L$ still force orthogonality to both polarizations, because each occurs twice among the four endpoints and at most one exception is allowed. On $L$ the projection lies on the line of $X$ by perpendicularity to $X$ within the plane. Hence in a suitable orientation the projection to $T$ is $e_p\gamma$ with powers $\pm e$ for $\gamma$. The observation of §2 applies. The projection is nonzero since $D$ has real span at least three. Thus for a nonzero real sinusoid $f$ on $\pm e$,
$$
                  d=c_0 f,\qquad \gamma=c_1 f,\qquad c_1\ne0,
$$
with $c_0$ real and $c_1$ complex.

Write $Z$ for the projection of $D$ onto the complementary real plane, in complex coordinates. Its squared modulus is $1-(c_0^2+|c_1|^2) f^2$, nonconstant with only $\pm2e$ off zero. The width rule puts the support of $Z$ on a line parallel to $e$, with endpoints differing by $2e$. Since both endpoints lie on $S_{33}$, they are $s\pm e$ with $s$ integral, $s\perp e$, $|s|^2=32$, and no other frequency of $Z$ is possible. Conjugating this second complex coordinate if needed gives $s=p$ or $r=(0,4,-4)$.

For $s=p$ we again have form I by the same span argument; $X$ and $\bar Y$ belong to its positively oriented complex plane. Otherwise we obtain **form II**:
$$
                        D=(e_p\gamma,e_r\delta)
$$
with $\delta$ supported on $\pm e$. Neither $\delta$ nor $\delta^*$ is a complex multiple of the real $f$, since this would make the unit norm of $(d,D)$ a constant times $f^2$. Here $X,Y$ are entirely in the first real plane, on its two opposite polarizations.

## 4. A high coefficient trapped in a real line

In forms I and II put $s=p$ and $s=r$ respectively. Apply the same pointwise real isometry to each of the three five-coordinate columns, leaving the scalar coordinate unchanged and multiplying the two complex residual coordinates by $e_{-p},e_{-s}$. Denote the resulting columns by $\mathcal D,\mathcal A,\mathcal Q$. They remain orthonormal. The unit vector $\mathcal D$ uses only $\pm e$, so is a circle in a fixed plane.

**The middle frequencies.** In the scalar and two complex coordinates write $\mathcal A=(a,U,V)$ and $\mathcal D=(d,F_1,F_2)$. Then
$$
             2da+F_1^*U+F_1 U^*+F_2^*V+F_2 V^*=0.           \tag{2}
$$
A star denotes conjugation of values. At an index $l$, the potential coefficients of $U,U^*,V,V^*,a$ have the respective tests
$$
 l+p\in S_{441},\quad l-p\in S_{441},\quad
 l+s\in S_{441},\quad l-s\in S_{441},\quad l\in H_{441}.
$$
Label the tests $0,1,2,3,4$ in that order. For either value of $s$, no two indices passing any test differ by $2e$, so after multiplication by the powers $\pm e$ in (2) each index is separate. The exact joint test lists are:

* For $s=p$, the only nonempty sets are $\{0,2\},\{1,3\}$ and $\{0,1,2,3,4\}$, the latter exactly on $H_{441}$. In the first case the vector coefficient of $(U,V)$ must be Hermitian-perpendicular to both $F_+,F_-$, hence zero. The second is the conjugate case.
* For $s=r$, the only nonempty sets are singletons from $0,1,2,3$; mixed pairs with one index each from $\{0,1\},\{2,3\}$; and $\{0,1,4\}$ or $\{2,3\}$. Singletons force zero by the nonzero multiplier. Mixed pairs force zero because $\gamma,\gamma^*$ are nonzero multiples of $f$ while neither $\delta$ nor $\delta^*$ is such a multiple. The last two sets occur exactly on $H_{441}$ and $\{l\in S_{409}:l\perp r\}$, respectively.

Thus every frequency of $\mathcal A$ has squared length 409 and first coordinate of magnitude 11. Since the products with the two modes of $\mathcal D$ separate (a difference $2e$ between two such frequencies is impossible), $\mathcal A$ is confined to the fixed real three-space perpendicular to the plane of $\mathcal D$. By the [three-space lemma](theorem.md) the unit $\mathcal A$ is itself a circle on some $\pm l$ with $|l_1|=11$. These two fixed real planes are perpendicular.

**The occupied high index.** The scalar coordinate of $\mathcal Q_h$ is exactly the chosen $c_h\ne0$. In form I, its remaining coefficient is $X+Y$ in the complexified real space: the positive-polarization projection at $h+p$ contributes $X$, the negative-polarization projection at $h-p$ contributes $Y$, and these are exactly the assigned polarizations. In form II the same is true in the first plane; the second plane contributes nothing since $h\pm r$ are not on $S_{2466}$. Therefore (1) gives
$$
          \mathcal Q_h\cdot\mathcal Q_h=c_h^2+2X\cdot Y=0 .
$$
There is no need to infer isotropy from the full norm of a mixed-shell rotated field.

The rotations have zero first frequency coordinate. Neither $S_{2466}$ nor $H_{2466}$ has first coordinate of magnitude $6,14,18$ or $38$. Thus $\mathcal Q$ has no modes at $h\pm2e$ or $h\pm2l$: the corresponding magnitudes are $14,18$ and $6,38$ in some order. Comparing at $h\pm e$ in $\mathcal D\cdot\mathcal Q$ and $h\pm l$ in $\mathcal A\cdot\mathcal Q$ shows $\mathcal Q_h$ is perpendicular to the complexifications of both circle planes, for both signs. Their perpendicular in the real five-space is a line. Its complexification contains no nonzero isotropic vector, contradicting the preceding calculation. This finishes the span-at-least-three case.

## 5. The residual $D$ has real span at most two

We include the two-plane transfer argument here. It is a specialization of the method in the [earlier three-singleton exclusion](https://github.com/blakestone-x/math/blob/58ad14304f9716c169d412134e6a117be560f26e/stochastic-wall-transport/five-shell-two-singletons-eight-2335/theorem.md).

If $d=0$ then $D$ would be a unit field in a fixed plane and the full 33 column would be a singleton, contrary to the hypothesis. With $d\ne0$, identify a fixed plane containing $D$ with $\mathbb C$. Then $|D|^2=1-d^2$ has width zero in all horizontal directions and a nonzero term at $2e$. By the support-width rule and shell 33, we have
$$
 D=e_b\gamma,\quad \gamma=C_+e_e+C_-e_{-e},\quad C_+C_-\ne0,
 \qquad b\in\{p,-p,r,-r\}.
$$
Indeed the two modes at difference $2e$ have integral horizontal midpoint $b$ on shell 32; the line through that midpoint meets the sphere only at the two stated modes. Choose orientation so $b=p$ or $r$.

For $m=441,2466$ denote the corresponding scalar by $u_m=a,c$ respectively, and the projection of that residual onto the $D$ plane by $e_b Z_m$. Orthogonality gives
$$
             \gamma^* Z_m+\gamma Z_m^*=-2d u_m .              \tag{3}
$$
For each horizontal frequency $j$ of $Z_m,Z_m^*$ the possible squared vertical exponents are $m-|j+b|^2$ and $m-|j-b|^2$ respectively. If the $u_m$ group at $j$ vanishes, then either both left groups vanish or their largest absolute exponents must agree: multiplication by $\gamma,\gamma^*$ increases each nonzero maximum by exactly one because both extreme coefficients are nonzero. Thus any surviving such $j$ is perpendicular to $b$.

If $b=r$, choose the horizontal part $j$ of the occupied $h$ for $m=2466$. The two formal squares are $-272,784$, so the left side is either zero or has largest absolute exponent $28+1=29$; the right side has $16+1=17$. This is impossible. Hence $b=p$. All $H_m$ modes are already perpendicular to $p$, and the homogeneous-group argument puts all of $Z_m$ on $H_m$ as well.

There is no difference $2e$ in either $H_m$. Comparing at the two shifted frequencies from each $q\in H_m$ therefore gives the two-term polynomial identity
$$
                \gamma^*(Z_m)_q+\gamma\overline{(Z_m)_{-q}}
                        =-2d(u_m)_q .
$$
If $\gamma,\gamma^*$ were dependent, $\gamma$ would be a constant phase times a real sinusoid independent of $d$, since their squared moduli sum to one. The identity at $h$ would force $c_h=0$. Thus they are independent, and $Z_m=\kappa u_m$ with the **same constant** $\kappa$ for both values of $m$, since the coefficient matrix and $d$ are fixed.

It follows that the two original scalar-plus-plane blocks are the same unit real direction field multiplied by
$$
               b_m=\sqrt{1+|\kappa|^2}\,u_m .
$$
In the other fixed residual plane let the corresponding complex coordinates be $Y_m$. Then $(b_m,Y_m)$ for $m=441,2466$ are unit and pointwise perpendicular as real triples, with $b_{2466}\ne0$. We finish directly.

If $b_{441}=0$ then $Y_{441}$ is a unit monomial on shell 441, and $Y_{2466}=i fY_{441}$ with $f$ a real scalar on shell 2025, by the two translated signs of each frequency. This contradicts $f^2+b_{2466}^2=1$ since $b_{2466}$ is on 2434.

Otherwise take a frequency $v$ of $b_{441}$. The term at $2v$ in $|Y_{441}|^2=1-b_{441}^2$ forces frequencies with midpoint on $S_{32}$ perpendicular to $v$, necessarily $\pm p$ as checked for the four possible $v$. Width along $p$ is zero. Hence after a common shift by one of $\pm p$ the real and imaginary parts of $Y_{441}$ and $b_{441}$ form a real unit triple on shell 409 in $p^\perp$. The [three-space lemma](theorem.md) places it on one pair $\pm v$; write $Y_{441}=e_{\pm p}\eta$ with both coefficients of $\eta$ nonzero by the original doubled term.

Repeat (3) with this common carrier, $\eta,b_{441}$ in place of $\gamma,d$, $b_{2466}$ on the right and $Y_{2466}$ shifted back on the left. For clarity, group frequencies as $j+\alpha v$ with $j\perp v$. The squared exponents on the left before multiplication are $(2466-|j\pm p|^2)/|v|^2$ in some order. The same extreme argument applies even to rational $\alpha$, and every nonzero group from $b_{2466}$ already has $j\perp p$. Thus the shifted complex field is supported on $H_{2466}$. No two of those modes differ by $2v$ (§1 and the checker). As before dependence of $\eta,\eta^*$ would force $b_{2466}=0$, and independence makes the shifted field a constant times $b_{2466}$. Its squared modulus plus $b_{2466}^2$ cannot be the constant one by the scalar test. This completes the nonunit branch. $\square$

## Exact arithmetic

The [checker](nonunit_verify.py) scans all signed frequencies for the chosen normalized $p,h$, checking the full orbit separately. At each signed shell-33 point and endpoint it computes every alternative decomposition or possible scalar product contribution; the table lists only allowed contacts and never presumes an allowed pairing is nonzero. The rotated test lists use all four shifted copies of the entire shell 441, including both signs of each complex coordinate, and all allowed scalar indices. The tested separations and the occupied-chord uniqueness are independent of all coefficient choices. See [replay](nonunit_replay.txt).
