# Submodular minimum bisection is not fixed-parameter tractable in the value-oracle model, even for rationally representable matroid connectivity functions

## Abstract

Oum and Sokołowski (ESA 2026, Section 7) ask whether minimum bisection parameterized by cut value is fixed-parameter tractable for all connectivity functions. We give a negative answer in their value-oracle model. For every integer threshold \(b\ge1\) and sufficiently large \(N\), on \(n=2N-2b-2\) elements there is a family of integer-valued symmetric submodular functions, all connectivity functions of rationally representable matroids of rank \(b+2\), requiring at least \(\binom{N}{b+1}\) deterministic oracle queries to decide if a bisection of value at most \(b\) exists. Every randomized algorithm correct with probability \(2/3\) on each input requires at least one third as many expected queries even on a fixed NO instance. The proof uses a single hidden dependent set in a uniform matroid, and a rank-one parallel class to convert a cardinality constraint to an actual bisection. The same oracle obstruction holds for the exact-value decision and for constructing an exact description of the level set of small cuts. In particular, the result is unconditional and does not rely on ETH or any computational complexity conjecture.

## 1. Source question and oracle model

[OS] Sang-il Oum and Marek Sokołowski, *Polynomial-size encoding of all cuts of small value in integer-valued symmetric submodular functions*, ESA 2026, LIPIcs 388, Art. 32, doi:10.4230/LIPIcs.ESA.2026.32, https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.32/LIPIcs.ESA.2026.32.html ; arXiv:2603.10710.

The actual published text, Section 1, defines a connectivity function as an integer-valued submodular symmetric set function with value zero on the empty set. Corollary 2 gives a value-oracle algorithm with running time \(O(n^{2b+7}\gamma+n^{2b+8}+n^{4b+2})\) to find a set at value \(b\) satisfying a cardinality constraint, where \(\gamma\) is the time for one oracle evaluation. Section 7 explains the consequence for minimum bisection with value at most \(b\), and its final question explicitly asks if submodular minimum bisection is fixed-parameter tractable for all connectivity functions. We answer in the negative in this oracle model. The conclusion does not concern algorithms given explicit graph, matrix or matroid representations as additional input; for example, it does not contradict the known FPT algorithm for ordinary graph minimum bisection cited by [OS].

[S] Zoya Svitkina and Lisa Fleischer, *Submodular approximation: sampling-based algorithms and lower bounds*, SIAM Journal on Computing 40 (2011), 1715–1737, arXiv:0805.1071, doi:10.1137/100783352. This earlier work studies query lower bounds for approximation of cardinality-constrained submodular minimization and balanced cuts. We do not claim first oracle hardness for submodular balancing. The specific obstruction here is an exact lower exponent growing linearly in the *small value threshold* and the use of matroid connectivity functions. The proof is elementary and independent of approximation-hardness results.

The input consists of a named \(n\)-element ground set \(E\), an integer \(b\ge 1\), and an oracle that returns \(f(X)\) for an arbitrary query \(X\subseteq E\). The algorithm may adapt its next query to every answer and perform arbitrary additional computation without charge in our lower bound. The decision problem asks whether some \(X\) of size \(\lfloor n/2\rfloor\) satisfies \(f(X)\le b\). We consider deterministic or randomized algorithms with probability of a correct answer at least \(2/3\) on every valid input.

## 2. Uniform matroid minus one basis

Fix \(k=b+1\ge2\), a set \(C\) with \(|C|=N\ge2k+2\), and write \(\mathcal S=\binom Ck\), \(M=|\mathcal S|=\binom Nk\). Let \(U\) denote the rank-\(k\) uniform matroid on \(C\). For each \(S\in\mathcal S\), declare the bases of \(M_S\) to be all \(k\)-subsets of \(C\) other than \(S\). These form a matroid: if \(A,B\) are two declared bases and \(a\in A\setminus B\), then among all sets \(A-a+x\), \(x\in B\setminus A\), at most one can equal \(S\). If there are at least two choices of \(x\), at least one therefore gives a basis. If there is only one choice, the exchange produces the valid basis \(B\) itself. This is the basis exchange axiom.

