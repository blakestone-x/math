# Cameron's fixed-set partial-permutation extension problem: exact complexity threshold at three missing points

Blake Stone — January 1, 2027

## Abstract

Peter Cameron asked in 2004 whether partial permutations satisfying a local uniqueness-of-composition condition can be jointly extended to permutations respecting all prescribed composition relations. Bridson and Wilton resolved the unrestricted finite-extension question negatively in 2017 by proving undecidability. Cameron explicitly retained the question of NP-completeness when the underlying finite set may not be enlarged. We answer this fixed-set question affirmatively and determine a sharp tractability boundary: if each partial permutation is undefined on at most two points, feasibility and the exact number of completions are computable by linear algebra over \(\mathbb F_2\); allowing three missing points makes decision NP-complete and counting \(\#P\)-complete. Hardness holds even when all non-total maps leave the same three-point set undefined, except for an optional variant giving an exactly parsimonious reduction from proper three-colouring by fixing one of those points in some auxiliary maps. A finite marker construction controls **all** extension-of-composition relations, including unintended ones.

## 1. Problem and exact statements

A partial permutation \(p\) of a finite set \(A\) is a bijection between two subsets of \(A\). For two partial maps \(p,q\), \(pq\) denotes functional composition (first \(q\), then \(p\)) on its maximal domain. A partial map \(r\) extends \(pq\) if every value of \(pq\) is also defined in \(r\) and equal to that value. We call a family \(\mathcal P=(p_1,\ldots,p_m)\) a valid input when \(p_1\) is the identity on \(A\) and for every ordered pair \(i,j\) at most one index \(k\) has \(p_k\) extending \(p_i p_j\). Its fixed-set completion is a family \(f_1,\ldots,f_m\) of permutations of the same set \(A\), each \(f_i\) extending \(p_i\), such that
\[
 f_i f_j=f_k\quad\text{whenever }p_k\text{ extends }p_i p_j.
\qquad \text{(1)}
\]
A completion is a labelled tuple of permutations, not a group up to conjugacy. The first permutation is necessarily the identity because it extends a total identity map.

Cameron's actual [problem list H44](https://cameroncounts.github.io/web/QM/oldprob.html) gives exactly the definition above, and asks the complexity both allowing a larger finite set and when the set must remain fixed. His [original note](https://webspace.maths.qmul.ac.uk/p.j.cameron/odds/partial.pdf), p. 2, specifically asks whether the fixed-set problem is NP-complete. Bridson and Wilton, *Undecidability and the developability of permutoids and rigid pseudogroups*, Forum Math. Sigma 5 (2017), e10, [actual paper](https://doi.org/10.1017/fms.2017.6), settle the larger-set variant by proving it undecidable. Their result does not imply hardness for fixed-set completions. Cameron's [23 December 2013 author discussion](https://cameroncounts.wordpress.com/2013/12/23/the-sound-of-problems-falling/) announces their solution and explicitly leaves the fixed-set NP-completeness question open. The source uses a left-to-right convention in some formulations; quantifying over all ordered pairs gives the equivalent problem after reversing the order notation.

The **deficit** of a partial permutation \(p\) is \(|A|-|\operatorname{dom}p|\). Since it is a bijection between two subsets this also equals \(|A|-|\operatorname{ran}p|\).

**Theorem 1 (Sharp deficit threshold).** For the fixed-set problem (1):

1. If every partial map has deficit at most two, feasibility and the exact number of completions have deterministic polynomial-time algorithms. The number of completions is zero or a power of two.
2. If deficit three is permitted, feasibility is NP-complete under polynomial-time many-one reductions, and counting completions is \(\#P\)-complete under polynomial-time counting reductions. Both statements hold even with a prescribed common three-point hole: all maps are total permutations on the complement, and each is either completely undefined or completely defined on the three-point hole. In the constructed hard instances precisely two maps (identity and one 3-cycle on the hole) are total on \(A\).
3. Without requiring every non-total map to have exactly the same missing subset, the counting reduction below is parsimonious from labelled proper \(3\)-colourings of graphs having no isolated vertices. It still uses only deficits at most three, and every missing point belongs to the same three-point hole.

In particular this answers the historical fixed-set question. The unrestricted larger-set undecidability result is credited to Bridson–Wilton; we do not reprove it.

## 2. The algebraic tractability result for deficit at most two

All composition-extension relations can be found in polynomial time by testing every triple \(i,j,k\) on every point of the finite set. Validity of the promise is checked at the same time; one may make the problem a total decision language by rejecting invalid inputs.

For each partial permutation with deficit zero or one there is exactly one completion to a permutation of \(A\). With deficit two there are exactly two completions. Choose an arbitrary canonical first one \(g_i\); the two completions then take the form
\[
 f_i=g_i\tau_i^{b_i},\qquad b_i\in\{0,1\},
\qquad \text{(2)}
\]
where \(\tau_i\) is the transposition of its two missing domain points. Indeed, the two bijections from the missing domain to the missing range differ by precisely that input transposition. For a forced completion no bit is needed.

Consider any prescribed relation (1). It involves at most three distinct free bits, so we can explicitly enumerate its satisfying Boolean assignments, a constant-size operation apart from evaluating permutations. We claim that the satisfying set is always empty or an affine subspace of the vector space of these bits over \(\mathbb F_2\).

First suppose there are three distinct free bits. If there is no satisfying assignment the claim holds. Otherwise translate the bits by a satisfying assignment, so each canonical completion is rebased at the corresponding satisfying permutation \(g_i\), \(g_j\), \(g_k\) and \(g_i g_j=g_k\). The transpositions in (2) remain unchanged under rebasing, because toggling the canonical choice amounts to multiplication by the same transposition. The equation is equivalent to
\[
 (g_j^{-1}\tau_i g_j)^{b_i}\tau_j^{b_j}\tau_k^{b_k}=\mathrm{id}.
\qquad \text{(3)}
\]
All three bases in (3) are transpositions. Taking signs forces the sum of the bits to be zero. Of the four even-parity triples, \(000\) satisfies (3); \(110\), \(101\), \(011\) satisfy it exactly when, respectively, the first two, first and third, or last two transpositions coincide. Equality of transpositions is transitive, so if any two nonzero even-parity triples satisfy, the third does too. The satisfying set is therefore either a zero-dimensional space, a line of two points, or the full even-parity plane. Undoing the translation proves the claim.

Now suppose there are at most two distinct free bits. With zero or one bit every Boolean satisfying set is affine or empty. With two distinct bits, each must occur in at least one of the three positions \(i,j,k\). At least one occurs an odd number of times (the multiplicities are either \(1,1\) or \(1,2\)); taking the permutation sign of (1) therefore gives a nonzero affine-linear equation on the two bits. Its solution set has exactly two elements. Every subset of those two is empty or affine. This also handles repeated indices, which are not treated as independent variables.

Every nonempty affine subset of at most three bits can be written as a constant-size system of affine-linear equations. One concrete algorithm is select a satisfying assignment, compute a basis of differences between satisfying assignments, take its orthogonal complement over \(\mathbb F_2\), and write the corresponding equations with the selected assignment as right-hand side. The affine claim ensures that these equations cut out exactly the enumerated satisfying set. Combining all relations therefore yields one global linear system over \(\mathbb F_2\) in the free bits. Gaussian elimination decides consistency and, if the rank is \(r\) on \(v\) free bits, yields exactly \(2^{v-r}\) satisfying assignments. Every such assignment specifies one unique tuple of actual permutations, so there is no multiplicity factor. The binary representation of this count has polynomial length. This proves Theorem 1(1), including arbitrary, noncommon missing domains and all equality-relation degeneracies.

## 3. A marker construction for arbitrary three-colouring inputs

We reduce from proper labelled \(3\)-colouring of a finite simple graph \(\Gamma\) on \([n]\), with no isolated vertices. The restriction is harmless: remove isolated vertices for the decision problem and multiply by \(3\) per removed vertex for the count. The graph may be disconnected. Orient each edge as \(ij\) with \(i<j\).

Our underlying finite set is \(A=M\sqcup S\), where \(S=\{s_0,s_1,s_2\}\) consists of the three semantic points and the marker set \(M\) has the following disjoint parts:
\[
 H=\{0,1,\ldots,n,P,Q\},\qquad
 T_e=\{a_e,b_e,d_e\}\quad(e\in E\Gamma).
\qquad \text{(4)}
\]
Here \(P,Q\) are two additional labels, ordered after \(n\) with \(P<Q\), and distinct from all other points. Thus \(|A|=n+6+3|E\Gamma|\). Every named partial permutation will be fully defined on \(M\), and preserve \(M\). A permutation completing it on \(A\) must preserve \(S\) because the images of \(M\) already exhaust \(M\). Its unknown part is consequently a permutation of three points.

On \(H\) put \(X_i=(0\,i)\) for \(i=1,\ldots,n,P,Q\), extending these by the identity on all the \(T_e\). We use the following list of labelled **marker permutations**:
\[
 \mathbf1,\quad C=X_PX_Q,\quad X_i\ (i\in[n]),\quad
 Z_{ij}=X_iX_j\quad(ij\in E\Gamma,\ i<j).
\qquad \text{(5)}
\]
Call these the untagged permutations.

For each edge \(e=ij\), choose
\[
 W_e=(P\,i)(Q\,j)\,(a_e\,b_e\,d_e),\qquad
 U_e=Z_{ij}W_e.
\qquad \text{(6)}
\]
The product of the first two transpositions has disjoint supports, fixes \(0\), and maps \(P\) to \(i\) and \(Q\) to \(j\). The cycle on \(T_e\) is independent of \(H\) and commutes with every permutation supported on \(H\). Thus
\[
 W_e C W_e^{-1}=Z_{ij},\qquad U_e=Z_{ij}W_e=W_e C.
\qquad \text{(7)}
\]
Both permutations in (6) act by the same prescribed order-three cycle on \(T_e\), and fix every other tag set, so they are tagged by \(e\).

The entire list of marker permutations
\[
 \mathcal D=\{\mathbf1,C,X_i,Z_{ij},W_e,U_e\}
\qquad \text{(8)}
\]
has distinct entries. Among the untagged ones, identity, transpositions, and \(3\)-cycles have different types. Each \(Z_{ij}\) is the \(3\)-cycle on \(\{0,i,j\}\) with the unique selected orientation \(i<j\), and \(C\) has a separate pair of dummy leaves. Tagged maps differ from untagged ones and from different tags by restrictions to the tag sets. Finally \(W_e\ne U_e\) because \(Z_{ij}\ne\mathbf1\).

Our partial permutation \(p_D\) for each \(D\in\mathcal D\) is \(D\) on \(M\). On \(S\) specify the identity for \(D=\mathbf1\), the fixed \(3\)-cycle
\[
 c=(s_0\,s_1\,s_2)
\qquad \text{(9)}
\]
for \(D=C\), and no values for every other \(D\). In particular every non-total map has exactly the same three missing points. These definitions are consistent bijections of their specified domains onto their specified ranges.

The input is valid: for any two named partial maps, their composition is fully defined on \(M\), with marker restriction equal to the product of their marker permutations. If another named partial permutation extends that composition it must have strictly that marker restriction. Distinctness of (8) therefore guarantees at most one extension index. The total identity is present.

Moreover, in this construction composition extension holds **if and only if** the marker product is a member of the list (8), as we verify below. It is essential to handle the "if" direction for the relation list, and the "only if" direction to rule out accidental imposed equations.

## 4. Complete multiplication table inside the marker list

The following list includes all nontrivial products of two members of (8) that again lie in (8):
\[
\begin{array}{lll}
 X_iX_i=\mathbf1, &X_iX_j=Z_{ij},& i<j,\ ij\in E\Gamma,\\
 X_iZ_{ij}=X_j,&Z_{ij}X_j=X_i,&ij\in E\Gamma,\\
 Z_{ij}Z_{jk}=Z_{ik},&&i<j<k,\ ij,jk,ik\in E\Gamma,\\
 Z_{ij}W_e=U_e,&W_e C=U_e,&e=ij\in E\Gamma .
\end{array}
\qquad \text{(10)}
\]
As usual, products with the identity give the other factor. There are no missing marker equalities.

**Untagged classification.** We can first work in the larger list consisting of the identity, all star transpositions \(X_i=(0\,i)\), and all forward \(Z_{ij}=X_iX_j\) for every \(i<j\) among \([n]\cup\{P,Q\}\). Here \(C=Z_{PQ}\). After classifying products in this larger list, retain only those whose three entries all survive in (5).

The product of two star transpositions is either identity or a \(3\)-cycle on the hub and the two leaves. It lies in the larger list in the latter case exactly in the selected orientation. A star transposition multiplied by a forward \(3\)-cycle has odd sign, so if it lies in the larger list it must be a star transposition. Writing it as a word of three star transpositions, an adjacent repeat cancels to give the known case in (10). If no adjacent repeat occurs, three distinct leaves give a \(4\)-cycle and a nonadjacent repeat gives a transposition between two leaves, not incident to the hub. These possibilities are excluded.

For two forward \(3\)-cycles write the word as
\[
 X_i X_j X_k X_l,\qquad i<j,\ k<l.
\]
If \(j=k\), the middle pair cancels and leaves \(X_i X_l=Z_{il}\), with \(i<j=k<l\). If \(j\ne k\), the following cases exhaust equalities among leaves. For four distinct leaves, the product is a \(5\)-cycle. If \(i=l\), the product is a conjugate of \(X_jX_k\) by \(X_i\), thus a \(3\)-cycle on three leaves with no hub (the ordering ensures \(j,k\ne i\) and \(j\ne k\)). If \(i=k\) but \(j\ne l\), it is \((X_iX_jX_i)X_l\), a product of two disjoint transpositions because the first swaps leaves \(i,j\) and the other swaps the hub with distinct leaf \(l\). The case \(j=l,\ i\ne k\) is analogous using \(X_j X_k X_j\). If \(i=k\) and \(j=l\), the square of \(X_iX_j\) is its inverse \(X_jX_i\), whose orientation is not in the list. There can be no remaining coincidence pattern because \(i\ne j,\ k\ne l,\ j\ne k\). None of these cases gives a member of the larger list. We have proved the untagged classification. In restricting to (5), the dummy leaves occur only in \(C\), not in any surviving transposition or other \(3\)-cycle, so \(C\) has no nonidentity untagged product in the smaller list.

**Tagged classification.** A product of maps with two distinct tags moves two tag sets and is excluded. A product of maps with the same tag acts as the square of the specified three-cycle on that tag set, which is neither identity nor the specified cycle, so is also excluded. For a product with exactly one tagged factor, if the product belongs to the list it must be one of \(W_e,U_e\) of that same tag. Let \(D\) be the untagged factor. By group cancellation and (7),
\[
 \begin{array}{c|cc}
 & \text{same tagged element} & \text{other tagged element}\\ \hline
 D W_e & D=\mathbf1 & D=U_eW_e^{-1}=Z_{ij}\\
 D U_e & D=\mathbf1 & D=W_eU_e^{-1}=Z_{ij}^{-1}\\
 W_e D & D=\mathbf1 & D=W_e^{-1}U_e=C\\
 U_e D & D=\mathbf1 & D=U_e^{-1}W_e=C^{-1}
 \end{array}
\qquad \text{(11)}
\]
Neither \(Z_{ij}^{-1}\) nor \(C^{-1}\) belongs to the selected marker list. This gives exactly the last line of (10), completing the classification.

For the common-three-hole partial maps, every product involving a non-total factor is undefined on \(S\); hence its marker equality in (10) is indeed an extension-of-composition relation. Products of the total maps \(\mathbf1,C\) have no nonidentity relation other than with \(\mathbf1\), because \(C^2\) is not listed. The identity relations also respect the partial semantic domains. Thus the actual relation set of our instance is exactly the table, including all the cancellation relations in its middle lines. It is not an arbitrary chosen subset of marker equalities.

## 5. Exact equivalence to proper three-colouring

For a fixed-set completion, write the restrictions of the extended \(X_i,Z_{ij},W_e,U_e\) to \(S\) as \(x_i,z_{ij},w_e,u_e\in S_3\), using lower-case notation to distinguish the semantic permutations from their fixed markers. The total semantic permutations \(\mathbf1,c\) are prescribed.

Equation (10) forces
\[
 x_i^2=\mathbf1,\qquad z_{ij}=x_ix_j,\qquad
 z_{ij}w_e=u_e=w_ec.
\qquad \text{(12)}
\]
In particular \(z_{ij}\) is conjugate to the nontrivial \(3\)-cycle \(c\) and is itself a \(3\)-cycle. Every involutive permutation in \(S_3\) is identity or a transposition. A product of two involutive permutations in \(S_3\) is a \(3\)-cycle exactly when the factors are two distinct transpositions. This is seen directly: if either factor is identity the product has order at most two, if the transpositions coincide their product is identity, and distinct transpositions on three points have one shared point and form a \(3\)-cycle. As every vertex has an incident edge, all the \(x_i\) must be transpositions. Label the three transpositions of \(S_3\) by the three colours. Every edge joins distinct colours, giving a proper colouring of \(\Gamma\).

Conversely, if a proper \(3\)-colouring is given, assign each \(x_i\) its colour transposition and \(z_{ij}=x_ix_j\). For every edge \(e=ij\) the product is a \(3\)-cycle, therefore conjugate to \(c\) in \(S_3\). Choose \(w_e\) with \(z_{ij}w_e=w_ec\), and put \(u_e=z_{ij}w_e\). The relations (12) are satisfied. The remaining marker equations (10) impose no new condition: \(x_i z_{ij}=x_j\) and \(z_{ij}x_j=x_i\) follow from the involution law, and \(z_{ij}z_{jk}=z_{ik}\) follows from cancellation of \(x_jx_j\). Identity relations hold. By the complete relation-table proof, these restrictions yield a genuine fixed-set completion on \(A\).

Thus feasibility is equivalent to proper \(3\)-colourability. The reduction has \(n+3|E\Gamma|+2\) partial permutations and \(n+3|E\Gamma|+6\) points, all data given as explicit lists of polynomial size, and is computable in polynomial time. Proper 3-colourability is NP-complete by the classical Stockmeyer and Garey–Johnson–Stockmeyer results. NP membership is immediate: guess all the completion permutations, check they extend their inputs, and verify all polynomially computable prescribed relations on all points. This proves the NP-completeness and common-hole restriction of Theorem 1(2).

For counting, each colouring fixes all the \(x_i,z_{ij}\) uniquely. For a given edge the set of possible conjugators \(w_e\) is a coset of the centralizer of \(c\) in \(S_3\). This centralizer consists of its three powers; hence exactly three conjugators are possible for each edge, independently, and \(u_e\) is then forced. No relation in (10) connects the tagged auxiliary choices across edges. Therefore the exact count is
\[
 \#\operatorname{Completions}(\mathcal P(\Gamma))
 =3^{|E\Gamma|}\,\#\operatorname{Colour}_3(\Gamma).
\qquad \text{(13)}
\]
The right-hand count is the number of labelled proper colourings, known \(\#P\)-complete (e.g. Dyer–Greenhill's graph homomorphism dichotomy with target the unlooped \(K_3\)). Removing isolated vertices costs only a known multiplicative factor, and division by \(3^{|E\Gamma|}\) has polynomial bit cost. Counting completions lies in \(\#P\) because a unique polynomial-size canonical explicit tuple encodes each witness, and verification is deterministic polynomial time. This proves the counting assertion under polynomial-time one-query metric reductions. It is not claimed that the multiplicative-factor reduction (13) is parsimonious.

## 6. Parsimonious variant

The construction can also make every colouring have exactly one completion. Keep all markers and the same definitions on \(S\) except specify one extra semantic value in each map tagged by an edge:
\[
 p_{W_e}(s_0)=s_0,\qquad
 p_{U_e}(c^{-1}(s_0))=s_0 .
\qquad \text{(14)}
\]
Each of these maps now has deficit two instead of three. They are still partial bijections, and no marker equality was lost or gained. To check that the actual prescribed relation table remains (10), it suffices to check the semantic domains of every listed marker product. Identity products preserve each factor's own partial map. In \(Z_{ij}W_e=U_e\), the semantic part of \(Z_{ij}\) is nowhere defined, so no semantic condition is imposed by the partial product. In \(W_e C=U_e\), the partial semantic product has precisely the one entry \(c^{-1}(s_0)\mapsto s_0\), which is exactly the second prescribed entry in (14). All other nontrivial products in (10) involve only the unchanged untagged maps, and their semantic partial compositions are unchanged. No nonlisted marker product can become a relation by adding semantic entries, since the marker test is necessary. Thus the full input is still valid with exactly the same relation table.

Now \(w_e\) must fix \(s_0\). Among the three conjugators of \(c\) to any fixed \(3\)-cycle \(z_{ij}\), exactly one fixes \(s_0\), since they form a right coset of \(\langle c\rangle\), whose action is regular on \(S\). Once \(w_e\) is chosen this way, \(u_e=w_ec\) has exactly the required semantic value in (14). Consequently every colouring yields exactly one completion, and every completion yields that colouring. This proves Theorem 1(3) and strengthens the counting encoding without having to change the markers. This variant has a common three-point **containing** set for all holes, but the tagged maps no longer have identical missing domains; the distinction from (13) is intentional.

## 7. Exact scope, antecedents, and diagnostics

The polynomial algorithm and NP/\(\#P\)-hardness give a sharp deficit-two/three transition for Cameron's fixed-set problem itself. The dimension of the semantic hole, not the size of the marker domain, controls the hardness. The direct proof does not assume that arbitrary group multiplication constraints can be encoded as permutoid relations: the explicit marker table proves the required local uniqueness and accounts for every relation that the input creates. The source question allowing an enlarged finite set was already settled and is not claimed here.

Primary sources: P. J. Cameron, [*Extending partial permutations*](https://webspace.maths.qmul.ac.uk/p.j.cameron/odds/partial.pdf), p. 2; [H44 problem statement](https://cameroncounts.github.io/web/QM/oldprob.html); [2013 author update](https://cameroncounts.wordpress.com/2013/12/23/the-sound-of-problems-falling/). M. R. Bridson and H. Wilton, *Undecidability and the developability of permutoids and rigid pseudogroups*, Forum Math. Sigma 5 (2017), e10, credited for unrestricted finite-set extension undecidability. M. Garey, D. Johnson and L. Stockmeyer, *Some simplified NP-complete graph problems*, Theor. Comput. Sci. 1 (1976), 237–267, [DOI](https://doi.org/10.1016/0304-3975(76)90059-1); M. Dyer and C. Greenhill, *The complexity of counting graph homomorphisms*, Random Structures Algorithms 17 (2000), 260–289, [DOI](https://doi.org/10.1002/1098-2418(200010/12)17:3/4%3C260::AID-RSA5%3E3.0.CO;2-W), actual abstract/full PDF directly checked.

A finite diagnostic accompanying this note independently multiplies the full marker list for complete graphs up to six vertices and checks the precise relation list (10); it also directly enumerates semantic completions on selected small graphs to test (13) and (14), and tests the deficit-two affine local lemma across all choices of three base permutations and three transpositions on a three-point domain. The exact run passed 6 marker graphs, 5,008 ordered marker pairs, 1,788 semantic tuples and 5,832 affine tests. Diagnostic source: `Cameron-FixedSetPartialPermutations-ExactMarkerAndAffineCertificate.js`. These tests are independent arithmetic checks, not premises of the proof.

Fresh current primary and keyword searches explicitly identified the unrestricted 2017 theorem and Cameron's separate 2013 fixed-set question, but no matching fixed-set answer. Independent scoped current and raw WRS 14,045/AIRR records found no match; the cached own recursive tree was also clear. Fresh untruncated own main f98e37e8 (86,734 paths) gave no permutoid or Cameron fixed-set partial-permutation extension result. Independent full cold reviews by prior and discovery passed; root final review pending. No absolute priority claim is made.
