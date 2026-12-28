# Exact Borel Schur pairs and double operator integrals

**Independent audit, 28 December 2026.** I find the proposed extension from a countable dense subset valid. One must allow independent approximations for the rows and columns, including on the diagonal. There is also a direct proof using the positive extension in `reverse.tex`. It yields a symmetric factorization with one joint sum-of-squares bound and gives the exact double operator integral norm without any loss.

## A strengthened statement

Let $F\subseteq\mathbb C$ be closed and $C$ the best operator Lipschitz constant of a scalar function $f$ on normal matrices of all sizes with spectra in $F$. If $C<\infty$, there are complex Borel scalar functions $a_j,b_j$ on $F$, $j\ge1$, satisfying
$$
\begin{aligned}
 f(z)-f(w)&=(z-w)\sum_j a_j(z)a_j(w)
            +(\bar z-\bar w)\sum_j b_j(z)b_j(w),\\
 \sup_{z\in F}\sum_j\big(|a_j(z)|^2+|b_j(z)|^2\big)&\le C.
\end{aligned}
$$
There is **no conjugation in either kernel sum**. Both kernels are symmetric, complex-valued and Borel. For a given $f$ the minimum possible sum-of-squares bound equals $C$. Equivalently $C$ is the minimum joint Schur norm of a representing pair, with the maximum norm on the two inputs. These conclusions hold as well for the supremum of the joint double operator integral norm over all pairs of spectral measures on $F$. The zero case uses zero factors. For real $f$ one may also take $b_j=\bar a_j$ after doubling the list and rescaling.

## Checking the proposed dense-set argument

Choose a countable dense $D\subseteq F$. On each finite subset the proof in `reverse.tex` gives symmetric coefficients $a,b$ with the identity and joint norm at most $C$. Use compactness on the coefficient disks of radius $C$ to impose all finite conditions at once on $D$. Any finite family of conditions is soluble on the union of its points. Each symbol separately has Schur norm at most $C$. Factor them in Hilbert spaces by the usual discrete Schur theorem. Only countably many vectors occur, so the spaces may be taken separable.

For $x\in F$ choose a Borel sequence $d_n(x)\in D$ with $|d_n(x)-x|<1/n$, constant at $x$ if $x\in D$. One may take the first eligible point in an enumeration outside $D$. A countable dense set need not contain a nearest point. At each $x$ take a **single common weak cluster point** of the four vector functions along this sequence. The product of their bounded weak balls is compact metrizable. Use nested finite Borel partitions with mesh tending to zero. At each refinement choose the first subcell of the current cell visited infinitely often. Infinite visitation is a countable intersection of countable unions of Borel conditions. The chosen cells determine a Borel limit of representative points, and an increasing subsequence of visiting indices witnesses weak convergence. If a cell is not closed, the limit need only be in its closure. In separable Hilbert spaces weak Borel coordinates give norm Borel maps, for example by expanding squared distances in a countable basis. The two inner products are jointly Borel by their countable coordinate expansions.

The identity and symmetry pass to the limit first with the second point in $D$ and the first point in $F$, then with both in $F$. This uses separate weak continuity of the scalar products and scalar continuity of $f$, the latter supplied by size-one testing. A simultaneous weak limit on both sides would be invalid. The same caution applies to the norm. Each finite rectangular test on $D$ inherits the joint bound on its square union by row and column isometries. For a finite row list in $F$ and a finite column list in $D$, take the finitely many row subsequences and pass to the limit entrywise. Each list of distinct rows is eventually distinct. Overlap between the row and column lists is harmless. Then approximate the columns independently using the result on $F\times D$. All finite rectangular norms are continuous in their entries. This proves the exact joint bound on $F\times F$, including its diagonal values, without any addition of the two separate symbol norms. Repeated labels are covered by block amplification, or directly by compression between the normalized block components of two test vectors.

## Direct joint Hilbert space proof

