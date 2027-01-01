# Exact random subset-sum covering laws with a bounded four-torsion residual

Blake Stone — January 1, 2027

## Abstract

For fixed integers \(b,h\ge0\), let \(G_d=\mathbb F_2^d\times(\mathbb Z/4)^b\), and draw \(k=d+b+h\) independent uniform elements. The limiting probability that their subset sums (including the empty sum) cover the group equals
\[
 \prod_{j=h+1}^{\infty}(1-2^{-j})\,\mathcal Q_{b,h},
\]
where \(\mathcal Q_{b,h}\) is the probability that a uniformly random homogeneous multilinear quadratic map \(Q:\mathbb F_2^h\to\mathbb F_2^b\) remains surjective after addition of every linear map. Thus the residual factor is an exactly finite rational number. In particular, for \(b=1\) it is \(1-2^{-\binom h2}\). For fixed \(b\), the product tends to one as \(h\to\infty\), and the coverage threshold has bounded correction to \(\log_2|G_d|\), not the extra \(\log_2\log|G_d|\) term seen for fixed odd factors. The same law holds for uniform subsets without replacement.

## 1. Exact finite residual

A homogeneous multilinear quadratic map means
\[
 Q(y)=\sum_{1\le i<j\le h}q_{ij}y_i y_j,\qquad q_{ij}\in\mathbb F_2^b.
\]
Let \(\mathcal Q_{b,h}\) denote the fraction among the \(2^{b\binom h2}\) coefficient lists with
\[
 (Q+L)(\mathbb F_2^h)=\mathbb F_2^b
 \quad\text{for every linear } L:\mathbb F_2^h\to\mathbb F_2^b. \qquad \text{(1)}
\]
There is a finite enumeration of the \(2^{bh}\) possible \(L\) and the \(2^h\) inputs, so the factor is explicit. For \(b=0\) use \(\mathcal Q_{0,h}=1\). If \(b=1\), any nonzero quadratic term prevents the Boolean polynomial \(Q+L\) from being constant, for every \(L\), by uniqueness of the multilinear Boolean representation. If \(Q=0\), choosing \(L=0\) prevents surjectivity. Therefore
\[
 \mathcal Q_{1,h}=1-2^{-\binom h2}. \qquad \text{(2)}
\]
In particular the limit is zero at \(h=0,1\), and positive at \(h=2\). For \(b\ge1\) and \(h\le b\) it is also zero: if \(h<b\) cardinality precludes surjectivity; if \(h=b\), for any nonzero \(v\) choose a linear \(L\) with \(L(v)=Q(v)\). Then \(Q+L\) has a collision with input zero.

## 2. Random quotient and kernel coordinates

Write a sampled element as \((a_j,c_j)\), where \(a_j\in\mathbb F_2^d\) and \(c_j\in(\mathbb Z/4)^b\). Let \(A\) be the \((d+b)\times k\) binary matrix with columns \((a_j,\beta_j)\), \(\beta_j=c_j\bmod2\). Its entries are independent fair bits. If it is not surjective, subset sums cannot cover the group quotient modulo its doubling subgroup. If it is surjective, its kernel \(K\) has dimension \(h\), and its probability of being surjective is exactly
\[
 \prod_{i=0}^{d+b-1}(1-2^{i-k})
 =\prod_{j=h+1}^{d+b+h}(1-2^{-j}). \qquad \text{(3)}
\]
When \(k<d+b\) coverage is impossible.

Condition on surjectivity. By invariance of the uniform matrix under invertible binary column transformations, \(K\) is uniform among the \(h\)-dimensional subspaces of \(\mathbb F_2^k\). Choose a uniform ordered basis of \(K\), and write the resulting injection as
\[
 y\longmapsto (\ell_j\cdot y)_{j=1}^k,\quad \ell_j\in\mathbb F_2^h.
\]
The \(k\times h\) matrix of row types has the law of independent fair binary entries conditioned on rank \(h\). For fixed \(h\) this conditioning has probability tending to one. Consequently, for every \(\ell\in\mathbb F_2^h\), the number of positions of that type is at least \(k/2^{h+1}\), simultaneously with probability tending to one if \(h\ge1\). For \(h=0\) there is just the zero type and the conclusion is immediate.

Given \(K\), the ordered rows of \(A\) are a uniformly random ordered basis of \(K^\perp\). In particular its last \(b\) rows, the parity rows of \(c_j\), have the law of independent uniform vectors in \(K^\perp\) conditioned on their linear independence. This rank conditioning has probability tending to one since \(\dim K^\perp=d+b\) and \(b\) is fixed. The high digits of each \(c_j\) are still independent fair bits, although none of the argument will require their distribution.

## 3. Quadratic fiber formula

