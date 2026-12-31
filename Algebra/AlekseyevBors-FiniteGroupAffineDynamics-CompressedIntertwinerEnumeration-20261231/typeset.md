# Counting all set-map intertwiners between finite-group affine dynamics by height compression

Blake Stone — December 31, 2026

## Abstract

Alekseyev's recent arithmetic enumeration of \(f(ax)=af(x)\) on \(\mathbb Z/n\mathbb Z\) treats prime multipliers and a balanced squarefree composite family; the unbalanced case requires a nonconstant tree-extension count. We give an exact height-compressed recurrence that handles every multiplier, and more generally counts all set maps \(f:G\to J\) intertwining arbitrary affine maps on arbitrary finite groups (not necessarily abelian, and \(f\) need not be a group homomorphism). The inputs are just the successive image-size ratios and periodic-point counts. With image stabilization depths \(H,K\), the tree-extension computation requires \(O((H+1)(K+1))\) integer arithmetic operations and exponentiations, rather than a table indexed by all pairs of group elements. For self-intertwiners we also prove that the elementary independent-choice bound is attained if and only if the nontrivial image-size ratios are all equal. This gives an exact characterization of when the regular-tree formula survives outside the previously treated arithmetic cases. The underlying rigid-procreation structure of group dynamics and the general functional-digraph homomorphism recurrence are established antecedents; our contribution is their compressed arithmetic enumeration, sharp equality criterion and affine heterogeneous formulation.

## 1. Setup and existing results

For a finite nonempty set \(X\) and a self-map \(A:X\to X\), put \(I_j=A^j(X)\), \(I_0=X\). Let \(H\) be the smallest nonnegative integer with \(I_H=I_{H+1}\), and write \(U=I_H\). The restriction \(A:U\to U\) is a permutation. The points of \(U\) are exactly the periodic points of \(A\). All other points have a well-defined finite incoming height
\[
h_A(x)=\max\{j:x\in I_j\}\in\{0,\ldots,H-1\}.
\]
For periodic points write \(h_A(x)=\infty\). This is incoming height, not the number of forward iterations needed to reach a cycle. If \(x\notin U\), its incoming subtree has height exactly \(h_A(x)\): any chain of predecessors has length at most that height, and a chain of that length exists by the definition of \(I_j\). No cycle can occur in such a chain, and paths to a nonperiodic vertex form a rooted tree, as every vertex has a single outgoing edge.

Call \(A\) image-regular if every map \(A:I_j\to I_{j+1}\) has constant fiber cardinality \(a_j=|I_j|/|I_{j+1}|\). In particular \(a_j\) is a positive integer. We set \(a_H=1\); all subsequent ratios equal 1. For every image-regular map the sequence is nonincreasing: for \(j<H\), choose a point of \(I_{j+2}\) (interpreting \(I_{H+1}=U\)); its \(a_{j+1}\) preimages in \(I_{j+1}\) are among its \(a_j\) preimages in \(I_j\). Strict shrinkage of the image chain before stabilization implies \(a_j\ge2\) for \(j<H\).

Our examples are left-affine maps \(A(x)=c\phi(x)\) on a finite group \(G\), where \(c\in G\) and \(\phi:G\to G\) is an endomorphism. Inductively
\[
A^j(x)=c_j\phi^j(x),\qquad c_0=1,\quad c_{j+1}=c\phi(c_j).
\]
Thus \(I_j=c_j\phi^j(G)\). Restricting \(A\) to this coset gives \(A(c_j y)=c_{j+1}\phi(y)\) for \(y\in\phi^j(G)\). Every fiber has cardinality
\[
a_j=|\ker\phi\cap\phi^j(G)|=\frac{|\ker\phi^{j+1}|}{|\ker\phi^j|}.
\tag{1}
\]
The final identity follows from the size of the images of the powers of \(\phi\). Hence all affine maps on finite groups are image-regular. The same observations apply to right-affine maps by rewriting \(\phi(x)c=c(c^{-1}\phi(x)c)\). The proof requires no commutativity assumptions. In particular the ratios and stabilization depth are independent of the translating element \(c\).

