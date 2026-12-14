# Both axial channels on shells 32 and 2466 require eight real coordinates

On $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$ write $e_q(t)=\exp(iq\cdot t)$, $S_m=\{q\in\mathbb Z^3:|q|^2=m\}$. A field on shell $m$ has Fourier support in $S_m$. Use the real metric in complex coordinates; a star on a scalar means complex conjugation of its values. Set
$$
 \begin{gathered}
 x=(4,0,0),\qquad y=(0,4,0),\qquad p=x+y,\qquad r=x-y,\\
 W=S_{2450}\cap x^\perp,\qquad V=S_{2450}\cap y^\perp .
 \end{gathered}
$$

**Theorem.** Fix $a,b>0$ with $a^2+b^2=1$. Consider pointwise orthonormal real fields $P,Q$ on shells $32,2466$ in $\mathbb C^2\oplus\mathbb R^{M-4}$ of the form
$$
 \begin{aligned}
 P&=(a e_p,\ b e_r,\ 0),\\
 Q&=\big(b(e_y X+e_x Y),\ -a(e_{-y}X+e_xY^*),\ R\big),
 \end{aligned}                                                     \tag{1}
$$
where $X$ on $V$ and $Y$ on $W$ are complex scalar Fourier polynomials, **both nonzero**. Then $M\ge8$, and this minimum is attained for every such choice of $a,b$.

The two-channel hypothesis is essential to this statement. We do not here classify all pairs, or claim a dimension bound for unrestricted larger frames. We give a finite confinement lemma on the full integer shell, followed by an analytic obstruction. The only computed facts are integer checks in [verify.py](verify.py), reproduced by running python3 -I verify.py; [expected output](replay.txt).

## 1. Confinement of the residual

Suppose $M\le7$; pad with zeros to $M=7$. All inner products on complexifications of real spaces are bilinear unless a conjugate is written; $\|u\|^2=u\cdot\bar u$. Set
$$
 S=S_{2466},\qquad U=\{w\pm x:w\in W\}\cup\{v\pm y:v\in V\}.
$$
The sets $W,V$ have 12 points each. The nonzero absolute coordinates of a center are $7,49$ in either order, or $35,35$. In particular all centers belong to $7\mathbb Z^3$. The 48 displayed sites of $U$ are distinct, since the four shifts are distinct modulo 7.

Write $Q_0$ for the part of $Q$ in the first four real coordinates. Every coefficient of $Q_0$ is isotropic. In a complex plane the real Fourier coefficient at $u$ has bilinear square $f_u\overline{f_{-u}}$ for its complex scalar coordinate $f$. Here the first scalar uses only the residues $x,y$ modulo 7, and the second only $x,-y$, in either case with neither opposite residue present. Every coefficient of $Q$ is also isotropic by the unit equation at the doubled mode (strict convexity of the sphere). Thus each $R_u\in\mathbb C^3$ is isotropic, and $R_{-u}=\bar R_u$.

**Confinement lemma.** The Fourier support of $R$ lies in $U$.

*Proof.* The defect equation is
$$
 \begin{aligned}
 R\cdot R=1-Q_0\cdot Q_0
   &=1-|X|^2-|Y|^2\\
   &\quad-a^2(e_{-p}YX+e_pY^*X^*)\\
   &\quad-b^2(e_r Y X^*+e_{-r}Y^*X).
 \end{aligned}                                                     \tag{2}
$$
For candidate center lists $G\subset W,H\subset V$, make a multiset of possible nonconstant keys:
* all ordered differences of distinct members within $G$ or within $H$;
* for each $(w,v)\in G\times H$, both signs of each of
$$
             w+v-p,\qquad w-v+r.                                \tag{3}
$$
The support of the right side of (2) is contained in the set $D$ of these keys with zero adjoined if the lists contain the true supports. A key of multiplicity one whose defining modes are actually present has nonzero coefficient by (2) and $a,b>0$. This is the only noncancellation test used.

### The pruning rule

Begin with an upper set $T=S$ for the support of $R$. Precompute $\mathcal P(t)$, all unordered pairs of **distinct** sites of $S$ summing to $t$. If the coefficient of (2) at $t$ is known nonzero, at least one $\{a',b'\}\in\mathcal P(t)$ inside $T$ has $R_{a'}\cdot R_{b'}\ne0$, since isotropic self-products vanish. Test every such pair as a hypothesis, including its conjugate pair $\{-a',-b'\}$ at the same time.