The rank \(r_S\) of \(M_S\) is identical to \(r_U(X)=\min(k,|X|)\) except at \(X=S\), where \(r_S(S)=k-1\). Indeed, any subset \(X\) of size less than \(k\) extends to at least two \(k\)-sets (since \(N>k\)), so has full rank \(|X|\). Any subset of size greater than \(k\) contains at least two distinct \(k\)-sets and thus contains a declared basis. For a \(k\)-set the asserted rank follows directly from the bases and the preceding fact about proper subsets.

For any matroid of rank function \(r\) on \(C\), its connectivity function is
\[
\lambda(X)=r(X)+r(C\setminus X)-r(C).
\]
Matroid rank is submodular, and replacing \(X\) by its complement preserves submodularity because it swaps union and intersection, so \(\lambda\) is symmetric and submodular. It is integer-valued and \(\lambda(\varnothing)=0\); submodularity with complementary sets also gives nonnegativity. In our examples,
\[
\lambda_U(X)=\min\{|X|,N-|X|,k\}.
\]
The inequality \(N\ge2k+2\) ensures \(S\ne C\setminus S\) and \(r_S(C\setminus S)=k\). Hence
\[
 \lambda_S(X)=\lambda_U(X)-{\bf1}_{\{X=S\text{ or }X=C\setminus S\}}. \tag{1}
\]
In particular both exceptional values are \(k-1=b\); all other answers are exactly those of the uniform matroid.

We record also that every \(M_S\) is representable over \(\mathbb Q\). In \(\mathbb Q^k\), let the columns indexed by \(S\) belong to the hyperplane of last coordinate zero, and let all other columns be arbitrary. Treat the allowed entries as independent variables. Every determinant on a \(k\)-set \(T\ne S\) is a nonzero polynomial: because \(T\) includes at least one column outside \(S\), one can assign its columns to the \(k\) coordinate basis vectors so that the last basis vector occurs at an outside column. The product of these finitely many nonzero determinant polynomials is nonzero. A nonzero polynomial over an infinite field does not vanish on the whole field, as follows by induction on the number of variables. More explicitly, if \(D_0=k\binom Nk\), the total degree of the product is at most \(D_0\). Induction on the number of variables using the univariate root bound proves that a nonzero polynomial of total degree at most \(D_0\) cannot vanish on the entire grid \(\{0,\ldots,D_0\}^s\), where \(s\) is the number of allowed entries. Hence one may choose all the entries as integers in this grid, of bit length \(O(k\log N)\). Choose such entries making the product nonzero. The determinant on \(S\) vanishes identically, and every other \(k\)-minor is nonzero, exactly as claimed. The rank-\(k\) uniform matroid is representable over \(\mathbb Q\) by distinct Vandermonde columns. No representation is provided to the oracle algorithm.

## 3. Actual bisection using a parallel dummy class

Let \(D\) be a disjoint named set of size \(N-2k\ge2\). The common ground set is
\[
 E=C\sqcup D,\qquad n=|E|=2N-2k.
\]
On \(D\) take the rank-one uniform matroid \(U_{1,D}\) (a single parallel class). On \(E\) consider two kinds of direct-sum matroids,
\[
 \widehat U=U\oplus U_{1,D},\qquad
 \widehat M_S=M_S\oplus U_{1,D}\quad(S\in\mathcal S).
\]
Each has rank \(k+1=b+2\) and is representable over \(\mathbb Q\) by direct sum of the representations above and a one-dimensional block of identical nonzero columns. Rank is additive across the direct sum, so the connectivity functions on \(E\) are
\[
 f_0(X)=\lambda_U(X\cap C)+g(X\cap D),\qquad
 f_S(X)=\lambda_S(X\cap C)+g(X\cap D), \tag{2}
\]
where \(g(Y)=1\) if \(0<|Y|<|D|\) and \(g(Y)=0\) otherwise.

For any bisection \(X\), \(|X|=N-k\). If \(D\subseteq X\), then \(|X\cap C|=k\); if \(D\cap X=\varnothing\), then \(|X\cap C|=N-k\). In both cases \(g(X\cap D)=0\), so \(f_0(X)=k\); by (1), the value of \(f_S(X)\) is \(b=k-1\) precisely when \(X\cap C=S\) or \(C\setminus S\).

