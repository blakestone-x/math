# Turning a low-rank residual into an extra singleton in a torus eigenframe

## Theorem

On $\mathbb T^d=\mathbb R^d/(2\pi\mathbb Z)^d$ write $e_q(x)=\exp(iq\cdot x)$ and $S_m=\{q\in\mathbb Z^d:|q|^2=m\}$. A real field on shell $m$ has Fourier support in $S_m$, equivalently $-\Delta F=mF$ componentwise. Its **rank** here means the real dimension of the span of all its values, equivalently the real span of the real and imaginary parts of all its Fourier coefficients. A **singleton** is a field whose support is exactly one antipodal pair.

Let $(F_m)_{m\in\mathcal T}$ be a finite family of pointwise orthonormal fields in $\mathbb R^M$ on their respective **distinct positive** shells. Suppose $P=F_s$ is a singleton, so
$$
          P=a\cos(p\cdot x)+a'\sin(p\cdot x),\qquad p\in S_s,
$$
where $a,a'$ are orthonormal, as follows from the constant norm. Let $A$ be their fixed real plane and $J$ its quarter turn taking $a$ to $a'$. For any other column write
$$
              F_t=gJP+Y,\qquad Y\in A^\perp .
$$
In dimension $d=3$ assume only that the rank of $Y$ is at most three. In arbitrary $d$ impose also $\dim\operatorname{span}_{\mathbb R}(\operatorname{supp}g)\le2$.

**Singleton lifting.** If $g=0$, the column $F_t$ is already a singleton. If $g\ne0$, then $t>s$, $Y$ spans a fixed real plane $L\subset A^\perp$, and there exist integer vectors
$$
       |b|^2=s,\quad |v|^2=t-s,\quad v\perp b,\quad v\perp p .
$$
One pointwise orthogonal transformation of $\mathbb R^M$, acting only in $A\oplus L$, takes the entire frame to another frame on exactly the same labeled shells. The new $s$ and $t$ columns are singletons at $b$ and $b+v$ in the respective planes $A,L$. All pre-existing singleton columns other than $P$ are unchanged, as are all components outside the four-space.

In particular a nonsingleton satisfying the hypothesis increases the singleton count by at least one, without enlarging the target. This statement is about constructing another frame, not about the original nonsingleton being supported on one pair. A [separate application](application.md) gives a rank restriction for five specific shells in dimension eight.

## 1. Basic Fourier facts

Pointwise orthogonality to $P$ gives the stated decomposition, with $g=F_t\cdot JP$. Projecting the Laplace equation to $A$ and separating the $JP,P$ components yields
$$
        -\Delta g=(t-s)g,\qquad p\cdot\nabla g=0.               \tag{1}
$$
This explains the automatic condition on the frequency span of $g$ in dimension three. The same projection rule holds for a field of any length perpendicular to a unit singleton. It assigns zero to a negative shifted shell.

A positive constant cannot equal a sum of squares of real scalar fields on distinct positive shells. Indeed, at the doubled frequency of an occupied mode on the largest occupied shell, only its own square contributes, by strict convexity of the ball. If all fields vanish the assertion is immediate. In particular $Y$ cannot vanish in $|Y|^2=1-g^2$. We complexify real vectors with the **bilinear** dot product. Each coefficient $Y_q$ is isotropic: at $2q$ the only contribution to $Y\cdot Y$ is $Y_q\cdot Y_q$, whereas $1-g^2$ has strictly smaller frequency radius than $2\sqrt t$.

We will briefly use finite sums of real, not necessarily integral, frequencies on $\mathbb R^d$. Coefficient comparison remains valid by restriction to a line giving distinct projected frequencies and linear independence of exponentials (or the Vandermonde system of derivatives at zero). Only integral frequencies occur in the final frame.

**Height lemma.** Suppose a nonzero finite real vector sum $D$ of rank at most three has isotropic coefficients. If $|D|^2$ has all frequencies perpendicular to $u$ but $D$ does not, then for $h=\max_{q\in\operatorname{supp}D}u\cdot q>0$ only the heights $h,-h$ occur. The coefficients at height $h$ are proportional to one complex vector, those at $-h$ to its conjugate. Thus $D$ spans a real plane with a complex coordinate having precisely the top-layer support.

