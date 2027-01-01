# Universal superlinear Tverberg depth and the sharp five-thirds order for bounded-spectrum configurations

Blake Stone — January 1, 2027

## Abstract

We give the universal lower bound \(m(n)\ge c n^{3/2}/(\log(2n))^2\) for the maximum guaranteed Tverberg-graph edge count in arbitrary Hilbert dimension. Together with the projective orthogonality counterexample, this confines the exponent between \(3/2\) and \(5/3\), up to logarithms. We also prove that the \(O(n^{5/3})\) near-equilateral counterexample to Polyanskii's quadratic Tverberg-graph density conjecture is of the correct order within a natural spectral class. If a centered \(n\)-point Hilbert-space configuration has Gram operator norm at most a fixed multiple of its mean squared radius, then its diametral-ball depth is at least \(c n^{5/3}\). A random fixed-size subset gives a candidate common center by a small multiple of its centroid. The upper bound on the Gram spectrum controls fluctuations of its scores, while a count of the nonacute pairs at the origin controls the total positive Gram mass. The projective orthogonality construction from the companion disproof has uniformly bounded normalized centered Gram operator norm, and therefore realizes the sharp \(\Theta(n^{5/3})\) order in this class. The proof of the unrestricted lower bound first treats radially bounded configurations and then extracts a well-spread subset by a dyadic distance graph, unless a large separation already gives quadratically many balls.

## 1. Statement

For \(n\ge2\) distinct points \(x_1,\ldots,x_n\) in a real Hilbert space, write
\[
D(X)=\max_{z}\#\{\{i,j\}:i<j,\ z\in B(x_ix_j)\}
\]
for their diametral-ball depth. As in the original Tverberg-graph definition, the balls are closed, and
\[
z\in B(x_ix_j)\iff \langle x_i-z,x_j-z\rangle\le0.
\tag{1}
\]
Translating and dilating a configuration preserves its depth. Translate by the arithmetic mean \(n^{-1}\sum_i x_i\), so \(\sum_i x_i=0\), and form its centered Gram matrix \(G=(\langle x_i,x_j\rangle)\). Its mean squared radius is \(v=\operatorname{tr}G/n>0\).

**Theorem 1.** For each fixed \(L\ge1\) there is \(c_L>0\) with the following property. If
\[
\|G\|_{\rm op}\le L\,\frac{\operatorname{tr}G}{n},
\tag{2}
\]
then
\[
\boxed{\quad D(X)\ge c_L n^{5/3}.\quad}
\tag{3}
\]
For configurations satisfying (2) with \(L=6\), the power \(5/3\) is optimal: there are such configurations of every cardinal \(n\ge2\) with \(D(X)\le20 n^{5/3}\), supplied by the companion projective orthogonality construction.

The historical context is A. Polyanskii, *No-dimensional Tverberg-type problems*, arXiv:2506.13451v1, Section 4.3, Open Problem 19, https://arxiv.org/pdf/2506.13451. Its quadratic growth conjecture for arbitrary \(n\)-point sets in Hilbert space was disproved in our companion paper, *Polyanskii's Tverberg-graph density conjecture is false: explicit nearly equilateral configurations with subquadratic depth*, January 1, 2027. The present theorem determines the exact order in a class which includes the counterexamples; we neither assert that (2) is automatic nor claim that \(n^{5/3}\) is the correct general extremal order of the historical problem.

## 2. Preliminary reductions and a bound on positive Gram mass

Dilate by \(v^{-1/2}\), so we may suppose
\[
\sum_i x_i=0,\quad \operatorname{tr}G=n,\quad \|G\|_{\rm op}\le L.
\tag{4}
\]
In particular \(G\mathbf1=0\), \(0\le G_{ii}\le L\), \(|G_{ij}|\le L\) and \(\sum_j G_{ij}^2=(G^2)_{ii}\le L^2\). Also \(\sum_{i,j}G_{ij}^2=\operatorname{tr}G^2\le L\operatorname{tr}G=Ln\), since \(G\) is PSD.

