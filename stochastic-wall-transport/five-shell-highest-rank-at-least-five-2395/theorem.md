# A five-dimensional span requirement for the highest torus shell

## 1. Result

On $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$ write $e_q(x)=\exp(iq\cdot x)$ and $S_m=\{q\in\mathbb Z^3:|q|^2=m\}$, understood to be empty for $m<0$. A field on shell $m$ has Fourier support in $S_m$. The rank of a real field is the dimension of the real span of its values, equivalently of the real and imaginary parts of its Fourier coefficients.

**Theorem.** Suppose $P,D,A,Q,B$ are real pointwise orthonormal fields in $\mathbb R^8$ on shells $32,33,441,2466,2467$ respectively. Then
$$
                        \operatorname{rank}B\ge5 .
$$

This is a necessary bound on a single coefficient span. It neither rules out every frame in eight coordinates nor establishes existence.

We use just three earlier results:

* By the [four-shell lower bound](https://github.com/blakestone-x/math/blob/12d0d423987bcc7b69404a42e31e55df68d2554e/stochastic-wall-transport/four-shell-seven-coordinates-2376/theorem.md) the four fields on $32,33,441,2466$ cannot lie in six dimensions.
* By the [shell-32 singleton exclusion](https://github.com/blakestone-x/math/blob/ebe0cb9b2c6f32b5c824dfb1079717a1adbf5ff3/stochastic-wall-transport/five-shell-s32-four-shell-seven-2379/theorem.md) the field $P$ cannot be a singleton, meaning a field supported on a single antipodal pair.
* By the [shell-2467 support lemma, §§1–4](https://github.com/blakestone-x/math/blob/8adbe4bd568067d88e451a38f747c9cf1cdbe076/stochastic-wall-transport/five-shell-rectangular-2467-2350/theorem.md) a unit $B$ of rank at most four is either a singleton, two pairs in perpendicular circular planes, or a box of eight frequencies $\pm e\pm f\pm g$ on three mutually perpendicular nonzero integral half-axes. Both nonsingleton types have rank four. We rederive the projection forms we need; the earlier theorem's scalar norm condition on the 441 projection is **not** assumed here.

A unit singleton is a circle in a fixed plane. Any lower-shell field perpendicular to it has zero projection there, since the two signed translates of the lower sphere by the singleton frequency are disjoint. The first input therefore precludes a singleton $B$.

Suppose $\operatorname{rank}B=4$, and write $W$ for its real span and $V=W^\perp$, both four-dimensional. We treat two pairs below, and the [box separately](box.md). The [checker](verify.py) and [expected output](replay.txt) give the full signed arithmetic.

## 2. Basic facts

Use the **bilinear** dot product on complexified real coefficient spaces. Opposite coefficients are conjugate. In a unit field every coefficient is isotropic, since at its doubled frequency only the doubled term contributes by strict convexity. Also at a nonzero sum with a unique unordered representation by two distinct points the coefficient vectors are perpendicular. A totally isotropic space (all pairings zero) lies in its perpendicular, so its dimension is at most half the ambient complex dimension. It meets its conjugate trivially by positivity of the Hermitian norm.

Any real unit field of positive shell and rank at most three is a singleton. Order its signed support by decreasing generic height without ties, first $q$, last $-q$. For each intermediate $r$, alternative decompositions of $q+r$ use only points earlier than $r$, since otherwise one point would have to exceed $q$ or the pair would be unchanged. Inductively all earlier coefficients are proportional to the first and hence pair to zero. Thus the coefficient at $r$ is perpendicular to the first and is itself isotropic; they are proportional by the isotropic dimension bound. An intermediate point would put a nonzero vector and its conjugate on this line, impossible. In particular **whenever $P$ lies in $V$ it spans $V$**, by the second input.

A totally isotropic complex plane $E$ in the complexification of a real four-space gives associated complex coordinates: use a Hermitian orthonormal basis of $E$, and represent a two-vector $X$ by $(Z+\bar Z)/\sqrt2$ where $Z$ is the lift to $E$ in this basis. The real metric is $\Re(X^\dagger Y)$, dagger denoting Hermitian transpose. Complex scalar coordinates need not have conjugate coefficients at opposite frequencies. A star means conjugation of values, reversing frequencies. Nonzero Laurent polynomials have nonzero product; in every direction their extreme face polynomials multiply without vanishing, so widths add. A scalar of positive constant modulus is thus a monomial times a constant.

### A parity obstruction

**The three low fields $P,D,A$ cannot all lie in $V$.** Here is the signed-minor argument. In that real four-space their signed three-by-three minors form a real vector field $C$ completing an orthonormal basis pointwise, by determinant expansion and the Gram determinant. Hence
$$
              P P^{\mathsf T}+D D^{\mathsf T}
                       + A A^{\mathsf T}+ C C^{\mathsf T}=I.
$$
No frequency of $C$ can have length greater than 21: at twice a frequency of such maximal length its coefficient would have uncanceled nonzero **outer** square, since the other columns have smaller radii. Translation by $(\pi,\pi,\pi)$ multiplies a pure column on $m$ by $(-1)^m$ because squares have the same parity as their bases. By multilinearity $C$ has even parity ($32+33+441$ is even), so has no frequency on 441 either. Thus twice any occupied frequency of $A$ has its nonzero outer square uncanceled, a contradiction.

### A support restriction when $P$ lies in $V$

For each $m$ define
$$
    R_m=\{q\in S_m:\exists r\in S_m\setminus\{q\},
                               \ q-r\in S_{32}-S_{32}\}.
$$
A shell-$m$ field in $V$ perpendicular to $P$ has support in $R_m$. Otherwise all sums involving an outside coefficient and the low shell are isolated, so that coefficient annihilates the full span of $P$. We will use $|R_{33}|=48,\ |R_{441}|=192,\ |R_{2466}|=120$.

## 3. The two-pair projection

Take complex coordinates on $W$ orienting the two circles so that
$$
 B=e_w(a e_v,b e_{-v}),\qquad a,b>0,\quad a^2+b^2=1,
$$
where $w,v$ are the half-sum and half-difference of two nonopposite representatives oriented to have positive dot product. Indeed every point on shell 2467 has all coordinates odd by reduction modulo eight. Thus the dot product is odd and $w,v$ are integral. They are perpendicular and $|w|^2>|v|^2$, with sum 2467, so $|w|^2>441$.

Let $M_m(u)=S_{m-|u|^2}\cap u^\perp$. For a lower field $Y$ on $m<2467$, write its projection to $W$ as two complex coordinates. Orthogonality to $B$ gives the form
$$
     Y_W=(b e_v X_m+b e_w T_m,\ -a e_{-v}X_m-a e_w T_m^*),
     \quad
       \operatorname{supp}X_m\subseteq M_m(v),\quad
       \operatorname{supp}T_m\subseteq M_m(w).                  \tag{1}
$$
Indeed in twice the inner product we have the terms $a e_{-w-v}Y_1,\ b e_{-w+v}Y_2$ and their conjugates. No term can meet its own conjugate list since the original two shifts have squared length 2467, greater than $m$. Thus a common key meets at most two lists. The first two meeting each other pairs points $l+v,l-v$ at $l\in M_m(v)$ with coefficient ratio $b:-a$. The first meeting the conjugate second pairs points $w+t,w-t$ at $t\in M_m(w)$ with conjugated second coefficient in the same ratio. Reality gives the other two comparisons; an unmatched coefficient must vanish.

For $m=32,33,441$ necessarily $T_m=0$. If $T_{2466}=0$ as well, all four lower projections are multiples of the same complex unit vector $(b e_v,-a e_{-v})$. Replace each by $e_v X_m$ in one common complex coordinate, keeping the projections to $V$ fixed. This preserves all real inner products simultaneously, since each pair in the old block and in the new contributes $\Re(X_m^*X_n)$. It also preserves each shell by transversality to $v$. We now have four pointwise orthonormal lower fields in six real coordinates, impossible by the first input. This includes zero projections.

## 4. The long difference

Suppose $T=T_{2466}\ne0$. At least one of the three lower $X_m$, $m=32,33,441$, must be nonzero by the parity obstruction. The checker enumerates **all** 13,944 unordered signed nonopposite pairs on shell 2467, reversing one sign when necessary before taking $v,w$. The complete list where both $M_m(v)$ and $M_{2466}(w)$ are nonempty is as follows. Triples are sorted absolute coordinates, and counts retain all input pairs, not symmetry classes.

| $m$ | $v$ | $w$ | Input pairs | Signed labels per pair |
|---:|---|---|---:|---:|
| 33 | $(0,0,1)$ | $(0,21,45)$ | 48 | 16 |
| 441 | $(0,6,9)$ | $(10,15,45)$ | 96 | 16 |
| 441 | $(6,9,18)$ | $(12,19,39)$ | 96 | 8 |
| 441 | $(0,0,19)$ | $(0,9,45)$ | 48 | 128 |
| 441 | $(2,2,3)$ | $(0,35,35)$ | 48 | 32 |

In particular $P$ lies in $V$, so the support restriction in §2 applies. Choose a lower field $Y$ on $m$ with $L=X_m\ne0$ and put $X=X_{2466}$. Then
$$
 0=Y_V\cdot Q_V+\Re\left(L^* X+
             b^2 e_{w-v} L^*T+a^2 e_{w+v}L^*T^*\right).
$$
The signed labels for the last two terms are
$$
       \pm(w-v-l+t),\qquad \pm(w+v-l-t),
              \qquad l\in M_m(v),\quad t\in M_{2466}(w).      \tag{2}
$$
All these labels within an input pair are distinct, including both signs, and miss $M_{2466}(v)-M_m(v)$. In the first four rows they also miss $R_m+R_{2466}$. The checker tests the full 10,752 labels. Thus in those rows an occupied $l,t$ gives an uncanceled product.

### Last row: a forced axial edge

In the last row $D$ lies entirely in $V$. Here $M_{2466}(w)=\{\pm d\}$ with $d$ the coordinate vector of length four on the zero coordinate of $w$. Each label in (2) has a unique representation in $R_m+R_{2466}$ and its second summand belongs to $\{\pm w\pm d\}$, again checked directly. Thus $Q_V$ has a nonzero coefficient on that set. By reality take its center to be $w$.

The two points $w\pm d$ are each other's only neighbors on $S_{2466}$ for differences from $S_{32}-S_{32}$, and within $R_{2466}$ also for differences from $S_{33}-S_{33}$. The restriction of $Q_V$ to this two-point edge is therefore separately perpendicular to $P$ and $D$. Its coefficients are independent: otherwise the restriction would be a scalar times a constant vector annihilating $P$, which spans $V$.

These two projected coefficients are also isotropic and mutually perpendicular. For the full field this follows by strict convexity and uniqueness of the sum $2w$ on the full shell (its half-differences are precisely $\pm d$). The removed $W$ projections at the two points come only from the $T$ terms of (1), since $M_{2466}(v)\pm v$ misses $\{\pm w\pm d\}$. In the complex-coordinate description both $T$ terms have only the positive center $w$; hence the complexified real coefficients there lie in the positive isotropic plane of $W$. Subtracting their zero pairings proves the assertion for $V$.

Use the associated complex coordinates of this projected coefficient plane in $V$, and let $H_\pm$ be its endpoint vectors in that basis. For $U=P,D$ on shell $n=32,33$, the edge equation reads
$$
       \sum_{q\in S_n,\,\sigma=\pm} U_q^\dagger H_\sigma
                                   e_{w+\sigma d-q}=0 .
$$
A repeated key uses a pair $k\pm d$ with $k\in M_n(d)$, and no point plays both roles. On each pair the two coefficients annihilate $H_-,H_+$ respectively while their remaining two products sum to zero; all other coefficients vanish. Thus both fields have the same vector factor:
$$
           U=F L_n,\qquad F=C_+e_d+C_-e_{-d},
                     \qquad \operatorname{supp}L_n\subseteq M_n(d).
$$
Here $C_+,C_-$ are the independent columns of the inverse Hermitian transpose of $(H_+,H_-)$ with the second negated. From $|F|^2 |L_n|^2=1$ the width rule gives $|F|^2$ constant and each $L_n$ a nonzero monomial. Orthogonality would require $\Re(L_{32}^* L_{33})=0$, impossible since their frequencies have distinct squared lengths 16 and 17. This finishes the two-pair case.

Continue with the [box case](box.md).
