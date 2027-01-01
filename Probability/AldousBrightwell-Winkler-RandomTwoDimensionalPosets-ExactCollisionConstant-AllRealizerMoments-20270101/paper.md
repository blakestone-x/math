# Exact collision constant for random two-dimensional partial orders

## Abstract

Aldous and Brightwell's 2001 note, *A Problem concerning 2-Dimensional Random Posets*, Subproblem 4, asks whether the probability that two independent random two-dimensional partial orders on a fixed labeled ground set coincide is \((1+o(1))^n/(n!)^2\), in their notation whether \(\beta=1\). We obtain the stronger asymptotic
\[
p_n\sim \frac{3e}{(n!)^2}.
\]
The proof uses the classical modular decomposition of permutation graphs and the factorial asymptotic for simple permutations, but a sharp weighted factorial-tree condensation calculation is needed: the typical realizer count alone would give the incorrect constant \(2e\). We determine every fixed real moment of that count, and explain the exceptional skew-sum contribution. This establishes the stated subproblem, not the main conjecture about the largest common substructure.

## 1. Model and exact structural identity

Let \(L_1,L_2\) be independent uniform total orders on \([n]\), and \(P=L_1\cap L_2\). Write \(R(P)\) for the number of **ordered** pairs of total orders realizing \(P\), on the same fixed labels. Thus
\[
\Pr(P)=R(P)/(n!)^2,\qquad
p_n=\sum_P\Pr(P)^2=\mathbb E R(P)/(n!)^2. \tag{1}
\]
Relabeling by \(L_1\) makes it the identity order and \(L_2\) a uniform permutation \(\pi\); the isomorphism-invariant count \(R(P)\) is unchanged. Write \(R_\pi\) for it.

The incomparability graph \(G_\pi\) is the inversion graph of \(\pi\). Its transitive orientations are in bijection with ordered realizers of \(P\). Indeed, a realizer restricts its first total order to an orientation \(O\) of \(G_\pi\), and its second to \(O^{\mathrm{op}}\). If \(xOy\) and \(yOz\), then in the first order \(x<z\), in the second \(z<x\); the pair is incomparable and oriented \(xOz\). Conversely, given a transitive orientation \(O\), the tournaments \(P\cup O\) and \(P\cup O^{\mathrm{op}}\) are transitive. A directed triangle would have two consecutive arrows of the same one of its two colors; transitivity in that color contradicts its third arrow. Every nontransitive tournament contains a directed triangle. Their intersection is exactly \(P\). This bijection does not divide by automorphisms.

Recall the canonical substitution decomposition of a permutation: its rooted ordered tree has leaves of size one, increasing (+) or decreasing (−) quotient nodes of arity \(k\ge2\), and simple-permutation quotient nodes of arity \(k\ge4\). Adjacent + nodes and adjacent − nodes are forbidden; all other node choices are allowed. This is the standard unique sum/skew/simple-inflation decomposition. Let \(s_k\) count simple permutations of length \(k\). The classical enumeration theorem of Albert, Atkinson and Klazar gives
\[
s_k\sim k!/e^2. \tag{2}
\]

For clarity, here is why this decomposition is the correct graph decomposition for counting realizers. A module of a graph is a vertex set to which every outside vertex is adjacent either everywhere or nowhere. A strong module does not overlap another module without one containing the other. Gallai's canonical tree of strong modules has complete, edgeless or prime quotient graphs. Complementation preserves the strong modules. In every transitive orientation the edges between two distinct child modules of a node are oriented uniformly according to the quotient orientation, independently of other nodes. Prime comparability graphs have exactly two orientations, reversals of one another. These are the classical modular-decomposition orientation theorems; see the references below.

Apply this to \(G_\pi\) and its complement, with the orientations induced by the original total orders. For any strong module \(M\) and outside vertex \(v\), take their first common ancestor in the canonical tree. Either \(v\) is adjacent to every vertex of \(M\), or it is adjacent to none. The quotient orientation in the appropriate graph gives a uniform comparison with every vertex in \(M\) in each original total order. Consequently \(M\) is an interval in each order, hence a common interval of the permutation. At every node the quotient is again a permutation graph on the child intervals. An edgeless quotient corresponds to an increasing permutation, a complete quotient to a decreasing permutation. A prime quotient permutation is simple, since every proper non-singleton common interval is a proper nontrivial graph module. The canonical graph tree has no consecutive edgeless nodes and no consecutive complete nodes: those would combine into one node. It therefore satisfies the defining uniqueness conditions of the permutation substitution tree. This identifies the two trees.