Set \(M=D(X)\). At the origin, precisely the off-diagonal pairs with nonpositive Gram entries meet (1). Thus at most \(2M\) ordered distinct pairs \((i,j)\) have \(G_{ij}\le0\). From \(G\mathbf1=0\) and the positivity of the diagonal,
\[
\sum_{\substack{i\ne j\\G_{ij}>0}} G_{ij}
\le \sum_{\substack{i\ne j\\G_{ij}<0}} |G_{ij}|
\le \sqrt{2M\sum_{i,j}G_{ij}^2}
\le \sqrt{2LMn}.
\tag{5}
\]
This estimate is crucial: it bounds all positive mass using the maximum number of nonacute pairs, without assuming that the pairwise inner products are comparable to each other.

Let
\[
H=\{i:\|x_i\|^2\ge1/2\}.
\]
Since \(\operatorname{tr}G=n\), while each diagonal entry is at most \(L\) and every entry outside \(H\) is less than \(1/2\), we have
\[
|H|\ge n/(2L)=\delta n,\qquad\delta=(2L)^{-1}.
\tag{6}
\]
We will only require the selected endpoint to belong to \(H\); a uniform lower norm bound on all points is unnecessary.

It suffices to handle sufficiently large \(n\) (depending on \(L\)), because every distinct-point configuration has depth at least \(n-1\) by taking a center at any vertex. Therefore finite exceptional \(n\) can be absorbed into \(c_L\). We may also assume
\[
M<\delta n^2/8,
\tag{7}
\]
since otherwise the desired lower bound is already stronger.

## 3. A random small centroid for pairs with small positive inner product

Fix a sufficiently small constant \(\lambda>0\) depending on \(L\); for example take \(\lambda=1/(10^5L)\). Fix another constant \(c_0>0\) depending on \(L\), to be chosen sufficiently small below. Let \(1\le t\le c_0 n\) be an integer and put \(u_t=\lambda/(128t)\). Consider the ordered pairs
\[
\mathcal Q_t=\{(i,j):\,i\in H,\ j\ne i,\ 0\le G_{ij}\le u_t\}.
\tag{8}
\]

We claim that for every \((i,j)\in\mathcal Q_t\), choosing a uniformly random \(t\)-element subset \(S\subset[n]\) and the common candidate center
\[
z=z(S)=\frac\lambda t\sum_{k\in S}x_k
\tag{9}
\]
has probability at least \(c\,t/n\) of both covering the diametral ball \(B(x_ix_j)\) and satisfying \(i\in S,j\notin S\), for a fixed positive absolute \(c\) once \(c_0,\lambda\) are chosen. We give the full uniform estimate.

The selection event has probability
\[
\mathbb P(i\in S,\ j\notin S)=\frac{t(n-t)}{n(n-1)}\ge\frac{t}{2n},
\tag{10}
\]
since \(t\le n/2\). Conditionally on this event, the remaining \(t-1\) indices form a uniform subset of size \(t-1\) of \(U=[n]\setminus\{i,j\}\), of size \(n-2\). Write \(s_p=\langle x_p,z\rangle\) for the score of index \(p\).

Using \(G\mathbf1=0\),
\[
\begin{split}
\mathbb E[s_i\mid i\in S,j\notin S]
&=\frac\lambda t\left(G_{ii}-\frac{t-1}{n-2}(G_{ii}+G_{ij})\right),\\
\mathbb E[s_j\mid i\in S,j\notin S]
&=\frac\lambda t\left(G_{ij}-\frac{t-1}{n-2}(G_{ij}+G_{jj})\right).
\end{split}
\tag{11}
\]
Here \(G_{ii}\ge1/2\), \(0\le G_{ij}\le u_t\le L\), and \(\frac{t-1}{n-2}\le2t/n\) for \(n\ge4\). Thus, for \(c_0\) sufficiently small, for instance \(c_0\le1/(256L)\), the means satisfy
\[
\mathbb E[s_i\mid\cdots]\ge\frac\lambda {4t},
\qquad
\mathbb E[s_j\mid\cdots]\ge-\frac{2\lambda L}n\ge-\frac\lambda {64t}.
\tag{12}
\]
In the second estimate the nonnegative term \((1-(t-1)/(n-2))G_{ij}\) may be dropped. These estimates hold also for \(t=1\), when no random indices remain beyond \(i\).

