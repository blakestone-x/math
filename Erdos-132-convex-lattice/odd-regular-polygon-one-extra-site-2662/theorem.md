# Adding one point to an odd regular polygon: the sharp number of distances

**2662 · planar distances.** A noncentral point added to a regular odd $h$-gon forces at least $h-1$ distances in all, except that $h-2$ is attainable when $3\mid h$. We classify all minimizers. The minima are unchanged if the new point is forbidden to increase the diameter. The proof is analytic and algebraic; no finite search is a premise.

## 1. Statement

Let $h=2m+1\ge5$, $\zeta=\exp(2\pi i/h)$, $R=\{\zeta^k:0\le k<h\}$, and
$$
             s_i=\zeta^i+\zeta^{-i}=2\cos(2\pi i/h).
$$
Use arbitrary integer indices on the traces; $s_i=s_j$ exactly when $i\equiv\pm j\bmod h$. For a point $q\in\mathbb C\setminus(R\cup\{0\})$ let $N(q)$ count the distinct positive Euclidean distances determined by $R\cup\{q\}$, including those already present in $R$. The old squared lengths are $2-s_j$, $1\le j\le m$; the diameter of $R$ is $D=2\cos(\pi/(2h))$.

**Theorem.** Over these $q$ the minimum is
$$
             \min N(q)=
            \begin{cases}
              h-2 & (3\mid h),\\
              h-1 & (3\nmid h).
            \end{cases}
$$
The complete equality lists, up to rotation by a power of $\zeta$, are as follows. Use a **signed real** coordinate $q=x$ on the axis through the vertex $1$.

* If $h=3d$, the minimizers are precisely
  $$
                   x=-s_\ell,\qquad 1\le\ell\le m,\quad \ell\ne d.
  $$
* If $3\nmid h$, take every real root $x\notin\{0,1\}$ of
  $$
             x^2-s_i x+s_j-1=0,\qquad
                   0\le i\le m,\quad 1\le j\le m .
  $$
  The root list is a set, not a count with multiplicity.

Both minima remain valid when the diameter must stay $D$. In either list keep just $1-D\le x<1$, $x\ne0$. In the first list this means exactly
$$
                     d/2<\ell<d.
$$
In fact each minimum can be attained with every distance from the added point strictly less than $D$.

Our main issue is not the upper bound of two on the number of old labels that can recur on an axis. The decisive point is that **two** such coincidences already force a rotated equilateral triple of roots of unity. We give the argument in full; see [context and checks](sources.md). This is about one point, not a classification of general planar few-distance sets.

## 2. Axes and matches

If two distances from $q$ to vertices agree, $q$ is on the perpendicular bisector of a chord, a symmetry axis. Each such axis contains a vertex since $h$ is odd: for vertices $\zeta^i,\zeta^j$ solve $2k\equiv i+j\bmod h$. Otherwise the $h$ distances to the vertices are all distinct and $N(q)\ge h$.

On an axis rotate $q$ to the signed coordinate $x$ above. The $m+1$ different squared distances to the vertices are
$$
                  1+x^2-x s_i,\qquad 0\le i\le m .
$$
A **match** means a pair $(i,j)$ from the ranges in the theorem satisfying
$$
                       s_j=x s_i+1-x^2.                         \tag{1}
$$
Since $x\ne0$, different matches have different indices on each side. Thus $N(q)=h-\#\{\text{matches}\}$. If $x=-1$, no match exists: the negative of a trace cannot be a trace, since changing the sign of an $h$-th root takes it outside the $h$-th roots for odd $h$ and a trace determines the root up to inversion. We may henceforth assume $x\notin\{0,1,-1\}$.

Two matches imply $x\in\mathbb Q(\zeta)$ by subtraction. Use the automorphism $\sigma:\zeta\mapsto\zeta^2$ of this cyclotomic field, possible since $h$ is odd, and put
$$
                 H=x^2-1,\qquad y=\sigma(x).
$$
Then $\sigma(s_i)=s_i^2-2$. Applying $\sigma$ to (1) shows that every matching input $t=s_i$ satisfies
$$
      (x^2-y)t^2-2xH t+H^2+(y-1)(y+3)=0.                        \tag{2}
$$
The linear coefficient does not vanish. Hence there are at most two matches; if there are two, (2) is genuinely quadratic.

## 3. Rigidity of two matches

Take two matches with inputs $a,b$ and outputs $c,e$, respectively. Put
$$
                S=a+b,\qquad P=ab,\qquad v=x/S.
$$
The sum $S$ is nonzero by the sign argument above. In particular $v\ne0$. We prove $v=1$.

### One identity

The sum and product of the two roots in (2) give
$$
 \begin{aligned}
       x^2-y&=2vH, & y&=1+(1-2v)H,\\
       Q:=vP&=H(1-2v+2v^2)+2(1-2v).                             \tag{3}
 \end{aligned}
$$
Indeed $(x^2-y)P=H^2+(y-1)(y+3)$ and $H\ne0$. To apply $\sigma$ again write
$$
 \begin{aligned}
    X&=v^2\sigma(S)=1+H-2vQ-4v^2,\\
    Y&=v^2\sigma(P)=(Q+2v)^2-2(1+H).
 \end{aligned}
