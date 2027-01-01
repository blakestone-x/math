# Monotonicity of positive-entry counts in nonnegative matrix powers: exact complexity and the sharp first-failure scale

## Abstract

At the 2005 ILAS conference Xingzhi Zhan posed the problem of characterizing nonnegative matrix sign patterns for which the number of positive entries in successive powers is nondecreasing, with a parallel nonincreasing question. We establish a complexity-theoretic characterization: deciding nondecreasingness, deciding nonincreasingness, and deciding whether the sequence is monotone in either direction are all coNP-complete. Hardness holds for zero-one matrices whose graph consists of disjoint directed cycles, a single source and a single sink, with no other arcs. Their exact-length reachable-pair count varies in only one ordered pair, permitting a direct arithmetic-progressions encoding of Boolean satisfiability. We additionally characterize the size of the first possible late violation: if \(g(N)\) is Landau's maximal order of a permutation on \(N\) letters, the largest first-decrease index over \(N\)-vertex counterexamples lies between \(g(N-2)\) and \(g(N)+(N-1)^2\); in particular its logarithm is asymptotic to \(\sqrt{N\log N}\). The upper bound uses the classical sharp Boolean index-of-convergence bound, with an elementary graph proof of a coarser polynomial transient also supplied. For strongly connected patterns the recognition problems are polynomial-time decidable, with explicit cyclic-class obstructions and a simple complete structural criterion for nonincreasingness. We credit the earlier partial and classical Boolean-periodicity results; we do not assert a simple structural classification of every reducible monotone pattern.

## 1. Source, definitions and exact statements

For a square entrywise nonnegative matrix \(A\) of order \(N\), write
\[
 f_k(A)=|\{(i,j):(A^k)_{ij}>0\}|\quad(k\ge1).
\]
The support graph is the directed graph on \(N\) vertices with arcs \(i\to j\) whenever \(A_{ij}>0\), including loops. Exact-length walks of length \(k\) from \(i\) to \(j\) exist if and only if \((A^k)_{ij}>0\): this follows from the nonnegative product expansion, as no summands can cancel. Thus the entire sequence depends only on the zero-one support, and \(f_k\) is the number of *ordered pairs* with some walk of length exactly \(k\), not the number of walks.

Xingzhi Zhan, *Open problems in matrix theory*, ICCM 2007, §18, Problem 23 (printed author-manuscript p. 11), records a problem he posed in June 2005: characterize the sign patterns for which this sequence is nondecreasing; he then raises the corresponding nonincreasing problem and suggests irreducible matrices as a first step. The same question is in his 2013 book *Matrix Theory*, p. 233. Qimiao Xie, *Monotonicity of the number of positive entries in nonnegative matrix powers*, J. Inequal. Appl. 2018, 255, DOI 10.1186/s13660-018-1833-5, directly reproduces it in §1. The actual Xie paper §2 proves the nondecreasing property when the number of positive entries of \(A\) is at least \(N^2-2N+2\) and other small-support monotonicity cases; it also gives the simple sufficient condition that the permanent is positive. Its §3 conclusion leaves the general characterization open. None of those results is re-claimed here.

Define the following three sets of directed support graphs:
\[
\begin{aligned}
\mathrm{Inc}&=\{G:f_{k+1}\ge f_k\quad\forall k\ge1\},\\
\mathrm{Dec}&=\{G:f_{k+1}\le f_k\quad\forall k\ge1\},\\
\mathrm{Mon}&=\mathrm{Inc}\cup\mathrm{Dec}.
\end{aligned}
\]
Equalities are allowed in both directions.

**Theorem A (complexity).** Each of \(\mathrm{Inc},\mathrm{Dec},\mathrm{Mon}\) is coNP-complete under polynomial-time many-one reductions. Hardness holds even for graphs consisting of a collection of vertex-disjoint directed cycles together with a source \(s\) of indegree zero and sink \(t\) of outdegree zero, one arc \(s\to t\), zero or more arcs from \(s\) into each cycle and exactly one arc from each cycle to \(t\), and no further arcs. In particular it holds for the support patterns of reducible zero-one matrices under that explicit restriction.