If \(D\) is split, then
\[
 k+1\le |X\cap C|=N-k-|X\cap D|\le N-k-1 .
\]
Consequently neither exceptional set from (1) can occur, the candidate part has connectivity \(k\), and \(g(X\cap D)=1\). Both \(f_0(X)\) and every \(f_S(X)\) equal \(k+1\).

We have proved the exact separation:
\[
\begin{aligned}
 \min_{|X|=n/2}f_0(X)&=k=b+1,\\
 \min_{|X|=n/2}f_S(X)&=k-1=b \qquad(S\in\mathcal S).
\end{aligned}\tag{3}
\]
In the second case, the sole unordered bisection achieving the minimum is
\((S\cup D,C\setminus S)\). A YES-instance therefore has exactly two ordered witnesses and the NO-instance has none.

This is a family of genuine matroid connectivity functions, not merely a sum with a separately weighted penalty. Importantly, the dummy block is unweighted: its unit connectivity cost suffices because any bisection splitting the block necessarily puts strictly more than \(k\) candidate elements on both sides.

## 4. Query lower bound

By (1) and (2), for any query \(X\subseteq E\),
\[
 f_S(X)\ne f_0(X)
 \quad\Longleftrightarrow\quad
 X\cap C=S\text{ or }C\setminus S. \tag{4}
\]
Since \(N>2k\), a query of either kind identifies at most one index \(S\) among \(M=\binom Nk\) possible hidden sets. Queries with other cardinalities of \(X\cap C\) disclose nothing about the hidden set.

### Deterministic algorithms

Run the algorithm on \(f_0\). Its transcript must contain a query distinguishing \(f_0\) from each \(f_S\): otherwise, for some \(S\) the identical answers cause it to follow the same adaptive transcript on \(f_S\) and output NO there as well. By (4), at least \(M\) queries are needed, all on \(f_0\). This proves the claimed deterministic query lower bound.

### Randomized algorithms, including variable stopping times

Suppose the algorithm is correct with probability at least \(1-\epsilon\) independently on every oracle input, where \(\epsilon<1/2\). Couple a run on \(f_0\) and a run on \(f_S\) using the same private random tape. For a given tape, let \(Q\) be the number of queries made on \(f_0\), and let \(L\subseteq\mathcal S\) be the set distinguished by those queries. Thus \(|L|\le Q\). If \(S\notin L\), the two runs have identical transcripts, stopping time and output. Choose \(S\) uniformly and independently of the tape. The probability that the outputs differ is at most
\[
 \Pr(S\in L)=\frac{\mathbb E|L|}{M}
 \le \frac{\mathbb E_0Q}{M}.
\]
The probability of output YES on uniformly hidden \(f_S\) is at least \(1-\epsilon\), whereas on \(f_0\) it is at most \(\epsilon\). Thus the probability that outputs differ is at least \(1-2\epsilon\), and
\[
 \mathbb E_0 Q\ge (1-2\epsilon)\binom Nk. \tag{5}
\]
For \(\epsilon=1/3\) this is \(\binom Nk/3\). The statement includes algorithms with unbounded variable stopping time provided the expected query count is finite; if not, the asserted lower bound is already true. For an error-free algorithm, (5) gives exactly the deterministic lower bound in expectation. No restriction on adaptivity or computation has been invoked.

### The parameter obstruction

For every fixed \(b\), \(k=b+1\) is fixed and \(N=n/2+k\) can grow without bound along even values of \(n\). Hence \(\binom Nk=\Theta_b(n^{b+1})\). If an FPT bound \(h(b)n^c\), with constant exponent \(c\) independent of \(b\), held on all oracle inputs, choose an integer \(b\ge1\) with \(b+1>c\). For that fixed \(b\) our query lower bound eventually exceeds the proposed upper bound. This contradiction establishes the negative answer to [OS], even for rationally representable matroid connectivity functions and randomized expected query time.

The lower bound is also against parameterization by matroid rank, since in the examples the rank is \(b+2\). Its scope is the stated black-box connectivity oracle; an explicit matrix representation could reveal hidden linear dependencies using other operations. We make no hardness claim for the latter model.

## 5. Further direct consequences

