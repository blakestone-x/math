# Signless and distance-signless spectral multiplicities on all cographs

Blake Stone — January 2, 2027.

## Abstract

We establish a uniform multiplicity bound for the nonlocal signless and distance signless Laplacian eigenvalues of arbitrary cographs, addressing the general multiplicity clause of Manna–Mandal–Tura Open Problem 14.4. For every cograph of Dilworth number \(\nabla\) and every real rank-one shift \(Q+sJ\), the multiplicity of any eigenvalue in the canonical twin quotient is at most \(2\nabla\); for noninteger eigenvalues it is at most \(\nabla\). The same bounds hold for the corresponding full nonlocal eigenvalues, and for the distance signless Laplacian of connected cographs. An exact refined bound involves the number of highest resonant nodes in the cotree. The constant two is optimal uniformly, by the previously refuted Mandal–Manna example on the width-one antiregular graph. The proof represents the quotient kernel by a signed tree equation for cumulative potentials on the internal cotree, with Dirichlet deletion at integer resonance levels. The resonant nodes are an antichain except for a precise adjacent-terminal degeneracy. It applies to all branching cotrees, rather than only the C-graph or threshold creation sequences. We do not assert the stronger \(\nabla+1\) bound outside the C-class or settle the other interval and characterization clauses of Open Problem 14.4.

## 1. Statements and scope

Let G be a finite nonempty simple cograph, \(Q=\operatorname{diag}(d_v)+A\) its signless Laplacian, and J its all-ones matrix. Write \(M_s=Q+sJ\) for any real s. The canonical twin partition comprises classes of vertices with equal outside neighborhoods, paired with identical internal adjacency type (a clique or an independent set). Its quotient \(\mathcal B_s\) is the action on vectors constant on each full twin class. It is similar to a real symmetric matrix using the positive class sizes. We call \(\lambda\) an actual local value if it is the scalar of \(M_s\) on a nonzero cell-supported sum-zero subspace. These local values are integers \(d_i-\delta_i\), where \(\delta_i=1\) for a clique twin class and 0 for an independent one, with class size at least two. The other eigenvalues, called nonlocal, have exactly their quotient multiplicities. This usage does not discard a nominal local expression at a singleton class of dimension zero.

Let \(\nabla(G)\) be the Dilworth number of G, i.e. the largest antichain size for the vicinal preorder \(u\preceq v\) if \(N(u)\subseteq N[v]\).

**Theorem.** For every cograph G, real s and eigenvalue \(\lambda\) of the canonical quotient,
\[
 \operatorname{mult}_{\mathcal B_s}(\lambda)\le2\nabla(G),
 \qquad
 \operatorname{mult}_{\mathcal B_s}(\lambda)\le\nabla(G)
                                      \quad(\lambda\notin\mathbb Z).
                                                                      \tag{1}
\]
If G has at least two vertices, there is the refined bound
\[
       \operatorname{mult}_{\mathcal B_s}(\lambda)
            \le \nabla(G)+R_\lambda,                                \tag{2}
\]
where \(R_\lambda\le\nabla(G)\) counts the highest resonant internal nodes, precisely defined in Section 3. This bound depends on the cotree and \(\lambda\), but not on s. It applies at local integer values too, as a bound on the quotient, not on their potentially large additional local multiplicities.

For every nonlocal eigenvalue of Q, or of \(D^Q=\operatorname{diag}(\operatorname{Tr}_v)+D\) on connected cographs, the respective full multiplicity satisfies (1)–(2), with the parameter/eigenvalue conversion for \(D^Q\) in Section 5. Full noninteger eigenvalues require no local exception. In particular every connected or disconnected threshold graph has quotient multiplicity at most two at every shift and every eigenvalue, and each noninteger eigenvalue is simple. Here threshold graphs have width one. The coefficient two multiplying the width in the universal first inequality (1) cannot be replaced by any smaller constant, because of the prior width-one sharp example. We make no assertion that this bound is attained for every prescribed width.