Let \(g(N)=\max \operatorname{lcm}(d_1,\ldots,d_j)\) over partitions of \(N\) into positive integers, the classical Landau function. Use \(g(0)=1\). For \(N\ge4\), define
\[
 H_N=\max_{G\notin\mathrm{Inc},\ |V(G)|=N}
        \min\{k\ge1:f_{k+1}(G)<f_k(G)\}.
\]
Here the violation index is the earlier member of the first decreasing pair.

**Theorem B (first failure).** For all \(N\ge4\),
\[
 g(N-2)\ \le H_N\le g(N)+(N-1)^2.
\tag{1}
\]
In particular
\[
 \log H_N\sim\sqrt{N\log N}\quad(N\to\infty).
\tag{2}
\]
The lower bound uses the same restricted source-cycle-sink family as in Theorem A. A Boolean-power check through the explicit upper bound plus one suffices for recognizing all three monotonicity types. We also prove analogous order for the first increase of non-nonincreasing graphs and the same finite horizon for deciding \(\mathrm{Mon}\).

**Theorem C (irreducible patterns).** For a nontrivial strongly connected support graph, let \(d\) be its period and \(V_0,\ldots,V_{d-1}\) its cyclic classes, indexed so every arc goes from class \(i\) to class \(i+1\bmod d\). If their sizes are unequal, the graph is in none of the three monotonicity classes. If all classes have equal size, the graph is in \(\mathrm{Inc}\) exactly when a polynomial-length prefix of its Boolean-power counts is nondecreasing; the sufficient prefix length is specified in §5. It belongs to \(\mathrm{Dec}\) if and only if every arc between consecutive cyclic classes is present (for \(d=1\), this means the complete directed graph including every loop). Consequently all three recognition problems are in polynomial time for irreducible patterns.

The complexity conclusions do not replace the historical question by a monotonicity assumption or a finite-order conjecture. They give exact decision complexity and quantitative finite criteria, plus a separate structural answer on irreducible patterns.

## 2. The source-cycle-sink construction

Let \(m_1,\ldots,m_\ell\) be positive integers and \(R_j\subseteq\mathbb Z/m_j\mathbb Z\) any subsets. Construct a graph with source \(s\), sink \(t\), and disjoint cycles \(C_j\) of length \(m_j\), labelled by \(\mathbb Z/m_j\mathbb Z\) with the arc \(v\to v+1\). Include an arc \(s\to -r\) in \(C_j\) for each \(r\in R_j\), an arc from state \(0\) of \(C_j\) to \(t\), and the single direct arc \(s\to t\). A cycle of length one means a single loop. No other arcs occur.

For all \(k\ge1\), every cycle vertex reaches exactly one vertex in its own cycle, namely the one \(k\) steps ahead, so the number of ordered pairs internal to \(C_j\) is \(m_j\). From the source to \(C_j\) the reachable set after exactly \(k\) steps is the translate by \(k-1\) of its entering vertices, and has cardinality \(|R_j|\). From \(C_j\) to the sink exactly one cycle starting vertex can reach \(t\) in \(k\) steps, namely state \(-(k-1)\): the walk must take \(k-1\) cycle steps before exiting. It cannot have left its cycle earlier and then reentered, since \(t\) has no outgoing edges. There are no positive-length walks into \(s\), out of \(t\), or between different cycles. The only further ordered pair is \((s,t)\). It is reachable at length one by the direct arc, and at length \(k\ge2\) if and only if there is some \(j\) and \(r\in R_j\) with
\[
 k-2\equiv r\pmod{m_j}.
\]
Indeed such a walk consists of one entering edge, \(k-2\) cycle steps, then one exit. This is a Boolean reachability statement: if more than one clause or cycle works, the pair is still counted only once.