For sites $u,v\in T$, declare a product possible only if $u\ne v$ and either $u+v\in D$ or another pair in $\mathcal P(u+v)$ lies in $T$. Indeed if neither holds the coefficient equation outside $D$ forces the product to be zero. A different pair for that sum cannot share an endpoint.

For each hypothesized pair $c,d$ (and separately its conjugate), the two residual coefficients span a nondegenerate complex plane: their Gram matrix has zero diagonal and nonzero off-diagonal. Its perpendicular is a nondegenerate line in $\mathbb C^3$, containing no nonzero isotropic vector. Every site $u$ of the actual support must therefore have a possible product with $c$ or with $d$, for **each** of the two pairs. Delete sites failing this necessary test, recompute on the smaller set, and repeat to stability. If an anchor disappears, discard this hypothesis. At each step the true support is retained under any true hypothesis.

Take the union of the surviving upper sets over the alternative pairs at $t$, and use this union as $T$ for the next required key. A union can forget restrictions, but cannot lose the true support. Stop as soon as $T\subset U$; an empty upper set is allowed. Each deletion loop strictly decreases a finite set until stable. The order of required keys in the checker is increasing $|\mathcal P(t)|$ with lexicographic ties.

### Exhaustive cases

The checker generates integer spheres by scanning the first two coordinates in the full radius bound and testing the remaining square with both signs. It finds $|S|=720$ and 666 possible nonconstant keys with $G=W,H=V$. The first two tests below use this entire key set plus zero.

1. **An antipodal pair in either scalar.** For each of the 24 possible centers $q$ test $2q$, of multiplicity one, required when both $q,-q$ are occupied in the same scalar. The 24 tests leave 48 sites each, all in $U$.
2. **Two different absolute third coordinates.** For any occupied $w$ of $Y$, $v$ of $X$ with $|w_3|\ne|v_3|$, both keys (3) have multiplicity one even on the full lists. All 96 ordered choices leave 48 sites in $U$: 80 need only the first tested key, 16 need both.
3. **Neither case.** Both scalars are nonzero, hence every occupied center has the same absolute third coordinate $k\in\{7,35,49\}$. Each of the two center lists at that $k$ has four sites forming two antipodal pairs. An actual nonempty support without antipodes is one of four singletons or four nonopposite pairs. For each of the $3\cdot8^2=192$ rows use those exact two supports for $G,H$ and require each multiplicity-one key up to sign. Each row has such a key. The final upper sets have sizes $0,6,8,10,12$ for $88,32,44,24,4$ rows respectively, all contained in $U$. At most three keys are needed.

These exhaust the supports, proving the lemma. $\square$

## 2. An angular obstruction on the 48 sites

Write $t=(s,u,z)$. With confinement, split the real field into its four residue classes:
$$
       Q=e_x A(u,z)+e_{-x}\bar A(u,z)
            +e_y B(s,z)+e_{-y}\bar B(s,z).                       \tag{4}
$$
Here $A,B$ are complexified seven-vectors supported on $W,V$ respectively. In the two coordinate planes take $f_1,f_2$ each equal to $(1,-i)/2$ within its plane and zero elsewhere; a scalar complex coordinate $F$ represents the real vector $f_j F+\bar f_j F^*$. Thus $f_j^2=0$, $f_j\cdot\bar f_j=1/2$ and
$$
      A=bY f_1-aY^* f_2+\rho,\qquad
      B=bX f_1-aX^*\bar f_2+\sigma,                              \tag{5}
$$
with $\rho,\sigma$ in the complexified residual three-space. The sums of the four residues give nine separate classes modulo 7:
$$
             0,\quad \pm2x,\quad\pm2y,\quad\pm x\pm y.
$$
Consequently the unit equation, separated by residues, is
$$
 \begin{gathered}
      A\cdot A=B\cdot B=A\cdot B=A\cdot\bar B=0,\\
                  2\|A\|^2+2\|B\|^2=1 .                       \tag{6}
 \end{gathered}
$$
In particular, for every fixed $z$, $\|A(u,z)\|^2$ is independent of $u$ and $\|B(s,z)\|^2$ independent of $s$. By (5),
$$
 \begin{gathered}
        \rho\cdot\rho=\sigma\cdot\sigma=0,\\
        \rho\cdot\sigma=-\tfrac12 a^2\bar Y\bar X,\qquad
        \rho\cdot\bar\sigma=-\tfrac12 b^2 Y\bar X.             \tag{7}
 \end{gathered}