Manna–Mandal–Tura [MMT, printed pp.22–23, Open Problem 14.4] ask for intervals, multiplicity bounds and cospectrality for the signless Laplacian of cographs and C-graphs, including its nonlocal part. The present theorem supplies a general multiplicity bound, simultaneously for every real rank-one shift. Their separate distance-signless Conjecture 10.10 / Mandal–Manna Conjecture 5.5 concerns the narrower C-graphs and was refuted in exact Lean prior [O]. Our preceding C-graph theorem [C] strengthens the general (1) to \(\nabla+1\) on that class and gives an exact integer collision profile of its paths. We do not republish the refutation, the earlier semiseparable path determinants, or that stronger C-graph theorem here. The general cotree potential transform and branching sensor bound are the new ingredients. The classical adjacency and distance multiplicity bounds of Ghorbani and Lou–Lin concern different matrices; in the latter the admissible diagonal potentials cannot simply be replaced by arbitrary degree shifts.

## 2. Canonical cotree, twin classes and the width

For n≥2, take the canonical alternating cotree of G: each internal node represents union (label \(\delta_U=0\)) or join (label \(\delta_U=1\)), with at least two children, labels alternating along edges between internal nodes. The leaves are the vertices of G. Two distinct leaves are adjacent precisely when their lowest common ancestor has join label. We write \(N_U\) for the number of original leaves descended from an internal node U, and \(\alpha_U\ge0\) for its number of direct leaf children. Delete the original leaves to form the rooted tree \(\mathcal I\) of internal nodes. Its terminal nodes (no internal children) have \(\alpha_U=N_U\ge2\). For a nonterminal node with exactly one internal child, \(\alpha_U\ge1\). If \(\alpha_U=0\), it must have at least two internal children.

The canonical twin classes are exactly the nonempty groups of direct leaf children of a common internal node. One direction follows immediately from lowest common ancestors and the common label inside that group. For the converse, let two leaves have lowest common ancestor U. If one leaf x is not a direct child of U, its internal child subtree above x has opposite label to U. A leaf z in another branch of that internal child has adjacency to x opposite to its adjacency to the other original leaf; this contradicts their outside-neighborhood equality. The same holds for the other leaf. Thus they are twins only when both are direct children of U. This proves the assertion, including both clique and independent twins, and singleton classes when there is only one direct child leaf.

We also have the exact purely combinatorial identity
\[
              \nabla(G)=\#\{\text{terminal vertices of }\mathcal I\}.
                                                                      \tag{3}
\]
Indeed for a disjoint union, nonisolated vertices in distinct connected components are incomparable in the vicinal relation: a neighbor in their own component cannot belong to the other's closed neighborhood. Isolated vertices are comparable with all vertices. Thus if at least one nontrivial component exists, the width is the sum of the widths of the nontrivial connected components; if none exist it is one. Complement reverses the vicinal preorder, since on distinct u,v the relation is equivalent to \(N(u)\setminus\{v\}\subseteq N(v)\setminus\{u\}\). So the same width computation for join follows by complementing each summand and applying the union rule. In the canonical cotree, the nonleaf children of a union node are connected (join-rooted), while isolated direct leaf children contribute no extra width. At a join node, complement gives exactly the same situation with its children complemented. Therefore a node's width is the sum of the widths of its internal children if at least one exists, and otherwise equals one. Induction yields (3). This classical cotree width rule was also used for the more special creation sequences in [C]. We include it to establish its precise general form for the present proof.

In particular every graph of width one has an internal cotree which is a single root-to-terminal chain, the standard threshold construction (successively adjoining isolated or universal vertices in the prefix, reversing the root-to-leaf order). Conversely any ordinary threshold graph has this chain. For n=1 the quotient is simply the one-by-one scalar s and the theorem follows directly with \(\nabla=1\); we henceforth take n≥2.

## 3. Degrees and resonances in the internal tree

For every internal node U, define its external degree contribution
\[
  e_U=\sum_{\substack{A\text{ strict ancestor of }U\\\delta_A=1}}
                    (N_A-N_{A_U}),
\]
where \(A_U\) is the child of A containing U. At each direct leaf of U the degree is \(d_U=e_U+\delta_U(N_U-1)\): outside U a leaf sees exactly the siblings at join ancestors, and inside U a direct leaf is adjacent to every other leaf when \(\delta_U=1\), and to none when \(\delta_U=0\). Put
\[
                         z_U=e_U+\delta_U(N_U-2).                    \tag{4}
\]
These are integers defined even when \(\alpha_U=0\); when \(\alpha_U>0\), \(z_U=d_U-\delta_U\) is its cell-supported sum-zero scalar. The action of \(sJ\) vanishes on such sum-zero vectors. All actual local values are therefore the \(z_U\) for which \(\alpha_U\ge2\). The full Euclidean space decomposes orthogonally into the cell-supported sum-zero subspaces and the block-constant subspace, each invariant under \(M_s\).