The transitive orientation count of an edgeless quotient is 1, of a complete quotient on \(k\) vertices is \(k!\), and of a prime quotient is 2. Since orientations of quotient nodes are independent, we have the exact formula
\[
R_\pi=\prod_{\text{− nodes }v} k_v!\;\prod_{\text{prime nodes }v}2. \tag{3}
\]
In particular, \(1\le R_\pi\le n!\); the last inequality also follows because specifying the first order determines the second in a realizer of a fixed poset. The antichain has exactly \(n!\) realizers and corresponds to the decreasing permutation.

## 2. Main moment theorem

For each fixed real \(t\), as \(n\to\infty\),
\[
\boxed{
\mathbb E R(P)^t \sim
\begin{cases}
2^t\exp(2^t-1),&t<1,\\
3e,&t=1,\\
(n!)^{t-1},&t>1.
\end{cases}} \tag{4}
\]
Moreover,
\[
R(P)\xrightarrow{\rm d}2^{1+Z},\qquad Z\sim\operatorname{Poisson}(1). \tag{5}
\]
Although (5) has limiting first moment \(2e\), (4) has first moment \(3e\). The difference is the rare giant decreasing quotient, invisible to the typical limit.

### 2.1 Uniform factorial convolution

For \(a\ge1\), set \(b_j=((j+2)!)^a\) for \(j\ge0\). There is a constant \(K_a\) such that
\[
\sum_{j=0}^d b_jb_{d-j}\le K_a b_d,\qquad
\sum_{j=1}^{d-1}b_jb_{d-j}=O_a(b_d/d)\quad(d\to\infty). \tag{6}
\]
At the two endpoints the ratios to \(b_d\) are \(2^a\). For \(d\ge4\), the indices \(1,d-1\) each have ratio \((6/(d+2))^a\). On \(2\le j\le d-2\), log-convexity of factorials bounds the ratio by \((24/((d+1)(d+2)))^a\). The total interior is \(O_a(d^{-a}+d^{1-2a})=O_a(d^{-1})\). The finitely many smaller \(d\) have finite ratios.

It follows inductively that for every \(m\ge1\), \(b^{*m}_d\le K_a^{m-1}b_d\). For fixed \(m\), the terms in the convolution for which at least two indices are positive have total \(O_{m,a}(b_d/d)\). To see this inductively, split off the last index. If it is zero, use the induction hypothesis; if it equals \(d\), there is exactly one positive index; if it lies strictly between \(0\) and \(d\), use the uniform convolution bound for the other \(m-1\) indices and (6). Thus
\[
b^{*m}_d=m b_0^{m-1}b_d+O_{m,a}(b_d/d)\quad(d\to\infty). \tag{7}
\]

### 2.2 Tree majorant and uniform truncation

Write \(A_{n,t}=\sum_{\pi\in S_n}R_\pi^t\). Initially take \(t\ge0\), and put \(a=\max(1,t)\). At an internal node of arity \(k\), summing over its types and prime skeletons gives total weight at most
\[
1+(k!)^t+2^t s_k\le C_t(k!)^a.
\]
Here \(s_2=s_3=0\), and \(s_k\le k!\). Ignore the forbidden consecutive same-sign nodes to obtain an upper bound by weighted rooted plane trees. If \(T(x,z)\) is the formal generating series for this majorant, marking leaves by \(x\) and internal nodes by \(z\), it satisfies
\[
T=x+z\sum_{k\ge2}C_t(k!)^a T^k.
\]
All identities here are formal power-series identities: the factorial series need not converge analytically. Lagrange inversion, by rewriting \(T=x(1-z\sum_{j\ge1} C_t((j+1)!)^a T^j)^{-1}\), gives for \(n\ge2,\;1\le m\le n-1\)
\[
[x^nz^m]T=
\frac{C_t^m}{n}\binom{n+m-1}{m}
\sum_{\substack{j_i\ge1\\\sum_{i=1}^m j_i=n-1}}
\prod_{i=1}^m ((j_i+1)!)^a. \tag{8}
\]
The substitution \(u_i=j_i-1\) makes the sum \(b^{*m}_{n-m-1}\). By (6) it is at most \(K_a^{m-1}((n-m+1)!)^a\).