Put
\[
 C=\sum_j (m_j+|R_j|+1),\qquad
 U=\{l\in\mathbb Z_{\ge0}:l\bmod m_j\in R_j
                       \text{ for some }j\}.
\]
The exact count formula is
\[
 f_1=C+1,\qquad f_k=C+1_U(k-2)\quad(k\ge2).
\tag{3}
\]
The indicator of \(U\) is purely periodic, with period dividing \(\operatorname{lcm}(m_1,\ldots,m_\ell)\). If \(U\) is all the nonnegative integers, all counts in (3) are equal. If \(U\) is both nonempty and proper, the periodic indicator assumes both values, so there is both an increasing consecutive pair and a decreasing consecutive pair somewhere in its infinite sequence (including the transitions between periods). Thus none of the three monotonicity properties holds. If \(U\) is empty, (3) is nonincreasing but not nondecreasing, a case we exclude from the hardness reduction.

## 3. CRT hardness and coNP membership

We adapt the classical unary-NFA nonuniversality reduction of Stockmeyer and Meyer (1973), reproduced by Gramlich (2003), §4, Fact 3, to the all-ordered-pair count via our isolation construction. We reduce from UNSAT for 3-CNF with three distinct variables per clause, the complement of the usual NP-complete exact 3-SAT formulation. Given a formula on \(n\) variables, if needed append unused variables so there are at least two; this leaves satisfiability unchanged. Assign its variables distinct primes \(p_1,\ldots,p_n\), with \(p_n\ge3\), e.g. the first \(n\) primes. The \(n\)-th prime is \(O(n\log(n+1))\) by the classical prime number theorem (much weaker polynomial bounds suffice), so they can be generated by ordinary sieving in polynomial time.

Interpret residue 0 or 1 modulo \(p_i\) as the false or true value of variable \(i\). All other residues are called invalid. For each \(i\), include a cycle of modulus \(p_i\) accepting \(R_i=\{2,\ldots,p_i-1\}\), with the empty set for \(p_i=2\). For each clause using three distinct variables \(i,j,t\), include a cycle of length \(m=p_i p_j p_t\). There is exactly one residue \(r\bmod m\) whose three component residues in \(\{0,1\}\) make that clause false, by CRT: each literal must be false, determining the Boolean value of its variable. Let its accepting set be the singleton \(\{r\}\). Clause-variable distinctness makes the CRT directly applicable. All lengths and the number of arcs are polynomial in formula size, since each modulus is a product of at most three primes of polynomial size.

For a nonnegative integer \(l\), if any variable residue is invalid, then \(l\in U\) by its variable cycle. Otherwise the residues form a Boolean assignment, and \(l\in U\) if and only if at least one clause is false under that assignment. Conversely every Boolean assignment is realized by the residues of infinitely many nonnegative integers \(l\) by CRT modulo \(\prod_i p_i\). Hence
\[
 U=\mathbb Z_{\ge0}\quad\Longleftrightarrow\quad
 \text{the given 3-CNF formula is unsatisfiable}.
\tag{4}
\]
The set \(U\) is always nonempty because at least one \(p_i\ge3\) and the residue 2 modulo such a prime is invalid and accepted. Therefore for a satisfiable formula the indicator in (3) has both values and hence infinitely many increases and decreases. On an unsatisfiable formula the complete count sequence is constant. The same polynomial reduction proves coNP-hardness of all three classes.

For membership in coNP, let \(B_k\) be the Boolean support matrix of \(A^k\). These satisfy the deterministic recurrence \(B_{k+1}=B_k\odot B_1\) with Boolean matrix multiplication \(\odot\), in a state space of \(2^{N^2}\) zero-one matrices. Among \(B_1,\ldots,B_{2^{N^2}+1}\) there is a repeated state; the recurrence is deterministic, so from that point onward every transition repeats a previous transition in the resulting cycle. Thus any strict decrease or strict increase of the counts has a witness transition \(k\to k+1\) with \(1\le k\le2^{N^2}\). Represent \(k\) in binary using at most \(N^2+1\) bits. Boolean repeated squaring computes \(B_k\) and \(B_{k+1}\) in time polynomial in \(N\) and \(\log k\), after which the entry counts are checked directly. A certificate for failure of \(\mathrm{Inc}\) is a strict decrease, for failure of \(\mathrm{Dec}\) a strict increase, and for failure of \(\mathrm{Mon}\) one witness of each type. These are all polynomial-size verifiable certificates. This proves Theorem A.