At a proposed spectral value \(\lambda\), call an internal node U resonant if \(\alpha_U>0\) and \(z_U=\lambda\). A highest resonant node is a resonant node with no resonant ancestor. Denote their number by \(R_\lambda\). The highest resonances form an antichain in the rooted tree, so each can be assigned a distinct descendant terminal node of \(\mathcal I\). In view of (3), \(R_\lambda\le\nabla(G)\). If \(\lambda\) is noninteger, there are none.

The following sharper information about subordinate resonances is important for counting sensor costs.

**Lemma.** If a resonant U is an ancestor of another resonant V, then V is a direct child of U, is terminal in \(\mathcal I\), and has exactly \(N_V=2\) original leaves (hence \(\alpha_V=2\)). In particular at a nonlocal spectral value all resonant nodes form an antichain.

Proof. Along each parent-to-internal-child edge \(A\to B\),
\[
             e_B-e_A=\delta_A(N_A-N_B),\qquad N_A-N_B>0.              \tag{5}
\]
The strict inequality holds because an original internal node has at least two children, each with positive leaf count. If U,V are distinct comparable union nodes, their path includes an edge out of a join node by alternating labels, so \(e_V>e_U\), hence \(z_V>z_U\). If both are join nodes, then
\[
 z_U-z_V=(N_U-N_V)-(e_V-e_U)
        =\sum_{\substack{A\to B\ {\rm on\ path}\\\delta_A=0}}
                                     (N_A-N_B)>0.
\]
Thus comparable equal-label nodes cannot both be resonant.

If U is union and V is join, \(z_V-z_U=e_V-e_U+N_V-2\ge0\), since \(N_V\ge2\). Equality requires \(N_V=2\) and no join-parent edge on their path, so, by alternating labels, V must be the direct child of U. If U is join and V is union, similarly
\[
 z_U-z_V=N_V-2+\sum_{\substack{A\to B\ {\rm on\ path}\\\delta_A=0}}
                                         (N_A-N_B)\ge0,
\]
with equality again forcing \(N_V=2\) and no intervening union-parent edge, hence V direct child. An internal node of leaf count two has exactly its two original leaf children and no internal children, so this is a terminal node with \(\alpha_V=2\). At a nonlocal \(\lambda\), by definition no such resonant V with \(\alpha_V\ge2\) exists. This proves the lemma.

Thus all resonances consist of the pairwise incomparable highest nodes, possibly accompanied by some immediate terminal children of those highest nodes. No other descendant resonance pattern occurs. This is stronger than an unqualified count of at most two resonances on each path; it is the precise fact needed for the forest deletion bound below.

## 4. A signed tree representation of the quotient kernel

Fix real s and \(\lambda\). We work with cell-constant vectors in the kernel of \(M_s-\lambda I\), identifying them with the quotient kernel. Let \(f_U\) be the coordinate common to all direct leaves at U when \(\alpha_U>0\); no f-coordinate exists when \(\alpha_U=0\). Define
\[
 S_U=\sum_{\substack{v\text{ leaf}\\v\text{ below }U}} f(v),
 \qquad S_U=\alpha_U f_U+\sum_{V\text{ internal child of }U}S_V,
                                                                      \tag{6}
\]
where the first term is interpreted as zero if there is no f-coordinate. Let \(W_U\) be the external adjacency subtotal, using the same join-ancestor sibling groups as \(e_U\) but summing coordinates in the vector instead of counting vertices. Equivalently if U has internal parent P,
\[
            W_U=W_P+\delta_P(S_P-S_U),\qquad W_{\rm root}=0 .
\]
Introduce the scalar potential
\[
                    T_U=W_U+\delta_U S_U+s S_{\rm root}.            \tag{7}
\]
For every nonroot U with internal parent P put \(\varepsilon_U=\delta_U-\delta_P\in\{1,-1\}\). The definitions telescope exactly:
\[
 T_U-T_P=\varepsilon_U S_U,\qquad
 S_U=\varepsilon_U(T_U-T_P),\qquad
 T_{\rm root}=(\delta_{\rm root}+s)S_{\rm root}.                      \tag{8}
\]
For a direct leaf at U, its inside adjacency contribution is \(\delta_U(S_U-f_U)\), and its diagonal degree term is \(d_U f_U\). The eigenvector equation is therefore precisely
\[
                     (z_U-\lambda)f_U+T_U=0\qquad(\alpha_U>0).       \tag{9}
\]
These are equalities of real coordinates; complex kernels have the same dimension because all matrices are real.

