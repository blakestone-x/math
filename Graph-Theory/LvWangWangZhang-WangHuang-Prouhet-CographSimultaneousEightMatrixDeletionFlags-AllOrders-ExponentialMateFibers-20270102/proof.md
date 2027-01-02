# Joint deletion flags of all eight cograph matrices

Blake Stone — January 2, 2027.

## Abstract

For every integer \(k\ge1\) we construct nonisomorphic connected regular cographs on \(48(k+1)2^k\) vertices that agree in the complete joint spectral flag of the eight standard cograph matrices after deleting every subset of each ordered marked k-tuple. Every resulting card in these motifs is connected. The eccentricity assertion holds simultaneously under the minimum and maximum conventions. The motifs can be substituted anywhere in a cotree, preserving the same joint flags, with distance-based records compared on precisely the connected cards. It follows that, for every fixed k, almost every unlabelled cograph has exponentially many pairwise nonisomorphic mates with indistinguishable flags for all eight matrices, even after nested vertex deletions through k marks; the exceptional fraction is exponentially small. The result uses the smaller generalized-adjacency flag theorem's Prouhet marking construction with matched regular 48-vertex blocks, and new exact shifted Laplacian and signless-Laplacian response formulas. Absence of internal universal vertices after all allowed deletions ensures the two eccentricity spectra can also be recovered under arbitrary module substitution. This is a spectral deletion-flag theorem, not a counterexample to reconstruction from the actual induced graph cards.

## 1. Statements and relation to the antecedents

For a graph G of order n write A for adjacency, \(L=\operatorname{diag}(d_v)-A\), \(Q=\operatorname{diag}(d_v)+A\), and \(S=J-I-2A\) for Seidel. On a connected cograph let \(D, D^L,D^Q\) denote its distance, distance Laplacian and distance signless Laplacian. These are the conventions in Manna–Mandal–Tura [MMT, §2]. The eighth matrix is eccentricity, for which we retain the two conventions: the entry \(D_{uv}\) is kept if it equals respectively \(\min(e_u,e_v)\) or \(\max(e_u,e_v)\), and is zero otherwise. Here e denotes ordinary graph eccentricity. On connected cards both conventions are included in the joint record. Distance-based records are not assigned to disconnected cards, which carry the disconnected marker; A,L,Q,S are defined and retained there.

For an ordered injective tuple \(\phi:[j]\to V(G)\), \(j\le k\), record simultaneously all these spectra for every induced card \(G-\phi(E)\), indexed by \(E\subseteq[j]\), including connectivity. Keep the entire function of E as one record; take the multiset of these functions over all ordered injective tuples. Call two graphs all-matrix k-flag equivalent if their records agree at every j≤k. For j=0 this is simultaneous undeleted spectral equivalence. For j>0 this is stronger than separate marginal card spectra for each matrix and each deletion order: correlations between all matrices and all subsets of a common marked tuple are retained. The mark numbers are internal indices of the ordered tuple; no global vertex correspondence between the two input graphs is asserted.

We first prove a stronger response-record identity for A,L,Q, which includes the characteristic polynomial and coronal of each, not only the spectrum. Define
\[
 \mathcal R(G)=\left((\chi_{M}(z),c_M(z))\right)_{M=A,L,Q},
 \qquad
 \chi_M(z)=\det(zI-M),\quad c_M(z)=\mathbf1^T(zI-M)^{-1}\mathbf1.
                                                                    \tag{1}
\]
For an empty graph use (1,0) in each pair. Triple-response k-flag equivalence means equality of the joint records (1) over all \(E\subseteq[j]\) simultaneously and then the multiset over ordered tuples, for every \(j\le k\). All divisions and shifts below are identities of rational functions in z. They never require evaluation at an eigenvalue.

**Theorem 1.** For every k≥1 there are explicit nonisomorphic connected regular cographs \(P_k^{(8)},R_k^{(8)}\) of order
\[
                           N_k=48(k+1)2^k                           \tag{2}
\]
that are triple-response and all-matrix k-flag equivalent. Every card obtained by deleting at most k vertices from either motif is connected, has no isolated or universal vertices, and hence all eight matrix records are defined on it. Common clique padding gives such nonisomorphic connected k-flag equivalent pairs at every sufficiently large order n with \(k\ge\log_2 n-\log_2\log_2 n-O(1)\), and every card through k deletions is still connected.