## 4. A sharp bound on the first violation

### 4.1 Sharp lower-order construction

Take a partition \(m_1+\cdots+m_\ell=N-2\) attaining Landau's maximum \(g(N-2)\), so \(L_0=\operatorname{lcm}(m_1,\dots,m_\ell)=g(N-2)\). In each cycle take \(R_j\) to be all residues except \(-1\bmod m_j\); a length-one cycle then has \(R_j=\varnothing\). The integer \(l\ge0\) is not in the union \(U\) precisely when
\[
 l\equiv-1\pmod{m_j}\quad\text{for all }j
 \quad\Longleftrightarrow\quad l\equiv-1\pmod{L_0}.
\]
For \(N\ge4\), \(L_0\ge2\), so the earliest missing nonnegative length is \(L_0-1\). From (3), all counts \(f_1,\ldots,f_{L_0}\) equal \(C+1\), while \(f_{L_0+1}=C\). Thus the first strict decrease is at index \(L_0\), proving \(H_N\ge g(N-2)\). The next value \(f_{L_0+2}\) again equals \(C+1\), so the first strict increase in the same example is at index \(L_0+1\). In particular this construction also forces a late failure of nonincreasingness and of being monotone in either direction.

### 4.2 A polynomial transient bound

We prove a uniform ultimate-period estimate, and then import the sharper classical Boolean index bound in §4.3. The elementary ingredients are standard cyclic decomposition of an irreducible nonnegative matrix, the classical Wielandt exponent bound for a primitive square matrix, and a simple arithmetic-semigroup bound. Details are included because a finite witness estimate of order \(2^{N^2}\) would be insufficient for the sharp asymptotic (2).

For each strongly connected component \(S\) of the graph that contains a directed cycle (loops count as cycles), let \(d_S\) be its period, the greatest common divisor of positive lengths of its closed walks. The standard cyclic decomposition partitions \(S\) into \(d_S\ge1\) nonempty cyclic classes, with each internal arc moving forward by one class modulo \(d_S\). In particular \(d_S\le |S|\). Each diagonal block of the Boolean power \(A_S^{d_S}\), restricted to a cyclic class, is primitive. A loopless singleton component has no positive internal walk, and we treat it separately.

Let
\[
 T=N^3+N,\qquad
 L=\operatorname{lcm}\{d_S:S\text{ contains a cycle}\},
\tag{5}
\]
with \(L=1\) if there is no such component. We claim every internal walk-length set within a cyclic component is, above \(T\), exactly a single residue class modulo \(d_S\), with its residue determined by the two cyclic classes. Indeed for two vertices \(u,v\) in that component, the cyclic decomposition requires such a residue \(r\), \(0\le r<d_S\). There is an internal walk of length exactly \(r\) starting at \(u\), since every vertex has an outgoing internal arc (for \(r=0\) use the trivial walk). Its end \(w\) belongs to \(v\)'s class. Now take any \(k\ge T\) congruent to \(r\bmod d_S\). Then \((k-r)/d_S\ge (N-1)^2+1\): since \(d_S\le N\), the left side is at least \((N^3+1)/N>N^2\) when \(r\le N-1\) is used as a common worst bound. The exponent of the primitive cyclic block on at most \(N\) vertices is at most \((N-1)^2+1\) by Wielandt's theorem. All its powers at and above its exponent are positive, because each column and row has at least one positive entry. Thus the internal \(r\)-step walk can be continued from \(w\) to \(v\) in the remaining number of steps. This proves the claim, including loops in singleton components.

For clarity the only number-theoretic semigroup fact needed next is as follows.