At a nonresonant node with \(\alpha_U>0\), solve (9) for \(f_U=-T_U/(z_U-\lambda)\). A node with \(\alpha_U=0\) has no equation (9), and by convention contributes zero to the eliminated term below. At a resonant node (9) forces \(T_U=0\). Its f-coordinate will instead be determined by mass balance (6) once the S-coordinates are known. Thus the resonant node acts as a Dirichlet deletion for the remaining T-system, not as an extra unconstrained degree of freedom.

Explicitly at a nonresonant nonroot U the balance equation becomes
\[
 \varepsilon_U(T_U-T_P)
       -\sum_{V\text{ internal child}}\varepsilon_V(T_V-T_U)
       +\kappa_U T_U=0,\quad
 \kappa_U=
 \begin{cases}
 \alpha_U/(z_U-\lambda),&\alpha_U>0,\\
 0,&\alpha_U=0 .
 \end{cases}                                                        \tag{10}
\]
Any adjacent deleted node has T fixed to zero in this equation. The off-diagonal coefficient across edge \(P\to U\) is \(-\varepsilon_U\), the same in both equations, and is nonzero. Hence after deleting resonant nodes the remaining equations form a symmetric matrix supported exactly on the resulting forest, with arbitrary real diagonal entries and nonzero signed edges.

We must carefully handle the root.

* If \(\delta_{\rm root}+s\ne0\), solve (8) for \(S_{\rm root}\). At a nonresonant root the balance equation is the root version of (10), with \(\varepsilon_U(T_U-T_P)\) replaced by \(T_{\rm root}/(\delta_{\rm root}+s)\); it contributes the same signed edges. If the root is resonant, \(T_{\rm root}=S_{\rm root}=0\) and its f-coordinate is recovered uniquely from (6), since \(\alpha_{\rm root}>0\). There is no remaining root equation, and no extra degree of freedom.
* If \(\delta_{\rm root}+s=0\), (8) forces \(T_{\rm root}=0\) irrespective of resonance. Delete the root as an additional Dirichlet node. If it is nonresonant, equation (9) fixes its f-coordinate to zero when it has one, and (6) fixes \(S_{\rm root}\); the same mass balance fixes \(S_{\rm root}\) when \(\alpha_{\rm root}=0\). There is no extra degree of freedom. If it is resonant, then \(\alpha_{\rm root}>0\) and both root equations are compatible with arbitrary \(f_{\rm root}\); (6) determines \(S_{\rm root}\) from it and the known internal child contributions. This gives one additional independent scalar parameter, and only in this case.

The bound can be deduced from the resulting forest, but it is useful to justify that no other constraints or dimensions were lost. Given a solution of the forest equations with deleted potentials fixed to zero, recover all nonroot \(S_U\) from (8). For an ordinary root recover its \(S\) there as well; for a special deleted root recover \(S_{\rm root}\) by (6) as just described, using the one free f-coordinate only when it is resonant. For every nonresonant leaf group recover f from (9); for every resonant leaf group with S specified recover f uniquely from (6) by division by \(\alpha_U>0\). All mass balances hold, by (10) at remaining nodes and by construction at deleted ones. This reconstructs the original leaf vector. Starting at the root and using the differences in (8), identity (7) is recovered with the actual external adjacency subtotal of that vector, and (9) gives exactly all leaf eigenvector equations. Conversely every kernel vector gives these potentials and, in the one exceptional root case, that corresponding free f-coordinate. Thus this is a linear bijection of the kernel with the kernel of the signed forest matrix and, in the exceptional root case, a one-dimensional free summand. No root or deleted-vertex singularity is treated by invalid division.

## 5. Counting terminal sensors

