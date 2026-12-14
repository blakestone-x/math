# All extensions at the minimum distance count of an odd regular polygon

**2670 · geometric classification with exact finite arithmetic.**

An odd regular polygon can accommodate at most two additional points at the minimum distance count forced by one noncentral addition. A second is possible exactly in orders divisible by three or five. We classify its position as well.

## 1. Statement

Let $h=2m+1\ge5$, $\zeta=\exp(2\pi i/h)$, $R=\{\zeta^j:0\le j<h\}$ and $s_j=\zeta^j+\zeta^{-j}$. Use residues modulo $h$ in the indices. Let $X$ be a finite subset of the complex plane containing $R$ and at least one point outside $R\cup\{0\}$. Write $N(X)$ for the number of distinct positive Euclidean distances in $X$ and put
$$
             M_h=\begin{cases}
                    h-2 & 3\mid h,\\
                    h-1 & 3\nmid h .
                  \end{cases}
$$
No assumption on the diameter of $X$ is necessary.

**Theorem.** We have $N(X)\ge M_h$. Equality holds precisely in the following cases, up to rotation by a power of $\zeta$.

1. **One addition.** $X=R\cup\{x\}$ with $x$ on the signed real axis from the [one-point list, 2662][one]:
   * for $h=3d$, $x=-s_\ell$ with $1\le\ell\le m$, $\ell\ne d$;
   * for $3\nmid h$, any $x\in\mathbb R\setminus\{0,1\}$ satisfying $x^2-s_i x+s_j-1=0$ with $0\le i\le m$ and $1\le j\le m$.
2. **Two additions.** $X=R\cup\{x,x\zeta^{\pm2\ell}\}$, using either sign and one of the following rows:
   * $h=3d$: $1\le\ell\le m$, $\ell\ne d$ and $x=-s_\ell$;
   * $3\nmid h$, $5\mid h$: $\ell=h/5$ or $2h/5$, and $x=s_\ell-1$.

There is no further point, including the center. The first row of each list takes precedence when $15\mid h$.

If the diameter must stay $D=2\cos(\pi/(2h))$, simply keep $1-D\le x<1$ in the lists. In particular a two-point addition is still possible in exactly the same orders. For $3\mid h$ take $d/2<\ell<d$ by [2662][one]; for the other two-point row take $\ell=h/5$, giving $x=(\sqrt5-3)/2$ in that interval. Indeed the filter is necessary and sufficient for each individual point, and it ensures $|x|<1$ so any added pair in the list is strictly closer than $D$. The one-point minimum is attained with or without this restriction by 2662.

The one-point lower bound and equality list are imported from 2662. The two-point classification uses a cyclotomic square test and a short list of trace orders. Both exact finite computations are **proof steps**, not sampling. See [sources and reproduction](sources.md).

[one]: https://github.com/blakestone-x/math/blob/e1fcd47f7632026654abe26b417c91c038499f00/Erdos-132-convex-lattice/odd-regular-polygon-one-extra-site-2662/theorem.md

## 2. Traces and a square test

Put $K=\mathbb Q(\zeta)$. Write $\sigma$ for the automorphism $\zeta\mapsto\zeta^2$, so $\sigma(s_i)=s_i^2-2$. A trace means any $s_i$. Indices equal up to sign give precisely the same trace, since the two roots of $Z^2-s_i Z+1$ are $\zeta^{\pm i}$. Neither zero nor $1$ is a trace for odd $h$, and the negative of any trace is not a trace. The value $-1$ requires order three. The order of a trace means the multiplicative order of the underlying root of unity.

We need the following restriction **only for $3\nmid h$**.

**Lemma 1.** Let $h$ be odd and prime to three. For traces $a,c$ with $c\ne2$, if
$$
                         x^2-a x+c-1=0                         \tag{1}
$$
has a real solution in $K$, then $a=c$. Its two roots are then $1$ and $c-1$.

### Mean square and the reduction to short lists of coefficients

Suppose $a\ne c$ and write $z=a-x$. The numbers $x,z$ are real algebraic integers by (1), with $x+z=a$ and $xz=c-1\ne0$. The case $a=2$ would make $2-c$ a square in $K$. If $c=\beta+\beta^{-1}$, take an $h$-th root of unity $\gamma$ with $\gamma^2=\beta$. Then $2-c=-(\gamma-\gamma^{-1})^2\ne0$, impossible since $K$ does not contain a primitive fourth root. We use throughout that adjoining a primitive fourth root to $K$ doubles its degree, and the same is true of a primitive cube root if $3\nmid h$, by the cyclotomic degree formula.