*Proof.* Work in the complexification of a real three-space, padding if necessary. Order the occupied points by decreasing $u$-height with ties broken by a generic linear functional. This lexicographic comparison is translation invariant. Let $a_0$ be first and $c=D_{a_0}$. Descend through all other $q$ with **primary height greater than $-h$**. At $a_0+q$ the squared norm has zero coefficient, since the height is positive. Every decomposition other than the two orders of $a_0,q$ uses two earlier points than $q$; a later point would force its partner earlier than $a_0$. Inductively these earlier coefficients are proportional to $c$, so their products vanish. Hence $c\cdot D_q=0$. Two perpendicular isotropic vectors in $\mathbb C^3$ are dependent, since a totally isotropic subspace is contained in its perpendicular. Thus $D_q$ too is proportional to $c$.

Any point of interior height, including height zero, would now put both $D_q$ and $\overline{D_q}$ on the same isotropic line, impossible by positivity of $D_q\cdot\overline{D_q}$. The real and imaginary parts of $c$ are perpendicular with equal positive lengths. They give the plane, with a choice of orientation in which the complex coordinate keeps the top coefficients and annihilates the bottom ones. $\square$

A real unit field on one positive sphere in rank at most three is therefore a singleton: its coefficients are isotropic by doubling, and a generic $u$ has no tied occupied heights. This proves the case $g=0$. Conversely two perpendicular singletons from distinct shells have perpendicular planes, by comparing the four distinct sums of the two signed frequency pairs. Thus an already-single $F_t$ necessarily has $g=0$.

## 2. The forbidden arc

We prove a norm obstruction that does not involve any lattice enumeration. Let $g$ be a nonzero real scalar on a sphere of squared radius $r>0$ and let $U$ be the real span of its frequencies, with $\dim U\le2$. Suppose a real field $D$ of rank at most three, with frequencies in $U$ on the sphere of squared radius $R$, satisfies
$$
                           |D|^2+g^2=1.                      \tag{2}
$$
Then $R=r$.

Choose an occupied frequency $v$ of $g$. Its nonzero square at $2v$ forces two frequencies of $D$ summing to $2v$, so $R\ge r$. Assume $R>r$. If $\dim U=1$, the two available outer points give only sums of lengths zero and $2\sqrt R$, impossible. Hence $\dim U=2$. Each coefficient of $D$ is isotropic by doubling and strict inequality of the radii.

For a nonzero sum of two points on a circle in $U$, the summands are unique up to order: their midpoint is fixed and their half-difference is perpendicular to the midpoint with prescribed length. Consequently the endpoints $q_+,q_-$ of the outer chord with midpoint $v$ occur and
$$
            2D_{q_+}\cdot D_{q_-}=-g_v^2\ne0.
$$
Their directions make angles $\pm\theta$ with $v$, where $\cos\theta=\sqrt{r/R}$ and $0<\theta<\pi/2$.

No direction **strictly inside** the minor arc between these endpoints is occupied by $D$. Indeed a point $z$ there makes angle less than $2\theta$ with each endpoint. Each sum $z+q_\pm$ has length greater than $2\sqrt r$ and has unique unordered representation on the outer circle. Thus $D_z$ is perpendicular to both endpoint coefficients. If nonzero it would be proportional to each, by isotropy and rank at most three, contradicting their nonzero product.

Choose a second occupied frequency $w$ of $g$ not parallel to $v$. Orient the circle so the angle from $v$ to $w$ is $2\alpha$ with $0<\alpha<\pi/2$. The nonzero coefficient $2g_vg_w$ at $v+w$ cannot cancel within $g^2$ by the same circle uniqueness. The corresponding outer endpoints have angular positions $\alpha\pm\beta$ relative to $v$, where
$$
                       \cos\beta=\cos\theta\cos\alpha .
$$
We have $\alpha<\beta<\alpha+\theta$: indeed $\cos\alpha>\cos\theta\cos\alpha>\cos(\alpha+\theta)$ and $\alpha+\theta<\pi$. So $\alpha-\beta$ is strictly between $-\theta$ and zero, in the forbidden arc. This contradiction proves the assertion.

## 3. Finding the carrier without an arithmetic assumption