**Theorem 2.** Triple-response k-flag equivalence is preserved under any module substitution in any graph. If the substituted motifs also have no universal vertices after every deletion of at most k vertices, then in an ambient cograph the substitution preserves all-matrix k-flag equivalence, with the distance-related records defined only on connected cards as above. The complements of the explicit motifs in Theorem 1 satisfy the same no-universal condition and can also be substituted. This conditional assertion about eccentricity is necessary to keep track of universal vertices; we do not assume an arbitrary triple-response match determines their identity.

**Theorem 3.** For each fixed k, there are \(c_k,\delta_k>0\) such that all but a fraction \(O_k(e^{-\delta_k n})\) of uniformly sampled unlabelled n-vertex cographs have at least \(e^{c_k n}\) pairwise nonisomorphic cograph mates all-matrix k-flag equivalent to them. This holds separately in the connected and disconnected subclasses with mates in the same subclass. The conclusion concerns the unlabelled uniform model and fixed k, not the uniform labelled model or a bound uniform in growing k.

Our preceding theorem [F] proves the smaller \(12(k+1)2^k\) construction for generalized adjacency flags (A characteristic and coronal) and the same typical exponential consequence. It introduces the exact square-zero mark algebra and normalized profile Prouhet argument; we use it explicitly below. The older 48-vertex connected regular pair [P] supplies the new base block types; it already proves the simultaneous **undeleted** eight-matrix spectral counterexample, not this deletion-flag result. Wang–Huang [WH] proved almost all cographs have a generalized adjacency cospectral mate and separately a generalized Q-cospectral mate. Lv–Wang–Wang–Zhang [LWWZ] define hyper-cospectrality using the original adjacency spectrum and the one-vertex-deleted adjacency spectra. None of those results is asserted as ours. We keep the graph reconstruction and spectral reconstruction questions distinct.

## 2. The 48-vertex base blocks