On any finite rooted forest, consider a matrix with arbitrary real diagonal entries and a nonzero entry in each direction of every tree edge, and zero off-diagonal entries elsewhere. Its kernel is determined uniquely by its values on the rooted terminal vertices (vertices having no remaining child). To prove this, take a kernel vector whose terminal values are all zero. At a terminal with a remaining parent the row equation forces that parent's value to be zero. Moving upward, for each vertex with children now zero, at least one child row forces the vertex value to be zero, and its own row then forces its parent to be zero if a parent exists. This is formal bottom-up induction; singleton components are already determined by their sole terminal value. Hence the kernel dimension is at most the number of rooted terminals. This argument requires no sign or nonvanishing diagonal assumption.

Apply it to the forest after the Dirichlet deletions in Section 4, retaining the original root-child orientation on every connected component. Every surviving original terminal contributes at most one sensor, and there are \(\nabla\) original terminals by (3). Any surviving nonterminal node that is a *new* terminal of this forest had at least one internal child in the original tree and all of those children have been deleted. Choose one such child. It is a resonant node (the special forced root deletion cannot delete a child), whose parent survives. By the resonance lemma of Section 3 this child must be a highest resonant node: a subordinate resonance can only be a direct terminal child of its resonant parent, and that parent would have been deleted. Different new terminal vertices give distinct such selected children, since every child has a unique parent. Thus there are at most \(R_\lambda\) new terminals.

In the exceptional root case of Section 4, the root itself is resonant and highest; it cannot be a selected child of a new terminal. Charge the one free scalar parameter in that case to this unused highest resonant root. This charging remains valid even when the forest is empty. Consequently the total number of terminal sensors plus this one possible free parameter is at most
\[
                         \nabla(G)+R_\lambda.                       \tag{11}
\]
Combining the exact kernel representation and the forest bound proves (2). Since \(R_\lambda\le\nabla\), the first universal bound (1) follows. If \(\lambda\notin\mathbb Z\) then \(R_\lambda=0\), so the second bound follows immediately. There is no dependence on the sizes of the twin classes, the height of the cotree, or s.

In a connected cograph, distinct nonadjacent vertices have distance two, so \(D=2(J-I)-A\) and \(\operatorname{Tr}_v=2(n-1)-d_v\), whence
\[
                       D^Q=(2n-4)I+2J-Q
                            =(2n-4)I-M_{-2}.                        \tag{12}
\]
This is the known exact identity [MMT, eq. (2)], not a new result. Therefore for each nonlocal DQ eigenvalue \(\theta\), bound its multiplicity by \(\nabla+R_{2n-4-\theta}\) using (2), and by \(\nabla\) when \(\theta\) is noninteger. The local DQ values are exactly the reflections of the actual local Q values and hence integers. Taking \(s=0\) gives the corresponding Q assertions. On threshold graphs \(\nabla=1\), so every eigenvalue of these quotients has multiplicity at most two, every noninteger eigenvalue is simple, and the same holds for nonlocal full eigenvalues. The stronger C-graph inequality \(\nabla+1\), when applicable, follows from the separate path-site argument in [C], not from (11) alone.

## 6. Uniform sharpness and limitations

The known antiregular C-graph with eight singleton creation blocks [O] is a threshold graph, of \(\nabla=1\). Its distance signless Laplacian has an actual nonlocal eigenvalue \(\theta=8\) with two linearly independent eigenvectors. For reproducibility in the alternating creation order these may be taken as
\[
            (1,1,-1,-1,0,0,0,0)^T,\qquad
            (0,0,0,2,-1,1,-1,1)^T.
\]
The only merged true-twin class consists of the first two vertices and has local DQ value 9, so 8 is genuinely nonlocal in the canonical twin quotient as well as in the original all-singleton creation-block exception set. The exact earlier refutation and verification are fully credited to [O]. Thus the upper bound \(2\nabla\) is best possible as a universal constant-times-width bound. This does not prove that \(2\nabla\) is sharp at every width; obtaining the exact optimal bound for each width is a separate question. In particular the sharper \(\nabla+1\) theorem on C-graphs is compatible with all of the present results and may or may not extend to every cograph. We do not assert it without a proof.