This alternative starts before the diagonal averaging in `reverse.tex`. It avoids even the discrete Schur factorization theorem. Let $Z$ have $n$ diagonal entries and put $l=2n$ for the embedding of $M_n\oplus M_n$ as diagonal blocks in $M_l$. After dividing by $C>0$, the manuscript constructs a unital completely positive map $\widetilde\Phi:M_{2l}\to M_{2n}$ whose upper-right corner on upper-right inputs extends the original complete contraction. The matrix
$$
G_{(p,i),(q,j)}=\widetilde\Phi(E_{pq})_{ij}
$$
is positive because $[E_{pq}]_{p,q=1}^{2l}$ is positive and complete positivity applies. Take vectors $\xi_{p,i}$ with this Gram matrix, using inner products linear in the second variable. Unitality gives $\sum_p\|\xi_{p,i}\|^2=1$ for every $i$.

For $1\le i\le n$ define
$$
\begin{array}{ll}
u_1(i)=\sqrt C\,\xi_{i,i},&u_2(i)=\sqrt C\,\xi_{n+i,i},\\
v_1(i)=\sqrt C\,\xi_{l+i,n+i},&v_2(i)=\sqrt C\,\xi_{l+n+i,n+i}.
\end{array}
$$
Then $\sum_{s=1}^2\|u_s(i)\|^2\le C$ and $\sum_{s=1}^2\|v_s(i)\|^2\le C$. The two unsymmetrized symbols are $\langle u_s(i),v_s(j)\rangle$. Indeed these are exactly the $(i,j)$ entries of the corner map on $(E_{ij},0)$ and $(0,E_{ij})$, with the scaling restored. Testing the original graph on $R=E_{ij}$ proves the desired difference identity for them. This argument also explains the individual entries retained by the diagonal average.

Take these finite Gram systems on increasing finite subsets of $D$. All Gram entries are bounded by $C$. A diagonal subsequence converges on every pair of vector labels, and the limiting Gram matrix is positive on every finite subset. Its Hilbert space realization is separable and retains the joint squared length bounds and the scalar identity. Apply the common Borel weak cluster construction just described. The joint length bounds pass by weak lower semicontinuity, and the identity passes by iterated limits. In this proof the joint bound is explicit throughout.

Choose orthonormal coordinates and put $U_s(x)=\overline{u_s(x)}$, $V_s(x)=v_s(x)$. Replace each pair by a single vector in the doubled coordinate space,
$$
c_s(x)=\tfrac12\big(U_s(x)+V_s(x),\ i(U_s(x)-V_s(x))\big).
$$
The bilinear coordinate sum $\sum_j c_{s,j}(x)c_{s,j}(y)$ is the average of the original symbol at $(x,y)$ and $(y,x)$. Symmetrization preserves the identity by swapping the two variables. Also $\|c_s(x)\|^2=(\|u_s(x)\|^2+\|v_s(x)\|^2)/2$. Thus the coordinates of $c_1,c_2$ give exactly the announced $a_j,b_j$. For real $f$, conjugating the identity exchanges the two conjugated kernels. Average with that identity using $a'=(a,\bar b)/\sqrt2$ and $b'=(b,\bar a)/\sqrt2$. Reorder the coordinates of $b'$ to make it the conjugate of $a'$.

## Double operator integrals and their joint norm

Let $P,Q$ be arbitrary spectral measures on $F$, possibly on distinct Hilbert spaces. For the symmetric factorization define
$$
\mathcal T_{P,Q}(X,Y)=
\sum_j a_j(P)X a_j(Q)+\sum_j b_j(P)Y b_j(Q).
$$
Here $a_j(P)$ denotes integration against $P$. The joint left row of the $a_j(P),b_j(P)$ and the joint right column of the $a_j(Q),b_j(Q)$ have operator norms at most $\sqrt C$ by the pointwise bound and the spectral theorem. Put a diagonal operator with entries $X$ on the first family and $Y$ on the second between them. This proves the joint norm bound $C\max(\|X\|,\|Y\|)$ in every amplification. The series converges strongly, also for the adjoints, by the square summability on each vector. These are normal maps of the operator inputs, as is seen from the row, diagonal and column representation. For Hilbert–Schmidt inputs they coincide with the spectral double operator integrals by dominated convergence for the product spectral measure on the Hilbert–Schmidt space. The scalar kernel series are uniformly bounded and converge pointwise. This proof needs no separability assumption on the operator spaces.

