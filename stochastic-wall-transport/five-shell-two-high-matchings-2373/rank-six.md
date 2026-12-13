# Rank six: two high matchings force a common horizontal center

Assume the hypotheses of the [six-space theorem](theorem.md) and $\operatorname{rank}P=6$.

## 1. Interacting edges

In either high field, an isolate in the corresponding matching is absent: its coefficient would annihilate the full coefficient space of $P$. Call an edge active if either endpoint coefficient is nonzero. Its two coefficients must be nonzero and independent, since otherwise the edge restriction is a scalar times a constant vector perpendicular to all $P$ coefficients. They are isotropic and mutually perpendicular by the matching argument in the theorem. Hence together with their conjugates they span the complexification of a real four-space.

In the 2466 matching an active edge cannot have squared length 128. Indeed, in this case $q-r=2p$ with $p\in S_{32}$, and the only low pair realizing this difference is $p,-p$ by equality in the diameter bound. Thus $Q_q$ annihilates all $P$ coefficients except possibly the one at $-p$, and $Q_r$ all except possibly the one at $p$. Removing one vector from a spanning set leaves codimension at most one. The two annihilators are therefore lines since the high coefficients are nonzero, and they are conjugate by reality. This makes $Q_q\cdot Q_r\ne0$, impossible.

Let $\mathcal B$ be the 48 vertices of the 2467 matching and $\mathcal Q$ the 72 vertices of the remaining 2466 edges of squared length 64, excluding isolates throughout. In $\mathcal B+\mathcal Q$ there are 3,360 sums with one representation and 48 with two. The [checker](verify.py) verifies the following full description. Put
$$
     H=(35,35,0),\quad v=(2,-2,0),\quad j=(0,0,3),\quad d=(0,0,4).
$$
For $x=H+v+j=(37,33,3)$, the only $y\in\mathcal Q$ for which $x+y$ repeats are $y=-H\pm d$, with partner representation
$$
                         (x-2H)+(y+2H).
$$
For every other $x$ apply the same signed permutation to these expressions as to $(37,33,3)$. Equivalently, the center $H$ associated with $x$ has zero in the coordinate of magnitude three and values 35 with the signs of $x$ in the other two coordinates.

For **each** pair of active edges, one of each high field, at least one cross sum between their endpoints or their negatives must repeat in $\mathcal B+\mathcal Q$. Otherwise $B\cdot Q=0$ makes the corresponding two real four-spaces perpendicular, impossible within six dimensions. This is only a necessary test; we do not assume the partner representation is active.

Normalize one active 2467 edge as $H+j\pm v$. The endpoints and their negatives have associated center $\pm H$. The collision description forces every active 2466 edge to have endpoints $H\pm d$ or $-H\pm d$ (these are edges in the matching). There is at least one such edge by (1), with its negative by reality. Applying the same test to it and every 2467 edge forces all 2467 centers to be $\pm H$. Thus
$$
 \operatorname{supp}Q\subseteq\{\pm H\pm d\},\qquad
 \operatorname{supp}B\subseteq\{\pm H\pm v\pm j\}.             \tag{1}
$$

## 2. Removing the horizontal rotation

No sum of two indicated $Q$ frequencies has squared length $4\cdot2433$: the possibilities divided by four are $0,16,2450,2466$. Thus any occupied frequency of $c$ would contradict the norm identity at its double. So $c=0$ and $Q$ is unit. As a two-pair field it has two perpendicular circular planes. Choose complex coordinates so
$$
             Q=e_H(a e_d,b e_{-d},0),\qquad
                       a,b>0,\quad a^2+b^2=1 .
$$
We claim the first two complex coordinates of $B$ have the form $B_1=e_HU,B_2=e_HV$ with $U,V$ supported in $\{\pm v\pm j\}$. At sums of two frequencies both with horizontal center $H$, or both with $-H$, the collision description gives uniqueness. Hence the complexified real coefficients of $B$ at positive-center points annihilate both positive-center coefficients of $Q$, and likewise for the negative center. In the chosen complex coordinates a positive-center $Q$ coefficient is a nonzero multiple of $(1,-i)$ in its real plane, and pairing with it reads the conjugate-coordinate component of $B$. Its vanishing means the complex coordinate of $B$ has no negative-center mode there. This holds for both planes.

Consequently $Q\cdot B=0$ reads
$$
                 e_{-d}(aU+bV^*)+e_d(bV+aU^*)=0 .
$$
The two terms have disjoint vertical exponents (third coordinates $-7,-1$ and $1,7$), so $U=bF,\ V=-a F^*$ with $F$ supported in $\{\pm v\pm j\}$. This is nonzero because $\operatorname{rank}B\ge3$. The remaining complex coordinate $B_3$ satisfies $|B_3|^2=1-|F|^2$, invariant along $H$. By the scalar height-width rule in the theorem, if nonzero it has only one $H$-height. Thus it uses only one sign of the center in (1). Conjugating the third coordinate for all fields if necessary, we have
$$
                   B=e_H(b F,-a F^*, Z),\qquad
                    |F|^2+|Z|^2=1,                          \tag{2}
$$
with $Z$ supported in $\{\pm v\pm j\}$.

## 3. Incompatible vertical powers

In the equations $P\cdot Q=P\cdot B=0$, the complex products $Q^\dagger P,B^\dagger P$ have all frequencies of strictly negative $H$-height, while the conjugates have strictly positive height. Indeed the offsets in (1) are perpendicular to $H$ and $|H|^2=2450>32$. Thus the complex products themselves vanish.

The first gives
$$
              P=(b e_d L,-a e_{-d} L,z)
$$
with $L\ne0$ since $P$ has rank six. The shell-32 tests on both signs give $\operatorname{supp} L\subset S_{16}\cap d^\perp$, so $L$ is independent of the vertical coordinate $x_3$. By (2) the second gives
$$
              b^2 e_d F^* L+a^2 e_{-d}F L+Z^* z=0 .          \tag{3}
$$
The first two terms are nonzero and have disjoint vertical powers, so $Z\ne0$. The possible powers of $z$ are $0,\pm4$. Its height-zero part times $Z^*$ would have powers $\pm3$, absent from every other term. Thus that part is zero by Laurent cancellation. Write $z=e_d z_++e_{-d}z_-$ with $z_\pm$ independent of $x_3$. Separating the powers $1,7$ from $-1,-7$ in (3) yields
$$
                b^2 F^* L+Z^*z_+=0,\qquad
                a^2 F L+Z^*z_-=0.                          \tag{4}
$$

Fix the horizontal coordinates so $L\ne0$ and $F$ is not identically zero in $x_3$. Such a choice exists since $L$ times a nonzero vertical coefficient of $F$ is not the zero polynomial. Now both $F$ and $F^*$ are nonzero constant multiples of $Z^*$ by (4). The norm identity in (2) therefore makes $F$ have positive constant modulus in $x_3$. But its only possible powers are $\pm3$, so it is a single monomial of nonzero degree, impossible for a function proportional to its conjugate. This finishes rank six. $\square$
