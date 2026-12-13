# Two orthogonal frequency pairs: only axial terms remain

Use [the projection lists](diameter.md) with $G=H=0$. Thus
$$
 \begin{aligned}
  &u=(4,0,0),\quad v=(0,4,0),\quad e=(0,0,1),
                   \qquad p=u+v,\quad r=u-v,\\
  &P=(a e_p,b e_r,0),\qquad
       Q=(b e_v X+b e_u Y,-a e_{-v}X-a e_u Y^*,Z)
 \end{aligned}
$$
where $a,b>0$, $a^2+b^2=1$, $X,Y$ are complex scalars on
$\mathcal X=S_{2450}\cap v^\perp$, $\mathcal Y=S_{2450}\cap u^\perp$ respectively. The two nonzero coordinates on either circle have absolute values $(7,49),(35,35),(49,7)$. At least one of $X,Y$ is nonzero since $Q$ has rank at least four.

## 1. The axial terms cannot coexist

Set $L=e_{-u}X$, $K=e_{-v}Y$, with possible lists $\mathcal I=\mathcal X-u$, $\mathcal J=\mathcal Y-v$. Then
$$
 1-|Z|^2=|L|^2+|K|^2+
                 2\Re\big(b^2 L K^*+a^2 L K\big).             \tag{1}
$$
The first-coordinate list of $\mathcal I$ and the second-coordinate list of $\mathcal J$ are both
$$
                    I=\{-53,-39,-11,3,31,45\},
$$
disjoint from $-I$ and missing zero. The other horizontal coordinate in each list is zero. Thus the four products in the mixed term use four disjoint horizontal sets, also disjoint from both unmixed terms.

Suppose both scalars occur. Pick a nonzero slice of $L$ at one fixed first coordinate and a nonzero slice of $K$ at one fixed second coordinate. Let $x$ be the frequency with largest third coordinate in that slice of $L$, and $y,z$ the largest and smallest respectively in the slice of $K$. Then the two products in (1) force **both** differences
$$
                            x+y,\qquad x-z
$$
in $|Z|^2$: the respective extreme terms are unique within their slices, and the horizontal coordinates select these slices and products separately. Here $z=y$ or $y$ has positive third coordinate and $z$ reverses that sign.

Use the scalar support test of the [main proof](theorem.md) with allowed differences
$$
    (\mathcal X+\mathcal X)\cup(\mathcal Y+\mathcal Y)
       \cup\pm(\mathcal I+\mathcal J)\cup\pm(\mathcal I-\mathcal J).
$$
The first two sets have smaller radius than $2\sqrt{2466}$, and the mixed ones have odd first and second coordinates, so no doubled frequency of the high sphere occurs. There are 667 allowed differences. For each of the 216 choices of $x,y,z$ just described, use every pair of ordered representations of $x+y$ and $x-z$ as differences on $S_{2466}$. Take the union of their endpoints as mandatory modes of $Z$. The [checker](verify.py) rejects all 3,224 choices: 2,288 in the first pass, 920 in the second and 16 in the third. This proves the claim.

## 2. One surviving axis

Swapping the first two torus axes and conjugating the second complex coordinate if needed interchanges the two forms, so assume
$$
                 Q=(b e_v X,-a e_{-v}X,Z),
                   \qquad |X|^2+|Z|^2=1,\quad X\ne0 .         \tag{2}
$$
If $Z\ne0$, its support lies at a single second coordinate $h$ by the width rule along $v$.

If $Z=0$ or $|h|=4$, conjugate the second complex coordinate and, if necessary, the third so that before demodulation the complex coordinates of $Q$ all have second frequency coordinate $+4$. Remove $e_v$ from all three coordinates of every field. This gives
$$
          P_0=(a e_u,b e_{-u},0),\qquad
          Q_0=(bX,-a\bar X,Z_0)
$$
with $Z_0$ zero or on $\mathcal X$. Thus $Q_0$ is a unit field on the transverse circle in the fixed real four-space
$$
                 \mathcal V=\{(b\xi,-a\bar\xi,\eta):
                                               \xi,\eta\in\mathbb C\}.
$$
It uses at most two antipodal pairs by the circle observation. With one pair the original $Q$ has at most two pairs and by rank four has both, so the [edge lemma](theorem.md) applies to the edge $w\pm v$ isolated from its negative for all three lower fields. With two pairs the real coefficient planes span $\mathcal V$. Distinct points of $\mathcal X$ have distance greater than $2\sqrt{33}$ by the checker. Every frequency of the transformed $D_0$ has projection to $v^\perp$ of length at most $\sqrt{33}$ since only shifts by $\pm v$ were applied. Thus the sums of $D_0$ with different $Q_0$ modes do not mix. All coefficients of $D_0$ annihilate $\mathcal V$, so $D_0=(a\xi,b\bar\xi,0)$. The two nonzero coordinate tests on $\xi$ require $|q\pm v|^2=33$ at each frequency, so $D_0$ is on 17 in the plane of $P_0$. Its unit norm and perpendicularity to $P_0$ would make a real multiplier on shell one have constant square one.

We may therefore assume $Z\ne0$ and $|h|\ne4$.

## 3. A clean pair of endpoints for shell 33

For any occupied $w$ of $X$, the opposite $-w$ is absent from $X$. Indeed the two complexified real coefficients of $Q$ at $w\pm v$ have zero mutual product by the uniqueness of their sum in $S_{2466}+S_{2466}$. In the first two planes their product is $(a^2+b^2)X_w\overline{X_{-w}}/2$ by (2); the third coordinate has no contribution at these points since $|h|\ne4$.