**Lemma.** If \(d_1,\ldots,d_j\in\{1,\ldots,N\}\), \(j\ge1\), and \(g=\gcd(d_1,\ldots,d_j)\), then every multiple of \(g\) that is at least \(N^2\) is a nonnegative integer combination of the \(d_i\).

**Proof.** Divide by \(g\), and let \(a=\min_i(d_i/g)\). The residues modulo \(a\) generated by the \(d_i/g\) with nonnegative coefficients form the whole residue group: a nonempty subset closed under addition modulo \(a\) is a subgroup if it contains zero (multiples give each additive inverse), and the gcd of all these integers is one. Equivalently each residue is reachable from zero in the directed residue graph with steps adding one of the generators. A shortest such path has at most \(a-1\) steps, since it cannot repeat a vertex. Its integer weight is therefore at most \((a-1)N/g\le N^2/g^2\). Restoring the factor \(g\), for each possible residue of multiples of \(g\) modulo the smallest original generator \(ga\) there is a representative \(w\le N^2/g\le N^2\) in the desired semigroup. Every larger number at least \(N^2\) that is a multiple of \(g\) can subtract that representative and fill the remaining nonnegative multiple of \(ga\) using the smallest generator. \(\square\)

Now fix an ordered pair of graph vertices. A walk between them visits strongly connected components in a sequence without repetition; once a component is left, returning would contradict acyclicity of the condensation graph. Fix such a component itinerary together with its exact entering and departing vertices and each boundary-crossing arc. There are finitely many itineraries, not necessarily polynomially many; their number is irrelevant to the uniform time bound below.

For each internal component segment the set of all possible lengths is either (i) the singleton \(\{0\}\) in a loopless singleton or (ii) a finite subset of \(\{0,\ldots,T-1\}\) together with a tail of the form \(\{a_i+d_iq:q\ge0\}\), where \(T\le a_i\le T+d_i-1\), by the cyclic claim. Choose one finite length or the tail in each segment. For this fixed itinerary and choices, its attainable length set has the form
\[
 b+\sum_{i\in I} d_i\mathbb Z_{\ge0},\qquad
 b\le (N-1)+N(T+N),
\tag{6}
\]
where \(I\) contains just the segments for which tails were chosen. Here \(b\) includes finitely chosen internal lengths, the minimal internal tail lengths and the number of crossing edges. The bound is uniform because at most \(N\) components are visited, and every base internal length is at most \(T+N\).

If \(I\) is empty, (6) is a single value at most the indicated bound; otherwise, by the lemma, at all lengths
\[
 k\ge T_0=N(T+N)+N^2+N+1=N^4+3N^2+N+1
\tag{7}
\]
membership in (6) is equivalent to \(k\equiv b\bmod g_I\), where \(g_I=\gcd\{d_i:i\in I\}\). Every such \(g_I\) divides the common period \(L\) in (5); if all components are acyclic, all attainable lengths are bounded. Taking the union over all finitely many choices and itineraries preserves eventual invariance under addition of \(L\) once \(k\ge T_0\), because the threshold was uniform in every itinerary and ordered pair. Therefore
\[
 B_{k+L}=B_k,\qquad f_{k+L}=f_k
 \quad(k\ge T_0).
\tag{8}
\]
This argument proves the requisite polynomial transient for reducible as well as irreducible support graphs, without assuming their powers eventually become positive.

### 4.3 Landau comparison and asymptotic

