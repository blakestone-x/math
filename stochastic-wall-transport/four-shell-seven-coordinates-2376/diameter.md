# Rank four with two pairs: projection lists and the diameter case

Use the [main proof](theorem.md). Here $P$ has two frequency pairs in perpendicular real planes. Normalize the first representative to $p=(4,4,0)$, the other to $r=(4,-4,0)$ (orthogonal directions) or $r=(4,0,4)$ (oblique). Signed permutations and independent plane orientations give these choices since shell 32 consists of the signed permutations of $(4,4,0)$. Put $e=(0,0,1)$, $u=(4,0,0)$, $v=(0,4,0)$.

## 1. Projecting $Q$

Use complex coordinates on the two planes and their complementary plane, so
$$
                  P=(a e_p,b e_r,0),\qquad a,b>0,\quad a^2+b^2=1 .
$$
Set $L=e_{-p}Q_1,K=e_{-r}Q_2,Z=Q_3$. Then
$$
                     a(L+L^*)+b(K+K^*)=0 .
$$
The four respective support lists are $S_{2466}-p,S_{2466}+p,S_{2466}-r,S_{2466}+r$. In either geometry no three meet. In the oblique case only the first two and last two meet. Their intersections give the terms $i e_p G,i e_r H$ in $Q_1,Q_2$, with real $G,H$ on $S_{2434}$ perpendicular to $p,r$ respectively. These are the **diameter terms**.

In the orthogonal case there are also axial terms, giving
$$
 \begin{aligned}
       Q_1&=i e_p G+b e_v X+b e_u Y,\\
       Q_2&=i e_r H-a e_{-v} X-a e_u Y^* .
 \end{aligned}                                                \tag{1}
$$
Indeed the $L,K$ intersection is $(S_{2450}\cap v^\perp)-u$ and that of $L,K^*$ is $(S_{2450}\cap u^\perp)-v$, with their conjugates supplying the other two. Thus $X,Y$ are complex scalars on those respective **unshifted** transverse circles. The [checker](verify.py) tests the full four lists.

If $G=H=0$, the oblique case already contradicts $\operatorname{rank}Q\ge4$; the orthogonal case goes to the [axial proof](axial.md). Otherwise, relabel the two planes and renormalize the signed axes to assume $G\ne0$.

## 2. A forced high edge

Choose an occupied $g$ of $G$; thus $g=(i,-i,j)$ where $i=\pm33,j=\pm16$. The two points $g\pm p$ are the unique unordered pair summing to $2g$ in the full shell $2466$, since an integral half-difference would have squared length 32 and be perpendicular to $g$, giving only $\pm p$. The nonzero scalar square at $2g$ in the first plane must cancel in $|Z|^2$: no other projection term uses these two endpoints. Indeed their only possible matching difference on the low support is $2p$ by the full graph, and the self-plane terms have the indicated signs. Thus after conjugating the last coordinate if necessary,
$$
                  p+g,\ p-g\in\operatorname{supp}Z .          \tag{2}
$$

Here are details of the signed support bound used next. Let $\mathcal U$ be the high-shell vertices having a neighbor for the differences of $\{\pm p,\pm r\}$. The projection of $Q$ to the first two planes is supported there by the four lists. Its squared norm has no doubled mode $2q$ with $q\in S_{2466}$: in each individual complex coordinate the support contains no opposite pair. In fact the diameter terms occur only on their own translates, with fixed height in each complex coordinate. Their absolute coordinate type is $(16,29,37)$. The axial terms have types $(4,7,49),(4,35,35)$, and in a given complex coordinate the two axial families have their coordinate of magnitude four in different positions and with fixed sign. Thus no two opposite modes can occur there.

Consequently the scalar support test in the [main proof](theorem.md) applies to $Z$ with allowed differences $(\mathcal U+\mathcal U)\setminus\{2q:q\in\mathcal U\}$. With anchors (2) the final possible set is **contained in $\mathcal U$**. The checker obtains 62 remaining points out of $\mathcal U$ of size 64 for the orthogonal case and 14 out of 16 for the oblique case, for all four signed $g$. Within $\mathcal U$ the only shell-33 difference neighbor of each of $g\pm p$ is the other endpoint. So this edge is separately perpendicular to $D$.

## 3. Coordinates forced on $D$

Use real six-space written as three complex coordinates. In the complexification of a real coordinate plane the positive polarization is the line spanned by $(1,-i)$ in its real basis, and the negative polarization is its conjugate. For a complex scalar coordinate $T$ the complexified real coefficient at $q$ is
$$
        \tfrac12 T_q(1,-i)+\tfrac12\overline{T_{-q}}(1,i).
