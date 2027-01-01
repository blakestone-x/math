# Counting lattice points is \(\#\mathrm W[1]\)-hard in the ambient dimension

## The exact-counting half of Betzler's 2009 Dagstuhl problem

Blake Stone — January 1, 2027

### Abstract

We answer the exact-counting portion of Nadia Betzler's open problem recorded by Michael Fellows at Dagstuhl Seminar 09511 in 2009. Counting the integer points in a bounded, explicitly inequality-described rational polytope is \(\#\mathrm W[1]\)-hard parameterized by the number of variables, although deciding whether even one such point exists is fixed-parameter tractable by Lenstra's theorem. We give two reductions from counting \(k\)-cliques. The first uses only \(k+1\) nonadaptive counting queries in dimension \(2k\), on polytopes whose coefficients and box bounds are polynomially bounded even when written in unary. The second uses a single query in dimension \(3k\) with ordinary binary rational input, followed by a remainder extraction. The underlying parabola geometry is explicitly credited to Herrmann's recent integer quadratic programming hardness theorem (2026); we remove its nonlinear objective entirely by finite differences or linear multiplicity constraints. The approximate-counting side has a classical affirmative mechanism in Cook–Hartmann–Kannan–McDiarmid (1992), which we credit; our claims concern exact counts.

## 1. Statement and source

For a bounded rational polytope
\[
 P=\{z\in\mathbb R^d:Az\le b\}
\]
given by explicit rational inequalities, write \(\operatorname{LPcount}(P)=|P\cap\mathbb Z^d|\). We count all integer points, not merely vertices, extreme points of the integer hull, or projections onto selected coordinates. The parameter is the ambient dimension d, equivalently the number of integer variables in the inequality system. Inputs may give empty polytopes, which have count zero, though our hardness polytopes can even be assumed full-dimensional and nonempty.

The historical source is *Open Problems from Dagstuhl Seminar 09511: Parameterized Complexity and Approximation Algorithms*, Dagstuhl Seminar Proceedings (2009), document 09511.3, printed p.5, section “Counting Lattice Points” attributed to Michael Fellows and explicitly credited therein as an open problem by Nadia Betzler. The source asks whether exactly or approximately counting the solutions of a bounded integer linear program is fixed-parameter tractable in its number of variables, contrasting the affirmative decision result of Lenstra. Primary source: https://drops.dagstuhl.de/storage/16dagstuhl-seminar-proceedings/dsp-vol09511/DagSemProc.09511.3/DagSemProc.09511.3.pdf . We address the exact question; see §5 for the earlier approximation literature.

**Theorem 1.** The following hold.