The construction works even if the algorithm is asked merely to decide whether a value-*exactly*-\(b\) cut exists under the prescribed bisection cardinality, because (3) excludes every such bisection in \(f_0\) and exhibits one in every \(f_S\). It also gives the same lower bound for returning the minimum value, exactly counting unordered or ordered bisections of value \(b\), and returning a witness or certifying nonexistence.

Without the dummy block, the same query coupling applies to the oracle problem of finding a cut of value \(b\) of cardinality exactly \(k\), with \(W=C,T=\{k\}\) in [OS] Corollary 2. The padding in Section 3 is necessary only to translate that cardinality constraint into a genuine half-size bisection. Given any exact output describing all cuts at value \(b\), as in [OS] Theorem 1, one can inspect it without further oracle queries for a bisection (or simply for a cardinality-\(k\) cut in the unpadded version). Thus construction of such an exact description also requires the indicated number of queries, even allowing unlimited processing of the output.

Finally, since the optimal bisection values in (3) are \(b\) and \(b+1\), the same oracle lower applies to an approximation of the optimal value with additive error strictly below \(1/2\), or to a feasible bisection algorithm with multiplicative approximation guarantee strictly smaller than \((b+1)/b\): distinguishing the output value at most \(b\) from value at least \(b+1\) then solves the decision problem (one additional oracle evaluation of the returned cut suffices if its value is not reported). This is a local threshold consequence, not a global approximation-hardness theorem.

## 6. A lower bound on the size of the specific [OS] representation

There is also an elementary output-size obstruction, independent of the oracle model. We refer precisely to the format in [OS] Theorem 1: an item consists of disjoint sets \(X_i,Y_i\subseteq E\) and a partition \(\mathcal P_i\) of \(E\setminus(X_i\cup Y_i)\). It describes all sets
\[
\mathcal A_i=\left\{X_i\cup\bigcup_{B\in\mathcal Q}B:\ \mathcal Q\subseteq\mathcal P_i\right\}.
\]
The theorem requires \(\bigcup_i\mathcal A_i=\{X:f(X)=b\}\). In particular every \(\mathcal A_i\) is contained in the level set, as there is no cancellation or further test in this format. Each \(\mathcal A_i\) is intersection-closed: because the parts of \(\mathcal P_i\) are pairwise disjoint, intersection of two of its sets corresponds to intersection of the two chosen subcollections, together with the common \(X_i\).

Take the rank-\((b+1)\) uniform matroid on \(N\ge2b+2\) elements. Its connectivity is \(\lambda_U(X)=\min(|X|,N-|X|,b+1)\). Every \(b\)-set is in its value-\(b\) level set. Two distinct \(b\)-sets intersect in at most \(b-1\) elements, thus their intersection has connectivity less than \(b\). Such two sets cannot belong to the same \(\mathcal A_i\), by intersection closure and the requirement that each item consist only of level-\(b\) sets. Hence at least \(\binom Nb=\Omega_b(N^b)\) items are needed. This particular exact output format therefore has no fixed-parameter bound on its number of items in terms of \(b\), even for explicit rationally representable matroids. It is not a lower bound on every possible succinct encoding of the level set; indeed in this example the level set itself is characterized by a simple cardinality rule. We make no claim of optimality of the exponent.

## 7. Verification and scope

The mathematical proof is self-contained except for the standard fact that matroid rank is submodular (also part of the matroid-rank definition). The primary question and its input model were reopened directly in [OS] Section 7 (actual final paragraph), together with their exact-value Corollary 2 and the examples of connectivity functions in Section 1. The earlier Svitkina–Fleischer approximation-oracle context is credited. Independent current-prior check: fresh WRS 14,045 and AIRR 5,340 full-record searches for the exact submodular bisection/value-oracle/cardinality/circuit-hyperplane scope returned no matching result. Searches of current primary literature found [OS], [S] and adjacent approximation/oracle results, not the asserted threshold-parameter lower bound. No first oracle hardness claim. Director's immutable canonical tree screen at b69a7482 returned no exact Oum–Sokołowski or submodular/matroid connectivity bisection match. Director, prior agent, and discovery agent independently cold HARD the complete mathematical proof and §6 exact output-size bound, on 16,479-byte integrated draft (discovery also identified and corrected the harmless grid-paragraph TeX escaping in this final version).