The relevant prior structural result is Bors, *On the dynamics of endomorphisms of finite groups*, arXiv:1409.3756v3, Theorems 1, 3 and 4. Theorem 3 gives rigid procreation (the universal incoming-branch profile), and Theorem 4 expresses the profile through successive kernels. Bors's Remark after Theorem 3 explicitly notes that the graph isomorphism type is determined by this profile and the periodic fixed-point counts. There is no claim here to rediscover that structural classification. A later treatment of affine finite-group state spaces is cited below. On the counting side, general digraph homomorphisms of functional graphs and their interpretation as commuting maps go back to Daugulis and others. In particular Alekseyev, arXiv:2611.19668, Theorem 4.1 gives the generic two-vertex subtree recurrence and Lemma A.9 its \(O(|X||Y|)\) arithmetic complexity. We compress that recurrence explicitly using image-regularity; all structural and graph-counting antecedents are credited.

## 2. Exact height-type predecessor multiplicities

For another image-regular map \(B:Y\to Y\), use \(J_j=B^j(Y)\), stabilization depth \(K\), periodic set \(V=J_K\), ratios \(b_j\), \(b_K=1\) and incoming height \(h_B\). The case \(K=0\) means that \(B\) is a permutation. We prove the following universal count for \(B\); it holds identically for \(A\) with its own data.

If \(y\) has finite height \(l\), the number of its preimages of height at least \(t\) (including periodic preimages if they existed) is
\[
|\{z\in J_t:Bz=y\}|=
\begin{cases}
b_t,&0\le t<l,\\
0,&t\ge l.
\end{cases}
\tag{2}
\]
Indeed this is the fiber of \(B:J_t\to J_{t+1}\), and it is nonempty precisely when \(y\in J_{t+1}\). If \(y\) is periodic, the corresponding count is \(b_t\) for \(0\le t\le K\); at \(t=K\) there is exactly one periodic predecessor. Subtraction of successive counts gives the number \(N^B_{l,t}\) of predecessors of exact height \(t\):
\[
N^B_{l,t}=\begin{cases}
b_t-b_{t+1},&0\le t<l-1,\\
b_{l-1},&t=l-1\ge0,\\
0,&\text{otherwise},
\end{cases}\qquad (l<\infty).
\tag{3}
\]
There is no periodic predecessor of a nonperiodic point. For a periodic \(y\) these counts become
\[
N^B_{\infty,t}=b_t-b_{t+1}\ (0\le t<K),\qquad N^B_{\infty,\infty}=1.
\tag{4}
\]
Equations (2)–(4) directly prove that all incoming subtrees rooted at finite-height vertices of a fixed height are isomorphic as rooted trees, by induction on height. They also prove that after deleting edges joining periodic vertices, every periodic vertex has an isomorphic attached rooted tree, whose nonperiodic children have the counts in (4). No choices of individual preimages or group elements enter these statements.

## 3. Compressed intertwiner count

Let \(F_{h,l}\) count maps of the incoming subtree rooted at a source vertex of finite height \(h\) into the functional graph of \(B\), sending its root to a chosen target vertex of height \(l\in\{0,\dots,K-1,\infty\}\), and preserving every directed edge of that subtree. These maps are arbitrary set maps, not necessarily injective. By induction the count is independent of the chosen source and target vertices of the displayed heights. If \(H=0\), no such finite-height table is needed.

For all target heights set \(F_{0,l}=1\). Define the child-extension sums
\[
S_{h,l}=\sum_{t\in\{0,\ldots,K-1,\infty\}} N^B_{l,t}F_{h,t}
\tag{5}
\]
and for \(1\le h<H\),
\[
F_{h,l}
=\left(\prod_{j=0}^{h-2} S_{j,l}^{a_j-a_{j+1}}\right)S_{h-1,l}^{a_{h-1}}.
\tag{6}
\]
A product over an empty set is 1, and \(0^0=1\). To prove (6), a source child of height \(j\) must map to some predecessor of the target root. Given a predecessor of height \(t\), there are \(F_{j,t}\) choices for that child's whole subtree. Summing gives (5). Because the source child subtrees are disjoint and no injectivity constraint is imposed, they may be mapped independently, including to identical target vertices. Multiplying their extension counts with the multiplicities (3) for \(A\) gives (6). In particular a source tree edge is allowed to map to a target cycle edge: the term \(F_{h,\infty}\) in (5) for \(l=\infty\) counts exactly this option.

