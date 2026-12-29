# A third infinite family and a tilted optimizer

Use the notation of the [lattice note](README.md). Suppose $N\ge 4$ and $d$ is the first of $1,2,3$ for which $N-d$ is not a hypotenuse. Then **exactly the $d^2$ translates of an axis-parallel square of side $N-d$** maximize the four-point error. Their overlap is $2Nd+2d^2$.

For $4\le N\le65$, [grid_cliques.py](grid_cliques.py) certifies the assertion. It bounds the optimum overlap from above using all axis squares, then keeps an edge whenever its length alone costs at most that upper bound. Every optimal quadruple is a clique in this graph. The checker enumerates all such cliques in lexicographic order and evaluates the exact capped overlap, checking precisely the optimizer sets. Of these 62 sizes the three cases account respectively for 37, 16 and 6. Of the other three sizes, $N=42$ has exactly two maximizers. One has vertices $(0,1),(1,41),(40,0),(41,40)$, and the other comes from reflecting the first across the vertical midline. Their overlap is 340 versus 350 for the corners.

For $N\ge66$ the main note covers $d=1,2$. Let $d=3$. As in the main note, the representations of $(N-3)^2$ and $2(N-3)^2$ are unique up to signs and order. Thus the candidate overlap is $6N+18$. Suppose a four-point set has overlap at most this number. The cap $N^4/16$ is greater, so the full count of each occupied length is at most $6N+18$.

Any two points have a coordinate gap greater than $(N-1)/2$, since otherwise their length costs at least $(N+1)^2/2>6N+18$. Splitting at $N/2$ on both axes gives one point per quadrant. Adjacent pairs in the same horizontal or vertical half have smaller gap $b\le (N-1)/2$ and larger gap $a>(N-1)/2$. Their counts are at least $2N(N-a)$ in the axial case and at least $2(N+1)(N-a)$ otherwise. Hence $a\ge N-3$. All four points are within two grid steps of their corners in both coordinates. Thus $b\le2$.

An axial edge with gap $N-2$ has an additional representation with positive legs $x>y$, giving total count at least
$$
4N+12(N-(N-2)/\sqrt 2)>6N+18.
$$
For gap $N-1$, again take positive legs $x>y$. If $x\le N-4$, then $4(N-x)(N-y)\ge16(N-(N-1)/\sqrt2)>4N+18$. Otherwise $x\ge N-3$ implies $y<2\sqrt N$ and $4(N-x)(N-y)>8(N-2\sqrt N)>4N+18$. Adding $2N$ excludes this gap as well.

A nonaxial adjacent pair must have $a=N-1$, since $8(N-2)>6N+18$. These pairs each occupy a bin costing at least $4(N-2)$. Two different adjacent lengths would cost at least $8(N-2)>6N+18$ together, so all adjacent lengths coincide. If nonaxial, the full spans in each direction force the four outer corners, a contradiction. Therefore every adjacent edge is axial of length $N-3$, giving the claimed squares.

The third case occurs infinitely often. Set $N=24\cdot 2^{12j}+3$ for $j\ge 0$. Dividing out powers of two reduces $N-3$ to 3, which is not a hypotenuse. Since $2^{12}\equiv1\pmod{65}$, $N-2$ is divisible by 5 and $N-1$ by 13. Scaled 3-4-5 and 5-12-13 triangles certify both.
