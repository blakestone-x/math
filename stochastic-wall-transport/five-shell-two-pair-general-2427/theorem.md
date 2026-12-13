# A two-pair obstruction for three eigenfields on any flat torus

Let $\Gamma$ be a full-rank lattice in $\mathbb R^d$, $d\ge1$, and use the flat torus with frequency lattice $\Gamma$, that is $\mathbb R^d/(2\pi\Gamma^\ast)$ with $\Gamma^\ast=\{x:x\cdot\Gamma\subseteq\mathbb Z\}$. Write $e_\xi(x)=\exp(i\xi\cdot x)$ and $S_t=\{\xi\in\Gamma:|\xi|^2=t\}$, empty for $t<0$. A field on shell $t$ has Fourier support in $S_t$. Inner products of real fields are pointwise. A **two-pair** field has support exactly $\{\pm p,\pm r\}$ with $p\ne\pm r$.

**Theorem.** In a pointwise orthonormal triple of real fields in $\mathbb R^5$ on distinct positive shells $t_1<t_2<t_3$, neither the $t_2$ column nor the $t_3$ column can be two-pair.

More precisely let $B$ be a unit two-pair field on shell $n$ in $\mathbb R^5$, and $A$ a unit field on a lower positive shell $t<n$ perpendicular to $B$. Then $B$ spans a fixed real four-space $W$ and $A$ takes values in $W$. In suitable fixed orthogonal coordinates identifying $W$ with $\mathbb C^2$ with real inner product $\Re(X^\dagger Y)$, and for a choice of the signs of the two representatives of $B$, one has
$$
 B=e_w(a e_v,b e_{-v}),\qquad A=\lambda e_k(b e_v,-a e_{-v}), \tag{1}
$$
where
$$
 \begin{gathered}
 a,b>0,\quad a^2+b^2=1,\quad |\lambda|=1,\\
 w=(p+r)/2,\qquad v=(p-r)/2,\qquad w,k\perp v,\\
 |w|^2=n-|v|^2,\qquad |k|^2=t-|v|^2,\qquad k\pm v\in\Gamma .
 \end{gathered}
$$
Conversely these forms with $p,r\in S_n$, $p\ne\pm r$ give the asserted two columns. A third perpendicular field $Y$ on **any** positive shell $m\notin\{n,t\}$ cannot be unit. Taking $n=t_2$ or $t_3$ and a smaller label for $t$ proves the theorem. There is no assertion here about the smallest column being two-pair or about higher columns with larger support.

