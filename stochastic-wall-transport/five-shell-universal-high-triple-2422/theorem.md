# A pair of torus shells that forces six coordinates with every third shell

On $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$ let $S_j=\{p\in\mathbb Z^3:|p|^2=j\}$ and $e_p(x)=\exp(i p\cdot x)$. A field on shell $j$ has Fourier support in $S_j$. Negative shells admit only the zero field. All fields are real unless specified, and orthonormality is pointwise.

**Theorem.** For every positive integer $m\notin\{441,2467\}$ with $S_m\ne\varnothing$, the least number of real coordinates for three pointwise orthonormal fields on shells
$$
                              441,\quad 2467,\quad m
$$
is **six**. There is no upper bound on $m$ and no singleton or rank assumption.

The main point is that in five coordinates every field perpendicular to the first two has its squared norm split into three scalar squares on different shells. The conclusion is about this fixed pair and one arbitrary third shell. It does not settle the dimension of a general five-column frame.

## 1. Preliminaries

For the lower bound, pad by zero coordinates up to $\mathbb R^5$. Let $A,B$ be pointwise orthonormal fields on 441 and 2467, and let $Y$ on $m$ be perpendicular to both, not yet assumed unit. We will prove
$$
                  |Y|^2=u^2+z^2+t^2,\qquad
 u,\ z,\ t\ \text{real scalars on shells }m-441,\ m-2467,\ m.  \tag{1}
$$
This is a necessary condition; no converse for arbitrary scalars is claimed.

Use the bilinear extension of the real dot product on coefficient vectors. Each coefficient of a unit field on a positive shell is isotropic, meaning its square under this product is zero: at twice its frequency only that doubled term occurs, by strict convexity. A singleton is a field supported on just one antipodal pair. A unit singleton at $p$ is a circle in a fixed plane, $P=a\cos(p\cdot x)+b\sin(p\cdot x)$ with $a,b$ orthonormal. A shell-$m$ field perpendicular to it projects onto the plane as $fJP$, where $Ja=b,Jb=-a$. Applying $-\Delta$ and comparing the two moving components gives $-\Delta f=(m-|p|^2)f$ and $p\cdot\nabla f=0$.

Any unit positive-shell field in at most three real coordinates is a singleton. To see this order its occupied frequencies by decreasing generic linear height with no ties. Let $c$ be the top frequency, with coefficient $C$. Induct down to but not including the bottom $-c$. At $c+y$ for an intermediate $y$, all other decompositions use only points higher than $y$: a lower point would require its partner above the top. By induction their coefficients are proportional to $C$, so their products vanish. The coefficient at $y$ is therefore perpendicular to $C$. In complex dimension three two nonzero perpendicular isotropic vectors are proportional (otherwise their totally isotropic plane lies in its own perpendicular). This proves the induction, padding to dimension three if needed. But then an intermediate $y$ and its negative would have proportional isotropic coefficients, contrary to the positive product of a nonzero vector with its conjugate.

If $B$ is a singleton, $A$ lies entirely outside its plane by the negative shell $441-2467$. Thus $A$ too is a singleton in the remaining three coordinates. Applying the projection rule to these two perpendicular planes, with one fixed real line left, gives (1).

## 2. A strict support contraction for a low projection