For a simple random sample without replacement of size \(s\) from \(N\) scalar or Hilbert vectors \(y_\ell\), the variance of its sum about its expectation is
\[
\frac{s(N-s)}{N-1}\frac1N\sum_{\ell=1}^N\|y_\ell-\bar y\|^2
\le \frac{s}{N}\sum_{\ell=1}^N\|y_\ell\|^2
\tag{13}
\]
when \(1\le s\le N\) and \(N\ge2\); for \(s=0\) it is zero. This follows by expanding the squared centered sum, the diagonal inclusion probability \(s/N\), and distinct ordered inclusion probability \(s(s-1)/(N(N-1))\). The same bound in our conditional sample applies coordinatewise or directly in the Hilbert norm.

For \(p=i,j\), apply (13) to the values \(G_{pk}\) for \(k\in U\). Using \(\sum_k G_{pk}^2\le L^2\),
\[
\operatorname{Var}(s_p\mid i\in S,j\notin S)
\le\frac{\lambda^2}{t^2}\frac{(t-1)L^2}{n-2}
\le \frac{2\lambda^2L^2}{tn}.
\tag{14}
\]
By (12)–(14) and Chebyshev,
\[
\begin{split}
\mathbb P(s_i<\lambda/(8t)\mid\cdots)&\le128L^2t/n,\\
\mathbb P(s_j<-\lambda/(32t)\mid\cdots)&\le8192L^2t/n.
\end{split}
\tag{15}
\]
For the second inequality the distance from its mean lower bound to the specified lower threshold is \(\lambda/(64t)\). For \(c_0\le1/(10^6 L^2)\), the sum of the two failure probabilities is at most \(0.009\).

We also control the length of (9). Its unscaled-sum conditional mean is
\[
x_i-\frac{t-1}{n-2}(x_i+x_j)
=\left(1-\frac{t-1}{n-2}\right)x_i-\frac{t-1}{n-2}x_j,
\]
whose norm is at most \(2\sqrt L\) (indeed \(\sqrt L\) would suffice). In (13) applied to vectors \(x_k\), its conditional variance in squared Hilbert norm is at most \((t-1)L\). Therefore
\[
\mathbb E[\|z\|^2\mid i\in S,j\notin S]
\le\frac{\lambda^2}{t^2}(4L+(t-1)L)\le \frac{5\lambda^2L}{t}.
\]
Markov's inequality shows
\[
\mathbb P(\|z\|^2>\lambda/(128t)\mid\cdots)\le640L\lambda
\le0.0064
\tag{16}
\]
for the specified choice of \(\lambda\).

By the union bound, with conditional probability at least \(1/2\) all the good events in (15)–(16) occur. On those events
\[
s_i+s_j\ge \frac{3\lambda}{32t},
\qquad
G_{ij}+\|z\|^2\le\frac{\lambda}{128t}+\frac{\lambda}{128t}
=\frac{\lambda}{64t}.
\]
Thus \(s_i+s_j\ge G_{ij}+\|z\|^2\), which is exactly (1). Combined with (10), this proves the claim with \(c=1/4\), uniformly over all pairs in (8). The constants above have generous margins; their numerical optimization is unnecessary.

## 4. Counting the favorable pairs and optimizing \(t\)