For \(1\le m\le n-1\), \(\binom{n+m-1}{m}\le(2n)^m/m!\). Also
\[
\frac{(n-m+1)!}{n!}\le(e/n)^{m-1}.
\]
Indeed the product of the largest \(m-1\) integers at most \(n\) has geometric mean at least \((n!)^{1/n}\ge n/e\), the last bound following by integration of \(\log x\). Thus for a constant \(D_t\)
\[
\frac{[x^nz^m]T}{(n!)^a}\le
\frac{D_t^m}{m!}n^{-(a-1)(m-1)}. \tag{9}
\]
This summable bound justifies all subsequent limits through the sum over \(m\).

### 2.3 The case \(t>1\)

In (9) the contribution of each fixed \(m\ge2\) vanishes as \(n\to\infty\); summable domination gives the same for their entire sum. At \(m=1\) the decreasing star gives \((n!)^t\), the prime star total at most \(2^tn!\), and the increasing star gives 1. Therefore \(A_{n,t}\sim(n!)^t\). Since the sampling permutation is uniform, \(\mathbb E R_\pi^t=A_{n,t}/n!\), proving the last line of (4).

### 2.4 The cases \(0\le t\le1\)

Fix \(m\ge1\). By (7) and (8), after division by \(n!\) the total weight of all trees with two or more positive \(u_i\) tends to zero: for fixed \(m\) the prefactor in (8) is \(O_{m,t}(n^{m-1})\), and \((n-m+1)!/n!=O_m(n^{-(m-1)})\). The remaining trees have exactly one giant node of arity \(k=n-m+1\), all other \(m-1\) internal nodes binary (for large \(n\)).

We next exclude two configurations even within these trees. If the giant is not the root, replacing it and its descendants by one marked leaf produces an external binary tree with at least one internal node. Among the giant's child subtrees there can therefore be at most \(m-2\) nontrivial slots. If the giant is the root but some one child subtree has at least two internal binary nodes, again there are at most \(m-2\) nontrivial slots. For fixed \(m\), the finitely many small tree shapes, external shape, and type choices contribute a constant depending only on \(m,t\); there are at most \(O_m(k^{m-2})\) choices of such slots. At the giant the summed weight is \(O_t(k!)\); all small node weights are bounded constants. Consequently these configurations have normalized total weight \(O_{m,t}(k^{m-2}k!/n!)=O_{m,t}(1/n)\). The exclusion is vacuous for \(m=1\).

The surviving configurations have giant root and exactly \(m-1\) distinct child slots with one binary internal node each. The direct-sum giant has weight 1 and is negligible. For the skew root, all binary children must be increasing, since consecutive skew nodes are forbidden. Its weight is \((k!)^t\binom{k}{m-1}\), and the normalized limit is 0 for \(t<1\) and \(1/(m-1)!\) for \(t=1\). The latter uses \(k!/n!\sim n^{-(m-1)}\) and \(\binom{k}{m-1}\sim n^{m-1}/(m-1)!\). For the prime root, either binary child type is allowed; its total weight is
\[
2^t s_k\binom{k}{m-1}(1+2^t)^{m-1}.
\]
By (2), the normalized limit is
\[
2^te^{-2}(1+2^t)^{m-1}/(m-1)!. \tag{10}
\]
Sum over \(m\) by (9). The prime contribution is \(2^te^{2^t-1}\). Only at \(t=1\) does the skew contribution survive, where its sum is \(e\). This proves the first two cases for nonnegative \(t\).

### 2.5 Typical law and negative moments

For fixed integers \(u,v\ge0\), the permutations with giant prime root and exactly \(u\) increasing and \(v\) decreasing binary children in distinct root slots, all other children leaves, have probability
\[
\frac{s_{n-u-v}}{n!}\binom{n-u-v}{u+v}\binom{u+v}{u}
\longrightarrow \frac{e^{-2}}{u!v!}. \tag{11}
\]
These limiting masses sum to 1. Hence the probability of the union of these configurations tends to 1, and the two counts converge jointly to independent Poisson(1) variables. On this configuration (3) is \(R_\pi=2^{1+v}\). This proves (5). Since \(R_\pi\ge1\), negative powers are bounded continuous functions on its possible range. Equation (5) therefore gives \(\mathbb E R_\pi^t\to 2^t\exp(2^t-1)\) for \(t<0\), completing (4).

