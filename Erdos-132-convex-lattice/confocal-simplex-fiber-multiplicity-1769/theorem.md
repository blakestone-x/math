# A confocal multiplicity bound for comparisons of simplices

For an ordered nondegenerate simplex $P=(p_0,\ldots,p_d)$ in $\mathbb R^d$, $d\ge2$, write
$$
\mathcal D_P(x)=(|x-p_0|^2,\ldots,|x-p_d|^2).
$$
An ordered shape is taken up to all Euclidean isometries, including reflection.

Given an opposing ordered shape, take any representative $Q=(q_0,\ldots,q_d)$. Equating the $d$ differences of entries of $\mathcal D_P(x)$ and $\mathcal D_Q(y)$ relative to entry zero uniquely specifies
$$
y=Lx+t
$$
with $L$ invertible. Indeed the linear parts of the difference maps have rows $-2(p_j-p_0)^T$ and $-2(q_j-q_0)^T$, respectively, both bases. Then
$$
F_{P,Q}(x)=|x-p_j|^2-|Lx+t-q_j|^2
\tag{1}
$$
is independent of $j$. It is also independent of the chosen representative of the opposing ordered shape, because changing that representative just postcomposes the affine map by the same isometry. The two records agree exactly when $y=Lx+t$ and $F_{P,Q}(x)=0$.

If the shapes differ, (1) has degree two. Its quadratic matrix is $I-L^TL$. If this vanished, $L$ would be orthogonal, and the difference equations give $p_j-p_0=L^T(q_j-q_0)$, contradicting noncongruence.

We work in the **original test coordinates** of the first placement. We identify a nonzero comparison polynomial up to nonzero real scalar, not up to an arbitrary affine change of variables.

## 1. Statement

Fix
$$
C(x)=x^TDx-2b^Tx+c,\qquad
H=\begin{pmatrix}D&-b\\-b^T&c\end{pmatrix},
$$
where $D$ is real symmetric, $D\ne0$, and $H$ is invertible. Define on the interval $M_\lambda:=I-\lambda D\succ0$ the quadrics
$$
C_\lambda(p)=C(p)+\lambda(Dp-b)^T M_\lambda^{-1}(Dp-b).
\tag{2}
$$

**Theorem.** For each nonzero real $\lambda$, there exists a noncongruent opposing ordered shape with $F_{P,Q}=\lambda C$ if and only if $M_\lambda\succ0$ and all the first anchors $p_j$ lie on $C_\lambda=0$. For each such $\lambda$ the opposing ordered shape is unique. Each fixed point $p$ belongs to **at most one** admissible quadric in (2), even allowing $\lambda=0$. The homogeneous matrix $H_\lambda$ of $C_\lambda$ satisfies
$$
\det H_\lambda=\det H/\det M_\lambda\ne0.
\tag{3}
$$

**Multiplicity corollary.** Take $m$ sites partitioned into parts and any collection of distinct ordered nondegenerate simplices, with all anchors of each simplex in one part. Suppose for every selected simplex, each degree-two quadric with invertible homogeneous matrix through its anchors contains at most $L_0$ sites of that part, where $L_0$ is an integer at least $d+1$. For every fixed $C$ as above, at most
$$
m\,(L_0-1)(L_0-2)\cdots(L_0-d)
\tag{4}
$$
pairs of a selected first placement and a noncongruent opposing ordered shape have comparison polynomial proportional to $C$.

The second entry in each pair in (4) is a **shape**, not a placement of that shape. In the plane the bound is $m(L_0-1)(L_0-2)$ for nonsingular comparison conics. Line pairs and point loci are not covered by this corollary.

## 2. Deriving the dual quadric

