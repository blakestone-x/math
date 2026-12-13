# Unit branch: rectangular support on shell 2466

Use the [reduction and conventions](theorem.md) with $c=0$. Then $Q$ is a nonsingleton unit field in a fixed real four-space, and $D,A$ are each perpendicular to $Q$ within it. We allow $|D|^2=1-d^2$ and $|A|^2=1-a^2$ with $d,a$ on shells $1,409$. Our argument also uses $D\cdot A=-da$.

## 1. Support classification

**Lemma.** Every unit real shell-2466 field in $\mathbb R^4$ has either a single antipodal pair, two pairs with perpendicular real planes, or all eight vertices of an orthogonal rectangular box $\pm l\pm f\pm j$ with nonzero, mutually perpendicular half-axes in $\tfrac12\mathbb Z^3$.

The method is the [signed two-ruling test on shell 2467](https://github.com/blakestone-x/math/blob/8adbe4bd568067d88e451a38f747c9cf1cdbe076/stochastic-wall-transport/five-shell-rectangular-2467-2350/theorem.md), here applied independently on the larger shell; half-integral shifts are essential. The [checker](unit_verify.py) contains the entire finite reduction.

### Maximal face

Write $U_x$ for a coefficient. Each is isotropic by the unit identity. If all pairings away from antipodes vanish then the occupied pairs span mutually perpendicular real planes, giving at most two pairs. Otherwise choose a nonzero sum $n=x_1+x_2$ of greatest length with $U_{x_1}\cdot U_{x_2}\ne0$. There is another unordered pair $x_3,x_4$ at that sum with nonzero pairing, by cancellation. Their common plane has $x\cdot n=|n|^2/2$. Every cross sum between the two pairs has projection $n$ along $n$ but is not $n$, hence is longer. All those cross pairings vanish. Thus the four coefficients have a nonsingular Gram matrix. No other point at or beyond that plane can occur, since it would pair trivially with all four and therefore vanish. The same holds for the opposite plane. Put
$$
             l=n/2,\quad f=(x_1-x_4)/2,\quad j=(x_1-x_3)/2.
$$
Then $x_1=l+f+j,\ x_2=l-f-j,\ x_3=l+f-j,\ x_4=l-f+j$. Equal squared norms give mutual perpendicularity; all three axes are nonzero. The eight signed points are called the core. All extra points must satisfy $2|x\cdot n|<|n|^2$.

### The labels and their geometry

The map
$$
 z\longmapsto\begin{pmatrix}z_1+i z_2&z_3+i z_4\\-z_3+i z_4&z_1-i z_2\end{pmatrix}
$$
takes the bilinear square to the determinant. A nonzero isotropic coefficient gives a rank-one matrix $u v^{\mathsf T}$, hence two projective lines. Two coefficients have vanishing pairing exactly when one respective line agrees, by the determinant of the sum. Complex conjugation of a coefficient induces on each line the involution $[u]\mapsto[J\bar u]$ with $J(z_1,z_2)=(-z_2,z_1)$. This follows by conjugating the matrix and multiplying by $J$ on the left and $J^{\mathsf T}$ on the right. The line involution has no fixed point since its square on vectors is $-I$.

In each of the two rulings, label a named line by 1 and its involute by $-1$. Since opposite corners of the maximal face pair nontrivially and adjacent corners pair to zero, up to exchanging the rulings the four labels in the order $x_1,x_2,x_3,x_4$ must be
$$
               (1,1),\quad (L,R),\quad (1,R),\quad (L,1).
$$
Here $L,R$ are independently $-1$ or a different line labeled 2 with involute $-2$. Opposite frequencies have negated labels.

If $L=-1$, the first **cut** tests whether each occupied frequency $x$ has first label $\sigma=\pm1$ and $x\cdot f=\sigma |f|^2$. If $R=-1$, the second cut analogously uses the second label and $j$. The core passes each available cut. If the whole support passes the first cut then the positive-label coefficients lie in a fixed totally isotropic plane $E$ (one factor fixed) and the negative ones in $\bar E$. These are complementary by positivity of the Hermitian norm. The pointwise operator multiplying $E$ by $e_{-f}$ and $\bar E$ by $e_f$ is real orthogonal since it commutes with conjugation and preserves the bilinear form. On a doubled torus the transformed field is unit with support on a circle in $f^\perp$. On a circle, each nonzero sum fixes its two summands up to order by the midpoint and perpendicular half-chord. Thus distinct antipodal pairs have perpendicular real planes. At most four signed frequencies fit, and the core already supplies the four $\pm l\pm j$, with no cancellation between complementary planes. Their only possible preimages are the eight core points. The second cut has the same proof. Hence any genuine extra requires a violation of every available cut.

### Exhaustive test

For reproducibility the following are the exact pruning and branching rules. They involve only necessary conditions.

1. Group all unordered pairs of distinct nonopposite signed points by sum. Take every two different pairs in each group as a possible maximal face. By signed coordinate permutations retain sums with nonnegative weakly increasing coordinates. The listed order of pairs and their endpoints suffices by the ruling argument above.
2. Begin with the core and every point in the open strip. Repeatedly drop an extra point and its negative if it has no possible nonzero pairing with any of $x_1,\ldots,x_4$. Such a pairing must exist because their coefficients are a basis. For this prefilter a sum must have squared length at most $|n|^2$ and admit another unordered pair of still-available points giving the same sum.
3. For each core pattern allow all named labels in each ruling at remaining extras, plus the label 0 for any unnamed line in that ruling. Two ordered label pairs **force** a nonzero pairing if they differ in both entries. They **may** pair nontrivially if neither ruling has equal nonzero labels. Thus two 0s in a ruling may or may not coincide. Each allowed extra is optional until explicitly made mandatory.
4. Compare each label choice at a point $x$ with every mandatory point $y\ne\pm x$ of fixed label. Whenever a nonzero pairing is forced, require $|x+y|^2\le |n|^2$ and a different decomposition $p+q=x+y$ into still-available points whose remaining labels may pair nontrivially. A doubling never helps by isotropy. An alternative containing $x$ would be the original pair. Delete choices failing this test, with their conjugates, until stable. Empty extra points are discarded; a lost mandatory choice rejects the branch. Checking only one signed representative for $x$ suffices because all mandatory choices also include their conjugates.
5. If no extras remain or some available cut covers every remaining label, there can be no extras. In every surviving case **both** cuts are available. Try every remaining first-cut violation as mandatory with its conjugate and repeat step 4. For every surviving branch try each still-available second-cut violation as mandatory too, again with its conjugate; the same labeled point is allowed to violate both cuts. If no second violation is available the second cut already applies. Each branch with both witnesses is rejected.

The 720 signed shell points give 68,454 unordered rectangles before symmetry and 3,124 after normalizing the sum. Of 12,496 label patterns, 6,351 are rejected, 2,722 leave only core, 2,373 have an automatic cut, and 1,050 require the two-witness test. In these last rows the aggregate counts of initial first and second choices are 9,157 and 12,903. Of the first choices 6,248 survive propagation. All 5,052 second choices then attempted are rejected. The [replay](unit_replay.txt) includes a digest of the per-row counts; the checker recomputes every branch from scratch. This proves the lemma. $\square$

## 2. Arithmetic for a long face

Every box under consideration has a half-axis $b$ of squared length $>441$, since the three squares sum to 2466. Write $X$ for the four centered corners $\pm u\pm v$ of the face in $b^\perp$. The following exact tests apply for every such face:

1. No translate of $X$ lies in $S_{33}$, even allowing half-integral shifts.
2. Given $q\in S_1$ and $r,s$ one from each antipodal pair in $X$, it is impossible that both $\{r+q,s+q\}$ and $\{r-q,s-q\}$ meet $S_{33}$.
3. If $q\in S_1$ and $|q+z|^2\le33$ for every $z\in X$, then either $q\notin b^\perp$ and $q$ is not perpendicular to all of $X$, or $X=\{\pm q\pm f_0\}$ with $f_0$ nonzero and perpendicular to $q$.

The checker takes every two unordered pairs of common sum $2b$ with $|2b|^2>4\cdot441$, again normalizing just the sum by signed permutations. Subtracting the members in each pair gives twice the centered offsets, so no integrality is assumed for $b,u,v$. The resulting 1,771 face tests use all six unit directions. To test translates, a fixed corner is sent to every shell-33 frequency; these are all possible translations. The in-plane survivors in test 3 have
$$
         (4|b|^2,4|z|^2)=(9792,72),\ (9802,62),\ (9826,38),
$$
each occurring twice with the signed unit choices. Their edge condition is tested directly.

## 3. Excluding a box when the long face is isotropic

Suppose the coefficients on $b+X$ span a totally isotropic space. Its dimension is two because this face and its opposite together span four dimensions by §1. Use associated complex coordinates: choosing a Hermitian orthonormal basis of this plane identifies $z\in\mathbb C^2$ isometrically with $(Z+\bar Z)/\sqrt2$ where $Z$ is its lift. Then $Q=e_b F$ with $|F|=1$ and $\operatorname{supp}F=X$. The real orthogonality of $D$ and $Q$ implies $F^\dagger D=0$: the frequencies of $e_{-b}F^\dagger D$ have strictly negative dot product with $b$ because $|b|>\sqrt{33}$ and $X\perp b$, so its real part cannot vanish by cancellation with its conjugate. Hence
$$
               D=Z\,J\bar F,\qquad |Z|^2=1-d^2,
$$
where $Z=(J\bar F)^\dagger D$ is a Laurent scalar in the coset $\mathbb Z^3-b$. In particular $Z\ne0$ by the scalar test.

If $d=0$ the single frequency of $Z$ would translate $X$ onto shell 33, contrary to §2. Otherwise $d$ is a real sinusoid at $\pm q$ for some coordinate unit $q$. By the support-width identity the hull of $Z$ is a segment with endpoints $k\pm q$, and its only possible interior frequency is $k$ since the differences are integral. The hull of $D$ is the sum of that segment and the rectangle hull of $X$. In particular $k\pm(q+z)$ lie in the closed ball of squared radius 33 for every $z\in X$. Their half-difference has $|q+z|^2\le33$, so test 3 applies.

If $q$ is out of the plane, the three generating directions are independent, so all eight translated sign combinations are vertices, all present in the support of $D$. Their equal squared lengths force $q$ perpendicular to both half-axes of $X$ by taking signed differences of the squared lengths, contradicting test 3.

The remaining three families have $X=\{\pm q\pm f_0\}$. For each sign $\sigma$, the two endpoints $k+\sigma f_0\pm2q$ are vertices of the sum and occur on shell 33. Their strict interior segment cannot contain any frequency of $D$ by strict convexity. Write
$$
  Z=e_k(z_-e_{-q}+z_0+z_+e_q),\qquad z_-z_+\ne0,
$$
and denote the nonzero vector coefficients of $J\bar F$ at $\sigma f_0\pm q$ by $C_{\sigma,\pm}$. The two $\sigma$ rows cannot interfere since $q\perp f_0$. In each row the interior coefficients at offsets $\pm q$ from $k+\sigma f_0$ are $z_0 C_{\sigma,\pm}$, so $z_0=0$. At offset zero the actual cancellation condition is
$$
                    z_- C_{\sigma,+}+z_+ C_{\sigma,-}=0 .
$$
Thus $J\bar F$ has scalar factor $e_q-(z_-/z_+)e_{-q}$ in both rows. Both extreme coefficients are nonzero. Such a factor cannot divide a unit vector polynomial: its squared modulus times the squared norm of the remaining vector equals one, and widths of nonzero scalar products add. This rules out the surviving families even allowing interior cancellations.

## 4. Excluding a box when the long face is not isotropic

Relabel the long axis as $l$, the other two as $f,j$. In the long face, adjacent corners have perpendicular coefficients and the two diagonal pairings sum to zero, by looking at extreme projections along $l$. Hence if the face is not totally isotropic its coefficients span four dimensions and have the labels of §1. The corner $x_1$ and the opposite-face corner $-x_2$ have unique sum $2(f+j)$ within the box. Their coefficients are perpendicular, hence $L=-1$ or $R=-1$. After exchanging the transverse axes if needed, the cut in the $f$ direction holds. In its complex coordinates write
$$
  Q=e_f\big(U e_{l+j}+V e_{l-j}+W e_{-l+j}+Y e_{-l-j}\big).
$$
All four vectors are nonzero, with $U,V$ independent by full rank of the long face. The unit identity gives
$$
 U^\dagger Y=V^\dagger W=0,\qquad
 U^\dagger V+W^\dagger Y=U^\dagger W+V^\dagger Y=0 .
$$
Choose a unitary basis so that $U=(\alpha,0)$, $Y=(0,\delta)$, $V=\beta(u,z)$ and $W=\gamma(-\bar z,\bar u)$ for nonzero scalars, $|u|^2+|z|^2=1$. Independence gives $z\ne0$. The two final equations read
$$
 u(\bar\alpha\beta+\bar\gamma\delta)=0,\qquad
 \bar z(-\bar\alpha\gamma+\bar\beta\delta)=0.
$$
If $u\ne0$, multiply the parenthetical equations by $\bar\beta,\bar\gamma$ respectively and subtract, obtaining $\bar\alpha(|\beta|^2+|\gamma|^2)=0$, impossible. Therefore $u=0$.

With $r=f+j,\ s=f-j$ we have
$$
             Q=\operatorname{diag}(e_r,e_s) M
                       (\alpha_0 e_l,\beta_0 e_{-l})^{\mathsf T}
$$
where $\alpha_0,\beta_0>0$, $\alpha_0^2+\beta_0^2=1$, and $M$ is unitary with no zero entry. Indeed removing the diagonal phases leaves two nonzero vectors with both entries nonzero, orthogonal by the norm identity at $2l$; normalize them as the columns of $M$. Write $(T_1,T_2)^{\mathsf T}=M^\dagger\operatorname{diag}(e_{-r},e_{-s})D$. Every frequency of $T_i$ has absolute projection onto $l$ of length at most $\sqrt{33}$. Separating the negative projection in
$$
             \operatorname{Re}(\alpha_0 e_{-l}T_1+
                                   \beta_0 e_l T_2)=0
$$
gives $\alpha_0 T_1+\beta_0 T_2^*=0$, where star means conjugation of values. Therefore
$$
        D=\operatorname{diag}(e_r,e_s)M(\beta_0 Z,-\alpha_0 Z^*)^{\mathsf T},
        \qquad |Z|^2=1-d^2 .
$$
If a frequency $y$ of $Z$ lacked its negative, both unshifted rows would contain both signs by the nonzero entries. Then $r\pm y,s\pm y\in S_{33}$, placing the translate $y+X$ on that sphere. Test 1 excludes this. Thus $Z$ has symmetric support. If $d=0$, the only possibility is a constant $Z$; at least one shifted row is nonzero and $|r|=|s|$, again contradicting test 1. Otherwise a maximal-length frequency $y$ has nonzero doubled coefficient $Z_y\overline{Z_{-y}}$ in $|Z|^2$, so $y=\pm q$ for a coordinate unit $q$ in the support of $d$. Invertibility of $M$ gives at least one nonzero row at $q$ and at least one at $-q$, not necessarily the same row. This is exactly what test 2 excludes.

## 5. Excluding two pairs

Only the two-pair case of §1 remains since $Q$ is nonsingleton. Choose representatives with nonnegative dot product. By perpendicular circular planes express
$$
            Q=e_w(\alpha e_v,\beta e_{-v}),
            \qquad \alpha,\beta>0,\quad \alpha^2+\beta^2=1,
$$
where $w,v$ are the half-sum and half-difference, perpendicular with $|w|^2\ge2466/2>441$. Real orthogonality of both $D,A$ to $Q$ implies complex orthogonality by strictly negative projection of the Hermitian products along $w$. Hence, with $K=(\beta e_v,-\alpha e_{-v})$,
$$
              D=Z_D K,\qquad A=Z_A K.
$$
Both scalars are Laurent polynomials on the doubled torus. For $m=33,441$ their respective frequencies $y$ satisfy $y\perp v$ and $|y|^2=m-|v|^2$, because $y+v,y-v$ must both occur on $S_m$. The pairs $(d,Z_D)$ and $(a,Z_A)$ are unit and perpendicular in real dimension three.

If $d=0$, $Z_D$ is a unit monomial and $Z_A=i t Z_D$ for a real scalar $t$. For each frequency $q$ of $t$, the two translates by $\pm q$ of the $Z_D$ frequency are on the $Z_A$ shell, so $|q|^2=441-33=408$. Now $t^2+a^2=1$ is impossible since $a$ is on 409. If $a=0$, the reverse argument puts the analogous scalar on a negative shell, again impossible.

Otherwise take a frequency $q$ of $a$. The mode $2q$ in $|Z_A|^2=1-a^2$ forces two frequencies $h\pm q$ of $Z_A$, where $2h$ is integral. Thus $h\perp q$, $h,q\perp v$ and $|h|^2=32-|v|^2$. Write $V=|2v|^2\in[1,128]$. If $V<128$, then the integral cross product $2h\times q$ has squared length $409(128-V)$ and is parallel to $2v$. This would be a square times the squared length of a primitive integral normal of squared length at most $V$, impossible since the prime 409 occurs to exponent one. The checker also tests all the small integers directly. If $V=128$, the two real unit vectors $(d,Z_D),(a,Z_A)$ are pure on the respective shells 1 and 409. They cannot be perpendicular in real dimension three by the [preliminary fact](theorem.md), also valid on the doubled torus. This exhausts the unit branch. $\square$