The ordered pairs with \(i\in H,j\ne i\) number at least \(\delta n(n-1)\). Excluding the negative pairs discards at most \(2M<\delta n^2/4\) by (7). For \(n\ge4\), at least \(\delta n^2/2\) ordered pairs remain. Pairs with \(G_{ij}>u_t\) are bounded, even without restricting \(i\), by (5) divided by \(u_t\):
\[
\#\{(i,j): i\ne j,\ G_{ij}>u_t\}
\le\frac{128t}{\lambda}\sqrt{2LMn}.
\]
In particular if
\[
t\le c_1\frac{n^{3/2}}{\sqrt M},
\qquad
c_1=\frac{\delta\lambda}{512\sqrt{2L}},
\tag{17}
\]
the last number is at most \(\delta n^2/4\). Hence under (17), (8) contains at least \(\delta n^2/4\) ordered pairs.

Take
\[
t=\left\lfloor\min\left\{c_0 n,\ c_1\frac{n^{3/2}}{\sqrt M}\right\}\right\rfloor,
\tag{18}
\]
where \(c_0\) satisfies the smallness conditions in Section 3. Since \(1\le M\le n(n-1)/2<n^2/2\), both terms inside the minimum tend to infinity uniformly as \(n\to\infty\); for all sufficiently large \(n\) the minimum is at least two and its floor is at least half that minimum. The sample size therefore exists and satisfies all preceding conditions.

For each \((i,j)\in\mathcal Q_t\), count the event just proved: \(i\in S,j\notin S\) and \(B(x_ix_j)\ni z(S)\). In any realization an unordered pair is counted at most once among these directed events, because the reversed orientation cannot also have its first endpoint selected and second unselected. Therefore expected total such events are at most \(M\). By the lower probability bound and (17),
\[
M\ge |\mathcal Q_t|\,\frac{t}{4n}
\ge \frac{\delta nt}{16}.
\tag{19}
\]
Use (18). If the first term is the smaller, then \(M\ge(\delta c_0/32)n^2\), which is stronger. In the other case,
\[
M\ge \frac{\delta c_1}{32}\frac{n^{5/2}}{\sqrt M},
\quad\text{hence}\quad
M^{3/2}\ge \frac{\delta c_1}{32}n^{5/2}.
\]
Taking the power \(2/3\) proves (3). The cases excluded by (7) and the finite small \(n\) satisfy the same conclusion after reducing \(c_L\). This completes Theorem 1's lower bound.

## 5. Matching counterexamples in the spectral class

The companion construction associates to projective points over \(\mathbb F_q^4\) a real positive definite Gram matrix
\[
G_q=I-\frac1{2q}\left(A-\frac{k_q}{N_q}J\right),
\]
where \(N_q=q^3+q^2+q+1\), \(k_q=q^2+q+1\), and the incidence matrix \(A\) of projective orthogonality satisfies \(A^2=q^2I+(q+1)J\), \(A\mathbf1=k_q\mathbf1\). It has spectral bounds
\(\frac12 I\preceq G_q\preceq\frac32 I\).
For any \(n\) take a power of two \(q\) with \(N_q\ge n\) minimally and restrict to an \(n\times n\) principal submatrix \(G_0\). It retains these two spectral bounds, is a Gram matrix of distinct vectors, and the companion theorem gives \(D(X)\le20n^{5/3}\) in the whole ambient Hilbert space.

Center those \(n\) vectors by subtracting their arithmetic mean. The centered Gram matrix is \(G=PG_0P\), with \(P=I-J/n\) the orthogonal projection onto \(\mathbf1^\perp\). Thus
\[
\|G\|_{\rm op}\le3/2,\qquad
\operatorname{tr}G=\operatorname{tr}(PG_0P)\ge \tfrac12\operatorname{tr}P=(n-1)/2\ge n/4.
\]
It follows that \(\|G\|_{\rm op}/(\operatorname{tr}G/n)\le6\), exactly (2) with \(L=6\). Centering does not change the diametral depth. Consequently the minimax depth in the centered bounded-spectrum class with any \(L\ge6\) is \(\Theta_L(n^{5/3})\), proving the matching assertion.

