# Unary inverse Kostka coefficients are #P-hard: a signed Jacobi--Trudi bin reduction

**Abstract.** We prove the counting-hardness conjecture in Igor Pak's survey *What is a combinatorial interpretation?*, §13.4(7). Computing an arbitrary inverse Kostka coefficient is #P-hard even when both partitions are given in unary. The reduction uses ordinary (not skew) Jacobi–Trudi determinants with a common active row offset, widely separated groups of column positions, and dummy rows which force predetermined column assignments. Every surviving determinant term encodes an ordered numerical three-dimensional matching and every term has the same sign. Thus there is no cancellation in the hard family. This also proves NP-hardness of testing nonvanishing (and coNP-hardness of testing vanishing), with a promise family on which the sign-normalized coefficient is an ordinary counting function. For unrestricted inputs the coefficient is in GapP and its zero test in C_=P; this paper does not establish the separate conjecture that the zero test is C_=P-complete.

## 1. Exact source and conventions

Igor Pak, *What is a combinatorial interpretation?*, in Open Problems in Algebraic Combinatorics, source manuscript dated December 20, 2022, author PDF https://math.ucla.edu/~pak/papers/Polemic4.pdf, §13.4(7), printed p.41, identifies the inverse Kostka coefficient with unary partition input as a counting problem and conjectures #P-hardness. It separately conjectures C_=P-completeness for the test that the coefficient is zero. The author's live research page https://math.ucla.edu/~pak/papers/research.htm (updates read December 31, 2026) lists numerous resolutions of §13.4 but not item (7). The recent unary #P-completeness results for ordinary Kostka numbers and Littlewood–Richardson coefficients, noted there, concern different functions.

Write \(s_\lambda,h_\mu,m_\nu\) for the Schur, complete homogeneous and monomial symmetric functions, and use the classical Kostka matrix
\[
s_\lambda=\sum_\nu K_{\lambda\nu}m_\nu,\qquad
h_\mu=\sum_\lambda K_{\lambda\mu}s_\lambda
\]
(the second equation follows from the Cauchy identity). Consequently, if
\[
s_\lambda=\sum_\mu k(\mu,\lambda)h_\mu ,
\]
then \(k(\mu,\lambda)=(K^{-1})_{\mu\lambda}\). The argument below is stated in terms of this explicit coefficient, so alternative transposed indexing conventions cause no ambiguity. Both partitions describe the same total integer \(N\), and unary input has length at least \(N\).

The classical Jacobi--Trudi identity is
\[
s_\lambda=\det(h_{\lambda_i-i+j})_{i,j=1}^n,\qquad
h_0=1,\quad h_r=0\;(r<0)
\tag{1}
\]
for \(n=\ell(\lambda)\). The products \(h_\mu=\prod_i h_{\mu_i}\), for positive partitions of \(N\), form a basis because the \(h_r\), \(r\ge1\), freely generate the symmetric-function ring as a polynomial ring over the integers. Hence (1) gives exactly
\[
k(\mu,\lambda)=
\sum_{\substack{\sigma\in S_n:\ b_i+\sigma(i)\ge0\\
\operatorname{sort}_+\{b_i+\sigma(i):1\le i\le n\}=\mu}}
\operatorname{sgn}(\sigma),
\qquad b_i=\lambda_i-i.
\tag{2}
\]
Here \(\operatorname{sort}_+\) deletes zeros and sorts decreasingly, with multiplicities. In particular if \(\mu\) has \(n\) positive parts, every contributing term must have all \(n\) factors of positive index, and the multiset of indices must be exactly that of \(\mu\).

## 2. Source problem and numerical preparation

