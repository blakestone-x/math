# Exact characteristic dependence and unbounded amplification of the minimal-base/independence gap

January 1, 2027. Independently checked research manuscript.

## Abstract

Cameron's Boolean meet-semilattice question (also Kourovka Notebook Problem 16.45) was answered negatively by Alec Kriebel in September 2026 using a single affine group of order 100920. We credit that resolution and its exact calculation. Kriebel's source distinguishes characteristic 29, where the two invariants differ, from characteristic 11, where the particular obstruction disappears, and leaves the size of the possible gap open. We first prove an exact direct-product theorem for the maximal inclusion-minimal base size, in both faithful and arbitrary actions. Together with the standard independence-number extension inequality this gives unbounded gaps, with exact difference \(t\) on the \(t\)-fold direct power of the already known counterexample. We then construct the binary icosahedral affine groups uniformly over every prime field of characteristic \(p>5\), \(p\equiv\pm1\pmod5\), and completely classify the two invariants in this family. The independence number is always four; the maximal sizes of faithful and unrestricted minimal bases are three exactly when \(p\equiv-1\pmod{15}\), and four otherwise. The proof identifies the precise split-odd-torus condition, and, on the strict side, forces a nonnormal central involution into every maximal-rank Boolean omission intersection. We also completely classify the extension-field variants, in which the strict gap always disappears. No first solution of Cameron's original question is claimed.

## 1. Definitions, prior answer, and results

For a finite group \(G\), write \(i(G)\) for its largest independent-set cardinality, where \(S\subseteq G\) is independent if \(x\notin\langle S\setminus\{x\}\rangle\) for every \(x\in S\). Let \(m(G)\) denote the corresponding maximum with the additional condition that \(S\) generates \(G\). Thus \(m(G)\leq i(G)\). The empty set is permitted, so both values are zero for the trivial group.

For a permutation representation of \(G\) with kernel \(N\), a minimal base here means inclusion-minimal among point sets whose pointwise stabilizer in \(G\) is exactly \(N\), equivalently a minimal base for the permutation image. Let \(b_f(G)\) be the maximum size of such a minimal base over all faithful actions, and \(b(G)\) the maximum over all actions, including nonfaithful ones. We use \(b\) for Cameron's \(b_2\) and \(i\) for his \(\mu'\), also denoted \(\mu^\uparrow\). These are maxima over arbitrary representations, not merely transitive ones, and not maxima of the minimum base size in an action. The groups are finite, and minimal bases are finite even if the permutation domain is infinite.

Cameron [C1] historical Problem 37 asks whether the maximal-rank Boolean lattice embeddable as a meet-semilattice of the subgroup lattice of \(G\) can always be embedded with normal bottom. The equivalent maximal-minimal-base/independent-set problem is stated in [C2, Proposition 3.2 and Corollary 3.3], and in [C3] and Kourovka Notebook Problem 16.45. The equivalence is prior and recalled below.

Alec Kriebel [K], *A counterexample to Kourovka Notebook Problem 16.45*, version 1.0.1, September 23, 2026, Zenodo DOI 10.5281/zenodo.22929486, explicitly constructs \(G_{29}=\mathbb F_{29}^2\rtimes H\) with \(H\cong\operatorname{SL}_2(5)\) and proves
\[
                 b_f(G_{29})=b(G_{29})=3<4=i(G_{29}).
                                                        \tag{1}
\]
The current author page and notebook report Cameron's confirmation of the solution (distinct from journal peer review). We fully credit the original negative answer. The same source contrasts a characteristic-11 example having a larger faithful minimal base, and explicitly does not determine the largest possible gap or classify the counterexamples. Our work is a generalization and gap amplification, not another first solution.

**Theorem 1 (normal extensions and direct products).** For every finite group \(G\) and every normal subgroup \(N\),
\[
 \begin{split}
 b_f(G)&\leq b_f(N)+b_f(G/N),\\
 b(G)&\leq b(N)+b(G/N),\\
 i(G)&\leq i(N)+i(G/N).
 \end{split}                                             \tag{2}
\]
For all finite \(G,H\),
\[
 \begin{split}
 b_f(G\times H)&=b_f(G)+b_f(H),\\
 b(G\times H)&=b(G)+b(H),\\
 i(G\times H)&=i(G)+i(H).
 \end{split}                                             \tag{3}
\]
The last-line independent-set argument is the standard projection-lifting method, already used for generation bounds in Cameron–Cara [CC]; we include it for completeness and credit that antecedent. Our main product assertion is for the two exact base invariants.

In particular, by applying (3) to the prior exact values (1),
\[
       b_f(G_{29}^{\,t})=b(G_{29}^{\,t})=3t,\qquad
       i(G_{29}^{\,t})=4t\quad (t\ge1).
                                                        \tag{4}
\]
Thus the possible difference \(i(G)-b(G)\) is unbounded; every positive integer occurs as the exact difference of some finite group. This is an amplification of Kriebel's negative answer and answers the absolute-gap question. It makes no claim about the largest possible ratio \(i(G)/b(G)\).