$$

Choose one $z$ such that $Y(\cdot,z)$ and $X(\cdot,z)$ are both not identically zero. Such a $z$ exists: for each scalar take one nonzero angular Fourier coefficient as a Laurent polynomial in $e^{iz}$; its zero set on this circle is finite. Fix $s_0$ with $X(s_0,z)=X_0\ne0$. Equation (7) at some $u$ with $Y(u,z)\ne0$ ensures $\sigma_0=\sigma(s_0,z)\ne0$. Put $L=\|\sigma_0\|^2>0$. As $\sigma_0$ is null, its real and imaginary parts span a plane; let $n$ be a real unit normal. For **every** $u$ write
$$
 \rho(u,z)=\alpha\sigma_0+\beta\bar\sigma_0+\gamma n,\qquad
 \alpha=-\frac{b^2Y\bar X_0}{2L},\quad
 \beta=-\frac{a^2\bar Y\bar X_0}{2L}.
$$
The last equation of nullity for this vector is $\gamma^2=-2\alpha\beta L$. Taking absolute values and using Hermitian orthogonality of this basis gives
$$
 \|\rho\|^2=L(|\alpha|+|\beta|)^2
          =\frac{|X_0|^2}{4L}|Y|^2,\qquad
 \|A\|^2=\left(\tfrac12+\frac{|X_0|^2}{4L}\right)|Y|^2.       \tag{8}
$$
This includes angular zeros of $Y$: then $\alpha=\beta=0$ implies $\gamma=0$. Interchanging the roles, fix $u_0$ with $Y_0=Y(u_0,z)\ne0$, put $L'=\|\rho(u_0,z)\|^2>0$ and expand $\sigma$ in the basis from $\rho(u_0,z)$. The first two coefficients are $-b^2\bar Y_0 X/(2L')$ and $-a^2\bar Y_0\bar X/(2L')$, by the conjugate of the second cross identity and the first. Hence
$$
            \|B\|^2=\left(\tfrac12+\frac{|Y_0|^2}{4L'}\right)|X|^2
$$
for every $s$, including possible zeros of $X$.

Thus at the chosen $z$ each of $Y,X$ has constant positive modulus in its own angle. Each is a single angular frequency: otherwise maximum minus minimum occurring frequency gives a unique nonzero term in its squared modulus. These frequencies are nonzero by the center lists. Write $Y=c e^{ilu}$, $X=d e^{ijs}$ with $cd\ne0,\ lj\ne0$ at this $z$.

Let $E_A$ be the real span in $\mathbb R^7$ of all real and imaginary parts of $A(u,z)$ over $u$; define $E_B$ similarly over $s$. These two spans are perpendicular, because both cross products in (6) vanish for every **independent** choice of $u,s$. Yet each projects onto the full first four real coordinates. Indeed the complexification of $E_A$ contains the values of both $A$ and $\bar A$. By (5) the projection of $A$ has separate nonzero Fourier coefficients at $l,-l$ along $f_1,f_2$ respectively; that of $\bar A$ gives $\bar f_1,\bar f_2$. Fourier extraction stays in the projected complexified span. The four vectors are independent. For $E_B$ use the corresponding $j,-j$ along $f_1,\bar f_2$ and their conjugates. Hence $\dim E_A,\dim E_B\ge4$, contradicting perpendicularity in seven real coordinates.

## 3. Attainment

In eight real coordinates take the first two complex coordinates in (1) and the remaining two to be
$$
              R=\big(b(e_y X-e_x Y),\ -a(e_{-y}X-e_xY^*)\big)
$$
for $X=e_{(7,0,49)}/2,\ Y=e_{(0,49,7)}/2$. The centers are transverse to the indicated shifts, so all high terms have squared frequency $2450+16=2466$. The parallelogram identity gives $|Q|^2=2(|X|^2+|Y|^2)=1$. In the inner product with $P$, the two $X$ terms cancel, leaving the real part of $ab(e_{-y}Y-e_yY^*)$, which is zero. This works for the whole stated range of $a,b$. The checker also verifies every Fourier coefficient of the real Gram matrix at $a=3/5,b=4/5$ by integer convolution. $\square$
