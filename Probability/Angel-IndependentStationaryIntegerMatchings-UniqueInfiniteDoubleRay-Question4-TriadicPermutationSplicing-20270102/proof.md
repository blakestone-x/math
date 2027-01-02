# Two independent stationary integer matchings whose union is one double ray: an affirmative answer to Angel's Question 4

January 2, 2027. Independent mathematical audit complete. The matchings may have different laws, as explicitly allowed in the source. We do not address the particular uniform noncrossing model.

## 1. Literal question and results

Omer Angel, in *Open problems from Random walks on graphs and potential theory*, edited by John Sylvester, Warwick, May 18–22, 2015, [actual workshop problem list](https://warwick.ac.uk/fac/sci/maths/research/events/2014-15/nonsymposium/random/Openprobs.pdf), pp. 2–3, Question 4, asks whether two independent translation-invariant perfect matchings of \(\mathbb Z\), whose distributions may be equal or different, can have their union contain precisely one infinite path almost surely. The source distinguishes this existential question from the subsequent conjecture for two independent uniform noncrossing matchings, and notes the elementary two-phase nearest-neighbor example with probability \(1/2\) of one infinite path. The latter model is not required in Question 4.

**Theorem 1 (affirmative answer, with a connected union).** There exist two independent random perfect matchings \(M_1,M_2\) of \(\mathbb Z\), each invariant in law and ergodic for the full integer translation action, such that their union is almost surely one bi-infinite simple path visiting every integer. In particular, with \(N\) the number of infinite components, \(\Pr(N=1)=1\).

One matching \(M_1\) can be the uniform random phase of the nearest-neighbor matching. The other is constructed explicitly as a stationary hierarchical permutation matching with a random phase. Neither matching law depends on the sampled other matching. The result is stronger than just uniqueness of an infinite component because there are no finite components or double edges. The ergodicity assertion concerns the usual full group action, i.e. the unit-shift action; we do not assert total ergodicity under each nonzero individual shift.

**Theorem 2 (finite-cut obstruction).** If \(M_1,M_2\) are independent translation-invariant perfect matchings of \(\mathbb Z\), each almost surely having finitely many edges across the cut between \(0\) and \(1\), then
\[
                             \Pr(N=1)\le\frac12.                 \tag{1}
\]
In particular the same obstruction holds if both have finite mean edge length at a typical vertex. Our construction has almost surely infinitely many crossing edges in its second matching at every cut; the first matching has bounded edge length. Thus the nearest-neighbor example in the source is extremal within the finite-cut class, while the unrestricted existential answer is affirmative.

A closely related later published general conjecture is stated by Curien, Kozma, Sidoravicius and Tournier in *Uniqueness of the infinite noodle* (2019), printed p. 225, [actual PDF](https://www.numdam.org/item/10.4171/aihpd/70.pdf). They ask that the union of independent stationary ergodic matchings, allowing different laws and nonplanar edges, not have a unique infinite component. The construction below gives a negative answer under the standard interpretation of ergodicity for the full integer translation action, even with probability one of uniqueness. Their wording can also be read as demanding total ergodicity under each individual nonzero translation; we do not make that stronger claim, since our first matching has a two-phase law. Nor do we claim ergodicity of the joint law. The affirmative answer to Angel's 2015 Question 4 is unconditional and its statement needs only stationarity.

The key is a stationary random permutation \(\sigma:\mathbb Z\to\mathbb Z\) such that both \(\sigma\) and \(T\sigma\), where \(T(i)=i+1\), each have just one orbit. We construct them via random hierarchical splicing, ensuring eventual finite paths between every fixed pair of integers despite infinitely many changes globally.

## 2. Stationary triadic partitions and finite path/cycle invariants

For each \(m\ge1\), put \(L_m=3^m\). Choose a random coherent sequence of residues \(A_m\) modulo \(L_m\), each uniform on \(\{0,\ldots,L_m-1\}\), with
\[
                    A_{m+1}\equiv A_m \pmod{L_m}.
\]
For example use independent uniform ternary digits to define the residues. At level \(m\), partition \(\mathbb Z\) into intervals of length \(L_m\) with respective first vertices \(A_m+j L_m\), \(j\in\mathbb Z\). Coherence makes each level-\((m+1)\) block a union of three consecutive level-\(m\) blocks. The joint partition distribution is translation invariant: adding any fixed integer to all residues modulo the relevant \(L_m\) preserves the consistent uniform finite-dimensional laws. This gives a stationary random nested interval hierarchy without privileging a spatial origin.

For a finite interval \(I=\{a,\ldots,b\}\), let \(T_I\) denote cyclic successor: \(T_I(x)=x+1\) if \(x<b\), and \(T_I(b)=a\). We shall define, for each level \(m\), a permutation \(\sigma_m\) of \(\mathbb Z\) preserving every level-\(m\) block, such that on each block \(I\)
\[
             \sigma_m|_I\ \text{and}\ T_I\circ\sigma_m|_I
             \quad\text{are each single directed cycles}.       \tag{2}
\]
The second condition has a useful path interpretation. For global shift \(T(x)=x+1\), the permutation \(B_m=T\circ\sigma_m\) on the full integer line traverses each block in a single directed path from its first vertex to a vertex whose image under \(\sigma_m\) is the last vertex of that block, then connects to the first vertex of the next block. Indeed \(T_I\sigma_m|_I\) is a directed cycle, and replacing its edge into the first vertex by the global \(T\)-edge to the first vertex of the next block cuts this cycle to the described path. All vertices of a block occur exactly once in that path, which has \(L_m-1\) internal directed edges. Thus \(B_m\) already has a single orbit at every finite level \(m\), although this alone would not guarantee its pointwise limit has a single orbit.

At the initial level \(m=1\) use \(\sigma_1|_I=T_I\) on every three-vertex block. Then \(T_I\sigma_1|_I=T_I^2\) is also a three-cycle, establishing (2).

## 3. The splicing rule that preserves both invariants

Suppose \(\sigma_m\) is defined and satisfies (2). Fix a parent block \(J\) of length \(3L_m\), made of its consecutive child blocks \(I_1,I_2,I_3\) each of length \(L=L_m\).

Within the \(B_m\)-path of each child block choose one of its \(L-1\) internal directed edges uniformly, independently between children and independently between different parent blocks. These choices are made conditionally on the hierarchy and all previous levels, using fresh randomness. Equivalently in the \(\sigma_m\)-cycle of child \(I_i\) select uniformly one input \(u_i\in I_i\) whose output \(a_i=\sigma_m(u_i)\) is not the last vertex of \(I_i\); there is exactly one excluded input. The corresponding \(B_m\)-edge is
\[
                              u_i\longmapsto a_i+1,
\]
which lies within \(I_i\). Cutting this edge divides the child path into two nonempty directed segments \(P_i\) and \(S_i\), with \(P_i\) from the first vertex up to \(u_i\) and \(S_i\) from \(a_i+1\) to the end. Each possible prefix length \(|P_i|\in\{1,\ldots,L-1\}\) is equally likely. The suffix has length \(L-|P_i|\).

Change only the three selected permutation arrows in the parent:
\[
 \sigma_{m+1}(u_1)=a_2,\qquad
 \sigma_{m+1}(u_2)=a_3,\qquad
 \sigma_{m+1}(u_3)=a_1.                                         \tag{3}
\]
All other arrows of \(\sigma_m\) on this parent block are unchanged. Thus the output vertices are merely cycled; \(\sigma_{m+1}\) is a bijection of the parent block.

First, the three old \(\sigma_m\)-cycles are joined to one. Cutting one directed arrow in each makes three directed segments, each beginning at its former selected output and ending at its selected input. By (3) we join the end in child \(i\) to the beginning in child \(i+1\) cyclically. This traverses all three segments and exactly their vertices before returning, a single directed cycle.

Second, for the global-shift permutation \(B_{m+1}=T\sigma_{m+1}\), the old connections between consecutive child paths are unchanged because no selected output was the last vertex of its child. In \(J\), before the changes, the path traversal is
\[
                           P_1 S_1 P_2 S_2 P_3 S_3.
\]
The only three changed arrows now join the end of \(P_i\) to the start of \(S_{i+1}\) cyclically; the arrows from the end of \(S_1\) to the start of \(P_2\) and from the end of \(S_2\) to the start of \(P_3\) stayed unchanged. Consequently the new path traversal is exactly
\[
                           P_1 S_2 P_3 S_1 P_2 S_3.              \tag{4}
\]
It begins at the first vertex of \(J\), ends at the original end in \(I_3\) whose \(\sigma_m\)-image is the last vertex of \(J\), and visits every vertex of \(J\) exactly once. Closing the final edge cyclically, rather than advancing to the next parent block, gives the single cycle of \(T_J\sigma_{m+1}|_J\). This verifies the second invariant in (2). The same rule on each parent, with independent uniform interior cuts, completes the induction.

The forward cyclic direction in (3) matters for (4). It is not enough to merge the \(\sigma_m\)-cycles arbitrarily, since a different reconnection could make the second permutation split into disconnected cycles. Formula (4) is the precise simultaneous splicing mechanism.

## 4. Almost sure stabilization to a stationary bijection

At level \(m+1\), for any fixed \(v\in\mathbb Z\), condition on the entire hierarchy and on all choices up to level \(m\). Its outgoing \(\sigma_m\)-arrow is changed only if \(v\) is the selected input in its child block. That probability is either zero (if it is excluded) or \(1/(L_m-1)\). Also its incoming arrow, equivalently \(\sigma_m^{-1}(v)\), is changed only if \(v\) is a selected output; this probability is again either zero or \(1/(L_m-1)\). We have
\[
                         \sum_{m\ge1}(3^m-1)^{-1}<\infty.
\]
By the first Borel–Cantelli lemma, for each fixed vertex both its outgoing and incoming permutation neighbors eventually stabilize almost surely. A countable intersection gives simultaneous pointwise convergence of \(\sigma_m\) and their inverses at every vertex.

Define \(\sigma(v)=\lim_m \sigma_m(v)\) and \(\eta(v)=\lim_m \sigma_m^{-1}(v)\) on that probability-one event. These maps are inverse bijections: if \(\sigma(v)=w\), then for all sufficiently large \(m\), \(\sigma_m(v)=w\) and hence \(\sigma_m^{-1}(w)=v\), giving \(\eta(w)=v\). The reverse assertion follows in the same way. No mass disappears at infinity, despite the growing sizes of the blocks. The limit \(B=T\sigma\) is likewise a bijection and the pointwise limit of \(B_m\).

The finite-level permutation laws are stationary under translating integer labels, since the hierarchy law is stationary and all block rules depend only on their intrinsic linear order and independent uniform choices. Accordingly the full random sequence is stationary, and its pointwise limit \(\sigma\) has a translation-invariant law in the sense of conjugation by \(T^j\), \(j\in\mathbb Z\). Measurability follows directly from the countable pointwise limits. One may define any fixed measurable permutation on the exceptional null event without affecting the law.


### 4.1 Ergodicity of the permutation law for the integer translation action

We can realize all the random splice choices from independent auxiliary uniform random variables \(U_{m,a}\in[0,1)\), indexed by level \(m\ge1\) and integer \(a\in\mathbb Z\). The whole array is independent of the hierarchy. At level \(m\) the child with first vertex \(a\) cuts its path after the \((1+\lfloor(L_m-1)U_{m,a}\rfloor)\)-th vertex. This chooses the required internal edge uniformly and independently of all other children at that level and past levels. The array law, viewed as the law of an i.i.d. sequence over spatial indices with countably many coordinates per index, carries a mixing Bernoulli unit shift.

For clarity, the hierarchy's random residues with coherent uniform laws define the compact probability space of 3-adic integers with Haar measure. Translation by one is the 3-adic odometer. It is ergodic: any function of the first \(m\) digits has constant Cesàro average under the shift, since addition by one cycles through the \(3^m\) possibilities, and these finite-digit functions are dense in \(L^2\) of Haar measure. More explicitly, an invariant \(L^2\) function has invariant conditional expectation on each finite-digit factor, hence a constant conditional expectation there; the finite-digit factors generate the entire sigma-field, so the function is constant.

The product of this ergodic transformation with the independent mixing array shift is ergodic. One direct argument is to test Cesàro correlations on product functions: their lag-\(h\) correlation is a product of a bounded odometer correlation and an array correlation tending to the product of its means, by mixing. The Cesàro average of the odometer correlation tends to the product of its means, by ergodicity (mean ergodic theorem). This proves the ergodic Cesàro correlation identity on a dense family of tensor functions and hence on all square-integrable functions; in particular any invariant function is constant. The construction of \(\sigma\) is an equivariant measurable factor of this system, since cuts are intrinsic positions along paths and shifting labels shifts the hierarchy and the array together. Thus the law of \(\sigma\) is ergodic under conjugation by \(T\).

We only need group-action ergodicity, not total ergodicity or mixing. In particular the 3-adic factor itself is not mixing, and no claim of a mixing permutation law follows from this argument.

## 5. Every pair remains joined in both limits

This is necessary: finite-level large cycles or global paths could split into many orbits under pointwise convergence. We show that for every fixed pair of different integers \(x,y\), eventually some finite path between them in each permutation survives all further changes.

First, almost surely \(x,y\) lie in the same block for all sufficiently large levels. If \(d=|x-y|\), at level \(m\) the probability of being separated by a boundary is at most \(\min(1,d/L_m)\), since the block offset is uniform; this is summable. The same conclusion also follows from the nested partitions. We henceforth work at levels where the pair is in the same block.

Write \(\mathcal F_m\) for the sigma-field generated by the entire random hierarchy and all random splicing choices through level \(m\). Future cut choices at every level are still fresh independent uniform choices conditional on this history. The full sigma-field \(\mathcal F_\infty=\sigma(\bigcup_m\mathcal F_m)\) determines both limiting permutations.

We record an elementary bound for path survival. Suppose at level \(m\) there is a directed path, or an arc of the \(\sigma_m\)-cycle, lying within a single block of length \(L_m=L\), whose length is \(\ell\) directed edges. If none of these particular edges is selected for changing at any later merge, the same adjacency path persists in the limit. For the \(\sigma_m\)-arcs an eligible selected edge is uniform among \(3^j L-1\) possible arrows in the enclosing block at level \(m+j\), with one excluded arrow; for a \(B_m\)-path within the block it is uniform among its \(3^j L-1\) internal edges. In the latter case changing the \(B_m\)-edge is exactly changing the corresponding \(\sigma_m\)-edge's output, by composition with \(T\). As long as no edge of our path is selected, the whole path stays within the enclosing block and remains a path of the current permutation. Therefore conditional on survival up to a given level, the probability of selecting one of its \(\ell\) edges next is at most
\[
                                  {\ell\over 3^j L-1}.
\]
Multiplying conditional probabilities (and taking the decreasing infinite intersection) proves that the conditional probability of its never being changed again is at least
\[
                           \prod_{j\ge0}
                          \left(1-{\ell\over 3^j L-1}\right).     \tag{5}
\]
This formula is used only when every factor is positive. For example if \(L\ge3\) and \(\ell\le L/2\), then \(\ell/(3^j L-1)\le(3/4)3^{-j}\) for all \(j\), and the product is bounded below by the positive absolute constant
\[
                           c_*=\prod_{j\ge0}(1-\tfrac34\,3^{-j})>0.
                                                                    \tag{6}
\]
Similarly if \(L\ge9\) and \(\ell\le2L/3\), the same bound holds because \(L/(L-1)\le9/8\). Positivity follows from convergence of the sum of the geometric fractions, with the first factor \(1/4\) nonzero.

### 5.1 The \(\sigma\)-orbit

At any level \(m\) where the pair lies in a common block, the shorter of the two directed arcs between \(x,y\) along its \(\sigma_m\)-cycle has at most \(L_m/2\) edges. Preserve this arc (orientation may be chosen either way). By (5)–(6), conditional on \(\mathcal F_m\), with probability at least \(c_*\) it survives every future splice and joins the pair in the limit.

Let \(E_\sigma\) be the event that \(x,y\) belong to the same orbit of \(\sigma\). The event is \(\mathcal F_\infty\)-measurable, since belonging to one orbit is the countable union of identities \(\sigma^j(x)=y\) for integer \(j\). At all levels from their first common block onward, \(\Pr(E_\sigma\mid\mathcal F_m)\ge c_*\). The conditional probabilities converge almost surely to \(\mathbf1_{E_\sigma}\) by the martingale convergence theorem for this increasing sequence of sigma-fields (Lévy's upward theorem). A zero limit is impossible, so \(E_\sigma\) has probability one.

### 5.2 The \(B=T\sigma\)-orbit

At level \(m\) with common child block of length \(L\), take the interval of the child \(B_m\)-path joining the pair. Unlike a cycle, this interval might contain nearly the full block and does not immediately have a uniform survival bound from (5). One extra merge gives such a bound with probability bounded below independently of all previous choices.

Consider the next parent splice of Section 3, and condition on the chosen cut within the child containing \(x,y\). If this cut does not lie between them, their exact old path interval survives and has length at most \(L-1\), which is less than one third of the new parent size \(3L\).

Otherwise the pair lies on opposite sides of the cut, one in \(P_i\), the other in \(S_i\). Use the parent traversal (4). The new path interval between them contains portions of their own \(P_i,S_i\), plus exactly two whole pieces of the other children, one prefix and one suffix. This can be checked for each child:
- child 1: its prefix and suffix are now separated by \(S_2,P_3\);
- child 2: its suffix is earlier than its prefix, and they are separated by \(P_3,S_1\);
- child 3: its prefix and suffix are separated by \(S_1,P_2\).
Thus the order of the two vertices may reverse, but their interval stays within the parent directed path. The number of included vertices of their own child is at most \(L\).

In the other two children, the two relevant cut positions remain independent uniform among \(1,\ldots,L-1\); this remains true conditional on the pair's own cut and the history. For a uniform cut the prefix length, and separately the suffix length, is at most \(\lceil L/2\rceil\) with probability at least \(1/2\). Hence with probability at least \(1/4\) both of the intervening pieces have length at most \(\lceil L/2\rceil\). Then the parent interval contains at most
\[
                          L+2\lceil L/2\rceil=2L+1
\]
vertices, so at most \(2L\) edges. Its relative length is at most \(2/3\) of the parent block length \(3L\). This conclusion also holds in the no-separation case. Consequently conditional on \(\mathcal F_m\), the new common-block path interval has at most \(2L\) edges with probability at least \(1/4\).

On this event, the parent size \(3L\ge9\) makes (5)–(6) applicable at level \(m+1\). Conditional on the newly exposed history, the probability that the entire resulting interval survives forever is at least \(c_*\). By the tower rule the original conditional probability of such an eventually preserved interval is at least \(c_*/4\).

Let \(E_B\) denote that \(x,y\) belong to the same orbit of \(B=T\sigma\). The argument above gives \(\Pr(E_B\mid\mathcal F_m)\ge c_*/4\) at every level from their common block onward. As for \(E_\sigma\), Lévy's upward theorem implies \(E_B\) almost surely. This is a genuine limit connectivity argument, not just connectivity of each finite approximation.

### 5.3 One infinite orbit in each permutation

Apply the preceding arguments to every pair of integer vertices, taking the countable intersection of the probability-one events (it would suffice to consider pairs with one endpoint zero). Almost surely both \(\sigma\) and \(B=T\sigma\) are bijections with a single orbit on the entire \(\mathbb Z\). Since the underlying set is infinite, their single orbits are infinite in both directions. In particular neither permutation has any finite cycle or fixed vertex.

## 6. From the permutation construction to independent integer matchings

On another copy of the integer line regard the even vertices as \(2i\) and the odd vertices as \(2i+1\), \(i\in\mathbb Z\). Let \(\widetilde M_2\) match
\[
                               2i\ \longleftrightarrow\
                               2\sigma(i)+1.                    \tag{7}
\]
The fact that \(\sigma\) is a bijection makes this a perfect matching. The stationary conjugation law of \(\sigma\) implies the law of \(\widetilde M_2\) is invariant under translations by every even integer.

Let \(M_1\) be the uniform random translate, by either zero or one, of the nearest-neighbor matching
\[
                            2i\longleftrightarrow 2i+1 .
\]
This is a stationary matching. For its unshifted phase, following in succession an edge of \(\widetilde M_2\) and then an edge of \(M_1\) from an even vertex \(2i\) sends its index to \(\sigma(i)\). For its shifted phase the \(M_1\)-partner of odd vertex \(2j+1\) is \(2(j+1)\); hence the same alternating two-edge step sends \(i\) to \(\sigma(i)+1=B(i)\). In either phase the alternating step on the even indices has one infinite orbit, and the odd vertices are visited bijectively by the intervening \(\widetilde M_2\) edges. The undirected union is therefore connected on every vertex. The two matchings have no coincident edge in either phase because otherwise \(\sigma\), respectively \(B\), would have a fixed point. Every vertex has degree two in the union and there are infinitely many vertices, so it is precisely a simple bi-infinite path.

Finally choose an independent fair bit \(J\in\{0,1\}\), and define \(M_2\) to be \(\widetilde M_2\) translated by \(J\). The two-phase mixture of a law invariant under translation by two is invariant under translation by one, and hence all integers. Draw both the hierarchy/permutation choices and \(J\) independently of the phase of \(M_1\). This makes \(M_1\) and \(M_2\) independent. Translating \(\widetilde M_2\) by one just interchanges the two possible nearest-neighbor phases after translating the entire union back; both phases were already verified on the same probability-one permutation event. So the translated \(M_2\) still has the required property with either independently sampled phase of \(M_1\).


The law of \(\widetilde M_2\) is ergodic under translation by two, because it is an equivariant factor of the just-proved ergodic permutation law (the pair-index shift corresponds to a spatial shift by two). Its translate by one has the same even-translation ergodicity. Let \(E\) be any event of matching configurations invariant under all integer translations. It is invariant under translation by two, so has probability zero or one under each of these two phase laws. Their probabilities of \(E\) agree by invariance under translation by one. Their fair mixture thus also assigns probability zero or one to \(E\). This proves full-action ergodicity of \(M_2\), and \(M_1\) is ergodic for the same action because unit translation swaps its two equally probable phases. Neither assertion purports to prove ergodicity of every individual nonzero shift, or of the product of the matching laws under the diagonal shift.

This proves Theorem 1 and answers the literal existential Question 4.

## 7. The sharp finite-crossing obstruction

We give a second result explaining why finite local modifications of bounded-span stationary matchings could not have sufficed.

For a perfect matching \(M\) and cut just after \(j\in\mathbb Z\), let \(C_M(j)\) be the number of its edges having one endpoint at most \(j\) and the other greater than \(j\). If \(C_M(0)<\infty\), then all \(C_M(j)\) are finite: moving the cut across one integer changes the crossing count by exactly 1 in absolute value, because the newly crossed vertex has precisely one matching edge, which is either added to or removed from the set of crossing edges. Hence for every \(j\),
\[
                  C_M(j+1)\equiv C_M(j)+1\pmod 2.               \tag{8}
\]
Under a translation-invariant law with finite crossings almost surely, the parity of \(C_M(0)\) is a fair bit by stationarity and (8). For two independent matchings the two bits are independent, so the total number of crossing edges of the two-color multigraph union is odd with probability exactly \(1/2\).

The union is a degree-two multigraph, allowing a double edge if the matchings coincide at an unordered pair; it is a disjoint union of finite cycles (including such a double edge as a cycle of length two) and bi-infinite paths. Suppose there is exactly one infinite path and that the two crossing counts are almost surely finite. Each end of that path must tend to one of the two infinities of \(\mathbb Z\): there are only finitely many crossing edges at each integer cut, so each simple ray eventually remains to one side of each cut. If the ray were not tending to either infinity, some fixed cut would have points of that ray on both sides infinitely often (distinct vertices exclude being confined to a finite interval), contradicting the finite-crossing assumption.

If the two ends of the unique infinite path both tend to \(+\infty\), the set of its vertices has a minimum integer. Likewise if both tend to \(-\infty\), it has a maximum integer. Either situation has probability zero under the translation-invariant joint law: on the invariant event in question the unique minimum or maximum would define an integer-valued, translation-equivariant random variable. Its subprobability masses at each integer would have to be equal by invariance, yet their sum is at most one, so each mass, and hence the event, has probability zero. Therefore, almost surely on \(N=1\), the two ends tend to opposite infinities.

Every finite cycle contributes an even number of edges across any fixed cut, since along a cyclic traversal the side changes an even number of times. A unique bi-infinite path whose ends go to opposite infinities contributes an odd number, by the same parity argument for its finite number of crossings. Because the total number of crossing edges is finite, only finitely many cycles contribute nonzero crossings; summing their parities is legitimate. Thus on \(N=1\) the total crossing number must be odd. Combining with the independent fair parity bits proves (1).

For the mean-length implication, translation invariance and Tonelli give
\[
 \mathbb E C_M(0)=\sum_{i\le0}\Pr(M(i)>0)
       =\sum_{t\ge0}\Pr(M(0)>t)=\mathbb E(M(0))_+
       ={1\over2}\mathbb E|M(0)|.
\]
Here \(M(i)\) denotes the partner index of \(i\), and \(a_+=\max(a,0)\). The last equality follows from reflection of the displacement **in law**, without assuming spatial reflection symmetry: \(\Pr(M(0)=j)=\Pr(M(j)=0)=\Pr(M(0)=-j)\), by the matching relation and translation invariance. A finite expected length therefore implies finitely many crossing edges almost surely. The example of two independent uniform nearest-neighbor phases attains \(1/2\), establishing sharpness within this class.

In our construction \(M_1\) has finite crossings. In fact the stronger conditional assertion proved in Section 6, that the same \(M_2\) works with both nearest-neighbor phases, forces \(M_2\) to have infinitely many crossing edges almost surely. To see this, if some realization of \(M_2\) had finite crossings at one cut, then at all cuts it would; the two phases of \(M_1\) have opposite crossing parity at every cut, so one phase would have even total parity. A single connected double ray with finite crossings and with all vertices visited necessarily has ends tending to opposite infinities, and hence has odd crossing parity. This contradicts the success of both phases on that realization. Therefore the second matching has infinite crossings at every cut on the probability-one event of simultaneous success, and in particular has infinite mean edge length.

## 8. Sources and precise limits of the result

- Omer Angel, Question 4, in John Sylvester (ed.), *Open problems from Random walks on graphs and potential theory*, workshop University of Warwick, May 18–22, 2015, [original six-page problem list](https://warwick.ac.uk/fac/sci/maths/research/events/2014-15/nonsymposium/random/Openprobs.pdf), pp. 2–3. The question expressly permits two different matching distributions. The nearest-neighbor \(1/2\) example is credited, and the uniform noncrossing matching conjecture is a different problem left untouched.
- Nicolas Curien, Gady Kozma, Vladas Sidoravicius and Laurent Tournier, *Uniqueness of the infinite noodle*, Ann. Inst. Henri Poincaré Comb. Phys. Interact. 6 (2019), 221–238, [DOI 10.4171/AIHPD/70](https://doi.org/10.4171/AIHPD/70). Their at-most-one theorem concerns the independent uniform infinite noncrossing matching model. The actual p. 225 also states a broader conjecture for independent stationary ergodic matchings, not necessarily identical or planar. We distinguish usual full-translation ergodicity (for which our construction supplies almost sure uniqueness) from the possible stronger total-ergodicity reading. Our explicit matchings are not claimed to be noncrossing, and we do not settle existence/nonexistence of an infinite component in the prescribed uniform noncrossing model.

This is an affirmative existence construction for independent stationary perfect matchings on the integer line, not a theorem for iid matchings of the same law or for arbitrary prescribed matching laws. It establishes ergodic marginals for the full translation action, not total ergodicity, joint ergodicity, mixing, finite mean length, or geometric noncrossing constraints. The finite-cut obstruction shows one of those constraints would make the literal affirmative answer impossible.

Independent mathematical review: geometry and discovery independently reconstructed the original 26,263-byte mathematical draft, both HARD. Geometry additionally reconstructed the ergodicity extension, HARD. Prior and the research director independently reconstructed the entire 31,130-byte integrated proof, both HARD, including the exact simultaneous splice, both forward and inverse stabilization, uniform conditional path survival, upward martingale, ergodicity and matching phase transfer, finite-crossing parity and Tonelli obstruction. The CKS–T total-ergodicity wording ambiguity is kept explicit; the primary unconditional claim is Angel Question 4.

Exact finite diagnostic: `AngelStationaryMatchings-TriadicPermutationSpliceExactDiagnostic-20270102.js` (3,426 bytes), standalone Node integer replay. Independent enumeration of admissible child permutations for lengths 3 and 5 (one and eight respectively) and all triples of internal cut positions, plus recursive triadic constructions through 243 vertices, checks both cycle invariants, exact parent path order and unchanged/separated/favorable pair intervals. PASS: 33,976 splices and 1,405,932 pair checks. This is a finite interface diagnostic; the infinite connectivity proof uses conditional survival and the upward martingale, not numerical simulation.

Current primary and prior scope: direct exact workshop Question 4 (2015) allowing differing matching laws, and actual CKS–T 2019 p. 225 broader conjecture read. Broad normalized title/abstract raw WRS 14,045 and AIRR 5,386 records and direct current author/conjecture, independent stationary matching, infinite noodle/meander and shift-orbit queries found no matching affirmative construction; the known uniform noncrossing uniqueness theorem is different. The complete own tree was checked with normalized aliases; only unrelated Brownian co-meander was returned. This is scoped novelty screening, not exhaustive proof of worldwide priority.