Suppose now $B$ is not a singleton. By the [unit shell-2467 rank gap](https://github.com/blakestone-x/math/blob/845ed8eba01b0e6becc4f7e1fad78369860d96f0/stochastic-wall-transport/five-shell-2467-rank-gap-2413/theorem.md) its values span at most four dimensions, hence exactly four by §1. Write $W$ for that real span and $A=A_W+K e$ with $e$ a fixed real unit vector perpendicular to $W$. Thus $A_W$ is a field on shell 441 perpendicular to $B$, and $K$ a real scalar on 441. Neither is presumed to have constant length.

We use the support lemma and the normal forms for $B$ from [the four-space proof, §§1, 5 and 6](https://github.com/blakestone-x/math/blob/8adbe4bd568067d88e451a38f747c9cf1cdbe076/stochastic-wall-transport/five-shell-rectangular-2467-2350/theorem.md). In particular, $B$ has two pairs in perpendicular planes or exactly a rectangular box of eight frequencies with three nonzero perpendicular integral half-axes. In each case we show that the Fourier support of $|A_W|^2$ has radius **strictly less than 42**, using only the perpendicularity, not the norm equation for $A_W$.

Identify $W$ isometrically with $\mathbb C^2$ with the real inner product $\Re(F^\dagger G)$. A scalar star means conjugation of values, reversing frequencies. Complex coordinates of a real field need not themselves have conjugate coefficients at opposite frequencies.

Here is the box-coordinate argument to make the contraction independent of any residual norm assumption. Label the half-axes $d,f,j$, with $d$ longest; $|d|^2\ge2467/3>441$. In any face the four coefficients have vanishing pairings on adjacent vertices by uniqueness of their sums at the extreme face height. The two diagonal products add to zero by the norm equation. Thus either the face is totally isotropic, or both diagonal products are nonzero and the four-vector Gram matrix is nonsingular, giving a basis of the complexification of $W$.

An isotropic face spans a plane: it and its conjugate together span the four-space and each has dimension at most two by isotropy. They are complementary by positivity. With $H$ a Hermitian orthonormal basis matrix of this plane, the real isometry $\xi\mapsto(H\xi+\overline{H\xi})/\sqrt2$ identifies $W$ with $\mathbb C^2$ so that the complex field has exactly the four frequencies of this face, all with nonzero coefficients. Indeed the two summands take values in complementary planes.

If the positive $d$-face is not isotropic, one of the transverse faces is. For clarity identify the complexified four-space with two-by-two matrices via
$$
      t\longmapsto\begin{pmatrix}t_1+i t_2&t_3+i t_4\\-t_3+i t_4&t_1-i t_2\end{pmatrix}.
$$
The determinant is $t\cdot t$. Each nonzero isotropic coefficient gives a rank-one matrix with two factor lines. Two such vectors pair to zero exactly when they share a factor line, by expanding the determinant of their sum. Conjugation of coefficients induces on each line the involution $[u]\mapsto[(-\bar u_2,\bar u_1)]$, as direct substitution shows. Name the coefficients at $d\pm f\pm j$ by $X_{++},X_{--},X_{+-},X_{-+}$ in that order. The first two differ in both lines, say $(L,T),(L',T')$. The other two must use the two crossed combinations, since each is perpendicular to the first two and they are not perpendicular to each other. Interchange $f,j$ if necessary so the last two are $(L,T'),(L',T)$. Now $X_{++}\cdot\overline{X_{--}}=0$ by the unique unordered sum $2(f+j)$ in the box. If $L'$ is the involute of $L$, the positive $f$-face shares the first line $L$ throughout; if $T'$ is the involute of $T$, the positive $j$-face shares the second line $T$. This proves the assertion.

Renaming the transverse axes, take the positive $f$-face isotropic in this case. In its complex coordinates,
$$
 B=e_f\left(U e_{d+j}+V e_{d-j}+L_0 e_{-d+j}+N e_{-d-j}\right).
$$
The four complex two-vectors are nonzero; $U,V$ are independent since the positive $d$-face spans four dimensions and only two other coefficients lie on that face. Unit norm gives
$$
 U^\dagger N=V^\dagger L_0=0,\qquad
 U^\dagger V+L_0^\dagger N=U^\dagger L_0+V^\dagger N=0.
$$
In a constant unitary basis write $U=(\alpha,0)$, $N=(0,\delta)$, $V=\beta(u_0,v_0)$ and $L_0=\gamma(-\bar v_0,\bar u_0)$ with nonzero multipliers and $|u_0|^2+|v_0|^2=1$. Independence gives $v_0\ne0$. The last two equations become
$$
 u_0(\bar\alpha\beta+\bar\gamma\delta)=0,\qquad
 \bar v_0(-\bar\alpha\gamma+\bar\beta\delta)=0.
$$
If $u_0\ne0$, multiply the parenthetical equations by $\bar\beta,\bar\gamma$ respectively and subtract to get $\bar\alpha(|\beta|^2+|\gamma|^2)=0$, impossible. Thus $u_0=0$. Removing the two row phases with shifts $r=f+j,s=f-j$ now leaves two nonzero columns at $d,-d$ with **all four entries nonzero**. The columns are Hermitian perpendicular by unit norm at $2d$, so normalizing them gives a unitary matrix with no zero entry.

**A common phase.** First suppose $B=e_d F$ with $|d|>21$ and $F$ a unit complex two-vector field supported in $d^\perp$ on a nonzero centered symmetric set $X=-X$ of nonzero frequencies. This covers:

* Two pairs, choosing signs of their frequency representatives so their dot product is nonnegative. With $d$ their half-sum and $v$ their half-difference, $|d|^2\ge2467/2$, $X=\{\pm v\}$ and $F=(a e_v,b e_{-v})$, $a,b>0$. The half-sum and half-difference are integral since all coordinates on shell 2467 are odd by reduction modulo eight.
* A box with isotropic positive face normal to a longest half-axis $d$ (all products between that face's coefficients vanish). Here $|d|^2\ge2467/3$, and $X$ is the four signed sums of the other two half-axes. The complex coordinates are those of that isotropic face as in §5.1 of the four-space proof.

The frequencies of $B^\dagger A_W$ have strictly negative dot product with $d$. Thus zero real part implies that polynomial vanishes, by separation from its conjugate. Hence
$$
                 A_W=Z(-F_2^*,F_1^*),\qquad |A_W|^2=|Z|^2
$$
for a complex Laurent scalar $Z$ obtained by taking a Hermitian product with the displayed unit vector. If $Z\ne0$, every frequency $\alpha$ of $Z$ satisfies $|\alpha+x|\le21$ for each $x\in X$. Indeed the maximal heights of a scalar and a vector Laurent polynomial add under multiplication: in a component of maximal vector height the extreme pieces have nonzero product in the Laurent domain. Apply this to the direction $\alpha+x$ and use that the vector factor has support $X=-X$. Using $x$ and $-x$ gives $|\alpha|^2\le441-|x|^2<441$. Differences of frequencies of $Z$ therefore have length less than 42. The zero projection is harmless.

**A nonisotropic long face.** In the remaining box case, choose a longest half-axis $d$ with positive face not isotropic. Use precisely the normal form of $B$ derived in §5.2 of the four-space proof before its equation (5):
$$
                   B=\operatorname{diag}(e_r,e_s)M(a e_d,b e_{-d})^{\mathsf T}.
$$
Here $M$ is constant unitary with every entry nonzero, $a,b>0$, $a^2+b^2=1$, and $r,s$ are nonzero and perpendicular to $d$. This form uses only the unit box and its face pairings. Put $\chi=\operatorname{diag}(e_{-r},e_{-s})A_W$ and $T=M^\dagger\chi$. Every frequency of $T$ has absolute dot product with $d$ at most $21|d|<|d|^2$. In
$$
                       \Re(a e_{-d}T_1+b e_d T_2)=0
$$
the negative-height part yields $aT_1+bT_2^*=0$. Consequently
$$
                  \chi=M(bZ,-a Z^*)^{\mathsf T},\qquad |A_W|^2=|Z|^2
$$
for a complex Laurent scalar $Z$.

If $Z=0$ the projection is zero. Otherwise take any frequency $\alpha$ with $Z_\alpha\ne0$. Write $\chi_\alpha$ for the coefficient vector of the demodulated field: its two entries are the physical row coefficients of $A_W$ at $r+\alpha$ and $s+\alpha$ respectively. Since
$$
 \chi_\alpha=M(b Z_\alpha,-a\overline{Z_{-\alpha}})^{\mathsf T},\qquad
 \chi_{-\alpha}=M(b Z_{-\alpha},-a\overline{Z_\alpha})^{\mathsf T},
$$
unitarity gives, when $Z_{-\alpha}\ne0$,
$$
                   \chi_\alpha^\dagger\chi_{-\alpha}
                                 =(b^2+a^2)\overline{Z_\alpha} Z_{-\alpha}\ne0 .
$$
Thus some row occurs at both signs, also when $\alpha=0$. If $Z_{-\alpha}=0$, then $\chi_\alpha$ is a nonzero multiple of the first column of $M$ and $\chi_{-\alpha}$ of the second, so both entries occur at both signs. The reversed one-sided case is the same after negating $\alpha$. In either case there is a row shift $j\in\{r,s\}$ with $|j\pm\alpha|^2=441$, so $|\alpha|^2=441-|j|^2<441$. This again gives the strict radius bound.

Finally, if $K\ne0$, its square has a nonzero coefficient at twice any occupied frequency by strict convexity. This has length 42 and cannot cancel against $|A_W|^2$ in the unit norm of $A$. Thus $K=0$.

## 3. No upper cutoff in the reflection argument

Apply the four-space theorem at the same link to $A,B$ in $W$ with its scalar defect identically zero. Its normal form (2) gives
$$
 B=e_w(a e_v,b e_{-v}),\qquad A=\lambda e_k(b e_v,-a e_{-v}),
$$
where $a,b>0$, $a^2+b^2=1$, $|\lambda|=1$, $v\ne0$, $w,k\perp v$, $|w|^2=2467-|v|^2$, $|k|^2=441-|v|^2$, and the indices are integral. In particular $k\ne w$. We do **not** apply its lower-field conclusion beyond its specified range.

Because $A,B$ are a pointwise complex orthonormal basis of $W$, the real orthogonal projection $Y_W$ equals $i u A+i z B$ for real Laurent scalars $u,z$ obtained by real dot products with $iA,iB$. For every integral index $\alpha$ define
$$
                 X_\alpha=\lambda\widehat u(\alpha-k),\qquad
                 Z_\alpha=\widehat z(\alpha-w).
$$
The coefficients in the first and second complex coordinates of $Y_W/i$ at $\alpha+v$ and $\alpha-v$ respectively are exactly
$$
                     bX_\alpha+aZ_\alpha,\qquad -aX_\alpha+bZ_\alpha .
$$
These include all possible interference within each coordinate. Each transformation from the common index to that coordinate's physical frequency is a translation, so no other common index contributes there.

For $\alpha\cdot v\ne0$ the two physical lengths differ. At least one expression must vanish because both coordinates are on shell $m$. Since $a,b$ are nonzero, the two arrays have identical support off $v^\perp$. By reality this common support is invariant under $\alpha\mapsto2k-\alpha$ for $X$ and $\alpha\mapsto2w-\alpha$ for $Z$. Both reflections preserve the off-plane condition. Their composition translates by a nonzero vector, impossible on a nonempty finite set. Thus no off-plane index survives.

On $v^\perp$ the displayed two-by-two system is invertible; any nonzero array pair forces $|\alpha|^2=m-|v|^2$ even if one coordinate cancels. Every frequency $q$ of $u$ therefore gives two indices $k\pm q$ of that squared length. Averaging the two equations yields $|q|^2=m-441$. The corresponding indices $w\pm q$ for $z$ give $|q|^2=m-2467$. No sign of either difference was assumed. In particular both multipliers vanish for $m<441$, and $z$ vanishes for $441<m<2467$; **both** are retained in the argument for $m>2467$. The remaining fixed line gives the scalar $t$ on $m$. Taking squared norms proves (1).

## 4. Sharpness

Every possibly nonzero scalar in (1) is on a distinct positive shell, since $m$ differs from the two fixed labels. If the sum of their squares were one, take an occupied frequency of the largest occupied shell. Its double gives a nonzero coefficient of that scalar square by strict convexity, beyond the reach of the others. The all-zero case is also impossible. This proves the lower bound.

For the upper bound take any $p\in S_m$. In three mutually perpendicular real two-planes use the cosine–sine circles with frequencies $(0,0,21)$, $(1,21,45)$ and $p$ respectively. Their squared lengths are exactly $441,2467,m$. This proves sharpness. $\square$

This extension is analytic conditional only on the two pinned results and their stated scope. Its argument for arbitrary $m$ uses no finite search over third shells. The separate finite support checks in the linked proofs are not new numerical premises here. No formal verification or external review is claimed.