**Theorem 2 (prime-characteristic binary icosahedral family).** For every prime \(p>5\) with \(p\equiv\pm1\pmod5\), let \(Q\leq\operatorname{SL}_2(\mathbb F_p)\) be any subgroup of order 120 with \(Q/\{I,-I\}\cong A_5\), and \(G_p=\mathbb F_p^2\rtimes Q\) using its given matrix action. Such \(Q\) exists for every displayed prime, with one uniform explicit rational-in-field construction in §3. Conversely any such matrix subgroup in prime characteristic \(p>5\) requires \(p\equiv\pm1\pmod5\). Then
\[
 \boxed{\ i(G_p)=4,\qquad b_f(G_p)=b(G_p)=
 \begin{cases}
 3,&p\equiv-1\pmod{15},\\
 4,&\text{otherwise}.
 \end{cases}\ }                                        \tag{5}
\]
The result applies to every embedding satisfying the stated quotient, not only the particular constructed matrix generators. It classifies the prime characteristics of this same binary icosahedral affine family, and does not claim a classification of all finite groups. Section 8 extends the family classification to arbitrary finite fields of characteristic greater than five. In particular it recovers the prior \(p=29\) and split \(p=11\) cases as specializations with full attribution, and gives infinitely many strict cases (by Dirichlet's theorem, for primes \(-1\bmod15\)).

## 2. Exact subgroup formulations and the product theorem

We recall the classical subgroup formulation [C2, K, Proposition 1]. Call a family \(H_1,\ldots,H_s\) of subgroups *meet-irredundant* if
\[
      \bigcap_{j\ne i}H_j > \bigcap_{j=1}^s H_j
      \quad(1\leq i\leq s).                            \tag{6}
\]
An empty intersection is the whole ambient group. If its total intersection is the identity, its cardinality is at most \(b_f(G)\), and equality is achievable for at least one such family. If its total intersection \(L\) is normal in \(G\), the corresponding maximum equals \(b(G)\). Indeed the point stabilizers of a minimal base have exactly this property. Conversely the disjoint union of coset actions on the \(G/H_i\)'s has kernel \(\bigcap_i\operatorname{core}_G(H_i)=\operatorname{core}_G(\bigcap_i H_i)=L\) whenever the intersection is normal. The \(s\) identity cosets form a minimal base by (6). This also shows
\[
           b(G)=\max_{L\triangleleft G}b_f(G/L).        \tag{7}
\]
The formulas are valid with the empty family and trivial group.

For a meet-irredundant family choose a witness \(x_i\in\bigcap_{j\ne i}H_j\setminus H_i\). These witnesses form an independent set: every \(x_j\) for \(j\ne i\) belongs to \(H_i\) and \(x_i\) does not. Conversely an independent set \(\{x_1,\ldots,x_s\}\) gives the meet-irredundant family \(H_i=\langle x_j:j\ne i\rangle\). This proves that the maximum of (6) without normality restriction is \(i(G)\), and hence \(b_f(G)\leq b(G)\leq i(G)\). It also matches the Boolean meet-semilattice formulation: map \(A\subseteq[s]\) to \(\bigcap_{i\notin A}H_i\), with the witnesses distinguishing images of different index sets. Conversely the coatoms of a Boolean meet embedding form a meet-irredundant family, with bottom the total intersection. These facts are Cameron's prior correspondence, not new assertions.

### 2.1. Base bounds through arbitrary extensions

The faithful invariant \(b_f\) is subgroup monotone: any family of subgroups of \(K\le G\) with intersection 1 can be regarded as the same family of subgroups of \(G\), preserving irredundancy by the same witnesses. For an empty family the value zero is automatic. This observation also appears in [K].

Fix \(N\triangleleft G\), and a meet-irredundant family \(H_1,\ldots,H_s\) of \(G\) with total intersection 1. The subgroups \(H_i\cap N\) of \(N\) have intersection 1. Choose a subfamily indexed by \(I\subseteq[s]\) that has intersection 1 in \(N\) and is minimal with that property. Thus
\[
           |I|\leq b_f(N).
\]
For \(N=1\), we can choose \(I=\varnothing\). Let \(K=\bigcap_{i\in I}H_i\), taking \(K=G\) if \(I\) is empty. Then \(K\cap N=1\), so the quotient map embeds \(K\) into \(G/N\). For every \(j\notin I\), the restriction \(H_j\cap K\) is part of a family of subgroups of \(K\) with total intersection 1. This restricted family is meet-irredundant: the original witness for \(j\) belongs to every \(H_i\) with \(i\in I\) (as \(j\notin I\)), hence to \(K\), and still lies in every other restricted subgroup but not in \(H_j\cap K\). Consequently
\[
        s-|I|\leq b_f(K)\leq b_f(G/N).
\]
If the remainder is empty the assertion reads \(0\leq b_f(G/N)\), and indeed \(K=1\) in that case. This proves the first inequality of (2), including all endpoint cases.

Now take any normal subgroup \(L\triangleleft G\). In \(G/L\), the subgroup \(NL/L\) is normal, isomorphic to \(N/(N\cap L)\), and the quotient by it is \(G/NL\), a quotient of \(G/N\). Apply the faithful extension inequality just proved:
\[
 \begin{split}
 b_f(G/L)&\le b_f(N/(N\cap L))+b_f(G/NL)\\
         &\le b(N)+b(G/N),
 \end{split}
\]
the second inequality following from (7) for \(N\) and \(G/N\). Taking the maximum over \(L\) proves the second inequality of (2). In particular this argument handles mixed and diagonal kernels, not just kernels that factor as direct products.

### 2.2. Independent sets and direct product equality

We give the projection argument explicitly. For an independent set \(S\subseteq G\), let \(H\) be its generated subgroup. Write bars for projection to \(G/N\), and choose a subset \(T\subseteq S\) minimal with \(\langle\overline T\rangle=\overline H\). Its projections are independent, so \(|T|\le i(G/N)\). For each \(x\in S\setminus T\), choose \(y_x\in\langle T\rangle\) with the same projection as \(x\), and put \(z_x=x y_x^{-1}\in N\). The family of these \(z_x\)'s is independent: if one lies in the subgroup generated by the other corrected elements, then \(x=z_xy_x\) lies in the subgroup generated by \(T\) and \(S\setminus(T\cup\{x\})\), contrary to the independence of \(S\). In particular they are distinct and none is the identity. Thus \(|S\setminus T|\le i(N)\). The argument covers empty projection and empty corrected family, giving the last inequality of (2). This is the same normal-subgroup lifting mechanism as in [CC, Theorem 1.1], with independent sets generating their own subgroup instead of necessarily the full group.

For \(G\times H\), the upper bounds of (3) follow from (2) with normal subgroup \(G\times\{1\}\). The lower bound for \(i\) is obtained by concatenating independent sets in the two factors, placed respectively in \(G\times\{1\}\) and \(\{1\}\times H\). An omitted element cannot be recovered because projection to its own factor witnesses its independence.

For \(b_f\), take meet-irredundant families in \(G,H\) with both total intersections 1. The family consisting of their subgroups \(A_i\times H\) and \(G\times B_j\) has total intersection 1 and is meet-irredundant by the factorwise witnesses with identity other coordinate. This proves the matching lower bound. To prove it for \(b\), choose normal subgroups \(L\triangleleft G,M\triangleleft H\) attaining (7). The product quotient by \(L\times M\) is \((G/L)\times(H/M)\). Its \(b_f\) is exactly the sum of their \(b_f\)'s by the preceding result, so (7) gives \(b(G\times H)\geq b(G)+b(H)\). This completes (3), and (4) follows from (1) by induction. The result uses no new calculation of the original affine example.

## 3. Explicit construction in every admissible prime characteristic

We now prove the family classification. The elementary binary icosahedral triangle presentation used below is also the one used by Kriebel for his specific matrices [K, §2]. We use it with uniform field parameters.

Let \(p>5\) be prime with \(p\equiv\pm1\pmod5\). By quadratic reciprocity for 5, \(5\) is a square in \(\mathbb F_p\), so choose \(t\) with \(t^2-t-1=0\). Every element of \(\mathbb F_p\) is a sum of two squares: the set of squares including zero has \((p+1)/2\) elements, and it intersects every translate of its negative by cardinality. Thus choose \(a,b\in\mathbb F_p\) such that
\[
                 (2a-1)^2+(2b-t)^2=t^2-3.
\]
This is possible since 2 is invertible. With \(c=b-t\), set
\[
 A=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
 B=\begin{pmatrix}a&b\\c&1-a\end{pmatrix}.
                                                        \tag{8}
\]
The sum-of-squares equation is exactly \(a(1-a)-bc=1\), so both matrices have determinant one. Also \(\operatorname{tr} B=1\) and \(\operatorname{tr}(AB)=b-c=t\). Directly \(A^2=-I\); Cayley–Hamilton gives \(B^2=B-I\) and \(B^3=-I\). For \(D=AB\),
\[
 D^2=tD-I,\quad D^3=tD-tI,\quad D^4=D-tI,\quad D^5=-I
\]
by successive use of \(t^2=t+1\). Thus \(A^2=B^3=(AB)^5=-I\).

The images of \(A,B\) in \(\operatorname{PSL}_2(p)\) satisfy the classical spherical presentation \(\langle a,b:a^2=b^3=(ab)^5=1\rangle\cong A_5\) (see [TP] and [K, §2]). The image of \(A\) is nonidentity, so simplicity of \(A_5\) implies that the generated image is an isomorphic copy of \(A_5\). The matrix group \(Q=\langle A,B\rangle\) contains \(-I\) and meets the scalar kernel in exactly \(\{I,-I\}\); therefore it has order 120 and the required quotient. This proves existence without requiring a classification of the subgroups of \(\operatorname{PSL}_2(p)\).

For necessity, any such \(Q\) contains an element of order 5 by Cauchy's theorem. Because \(p>5\), that element is diagonalizable over an algebraic closure, with reciprocal eigenvalues of order 5; their unordered pair is preserved by the field Frobenius automorphism. Hence \(p\equiv 1\) or \(-1\pmod5\). This proves the claimed exact prime range.

The companion exact diagnostic enumerates the generated matrices from (8) for all primes \(5<p\le1000\) admitting a root \(t\). It checks the relators, order 120, determinant one, element-order histogram, and the order-three/order-five splitting criterion stated below. All 78 such primes pass, including 11, 19, 29, 31, 41, 59 and 89. This is a finite arithmetic diagnostic of the uniform formula only, not a substitute for the all-prime proof.

## 4. Independent sets in the complement

The following elementary facts depend only on the stated quotient \(Q/\{I,-I\}\cong A_5\). Let \(z=-I\). Every involution in \(\operatorname{SL}_2(\mathbb F_p)\) equals \(z\): a matrix squaring to \(I\) is diagonalizable because \(p\ne2\), and determinant one forces its signs to agree. Hence every even-order subgroup of \(Q\) contains \(z\).

Every proper subgroup of \(A_5\) has independence number at most two. Here is a short proof. By Lagrange, simplicity, and the coset action, subgroup orders 15,20,30 are excluded: their indices 4,3,2 would embed the simple group \(A_5\) into a symmetric group of degree at most four. Thus the possible proper orders are \(1,2,3,4,5,6,10,12\). Except for order 12, the maximum length of an irredundant generating chain is bounded by the number of prime factors of the group order counted with multiplicity, at most two. An order-12 subgroup cannot act transitively on the five letters, since \(5\nmid12\). If it did not fix a letter its orbits would have sizes 2 and 3, forcing it into \((S_2\times S_3)\cap A_5\) of order 6, impossible. Thus it is a point stabilizer \(A_4\). An independent generating set of \(A_4\) must contain a 3-cycle and another element outside its cyclic subgroup; these two already generate \(A_4\), since the only possible intermediate overgroup of order 3 would have order 6, and an index-two quotient of \(A_4\) is impossible as it is generated by 3-cycles. Proper subgroups of \(A_4\) have independence number at most two as above. This proves the assertion. Consequently every independent set in \(A_5\) has size at most three, since from any independent set of size at least four, deleting one leaves an independent triple in a proper subgroup of its generated group, and that subgroup is proper in \(A_5\).

There is an independent generating triple of involutions in \(A_5\): the first two can be \((12)(34),(13)(24)\), generating the four-group that fixes 5, and the third \((12)(35)\), moving 5. Their common generated group cannot lie in a proper subgroup of order 1,2,3,4,5,6,10 (it contains the four-group and an additional element; none of orders 6,10 is divisible by 4), nor in an order-12 subgroup, since the unique letter fixed by their four-group is 5 and the third involution moves it. Thus they generate \(A_5\). Every pair generates a dihedral group (any group generated by two involutions is dihedral), necessarily proper since the product order in \(A_5\) is at most five. This triple is independent.

For subgroups \(J\le Q\) write \(\bar J\) for their projective image in \(A_5\). Any odd-order \(J\) embeds into \(A_5\), so is trivial or cyclic of order 3 or 5 by the proper subgroup orders above. If \(J\) contains \(z\) and \(|\bar J|\) is even, then every subgroup of \(J\) whose image is all \(\bar J\) has even order and hence contains \(z\), so is all of \(J\). Therefore a generating set of \(J\) is irredundant exactly if its indexed projected family generates \(\bar J\) irredundantly. In particular \(m(J)=m(\bar J)\) in this case. If \(J\) contains \(z\) and \(|\bar J|\) is odd, the quotient is trivial or cyclic of order 3 or 5, and \(J\) is cyclic of order 2,6 or 10: a lift of the generator together with the central element generates \(J\), and the coprime components give a cyclic group. Its independence number is at most two. A proper subgroup of \(Q\) cannot project onto \(A_5\), since it would have even order and contain the scalar kernel, giving order 120. Combining these facts, **every proper subgroup of \(Q\) has independence number at most two**, while \(m(Q)=i(Q)=3\) by lifting the independent generating triple from \(A_5\). These bounds coincide with the prior complement bounds of [K, Lemma 4], where they were proved in characteristic 29; we have given the field-independent argument.

The noncentral elements of \(Q\) have orders among \(3,4,5,6,10\). This follows from the quotient orders 2,3,5 and the central kernel of order 2: a lift of an involution has order 4 (there is no other involution in \(Q\)); lifts of elements of odd prime order have that order or twice it, with both possibilities obtained by multiplying by \(z\).

## 5. The independence number of the affine group

Fix any admissible \(p\), any \(Q\) as above, and put \(V=\mathbb F_p^2\) additively and \(G=V\rtimes Q\) with multiplication
\[
                  (v,g)(w,h)=(v+gw,gh).
\]
Every additive subgroup of \(V\) is an \(\mathbb F_p\)-subspace because \(p\) is prime. If a subgroup \(J\le Q\) preserves a line, its scalar action on the line is an injective homomorphism into \(\mathbb F_p^\times\): a determinant-one matrix in its kernel is upper unitriangular in a basis adapted to the line, and if nonidentity would have order \(p\), impossible since \(|Q|=120\) is prime to \(p\). Thus every reducible \(J\) is cyclic. In particular \(Q\) acts irreducibly. This argument is the one used for the characteristic-29 line stabilizer in [K, Lemma 6], here applied uniformly.

Let \(S\) be any independent set of \(G\), \(K=\langle S\rangle\), and \(J=\pi(K)\le Q\) its projection. Choose a minimal projection-generating subset \(T\subseteq S\), so \(|T|\le m(J)\). The corrected elements for \(S\setminus T\) as in §2.2 are independent elements of \(V\), hence there are at most two. If \(J\) is reducible, it is cyclic and \(m(J)\le2\) by §4, so \(|S|\le4\).

If \(J\) is irreducible, there is a stronger bound. The subgroup \(K_T=\langle T\rangle\) intersects \(V\) in a \(J\)-invariant subspace; this intersection is either \(V\) or zero. If it is \(V\), \(K_T=\pi^{-1}(J)\) within \(G\), since it contains \(V\) and projects onto \(J\); then every element of \(S\) lies in \(K_T\), so independence forces \(S=T\). If it is zero, \(K_T\) projects isomorphically onto \(J\). Every additional \(x\in S\setminus T\) is outside \(K_T\) by independence; multiplying by the inverse of the unique element of \(K_T\) with the same projection gives a nonzero vector of \(V\). The subgroup \(\langle K_T,x\rangle\) therefore contains the \(J\)-orbit of this vector, which spans \(V\) by irreducibility. It is the full preimage of \(J\) and contains every element of \(S\). By independence there is at most one such extra \(x\). Consequently
\[
               |S|\le m(J)+1\le4
               \quad\text{in the irreducible case}.  \tag{9}
\]
These arguments apply equally to non-generating independent sets.

To attain four, take the three lifted independent generators of \(Q\) from §4 in the designated complement, together with one nonzero translation. They generate \(G\) because \(Q\) acts irreducibly; each complement generator is essential by projection, and the translation is essential since the original complement contains no nonzero translation. Thus \(i(G)=4\) in all prime characteristics in the statement.

## 6. Exact faithful and unrestricted minimal-base values

### 6.1. The characteristic congruence and the strict side

The order-three and order-five elements of \(Q\) are diagonalizable (their orders are prime to \(p\)); in either case their eigenvalues are reciprocal primitive roots of their indicated order. Such an element has an invariant line over \(\mathbb F_p\) exactly when its order divides \(p-1\). Thus their splitting conditions are respectively \(p\equiv1\pmod3\) and \(p\equiv1\pmod5\). As \(p>5\), the absence of both splitting conditions in our prime range is precisely \(p\equiv-1\pmod{15}\).

Assume first this strict congruence. Any reducible subgroup \(J\le Q\) is cyclic embedded in \(\mathbb F_p^\times\). Since neither 3 nor 5 divides \(p-1\), its order is a power of 2 and at most 4 by the element-order list in §4. Hence \(m(J)\le1\). The reducible case of §5 then gives \(|S|\le3\). For irreducible proper \(J<Q\), §4 and (9) again give \(|S|\le3\).

It follows that if \(S\) is independent of size four, it projects onto all \(Q\). Furthermore, every minimal projection-generating subset \(T\subset S\) as in §5 has size three and generates a complement \(K_T\) isomorphic to \(Q\); otherwise the bound in (9) or the full-preimage case would contradict \(|S|=4\). The remaining fourth element is outside that complement. We next show that the central involution \(z_T\) of this complement belongs to every three-element omission subgroup \(\langle S\setminus\{x\}\rangle\).

If the omitted element is the one outside \(T\), the resulting group is \(K_T\), containing \(z_T\). Otherwise it contains the other two members of \(T\). Their projections form an independent pair in \(Q\), since the three projected elements of \(T\) are irredundant generators. The subgroup generated by the pair has even order: every odd-order subgroup of \(Q\) is trivial or cyclic of prime order, and cannot contain an independent pair. Thus it contains the unique involution \(z\) of \(Q\), and its lifted copy in \(K_T\) contains \(z_T\). This proves
\[
             z_T\in\bigcap_{x\in S}\langle S\setminus\{x\}\rangle .
                                                        \tag{10}
\]
Notice this conclusion uses all independent four-sets, not just a chosen explicit generating set.

Now suppose there were a meet-irredundant family \(H_1,\ldots,H_4\) of \(G\) with normal intersection \(L\). Its witnesses \(x_i\) from §2 form an independent four-set \(S\), and \(H_i\) contains \(\langle S\setminus\{x_i\}\rangle\). By (10), \(z_T\in L\). The projection of \(z_T\) acts on \(V\) as \(-I\), irrespective of the translation coordinate of the element. Hence the commutators of \(z_T\) with translations range over all of \(V\), because the conjugation difference on \(V\) is multiplication by \(-2\), invertible over \(\mathbb F_p\). As \(L\) is normal and contains \(z_T\), it contains \(V\).

Thus \(G/L\) is a quotient of \(Q\). Its independent-set cardinality is at most \(i(Q)=3\): any independent set of a quotient lifts to an independent set of the original group because a redundancy of lifts would project to a redundancy. But the given \(H_i/L\) have intersection 1 in \(G/L\) and are meet-irredundant, by their original witnesses (a witness outside \(H_i\) cannot map into \(H_i/L\) since \(L\subseteq H_i\)). This would require an independent set of size four in the quotient. The contradiction proves \(b(G)\le3\), covering all nonfaithful actions as well as faithful ones.

For a faithful lower bound of three, take two linearly independent translations \(v_1,v_2\in V\) and the scalar element \(z=-I\) in the designated complement. The subgroup omitting \(z\) is \(V\); those omitting \(v_1,v_2\) respectively intersect \(V\) in the two different one-dimensional spaces \(\mathbb F_p v_2,\mathbb F_p v_1\), because \(z\) acts by a scalar. Thus the three omission subgroups have total intersection 1, and the set \(\{v_1,v_2,z\}\) is independent (the translation omissions are witnessed by the distinct lines, and the scalar omission by projection). They are meet-irredundant. By the coset-action construction from §2, \(b_f(G)\ge3\). Therefore \(b_f(G)=b(G)=3\) in the strict congruence.

### 6.2. The split-odd case

In every other admissible prime characteristic, \(p\equiv1\pmod3\) or \(p\equiv1\pmod5\). Choose an element \(t\in Q\) of the corresponding odd prime order \(\ell\in\{3,5\}\). It has two distinct eigenlines over \(\mathbb F_p\), since the two reciprocal eigenvalues of odd order \(\ell>2\) are distinct. Choose nonzero vectors \(v_1,v_2\) on them and again take the central scalar \(z=-I\). The commuting elements \(z,t\) generate a cyclic subgroup of order \(2\ell\), with both eigenlines invariant.

Consider the four-element set \(\{v_1,v_2,z,t\}\) in the affine group. The subgroups omitting \(v_1\) and \(v_2\) respectively intersect the translation subgroup \(V\) in the different lines \(\mathbb F_p v_2,\mathbb F_p v_1\), because their two matrix generators preserve each line. The subgroups omitting \(z\) and \(t\) have projections of orders \(\ell\) and 2, respectively. Hence any common element of the four omission subgroups has trivial projection (the latter projections have trivial intersection), and thus is a translation. Its membership in the first two forces it to be zero. The four generators are independent: the missing translation is not in the other invariant line, and each missing scalar or odd element is detected by the coprime projection. Therefore their four omission subgroups form a faithful meet-irredundant family. It gives \(b_f(G)\ge4\). The bounds \(b_f(G)\le b(G)\le i(G)=4\) give equality throughout. This proves the remaining case of (5).

In particular the characteristic-11 witness from [K] belongs to the split-five case, whereas characteristic 29 belongs to the strict side although its order-four elements can split. The exact criterion is splitting of an odd-order element (of order 3 or 5); no assumption that every noncentral element acts irreducibly is needed.

## 7. Consequences, references and priority scope

Combining the direct-product law and the characteristic classification, any finite product of \(t\) groups from the strict side and \(s\) from the split side has
\[
            b_f=b=3t+4s,\qquad i=4t+4s.
\]
Thus the gap is precisely \(t\), including faithful-action restriction. This holds for repeated or mixed prime characteristics, regardless of possible common quotients among the factors. The original Kourovka counterexample, already confirmed by Cameron as recorded in the current source, is untouched. The new results are the exact product amplification, the uniform prime and extension-field classifications, and the independent-set obstruction (10) in the strict range. We make no minimal-order or maximal-ratio claim.

[C1] P. J. Cameron, *Problems*, historical Problem 37, actual author page https://cameroncounts.github.io/web/QM/oldprob.html . This gives the normal-bottom Boolean meet-semilattice formulation.

[C2] P. J. Cameron, *Some measures of finite groups related to permutation bases*, actual Proposition 3.1–3.2 and Corollary 3.3, https://webspace.maths.qmul.ac.uk/p.j.cameron/odds/baseabs.pdf ; also *Groups, lattices and bases*, 6 August 2014, https://cameroncounts.wordpress.com/2014/08/06/groups-lattices-and-bases/ .

[C3] P. J. Cameron, *Independence and bases: Theme and variations*, Model Theory 3 (2024), §6, https://msp.org/mt/2024/3-2/mt-v3-n2-p08-p.pdf . The normal-bottom and maximal base/independence equivalence is explicit prior.

[CC] P. J. Cameron and P. Cara, *Independent generating sets and geometries for symmetric groups*, J. Algebra 258 (2002), 641–650, DOI 10.1016/S0021-8693(02)00648-3, Theorem 1.1 p.642 (normal-subgroup lifting bound for independent generators, whose argument is attributed to Whiston), author's preprint https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/igsgsn.pdf . This antecedent and its routine independent-set application are credited; the product assertion for the base invariants is the relevant amplification.

[K] Alec Kriebel, *A counterexample to Kourovka Notebook Problem 16.45*, v1.0.1, September 23, 2026, Zenodo 10.5281/zenodo.22929486. Actual author manuscript https://aleckriebel.com/research/kourovka-problem-16-45-counterexample/Kourovka_16_45_Counterexample_v1.0.1.pdf (especially §§1.1–1.2, 2–4). Actual maintained author page https://aleckriebel.com/research/kourovka-problem-16-45-counterexample/ explicitly records the characteristic-29 and characteristic-11 results and scope, and the notebook's confirmation. The original counterexample, complement order/quotient calculation for those particular matrices, line-stabilizer trick, all-actions bound in characteristic 29, and the positive split example are expressly prior.

[TP] The standard spherical \((2,3,5)\) presentation of \(A_5\), as in Coxeter–Moser, *Generators and Relations for Discrete Groups*, and also explicitly in the independent actual source [K, §2, p.3]. Simplicity of \(A_5\), its elementary permutation action, and the quadratic reciprocity criterion \((5/p)=1\iff p\equiv\pm1\pmod5\) are classical.

The actual [K] PDF and author page were directly checked. Scoped current searches for the faithful/all-action base invariants, direct products, characteristic dependence, Kourovka 16.45 and Kriebel retrieved the exact prior single counterexample and adjacent independence-number generation results but no matching general base product theorem or all-prime binary-icosahedral classification in the retrieved literature. Preliminary independent raw WRS 14,045/AIRR 5,212 and own repository full path aliases were clear of these exact proposed extensions, with one unrelated citation false positive. Fresh final independent mathematical and scoped source review receipt follows below. No absolute priority claim is made.


## 8. Full finite-field extension: the strict gap is confined to prime fields

The preceding prime-field theorem is only one level of a sharper phenomenon. We now classify the same matrix-action family over every finite field of characteristic greater than five. Write \(q=p^f\), \(f\ge1\), and let \(Q\le\operatorname{SL}_2(\mathbb F_q)\) have order 120 and quotient \(A_5\) by its scalar center \(\{I,-I\}\). Let \(G_q=\mathbb F_q^2\rtimes Q\), with the additive group taken over its prime field.

**Theorem 3.** Such a matrix group \(Q\) exists if and only if \(q\equiv\pm1\pmod5\). For every such embedding and every \(f\ge2\), one has
\[
 b_f(G_q)=b(G_q)=i(G_q)=
 \begin{cases}
  2f+2,&p\equiv1\pmod3\text{ or }p\equiv1\pmod5,\\
  2f+1,&\text{otherwise}.
 \end{cases}                                                   \tag{11}
\]
For \(f=1\) the values are precisely those in (5). Consequently among all admissible finite fields of characteristic greater than five, the affine matrix-action family has a strict gap exactly when the field is prime and its characteristic is \(-1\bmod15\). In particular splitting is governed by the **prime field**, not by the field of coefficients, for the extended minimal-base values.

Here \(b_f\) denotes the faithful invariant; the subscript in \(b_f\) does not vary with the extension degree \(f\).

**Existence and abstract complement bounds.** The necessity argument of §3 applies over every \(\mathbb F_q\): a projective element of order five lifts to an element whose eigenvalues have order five or ten, and the eigenvalues are reciprocal, so Frobenius \(x\mapsto x^q\) permutes the two and \(q\equiv\pm1\bmod5\). Conversely for this congruence choose a primitive fifth root \(\zeta\) in the quadratic extension of \(\mathbb F_q\). Its Frobenius image is \(\zeta\) or \(\zeta^{-1}\), so \(\zeta+\zeta^{-1}\in\mathbb F_q\) satisfies \(u^2+u-1=0\), as follows by dividing \(1+\zeta+\cdots+\zeta^4=0\) by \(\zeta^2\). Thus \(t=-u\) solves \(t^2-t-1=0\) in \(\mathbb F_q\). The sum-of-two-squares argument in §3 works verbatim, since the set of squares of a finite odd field has \((q+1)/2\) elements. The matrix formulas, determinant identities, presentation argument and scalar kernel computation there apply unchanged. Section 4 used only the abstract structure and the unique involution property in determinant-one matrices over odd characteristic, so all its conclusions apply to these \(Q\) as well.

**Independent sets and the natural prime-field representation.** Regard \(V=\mathbb F_q^2\) as a \(2f\)-dimensional \(\mathbb F_p\)-space. Let \(S\) be any independent subset of \(G_q\) and let \(J\le Q\) be the projection of its generated subgroup. As in §5 choose a minimal projection-generating subset \(T\subseteq S\) with \(|T|\le m(J)\) and \(K_T=\langle T\rangle\). For each \(x\in S\setminus T\), choose \(g_x\in K_T\) with the same projection and put \(v_x=xg_x^{-1}\in V\). Denote \(W_0=K_T\cap V\), an \(\mathbb F_p[J]\)-submodule. If one of the corrected vectors lay in
\[
 W_0+\sum_{\substack{y\in S\setminus T\\y\ne x}}\mathbb F_p[J]v_y,
\]
then, since conjugation of \(V\) by elements of \(K_T\) realizes \(J\), the whole displayed additive subgroup would lie in \(\langle S\setminus\{x\}\rangle\). Indeed it contains \(W_0\) there, and it contains each \(v_y=yg_y^{-1}\) and all its \(J\)-conjugates and prime-field linear combinations. It would follow that \(x=v_xg_x\) lies in the omission subgroup, contradicting independence. In any ordering of the corrected vectors the chain of \(J\)-submodules formed by adding them to \(W_0\) therefore strictly increases at each step.

Since \(p>5\), Maschke's averaging argument applies to \(J\) (its order divides 120 and is invertible). Every invariant subspace admits an invariant complement: take any linear projection onto it and average over \(J\). Thus each successive nonzero quotient of the chain is isomorphic to a \(J\)-submodule of \(V\). In any situation where \(V\) has no one-dimensional \(\mathbb F_p[J]\)-submodule, every increment is at least two-dimensional and consequently
\[
 |S\setminus T|\le f.                                          \tag{12}
\]
Without that situation the elementary strict-chain bound gives \(|S\setminus T|\le2f\).

For a noncyclic \(J\), there is no invariant \(\mathbb F_q\)-line. The proof from §5 applies over \(\mathbb F_q\): a line stabilizer embeds into \(\mathbb F_q^\times\), because the kernel of its scalar character is unitriangular with all nonidentity elements of order \(p\). Thus a subgroup preserving a line must be cyclic. A one-dimensional \(\mathbb F_p\)-submodule would span an invariant \(\mathbb F_q\)-line, so it is impossible. The bound (12) yields \(|S|\le f+3\).

If \(J\) is cyclic of order not divisible by two distinct primes, its order is one of \(1,2,3,4,5\) by §4 and \(m(J)\le1\). In this case \(|S|\le2f+1\). The only remaining cyclic groups have order \(6\) or \(10\), with \(m(J)\le2\). In the absence of the prime-field odd splitting conditions, the respective order-three or order-five element has no eigenvalue in \(\mathbb F_p\), since any eigenvalue there would have that prime order and divide \(p-1\); it therefore cannot preserve a one-dimensional prime-field subspace. Again (12) applies, giving \(|S|\le f+2\). If an odd split condition does hold, the unrestricted chain bound suffices and gives \(|S|\le2f+2\).

For \(f\ge2\) we have \(f+3\le2f+1\). Combining all cases proves the claimed upper value for \(i(G_q)\).

**Faithful lower bounds and exact equality.** First suppose neither odd splitting condition holds. Choose an arbitrary prime-field basis \(v_1,\ldots,v_{2f}\) of \(V\) and put \(z=-I\in Q\). The independent family consisting of these translations and \(z\) has size \(2f+1\). Indeed the omission subgroup for \(v_j\) intersects \(V\) in the span of the other basis vectors, since \(z\) acts by \(-1\), while the omission subgroup for \(z\) is \(V\). Each omitted element is outside its omission subgroup; the total intersection is the common intersection of the coordinate hyperplanes inside \(V\), which is zero. Section 2 then gives \(b_f(G_q)\ge2f+1\).

If an odd splitting condition holds, choose \(t\in Q\) of the corresponding prime order \(\ell\in\{3,5\}\) (both orders exist by §4). Its two eigenvalues are distinct reciprocal primitive \(\ell\)-th roots in \(\mathbb F_p^\times\), so its two eigenspaces in \(V\) are \(\mathbb F_q\)-lines on each of which \(t\) acts as a prime-field scalar. Choose prime-field bases of both lines and concatenate them as \(v_1,\ldots,v_{2f}\). Take the family of these translations together with \(z\) and \(t\). For each omitted vector, its omission subgroup intersects \(V\) exactly in the coordinate hyperplane of the other basis vectors: both scalar-on-line generators preserve that hyperplane. The omission subgroups for \(z\) and \(t\) project onto subgroups of coprime orders \(\ell\) and two, so their intersection is contained in \(V\). Consequently total intersection is zero, and each omitted element is again outside its omission subgroup, either by the coordinate hyperplane or by projection. Thus \(b_f(G_q)\ge2f+2\).

The universal inequalities \(b_f\le b\le i\) and the proved upper bounds give equality and (11) for all \(f\ge2\). The prime-field case has already been proved in §§5–6, and differs exactly in the nonsplit case.

As a concrete distinction, for \(p=7\) and \(f=2\) the field size 49 admits the complement, but neither odd splitting condition holds over \(\mathbb F_7\), and all three invariants are five. For \(p=11,f=2\) the field size 121 admits the complement and the order-five action splits over its prime field, so all three invariants are six. For \(p=29,f=1\) the original strict gap remains, but it disappears in every extension degree greater than one, although the prime-field eigenvalue obstruction is unchanged.

By Theorem 1, extension-field factors contribute equal additive values and only strict prime-field factors contribute a nonzero difference. Thus the exact direct-product amplification also has a complete answer for arbitrary products of all these finite-field matrix-action groups.

## Final audit and exact diagnostic receipt (1 January 2027)

The original prime-field argument and direct-product theorem (31,864 UTF-8 bytes) were independently reconstructed by the root and prior-art reviewers and passed. The integrated all-finite-field mathematics (40,260 UTF-8 bytes before this editorial receipt) was independently cold-reviewed in full by a separate reviewer; the root independently reconstructed the new Section 8 module-increment argument and faithful witness families. All mathematical checks passed. No changes to the proved mathematics were made in adding this receipt.

The separate exact diagnostic `CameronKriebel-BinaryIcosahedralPrimeCharacteristicExactConstructionCheck.js` checks all 78 admissible prime characteristics up to 1000, the exact generated complement order and element-order histogram, and the split criterion. It reports PASS. It can be replayed in a JavaScript shell with `print`, or with Node by first defining `global.print=console.log` and loading the file. This is a finite diagnostic of the formulas, not a substitute for the uniform construction or the group-theoretic proofs.

The actual prior Kriebel PDF and author page were directly read, including the known characteristic-29 and characteristic-11 examples and the question of the possible gap. Current targeted searches and independent raw whole-record WRS 14,045 and AIRR 5,212 screens found no competing exact extension/product result within the retrieved scope. The fresh full own-tree snapshot at commit 4158c116 (87,505 paths) gave no matching Kriebel/base-gap aliases. All novelty language is scoped to the exact product theorem and the full matrix-action family classification, not the prior counterexample or a claim of absolute priority.