In a fixed real dimension \(d\), the ratio in (2) is at least \(n/d\) whenever \(\operatorname{tr}G>0\), because \(\operatorname{rank}G\le d\) and \(\operatorname{tr}G\le d\|G\|_{\rm op}\). Thus (2) is a genuine high-dimensional regularity condition, not a hidden finite-dimensional normalization. The class includes increasingly nearly equilateral point sets, but a small distortion from an exactly equilateral distance matrix alone need not control the centered operator norm, so no such implication is asserted.

## 6. A weaker radial hypothesis gives a three-halves lower bound

We now obtain a result sufficient to remove *all* spectral assumptions, by way of a geometric subset argument. The constants in this section are absolute.

**Theorem 2 (radial spread).** Let \(X=\{x_1,\ldots,x_N\}\) consist of \(N\ge2\) distinct Hilbert-space points, with arithmetic mean \(\bar x\) and mean squared radius \(v=N^{-1}\sum_i\|x_i-\bar x\|^2\). Suppose
\[
\max_i\|x_i-\bar x\|^2\le D v,\qquad D\ge1.
\tag{20}
\]
Then
\[
\boxed{\quad D(X)\ge c\,N^{3/2}/D^2\quad}
\tag{21}
\]
for one absolute constant \(c>0\), independent of the ambient dimension and of \(D\). In (20)–(21) the scalar \(D\) denotes a bound on radial spread, whereas \(D(X)\) is the ball depth.

*Proof.* Center and scale to \(\sum_i x_i=0\), \(\sum_i\|x_i\|^2=N\) and \(\|x_i\|^2\le D\). Set \(G_{ij}=\langle x_i,x_j\rangle\), \(M=D(X)\). The rows of \(G\) sum to zero, all entries have magnitude at most \(D\), and at most \(M\) unordered off-diagonal pairs have \(G_{ij}\le0\), by considering the origin. If \(D\ge N^{1/4}\), the bound \(M\ge N-1\) immediately gives (21). Likewise, if \(M\ge N^2/(32D)\), then (21) follows since \(\sqrt N D\ge1\). We may suppose otherwise and assume \(N\ge4\), absorbing the finitely many smaller values into the absolute constant.

Define
\[
H=\{i:G_{ii}\ge1/2\},\qquad
d_i^-=\#\{j\ne i:G_{ij}<0\}.
\]
Then \(|H|\ge N/(2D)\) as before. The sum of the degrees \(d_i^-\) is at most \(2M\). Call row \(i\) good if \(d_i^-\le16DM/N\). The number of bad rows is at most \(N/(8D)\) by Markov counting, so there are at least \(3N/(8D)\) good high-norm endpoints, and at least \(7N/8\) good potential partners. Excluding the diagonal, there are at least
\((3N/(8D))(7N/8-1)\ge3N^2/(16D)\)
ordered pairs from these two classes for \(N\ge4\). Excluding negative pairs costs at most \(2M<N^2/(16D)\), leaving at least \(N^2/(8D)\) pairs with nonnegative Gram entry.

For a good row, row-sum zero gives
\[
\sum_j G_{ij}^2\le D\sum_j|G_{ij}|
=2D\sum_{j:G_{ij}<0}|G_{ij}|
\le2D^2d_i^-\le32D^3 M/N.
\tag{22}
\]
Globally, the same row-sum identity gives the simpler positive mass bound
\[
\sum_{\substack{i\ne j\\G_{ij}>0}}G_{ij}
\le\sum_{\substack{i\ne j\\G_{ij}<0}}|G_{ij}|\le2DM.
\tag{23}
\]