Assume $g\ne0$ and take $r=t-s>0$, $U=\operatorname{span}_{\mathbb R}(\operatorname{supp}g)$ as in §2. If all frequencies of $Y$ lie in $U$, then (2) applies with $D=Y,R=t>r$, impossible. Choose $u\in U^\perp$ whose inner products distinguish all distinct orthogonal projections of the finite support of $Y$ onto $U^\perp$. This is possible by avoiding finitely many proper hyperplanes. Some projected point is nonzero, and its negative is also present, so the maximal height is positive.

Apply the height lemma to $Y$, since $|Y|^2=1-g^2$ has support in $U$. It gives a fixed real plane $L$ and a complex coordinate $y$ of $Y$ supported on the top layer. All those points have **one** projection $b$ onto $U^\perp$ by choice of $u$. At this stage $b$ need not be assumed integral. Write $\gamma=e_{-b}y$. Its frequencies lie in $U$ on the sphere of squared radius $R=t-|b|^2$; the same holds for their negatives. Now apply (2) to
$$
                     D=(\Re\gamma,\Im\gamma)
$$
to obtain $R=r$. Thus $|b|^2=s$. The real triple
$$
                    V=(\Re\gamma,\Im\gamma,g)
$$
is a unit field on one positive sphere, hence a singleton by §1. Its frequencies are $\pm v$ with $v$ an occupied mode of $g$, so $v$ is integral and perpendicular to $p,b$. Both frequencies occur in $\gamma$: the $2v$ coefficient of $\gamma\gamma^*=1-g^2$ is nonzero, where star conjugates values and reverses frequencies. Hence $b+v,b-v$ both occur in $y$, and $b$ is integral.

## 4. The other columns after rotation

We track all fields through the same moving basis. For $x$ fixed, define the isometric inclusion of a three-space by
$$
           \Phi_x(\xi,\eta,h)=
            \bigl(hJP(x),\,e_b(x)(\xi+i\eta)\bigr)
             \quad\text{in } A\oplus L,
$$
using the complex identification of $L$. Its image is perpendicular to $P$. In particular $F_t=\Phi_x(V)$. For $m\ne s,t$ write
$$
          F_m=H_m JP+z_m+K_m,\qquad z_m\in L,\quad
          K_m\in(A\oplus L)^\perp .
$$
Here $z_m$ denotes the complex coordinate of the projection and $K_m$ remains a vector, with no restriction on the unused dimensions. Put $Z_m=e_{-b}z_m$ and $W_m=(\Re Z_m,\Im Z_m,H_m)$. We have $F_m=\Phi_x(W_m)+K_m$ and
$$
              \gamma^*Z_m+\gamma Z_m^*+2gH_m=0 .             \tag{3}
$$

**Transfer.** The support of $W_m$ is contained in $S_{m-s}\cap b^\perp$.

Indeed frequencies $q$ of $Z_m,Z_m^*,H_m$ satisfy, respectively,
$$
              |q+b|^2=m,\qquad |q-b|^2=m,\qquad |q|^2=m-s,
$$
by definition and (1). Group frequencies by the same signed projection $l$ onto $v^\perp$, writing $q=l+\lambda v$. The group at $l$ of $Z_m^*$ uses the conjugates from the group at $-l$ of $Z_m$. Within each nonempty group the squared absolute longitudinal degree, multiplied by $|v|^2$, is respectively
$$
             m-s-|l|^2-2b\cdot l,\quad
             m-s-|l|^2+2b\cdot l,\quad
             m-s-|l|^2.
$$
Each multiplier $\gamma^*,\gamma,2g$ has both frequencies $\pm v$ with nonzero coefficients. It leaves $l$ unchanged and raises the largest absolute longitudinal degree $|\lambda|$ in a nonempty group by exactly one: a farthest endpoint contributes uniquely one further step outward, also for starting degree zero. For $b\cdot l\ne0$ the three squared values are distinct; among any present groups a unique largest absolute degree in (3) could not cancel. Thus only $b\cdot l=0$ survives, with all collisions there permitted. This proves transfer.

Let $J_V$ be a quarter turn in the fixed plane of the singleton $V$, and $n$ a fixed real unit vector perpendicular to this plane in $\mathbb R^3$. Since $W_m\perp V$, write
$$
                      W_m=f_m J_V V+R_m n .
$$
By the projection rule (1), now on shells $m-s$ and $t-s$, and by the transfer,
$$
 \begin{aligned}
      \operatorname{supp}R_m&\subseteq S_{m-s}\cap b^\perp,\\
      \operatorname{supp}f_m&\subseteq S_{m-t}\cap v^\perp\cap b^\perp .
 \end{aligned}                                                \tag{4}