Fix any \(u\in\mathbb F_2^k\). Its quotient fiber consists of \(u+K\), with addition modulo two. In that fiber the first \(d\) coordinates and parity of each last coordinate are fixed. Put
\[
 z(u,y)=\sum_j c_j (u_j\mathbin{\oplus}(\ell_j\cdot y))\pmod4
 \ \in(\mathbb Z/4)^b .
\]
Here the Boolean bits are viewed as the integer 0 or 1. The identity
\[
 \ell_j\cdot y=\sum_i\ell_{ji}y_i-2\sum_{i<r}\ell_{ji}\ell_{jr}y_i y_r
 \pmod4
\]
is the expansion of a parity bit; all terms of degree at least three vanish modulo four. Also \(u_j\oplus v=u_j+(1-2u_j)v\). Since the parity rows annihilate \(K\), \(\sum_j c_j\ell_{ji}\) is even in each coordinate. Thus the even vector \(z(u,y)-z(u,0)\) has an exact half modulo two, given by
\[
 \frac{z(u,y)-z(u,0)}2
 = Q(y)+L_0(y)+\sum_j \beta_j u_j(\ell_j\cdot y)
 \quad\text{in }\mathbb F_2^b, \qquad \text{(4)}
\]
where
\[
 q_{ir}=\sum_j\beta_j\ell_{ji}\ell_{jr},
 \quad
 L_0(y)=\sum_i\left(\frac{\sum_j c_j\ell_{ji}}2\bmod2\right)y_i.
\]
The sign of the quadratic term disappears modulo two. The coefficient \(q_{ir}\) is independent of the choice of fiber. A fiber has all \(2^b\) required lifts if and only if the right side of (4) is surjective. We do not need the values \(z(u,0)\) to agree between representatives.

On the event that every row type \(\ell\) occurs, the vectors
\[
 (\ell_{ji}\ell_{jr})_{j=1}^k,\quad i<r,
\]
are linearly independent modulo \(K\). Indeed a binary combination equal to a member of \(K\) is a homogeneous multilinear quadratic polynomial agreeing with a homogeneous linear polynomial on every point of \(\mathbb F_2^h\), so uniqueness forces all coefficients to vanish. Hence the linear map from \(K^\perp\) to the list of quadratic coefficients is surjective, by the annihilator identity \((K^\perp)^\perp=K\). For independent uniform parity rows in \(K^\perp\) the resulting \(Q\) is exactly uniform. Conditioning the parity rows on independence changes its distribution by \(o(1)\).

We also need all linear perturbations in (4) to be attainable. First use independent uniform parity rows in the full ambient \(\mathbb F_2^k\), before conditioning them to belong to \(K^\perp\). For a fixed type \(\ell\) occurring \(r_\ell\) times and a fixed vector \(\beta\in\mathbb F_2^b\), the probability that no occurrence has joint parity column \(\beta\) is \((1-2^{-b})^{r_\ell}\) if \(b\ge1\). Conditioning all \(b\) rows to be in \(K^\perp\) costs the factor \(2^{hb}\); the further independence conditioning costs \(1+o(1)\). By a union bound, for fixed \(b,h\) every pair \((\ell,\beta)\) occurs simultaneously with probability tending to one. In particular the rank-one matrices \(\beta_j\ell_j^\top\) span all \(b\times h\) matrices: choose each standard basis pair. Thus as \(u\) ranges over the binary cube, the last term of (4) ranges over every linear map. This uses all possible input vectors, so no additional restriction from choosing a single representative per coset is needed. Every \(u\) defines some valid quotient fiber, and every such fiber is represented.

Combining (4) with this full span event proves the exact equivalence, on an event of conditional probability \(1-o(1)\), between full subset-sum coverage and (1). The conditional distribution of \(Q\) is uniform up to \(o(1)\), independently of whether the full span event occurs (a union bound suffices). Multiplying by (3) proves the abstract's limit. Drawing without replacement is conditioning the iid sample on distinctness, whose probability is at least \(1-k(k-1)/(2|G_d|)=1-o(1)\). This preserves the limit. The case \(b=0\) reduces exactly to (3).

## 4. Constant threshold and a quantitative estimate

Let \(B_\xi\) be the alternating matrix over \(\mathbb F_2\) of the quadratic character \(\xi\cdot Q\), for \(\xi\in\mathbb F_2^b\setminus\{0\}\). For any linear map \(L\), the normalized Walsh sum of that character after addition of \(\xi\cdot L\) has modulus either zero or \(2^{-\operatorname{rank}(B_\xi)/2}\). To verify, square its modulus, use the substitution \(y=x+t\), and average over \(x\). The inner average vanishes unless \(t\in\ker B_\xi\); on that kernel the remaining sign, by the polarization identity, is a binary linear character, whose sum is either zero or the kernel size. This gives the stated magnitude.