Put
\[
D_{A,B}=\prod_{j=0}^{H-1} S_{j,\infty}^{a_j-a_{j+1}}.
\tag{7}
\]
This is 1 if \(H=0\). By the same disjoint-subtree argument, an arbitrary map of one periodic source vertex to a fixed periodic target vertex has exactly \(D_{A,B}\) extensions to the nonperiodic vertices attached to that source vertex. The factor is the same for all periodic target vertices, regardless of their cycle lengths.

Write \(c_e(A)\) for the number of cycles of \(A\) of exact length \(e\), and \(P_B(e)=|\{y:B^ey=y\}|\). We have the exact formula
\[
\boxed{
|\{f:X\to Y:fA=Bf\}|=
D_{A,B}^{|U|}\prod_{e:\ c_e(A)>0}P_B(e)^{c_e(A)}.
}
\tag{8}
\]
For a source cycle of length \(e\), fix one listing in its directed order, starting at a selected vertex \(x\). Its image is determined by the image \(y=f(x)\), and the restriction is allowed exactly when \(B^ey=y\). There are \(P_B(e)\) choices. The image of any periodic source vertex is periodic. Each of the \(|U|\) source cycle vertices has independent nonperiodic attached-tree extensions of count (7), proving (8). No division by \(e\) is made in counting the choices of image for a cyclic source vertex; the division appears only in the count of cycles. In particular formula (8) correctly yields zero if every possible target cycle choice fails for some source cycle. Since (7) includes the periodic predecessor at each step, \(D_{A,B}\ge1\) independently of the cycle compatibility.

If \(P_A(d)=|\{x:A^dx=x\}|\), then
\[
c_e(A)=\frac1e\sum_{d\mid e}\mu(e/d)P_A(d)
\tag{9}
\]
by Möbius inversion of \(P_A(d)=\sum_{e\mid d}e\,c_e(A)\). It suffices to specify periodic counts for divisors of the order of the permutation on \(U\). This separates the periodic cycle arithmetic completely from the nonperiodic tree arithmetic. Those counts are separate inputs; we do not assert that finding the order, factoring it, or obtaining all the periodic-point counts has polynomial bit complexity for arbitrary representations.

## 4. Quadratic-in-depth arithmetic and linear working storage

We make the compression explicit. All \(S_{h,l}\) for a fixed \(h\) can be computed in one forward scan of target heights by the formulas
\[
\begin{aligned}
S_{h,0}&=0 &&(K>0),\\
S_{h,l}&=\sum_{t=0}^{l-2}(b_t-b_{t+1})F_{h,t}
+b_{l-1}F_{h,l-1} &&(1\le l<K),\\
S_{h,\infty}&=F_{h,\infty}+\sum_{t=0}^{K-1}(b_t-b_{t+1})F_{h,t}.
\end{aligned}
\tag{10}
\]
For \(K=0\) only the third formula exists, giving \(S_{h,\infty}=F_{h,\infty}\). Maintain a prefix sum to evaluate the first finite-height sum in (10), then reuse it for the last formula. For each target height \(l\), maintain a product
\[
M_{h,l}=\prod_{j=0}^{h-1} S_{j,l}^{a_j-a_{j+1}},\qquad M_{0,l}=1.
\]
At step \(h\), having \(F_{h,l}\) and \(M_{h,l}\), compute \(S_{h,l}\) by (10) and set
\[
F_{h+1,l}=M_{h,l}S_{h,l}^{a_h},\qquad
M_{h+1,l}=M_{h,l}S_{h,l}^{a_h-a_{h+1}}.
\tag{11}
\]
Only compute \(F_{h+1,l}\) if \(h+1<H\); a final product update gives \(D_{A,B}=M_{H,\infty}\). Thus the tree calculation requires \(O((H+1)(K+1))\) integer additions, multiplications and integer exponentiations and \(O(K+1)\) working integers, given the image-ratio arrays and their lengths. These bounds count exponentiation as a primitive, or use ordinary repeated squaring to incur at most an additional logarithmic factor in the largest ratio. They are arithmetic-operation bounds, not unit-cost assumptions about the bit lengths of the resulting very large counts. The number of source cycle-length types contributes separately to the cost of (8).