$$
Here $\sigma(S)=S^2-2P-4$, $\sigma(P)=(P+2)^2-2S^2$, and $v^2S^2=x^2$. Since $X\ne0$, we have $\sigma(v)=v^2y/X$. Apply $\sigma$ to the second line of (3) and clear $X^2$:
$$
        yXY-(y^2-1)(X^2-2v^2yX+2v^4y^2)-2X(X-2v^2y)=0.          \tag{4}
$$
Substituting the displayed polynomials in $H,v$ and collecting terms, the left-hand side of (4) is
$$
                     -2Hv(v-1)^2 C(H,v),
$$
where
$$
 \begin{aligned}
 C(H,v)={}&-v(1-2v)(4v^2-2v+1)H^3\\
          &+2(4v^4-16v^3+10v^2-4v+1)H^2\\
          &+(-20v^3+36v^2-17v+6)H\\
          &+2(2v-1)(3v-2).
 \end{aligned}                                                  \tag{5}
$$
This identity can also be checked by exact integer grid evaluation in `verify.py`.

### Why the residual factor is impossible

Work in the ring $A=\mathbb Z[\zeta,1/h]$. It is stable under $\sigma$ and its inverse. The element $2$ is not a unit: otherwise some $h^k/2$ would be a rational algebraic integer, impossible for odd $h$.

For each nontrivial $h$-th root $z$, $1-z$ is a unit of $A$ because $\sum_{k=0}^{h-1}(1-z^k)=h$. Also $1+z$ is a unit, by using $1-z^2$ and oddness. Thus for different traces $s_i,s_j$ both $s_i-s_j$ and $s_i+s_j$ are units, using
$$
             s_i\pm s_j=(\zeta^i\pm\zeta^j)(1\pm\zeta^{-i-j}).
$$
In particular $x=(c-e)/(a-b)$ and $v=x/(a+b)$ are units.

Suppose $C(H,v)=0$. Reducing (5) modulo $2A$ gives
$$
                 0\equiv vH(H+1)^2 .
$$
Since $H+1=x^2$ and $v$ are units, $H\in2A$. By (3), $y\equiv1\bmod 2A$. Apply $\sigma^{-1}$ to obtain $x\equiv1\bmod 2A$, whence $H=(x-1)(x+1)\in4A$. But then (5) gives
$$
                 0\equiv 2v\pmod{4A},
$$
which would make $2$ a unit, by cancellation in the domain $A$ and invertibility of $v$. This contradiction proves $v=1$.

### The equilateral triple

We now have $x=S$ and $P=x^2-3$ by (3), so $a^2+ab+b^2=3$. Write $a=s_i,b=s_k$. The addition formulas give
$$
          0=a^2+ab+b^2-3=(1+s_{i+k})(1+s_{i-k}).
$$
A trace equals $-1$ only for a primitive cube root. Consequently $h=3d$, and, allowing a sign change of either index, $a,b$ are traces of two members of one equilateral triple
$$
               \zeta^\ell,\quad\zeta^{\ell+d},\quad
                        \zeta^{\ell-d}.
$$
The three traces sum to zero. Taking $\ell$ for the remaining member, $x=a+b=-s_\ell$, and we may choose $0\le\ell\le m$. If $\ell=0$ then $a=b=-1$, which is excluded. If $\ell=d$ then $x=1$, also excluded.

Conversely, when $h=3d$ take $1\le\ell\le m$, $\ell\ne d$, and $x=-s_\ell$. This is nonzero because $4\nmid h$, and it is neither $1$ nor $-1$ (trace $-1$ would require $\ell=d$ and trace $1$ requires order six). The other two members of the triple give distinct traces $a=s_{\ell+d}$ and $b=s_{\ell-d}$: equality would force $2d$ or $2\ell$ to vanish modulo $h$. Neither index vanishes modulo $h$. We have $x=a+b$, and $a^2+ab+b^2=3$ by the same product identity. Thus
$$
              1-x^2+xa=a^2-2=s_{2(\ell+d)}
$$
and likewise for $b$. These are old labels in the trace notation of (1): doubling preserves nonzero indices and distinctness up to sign. So there are exactly two matches.

## 4. Attainment and the diameter condition

The preceding argument classifies all double matches without any diameter assumption. For $x>0$ the farthest squared distance is $1+x^2+2x\cos(\pi/h)$, strictly increasing and equal to $D^2$ at $x=1$. For $x<0$ the farthest distance is $1-x$. This proves the stated diameter filter.

In the double-match case $|x|<1$ is necessary to pass the filter, giving $d/2<\ell<d$ by the range of the cosine. It is sufficient as well. In fact $\ell\ge(d+1)/2$, so
$$
             s_\ell\le 2\cos(\pi/3+\pi/h)
                       <\cos(\pi/h)<2\cos(\pi/(2h))-1.
$$
The last inequality follows from $\cos(2u)=2\cos^2 u-1$ at $u=\pi/(2h)$. Thus $x>1-D$, and all added distances are strictly less than $D$. The interval has an integer since $d\ge3$ is odd.

When $3\nmid h$, double matches are impossible. The real-root list in the theorem is exactly (1). It is nonempty even with the strict diameter restriction: take
$$
                         x=1-2\sin(\pi/h).
$$
Then $1-x$ is the first chord length, strictly less than $D$ for $h\ge5$, and $x\ne0$ since $h\ne6$. This proves attainment and completes the classification.