Let $E$ denote the average over field embeddings, and $\mathcal M(b)=E(b\overline b)$. The average is unchanged on passing to a larger cyclotomic field. A nonzero algebraic integer has $\mathcal M\ge1$ by its nonzero integral norm and the arithmetic-geometric mean inequality. If $a,c$ have orders $B,C>1$, respectively, then
$$
    \mathcal M(x)+\mathcal M(z)
      = E(a^2-2(c-1))
      = 4+\frac{2\mu(B)}{\varphi(B)}-\frac{4\mu(C)}{\varphi(C)}
      \ \le\ \frac{61}{12}.                                     \tag{2}
$$
Here $\mu$ is the Möbius function and $\varphi$ Euler's totient. Indeed a primitive root of order $r$ has average $\mu(r)/\varphi(r)$, by summing the primitive roots via inclusion-exclusion, and squaring the root does not change its odd order. For positive $\mu(B)$, $B>1$ must contain at least two primes $\ge5$, giving $\varphi(B)\ge24$; also $\varphi(C)\ge4$.

Take $p^\nu\Vert h$ with **either** $\nu\ge2$ **or** $p\ge17$. Write $K_0=\mathbb Q(\zeta^p)$ and let $T$ be a primitive $p^\nu$-th root. Expand $x,z$ in the $p$ powers $T^j$ with centered exponents $-(p-1)/2\le j\le(p-1)/2$. Coefficients $x_j,z_j$ can be taken to be algebraic integers of $K_0$, since the cyclotomic integer ring is $\mathbb Z[\zeta]$, the lower roots and $T$ generate the $h$-th roots, and $T^p\in K_0$.

A root giving $a$ is either already an $(h/p)$-th root or can be written $AT$ with $A$ an $(h/p)$-th root by choosing the primitive $T$ suitably. Thus represent $a$ either as a constant, or by $AT+\overline A T^{-1}$. Take $z_j=a_j-x_j$ coefficient by coefficient. Call the indices with $a_j=0$ the background. We claim:

* In the nonconstant representation, $x,z$ may both be supported on $0,\pm1$.
* In the constant representation they may both be supported on $0,\pm j$ for at most one nonzero pair $\pm j$.

For $\nu\ge2$ the expansion is unique since $[K:K_0]=p$. Its coefficients have conjugate symmetry by reality. Orthogonality gives
$$
                       \mathcal M(x)=\sum_j\mathcal M(x_j).
$$
Indeed at a fixed embedding of $K_0$, the images of $T$ differ by all $p$-th roots of unity, so the cross terms sum to zero. The same formula holds for $z$. A nonzero pair of background positions $\pm j$ costs at least four in the combined sum since $z_j=-x_j$. Each index where $a_j\ne0$ costs at least one. The claim follows from (2).

For $\nu=1$ we have $p\ge17$. Now the only ambiguity in the expansion is an additive shift of every coefficient by the same constant, by degree $p-1$ and $1+T+\cdots+T^{p-1}=0$. The corresponding mean-square identity is
$$
                  (p-1)\mathcal M(x)
                 =\sum_{i<j}\mathcal M(x_i-x_j).                 \tag{3}
$$
For each embedding of $K_0$, average over all $p$-th roots except $1$, so each nontrivial cross-term multiplier has sum $-1$; expanding the right side gives (3).

Partition the background of size $t$ into classes of equal $x_j$. Each pair in different classes costs at least two on the combined right sides of (3), and each pair between the background and its complement costs at least one since the coefficient sums differ. If every class has size at most $t-r$, with $r\le t/2$, there are at least $r(t-r)$ pairs between classes: the sum of squares of class sizes is maximized by concentrating the mass into $t-r,r$ (transfer entries to the largest class until full and combine the rest).

* For $t=p-2$, if the largest class misses at least two background indices, use $r=2$ to get cost at least $4(t-2)+2t=6p-20$.
* For $t=p-1$, if it misses at least three, $r=3$ gives at least $6(t-3)+t=7p-25$.

Both exceed $(p-1)61/12$ for $p\ge17$. Shift the largest class to zero in $x$, with the opposite shift in $z$. Each list now has at least $p-3$ zero coefficients. The list for either number and its conjugate reversal differ by a constant and have a common zero, hence are equal. Thus a single exceptional background index must be $0$; with $0$ already outside the background, two exceptions must be a pair $\pm j$. This proves the claim.

### Comparing products