Every \(a_j>1\) before stabilization, so \(H\le\log_2|X|\), and similarly for \(K\). In contrast, Alekseyev's generic recurrence (Theorem 4.1 and Lemma A.9 of arXiv:2611.19668) uses a table with \(|X||Y|\) vertex pairs; it does not exploit the height-profile quotient. Equation (11) isolates a short exact integer expression for the regular tree contribution without enumerating any of the vertices or regular trees.

## 5. The exact boundary of the independent-branch formula

Consider self-intertwiners \(B=A\), and put \(N=|X|\), \(m=|U|\). If \(H=0\), all points are periodic and the branch factor is 1. Suppose \(H>0\), and put \(d=a_0\).

**Theorem.** The tree factor in (8) satisfies
\[
D_{A,A}^{m}\le d^{N-m}.
\tag{12}
\]
Equality holds if and only if \(a_0=a_1=\cdots=a_{H-1}\).

**Proof.** Once images of the periodic source vertices are fixed compatibly, assign the remaining source vertices in any order in which their parents already have images. There are either \(d\) or zero choices for each assignment: all nonempty fibers \(A^{-1}(z)\) have size \(d\). The upper bound follows. If all nontrivial ratios equal \(d\), every finite-height \(h\ge1\) source vertex has exactly \(d\) children of height \(h-1\), with no other children, by (3); every cycle root has \(d-1\) nonperiodic children of height \(H-1\) and a unique periodic predecessor, by (4). In every partial tree assignment to a target periodic root, the image of a nonperiodic source vertex of height \(h\) must have height at least \(h\), since if its parent has image height at least \(h+1\), each predecessor is either periodic or of height at least \(h\). Starting at the periodic root, the assertion follows by induction in this assignment order. All parent images therefore admit exactly \(d\) predecessors whenever a source child is to be assigned. Every vertex supplies \(d\) independent choices, proving equality.

Conversely, if the nontrivial ratios are not constant, choose \(j<H-1\) with \(a_j>a_{j+1}\). A target cycle root has a nonperiodic predecessor of exact height \(j\) by (4). The source root has a child of height \(H-1\) because \(a_{H-1}>1=a_H\). Mapping that source child to the target predecessor of height \(j\) is one permitted first-edge choice, but no full extension exists: the child's subtree contains an incoming directed path of length \(H-1>j\), while its image vertex admits no incoming path of that length. This is a failed nonzero branch of the successive-choice enumeration; choose the specified source child first. All other branches have at most \(d\) choices at subsequent steps, so the strict inequality holds for the tree-extension count at each periodic root. This argument requires only that the source and target maps coincide, not that they are group endomorphisms. \(\square\)

## 6. Arithmetic specialization: every modulus and multiplier, including affine maps

For \(A:x\mapsto ax\bmod n\), write \(n=km\), where \(k\) is the product of the full prime-power factors of \(n\) whose primes divide \(a\), and \(m\) is coprime to \(a\). The multiplication map on the \(m\) factor is a permutation and on the \(k\) factor eventually zero. Thus \(m=|U|\) and
\[
|\ker A^j|=\gcd(n,a^j),\quad a_j=\frac{\gcd(n,a^{j+1})}{\gcd(n,a^j)},\quad
P_A(e)=\gcd(n,a^e-1)=\gcd(m,a^e-1).
\tag{13}
\]
The equality uses \(e\ge1\). For \(a\ne0\) the depth is
\[
H=\max_{p\mid\gcd(a,n)}\left\lceil\frac{v_p(n)}{v_p(a)}\right\rceil,
\]
where the maximum over an empty set is 0. Formulae (8)–(11) now count \(f(ax)=af(x)\) on every modulus with a finite explicit arithmetic recurrence. If \(a=0\), and \(n>1\), \(A\) is constant and \(H=1\), \(a_0=n\); the formula gives \(n^{n-1}\). For \(n=1\), the count is 1. No primality or squarefreeness restriction is required.

When \(H\ge2\), the balance criterion of §5 becomes
\[
v_p(n)=H\,v_p(a)\quad\text{for every }p\mid\gcd(a,n).
\tag{14}
\]
Indeed the \(p\)-power exponent of \(a_j\) is \(\min\{v_p(a),\max(v_p(n)-j\,v_p(a),0)\}\). If the ratios are constant, all common prime contributions have constant exponent. For \(H\ge2\) this forces first \(v_p(n)\ge 2v_p(a)\), and then \(v_p(n)\ge H v_p(a)\) by the last ratio. The reverse inequality follows from the definition of \(H\). Conversely (14) makes the ratios constant immediately. When \(H=1\) equality in (12) always holds. For \(H=0\) the tree factor is empty. In particular the squarefree balanced cases in Alekseyev's Theorems 7.4 and 7.5 are recovered, and (14) includes nonsquarefree multipliers with proportionate prime-power valuations.