## 3. Collision, exceptional mechanism and entropy

Equation (1) and (4) yield the exact collision probability
\[
p_n\sim3e/(n!)^2.
\]
In particular \((p_n(n!)^2)^{1/n}\to1\), proving Aldous–Brightwell Subproblem 4.

The proof additionally determines which structures supply this collision. Sample \(\pi\) with probability proportional to \(R_\pi\) instead of uniformly. By (9)–(11), all but a vanishing mass consists of giant-root configurations. The prime-root mass tends to \(2/3\); conditionally its increasing and decreasing binary child counts converge to independent Poisson(1) and Poisson(2), respectively. Indeed the limiting joint masses before conditioning are \(2e^{-2}2^v/(3e\,u!v!)\). The skew-root mass tends to \(1/3\); its only binary children are increasing and their count converges to Poisson(1), because its mass for count \(u\) tends to \(1/(3e\,u!)\). This exhibits exactly the source of the missing \(e\) in the typical first moment. Under probability proportional to \(R_\pi^t\) for fixed \(t>1\), the decreasing permutation instead has probability tending to 1.

Let \(q_n(P)=\Pr(P)\). For \(r>0,\ r\ne1\), the power sum obeys
\[
\sum_P q_n(P)^r=(n!)^{-2(r-1)}\mathbb E R(P)^{r-1}.
\]
Thus for \(0<r<2\) it is asymptotic to \(2^{r-1}\exp(2^{r-1}-1)(n!)^{-2(r-1)}\); at \(r=2\) the constant is \(3e\); for \(r>2\) it is asymptotic to \((n!)^{-r}\). The latter contribution is asymptotically entirely the antichain.

The Shannon entropy is \(2\log(n!)-\mathbb E\log R\). Uniform boundedness of the positive moment at \(t=1/2\) implies uniform integrability of \(\log R\): on \(R\ge e^M\), \(\log R\le C e^{-M/4}R^{1/2}\) for \(M\) large. Hence (5) gives
\[
H(q_n)=2\log(n!)-2\log2+o(1).
\]
The minimum entropy is exactly \(\log(n!)\), by the antichain and \(R\le n!\). For completeness, the support size is \((n!)^2\mathbb ER^{-1}\sim(n!)^2/(2\sqrt e)\), which is the known labeled enumeration theorem of Winkler; we do not claim this enumeration as new.

## 4. Consequence for the main largest-coincident-subset problem

The original note §0.5 displays the upper bound \(\limsup n^{-1/3}\mathbb EX_n\le 2.67\) conditional on its prediction \(\beta=1\). Our result makes that bound unconditional. Here is the precise constant and argument following their approach. Let \(X_n\) be the largest coincident subset. Since the induced random posets on a fixed \(m\)-subset have exactly the same law as above,
\[
\mathbb E\binom{X_n}{m}\le \binom nm p_m,\qquad \Pr(X_n\ge m)\le\binom nm p_m. \tag{12}
\]
The piecewise-linear interpolation in \(x\) of the integer function \(\binom{x}{m}\), extended by zero at \(0\le x<m\), is convex because its integer first differences are nondecreasing. Jensen's inequality gives \(\binom{\lfloor\mathbb EX_n\rfloor}{m}\le\binom nm p_m\). Equation (4) yields \(p_m\le C/(m!)^2\) with an absolute constant. Thus for \(m\ge Bn^{1/3}\), \(B>e\), (12) is at most \(C(e/B)^{3m}\) by \(m!\ge(m/e)^m\). Summing this bound gives \(\mathbb EX_n=O(n^{1/3})\).

Along any subsequence with \(\mathbb EX_n/n^{1/3}\to c>0\), choose \(m=\lfloor b n^{1/3}\rfloor\), \(0<b<c\), and use the Jensen inequality and \(\binom nm\le n^m/m!\). Taking logs, Stirling's formula and the exact collision result yield
\[
F(c,b)=c\log c+2b\log b-(c-b)\log(c-b)-3b\le0. \tag{13}
\]
Let \(u>0\) solve \((1+1/u)\log(1+u)=3\), let \(b_*=u^{1/3}\), and let \(c_*=b_*+b_*^{-2}\). Existence and uniqueness follow because the left side increases from 1 to infinity, with derivative \((u-\log(1+u))/u^2>0\). Substitution gives \(F(c_*,b_*)=0\), and \(F(c,b_*)\) strictly increases in \(c>b_*\), with derivative \(\log(c/(c-b_*))>0\). Consequently the unconditional bound is
\[
\limsup n^{-1/3}\mathbb EX_n\le c_*=2.668162\ldots. \tag{14}
\]
This is the numerical conditional bound already identified in the source; the new step is establishing its hypothesis, not a first derivation of the bound's functional form. The existence of the limit constant in the main conjecture is not settled by (14).

