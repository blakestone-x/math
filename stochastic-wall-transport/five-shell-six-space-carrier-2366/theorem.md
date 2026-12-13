# A shared rotation on shells 32, 33 and 2467 in six real coordinates

## 1. The theorem

Write $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$, $e_p(x)=\exp(ip\cdot x)$ and $S_t=\{p\in\mathbb Z^3:|p|^2=t\}$. A field on shell $t$ has support in $S_t$, equivalently $-\Delta F=tF$ componentwise. A singleton is a field supported on exactly one antipodal pair. Its **rank** is the dimension of the real span of its values, or equivalently of the real and imaginary parts of its Fourier coefficients. All norm and orthogonality conditions are pointwise.

Let $P,D,B$ be pairwise perpendicular real fields in a fixed $\mathbb R^6$, respectively on $32,33,2467$, such that
$$
        |P|^2=|D|^2=1,\qquad |B|^2=1-h^2,
        \qquad \operatorname{rank}P,\operatorname{rank}D\ge4,
        \qquad \operatorname{rank}B\ge3 .                     \tag{1}
$$
Here $h$ is a real scalar on shell $1$ or $2026$, possibly zero. The shell specification refers to $h$, not its square.

**Shared rotation theorem.** Necessarily $h=0$. After a signed coordinate permutation on the torus and a fixed real orthogonal identification of the target with $\mathbb C^3$, there exist $a,b>0$, $a^2+b^2=1$, such that
$$
          P=e_vP_0,\qquad D=e_vD_0,\qquad B=e_vB_0,
                    \qquad v=(2,-2,0).                      \tag{2}
$$
The three fields $P_0,D_0,B_0$ are unit circles on single antipodal pairs in mutually perpendicular real two-planes. Their respective frequencies $l,k,w$ are perpendicular to $v$ and have squared lengths $24,25,2459$. The planes of $P_0,D_0$ span
$$
             \mathcal W=\{(a\xi,b\bar\xi,\eta):
                                     \xi,\eta\in\mathbb C\},
$$
and each has nonzero projection to the last complex coordinate. The plane of $B_0$ is $\mathcal W^\perp$. The metric on $\mathbb C^3$ here is the real part of the Hermitian product; in particular $\mathcal W$ is a real four-space.

**No fourth field of the indicated kind.** There is no real $Y$ in this same six-space perpendicular to all three fields satisfying either
$$
 \begin{array}{c|c}
   \text{shell of }Y & |Y|^2\\ \hline
   441 & 1\\
   2466 & 1-c^2,\qquad c\text{ a real scalar on shell }2025
 \end{array}
$$
with the zero scalar allowed. No additional transversality assumption on $h,c$ is needed. The [five-shell application](application.md) concerns two choices of one singleton in eight coordinates.

## 2. Fourier conventions and a common edge

Complexifying a real coefficient space, extend its dot product **bilinearly**; use a dagger for Hermitian transpose. Real fields have conjugate coefficients at opposite frequencies. In fixed complex coordinates of a real space the coordinate functions need not themselves be real, and their two opposite coefficients need not be conjugate. A star on a scalar Fourier polynomial denotes conjugation of values, reversing frequencies.

All nonzero complexified real coefficients of $B$ are isotropic. Indeed the only representation of $2q$ for $q\in S_{2467}$ in that shell is $q+q$ by strict convexity, and $1-h^2$ has strictly smaller frequency radius. Similarly a real scalar square on a largest occupied positive shell cannot be canceled by squares of real scalars on distinct lower shells. We will use that a sum of real scalar squares on pairwise distinct positive shells cannot be a positive constant.