For the affine cyclic map \(x\mapsto ax+c\bmod n\), the same image ratios apply. Iteration gives \(A^e(x)=a^e x+c\sum_{j=0}^{e-1}a^j\). Let \(g=\gcd(n,a^e-1)\). Then \(P_A(e)=g\) if \(g\mid c\sum_{j=0}^{e-1}a^j\) and \(P_A(e)=0\) otherwise. This follows from the elementary linear congruence for fixed points; no division by \(a-1\) is necessary. Hence (8) applies just as explicitly to intertwiners between different cyclic affine maps on possibly different moduli. They need not share multiplier, translation, modulus, or cycle periods. If the source and target have no compatible cycle, formula (8) automatically returns zero.

As an independent computational diagnostic, the exact recurrence was compared with complete enumeration of all intertwining maps for every ordered pair of cyclic affine maps \(x\mapsto ax+c\) on moduli from 1 to 5 inclusive, with all residues \(a,c\). There are \(1^2+2^2+3^2+4^2+5^2=55\) such source or target maps. All 3,025 pairwise counts agreed exactly using integer arithmetic. This finite test is not needed for the proof.

## 7. Sources and scope

1. Max A. Alekseyev, *Counting Finite Maps through Functional Digraphs and Fibers*, arXiv:2611.08674, https://arxiv.org/pdf/2611.08674. Theorems 7.4–7.5 handle the balanced squarefree setting. Section 7 concludes that in the unbalanced case the extension count depends on the attached rooted-tree shapes, including possible tree edges mapping to cycle edges (printed p. 26). Our formulas (3)–(11) make precisely that contribution explicit by compressing these shapes to incoming heights.
2. Max A. Alekseyev, *Enumerating Solutions to Type (2,3) Composition Identities of Finite Endofunctions*, arXiv:2611.19668, https://arxiv.org/pdf/2611.19668. Theorem 4.1 and Lemma A.9 establish the generic homomorphism recurrence and \(O(|X||Y|)\) arithmetic bound; (8) and (11) are its regular-image compressed specialization, not a claim of first general homomorphism counting.
3. Alexander Bors, *On the dynamics of endomorphisms of finite groups*, arXiv:1409.3756v3, https://arxiv.org/pdf/1409.3756; Journal record at https://doi.org/10.1007/s00200-016-0304-9. Theorems 1, 3, 4 and the Remark after Theorem 3 give the group-theoretic graph structure, rigid procreation and kernel-ratio description used here.
4. Peteris Daugulis, *Graph Structure of Commuting Functions*, arXiv:1407.6035v2, https://arxiv.org/pdf/1407.6035, establishes the reduction to functional graph homomorphisms and general finite counting.
5. Claudio Qureshi and Daniel Panario, *Rédei actions on finite fields and multiplication map in cyclic group*, SIAM J. Discrete Math. 29 (2015), 1486–1503, https://doi.org/10.1137/140993338. Arithmetic multiplication-map tree structures are antecedents explicitly cited by Alekseyev.
6. Ben-Eben de Klerk and Johan H. Meyer, *Functional graphs of abelian group endomorphisms*, Discrete Math. 345 (2022), article linked at https://www.sciencedirect.com/science/article/pii/S0012365X21004040. Theorem 2.8 gives the common attached tree on the cyclic component; subsequent sections describe nilpotent tree data.
7. The recent EMS Memoirs *Functional Graphs of Generalized Cyclotomic Mappings of Finite Fields* (https://ems.press/content/book-files/51678?nt=1), §2.1, treats affine maps on arbitrary finite groups and the graph product structure. These are structural antecedents, not first affine graph claims.

The theorem counts arbitrary underlying set maps intertwining two fixed maps, not group homomorphisms, automorphisms, injective maps, or maps preserving additional structure. Its principal contribution is the exact compressed arithmetic tree-extension count for all image-regular maps, including all finite-group affine maps, and the necessary-and-sufficient independent-branch criterion.