$$
Multiplying the complex scalar by $e_{-p}$ shifts these polarizations by $-p,+p$ respectively.

Let $C_+,C_-$ be the complexified real coefficients of $Q$ at $g+p,g-p$. They are supported in the first and third real planes with positive and negative polarizations respectively, by (2), absence of opposites in $Z$ and the diameter form in the first coordinate. Both are nonzero, isotropic and mutually perpendicular by the unique sum. The vectors $C_+,\overline{C_-}$ span the positive polarization space of these two planes: they cannot be proportional since $C_+\cdot C_-=0$ and $C_-\cdot\overline{C_-}>0$.

The only shell-33 frequencies that can pair with $C_+$ without an isolated sum are $-p\pm e$, because a matching difference $2p$ leaves an integral unit perpendicular to $p$. The same is true for $\overline{C_-}$ by the negative edge. Thus all negative polarization components of $D$ in the first and third planes vanish except at $-p\pm e$. Reality treats the other sign. Rotate all three complex coordinates by
$$
                      (e_{-p},e_{-r},e_{-p})
$$
and write $P',D',A',Q'$ for the resulting real fields. This is one pointwise real isometry. We have $P'=(a,b,0)$, and $D'=(U,V,W)$ with $U,W$ supported in $\{\pm e\}$.

The isolated high edge becomes precisely $\zeta e_g$ with $\zeta=C_++C_-$. This vector is nonzero and isotropic. It belongs to the complexification of the real three-space
$$
                 \mathcal L=\{(i t,0,z):t\in\mathbb R,\ z\in\mathbb C\}
$$
and its first imaginary coordinate is $G_g\ne0$. Its real and imaginary parts span a real plane $\Pi\subseteq\mathcal L$. Since the isolated edge is separately perpendicular to $D$, the values of $D'$ are perpendicular to $\Pi$.

The equation $a\Re U+b\Re V=0$ also restricts the second coordinate. Outside $\{\pm e\}$ any nonzero mode of $V$ would require both signs in $S_{33}-r$, so must be a unit perpendicular to $r$. If $r=(4,0,4)$, neither $r\pm e$ is on shell 33. Then $\Re U=\Re V=0$, with $V$ supported on the other unit axis $\pm(0,1,0)$. The first and third coordinates of $D'$ lie in the real line $\mathcal L\cap\Pi^\perp$ on $\{\pm e\}$. Thus $|D'|^2$ is a sum of two scalar squares on disjoint subsets of shell one, impossible.

## 4. The orthogonal geometry and the 441 field

Now $r=(4,-4,0)$. All coordinates of $D'$ use only $\pm e$, making it a unit circle in a fixed real plane. The fixed perpendicular $\mathcal K$ of $P'$ and this entire plane is a real three-space containing $\Pi$.

The possible real frequencies of $A'$ are in
$$
       \mathcal T_p\cup\mathcal T_r,\qquad
       \mathcal T_b=(S_{441}-b)\cup(S_{441}+b).
$$
No two points of this union differ by $2e$. Thus comparison against $D'$ puts every coefficient in the complexified perpendicular to its plane, so $A'$ takes values in $\mathcal K$ (pointwise orthogonality alone would not give this). Perpendicularity to the constant $P'$ is automatic. For clarity, $\mathcal K$ here is the fixed perpendicular of $P'$ and the entire plane of $D'$; the conclusion about $A'$ uses this separation.

Write $A'=(U_A,V_A,W_A)$. The projection of $\mathcal K$ to the second plane has dimension at most one since it kills $\Pi$. Hence every nonzero frequency of $V_A$ occurs with its negative, so belongs to
$$
                  \Gamma_r=S_{409}\cap r^\perp.
$$
This set misses $\mathcal T_p$. Thus $a\Re U_A+b\Re V_A=0$ forces both real parts zero, and $U_A$ is supported on $\Gamma_p=S_{409}\cap p^\perp$. Each of $\Gamma_p,\Gamma_r$ has four points, all with third-coordinate magnitude 11, and each misses the other list $\mathcal T_r,\mathcal T_p$ respectively. These signed support facts are checked directly.