For bounded normal $A,B$ with these respective spectral measures and bounded $R$, one consequently has
$$
f(A)R-Rf(B)=\mathcal T_{P,Q}(AR-RB,A^*R-RB^*).
$$
First check this on Hilbert–Schmidt $R$ by the pointwise identity. Then extend by normality using bounded finite-rank compressions converging strongly. In particular take $R=I$ for ordinary perturbations. This proves the converse and forces every joint norm or joint square bound representing $f$ to be at least its best ordinary constant. Finite atomic measures are included, so the optimum is the same whether testing finite rectangles or arbitrary spectral measures. Individual spectral pairs can of course have smaller norms.

If using the original proposal with separate Hilbert factorizations, the exact joint DOI bound can be proved without the preceding Choi argument. Partition $F$ into countably many Borel cells on which each of the four vector functions has norm oscillation at most $\epsilon$, using separability. Choose one representative in each nonempty cell and evaluate all vectors there. The resulting pair of simple kernels has the same joint upper bound by the finite rectangular tests, first on finitely many cells by block compression and then on all cells by exhaustion on test vectors. Replacing a bounded vector map by a uniform $\epsilon$ approximation changes its row or column operator by at most $\epsilon$. Factoring the two differences therefore gives operator-map norm convergence to the desired joint DOI. A uniform scalar kernel approximation alone would not justify the latter conclusion.

## Sources and scope

* [Aleksandrov and Peller, *Operator Lipschitz functions*, arXiv:1611.01593v1](https://arxiv.org/pdf/1611.01593v1), §2.1, gives the finite restriction criterion for discrete Schur norms. Theorem 2.2.2 gives bounded Hilbert factorizations. Section 3.4 explicitly describes the gap for non-Fuglede sets and Theorem 3.4.1 gives the two-symbol **sufficient** condition. Theorem 3.5.5 gives the double operator integral formula under a representation hypothesis. The necessity and exact joint norm are the additional conclusions being checked here.
* [Aleksandrov and Peller, *Haagerup tensor products and Schur multipliers*, arXiv:2410.22523v1](https://arxiv.org/pdf/2410.22523v1), Theorem 3.1, again gives the discrete factorization. Theorems 4.2 and 7.1 give single-kernel isometries for measures and for spectral measures on separable Hilbert spaces. Those results alone do not settle the simultaneous two-input constant. In particular one should not infer pointwise identities for all points of $F$ merely from identities almost everywhere for one fixed pair of measures.
* [Aleksandrov and Peller, arXiv:2603.21351v1](https://arxiv.org/pdf/2603.21351v1), §4, uses Borel multiplier hypotheses on weighted divided differences for relative perturbations. The hypotheses and conclusion differ from the necessity assertion for ordinary perturbations here.
* The positive-extension step is the finite corner proof of the completely bounded extension theorem, cited as V. Paulsen, [*Completely Bounded Maps and Operator Algebras*, Theorem 8.2](https://doi.org/10.1017/CBO9780511546631.009). Theorems 13–14 in [Johnston, Kribs and Paulsen, arXiv:0711.3636v1](https://arxiv.org/pdf/0711.3636v1) give the operator-system argument. In an approach without the explicit Choi matrix, one may instead use the representation result in their Theorem 16, or [Knese, arXiv:2502.01999v2, Theorem 2.3](https://arxiv.org/pdf/2502.01999v2).

This audit checks the proof against those sources and the prior reverse-inclusion literature review. I did not find a prior exact two-symbol characterization there. That limited check is not proof of historical priority.
