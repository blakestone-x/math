# The path is extremal for a growing range of zero-forcing coefficients

Let \(z(G;k)\) count the zero-forcing \(k\)-subsets of a finite simple graph and \(z'(G;k)=\binom{|G|}{k}-z(G;k)\). The conjecture of [Boyer et al., Conjecture 2](https://arxiv.org/abs/1801.08910) asks if \(z(G;k)\le z(P_n;k)\) for every \(n\)-vertex graph and every \(k\). 

**Theorem.** If \(n\ge(8k)^k\) and \(k\ge1\), then \(z(G;k)\le z(P_n;k)\) for every \(n\)-vertex simple graph \(G\), without a degree or connectedness restriction. In particular every fixed coefficient is eventually extremal on the path, and the conclusion holds uniformly for every \(k\le\lfloor\log n/\log\log n\rfloor\) for all sufficiently large \(n\). This is not an all-\(n,k\) solution.

Use the path formula \(z'(P_n;k)=\binom{n-k-1}{k}\) and the leaf recurrence (Menon–Singh, [German v2, Lemmas 3–4](https://arxiv.org/html/2605.10836v2)). A binomial with nonnegative bottom and strictly smaller top is zero. The universal cases \(k=1,2\) are in the proof of German's Theorem 4.2; the \(k=3\) case is [4037](../path-extremal-triples-4037/theorem.md). [Curtis–Gan–Haddock–Lawrence–Spiro](https://arxiv.org/abs/2208.12899), Proposition 1.6, give a higher-degree dependent coefficient range but do not cover minimum degree two, leaves or arbitrary graphs in the range below. First-actor counting has an antecedent in their Lemma 3.4.

## 1. Minimum degree at least two

Suppose \(k\ge3,\ n\ge k^3\). If there is no forcing \(k\)-set the claim is immediate. Otherwise let \(h\) be the number of high vertices (degree at least three) and let \(p\) count the path components of the graph induced by degree-two vertices, including singleton paths. Fix any forcing \(k\)-set and a successful order of forces. Any such path component either contains an initial blue vertex or is first entered by a force from a high vertex. Each high vertex forces at most once, so \(p\le h+k\). Cycle components contain no high incidences. Each low path on \(s\) vertices is incident with \(s+1\) edges (including two attachments), and each cycle on \(s\) vertices with \(s\). Therefore at most \(n-h+p\le n+k\) edges touch a low vertex.

A successful \(k\)-set must have an actor on the first turn. For a low vertex to act, the initial set contains the edge to its unique blue neighbor. A high actor of degree \(d\ge3\) requires some prescribed \(d\) vertices blue (itself and all but one of its neighbors), for at most \(d\) choices. For a uniform \(k\)-set each prescribed \(d\)-set is contained with probability at most \((k/n)^d\). As \(k/n\le1/9\), the high-actor bound is at most \(3(k/n)^3\) per vertex. Hence
\[
 \frac{z(G;k)}{\binom nk}\le \frac{(n+k)k(k-1)}{n(n-1)}+\frac{3k^3}{n^2}.
\]
On the path the avoiding proportion is \(\prod_{i=0}^{k-1}(1-(k+1)/(n-i))\le (1-(k+1)/n)^k\). Keep the first two inclusion-exclusion terms for the complementary probability. The path's lower bound exceeds the previous upper bound whenever
\[
 2n\ge (k-1)(k+1)^2/2+3k^2+(k^2-1)n/(n-1).
\]
This follows from \(n\ge k^3,\ n/(n-1)\le9/8\): at \(k=3\) the upper right side is at most 52, and for \(k\ge4\) its expansion is at most \(k^3/2+(37/8)k^2<2k^3\).

## 2. Peel leaves without losing the coefficient bound

Write \(D_j(H)=z'(H;j)-\binom{|H|-j-1}{j}\). For a leaf \(x\) adjacent to \(v\), the published leaf recurrence and Pascal give
\[
 D_j(H)\ge D_j(H-x)+D_{j-1}(H-\{x,v\}).
\]
A forest is path-extremal by the known tree/distance-hereditary theorem. Isolates and twin pairs are forts of size one or two. Thus for such graphs at orders used below, \(D_j(H)\ge\binom{|H|-3}{j-1}\) for \(j\ge2\): any set avoiding the fort is nonforcing, and \(\binom{|H|-2}{j}-\binom{|H|-j-1}{j}\ge\binom{|H|-3}{j-1}\). A cyclic graph has \(D_1=2\), since one initial vertex can force only on a path and a path of order at least two has two such starts.

Induct on \(k\ge4\), using \(N_{k-1}=(8(k-1))^{k-1}\) as a sufficient order for every smaller coefficient. Put \(A=\max(k^3,N_{k-1}+2)\) and \(B=2A+2\). The 2-core is the subgraph of minimum degree two obtained by repeatedly deleting vertices of degree below two. An empty core is a forest. If the core order \(m\) is at least \(A\), delete leaves until reaching the core, or an isolate or twins. At each deletion the smaller-coefficient term is nonnegative at order at least \(A-2\); the core case follows by Section 1, and the isolate/twins case follows by its fort.

If \(0<m<A\), let \(H\) be any graph with this core order and order \(t>B\). Unless it has isolates or twins, some leaf \(x\) has neighbor \(v\) outside the core. Indeed outside-core components are trees attached by at most one edge to the core; a cycle or two attachments would put a cycle or a connecting path of minimum degree two into the core. A nontrivial outside tree (attached or detached) has a leaf whose neighbor is outside, by taking a deepest leaf or by taking any leaf of a detached tree. Otherwise the exterior consists only of singleton leaves attached to core vertices, at most one per vertex since two would be twins. That gives \(t\le2m\), a contradiction. Deleting \(x\) or both \(x,v\) leaves the 2-core intact, since only outside-core vertices were deleted and deletion cannot create a larger core.

For all graphs with nonempty core of order less than \(A\), simultaneously for \(2\le j\le k\) and \(t\ge B-1\), the lower bounds are
\[
 \begin{aligned}
 D_j(H)&\ge\binom{t-B-j+2}{j-1} &&(2\le j<k),\\
 D_k(H)&\ge-\binom{B-k-1}{k}+\binom{t-B-k+2}{k-1}. &&
 \end{aligned}
\]
At \(t=B-1,B\) the growing terms are zero. For \(j<k\) use the induction hypothesis in \(k\); at \(j=k\) the trivial lower bound suffices. For \(t>B\), an isolate or twins gives the displayed bounds directly since \(t-3\ge t-B-j+2\). Otherwise choose the outside leaf as above. The two recursion terms with orders \(t-1,t-2\) add the growing binomials by Pascal. If \(j=2\), use \(D_1(H-\{x,v\})=2\ge1\), giving the required unit increment. If a binomial top here is negative, the claimed growing term is zero and the two available lower bounds already suffice. This proves the simultaneous bounds by induction on \(t\).

Finally \(N_{k-1}\ge k^3\) for \(k\ge4\), so \(B=2(8k-8)^{k-1}+6\le(8k-1)^{k-1}\): in the ratio, the constant, linear and quadratic terms give at least \(1+7/8+(49/128)(1-1/(k-1))>2\), and the excess times \((8k-8)^{k-1}\) is greater than six. For \(n\ge(8k)^k\),
\[
 n-(8k-1)^k\ge k(8k-1)^{k-1}\ge B+2k-4.
\]
Consequently the smallest numerator factor in \(\binom{n-B-k+2}{k-1}\) is at least \((8k-1)^k\). The binomial is at least \(B^k/(k-1)!\), which dominates \(\binom{B-k-1}{k}\), proving \(D_k\ge0\). For large \(n\), \(k\le\log n/\log\log n\) implies \(8k\le\log n\), hence \(k\log(8k)\le\log n\). \(\square\)

The low-path count is specific to having a successful forcing set and does not classify the extremizers. The quantitative order cutoff is sufficient, not claimed optimal. Exact small coefficients outside the published all-order cases and the full conjecture remain subjects for further work.

**Audit and references.** Independently reconstructed the low-path bound, both core regimes, the two boundary steps of the Pascal recursion and the explicit threshold. The check.cjs file replays integer inequality guards; the proof is analytic. No external review or priority claim. A computation-free short-order base for the earlier triple theorem is [Ufferman–Swanson, Theorem 2](https://arxiv.org/abs/2202.03821), which supplies a failed set of at least three at order seven. The same theorem already implies the coefficient-four comparison at order nine. Forest path extremality also follows from the known Menon–Singh outerplanar theorem as cited in German.