Take \(\lambda=1/(10^5D)\) and a fixed numerical \(c_2=10^{-12}\). Let
\[
T=c_2N^2/(D^3 M).
\]
If \(T<2\), then \(M>c_2N^2/(2D^3)\ge (c_2/2)N^{3/2}/D^2\) since \(D<N^{1/4}<\sqrt N\), proving the theorem. Otherwise take \(t=\lfloor T\rfloor\ge T/2\). Since \(M\ge N-1\), we have \(t\le2c_2N/D^3\le N/(256D)\le N/2\). Put \(u_t=\lambda/(128t)\).

The number of ordered pairs having \(G_{ij}>u_t\) is at most
\(256 D M t/\lambda=256\cdot10^5 D^2 M t\)
by (23). The choice of \(t\le T\) bounds this by \(N^2/(16D)\), since \(256\cdot10^5 c_2<1/16\). We still have at least \(N^2/(16D)\) ordered pairs \((i,j)\) with \(i\) good and high-norm, \(j\ne i\) good, and \(0\le G_{ij}\le u_t\).

For such a pair take a uniformly random \(t\)-subset \(S\) of \([N]\) and \(z=(\lambda/t)\sum_{k\in S}x_k\). The event \(i\in S,j\notin S\) has probability at least \(t/(2N)\). Conditionally, the score means (11) with \(n\) replaced by \(N\) and the entry bound \(D\) instead of \(L\) give
\[
\mathbb E[s_i\mid\cdots]\ge\lambda/(4t),\qquad
\mathbb E[s_j\mid\cdots]\ge-\lambda/(64t).
\]
Indeed \(t/N\le1/(256D)\) as above. The sampling variance bound (13) and good row bound (22) give in place of (14),
\[
\operatorname{Var}(s_p\mid\cdots)\le\frac{64\lambda^2 D^3 M}{tN^2},
\qquad p=i,j.
\]
Consequently the same failures in (15), namely \(s_i<\lambda/(8t)\) or \(s_j<-\lambda/(32t)\), have total conditional probability at most
\[
(4096+262144)D^3 M t/N^2
\le266240c_2.
\]
The expected squared length of \(z\) is at most \(5\lambda^2 D/t\), with exactly the calculation following (15), relying only on the maximum individual squared norm bound \(D\) and centering, not on the spectral hypothesis of Theorem 1. Thus the third failure \(\|z\|^2>\lambda/(128t)\) has conditional probability at most \(640D\lambda\). With the chosen constants, the sum of all failures is less than \(1/2\). On the complementary event, the same deterministic inequality as in Section 3 proves \(B(x_ix_j)\ni z\).

Counting each ordered favorable pair with \(i\in S,j\notin S\) counts its unordered edge at most once. Summing its probability of success at least \(t/(4N)\) gives
\[
M\ge\frac{N^2}{16D}\frac{t}{4N}
\ge\frac{c_2 N^3}{128 D^4 M}.
\]
Taking square roots proves (21). All cases previously set aside satisfy it with the same or a smaller absolute constant. \(\square\)

The distinction between Theorems 1 and 2 is useful: a bound on mean squared radius relative to the farthest-point radius is much weaker than the Gram operator norm constraint, and the radial theorem keeps its dependence on \(D\) explicit and polynomial.

## 7. Universal lower bound by distance-band extraction

**Theorem 3.** For every \(n\ge2\) and every set of \(n\) distinct points \(X\) in a real Hilbert space,
\[
\boxed{\quad D(X)\ge c \frac{n^{3/2}}{(\log(2n))^2}.\quad}
\tag{24}
\]
Thus the universal extremal function of Polyanskii's Open Problem 19 satisfies
\[
c\frac{n^{3/2}}{(\log(2n))^2}
\ \le\ m(n)\ \le\ 20n^{5/3}.
\tag{25}
\]
The upper bound is the companion projective Gram construction. In each fixed dimension the stronger classical centerpoint lower bound is quadratic, as discussed there; (24) holds with no dependence on dimension.