Use the strongly #P-hard restricted Numerical 3-Dimensional Matching problem (N3DM) from Jeffrey Bosboom, Erik D. Demaine, Martin L. Demaine, Adam Hesterberg, Roderick Kimball and Justin Kopinsky, *Path Puzzles: Discrete Tomography with a Path Constraint is Hard*, author PDF https://martindemaine.org/papers/PathPuzzles_GC/paper.pdf, Theorem 2.4, printed p.8. Their theorem explicitly permits \(X\) to be a set (all its values distinct) while \(Y,Z\) are multisets, and proves the strong counting hardness by parsimonious reductions. Their solutions are collections of numerical triples using the given multiplicities; copies of the same value are indistinguishable, as made explicit in the definitions and their Section 3.1 reduction. The same source gives strong decision hardness. All values and the target are bounded by a polynomial in the number of items. This established theorem is the hardness antecedent.

An instance has \(m\) positive integers in each of \(X,Y,Z\) and a target \(t\), with \(X\) distinct. A solution partitions the integers, respecting multiplicities and classes, into \(m\) triples \((x,y,z)\) with \(x+y+z=t\). In polynomial time return zero if any input is at least \(t\), or the sum of all input integers is not \(mt\); both make a solution impossible. Empty or other trivial malformed instances can be handled separately. In the valid instances we henceforth have \(m\ge1\), each value strictly between \(0\) and \(t\), and total sum \(mt\).

Take \(L=4t+1\) and form the multiset of \(3m\) item lengths
\[
\mathcal A=\{9L+x:x\in X\}\uplus\{10L+y:y\in Y\}
\uplus\{12L+z:z\in Z\},
\qquad B=31L+t .
\tag{3}
\]
Their total is \(mB\). Each item \(a\) satisfies
\[
\frac B4<a<\frac B2,
\tag{4}
\]
since \(a\ge9L+1\), \(a<12L+t\), and \(t<L\). Three items sum to \(B\) if and only if they come one from each class and their original values sum to \(t\): the sum of the three original values lies in \((0,3t)\), so the identity
\[
L(\text{sum of class labels}-31)
=t-(\text{sum of original values})
\]
has right side strictly between \(-L\) and \(L\). Thus the class labels sum to 31. Of three labels chosen with repetition from \(\{9,10,12\}\), the only multiset of sum 31 is \(\{9,10,12\}\). The three item values in every resulting triple are distinct, and different triples in any complete partition are distinguishable by their distinct \(X\)-item. We retain the multiset convention for equal values in one class, exactly as in the source N3DM.

An **ordered bin allocation** is an assignment of these multiset items to \(m\) separately labeled bins, with an ordered list in each bin summing to \(B\), all items exhausted. By (4), each list then has exactly three items, one from each class. Every N3DM solution yields precisely
\[
m!\,6^m
\tag{5}
\]
ordered bin allocations: its distinct triples can be assigned to the \(m\) bins in \(m!\) ways and the three distinct entries in each bin can be ordered arbitrarily. Conversely every ordered bin allocation recovers a unique source solution after forgetting orders and bin labels. So (5) is an exact multiplicity factor, even if some values repeat within \(Y\) or \(Z\).

## 3. The two partitions

There are \(m\) disjoint intervals of integer column positions, each of size \(B+1\):
\[
I_j=\{1+(j-1)(2B+1),\ldots,B+1+(j-1)(2B+1)\},
\qquad 1\le j\le m.
\tag{6}
\]
Between consecutive intervals there are exactly \(B\) unused positions; hence any two positions belonging to distinct intervals differ by at least \(B+1\). Set
\[
n=m(B+1)+(m-1)B,\quad
r=m(B+1),\quad d=n-r,\quad C=n+B+1.
\]
Let \(p_1<\cdots<p_r\) be all the active positions, their union in (6), and let \(g_1<\cdots<g_d\) be the remaining gap positions in \([n]\). When \(d=0\) all formulas referring to gap rows are empty.

Define strictly decreasing positive row offsets \(b_1,\dots,b_n\) by
\[
b_i=C+B+2n+(d-i)(n+1)\quad(1\le i\le d),\qquad
b_{d+j}=C-p_j\quad(1\le j\le r).
\tag{7}
\]
Then set \(\lambda_i=b_i+i\). Because each successive \(b_i\) decreases by at least one, \(\lambda\) is a nonincreasing sequence of positive integers, an ordinary partition of length \(n\).