Let \(A_0=4K_3\), \(B_0=3C_4\), both of order b=12 and degree d=2. Their spectra are respectively
\[
   \{2^{[4]},(-1)^{[8]}\},\qquad \{2^{[3]},0^{[6]},(-2)^{[3]}\}.
\]
For two graphs write \(\vee\) for complete join. Form the two earlier graphs
\[
 U=\overline{(A_0\vee A_0)\sqcup(B_0\vee B_0)},\qquad
 V=\overline{2(A_0\vee B_0)}.                                      \tag{3}
\]
They are connected 33-regular cographs of order b'=48. The exact regular adjacency cospectrality was proved in [P]; we recall the direct reason. On the sum-zero subspace of each of the four basic blocks the adjacency action of either uncomplemented graph is simply its own block matrix. The four remaining normalized block-constant coordinates in either graph give two two-by-two blocks
\[
               \begin{pmatrix}2&12\\12&2\end{pmatrix}.
\]
Both full spectra are therefore identical. The complements of any same-order same-degree regular adjacency-cospectral pair are adjacency-cospectral by the transformation on constants and their orthogonal complements. Thus U,V have identical A spectra and the same regular degree. Their L and Q spectra also agree, since they are \(33I-A\) and \(33I+A\), respectively. For any regular graph the constant vector is an eigenvector of all three, so its coronals are determined by its order and degree:
\[
                  c_A=\frac{b'}{z-33},\quad
                  c_L=\frac{b'}z,\quad
                  c_Q=\frac{b'}{z-66}.                            \tag{4}
\]
Consequently U,V have identical triple-response records (1).

We will need to distinguish their joins as graphs, despite this equality of response records. Let \(T_{AA}=A_0\vee A_0\), \(T_{BB}=B_0\vee B_0\), \(T_{AB}=A_0\vee B_0\); all are connected of order 24. They have adjacency multiplicities at \(-1\) respectively 16, 0 and 8, since their sum-zero block subspaces contribute exactly these integers and their two remaining block-constant eigenvalues are 14 and −10. Thus the three are pairwise nonisomorphic. By (3), the complement of a join of r blocks, t of type U and r−t of type V, is a disjoint union of t copies of \(T_{AA}\), t copies of \(T_{BB}\), and \(2(r-t)\) copies of \(T_{AB}\). The number of \(T_{AA}\) components determines t. In particular the original connected joins are pairwise nonisomorphic as t varies.

## 3. Exact triple-response identity for joins after arbitrary marked deletions

We prove the response property needed for the finite-difference construction, taking \(r=k+1\). Let \(C_t\) be the complete join of r copies of U,V, with t U copies and r−t V copies. Consider any partial mark assignment to some of its blocks and any subset E of those mark labels to be deleted. Denote by \(H_i\) the remaining induced graph in block i, \(b_i=|V(H_i)|\), and \(N=\sum_i b_i\) the remaining size of the component. The original block size is b'=48. If a block is untouched by this deletion, \(H_i\) is exactly U or V and \(b_i=b'\). Empty blocks have the neutral determinant/coronal conventions.

For the resulting join, the matrix decompositions are
\[
 \begin{split}
   A_{\vee H_i} &=\operatorname{diag}(A_{H_i}-J_i)+J_N,\\
   Q_{\vee H_i} &=\operatorname{diag}\big(Q_{H_i}+(N-b_i)I_{b_i}
                                                    -J_i\big)+J_N,\\
   L_{\vee H_i} &=\operatorname{diag}\big(L_{H_i}+(N-b_i)I_{b_i}
                                                    +J_i\big)-J_N.
 \end{split}                                                       \tag{5}
\]
Here \(\operatorname{diag}\) denotes direct sum of matrix blocks, and \(J_i\) is all ones on block i. These equations follow by inspecting the diagonal blocks: every vertex of block i gains exactly \(N-b_i\) external neighbors; the off-diagonal blocks are +J for A,Q and −J for L. In particular the degree shift is the size of **other remaining blocks**, not their original size or the original graph degree. This distinction is essential after vertex deletion.

Uniformly for the three matrices in (5) set \(\sigma=+1\) for A,Q, \(\sigma=-1\) for L, and \(\tau_i=0\) for A, \(\tau_i=N-b_i\) for Q,L. Write
\[
                    K_i=M_{H_i}+\tau_i I_{b_i}-\sigma J_i .
\]
Then the join matrix is \(\operatorname{diag}K_i+\sigma J_N\). The determinant and rank-one inverse lemma give
\[
 \chi_{M_{\vee H_i}}=\left(\prod_i\chi_{K_i}\right)(1-\sigma u),
   \qquad c_{M_{\vee H_i}}=\frac{u}{1-\sigma u},
                \qquad u=\sum_i c_{K_i}.                            \tag{6}
\]
The block records for \(K_i\) are themselves exactly determined by the pair \((\chi_{M_{H_i}},c_{M_{H_i}})\) and the scalar \(\tau_i\), because a scalar shift simply replaces z by \(z-\tau_i\), and subtracting \(\sigma J_i\) is a rank-one determinant/coronal transformation. Explicitly
\[
 \begin{split}
 \chi_{M+\tau I-\sigma J}(z)
     &=\chi_M(z-\tau)\bigl(1+\sigma c_M(z-\tau)\bigr),\\
 c_{M+\tau I-\sigma J}(z)
     &=c_M(z-\tau)/\bigl(1+\sigma c_M(z-\tau)\bigr).
 \end{split}                                                       \tag{7}
\]
All denominators here are nonzero rational functions by their limits at infinity. Thus no coinciding eigenvalue or other spectral degeneracy affects the identities.

Fix the set of affected marked blocks with their types U,V and the exact local vertex assignments of labels within them. For each subset E, the number of deleted vertices in the component is then fixed, hence its N is fixed. All unaffected blocks of that deletion have common size b' and common \(\tau_i=N-b'\) for L,Q, and zero for A. By (4), the two untouched block types have identical records (1), so their entire shifted rank-one block records (7) at that same shift are identical. The affected blocks' records after deletion depend only on their specified internal assignments and types, and on N. Equations (6)–(7) now show that the *entire triple-response record* of this induced join component, for every subset E of the assigned mark labels, is independent of t once the list of affected types and their marked subsets is given. This holds even when some originally marked blocks are unaffected for a particular E; those blocks are simply included among the identical untouched responses. The number r of original slots is fixed. In fact with our choices no deletion ≤k can empty all but one block, since that would require at least \(48(r-1)>k\); nevertheless (6)–(7) are valid without that restriction.

In particular the baseline records of the components \(C_t\) are identical for all t. It is useful to emphasize a distinction from the smaller blocks in [F]: their two types have different invisible spectra, so normalized characteristic ratios were needed to remove the untouched-type counts. Here U,V are already equispectral with equal coronals for all three matrices; the entire shifted block records coincide even as the other deleted-card block sizes vary. This is why preservation of Q and L follows despite their degree shifts.

## 4. The same Prouhet identity for all three responses

We apply the exact joint-mark argument of [F, §3], giving the precise substitution of its record algebra to avoid treating different matrices or nested subsets as independent.

Let \(\mathbb K=\mathbb Q(z)\). Use the abelian group
\[
                     \mathcal G=
              (\mathbb K^\times\times\mathbb K)^{\{A,L,Q\}\times 2^{[k]}}
\]
with pointwise multiplication of characteristic coordinates and addition of coronal coordinates. For each partial injective placement of a subset \(J\subseteq[k]\) of mark labels in a component \(C_t\), record, for every \(M\in\{A,L,Q\}\) and every \(E\subseteq[k]\), the characteristic ratio to that component's undeleted \(M\) polynomial and the coronal change from its undeleted \(M\) coronal. These are a single group element, not separate distributions. Form the component series \(F_t\) in the group algebra over \(\mathbb Q\) and square-zero mark variables \(y_i\), exactly as in the smaller theorem: its coefficient of \(\prod_{i\in J}y_i\) is the multiset sum of these individual group elements over all injections \(J\to V(C_t)\). Empty placement has identity element and coefficient one. 

A placement into a nonempty J affects a of the U blocks and b of the V blocks with \(a+b\le|J|\). Choosing those blocks has multiplicity \(\binom ta\binom{r-t}b\). Ordering the chosen blocks within each type and using fixed identifications of their vertex sets, the possible labelled injection patterns inside them are independent of t. Section 3 proves their entire normalized joint profiles independent of t as well, simultaneously across all matrices and subsets E. Therefore each coefficient of \(F_t\) is a polynomial in t with group-algebra coefficients and degree at most |J|. There is no overcount, and unavailable types correctly give binomial coefficient zero at the allowed integer t.

In the commutative algebra with \(y_i^2=0\), the finite logarithm of each \(F_t\) has coefficients at \(y_J\) still of degree at most |J|, because every contributing product uses disjoint nonempty subsets of labels. Since \(r=k+1\), the r-th forward-difference identity annihilates every such coefficient. Exponentiating the nilpotently truncated logarithms gives
\[
             \prod_{t\ {\rm even}}F_t^{\binom rt}
                  =\prod_{t\ {\rm odd}}F_t^{\binom rt}.               \tag{8}
\]
This is the exact same algebraic lemma as [F, equations (12)–(14)], not a new Prouhet formula. Its application here uses the newly established triple-response independence (5)–(7).

Put
\[
     X_k^{(8)}=\bigsqcup_{t\ {\rm even}}\binom rt C_t,\qquad
     Y_k^{(8)}=\bigsqcup_{t\ {\rm odd}}\binom rt C_t.
                                                                    \tag{9}
\]
The components have identical undeleted triple-response records, and their number on each side is \(2^{r-1}=2^k\). For all three matrices the characteristic polynomial multiplies and coronal adds under disjoint union. Thus the baseline global triple responses are identical. Expanding (8) in the square-zero variables counts every assignment of any subset J of marks to the ordinary distinct component copies exactly once and excludes collisions of a mark across components. Pointwise multiplication in the group algebra gives the normalized full triple response after every subset of those marks is deleted. Equality of the algebra coefficients is exact multiset equality of the normalized profiles, so baseline equality gives the same unnormalized triple-response k-flags in (9). In particular it does **not** merely compare the separate adjacency, Laplacian and signless spectra across independently sampled deletions.

The graphs (9) are regular of common degree \(33+48(r-1)\), with \(2^k\) connected components of order \(48r\), and are not isomorphic: the connected component types \(C_t\) are pairwise nonisomorphic by Section 2, with disjoint parity supports in (9).

## 5. Complementation and absence of universal and isolated vertices

Triple-response flags are preserved by graph complementation. The three matrix identities are
\[
 A_{\bar G}=J-I-A_G,\quad Q_{\bar G}=(n-2)I+J-Q_G,
                 \quad L_{\bar G}=nI-J-L_G.                         \tag{10}
\]
They follow by taking complementary degrees and adjacencies. Each is a scalar shift and reflection of the original matrix plus a rank-one multiple of J, so its determinant and coronal are exactly determined from the original pair in (1) using (7) and the substitution \(z\mapsto a-z\) for an affine shift/reflection \(aI-M\). This is valid for any order n, with the empty order interpreted directly. Under induced deletion the complement identity is used at the *remaining* order n; since flags match at the same subset size, n agrees. Complementation commutes with induced deletion, so it sends each whole joint flag deterministically to the complementary one.

Take
\[
                  P_k^{(8)}=\overline{X_k^{(8)}},\qquad
                  R_k^{(8)}=\overline{Y_k^{(8)}}.
\]
They are nonisomorphic connected regular cographs of common order \(48r2^k=N_k\) and retain triple-response k-flag equivalence.

The following robust property will be used for eccentricity and is worth isolating:
\[
 \text{After any deletion of at most k vertices, each of }
 X_k^{(8)},Y_k^{(8)},P_k^{(8)},R_k^{(8)}
 \text{ has no isolated or universal vertices.}                     \tag{11}
\]
Indeed every component \(C_t\) of (9) originally has \(r=k+1\) blocks of 48 vertices each. Emptying all but one block requires \(48(r-1)=48k>k\) vertex deletions. Hence after any allowed deletion every component retains at least two nonempty blocks. Its remaining join is connected and has no isolated vertices. Each disjoint union originally had \(2^k\ge2\) components, none of which can be emptied because each has more than k vertices. Thus it still has at least two nonempty components, and no vertex is universal. This proves (11) for the two unions. The complement exchanges isolates and universal vertices, preserving their nonexistence, and is connected because the union still has at least two nonempty components. This proves (11) for the two connected motifs and also shows every remaining card of those motifs is connected, not merely the undeleted graph. No assumption about the individual affected U,V induced blocks being regular or connected is needed.

## 6. Exact triple-response module transfer

Let a module H of a graph have arbitrary outside induced graph R. Each outside vertex is adjacent to all of H or to none. Fix an ordered assignment of outside marks and a subset J assigned inside the module. After any subset of those marks is deleted, write again H,R for the surviving module and outside induced graphs, b for the module's remaining size, and \(a\in\{0,1\}^{|V(R)|}\) for the outside adjacency vector. Put \(d_{\rm out}=\mathbf1^Ta\). Every remaining module vertex has exactly \(d_{\rm out}\) outside neighbors. Every remaining outside vertex gains b module neighbors if its corresponding entry of a is one, and none otherwise. Thus for the matrices A,Q,L of the remaining ambient graph,
\[
 M_{\rm amb}=
 \begin{pmatrix}
 M_H+\tau I_b&\sigma\mathbf1_b a^T\\
 \sigma a\mathbf1_b^T&M_R+\Delta
 \end{pmatrix},                                                     \tag{12}
\]
where for A, \(\tau=0,\Delta=0,\sigma=+1\); for Q, \(\tau=d_{\rm out},\Delta=b\operatorname{diag}(a),\sigma=+1\); and for L, the same two shifts and \(\sigma=-1\). The shifts refer to the surviving sizes and adjacency vector after both inside and outside deletions. They are identical for two alternative module cards of the same surviving order and the fixed outside deletion pattern.

Set \(B=(z-\tau)I_b-M_H\), \(C=zI-(M_R+\Delta)\), and
\[
 c=\mathbf1^TB^{-1}\mathbf1,\quad
 u=a^TC^{-1}\mathbf1,\quad v=a^TC^{-1}a,\quad c_R=\mathbf1^TC^{-1}\mathbf1.
\]
Then the same block Schur complement as in [F] gives
\[
 \begin{split}
 \chi_{M_{\rm amb}}(z)&=\chi_{M_H}(z-\tau)\det(C-caa^T),\\
 c_{M_{\rm amb}}(z)&=c_R+\frac{c(1+\sigma u)^2}{1-cv}.              \tag{13}
 \end{split}
\]
For the determinant, \(\sigma^2=1\). For the coronal solve the two linear block equations with all-ones right-hand sides: if \(t\) is the sum of the inside solution, the outside solution is \(C^{-1}(\mathbf1+\sigma at)\), by which \(t=c(1+\sigma u+vt)\). Summing both solutions yields (13). Empty blocks are harmless with zero response, and \(1-cv\to1\) at infinity.

Every scalar input on the right of (13) is determined by the inside pair \((\chi_{M_H},c_{M_H})\), its size b, and the specified outside deletion graph and adjacency vector. Thus applying (13) for each M and every subset E of the same inside mark labels preserves their complete joint triple-response flag under arbitrary fixed outside assignment. Summing over outside assignments and label subsets assigned inside counts every global injection exactly once, exactly as [F, §4]. This proves the first assertion of Theorem 2. It uses no extra assumption on the graphs beyond the module condition and equal module sizes. The induced module need not remain connected after deletion.

## 7. All matrix recovery, including eccentricity with the robust motif condition

The triple-response record directly determines A,L,Q spectra. It determines the Seidel spectrum from \(S=J-I-2A\) by an affine change of the A variable and rank-one update, with no connectivity assumption. The multiplicity of zero in L equals the number of connected components: \(\langle x,Lx\rangle=\sum_{uv\in E}(x_u-x_v)^2\), so its kernel consists of the constant vectors on each component. Thus every nonempty card's connectivity is also determined. The empty-order case can be assigned its fixed empty record.

For every connected cograph, ordinary distinct-vertex distances are 1 or 2, unless the graph consists of a singleton in which case the trivial zero matrices are immediate. The exact identities [MMT, eq. (2)] are
\[
       D=2J-2I-A,\qquad
       D^L=2nI-2J-L,\qquad
       D^Q=(2n-4)I+2J-Q.                                          \tag{14}
\]
They follow from \(\operatorname{Tr}_v=2(n-1)-d_v\) and are valid even when the connected graph is complete. Consequently each of the three distance-type spectra for connected remaining cards is exactly determined by the corresponding pair in (1) at its remaining order. This yields all seven matrix spectra from every triple-response record, on precisely the stipulated cards.

We separately establish the eccentricity assertion using (11); it does not follow from (14) alone. In a connected nonsingleton cograph, let \(U_{\rm all}\) be the set of universal vertices, \(u=|U_{\rm all}|\), and W the induced nonuniversal part. Universal vertices have eccentricity one, all others have eccentricity two. Ordered by \(U_{\rm all}\) and W, the two eccentricity matrices are exactly
\[
 E_{\max}=
 \begin{pmatrix}J_u-I_u&0\\0&2(J_W-I_W-A_W)\end{pmatrix},\qquad
 E_{\min}=
 \begin{pmatrix}
 J_u-I_u &\mathbf1_u\mathbf1_W^T\\
 \mathbf1_W\mathbf1_u^T&2(J_W-I_W-A_W)
 \end{pmatrix}.                                                     \tag{15}
\]
Within U all distinct distances are one, between U and W distance is one so it is kept by the minimum but not maximum rule, and within W only distance two is kept. Diagonal entries vanish. These formulas include \(u=0\) and \(W=\varnothing\) using the empty block convention. In particular the eccentricity spectra of a connected cograph are determined, for both conventions, by u and the adjacency polynomial and coronal of W: transform \(A_W\) to \(2(J_W-I_W-A_W)\) by reflection, shift, scaling and rank-one update, then apply (13) for the minimum-rule off-diagonal block, or the direct sum for the maximum rule. The universal block has completely known characteristic polynomial and coronal.

Now suppose in the module substitution of Section 6 both possible modules have no universal vertices after all deletions internal to them of at most k vertices (the modules in our application also retain positive order after any such deletion). Fix an outside assignment and a subset E. If the module has been entirely deleted, the card is just the common outside graph, so its full record agrees directly. No surviving module vertex can be universal in the full card: it has a surviving nonneighbor within that module. For each outside vertex, being universal in the full surviving card is equivalent to being adjacent to every surviving outside vertex other than itself and to every module vertex. Since the module remains nonempty, the second condition is exactly that its entry in a is one. Hence the whole set \(U_{\rm all}\) is outside, determined completely by the surviving outside graph and a, independently of the choice of module card. In particular its count u is fixed.

To obtain the adjacency record of W, retain the entire already-deleted module and remove from the surviving outside graph precisely this determined set \(U_{\rm all}\). (These additional outside removals need not be among the original marks or at most k in number, because the outside graph and its adjacency vector are held fixed for this evaluation.) The remaining module condition and formula (13) for A apply unchanged, with that restricted outside graph and restricted a. Thus \((\chi_{A_W},c_{A_W})\) is determined from the same inside adjacency record in the joint flag, with no additional inside deletions. The outside-restricted data used at each E are deterministic functions independent of the module choice. Apply (15) pointwise to the connected cards. Their connectivity is already known from L, and disconnected cards are marked rather than assigned eccentricity spectra. This proves that the full joint records for both eccentricity conventions are preserved by the same multiset matching. Combined with (13)–(14), this proves the second assertion of Theorem 2 for the promised robust module condition.

For \(P_k^{(8)},R_k^{(8)}\) themselves, property (11) ensures u=0 after every allowed deletion and each resulting card connected. So their triple-response match gives both eccentricity matches directly by (15), and all eight simultaneous joint flags follow. The same robust property holds for their complements, which is necessary for the two choices of ambient cotree label. We do not claim that an arbitrary triple-response match alone determines eccentricity universally; the explicit no-universal motif condition is used essentially in this proof.

## 8. Common padding and typical exponential fibers

For each \(n\ge N_k\), join a clique of size \(n-N_k\) to both explicit motifs (or do nothing when empty). They remain connected cographs, since any at-most-k deletion leaves the original motif connected and nonempty by (11), and any surviving clique vertices are joined to all motif vertices. They are nonisomorphic because their complements are precisely the nonisomorphic unions (9) with the same number of isolates appended; the nontrivial component multisets still differ. Each motif remains a module satisfying the robust condition, so Theorem 2 proves equality of the full joint all-matrix flags. Choose k maximal with \(48(k+1)2^k\le n\). For example \(\lfloor\log_2 n-\log_2\log_2 n\rfloor-7\) satisfies the bound for large n. This proves the explicit growing-depth assertion of Theorem 1.

For a fixed k, use the same hierarchy avoidance fiber argument as [F, §5], now with the two explicit 48-block Prouhet motifs \(P_k^{(8)},R_k^{(8)}\). Their connected canonical underlying hierarchy shapes are distinct and have the same leaf count \(N_k\). In any cograph cotree, every complete descendant occurrence of the latter shape is a module representing either \(R_k^{(8)}\) or its complement, according to its root label. Replacing it with the former shape of the same label preserves the full joint all-matrix flags by (11) and Theorem 2, even across ordinary mark patterns elsewhere in the graph. Equal-leaf-size occurrences are disjoint; replacing all occurrences simultaneously cannot introduce a new forbidden shape because proper descendants have fewer leaves, and proper ancestors have more and keep their sizes. Thus the canonical replacement map on unlabelled hierarchies has image in the fixed-shape avoidance class, preserves the ambient root label, and every graph in an inverse fiber is all-matrix k-flag equivalent to the image and hence to every other graph in that fiber.

Wang–Huang [WH] give the hierarchy count \(h_n\asymp\rho^{-n}n^{-3/2}\) and, for each fixed forbidden hierarchy, a strictly larger convergence radius for the avoidance series. Choose a real R strictly between these radii. The avoidance count is \(O_k(R^{-n})\), so the fraction of hierarchies in fibers of size less than \(e^{c n}\) is
\[
             O_k(n^{3/2}e^{cn}(\rho/R)^n),
\]
which is exponentially small for sufficiently small \(c>0\), e.g. \(c=\frac14\log(R/\rho)\). For n≥2 each hierarchy has one connected (join-root) and one disconnected (union-root) labelling, and the map preserves that label. The same inequality holds in either uniform unlabelled subclass and hence their mixture, giving Theorem 3. All elements of a fiber are distinct unlabelled isomorphism classes by construction; excluding the sampled graph itself merely reduces c slightly for large n. The avoidance theorem, canonical fiber idea, and smaller adjacency-only flag result are exact preceding antecedents. The new contribution is their transfer to the stronger triple-response and all-eight joint deletion flags through (5)–(15).

No assertion of joint reconstruction from the actual vertex-deleted graphs, arbitrary label-wise matching, spectral flags at every possible growing depth in a typical cograph, or incidence of a forbidden motif with a bound uniform in large k is made.

## References and exact attribution

[F] Blake Stone, *Arbitrarily high spectral-deletion indistinguishability and exponentially many cograph mates*, January 2, 2027, immediately preceding companion. It gives generalized adjacency joint spectral flags with smaller motifs of order \(12(k+1)2^k\), proves the square-zero group-algebra Prouhet lemma and ordinary adjacency module transfer, and derives explicit logarithmic depth and typical fixed-k exponential fibers. Its primary scope and proof are retained independently. Immutable proof https://github.com/blakestone-x/math/blob/a726c7ff0f9675ef9e0d44cad6ccc02e34d19781/Graph-Theory/LvWangWangZhang-WangHuang-Prouhet-CographGeneralizedSpectralDeletionFlags-AllFixedOrders-ExponentialMateFibers-20270102/proof.md .

[P] Blake Stone, *Regular cographs are not determined by their adjacency spectrum, and exponential simultaneous spectral mate fibers*, January 2, 2027, exact immutable proof https://github.com/blakestone-x/math/blob/127e0efc45e0e7a0c034e787cded5ea4f8631090/Graph-Theory/AllemChenTura-WangHuang-MannaMandalTura-RegularCographSpectralDetermination-Negative-SimultaneousEightMatrixExponentialMateFibers-20270102/proof.md . The exact connected regular 48-vertex pair (3), its adjacency cospectrality, undeleted all-eight matrix equivalence and canonical avoidance-fiber method are fully credited; they are not claimed as first findings here.

[MMT] P. Manna, S. Mandal and F. C. Tura, *The Spectral Theory of Cographs: A Survey, Organized by Graph Matrix*, actual arXiv:2611.06981v1, https://arxiv.org/pdf/2611.06981v1 . Definitions and diameter-two equations (1)–(2), eccentricity decomposition (under their maximum convention), and open spectral determination questions. Our proof explicitly handles both maximum and minimum conventions and keeps the connected-card qualification.

[WH] Wei Wang and Ximei Huang, *Almost all cographs have a cospectral mate*, Discrete Mathematics 350 (January 2027), 115347, DOI 10.1016/j.disc.2026.115347, actual https://www.sciencedirect.com/science/article/abs/pii/S0012365X26003717 and full arXiv:2507.16730v1, https://arxiv.org/html/2507.16730v1 . Section 3 hierarchy count and strict fixed-pattern avoidance, and prior ordinary generalized adjacency and Q cospectrality. The result above upgrades to all-eight simultaneous *deletion flags*, not first ordinary cospectrality.

[LWWZ] Weifang Lv, Wei Wang, Wei Wang and Hao Zhang, *The spectral reconstruction problem revisited*, Linear Algebra and its Applications 729 (2026), 1–23, DOI 10.1016/j.laa.2025.09.020, actual https://www.sciencedirect.com/science/article/pii/S0024379525003933 . Their hyper-cospectrality notion and single-deletion reconstruction problem are antecedent to the stronger spectral flag question.

The determinant, rank-one inverse and complement identities and finite-difference mark algebra are elementary tools. The precise new scope is the all-three shifted response invariance under deletion and module replacement, the robust all-eight flag construction including both eccentricity conventions, and its explicit size and typical mate consequences.

Independent two mathematical reviewers cold-reconstructed the complete 34,287-byte mathematical baseline HARD, including the 48-block regular adjacency/Laplacian/signless-Laplacian response match, shifted join identities, joint Prouhet marks, complement formulas, robust no-isolate/no-universal property, arbitrary module degree shifts and signed Schur response, distance matrix identities, both eccentricity conventions and deterministic outside-universal restriction, padding and canonical avoidance fibers. No gap. Fresh live WRS 14,045 and AIRR 5,340 at 04:25 UTC January 2, exact spectral-deletion/hypercospectral queries found no matching result. Current direct LWWZ and WH antecedents explicitly credited. Director additionally cold-reconstructed the full pinned 35,211-byte manuscript HARD, including the integer complement component distinction of the join types and all remaining-order shift identities. The broadened canonical own-tree alias gate was clear except the explicitly pinned antecedents [F,P]. Final mathematics frozen; no external priority or independent refereeing claim.