Suppose $F_{P,Q}=\lambda C$ with $\lambda\ne0$. Comparing the coefficients in (1) gives, for every index $j$,
$$
L^TL=M_\lambda,\qquad
L^T(q_j-t)=p_j-\lambda b,\qquad
|p_j|^2-|q_j-t|^2=\lambda c .
\tag{5}
$$
The first matrix is positive definite by invertibility. Substituting the second equation into the third gives
$$
|p_j|^2-(p_j-\lambda b)^T M_\lambda^{-1}(p_j-\lambda b)=\lambda c.
$$
Moving the right side to the left and dividing by $-\lambda$ yields $C_\lambda(p_j)=0$: explicitly (2) expands to
$$
p^TD M_\lambda^{-1}p-2b^TM_\lambda^{-1}p+c+\lambda b^TM_\lambda^{-1}b .
\tag{6}
$$
This uses $I+\lambda D M_\lambda^{-1}=M_\lambda^{-1}$, since $D$ commutes with $M_\lambda^{-1}$.

Conversely suppose the stated conditions on $\lambda$ and the anchors hold. Choose $L$ with $L^TL=M_\lambda$ and take
$$
t=0,\qquad q_j=L^{-T}(p_j-\lambda b).
$$
The $q_j$ are affinely independent and (5) holds, so (1) equals $\lambda C$ at every $x$ for every index. In particular the differences agree identically, hence this affine test map is the one specified in the definition. The opposing edge Gram matrix has entries
$$
(p_j-p_0)^TM_\lambda^{-1}(p_k-p_0)\qquad(1\le j,k\le d).
$$
It specifies the ordered shape uniquely, independent of the choice of $L$. It differs from the original Gram matrix because the edges are a basis and $M_\lambda\ne I$.

## 3. Nonsingularity and uniqueness of the parameter

Write $J=[I_d\ \ 0]$. Formula (2) gives
$$
H_\lambda=H+\lambda HJ^TM_\lambda^{-1}JH.
$$
After factoring out $H$ on the left, the remaining matrix is block upper triangular with diagonal blocks $I+\lambda M_\lambda^{-1}D=M_\lambda^{-1}$ and $1$. This proves (3). The quadratic part $D M_\lambda^{-1}$ is nonzero, including when $D$ is singular.

For fixed $p$ the admissible domain $I-\lambda D\succ0$ is an interval containing zero, since each eigenvalue of $D$ imposes a linear strict inequality. On it
$$
\frac{d}{d\lambda}C_\lambda(p)
=(Dp-b)^TM_\lambda^{-2}(Dp-b)
=\left|M_\lambda^{-1}(Dp-b)\right|^2 .
\tag{7}
$$
For example this follows by differentiating each eigenvalue factor $\lambda/(1-\lambda d_j)$. If $Dp\ne b$, the derivative is strictly positive throughout. Otherwise (2) is constant, and $C(p)$ cannot be zero: that would give $H(p,1)^T=0$. Hence there is never more than one admissible parameter at a fixed point. Positivity of $M_\lambda$ is essential to the interval argument; no uniqueness over all nonsingular complex matrices is invoked.

Now fix the first anchor of a possible placement in (4). It specifies at most one $\lambda$ by (7), and therefore just one possible nonsingular quadric for the other anchors. If any selected simplex at this first anchor contributes, its part has at most $L_0$ sites on that quadric by the hypothesis. There are at most the stated falling factorial many ordered choices for the other anchors, and §2 fixes the opposing shape. Summing proves (4).

## 4. Context and scope

The equal cross-distances of corresponding points on confocal quadrics are classical Ivory geometry. For context see [Hellmuth Stachel, §2, on bipartite frameworks](https://doi.org/10.1098/rsta.2012.0040) and [Ivan Izmestiev and Serge Tabachnikov, *Ivory's Theorem revisited*](https://arxiv.org/abs/1610.01384). In central coordinates with $b=0$ the eigenvalue change in (6) is $d_j\mapsto d_j/(1-\lambda d_j)$, the usual confocal shift of squared semiaxes. The matrix argument also includes parabolas and higher-dimensional singular $D$ without a central-coordinate assumption.

Here we use this geometry for the inverse question: with an actual comparison polynomial fixed, how many first placements and opposing shapes can produce it? The proof uses no continuous-flexibility assertion and does not infer equivalence of shapes from a finite sample of common records. It does not claim priority for the classical geometry, formal verification or external refereeing.

**Diagnostics.** Run `python3 -B verify.py` with assertions enabled. The checks concern exact finite examples; (1)–(7) are proved algebraically above.