$$
Indeed $f_m=W_m\cdot J_V V$ still has all its frequencies perpendicular to $b$ since both factors do. If $m<s$, $W_m$ vanishes and we take both scalars zero. No projection argument above assumes $W_m$ has constant length.

## 5. A single transformation, including every unused coordinate

Choose a new unit singleton $P'$ in $A$ of frequency $b$ and a new unit singleton $T'$ in $L$ of frequency $b+v$; the squared lengths are $s,t$ because $b\perp v$. Choose quarter turns $J_A,J_L$ on these planes. On $A\oplus L$ send the following moving orthonormal bases to one another, in the indicated order:
$$
   \big(P,\ F_t,\ \Phi_x(J_V V),\ \Phi_x(n)\big)
     \longmapsto
   \big(P',\ T',\ J_L T',\ J_A P'\big).
$$
Extend by the identity on $(A\oplus L)^\perp$. Both bases are periodic since the carrier and all final frequencies are integral. This one pointwise orthogonal map takes **every** remaining column to
$$
                       f_m J_L T'+R_m J_A P'+K_m .
$$
Its first term is on shell $m$ by (4): the frequencies of $f_m$ are perpendicular to $b+v$ and have squared length $m-t$. The second has frequencies shifted by $\pm b$ from the perpendicular shell $m-s$ and is also on $m$. The last is the original fixed projection on $m$. Thus the transformation preserves the eigenvalue of every labeled column as well as all inner products.

Finally let an additional original singleton be on shell $m$, at frequency $q$. Its plane is perpendicular to $A$, so $H_m=0$. Its coordinate $z_m$ on $L$ is supported in $\{\pm q\}$; by transfer every mode of $z_m=e_b Z_m$ has $b$-height $s>0$. Hence at most one mode survives and $|z_m|^2$ is constant. But
$$
                         |z_m|^2=|W_m|^2=f_m^2+R_m^2.
$$
The two scalar shells in (4) are distinct and nonzero, with negative ones absent. The scalar obstruction forces this constant to be zero. Thus the whole additional singleton lies outside $A\oplus L$ and is unchanged. This proves the theorem. $\square$

## 6. A counting consequence in any number of columns

**Corollary.** Let $N\ge3$ and $M\le 2N-1$. In an orthonormal frame of $N$ distinct positive shells on $\mathbb T^3$ there are at most $N-2$ singletons. If there are exactly $N-2$, each remaining column must project nontrivially onto at least two lower singleton planes.

Indeed $N-1$ singleton planes would leave at most one coordinate for the remaining column on shell $m$. Its squared norm would be a sum of scalar squares on the distinct positive shifts $m-s$ and possibly $m$, omitting negative shifts. This contradicts §1. With $N-2$ singleton planes the fixed complement has dimension at most three. A column with no projection onto any singleton plane would be unit in this complement and hence single. A column with exactly one such projection, necessarily to a lower plane, has rank at most three after removing it. The theorem would increase the singleton count without losing any of the other singleton planes, again impossible. $\square$

## 7. Example of the change of frequency

In $\mathbb C^3$ treated as a real six-space, use torus coordinates $x,y,z$. The columns
$$
 \begin{aligned}
   F_1&=(e^{ix},0,0),\\
   F_2&=(i e^{ix}\cos y,\ e^{iz}\sin y,\ 0),\\
   F_3&=(0,\ i e^{iz}\cos(x+y),\ e^{iz}\sin(x+y))
 \end{aligned}
$$
are pointwise orthonormal and on the three indicated shells. In the theorem the initial singleton uses the $x$ direction, the new carrier the $z$ direction and the two-mode multiplier the $y$ direction. Taking the fixed normal of $V=(\sin y,0,\cos y)$ to be $(0,1,0)$, the construction gives
$$
 \begin{aligned}
   F'_1&=(e^{iz},0,0),\\
   F'_2&=(0,e^{i(z+y)},0),\\
   F'_3&=(i e^{iz}\cos(x+y),0,e^{iz}\sin(x+y)).
 \end{aligned}
$$
This illustrates why the singleton frequency on the original plane is allowed to change. The argument is analytic; it uses no numerical search or prior assertion of classification. No external review or priority claim is made.