(a) The \(\#\mathrm W[1]\)-complete problem \(\#k\text{-Clique}\) fpt Turing-reduces to \(\operatorname{LPcount}\). The reduction uses \(k+1\) nonadaptive oracle calls on polytopes of dimension \(2k\). All inequalities have at most four nonzero variable coefficients, integer coefficient and bound magnitudes \(O(n^2)\), and there are \(O(k^2n^2+kn)\) inequalities per query, where n is the source's number of vertices. In particular the reduction is valid even for unary input coefficients.

(b) For binary-coefficient input, \(\#k\text{-Clique}\) has an fpt single-query counting (metric) reduction to \(\operatorname{LPcount}\) in dimension \(3k\). The postprocessing is an integer remainder and division by \(k!\); its bit cost is polynomial in the explicit source size. The polytopes again have at most four variables in any one inequality and \(O(k^2n^2+kn)\) inequalities.

Neither assertion is a parsimonious reduction. We do not assert membership in \(\#\mathrm W[1]\). They establish \(\#\mathrm W[1]\)-hardness under the specified counting reductions and in particular imply that a dimension-FPT exact-counting algorithm would give an FPT algorithm for \(k\)-Clique, hence \(\mathrm{FPT}=\mathrm W[1]\). This is a negative conditional answer to the exact question under the usual complexity assumption, not an unconditional proof of a separation of classes.

## 2. Parabola geometry and a count of zero slacks

Let \(G\) be an explicit simple graph with vertex set \([n]=\{1,\ldots,n\}\), and suppose \(1\le k\le n\), \(n\ge1\). If the query size is zero or greater than n, its count is respectively one or zero and can be returned without an oracle call. Counts of ordered cliques equal \(k!\) times the usual counts of unordered k-vertex subsets.

Introduce \(2k\) real coordinates \(x_i,y_i\) for \(i=1,\ldots,k\). For an integer label \(u\in[n]\) let
\[
 L_u(x,y)=y-2ux+u^2 .
\tag{1}
\]
Define a common bounded polytope \(P\) by the following linear inequalities:
\[
 \begin{split}
 1&\le x_i\le n+1/4,\qquad 0\le y_i\le n^2+3,\\
 L_u(x_i,y_i)&\ge0 \quad (1\le i\le k,\ 1\le u\le n),\\
 L_u(x_i,y_i)+L_v(x_j,y_j)&\ge1
 \quad (1\le i<j\le k,\ (u,v)\in\mathcal F),
 \end{split}\tag{2}
\]
where
\[
 \mathcal F=\{(u,v)\in[n]^2:\ u=v\ \text{or}\ \{u,v\}\notin E(G)\}.
\]
The costs and box bounds are small; the upper bound on x may be written as \(4x_i\le4n+1\). The nonintegral upper bound is only to keep the full dimension when \(n=1\); all integer x coordinates are in \([n]\). Every pair of positions is treated alike, and both orders of every forbidden pair occur. The polytope is therefore invariant under every permutation of the k coordinate pairs.

On its integer points, define the **slack**
\[
 s_i=y_i-x_i^2 .
\]
This is a nonnegative integer, since one of the inequalities in (2) uses \(u=x_i\). Conversely
\[
 L_u(x_i,y_i)=s_i+(x_i-u)^2
\tag{3}
\]
for every u. Hence for integer x and y the tangent inequalities are equivalent to \(s_i\ge0\), and making all their right sides equal to one instead of zero is equivalent to \(s_i\ge1\). No nonlinear expression is placed in the oracle input.

If all the slacks are zero, the forbidden-pair inequality for positions i,j and labels u,v reads
\[
 (x_i-u)^2+(x_j-v)^2\ge1 .
\tag{4}
\]
For integer labels the left side is zero precisely when the two selected labels are exactly (u,v), and is otherwise at least one. Thus \(P\)'s integer points with every slack zero are bijective with ordered k-cliques:
\[
 \#\{(x,y)\in P\cap\mathbb Z^{2k}:s_i=0\ \forall i\}
 = k!\,\#k\text{-Clique}(G).
\tag{5}
\]
Indeed the forbidden diagonal pairs force distinct labels, the forbidden off-diagonal pairs force adjacency, and \(y_i=x_i^2\) is uniquely determined by the labels. Conversely any ordered clique satisfies every inequality, including the box bounds. The same geometry works using a graph complement and independent sets.

**Exact geometric antecedent.** A. Herrmann, *Integer Quadratic Programming is W[1]-Hard Parameterized by the Number of Variables*, arXiv:2608.17818 (18 August 2026), §2, Lemma 1, equations (1)–(4), and Theorem 1, https://arxiv.org/pdf/2608.17818 , already uses the parabola embedding \((t,t^2)\) to encode Independent Set with \(2k\) integer variables. His choice constraints use secants between successive integer-square points, and his forbidden-pair constraints are exactly the tangent-separation mechanism (3)–(4), after complementing the graph and reversing signs. His IQP objective is \(\sum_i(y_i-x_i^2)\). We explicitly credit the parabola and forbidden-pair geometry to this work. Our task is different: the allowed oracle has no quadratic objective, and counts all points of a bounded linear-inequality polytope. The next two constructions obtain the nonlinear zero-slack count from true unweighted lattice-point counts.

## 3. Unary-coefficient hardness via finite differences

For each subset \(S\subseteq[k]\), define \(P_S\) from (2) by replacing the tangent bounds \(L_u(x_i,y_i)\ge0\) by \(L_u(x_i,y_i)\ge1\) for every \(i\in S\) and every \(u\in[n]\). No other inequality is changed. It follows from (3) that
\[
 P_S\cap\mathbb Z^{2k}=
 \{(x,y)\in P\cap\mathbb Z^{2k}:\ s_i\ge1\text{ for all }i\in S\}.
\tag{6}
\]
The sets are nested in the subset order and no slack condition has been changed for indices outside S. In particular, if one integer point of P has positive slacks in exactly the set \(T\), its signed contribution to \(\sum_S(-1)^{|S|}\operatorname{LPcount}(P_S)\) is exactly \(\sum_{S\subseteq T}(-1)^{|S|}\), which equals one if \(T=\varnothing\) and zero otherwise. Thus
\[
 k!\,\#k\text{-Clique}(G)=
 \sum_{S\subseteq[k]}(-1)^{|S|}\operatorname{LPcount}(P_S).
\tag{7}
\]
There is no issue of overlapping excluded facets: the exact integrality of the slacks is the event decomposition.

Symmetry in the k positions implies that \(\operatorname{LPcount}(P_S)\) depends only on \(|S|\). For \(0\le t\le k\) let \(P_t=P_{\{1,\ldots,t\}}\), with \(P_0=P\). Equation (7) then reduces to the \(k+1\) nonadaptive queries
\[
 \#k\text{-Clique}(G)=\frac1{k!}\sum_{t=0}^k
   (-1)^t\binom kt \operatorname{LPcount}(P_t).
\tag{8}
\]

All inequalities in (2), including the tightened ones, have integer coefficients and right-hand sides after multiplying the x upper bound by four. Each has at most four variable coefficients. Their magnitudes are at most \(2n^2+4n+3\), and the number of inequalities is \(O(kn+k^2n^2)\). The common box contains at most \(n^k(n^2+4)^k\) integer points, so each oracle count and the signed arithmetic in (8) have \(O(k\log(n+2)+k)\) bits. The binomial coefficients, multiplication, signed addition and exact division by \(k!\) can therefore be performed in polynomial bit time. Even writing every coefficient in unary uses only polynomial space and time in the explicit source size times a function of k. The number of variables is \(2k\) independent of n. This proves Theorem 1(a).

These query polytopes are nonempty and full-dimensional in \(\mathbb R^{2k}\): choose each real x_i strictly between 1 and \(n+1/4\), sufficiently close to 1, and each y_i strictly between \(n^2+2\) and \(n^2+3\). Then all tangent values are strictly greater than one (for x sufficiently close to 1, \(y_i-2ux_i+u^2 \ge y_i-x_i^2\) for all u and the latter is strictly greater than one), and each forbidden-pair inequality is strict. All box inequalities are likewise strict. In particular oracle success does not depend on whether the source graph has a clique: it is genuinely the signed count, not feasibility of an oracle polytope, which detects it.

## 4. One binary query via a multiplicity filter

If binary coefficients are permitted, the same exact count can be obtained with one query by attaching a bounded linear witness multiplicity to each slack. Let
\[
 B=n^k,\qquad M=B+1 .
\]
Starting with \(P\) from (2), add k integer coordinates \(w_i\) and inequalities
\[
 0\le w_i\le B,\qquad
 w_i\le B\,L_u(x_i,y_i)
 \quad(1\le i\le k,\ 1\le u\le n).
\tag{9}
\]
Denote the resulting bounded polytope in \(\mathbb R^{3k}\) by \(Q\).

Fix an integer base point \((x,y)\in P\). The minimum over u of the right-hand side in (9) is \(B s_i\), by (3) and the admissible choice \(u=x_i\). Hence if \(s_i=0\), the number of permitted integer values of \(w_i\) is one, while if \(s_i\ge1\) it is \(B+1=M\). The added variables have no constraints linking different indices, so the number of lifts of the base point is exactly
\[
 M^{|\{i:s_i>0\}|}.
\tag{10}
\]
Every such base point is counted, since \(w_i=0\) is always feasible. Conversely the projection of any integer point of Q is an integer point of P. We conclude
\[
 \operatorname{LPcount}(Q)=
 \sum_{(x,y)\in P\cap\mathbb Z^{2k}}M^{|\{i:s_i>0\}|}.
\tag{11}
\]
Modulo \(M\) every point with at least one positive slack contributes zero, while each zero-slack point contributes one. By (5) there are at most \(n^k=B<M\) such ordered cliques, so the least nonnegative remainder gives the full count, with no overflow or ambiguity:
\[
 \boxed{\displaystyle
 \#k\text{-Clique}(G)=
 \frac{\operatorname{LPcount}(Q)\bmod(n^k+1)}{k!}.}
\tag{12}
\]
This is one exact unweighted lattice count, a remainder and exact division. All constraints are linear even though the argument explaining the multiplicities uses the quadratic slack. In particular an oracle for linear integer programming feasibility is not adequate for this construction.

The extra inequalities have at most three nonzero variable coefficients, coefficient magnitudes \(O(Bn^2)\), and binary length \(O(k\log(n+2))\) per coefficient. The number of inequalities stays \(O(k^2n^2+kn)\). The integer points of Q lie in a box with at most \(n^k(n^2+4)^k(B+1)^k\) points, of logarithm \(O(k^2\log(n+2))\). Therefore the output of the oracle and the modulus/division computations have polynomial binary length. A single query in dimension \(3k\) has been constructed in fpt time. If desired Q can again be required full-dimensional: take a strictly interior base point as at the end of §3 and each real \(w_i=B/2>0\), strictly below all the bounds (9).

This proves Theorem 1(b). Unlike the first reduction, it is not meant as a unary-coefficient hardness argument, because \(B=n^k\) can be too large to write in unary in fpt time.

## 5. Consequences, exact scope and older approximation result

The two constructions answer the exact-counting part of the Dagstuhl 2009 question with the expected negative conditional result. A separable convex-curve encoding can isolate arbitrary forbidden pairs by linear constraints. The crucial difference between optimization and counting is that the inactive nonzero slacks cannot simply be discarded by imposing a quadratic objective in an unweighted counting oracle. Equations (8) and (12) are two ways to remove these slacks completely within the oracle's linear setting.

The problem remains in XP by Barvinok's celebrated fixed-dimension polynomial-time counting theorem. Together with the hardness reduction this explains the distinction between fixed-dimension polynomial-time solvability and a uniform fixed-parameter running time in the dimension. The reduction does not provide a new lower bound on the running-time exponent under ETH beyond what follows from standard Clique bounds and the explicit dimensions given above; nor does it establish membership in any low-parameter counting class. In particular we avoid making a parsimonious hardness claim which would erroneously imply the corresponding feasibility problem is W[1]-hard.

The exact and approximate questions have very different behavior. The classic paper by W. Cook, M. Hartmann, R. Kannan and C. McDiarmid, *On integer points in polyhedra*, Combinatorica 12 (1992), 27–37, https://www.math.uwaterloo.ca/~bico/papers/ippoints.pdf , §3, Proposition 3.6 and Remark 3.7, describes a deterministic relative-count approximation scheme in fixed dimension based on Korkine–Zolotarev lattice reduction, lower-dimensional slicing of thin polytopes, and volume bounds for thick polytopes. Its explicit dimension/accuracy-dependent branching estimate and runtime remark are antecedents to the parameterized approximation question. It already gives the essential affirmative approximation mechanism; we make no first approximation result here. Kannan–Vempala's *Sampling Lattice Points* (STOC 1997, pp.696–700) treats approximate sampling and volume relations for sufficiently thick polytopes. The present hardness is exact and does not rule out relative approximations; cancellation in (8) or remainder extraction in (12) needs exact integer answers. No approximation hardness conclusion is drawn from it.

## References and priority scope

1. *Open Problems from Dagstuhl Seminar 09511: Parameterized Complexity and Approximation Algorithms*. Dagstuhl Seminar Proceedings 09511, document 09511.3 (2009), p.5, Michael Fellows, “Counting Lattice Points,” explicitly attributed to Nadia Betzler. https://drops.dagstuhl.de/storage/16dagstuhl-seminar-proceedings/dsp-vol09511/DagSemProc.09511.3/DagSemProc.09511.3.pdf .
2. A. Herrmann, *Integer Quadratic Programming is W[1]-Hard Parameterized by the Number of Variables*, arXiv:2608.17818, §2, Lemma 1 and Theorem 1. https://arxiv.org/pdf/2608.17818 . This prior establishes the parabola embedding and forbidden-pair inequalities; we adapt them to extract exact lattice-point counts, not claim a first IQP hardness result.
3. J. Flum and M. Grohe, *The Parameterized Complexity of Counting Problems*, SIAM J. Comput. 33(4) (2004), 892–922, DOI 10.1137/S0097539703427203. Standard \(\#\mathrm W[1]\)-completeness of clique counting in the number of vertices selected.
4. H. W. Lenstra, Jr., *Integer programming with a fixed number of variables*, Math. Oper. Res. 8(4) (1983), 538–548, DOI 10.1287/moor.8.4.538. Classical fpt feasibility in the number of variables.
5. A. I. Barvinok, *A polynomial time algorithm for counting integral points in polyhedra when the dimension is fixed*, Math. Oper. Res. 19(4) (1994), 769–779, DOI 10.1287/moor.19.4.769.
6. W. Cook, M. Hartmann, R. Kannan and C. McDiarmid, *On integer points in polyhedra*, Combinatorica 12 (1992), 27–37, §3. See Proposition 3.6, Remark 3.7 and the explicit recursion bounds. Classical approximate-counting mechanism.
7. R. Kannan and S. Vempala, *Sampling Lattice Points*, STOC 1997, 696–700. Approximate lattice sampling in thick polytopes.

The exact-counting question has also been publicly discussed since 2014 as an expected \(\#\mathrm W[1]\)-hard problem (Computer Science Stack Exchange discussion 22280, not a primary mathematical proof). We found no preceding exact proof in current/historical targeted searches for parameterized integer programming counting, lattice-point counting in the dimension, Betzler's question, and Herrmann's closely adjacent IQP reduction. The novelty scope is the exact counting reductions (8) and (12) to bounded polytopes with only linear inequalities; the geometry and approximate-counting mechanism are credited explicitly.