The proof separates confinement from the further obstruction inside the moving basis. It generalizes two-pair calculations such as [the common-phase argument for a particular shell gap, §6](https://github.com/blakestone-x/math/blob/8adbe4bd568067d88e451a38f747c9cf1cdbe076/stochastic-wall-transport/five-shell-rectangular-2467-2350/theorem.md); it does not assume a large gap, integral half-sums, or a support classification on any other shell.

## 1. The two channels of a lower field

We may use intermediate frequencies in $\tfrac12\Gamma$ by passing to the doubled-period torus. All scalar and vector functions are finite Fourier sums; the scalar Laurent ring has no zero divisors. In particular a scalar of positive constant modulus is a monomial times a constant: if two or more frequencies occur, use a generic linear height with distinct values on the support. The unique highest-minus-lowest difference contributes a nonzero coefficient to the modulus squared. A star denotes conjugation of values, which reverses frequencies.

In the complexification of the real coefficient space use the bilinear dot product. At twice a shell point only its doubled decomposition is possible by strict convexity, so each coefficient of the unit field $B$ is isotropic (its bilinear square is zero). The real and imaginary parts of a nonzero such coefficient span a real plane, being perpendicular of equal positive lengths. The four mixed sums between $\pm p$ and $\pm r$ are distinct, nonzero, and not doubled terms. Thus the two circular planes of $B$ are perpendicular by its norm identity. Choose orthonormal coordinates on their sum $W$ so that $B=(a e_p,b e_r)$ with $a,b$ as in (1). We have
$$
        p=w+v,\quad r=w-v,\quad w\perp v,\quad
        |w|^2+|v|^2=n,\quad w\ne0,\quad v\ne0.
$$
No ordering of the lengths of $w,v$ is imposed.

Write $A=(U,V,K)$ with complex coordinates $U,V$ on $W$ and the real scalar $K$ on its perpendicular line. All three are on shell $t$. We do **not** yet assume that the projection to $W$ has constant length. Orthogonality is
$$
         a e_{-p}U+b e_{-r}V+a e_p U^*+b e_r V^*=0.                 \tag{2}
$$
In this order the possible frequency sets are
$$
            S_t-p,\quad S_t-r,\quad S_t+p,\quad S_t+r .
$$
The first and third are disjoint since their centers are distance $2\sqrt n>2\sqrt t$ apart; likewise the second and fourth. Thus there are no triple intersections. A nonzero term must be paired in (2) exactly in one of the channels $12,14$ or their conjugates $34,23$. This does not presume that either channel alone suffices.

At a $12$ key $\xi$ set $x=\xi+w$. The two physical frequencies are $x+v,x-v$ on shell $t$, so $x\perp v$, $|x|^2=t-|v|^2$. Write the two coefficients of $U,V$ as $bX_x,-aX_x$ by (2). At a $14$ key $\xi$ set $y=\xi+v$. The physical frequencies in $U,V^*$ are $y+w,y-w$ on shell $t$, giving $y\perp w$, $|y|^2=t-|w|^2$, with coefficients $bZ_y,-aZ_y$. Including conjugates gives exactly
$$
 \begin{aligned}
      U&=b e_v X+b e_w Z,\\
      V&=-a e_{-v} X-a e_w Z^* .
 \end{aligned}                                                     \tag{3}
$$
Every occupied $x$ of $X$ and $y$ of $Z$ satisfies
$$
                  |x|<|w|,\qquad |y|<|v|                         \tag{4}
$$
since $t<n$. A negative squared radius means the corresponding scalar vanishes; zero-frequency centers are allowed.

## 2. Confinement and selection of one channel

**Confinement.** Neither $U$ nor $V$ can contain a frequency together with its negative. Within each of the two terms of a row this follows from a fixed nonzero height: the first terms have respective $v$-heights $|v|^2,-|v|^2$, and the second terms both have $w$-height $|w|^2$. Between terms, the $w$-height of a first-term frequency is $x\cdot w$, of absolute value strictly less than $|w|^2$ by (4). Thus even across terms there are no opposite frequencies in a row.

It follows that $|U|^2+|V|^2$ cannot contribute at $2q$ for $q\in S_t$: a difference of two shell points could equal $2q$ only from $q,-q$. But any occupied frequency $q$ of $K$ gives a nonzero coefficient $\widehat K(q)^2$ at $2q$ in $K^2$. Hence $|A|=1$ forces $K=0$. This proves confinement; on its own it does not exclude a third column.

**Channel selection.** Substitute (3) into the remaining unit norm to obtain
$$
 1=|X|^2+|Z|^2+
    2\Re\big(b^2 e_{w-v}X^* Z+a^2 e_{w+v} X^* Z^*\big).
$$
The first two squares have zero $v$-height and zero $w$-height, respectively. Every frequency $w-v-x+y$ of the first cross-product has strictly positive $w$-height and strictly negative $v$-height by (4) and the transverse conditions. Every frequency $w+v-x-y$ of the second has strictly positive $w$-height and strictly positive $v$-height. Their conjugates have strictly negative $w$-height. These open quadrants are disjoint, regardless of the relative axis lengths or multiple representations within a single product. Consequently each cross-product vanishes as a Laurent polynomial. The domain property forces $X=0$ or $Z=0$. Both cannot vanish, and the remaining one has modulus one, hence equals $\lambda e_k$.

If $X$ remains, (3) directly gives (1). If $Z$ remains, conjugate the second complex coordinate as a fixed real orthogonal transformation on the **whole** ambient space. This replaces $r$ by $-r$, interchanges $w,v$, and gives (1) with the newly named axes. The conditions $k\pm v\in\Gamma$ hold because both physical rows in (1) are nonzero and on the original torus. The converse follows by checking these frequencies and the two Hermitian inner products and norms.

## 3. Excluding the third column

Let $Y$ on $m$ be perpendicular to both. The two columns (1) are pointwise complex orthonormal, so the projection of $Y$ onto $W$ equals $i u A+i z B$ with real scalar Laurent polynomials $u,z$, obtained by real dot products with $iA,iB$. Write $K'$ for the fixed real coordinate on $W^\perp$. For $\alpha\in\tfrac12\Gamma$ put
$$
             X_\alpha'=\lambda\widehat u(\alpha-k),\qquad
             Z_\alpha'=\widehat z(\alpha-w)
$$
with absent coefficients zero. The first complex coordinate of $Y_W/i$ at $\alpha+v$ and the second at $\alpha-v$ have coefficients
$$
                  bX_\alpha'+aZ_\alpha',\qquad -aX_\alpha'+bZ_\alpha'.
$$
This allows all interference within each coordinate, since each map from a common index to the physical index in that row is a translation.

Off $v^\perp$ the two physical lengths differ, so at least one expression vanishes. Because $a,b>0$ the off-plane supports of $X',Z'$ coincide. This common set is invariant under both $\alpha\mapsto2k-\alpha$ and $\alpha\mapsto2w-\alpha$, by reality of $u,z$ and since both reflections reverse $v$-height. Their composition translates by a nonzero vector since $|k|^2\ne|w|^2$. Hence the common finite set is empty.

On $v^\perp$ the two-by-two system is invertible. Any nonzero pair of inputs therefore requires $|\alpha|^2=m-|v|^2$. For a frequency $q$ of $u$, both $k+q,k-q$ are present by reality; averaging the two squared-length equations gives $|q|^2=m-t$. Similarly $z$ is on shell $m-n$. Both multipliers were kept in the argument, including when $m>n$; a negative shift simply removes that multiplier. The remaining coordinate $K'$ is on $m$.

If $Y$ were unit, $u^2+z^2+(K')^2=1$. The nonzero scalars would lie on distinct positive shells since $m\ne n,t$. At twice any occupied frequency on the largest occupied shell, its square has a nonzero coefficient by strict convexity, and the others cannot reach that length. If all vanish the norm is zero. This is impossible. $\square$

## 4. Stress test, not a premise

Run `python3 -IB stress.py` and compare [replay.txt](replay.txt). The optional diagnostic enumerates the signed integer spheres of squared radius at most 48 in dimension three. It normalizes only $p$ by signed coordinate permutations, retains both signs of every eligible $r$, and tests all smaller positive represented $t$. Half-indices are stored doubled. It checks sheet disjointness, centers including zero, absence of opposite indices within a physical row and the strict cross-product signs. Of 51,210 rows, 2,290 have both possible channels. There are also twelve imbalanced consecutive-shell tests: use both orientations of
$$
 w=(L,0,0),\quad v=(0,1,0),\quad x=(L-1,0,2j),\quad y=0,\qquad
 L=1+2j^2,\quad n=L^2+1,\quad t=L^2
$$
for six positive integers up to $10^{40}$. These exact checks illustrate the inequalities; the proof above is analytic and is not dependent on the sample, a formal verification or an external review.