We may compare coefficients in $xz=c-1$ on exponents $0,\pm1,\pm2$, replacing $T$ by $T^j$ for the second support case as needed. Indeed $j\ne0\bmod p$ gives another primitive root. The five indices are distinct modulo $p\ge5$. The trace $c$ is constant or has just one nonzero frequency pair, with root-of-unity coefficients. For $\nu\ge2$ coefficient comparison is unambiguous, absorbing powers of $T^p$ into coefficients if necessary. For $\nu=1$, $p\ge17$ ensures there is an unused index on both sides, removing the constant ambiguity.

If $a$ is constant but $x$ has a nonzero coefficient $U$ at $T$, write
$$
           x=x_0+UT+\overline U T^{-1},\qquad z=a-x .
$$
The product has nonzero coefficients $-U^2$ at $T^2$ and $U(a-2x_0)$ at $T$. The latter cannot vanish: $a$ is a unit after inverting the odd integer $h$. Indeed for every nontrivial $h$-th root $r$, $1-r$ divides $h$ by the sum of $1-r^k$ over $0\le k<h$, so $1+r=(1-r^2)/(1-r)$ is such a unit as well. Use $a=\alpha^{-1}(1+\alpha^2)$ with $\alpha$ of order $B>1$. But $2$ is not a unit in $\mathbb Z[\zeta,1/h]$, since $h^k/2$ is not a rational algebraic integer. Thus both frequency pairs occur, impossible.

If $a=AT+\overline A T^{-1}$, write
$$
     x=x_0+UT+\overline U T^{-1},\qquad
     z=-x_0+VT+\overline V T^{-1},\qquad U+V=A.
$$
If $UV=0$, one of $x,z$ is a nonzero constant. The other is not constant, so $c$ has a frequency pair and comparison of constant terms gives $-x_0^2=-1$. Thus $c=a$ or $c=-a$, both excluded. If $UV\ne0$, then $c$ has its frequency pair at $\pm2$. Its coefficient at $T$ vanishes, so $x_0(V-U)=0$. Since $A$ is a unit and $U,V$ are integral, $V=U$ is impossible. Hence $x_0=0$. We have $|UV|=1$ and, by the constant term,
$$
        U\overline V+\overline U V=-1,\qquad
        |U|^2+|V|^2=|A|^2+1=2.
$$
Thus $|U|=|V|=1$ and $U\overline V$ is a primitive cube root, again impossible.

It follows that $a,x,z$ all have constant representations, and so does $c=1+xz$. Both traces now come from $(h/p)$-th roots and the equation descends to $h/p$. Repeating this step leaves an order dividing
$$
                         N=5\cdot7\cdot11\cdot13=5005.
$$

### The split-prime check

Embed in $\mathbb Q(\xi)$ for $\xi$ a primitive $N$-th root. The traces are now $\xi^i+\xi^{-i},\xi^j+\xi^{-j}$. By a field automorphism normalize $j$ to a proper positive divisor of $N$: the units modulo $N$ act transitively on indices of each fixed gcd with $N$ by the Chinese remainder theorem. Negating the index for $a$ if necessary leaves $0\le i\le N/2$.

The discriminant $a^2+4-4c=(2x-a)^2$ must be a square under every reduction
$$
          \xi\longmapsto 317906^k\bmod 350351,\qquad \gcd(k,N)=1 .
$$
This follows from integrality, since $2x-a\in\mathbb Z[\xi]$. The modulus is prime and the base has exact order $N$. As usual reduction is defined because a residue of order $N$ is a root of $\Phi_N$: the factorization of $Z^N-1$ applies and no proper divisor order suffices. The verifier tests all $15\cdot2503=37545$ index pairs. Only the fifteen pairs $i=j$ survive. This contradiction to $a\ne c$ proves Lemma 1. For $a=c$, (1) factors as $(x-1)(x+1-c)$.

## 3. A common signed radius

Now suppose $N(X)=M_h$. By [2662][one], each added noncentral site is $x\zeta^j$ for some signed real $x$ on the one-point list. Here $x\ne0,\pm1$ (the value $-1$ would match no old chord), and the list of its squared distances to $R$ is
$$
                       1+x^2-x s_i,\qquad 0\le i\le m .          \tag{6}
$$
Each site must use **every** squared length of $X$ not already among the $m$ old labels $2-s_k$ ($1\le k\le m$).

Take two such signed radii $x,x'$. There are at least two common new labels, each giving
$$
 s_{i'}=\alpha s_i+\beta,\qquad
        \alpha=x/x',\qquad \beta=(x'^2-x^2)/x'.