Construct a multiset of exactly \(n\) positive integers and sort it decreasingly to obtain a partition \(\mu\):
\[
\begin{split}
\text{dummy indices: }& b_i+g_i \quad(1\le i\le d);\\
\text{item indices: }& C+a\quad(a\in\mathcal A);\\
\text{reset indices: }&m\text{ copies of }C-B;\\
\text{fixed indices: }&r-4m\text{ copies of }C .
\end{split}
\tag{8}
\]
The last multiplicity is nonnegative; from (3), in particular \(B\ge3\). All indices are positive. There are \(d+3m+m+r-4m=n\) indices. The sum of the active indices equals \(rC\), because \(\sum_{a\in\mathcal A}a=mB\). The sum of all indices is therefore
\[
\sum_{i=1}^d(b_i+g_i)+rC
=\sum_{i=1}^n b_i+\sum_{j=1}^n j
=\sum_{i=1}^n\lambda_i .
\tag{9}
\]
The middle equality uses the partition of the columns into the \(p\)'s and \(g\)'s and the active formula \(b_{d+j}=C-p_j\). Hence \(\lambda\) and \(\mu\) are partitions of the same size as needed.

Every number in (6)--(8) has magnitude polynomial in \(m,t\), and the total number of boxes of each constructed partition is \(O(n^3)\) with \(n=O(mB)\), \(B=O(t)\). In particular the construction is polynomial on the strongly hard unary instances of N3DM, including the time needed to write both partitions fully in unary. This point is essential: the reduction does not establish merely binary-input hardness.

## 4. All contributing determinant terms

Consider any \(\sigma\) contributing to (2) for the constructed partitions. We first show that
\[
\sigma(i)=g_i\quad(1\le i\le d).
\tag{10}
\]
Indeed the range of possible indices for row \(i\) is the integer interval \([b_i+1,b_i+n]\). For distinct dummy rows these intervals are pairwise disjoint because their offsets differ by at least \(n+1\); the smallest dummy range lies strictly above the largest active range and above every active target index in (8). The unique member of the target multiset (8) in the interval for dummy row \(i\) is \(b_i+g_i\). Since every contributing permutation term uses a target index on every row, (10) follows. This also proves that the active rows must biject to the active columns and use exactly the remaining indices.

