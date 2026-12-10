# When the A134002 representation count is odd

Let $C(n)$ count ordered positive integer pairs $(a,b)$ with
$n(n+5)=a(a+5)+b(b+5)$, for $n\ge1$. The odd values of $C(n)$ occur exactly at
$$
15,\ 100,\ 595,\ 3480,\ 20295,\ 118300,\ 689515,\ 4018800,\ldots
$$
If $T_0=0$ and $T_1=15$, these indices are $T_k$ for $k\ge1$, where
$$
T_{k+2}=6T_{k+1}-T_k+10.
$$
This is a corollary of the representation problem behind [OEIS A134002](https://oeis.org/A134002), not a claim that the index sequence is new to the database.

## Proof

Swapping the two coordinates pairs off all off-diagonal representations. A diagonal representation $(a,a)$ is unique if it exists, since $a(a+5)$ is strictly increasing for positive $a$. Thus $C(n)$ is odd if and only if $n(n+5)=2a(a+5)$ for some $a\ge1$. This also agrees with the [exact divisor count](README.md): $\tau(n^2+(n+5)^2)-2$ is odd exactly when $n^2+(n+5)^2$ is a square.

Putting $x=2n+5$ and $y=2a+5$ gives $x^2-2y^2=-25$. Conversely, a solution with positive odd $x,y\ge7$ gives a positive diagonal pair. Every positive odd $x$ solving this equation with integer $y>0$ forces $y$ odd by reduction modulo $8$.

For $x\ge15$, define $(x',y')=(3x-4y,\,3y-2x)$ by multiplying $x+y\sqrt2$ by $3-2\sqrt2$. This preserves the equation and the two odd parities. Since $y=\sqrt{(x^2+25)/2}$, we have
- $y<3x/4$ because $x^2>200$, so $x'>0$;
- $y>x/\sqrt2>2x/3$, so $y'>0$ and $x'<x$.

Descent therefore reaches positive odd $x\le13$. For $x=1,3,5,7,9,11,13$, the respective candidate values of $y^2$ are $13,17,25,37,53,73,97$. The sole square gives $(x,y)=(5,5)$. The inverse transformation is multiplication by $3+2\sqrt2$. It preserves positivity and makes both coordinates larger, so the entire positive odd orbit is
$$
x_k+y_k\sqrt2=(5+5\sqrt2)(3+2\sqrt2)^k,\qquad k\ge0.
$$
The seed corresponds to $n=a=0$ and is excluded. The first nonseed solution gives $n=15$ and $a=10$. The multiplier has trace $6$ and norm $1$, so $x_{k+2}=6x_{k+1}-x_k$. Substituting $x_k=2T_k+5$ gives the stated recurrence. In particular the generating function is
$$
\sum_{k\ge1}T_k z^k=\frac{15z-5z^2}{(1-z)(1-6z+z^2)}.
$$

## Exact arithmetic cross-check

The following Python code compares the orbit with a direct square test for every positive index up to $100{,}000$. The finite check is supplementary; the descent proves completeness for all indices.

```python
from math import isqrt

limit = 100_000
orbit = []
x = y = 5
while (x - 5) // 2 < limit:
    x, y = 3*x + 4*y, 2*x + 3*y
    n = (x - 5) // 2
    if n > limit:
        break
    a = (y - 5) // 2
    assert n*(n + 5) == 2*a*(a + 5)
    orbit.append(n)

def square(m):
    return isqrt(m)**2 == m

assert orbit == [n for n in range(1, limit + 1)
                 if square(n*n + (n + 5)**2)]
print(orbit)
```