The following arithmetic is reproduced in §9. This extends the [two-shell incidence approach](https://github.com/blakestone-x/math/blob/c2ca1f8a79aa5574a5be4260d399a5f47955b217/stochastic-wall-transport/five-shell-common-carrier-2345/theorem.md) to two simultaneous low projections with a free real two-space; we derive the claims directly. On $S_{2467}$ join $q\ne r$ if $q-r\in S_j-S_j$, for $j=32$ or $33$ separately. The graph for $32$ is a matching with 24 edges, the signed permutations of the unordered edge
$$
        q_+=(37,33,3),\qquad q_-=(33,37,3).
$$
Each is also an isolated edge in the graph for $33$. Their sum is unique up to order in $S_{2467}+S_{2467}$ and has squared length $4\cdot2459>4\cdot2026$.

Some complexified $B_q$ pairs nontrivially with a $P$ coefficient: otherwise the real coefficient spaces would be perpendicular despite their ranks summing to more than six. A nonzero product in $P\cdot B=0$ requires another term at the same frequency, hence an edge. Choose such an edge and normalize it as displayed. Write
$$
            q_\pm=w_0\pm v,\qquad w_0=(35,35,3),\quad v=(2,-2,0).
$$
The restriction of $B$ to these two frequencies is separately perpendicular to $P$ and $D$: a cross sum with a high frequency outside these two would require another incident edge in the relevant graph.

The two endpoint coefficients are nonzero and pair to zero by uniqueness of the sum and (1). They are independent: if proportional, their two-term field would be a nonzero scalar times a constant vector. Cancellation in the Laurent domain would force that vector perpendicular to every $P$ coefficient, contrary to the interaction used to choose the edge. They therefore span a totally isotropic complex plane $E$ in the complexified six-space. Its sum with $\bar E$ is direct by positivity of the Hermitian norm; together they are the complexification of a fixed real **four**-space, leaving a real two-space.

## 3. The two low projections have the same factor

Use a Hermitian orthonormal basis of $E$ to give its real four-space complex coordinates: a complex two-vector $X$ represents $(\widehat X+\overline{\widehat X})/\sqrt2$ with $\widehat X$ its lift into $E$. Up to one common scaling denote the high coefficients in that basis by $H_+,H_-$. The projection of a low field to these complex coordinates, say $X$ on $j\in\{32,33\}$, satisfies
$$
            \sum_{d\in S_j,\,\sigma=\pm}
                    X_d^\dagger H_\sigma\, e_{q_\sigma-d}=0.  \tag{3}
$$
This is the bilinear interaction with the two chosen high coefficients in $E$; only the conjugate lift of $X$ contributes.

A collision in (3) is exactly $d=u+v,d'=u-v$ against $q_+,q_-$, respectively, where $u\perp v$ and $|u|^2=j-8$. No point can play both roles since the $v$-heights have opposite signs. Outside these pairs both products at a given $d$ must vanish, so $X_d=0$ by independence. Within a pair we have
$$
  X_{u+v}^\dagger H_-=X_{u-v}^\dagger H_+=0,\qquad
  X_{u+v}^\dagger H_+ + X_{u-v}^\dagger H_-=0 .
$$
Thus $X_{u+v},X_{u-v}$ are a common complex scalar times two fixed independent vectors $A,C$ (the columns of the inverse Hermitian transpose of $(H_+,H_-)$, negating the second). In particular the same $A,C$ work for **both** lower fields. Identifying the remaining real two-space with another complex coordinate gives
$$
       P=(L F,z),\quad D=(M F,y),\qquad F=A e_v+C e_{-v}.
$$
Both $L,M$ are nonzero since neither lower field can fit in the two-space alone. Their supports are contained respectively in
$$
  \mathcal L=S_{24}\cap v^\perp=\{(i,i,j):i=\pm2,\ j=\pm4\},
  \qquad
  \mathcal K=S_{25}\cap v^\perp=\{\pm(0,0,5)\}.               \tag{4}
$$
Here $z,y$ are complex scalars on $32,33$ respectively. Set
$$
 f=|F|^2,\quad U=|L|^2+|M|^2,\quad V=\Im(L^* M),\quad
 J=\Im(z^* y).
$$
We have
$$
 |z|^2=1-f|L|^2,\qquad |y|^2=1-f|M|^2,\qquad
 \Re(z^*y)=-f\Re(L^*M).
$$
Taking the squared imaginary part yields the real square identity
$$
                     J^2=1-Uf+V^2 f^2.                      \tag{5}
$$

## 4. The factor has constant norm

Suppose otherwise. Restrict to any line $x=x_0+\theta v/8$, so $L,M,U,V$ are constant on it. Then
$$
                f=f_0+\beta e^{2i\theta}+\bar\beta e^{-2i\theta}
$$
with $f_0$ and $|\beta|>0$ independent of the line (the phase may depend on $x_0$). The real $J$ is a finite Fourier polynomial with possibly fractional exponents. Since $J^2$ is $\pi$-periodic, a nonzero $J$ satisfies $J(\theta+\pi)=J(\theta)$ or $J(\theta+\pi)=-J(\theta)$ identically on this line. This follows by factoring the difference of squares in the domain of finite exponential sums, here Laurent polynomials in $e^{i\theta/8}$. Thus its exponents are all even integers or all odd integers.

If $V\ne0$, (5) has a nonzero fourth harmonic and no higher one. Hence $J$ has top exponent two by doubling its extreme coefficient. Only $0,\pm2$ occur (equivalently a nonzero coefficient at $\pm1$ would give a nonzero third harmonic). At $+2$ the coefficient of $J$ is $\pm V\beta$ by squaring, and at $-2$ it has the **same sign** relative to $V\bar\beta$ by reality. Thus $J=c_0\pm Vf$ for a real constant $c_0$ on this line. Comparing polynomials in the nonconstant $f$ gives $c_0^2=1$ and $U^2=4V^2$. Consequently $|L|=|M|$ and $\Re(L^*M)=0$, since
$$
             U^2-4V^2=(|L|^2-|M|^2)^2+4\Re(L^*M)^2 .
$$
If $V$ is not identically zero this holds on an open set, where $M=\pm iL$. The product $(M-iL)(M+iL)$ would vanish identically by analyticity and a factor would vanish in the Laurent domain, impossible on the two distinct nonzero shells.

It follows that $V=0$ everywhere. On every line where $U>0$, (5) has top exponent two, so $J$ has just the powers $\pm1$. Writing its positive coefficient as $j$ gives $j^2=-U\beta$ and $2|j|^2=1-Uf_0$. Therefore
$$
                      U(f_0+2|\beta|)=1 .
$$
This holds on a nonempty open set and hence globally, so $U$ is constant. The possible nonconstant modes of $|M|^2$ have third coordinate $\pm10$, while $|L|^2$ has third-coordinate magnitudes at most eight. Thus both squared moduli are constant. A nonzero scalar Fourier polynomial of constant modulus is a single monomial: otherwise a generic direction distinguishes its largest and smallest frequencies, and their extremal difference in the modulus square cannot cancel. Two nonzero monomials on the distinct shells in (4) cannot give $\Im(L^*M)=0$ identically. This final contradiction proves $f$ is constant.

## 5. The two remaining scalar coordinates have a common height

Rescale $F$ and $L,M$ so $f=1$. Since $A,C$ are independent with $A^\dagger C=0$, a unitary change in the first two complex coordinates gives
$$
                  F=(a e_v,b e_{-v}),\qquad a,b>0,\quad a^2+b^2=1.
$$
Both $z,y$ are nonzero. If $z=0$, $L$ has constant modulus and is one monomial, yet $L^* M$ would be purely imaginary. Its first frequency coordinate is one fixed nonzero sign by (4), impossible for a nonzero purely imaginary polynomial. If $y=0$, $M$ is one monomial and $L^*M$ has third coordinates of only one strict sign, again impossible.

Every frequency of $z$ has the same height $d\cdot v$ since $|z|^2=1-|L|^2$ is invariant along $v$. Indeed, in an extremal difference of heights the top layer times the conjugated bottom layer is nonzero in the Laurent domain. The same holds for $y$. The two heights must agree or $z^*y$ and its conjugate have opposite nonzero heights, contradicting $\Re(z^*y)=-\Re(L^*M)$.

We claim this common height is $\pm8$.

* If $\Re(L^*M)$ is nonzero, some difference of a $z$ and a $y$ frequency is, up to sign, $l-k$ with $l\in\mathcal L$, $k\in\mathcal K$. Both lists are symmetric. The only representations $q-r=l-k$ in $S_{32}-S_{33}$ are $(q,r)=(l+v,k+v)$ and $(l-v,k-v)$, by §9. This proves the claim in this case.
* If $\Re(L^*M)=0$, write $k=(0,0,5)$ and $M=M_+e_k+M_-e_{-k}$. The positive third-coordinate part of $L^*M+LM^*=0$ is $e_k(M_+L^*+\overline{M_-}L)=0$ by (4). Thus both $M_\pm$ are nonzero and $L$ is a constant phase times a real field $L_0$. Any occupied $l$ of $L_0$ gives a nonzero term at $2l$ of $L_0^2$, so $|z|^2=1-L_0^2$ forces frequencies $d+l,d-l$ in $z$. The midpoint $d$ is integral, has squared length eight and is perpendicular to $l$. The only such vectors are $\pm v$ by §9. Again the height is $\pm8$.

Conjugate the last complex coordinate for **all fields** if the common height is negative. Also conjugate the second complex coordinate for all fields. These are fixed real isometries. Removing $e_v$ now gives
$$
       P_0=(aL,b\bar L,Z),\qquad D_0=(aM,b\bar M,W),
$$
where $Z,W$ are nonzero with supports in $\mathcal L,\mathcal K$, respectively: subtracting $v$ from a mode of height eight lowers its squared length by eight and makes it perpendicular to $v$.

These are orthonormal fields in $\mathcal W$. The field $D_0$ is a singleton by (4); its real cosine and sine vectors are orthonormal by its unit norm. Any field on a smaller shell perpendicular to a singleton takes values in the fixed orthogonal complement of its plane. In fact the projection onto the plane of a singleton at $q$ is $u$ times its quarter turn, where separating the two plane coordinates of the Laplace equation gives
$$
                    -\Delta u=(m-|q|^2)u,\qquad q\cdot\nabla u=0 \tag{6}
$$
for a field on shell $m$. Thus $P_0$ lies in the perpendicular two-plane within $\mathcal W$, where a unit field is a singleton by the constant-modulus observation. Their two planes span $\mathcal W$. Denote the respective frequencies by $l,k$.

## 6. The entire high field has the same rotation

In these fixed complex coordinates, the three complex scalar functions of $P$ have support in $\{v+l,v-l\}$, and those of $D$ in $\{v+k,v-k\}$. Their four complex vector coefficients together span $\mathbb C^3$: after removing the common phase their complex span contains the real span $\mathcal W$, whose complex span is all of $\mathbb C^3$ since $a,b>0$.

Let $B_q$ now denote the coefficient in these **three complex coordinates**, not the earlier complexified real six-vector. Consider $P^\dagger B+B^\dagger P=0$ at $q-(v+d)$ with $d=\pm l$; use the same calculation for $D$ and $d=\pm k$. Besides the product of the coefficient at $v+d$ against $B_q$, the possible terms require one of:
$$
              q-2d\in S_{2467},\qquad
              2(v+d)-q\in S_{2467},\qquad
              2v-q\in S_{2467}.
$$
The first is impossible since no $d\in\mathcal L\cup\mathcal K$ is a midpoint of a chord of this shell (apply the midpoint test to $q,2d-q$). The second is impossible by the same test on $S_{32}\cup S_{33}$. The third requires $q\cdot v=8$. For any other height the four coefficient pairings vanish, so $B_q=0$ by full complex span.

Consequently $B_0=e_{-v} B$ is on shell 2459 with support perpendicular to $v$. It is perpendicular to both $P_0,D_0$. Its projection onto either singleton plane must vanish. For example by (6) the multiplier on the $P_0$ plane would have squared frequency $2459-24=2435$ perpendicular to $l$ and also to $v$, the latter by taking the dot product with the quarter turn of $P_0$. Such a frequency $q$ would put $(v+l)\pm q$ on shell 2467, violating the midpoint exclusion for $v+l\in S_{32}$. For $k$ the corresponding squared frequency is $2434$ and the excluded midpoint is $v+k\in S_{33}$.

Thus $B_0$ is in $\mathcal W^\perp$, a fixed real plane. In its complex coordinate, $|B_0|^2=1-h^2$. If $h$ has an occupied frequency $q$ with $|q|^2=r\in\{1,2026\}$, its doubled mode forces two frequencies of this coordinate at $d\pm q$, with $d$ integral, $d\perp q$, $|d|^2=2459-r$, and $d,q\perp v$. The cross product $d\times q$ is therefore an integral multiple of $(1,-1,0)$; hence $r(2459-r)/2$ must be a square. The values $1229,438629$ are not squares. So $h=0$ and $B_0$ is a unit singleton on some $\pm w$ in that plane, proving (2).

## 7. Excluding the fourth field

Suppose $Y$ is as in §1 on shell $m=441$ or $2466$. In the fixed complex coordinates put $Y_0=e_{-v}Y$. As a **real** six-vector its support is contained in
$$
                        (S_m-v)\cup(S_m+v).                  \tag{7}
$$
No two points of (7) differ by $2w$. Such a pair would require two points of $S_m$ differing by $2w$ or $2(w\pm v)$. The latter exceed the diameter since $|w\pm v|^2=2467>m$. In the former case an integral midpoint would have squared length $m-2459$, negative for $441$ and equal to seven for $2466$. Seven is not a sum of three squares modulo eight, since the square residues are $0,1,4$.

Comparing $Y_0\cdot B_0=0$ at the translates of each occupied frequency by both $\pm w$ therefore makes each coefficient perpendicular to the complexification of the plane of $B_0$. Hence $Y_0$ takes values in $\mathcal W$:
$$
                        Y_0=(aU,b\bar U,J_0).
$$
Here $J_0$ denotes just a complex coordinate. The first two complex coordinates of $Y_0$ have supports in $S_m-v$; since both $a,b$ are nonzero, every frequency $q$ of $U$ satisfies $|q\pm v|^2=m$. Thus $U$ is on shell $m-8$ perpendicular in frequency to $v$.

Let $J_1$ be the part of $J_0$ with nonzero $v$-height. The other coordinates and $P_0,D_0$ all have height zero, so orthogonality gives
$$
                \Re(Z^*J_1)=\Re(W^*J_1)=0.                 \tag{8}
$$
The real plane vectors $Z,W$ are not everywhere dependent. Indeed they are projections of the two unit circles at $l,k$ to the last complex coordinate. Since $l,k$ are linearly independent, their phases can be prescribed independently on the torus (solve the two real linear equations before reducing modulo $2\pi$). If every projected pair were dependent, the two nonzero projected spans would be contained in the same real line. But their original planes span $\mathcal W$, whose last-coordinate projection is the entire complex plane. Consequently (8) gives $J_1=0$ on a nonempty open set and hence identically.

Now $J_0$ too is on $m-8$, since its complex frequencies are in $S_m-v$ at height zero. The entire field $Y_0$ is on $m-8$ in the two perpendicular singleton planes of $P_0,D_0$. Applying (6) to each shows that its squared norm is a sum of real scalar squares on $m-32,m-33$. For $m=441$ these alone would sum to one; for $m=2466$ the extra scalar square on $2025=m-441$ would complete the sum to one. Both contradict the scalar obstruction. This proves the fourth-field assertion. $\square$

## 8. The three-field form is attainable

Choose $l=(2,2,4)$, $k=(0,0,5)$ and $w=(35,35,3)$ with $v$ as in (2). For any $a,b>0$ with $a^2+b^2=1$ use
$$
 \begin{aligned}
  P_0&=(a\cos(l\cdot x),\,b\cos(l\cdot x),\,\sin(l\cdot x)),\\
  D_0&=(ia\cos(k\cdot x),\,-ib\cos(k\cdot x),\,i\sin(k\cdot x)),\\
  B_0&=(b e_w,\,-a e_{-w},\,0).
 \end{aligned}
$$
The first two circle planes span $\mathcal W$ and the third is its perpendicular. The common multiplication by $e_v$ gives the indicated three shells, with two antipodal pairs each. Each field has rank four since in each case the two complex coefficient vectors at $v\pm l$, $v\pm k$ or $v\pm w$ are independent and the two frequencies are distinct and not opposite. This is not a four- or five-field construction.

## 9. Exact arithmetic

The [checker](verify.py) enumerates each signed lattice sphere with nested bounds on the first two integer coordinates and the exact integer square root test, restoring both final signs and deduplicating zeros. For both low shells the graph uses **all** nonzero signed differences. It tests all 48 oriented edges of the first graph against the second and checks the high sum, every transverse list, all relevant midpoints and each difference representation used in §5. It checks the two signs of (7) for both fourth shells and every permitted $(v,w)$, in addition to the direct proof there.

Run from this directory with Python 3.9+ using the standard library, assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

The [replay](replay.txt) covers the exact integer tests. The analytic argument does not rely on numerical tolerances, and the checker is not a formal verification of it. No external review or priority claim is made.