Suppose one pair $w\pm v$ has no difference in $S_{33}-S_{33}$ with any other occupied point of the real support of $Q$ outside this pair. The restriction there is then separately perpendicular to $D$. Both modes come from the two positive complex coordinates in (2) at $X_w$ alone. Consequently
$$
     b e_{-v} D_1-a e_v D_2=0,\qquad
     D=(a e_v M,b e_{-v}M,T),
$$
where $M$ lies on $S_{17}\cap v^\perp$ by the two signs. Orthogonality to $P$ gives $M=i e_u f$ for real $f$ on shell one perpendicular to $u,v$, thus on $\pm e$. Here $f\ne0$ by rank. From $|T|^2=1-f^2$, width and the doubled term show $T$ has just two frequencies $s\pm e$ with $s\perp e$, $|s|^2=32$: the support is on a line parallel to $e$, and it contains two points differing by $2e$. Write $T=e_s\gamma$ with both powers $\pm e$ present in $\gamma$, and $s\in\{\pm p,\pm r\}$.

The first two complex coordinates have zero Hermitian interaction between $D$ and $Q$. Thus for $U=e_{-s}Z$ we have
$$
                           \gamma^* U+\gamma U^*=0.
$$
Group frequencies by the horizontal projection $l$ onto $e^\perp$. The squared vertical exponents in $U,U^*$ respectively are $2466-|l+s|^2$ and $2466-|l-s|^2$. Each nonzero group increases its maximum absolute degree by one upon multiplication by $\gamma^*$ or $\gamma$, since both endpoint coefficients are nonzero. Thus cancellation requires $l\cdot s=0$, so $U$ lies on $S_{2434}\cap s^\perp$. There every third coordinate has magnitude 16; no shifts by $2e$ occur. Comparing the two translates from each $q$ separately gives $\gamma^* U_q+\gamma\overline{U_{-q}}=0$ as a two-term identity. Since $Z\ne0$, $\gamma$ must be a constant phase times a real scalar, and the equation makes $U$ a constant phase times a real scalar as well. But $|U|^2=1-|X|^2$ is invariant along $v$, forcing a single second coordinate for $U$, necessarily zero by reality up to phase. None of $S_{2434}\cap s^\perp$ has zero second coordinate. This excludes a clean pair.

## 4. A possible extra endpoint still gives a contradiction

Select an occupied $w$ of $X$. No other center in $\mathcal X$ can interfere at shell 33 by the spacing above. By §3 there must therefore be an extra mode $z$ from the third plane, at a nonzero shell-33 difference from $w+v$ or $w-v$. Conjugate the third coordinate for every field to put $z$ in the complex support of $Z$. Direct enumeration against the entire high shell gives 32 ordered choices of $w,z$ away from the first two planes' possible supports, with $h=z_2$ satisfying $|h|=1$ or 7. For each such choice the three frequencies
$$
                   \mathcal C=\{w+v,\ w-v,\ z\}                 \tag{3}
$$
are separately isolated as a group for $D$, as we now justify.

All complex $Z$ modes are on the single slice of second coordinate $h$. After dropping this coordinate they lie on a circle. No two are opposite in that transverse circle: their doubled transverse difference would have to occur in $|X|^2$, but no twice-transverse point is in $\mathcal X-\mathcal X$ for these heights, by the checker. More explicitly a pair of opposite transverse points uniquely contributes the difference twice one of them. Any nonzero difference of two present points now also has a unique representation **among the present points**: the only other ordered representation on the full circle reflects both endpoints through zero and swaps them. Thus every such difference belongs to $\mathcal X-\mathcal X$ by (2). Consequently the complex support is contained in
$$
                   \mathcal R_z=\{q\in S_{2466}:q_2=h,\
                                           q-z\in\mathcal X-\mathcal X\}.
$$
The checker tests all nonzero shell-33 differences between (3) and the remaining candidates
$$
          \big((\mathcal X+v)\cup(\mathcal X-v)\cup
                        \mathcal R_z\cup(-\mathcal R_z)\big)\setminus\mathcal C,
$$
where the last subtraction denotes removal of the three displayed points. None occur. Also the group is disjoint from its negative. This proves the isolation.

Since $X_{-w}=0$ and $-z$ cannot occur in $Z$ at the height $h\ne0$, the three modes in (3) come just from the indicated complex coordinates, not their conjugates. In the expression for $D\cdot Q$ their separate cancellation, equivalently that of their negatives, gives
$$
           b e_{-v}D_1-a e_vD_2+
                      \lambda e_{w-z}D_3=0,\qquad \lambda\ne0 .
$$
For $L=e_{-p}D_1,\ K=e_{-r}D_2$ this and $P\cdot D=0$ read
$$
          aL+bK=i f,\qquad bL-aK=-\lambda R,\qquad
                       R=e_{w-z-u}D_3
$$
with $f$ real. Use the possible lists
$$
              K_1=S_{33}-p,\quad K_2=S_{33}-r,\quad
              V_3=S_{33}+w-z-u
$$
for $L,K,R$. At any occupied $f$ frequency $q$, both $q$ and $-q$ must lie in $K_1\cup K_2$. Each sign must also lie in $(K_1\cap K_2)\cup V_3$, since if just one of $L,K$ can contribute, a nonzero $f$ also forces $R$ there. The checker finds the resulting symmetric set is $\{\pm e\}$ for all 32 choices. Conversely a nonzero $R$ mode requires membership in $K_1\cap K_2$ or a nonzero $f$ at that index. The test gives
$$
                    V_3\cap\big((K_1\cap K_2)\cup\{\pm e\}\big)
                       =\varnothing .
$$
Thus $R=0$ and $D_3=0$. The real orthogonal two-by-two change of coordinates just displayed gives $|D|^2=f^2$, impossible on shell one. This completes the axial case and the four-shell lower bound. $\square$