The refined estimate (11) supplies a finite integer list of possible increases beyond \(\nabla\): the degree-minus-twin-label values (4). It differs structurally from a generic use of adjacency rank-one-shift bounds, because the degree potential enters the resonance equation, and the proof works with arbitrary tree branching and even with the exceptional root parameter. It resolves the existence of an absolute Dilworth-controlled multiplicity bound for the general class; the precise optimal width-dependent function, eigenvalue-free intervals and graph-spectral characterizations asked elsewhere remain separate.

## References and exact prior scope

[MMT] Pallabi Manna, Santanu Mandal and Fernando C. Tura, *The Spectral Theory of Cographs: A Survey, Organized by Graph Matrix*, arXiv:2611.06981v1, actual https://arxiv.org/pdf/2611.06981v1 . Theorem 3.7 and Sections 5,6,10, exact diameter-two identities (2), Open Problems 14.4 and 14.6, Conjecture 10.10. The general signless multiplicity question and known adjacency/distance antecedent come directly from this source.

S. Mandal and P. Manna, *The Distance Laplacian and Distance Signless Laplacian Spectra of C-Graphs*, arXiv:2610.08599v1, actual https://arxiv.org/pdf/2610.08599v1 , Theorem 4.1, Conjecture 5.5 on printed p.11. Its exact exception set requires \(\alpha_i\ge2\).

E. Ghorbani, *Cographs: eigenvalues and Dilworth number*, Discrete Mathematics 342 (2019), 351–355, arXiv:1803.00246. The ordinary nontrivial adjacency multiplicity bound is not a new claim. Z. Lou and H. Lin, *Distance eigenvalues of a cograph and their multiplicities*, Linear Algebra and its Applications 608 (2020), 235–245. The ordinary distance multiplicity bound is likewise prior, not the statement for the degree-shifted matrix considered here.

[O] Omega/trureturing, *Refutation of Mandal–Manna Conjecture 5.5*, actual https://the-omega-institute.github.io/trureturing-mdbook/Problems/mandal-manna-dq-dilworth.html , exact eight-vertex threshold graph counterexample and Lean theorem D5/S3/Combinatorics/SpectralGraph/MandalMannaDQDilworthRefutation.result. The example provides sharpness, not new priority. Related exact quotient continuant prior https://www.trureturing.org/research/mandal-manna-dq-quotient-determinant/ treats the linear creation-sequence path, not the present branching potential representation.

[C] Blake Stone, *The sharp corrected Dilworth multiplicity bound for signless spectra of C-graphs*, 2 January 2027 companion. It proves the \(\nabla+1\) bound and all-shift exact collision profile for the narrower creation-block quotient, explicitly crediting both Omega antecedents. The present result applies on arbitrary cotrees and uses a different kernel accounting; it is not a claim to improve the C-class numerical bound. Immutable companion https://github.com/blakestone-x/math/blob/9caf2797e659ee16dbea77be29cae4a516a4caca/Graph-Theory/MandalMannaTura-Omega-CGraphSignlessSpectra-SharpCorrectedDilworthMultiplicity-IntegerCollisionProfile-RankOneShifts-20270102/proof.md .

**Verification receipt, January 2, 2027.** The director and both independent peers cold-reconstructed the complete 25,309-byte proof, including the canonical twin and width recursions, both resonance monotonicity cases and the exceptional terminal collision, exact signed-tree kernel and inverse construction with special root, and terminal sensor charging. All found no mathematical gap. The exact BigInt diagnostic `MannaMandalTura-GeneralCographSignless-ExactCotreePotentialKernelCheck-20270102.js` (2,966 bytes) compares the independent direct quotient fraction-free rank with the signed-forest nullity across 1,700 cotrees and 44,875 fixed candidate/shift tests, including 1,241 special free-root cases and 3,246 subordinate resonances: PASS. Its maximum observed excess over width is one; that observation is not a proof of the stronger general bound, which is explicitly left open here. Fresh WRS 14,045 broad cograph/signless/Dilworth search found the distinct generating-cograph main-eigenvalue count packet P011328, and AIRR 5,340 found no matching result. Current exact narrowly targeted literature searches located the credited Omega C-graph refutation and path determinant, not this general branching-cotree argument. The director's broad own-tree scan found the adjacency/distance and now pinned C-specific antecedents but no general signless multiplicity packet. This is a scoped prior check, not exhaustive priority or external peer review.