If each \(B_\xi\) has rank at least \(2b\), then for every \(L\) and target \(v\),
\[
 2^{-h}\#\{y:(Q+L)(y)=v\}
 \ \ge\ 2^{-b}\left(1-(2^b-1)2^{-b}\right)>0
\]
by finite Fourier inversion. Thus (1) follows. For each nonzero \(\xi\), the off-diagonal upper-triangular entries of \(B_\xi\) are independent fair bits. A rank less than \(2b\) forces every principal \(2b\times2b\) block to be singular. Disjoint consecutive blocks involve independent entries, and each has probability at least \(2^{-\binom{2b}2}\) of being the alternating matrix with \(b\) consecutive standard symplectic pairs (that single matrix is nonsingular). Hence for \(b\ge1\)
\[
 \mathcal Q_{b,h}\ge 1-(2^b-1)
 (1-2^{-\binom{2b}2})^{\lfloor h/(2b)\rfloor}. \qquad \text{(5)}
\]
For fixed \(b\), both this and the binary rank factor tend to one as \(h\to\infty\).

For any \(q\in(0,1)\), write \(f_{G_d}(q)\) for the least sample size at which coverage probability is at least \(q\). Cardinality alone gives \(f_{G_d}(q)\ge\log_2|G_d|=d+2b\). Choose a sufficiently large fixed \(h\ge b\) so that the limit in the abstract exceeds \(q\); the exact coverage event is monotone in sample size. This proves
\[
 f_{G_d}(q)=\log_2|G_d|+O_{b,q}(1).
\]
The entire limiting distribution at each fixed slack is sharper than this order estimate. For example, \(b=1,h=2\) gives a limiting coverage probability \(\frac12\prod_{j=3}^\infty(1-2^{-j})\), whereas \(h=3\) gives \(\frac78\prod_{j=4}^\infty(1-2^{-j})\). The first is below \(1/2\). The second is above \(1/2\), since the product is at least \(1-\sum_{j=4}^\infty2^{-j}=7/8\). Thus the eventual median threshold for \(G_d=\mathbb F_2^d\times\mathbb Z/4\) equals \(d+4=\log_2|G_d|+2\) exactly.

## 5. Scope and attribution

Erdős and Rényi, *Probabilistic methods in group theory*, J. Analyse Math. **14** (1965), 127–138, Theorem 2 (printed pp.132–136, actual primary https://www.renyi.hu/~p_erdos/1965-15.pdf directly checked) is the classical universal upper bound (with the \(\log_2\log N\) correction). Ma–Tang, *An Erdős problem on random subset sums in finite abelian groups*, arXiv:2602.05768v2, addressed the worst-group threshold; Koide, *Constant-Accuracy Thresholds for Random Subset Sums in Finite Abelian Groups*, Figshare v1, 15 October 2026, DOI 10.6084/m9.figshare.34528845.v1, already determined the worst-case threshold to bounded additive accuracy at every order. Neither worst-case conclusion is claimed here. The current Cinna Davis proof and supplement, https://itsdavis.com/solved-conjectures/results/ma-tang-random-subset-sums/bounded-remainder/ (actual full text checked January 1, 2027), develop random binary-kernel fibers for a fixed odd residual factor and use the invertibility of 2 in that factor. We credit the binary-kernel method as antecedent; the present residual is even, the exact fiber geometry is quadratic, and the limit is different. This theorem does not claim an exact law for growing \(b\) or higher cyclic \(2\)-power exponents, nor an exact whole-group worst-case threshold.

Stage-zero recent source searches for random subset-sum coverage and \(\mathbb Z/4\), four-torsion, quadratic binary kernels, Ma–Tang/Koide/Davis found the cited adjacent results and no exact formula. Raw WRS 14,045-record and AIRR 5,212-record scans for four-torsion/quadric kernel/subset-sum covering aliases found no exact theorem. The full own-repository tree at commit 933ef8aeba88f76c7c4055b459c7373aced41a4d (86,866 paths) found no matching work beyond the finite-mean antecedent. The mathematical argument was independently cold-reconstructed by a research peer and the coordinating reviewer.

The finite-mean companion is *Random subset sums in all finite abelian groups: exact Poisson phase and complete binary residual law*, immutable repository [paper](https://github.com/blakestone-x/math/blob/fa4e981a5a491601c422ff0ebac1f51fb87090e3/Combinatorics/MaTangKoide-ErdosHall-RandomSubsetSums-ExactPoissonPhaseAllFiniteAbelianGroups-CompleteBinaryResidualLaw-20270101/paper.md). The present theorem addresses the global covering event, not solely a fixed-target or empirical occupancy law.