If $W_A$ is supported on $\Gamma_p$, $A'$ is a unit field on 409 in the fixed three-space $\mathcal K$, hence a singleton. To recall the general three-space argument, order the signed support by strictly decreasing generic linear height, first point $x$, last $-x$. At $x+y$ for any other $y$, all alternative pairs use only earlier points than $y$. Inductively these have coefficients proportional to the isotropic first coefficient, so the coefficient at $y$ is perpendicular to the first and also isotropic. A totally isotropic subspace in complex dimension three has dimension at most one. Thus all intermediate coefficients are proportional to the first, impossible for a conjugate pair. This proves the assertion.

The coefficient of $Q'$ at $g$ is exactly $\zeta$: the first and third planes use just the two specified polarizations of $C_\pm$, and $g\pm r$ are absent from the original shell. The third coordinate of the frequency is unchanged by all rotations. Neither $S_{2466}$ nor its rotated lists have third-coordinate magnitude $6,14,18,38$. Hence neither of $g\pm2e$ nor either $g\pm2l$ for a frequency $l$ of the singleton $A'$ occurs in $Q'$. Comparing at both translates in each dot product puts $\zeta$ perpendicular to the planes of $D',A'$ as well as the constant $P'$. These two planes are mutually perpendicular by distinct singleton shells. The remaining real line cannot contain a nonzero isotropic coefficient in its complexification.

## 5. The possible off-list third coordinate

Suppose instead $W_A$ has a frequency outside $\Gamma_p$. At this frequency only the third plane can contribute, and only one polarization there. Indeed $U_A$ uses $\Gamma_p$, $V_A$ uses $\Gamma_r$ disjoint from $\mathcal T_p$, and both third-plane polarizations would require membership in $\Gamma_p$. The coefficient belongs to $\mathcal K_{\mathbb C}$. Its being a nonzero multiple of a pure polarization makes the third-coordinate projection of the entire real plane of $D'$ vanish.

Since $\Pi$ has a nonzero first imaginary projection, the plane of $D'$ in the first two complex coordinates is now forced by perpendicularity to $P',\Pi$: it is spanned over the reals by $(b,-a,0)$ and $(0,i,0)$. Hence $\mathcal K=\mathcal L$, $V_A=0$ and $U_A=i f$ for real $f$ on $\Gamma_p$. This $f$ is nonzero since otherwise the original $A$ fits in the last plane.

The original third coordinate $Z_A=e_pW_A$ is on 441 with $|Z_A|^2=1-f^2$. For any occupied $l$ of $f$, its doubled term forces a pair of $Z_A$ frequencies at $b_0\pm l$ with $b_0\in S_{32}$ perpendicular to $l$, necessarily $\pm p$. The width rule along $p$ puts all $Z_A$ frequencies at this single height. Then $e_{-b_0} Z_A$ and $f$ form a unit real triple on the same transverse circle 409, hence use just $\pm l$. The choice $b_0=p$ would give the preceding on-list case, so $W_A$ is supported on $-2p\pm l$.

We finish using **both polarizations** in the third real plane. The complex scalar $W_A$ uses $-2p\pm l$, so its conjugate has possible frequencies $2p\pm l$. Thus the real support of $A'$ lies in
$$
                 \{l,-l\}\ \cup\ \{\pm2p\pm l\},
$$
with all signs in the last set independent. At $g+l$ in $Q'\cdot A'$ the contribution from $A'_l$ paired with $Q'_g=\zeta$ is $f_l G_g\ne0$: neither of the third-plane lists contains $l$, and the second coordinate vanishes. Subtracting every possible signed frequency of $A'$ from $g+l$, the complete list of possible $Q'$ frequencies is
$$
           g,\quad g+2l,\quad g+2p,\quad g+2p+2l,\quad
                           g-2p,\quad g-2p+2l .
$$
The three entries with $2l$ have third-coordinate magnitude six or 38, absent from the rotated lists because both $p,r$ are horizontal. For each remaining competitor $q$ the original frequencies could only be $q\pm p$ in the first or third planes, or $q\pm r$ in the second plane.

* At $q=g+2p$, only $q-p=g+p$ lies in $S_{2466}$. To shift to $q$ it would have to carry **negative** polarization, but $C_+$ is purely positive.
* At $q=g-2p$, only $q+p=g-p$ lies in $S_{2466}$. To shift to $q$ it would have to carry **positive** polarization, but $C_-$ is purely negative.

In particular neither of these competitors occurs. The [checker](verify.py) tests these six signed keys for every $g\in S_{2434}\cap p^\perp$ and $l\in\Gamma_p$, including the availability of each signed preimage in both carrier lists. This leaves the nonzero product $f_l G_g$ uncancelled, excluding the diameter case. $\square$