Relabel active row \(d+j\) by its position \(p_j\). For an active row-position \(p\) assigned to an active column \(p'\), the entry index is
\[
C-p+p'=C+(p'-p).
\]
By (8) the allowed shifts \(p'-p\), with global prescribed multiplicities, are precisely
\[
\{a:a\in\mathcal A\}\quad\text{(positive item shifts)},\quad
m\text{ copies of }-B,\quad r-4m\text{ copies of }0.
\tag{11}
\]
The absolute value of each allowed shift is at most \(B\). Thus a row-position can map only to a column-position in the same interval \(I_j\): two distinct intervals have separation at least \(B+1\). The induced bijection of active positions consequently decomposes into permutations of the \(m\) individual intervals.

Within an interval there is only one possible edge of shift \(-B\), namely its last position to its first position. The global multiset requires exactly \(m\) such shifts, so every interval contains that edge. All other nonzero shifts are positive. Any cycle of a permutation of an interval containing a nonzero shift must contain a negative shift, because shifts telescope to zero around the cycle. In this interval there is exactly one negative edge, so there is exactly one nontrivial cycle and it has the form
\[
\text{first}\ \longrightarrow\ \text{first}+a_1\
\longrightarrow\ \text{first}+a_1+a_2\
\longrightarrow\ \text{last}\
\longrightarrow\ \text{first}.
\tag{12}
\]
Here each of the forward shifts is a positive item and their sum is \(B\). There must be exactly three forward shifts by (4); all their partial sums lie strictly between the endpoints and are strictly increasing. The remaining vertices are fixed.

Thus (12) encodes precisely the three ordered items assigned to the labeled bin \(I_j\). Conversely any ordered bin allocation produces a unique active permutation by (12) and fixed points, with exactly the shifts (11), and extends uniquely to a permutation of all rows by (10). We have proved a bijection between contributing determinant terms and ordered bin allocations. The reasoning is about multisets of indices, not artificially labeled copies of equal indices; hence no extra factorials arise from repeated items.

## 5. Sign and exact algebraic reduction

Define the fixed row-to-column permutation \(\sigma_0\) by \(\sigma_0(i)=g_i\) for dummy rows and \(\sigma_0(d+j)=p_j\) for active rows. Every contributing \(\sigma\) can be written as \(\pi\circ\sigma_0\), where \(\pi\) fixes the gap positions and acts within each interval by the permutation just described. The only nontrivial cycle in each interval is a 4-cycle, of sign \(-1\). Therefore
\[
\operatorname{sgn}(\sigma)=\operatorname{sgn}(\sigma_0)(-1)^m
\tag{13}
\]
for every contributing term, independently of the allocation. The factor on the right is easily computed from the list \(\sigma_0\). Formula (2) and the bijections in Sections 2 and 4 now give the exact identity
\[
\boxed{\;
k(\mu,\lambda)
=\operatorname{sgn}(\sigma_0)(-1)^m
\,m!\,6^m\,\#\mathrm{N3DM}(X,Y,Z;t).\;}
\tag{14}
\]
In particular there is no cancellation in this family. The numerical factor is nonzero, has polynomial bit length in \(m\), and is computable in polynomial time.

An oracle for inverse Kostka entries on unary partitions therefore counts the strongly #P-hard source problem with a single oracle call and a polynomial-time exact sign and division postprocessing. This proves #P-hardness under polynomial-time metric reductions, and hence under polynomial-time Turing reductions, as conjectured in Pak §13.4(7). If an invalid trivially impossible source instance has been discarded, map it to any fixed zero coefficient when needed for a decision reduction (for example \([h_{(1,1,1)}]s_{(3)}=0\), as \(s_{(3)}=h_3\)). The reduction otherwise uses (14) without any promise on whether a solution exists.

For complexity-class context, (2) gives a GapP algorithm for every unary inverse Kostka entry: guess a uniquely encoded permutation, verify the multiset of indices in polynomial time, count even and odd choices separately and subtract. Consequently its zero test belongs to C_=P. For our restricted hard family the sign-normalized entry is the ordinary #P count of the permutations described above. Its nonvanishing test is equivalent to existence of a source N3DM matching, so general inverse Kostka nonvanishing is NP-hard, and vanishing is coNP-hard. We do not infer NP membership for general nonvanishing, because signed determinant terms can cancel. We also do not infer C_=P-hardness for the general vanishing test from counting hardness; that is a separate question in the source.

## 6. Related work and exact scope

* Classical Jacobi–Trudi and the dual complete-homogeneous/monomial bases are standard; the signed special rim-hook interpretation of inverse Kostka entries by Eğecioğlu and Remmel is another classical way to see their signed combinatorics. Neither formula is claimed here.
* Bosboom–Demaine–Demaine–Hesterberg–Kimball–Kopinsky, *Path Puzzles: Discrete Tomography with a Path Constraint is Hard*, Theorem 2.4 (direct author's PDF above), establishes the strong #P-hardness of the particular N3DM source used here and distinguishes repeated numerical values.
* Pak, *What is a combinatorial interpretation?*, §13.4(7), is the explicit conjecture answered. Recent substantial results on the ordinary Kostka and LR unary problems listed on the author's live page are not results about the inverse matrix.
* The current author page specifically lists many resolved items of §13.4 but not item (7). Independent source-specific historical and recent searches, including the current research registries, located the adjacent ordinary Kostka unary results but no matching inverse Kostka unary counting-hardness proof.

The mathematical advance is the signed Jacobi--Trudi determinant coefficient encoding (6)--(14), which proves the named unary inverse Kostka #P-hardness conjecture with an explicit one-call reduction, as well as the associated NP-hard nonzero test. It leaves the separately conjectured C_=P-hardness of unrestricted vanishing unresolved. No claim is made about positivity inequalities beyond this sign-controlled constructed family.