The cyclic period \(d_S\) of each cyclic component is at most its number of vertices; the components are disjoint. Hence \(\sum_S d_S\le N\). By adding parts of size one to this sum it forms a partition of \(N\) with the same lcm. Landau's definition gives
\[
 L\le g(N).
\tag{9}
\]
If a strict increase or decrease occurs at any transition in the infinite sequence, either its earlier index is below \(T_0\) or, by (8), the same transition occurs at an index in \(T_0,\ldots,T_0+L-1\) (this includes the wrap transition from the final member of the period to the first). Thus every violation index has a first witness with index at most \(T_0+L-1\), which by (7),(9) is at most \(g(N)+N^4+3N^2+N\), a self-contained bound sufficient for the logarithmic asymptotic. To obtain (1), use Schwarz's classical theorem: for a Boolean matrix of order \(N\), the positive-power sequence has index at most \((N-1)^2+1\). Schwarz's 1974 paper, printed p. 167, explicitly records this theorem from his 1970 paper; Zajac and Jókay (2012), Theorem 1, also state it. The eventual period is at most \(g(N)\), as (8)–(9) show independently. Thus the first transition of either strict sign, if any, has index at most \((N-1)^2+1+g(N)-1\). This proves (1) and the complete finite-horizon criterion.

Landau's classical asymptotic \(\log g(N)\sim\sqrt{N\log N}\) implies both the upper and lower bounds have the same logarithmic asymptotic; the polynomial term is negligible relative to \(g(N)\). The same asymptotic holds upon replacing \(N\) by \(N-2\). This gives (2). It follows that in general no polynomial-length prefix of the power counts can suffice to test monotonicity; the coNP certificate in §3 used the length in binary, not an explicit walk of that length. The result is consistent with the ordinary polynomial-time algorithm for the strongly connected class, where \(L=d\le N\).

## 5. Strongly connected graphs and the nonincreasing classification

Consider a strongly connected graph with a cycle; the loopless singleton, if counted as strongly connected via trivial paths, has \(f_k=0\) for all \(k\ge1\) and can be handled separately. Let its cyclic classes have sizes \(n_0,\ldots,n_{d-1}\). The cyclic decomposition implies every exact-length reachable pair at length \(k\) goes from class \(i\) to class \(i+k\bmod d\). By §4.2, for all \(k\ge T\) every such pair is reachable. Hence for all \(k\ge1\),
\[
 f_k\le \sum_{i=0}^{d-1} n_i n_{i+k\bmod d},
 \qquad
 f_k=\sum_{i=0}^{d-1}n_i n_{i+k\bmod d}\quad(k\ge T).
\tag{10}
\]
The eventual period of these numbers divides \(d\). At residue zero the value is \(\sum_i n_i^2\), while at residue one it is \(\sum_i n_i n_{i+1}\). Their difference equals \(\frac12\sum_i(n_i-n_{i+1})^2\). It is strictly positive unless all cyclic class sizes agree. Any bounded integer sequence that is monotone must be eventually constant (or just consider a nonconstant periodic tail). Thus equality of all class sizes is necessary for any of \(\mathrm{Inc},\mathrm{Dec},\mathrm{Mon}\).

If every class has size \(h=N/d\), the eventual count is the constant \(d h^2=N^2/d\), and (10) says every earlier count is at most this constant. Hence checking nondecreasingness through \(k=T\) suffices for the entire sequence, since it is constant from \(T\) onward. More generally (10) already gives a polynomial test by computing the Boolean powers through \(T+d+1\) even without explicitly identifying the classes. The periods and cyclic classes themselves can also be computed using standard finite directed graph algorithms.

For nonincreasingness in the equal-size case, the earlier counts must be at least their eventual value \(dh^2\), yet (10) bounds them above by this same value. In particular \(f_1=dh^2\). There are exactly \(dh^2\) possible ordered arcs between consecutive classes (for \(d=1\), ordered pairs within the one class, including loops). Every such arc must therefore be present. Conversely that complete consecutive-class pattern has every admissible pair at every length by choosing one vertex in each required intermediate class; its count is constantly \(dh^2\). This proves the exact nonincreasing classification, and Theorem C. The result handles the imprimitive equal-class case and primitive case separately only through the same formula.

## 6. Sources, scope and audit