## 5. Computational check

A short independent exact diagnostic, RandomTwoDimensionalPosetRealizerChecks.py, enumerates all permutations up to \(n=6\), and for each tests every candidate first total order. It constructs the unique candidate second order by reversing comparisons on incomparable pairs, tests its tournament for transitivity by distinct indegrees, and compares its resulting count with (3) computed independently by interval decomposition. The test passes all 873 permutations. The printed columns are \(n,n!,A_{n,1},A_{n,2}, A_{n,1}/n!\):
```
1 1 1 1 1
2 2 3 5 3/2
3 6 15 53 5/2
4 24 99 885 33/8
5 120 771 21125 257/40
6 720 6693 703105 2231/240
PASS 873 permutations
```
This is a diagnostic of exact structural identity, not an estimate used in the asymptotic proof.

## 6. Context and sources

- David Aldous and Graham Brightwell, *A Problem concerning 2-Dimensional Random Posets: notes by Aldous/Brightwell*, 2001 open-problem note, actual Subproblem 4, p. 5 and Proposition 5, p. 6. https://www.stat.berkeley.edu/~aldous/Research/OP/substructures_posets.pdf . The note gives an exponential-order upper bound with \(\beta\le3\), predicts \(\beta=1\), and separately asks about the largest coincident subset.
- Michael H. Albert, Mike D. Atkinson and Martin Klazar, *The enumeration of simple permutations*, J. Integer Seq. 6 (2003), Article 03.4.4, Theorem 5. https://arxiv.org/abs/math/0304213 . The unique substitution decomposition and asymptotic simple-permutation count are classical inputs, not new claims.
- Gallai's modular decomposition theorem and orientation refinement, e.g. Miriam Münch, Ignaz Rutter and Peter Stumpf, *Partial and Simultaneous Transitive Orientations via Modular Decompositions*, Algorithmica 86 (2024), 1263–1292, DOI 10.1007/s00453-023-01188-y, §2 and permutation diagrams Theorem 5, https://link.springer.com/article/10.1007/s00453-023-01188-y ; and McConnell–Spinrad, *Modular decomposition and transitive orientation*, Discrete Mathematics 201 (1999), 189–241, https://cs.colostate.edu/~rmm/linto.pdf .
- Peter Winkler, *Random orders of dimension 2*, Order 7 (1990), 329–339, DOI 10.1007/BF00383197 (publisher's issue date December 1990; author's bibliography lists 1991). https://link.springer.com/article/10.1007/BF00383197 . The publisher's public abstract directly confirms the labeled enumeration asymptotic already stated above, and the limiting probabilities of rigidity, unique realizability, and unique comparability orientation. The zbMATH review identifies the enumeration as Theorem 2.1; it also describes an isomorphism-class realization count. The full article is subscription-only (no open repository copy was located), so we do not make a claim about detailed overlap with its internal moment calculations. Typical structure and lower-order consequences are not asserted to be novel here. The collision problem was posed explicitly in the later May 2001 source. The main new claim is the sharp collision constant, its exceptional weighted mechanism, and the full fixed-moment theorem, subject to the scoped literature review.

Independent internal mathematical reviews by the director and two separate reviewers passed the full proof and the source-bound consequence; the exact finite diagnostic passed. Current exact-keyword and author searches, raw WRS (14,045 entries) and AIRR catalog searches, and broad own-repository searches found no matching collision asymptotic or full weighted-moment result. The closest preexisting labeled enumeration is credited above, and the inaccessible older full text is explicitly noted. This is a scoped comparison, not an exhaustive historical priority assertion. This manuscript does not claim resolution of the main largest-common-substructure conjecture, an unrestricted order-dimension generalization, or a novelty claim for the underlying classical orientation and simple-permutation decomposition theorems.