*Proof.* It suffices to take \(n\ge4\); finite cases can be covered by decreasing \(c\). Work in the affine span of the finitely many points, a Euclidean space of dimension at most \(n-1\). Let \(k=\lceil n/2\rceil\). Choose a closed ball \(B(c_*,r)\) of least radius containing at least \(k\) of the points of \(X\). Existence follows by minimizing the enclosing radius over the finitely many \(k\)-element subsets, and taking the center in their finite-dimensional affine span. Because \(k\ge2\) and the points are distinct, \(r>0\). No ball of radius \(r/2\) contains \(k\) of the original points.

First suppose at least \(n/4\) of the original points lie outside \(B(c_*,32nr)\). Put \(y'=y-c_*\) for these far points and \(x'=x-c_*\) for the inner ball points, so \(\|y'\|>32nr\), \(\|x'\|\le r\). A fixed positive fraction of the far points admit the same direction \(u\) with
\[
\|u\|=1,\qquad \langle u,y'\rangle\ge \|y'\|/(2\sqrt n).
\tag{26}
\]
Indeed choose \(u\) uniformly from the unit sphere in the linear span of all \(x-c_*\), of dimension \(p\le n\), \(p\ge1\). For each fixed unit direction \(v\) the second and fourth moments of \(\langle u,v\rangle\) are \(1/p\) and \(3/[p(p+2)]\le3/p^2\), respectively. These follow by rotation invariance of the sphere (or expansion of \((\sum u_\ell^2)^2=1\) and the rotation of the first two coordinate axes; the case \(p=1\) is immediate). Paley–Zygmund on the square gives
\[
\mathbb P\big(|\langle u,v\rangle|\ge 1/(2\sqrt p)\big)
\ge (1-1/4)^2/3=3/16.
\]
By symmetry the one-sided probability is at least \(3/32\), and the threshold \(1/(2\sqrt n)\) is at most \(1/(2\sqrt p)\). Averaging the count of good directions proves (26) for at least \(3n/128\) far points.

