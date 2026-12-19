# A smaller explicit construction for six marks with distinct sums

**Theorem.** Let \(D_6(h)\) be the least diameter of six integer marks whose unordered \(h\)-term sums, allowing repetitions, are all distinct. Then
\[
D_6(h)\le \frac{79}{625}h^4+O(h^3).
\]
In particular the asymptotic diameter constant satisfies \(C_6\le79/625=0.1264\), improving the [previous repository upper bound \(9/64\)](../six-mark-volume-gap-and-diameter-bounds-3975/theorem.md) by about 10.1%. The [known lower bound](../six-mark-explicit-diameter-gap-3983/theorem.md) still leaves a gap. This is a construction, neither a proof of optimality nor a requirement that an optimal shape be balanced. For historical context, [Kløve (1991), *Constructions of $B_h[g]$-sequences*](https://doi.org/10.4064/aa-58-1-65-78), studies this fixed-cardinality regime as the sum length grows.

## The balanced lattice witness

Put \(H(a,b)=\max(|a|,|b|,|a+b|)\), and \(N(x)=H(x_1,x_2)+H(x_3,x_4)\). The congruence
\[
x_1+24x_2+4x_3+17x_4=0\pmod {79}
\]
defines index 79. Enumerating the nonzero integer vectors of \(N<5\) up to sign gives 330 vectors, all with a nonzero congruence residue. This is exhaustive because \(N<5\) implies each coordinate is in \([-4,4]\). The scaled lattice \(1/5\) times the congruence lattice has minimum at least one for the balanced gauge and determinant \(79/625\). Its integer basis is the matrix
\[
A=\begin{pmatrix}0&1&2&4\\-4&2&-1&-4\\0&-1&-3&-1\\1&2&2&1\end{pmatrix},
\]
whose columns satisfy the congruence and whose determinant is 79.

## Primitive integer marks at every construction parameter

Use \(u=(0,0,1,1)\), \(y=(-1,-2,2,1)\), \(w=yA=(9,-5,-4,3)\), and \(M=mA+I\). Take the four interior rows \(M\), the upper endpoint row \(-uM+w\), and the lower endpoint row completing each column sum to zero. The interior mark row is \(p=b(u-wM^{-1})\), with \(b=\det M\); hence all relation columns have both ordinary and weighted coefficient sum zero. Explicitly,
\[
\begin{aligned}
b&=79m^4-51m^3+2m^2+1,\\
p_1&=79m^3-45m^2+23m-9,\\
p_2&=158m^3-116m^2+9m+5,\\
p_3&=79m^4-209m^3-30m^2+41m+5,\\
p_4&=79m^4-130m^3-82m^2+63m-2.
\end{aligned}
\]
For \(m\ge60\), each of \(p_1,p_2-p_1,p_3-p_2,p_4-p_3,b-p_4\) is positive: regroup the two highest terms in each gap, which dominates any lower negative term on this range (equivalently expand each polynomial at \(m=60\), obtaining nonnegative coefficients and a positive constant).

The completed column lattice is saturated. If its rank dropped mod a prime, some nonzero vector \(z\) over that field would satisfy \(Mz=0\) and \(wz=0\). A prime dividing \(m\) is impossible since \(M=I\) there. At every other prime \(Az=-z/m\), and \(w=yA\) implies \(yz=0\), so all four rows \(y,yA,yA^2,yA^3\) annihilate \(z\). Their determinant is \(-1\), a contradiction. The rational relation space has dimension four, so saturation gives the full integer relation lattice. Projection to the four interior coefficients identifies it with \(M\mathbb{Z}^4\), of index \(b\). The same projection is the kernel of \(p\cdot x\bmod b\), of index \(b/\gcd(p_1,p_2,p_3,p_4,b)\). Therefore the marks are primitive with no excluded residue classes of \(m\).

## The first collision occurs at exactly \(5m-11\)

The signed order of a relation is half the sum of its absolute coefficients. Equal sums of length \(h\) occur precisely when some nonzero relation has order at most \(h\): the positive and negative parts have equal length, and either can be padded with copies of the zero mark. For coefficient vector \(z\), write \(x=Az\). The leading signed relation is \(m(x_1,x_2,x_3,x_4,-x_3-x_4,-x_1-x_2)\), of order \(mN(x)\). The error rows are \(I\), \((9,-5,-5,2)\), and \((-10,4,4,-3)\), so the order differs by at most \(23\|z\|_\infty\).

The unit \(N\)-body is the convex hull of the twelve vertices of the two planar \(H\)-hexagons embedded in their respective coordinate planes. Evaluation of the rows of \(\operatorname{adj}A\) on those vertices gives maximum absolute value 40. Thus \(\|z\|_\infty\le (40/79)N(x)\). When \(N(x)\ge6\), the order is at least \(6(m-920/79)>5m-11\) for \(m\ge60\).

For \(N(x)=5\), there are fifteen pairs satisfying the congruence. In lexicographic order of \(x\) with first nonzero coordinate positive, their orders for \(m\ge60\) are \(5m\) plus
\[
2,\;-9,\;0,\;-5,\;1,\;-1,\;-11,\;1,\;-8,\;-5,\;-2,\;-3,\;0,\;3,\;-7.
\]
This check includes all \(N=5\) vectors by searching \([-5,5]^4\). A signed summand with nonzero leading coefficient has its last possible sign crossing at \(m=9\); summands with zero leading coefficient contribute a constant absolute value. The \(-11\) offset is attained at \(z=(-1,-1,1,0)\). The first collision is therefore exactly \(5m-11\). Choosing \(m=\max(60,\lfloor(h+11)/5\rfloor+1)\) proves the claimed all-large-\(h\) construction.

## Reproduction

Run [the standalone checker](check.cjs) with Node. It verifies the determinant, congruence, cyclic rows, adjugate bound, the degree-four identities by exact integer interpolation checks, and the exhaustive 330 exclusions and fifteen contact offsets. All intermediate integers in this bounded replay are within the exact range of JavaScript integer arithmetic. A separate cold audit reconstructed the exact contact check and algebraic saturation argument. The finite replay is not a search for the optimal lattice or optimal diameter.