- X. Zhan, *Open problems in matrix theory*, ICCM 2007, §18, Problem 23, printed author-manuscript p. 11. The actual typeset author text was inspected via the indexed mirror https://www.scribd.com/document/228531118/matrix-theory . An older author PDF URL is presently inaccessible in the search tool. The question also appears in X. Zhan, *Matrix Theory*, Grad. Stud. Math. 147, AMS 2013, p. 233.
- Q. Xie, *Monotonicity of the number of positive entries in nonnegative matrix powers*, J. Inequal. Appl. 2018, 255, https://link.springer.com/article/10.1186/s13660-018-1833-5 . Actual §1 reproduces the question; §2 gives monotonicity for very low support and sufficiently high support including \(N^2-2N+2\), Lemma 4 gives the positive-permanent sufficient condition, and §3 states their partial results. These are prior.
- The standard gcd-period cyclic decomposition and Wielandt's classical primitive exponent bound \((n-1)^2+1\) are imported as known results; §4.2 gives an explicit polynomial transient argument from them for our use. The stronger bound used in §4.3 is due to Š. Schwarz, *On the semigroup of binary relations on a finite set*, Czechoslovak Math. J. 20 (1970), 632–679, printed p. 653; his *Sums of powers of binary relations*, Math. Slovaca 24 (1974), printed p. 167, explicitly records it (actual https://www.dml.cz/manakin/bitstream/handle/10338.dmlcz/126603/MathSlov_24-1974-2_7.pdf ). Also V. Zajac and M. Jókay, *Computing indexes and periods of all Boolean matrices up to dimension n=8*, Computing and Informatics 31 (2012), Theorem 1, actual https://cai.type.sk/content/2012/6/computing-indexes-and-periods-of-all-boolean-matrices-up-to-dimension-n-8/110155.pdf .
- L. Stockmeyer and A. Meyer, *Word problems requiring exponential time*, STOC 1973, 1–9; their exact unary CRT clause-cycle reduction is reproduced by G. Gramlich, *Probabilistic and nondeterministic unary automata*, MFCS 2003, LNCS 2747, 460–469, §4 Fact 3, actual author PDF https://ggramlich.github.io/Publications/unaryMFCS03.pdf . Gramlich also cites the Landau period bound of M. Chrobak, *Finite automata and unary languages*, Theor. Comput. Sci. 47 (1986), 149–158, with erratum 302 (2003), 497–498. These classical congruence and periodicity mechanisms are prior; the new transfer isolates the one variable ordered pair in the all-pairs count.
- Landau's 1903 asymptotic for the maximal permutation order is classical; see M. Deléglise, J.-L. Nicolas and P. Zimmermann, *Landau's function for one million billions*, J. Théor. Nombres Bordeaux 20 (2008), 625–671, actual https://www.numdam.org/item/JTNB_2008__20_3_625_0/ and https://arxiv.org/abs/0803.2160.

The new classification concerns computational complexity of the historical pattern-recognition problem, the exact worst-case logarithmic scale of late failure, and the irreducible consequences; it does not assert first results about unary congruence encodings, graph periods, or monotonicity for the sparsity regimes Xie settled.

Additional related partial work: S. Filipovski (2021), DOI 10.26493/2590-9770.1280.4DA, provides an alternative graph-theoretic approach to known monotonicity results; Pump (2019), *On the Monotonicity of the Number of Positive Entries in Nonnegative Four Element Matrix Powers*, actual https://vadim.sdsu.edu/bp.pdf, studies order four. The adjacent term-rank-one and term-rank-two article appears in Journal of Physics: Conference Series 3119(1), 2025, https://iopscience.iop.org/issue/1742-6596/3119/1. None of these partial regimes is claimed anew.

Audit receipt: two independent cold reconstructions confirmed the isolated ordered-pair counting, CRT reduction in both directions, first-failure indexing, itinerary/semigroup periodic bound, and cyclic-class classification. A live WRS (14,045 records), AIRR (5,295 records) and focused current-source gate found no matching all-pairs support-count recognition complexity or Landau first-drop result; the cited unary-universality and Boolean-transient results are fully credited. The complete own-repository tree at aed21131 showed no matching Zhan support monotonicity or Boolean-power delay result under broad aliases. This is a scoped prior check, not a claim of exhaustive future priority.