Set \(s=4\sqrt n\,r\) and \(z=c_*+s u\). Every pair of an inner ball point \(x\) and one of the good far points \(y\) has
\[
\begin{split}
\langle x-z,y-z\rangle
&=\langle x',y'\rangle-s\langle u,y'\rangle-s\langle u,x'\rangle+s^2\\
&\le r\|y'\|-2r\|y'\|+sr+s^2\\
&=-r\|y'\|+(4\sqrt n+16n)r^2<0 .
\end{split}
\]
The last inequality uses \(\|y'\|>32nr\) and \(32n>16n+4\sqrt n\) for \(n\ge1\). All cross pairs between the at least \(n/2\) inner points and the good far points then satisfy (1). These sets are disjoint, so there are at least \(3n^2/256\) such diametral balls. This is stronger than (24).

Otherwise the set \(X_0=X\cap B(c_*,32nr)\) contains at least \(3n/4\) points. For each point \(x\in X_0\) at most \(k-1\le n/2\) original points lie within the ball \(B(x,r/2)\) by the minimality of \(r\). Thus at least \(n/4\) of the points of \(X_0\) lie at distance greater than \(r/2\) from \(x\), and all pairwise distances in \(X_0\) are at most \(64nr\). Counting ordered pairs and dividing by two, at least \(3n^2/32\) unordered pairs of \(X_0\) have distance in \((r/2,64nr]\). Cover this interval by dyadic bands \([R,2R)\) (including an extra band to cover the largest endpoint if needed). There are at most \(C\log(2n)\) such bands, since the ratio of endpoints is \(128n\). Thus for some \(R>0\), the distance-band graph on \(X_0\), with edges for pairs of lengths in \([R,2R)\), has at least
\[
e\ge c_3 n^2/\log(2n)
\]
edges, with absolute \(c_3>0\).

Let \(\Delta=e/n\). Repeatedly remove every vertex whose degree in the remaining graph is less than \(\Delta\), until this is no longer possible. Not all vertices can be removed: each graph edge would have been counted exactly once upon removal of its first endpoint, so the total number removed would be less than \(n\Delta=e\), a contradiction. Hence there remains a nonempty subset \(Y\) of cardinal \(N\le n\), each of whose induced band-graph degrees is at least \(\Delta\). Necessarily \(N\ge\Delta+1\), and \(\Delta\ge c_3 n/\log(2n)\).

Write \(U=\operatorname{diam}(Y)>0\) (the remaining graph has positive minimum degree). We claim that for each \(z\in Y\) there are at least \(\Delta\) points in \(Y\) at distance at least \(U/8\) from \(z\). If \(U\le8R\), use its own \(\Delta\) band-neighbors, each at distance at least \(R\ge U/8\). If \(U>8R\), choose diameter endpoints \(a,b\in Y\). At least one, say \(a\), has distance at least \(U/2\) from \(z\); otherwise the triangle inequality would give \(\|a-b\|<U\). Every band-neighbor \(w\) of \(a\) lies within \(2R<U/4\) of \(a\), hence \(\|w-z\|\ge U/2-2R>U/4\). There are at least \(\Delta\) such neighbors. This proves the claim in every case.

Denote the arithmetic mean of \(Y\) by \(\bar y\). Its average squared radius satisfies the Hilbert identity
\[
v_Y=\frac1N\sum_{y\in Y}\|y-\bar y\|^2
=\frac1{2N^2}\sum_{y,w\in Y}\|y-w\|^2
\ge\frac{\Delta U^2}{128N}.
\tag{27}
\]
Also \(\|y-\bar y\|\le U\) for every \(y\) because \(\bar y\) is a convex combination of points of \(Y\). Thus \(Y\) satisfies the radial hypothesis (20) with \(D=128N/\Delta\). Theorem 2 now gives
\[
D(Y)\ge c \frac{N^{3/2}}{(128N/\Delta)^2}
=c'\frac{\Delta^2}{\sqrt N}
\ge c'\frac{\Delta^2}{\sqrt n}
\ge c'' \frac{n^{3/2}}{(\log(2n))^2}.
\]
For every center, the balls from pairs in \(Y\) are included among those from pairs in \(X\), so \(D(X)\ge D(Y)\). This completes the proof. \(\square\)

The argument makes no assumption that the original configuration is reasonably isotropic or has bounded radial spread. Its only geometric dichotomy is either a large cluster with many extremely far points (giving an immediate quadratic common-center count) or enough points at comparable pair distances to extract a radially controlled subset. Notably the radial bound is applied to a subset, and the best center in that subset may be anywhere in the original Hilbert space; monotonicity of diametral depth justifies its use.

## 8. Related work and scope

A. Polyanskii, *No-dimensional Tverberg-type problems*, arXiv:2506.13451v1, Section 4.3, Open Problem 19, formulates the general growth conjecture for Tverberg graphs. https://arxiv.org/pdf/2506.13451.

Blake Stone, *Polyanskii's Tverberg-graph density conjecture is false: explicit nearly equilateral configurations with subquadratic depth*, January 1, 2027, projective Gram construction. Immutable companion: https://github.com/blakestone-x/math/blob/f2df17ac1fbf0d1df99f1d80fad9254ebed665af/Geometry/Polyanskii-TverbergGraphs-QuadraticAsymptoticsCounterexample-ProjectiveSpectralGram-20270101/paper.md .

Bereg et al., and Barabanshchikova–Polyanskii's *Intersecting diametral balls induced by a geometric graph II*, Discrete Mathematics 347 (2024), 113694, DOI 10.1016/j.disc.2023.113694, are antecedents on common intersections for linear-sized graph families, including spanning trees. The argument here counts edges in a single common-center graph, not matchings in possibly different centers. Standard sampling-without-replacement variance and spectral estimates are elementary ingredients, and have been proved or stated exactly where used.

Our results give the sharp lower bound in the specified normalized bounded-spectrum class and the universal lower bound (24), improving the linear general guarantee. The universal extremal order in Polyanskii's original problem remains undetermined between the bounds (25).