$$
The two inputs are distinct, so $\alpha,\beta\in K$. For $h\ge7$ there are at least three common new labels. Every matching input $u=s_i$ satisfies
$$
                (\alpha u+\beta)^2-2
                     =\sigma(\alpha)(u^2-2)+\sigma(\beta).
$$
This polynomial equation must be an identity, whence $\beta=0$ by its linear term. Therefore $x'=\pm x$, and the negative sign is impossible by the trace property.

When $h=5$, if $x'\ne\pm x$ then $\beta=x'(1-\alpha^2)$ implies both $x,x'$ belong to $K$. They each satisfy (1) for some old label, so Lemma 1 makes them the two different numbers $s_1-1,s_2-1$. Both are negative and their absolute values differ by $\sqrt5>2$, by $s_1,s_2=(-1\pm\sqrt5)/2$. Their distance intervals to $R$ are disjoint by the triangle inequality, impossible. Again opposite signs at equal magnitude cannot match a label. Thus **all** the added noncentral sites lie in a single $xR$.

The center cannot be present. The squared length $1$ is not old, and in (6) it would require $x=s_i$. For $3\mid h$ this is impossible since $x$ is the negative of a trace. Otherwise $x\in K$ would imply $x=c-1$ by Lemma 1, hence $\sigma(x)=x^2+2x-2$, inconsistent with the trace formula $x^2-2$.

## 4. Distances between two additions

Take a distinct pair of added sites $x,x\zeta^j$. Write $u=s_j\ne2$. The squared distance $x^2(2-u)$ is either old or appears in (6). Accordingly, for a trace $v$ we have at least one of
$$
 \begin{array}{ll}
  \text{old:}& v=2-x^2(2-u),\\
  \text{from (6):}& v=xu+(1-x^2)/x .
 \end{array}                                                     \tag{7}
$$
The two alternatives need not be disjoint.

### Orders divisible by three

Here $x=-s_\ell$. Let $t=x^2-2=s_{2\ell}$; it has odd order at least five since $\ell\ne0,d$ in our range. In particular $t\ne0,-1$, and $y=\sigma(x)=-t$.

In the old case, apply $\sigma$ to $2-v=x^2(2-u)$ and divide the resulting $4-v^2=y^2(4-u^2)$ by $2-u\ne0$. We obtain
$$
               y^2(2+u)=x^2(2+v).
$$
With the first formula of (7) this gives $4(t+1)(t-u)=0$, so $u=t$.

In the second case $\sigma(v)=v^2-2$ and (7) imply
$$
                  v^2-2=y(u^2-2)+(1-y^2)/y .                   \tag{8}
$$
Substitute $y=-t$ and $x^2=t+2$. The difference of the two sides is $2(x^2-1)/(x^2t)$ times
$$
                  C(t,u)=1+t(t+2)(u^2-u-1).
$$
Thus $C(t,u)=0$. The exact order check in §5 forces $t$ to have order nine. Then $t^3-3t+1=0$ since cubing the root gives a primitive cube root. Consequently $C(t,t)=(t+1)(t^3-3t+1)=0$, so the only possibilities for $u$ are $t$ and $1-t$. The latter would imply
$$
               (1-t)^2-2=1-(t^2-2)
$$
by applying $\sigma$, impossible since $2(t-2)(t+1)\ne0$. Again $u=t$.

Conversely $u=t$ works: $(2+t)(2-t)=2-(t^2-2)$ is an old squared length. Thus the allowed step is exactly $j\equiv\pm2\ell$.

### Orders prime to three

Choose traces $a,c$ from a one-point match, so (1) holds with $c\ne2$. First we prove that $x\in K$. In the old case of (7) we have $x^2\in K$, and $a\ne0$ gives $x\in K$ directly from (1). In the other case suppose $x\notin K$. Substitute $x^2=ax+1-c$ into $x^2(1-u)+xv=1$ and compare coefficients of $1,x$:
$$
                     v=a(u-1),\qquad (1-c)(1-u)=1 .
$$
Applying $\sigma$ to the second relation gives $(3-c^2)(3-u^2)=1$. Substitute $c=1-1/(1-u)$ to get
$$
                     -2(u-2)^2(u^2+u-1)=0.
$$
Applying $\sigma$ to the first and substituting for $v$ gives $2(u-2)(u+2-a^2)=0$. Thus $u$ has order five (multiply $u^2+u-1=0$ by the square of its root of unity to get $\Phi_5$), and $u=a^2-2$ implies $a$ has order five too. The two different traces of order five sum to $-1$, so $a=-1-u=c$, the last equality by $(1-c)(1-u)=1$. This makes (1) split over $K$, a contradiction.

