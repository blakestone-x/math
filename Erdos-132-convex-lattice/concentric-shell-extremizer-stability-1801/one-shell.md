# One occupied circle: exact minima with and without its center

Let $m\ge1$ distinct sites lie on a circle of radius $r>0$. Use either those sites alone ($n=m$) or those sites and the center ($n=m+1$). Write $D$ for the number of distinct positive distances and $K$ for the number occurring on at most $n$ unordered pairs. Below all minima are over choices of the $m$ sites; set $b=\lfloor m/2\rfloor$.

**No center.** Every distance is rare and the minimum of $D=K$ is $b$. If $m\ge3$ the minimum is attained exactly by a regular $m$-gon or, for even $m$, a regular $(m+1)$-gon with one vertex removed. This elementary circle case is included for comparison, not as a novelty claim. For the wider convex-polygon setting see [Altman (1963)](https://doi.org/10.1080/00029890.1963.11990057) and [Fishburn (1995)](https://www.sciencedirect.com/science/article/pii/092577219400020V), the latter giving the two equality types for even $m\ge8$.

**Center included.** The separate minima are
$$
\begin{aligned}
 \min D&=
 \begin{cases}
 1 & m=1,2,\\
 b & 6\mid m,\\
 b+1 & \text{otherwise},
 \end{cases}\\[4pt]
 \min K&=
 \begin{cases}
 1 & m=1,2,3,\\
 b-1 & 6\mid m,\\
 b & m\ge4,\ m\equiv4,5\pmod 6,\\
 b+1 & m\ge4,\ m\equiv1,2,3\pmod 6 .
 \end{cases}
\end{aligned}
$$
The assertion concerns the minima, not a classification of every centered minimizer.

## Proof

Let $d$ be the number of distinct positive chord lengths between shell sites and $A$ their angles modulo $2\pi$. Each chord graph has degree at most two, so $d\ge\lceil(m-1)/2\rceil=b$, and all positive chords have at most $m$ unordered realizations. A regular $m$-gon attains this lower bound for $m\ge3$; the cases $m=1,2$ follow directly.

Always $|A-A|\le2d+1$, allowing zero. If $m\ge3$ and $d=b$ then $|A-A|\le m+1<3m/2$. By the [elementary difference criterion, §1](theorem.md), $A-A$ is a subgroup of order $H$ between $m$ and $2b+1$, with $A$ in one coset. This gives precisely the two possibilities without the center. Each listed possibility has at most $b$ distances by the chord lengths of the full polygon.

Including the center adds $m$ pairs of length $r$. Let $c$ count unordered shell chords of length $r$. Then
$$
 D=d+\mathbf1_{c=0},\qquad K=D-\mathbf1_{c\ge2}.
 \tag{1}
$$
In fact $c=1$ gives exactly $n$ pairs of length $r$, still rare. A radius chord is equivalent to an angular difference of $\pm\pi/3$. Thus whenever $A-A$ is a group of order $H$, $c>0$ is equivalent to $6\mid H$.

For $m=1$ the unique distance is rare. For $m=2$ use a $\pi/3$ separation, giving three equal pairs. For $m=3$, three consecutive hexagon vertices have $d=2,c=2$ and yield $D=2,K=1$. No choice with $m=3$ gives $D=1$, since $d=1$ would be an equilateral triangle with no radius chord. In both small cases with $m=2,3$, the lower bound on $K$ follows also from (1): $D\ge2$ implies $K\ge1$, and for $D=1$ with $m=2$ the sole distance is rare.

Suppose $m\ge4$. If $D=b$, then $d=b,c>0$, requiring $6\mid H$ in the range $[m,2b+1]$. The only possible multiple of six there is $m$ itself. Conversely when $6\mid m$ the regular $m$-gon gives $d=b,c=m$ and hence $D=b,K=b-1$. These are minimal by (1). For other $m$ the regular polygon gives $D=b+1$ and this is now minimal.

If $m\equiv4,5\pmod6$, the last lower bound gives $K\ge b$. Take $H$ the next multiple of six, remove $H-m\le2$ vertices of the regular $H$-gon, and keep the center. Then $d\le H/2=b+1$ and $c\ge H-2(H-m)\ge2$: there were $H$ radius chords and each removal destroys at most two. Hence $K=b$.

Finally if $m\equiv1,2,3\pmod6$ and $m\ge4$, then $m\ge7$. If $K\le b$, necessarily $D=d=b+1$ and $c\ge2$. But $|A-A|\le2b+3\le m+3<3m/2$, so the subgroup criterion requires a multiple of six in $[m,2b+3]$. For residues $1,2,3$ the next multiples are respectively $m+5,m+4,m+3$, whereas $2b+3$ is respectively $m+2,m+3,m+2$. This is impossible. The centered regular $m$-gon gives $K=b+1$, completing the proof.