Lemma 1 now gives
$$
                     x=c-1,\qquad y=\sigma(x)=x^2+2x-2 .
$$
The order of $c$ is at least five and prime to six. In the old case the same identity $y^2(2+u)=x^2(2+v)$ as before, after substitution, gives $4(x-1)A(x,u)=0$ with
$$
             A(x,u)=(x^2+x-1)u+x^3+3x^2+2x-2 .
$$
The order check in §5 excludes this case. In the second case multiply the difference in (8) by $x^2y$. Substituting (7) gives $-2(x-1)B(x,u)=0$ with
$$
 \begin{aligned}
 B(x,u)={}&(x^4+2x^3-2x^2)u^2+(x^5+3x^4-2x^2)u\\
          &-2x^5-9x^4-6x^3+10x^2-1 .
 \end{aligned}
$$
By §5, $c$ has order five. Write $c=s_\ell$ with $\ell=h/5$ or $2h/5$. Then $x^2+3x+1=0$, so $B(x,u)=(u-1)(ux-x-1)$ by reduction. Since $u\ne1$,
$$
                u=1+1/x=-x-2=c^2-2=s_{2\ell}.
$$
This is sufficient: $x=c-1$ matches $a=c$ and has just one match by 2662. For this $u$, $xu+(1-x^2)/x=u$, giving a label in (6). This proves the second two-point row.

### No third addition

In either branch the same signed $x$ fixes $\ell$ uniquely within the specified range. Each pair of added sites differs in its rotation indices by $\pm2\ell$. This cannot happen for three sites: after one is placed at index zero, the other two must be $2\ell$ and $-2\ell$, forcing $6\ell\equiv0\bmod h$. Since $h$ is odd this requires order dividing three, excluded in both lists. Together with the center exclusion this proves the theorem subject to the following finite checks.

## 5. Exact trace-order checks for (7)

For $F=A,B,C$ use $T=x,x,t$ respectively as first variable. Put $Y=T^2+2T-2$ for $A,B$ and $Y=T^2-2$ for $C$. When the equation $F(T,u)=0$ is used above, the same $u$ must also solve
$$
                            F(Y,u^2-2)=0
$$
by $\sigma$. Let $f=F(T,U)$ and $g=F(Y,U^2-2)$ as polynomials in an indeterminate $U$, with degrees $d,e$ respectively. Form the square matrix of coefficient rows of
$$
          U^j f\quad(0\le j<e),\qquad
          U^j g\quad(0\le j<d)
$$
in ascending powers through $U^{d+e-1}$. Its determinant $R_F(T)$ must vanish: the column of powers of $u$, starting at $1$, is in the kernel. We use only this implication, including at specializations with vanishing leading coefficient.

By the rows, the degree in $T$ is bounded by $D_F=e\deg_T(f)+d\deg_T(g)$. These bounds and nonzero integer evaluations give:

| $F$ | $d,e$ | $D_F$ | $R_F(2)$ | eligible orders | excluded by reduction | left |
|---|---:|---:|---:|---:|---:|---|
| $A$ | $1,2$ | 12 | 26144 | 9 | 9 | none |
| $B$ | $2,4$ | 40 | $-2541881662879680$ | 29 | 28 | 5 |
| $C$ | $2,4$ | 16 | $-1073088$ | 19 | 18 | 9 |

Here $T$ is an order-$n$ trace minus $1$ for $A,B$, or an order-$n$ trace for $C$. Such $T$ has degree $\varphi(n)/2$ for $n\ge5$, since adjoining the underlying nonreal root of unity to its real trace field has degree two. Thus $\varphi(n)\le2D_F$. The eligible orders are all odd $n\ge5$ meeting this inequality, also prime to three for $A,B$. They satisfy $n\le(2D_F)^2$ since $\varphi(p^k)=p^{k-1}(p-1)\ge\sqrt{p^k}$ for odd prime powers, and $\varphi$ is multiplicative.

For each excluded $n$ the replay lists a triple $n:p:w$ with $p$ prime, $w$ of order $n$ modulo $p$, and
$$
                   R_F(w+w^{-1}-\epsilon)\not\equiv0\pmod p,
$$
where $\epsilon=1$ for $A,B$ and $0$ for $C$. A vanishing integer polynomial on the indicated characteristic-zero trace would reduce to zero by sending the generating root to $w$, using the same cyclotomic reduction as in §2. This is a contradiction. The verifier checks the full order ranges and a witness for every exclusion. The two orders left in the table were handled directly in §4.
