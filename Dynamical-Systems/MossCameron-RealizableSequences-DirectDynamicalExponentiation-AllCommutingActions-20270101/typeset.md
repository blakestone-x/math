# Direct dynamical exponentiation of realizable sequences via a canonical collapse of commuting actions

Blake Stone — January 1, 2027

## Abstract

Moss proved in 2003 by arithmetic divisibility and positivity that if \(u(n)\) counts the fixed points of the \(n\)-th iterate of a permutation, then \(u(n)^n\) is also realizable. Cameron's historical problem H45 explicitly asks for a dynamical construction from the realizing system itself. We give such a construction on the space of periodic words, without inverting the fixed-point counts. More generally, for any ordered family of commuting permutations we construct a single permutation, on the common finite-period portion of the original space, whose fixed points at every iterate are **exactly** the simultaneous fixed points of the given actions. This gives direct realizations of multidimensional word powers, polynomial exponents, and joint fixed-point counts. The construction is canonical for equivariant relabellings and injective equivariant maps; no construction with the same fixed-set requirements can be natural under all equivariant surjections.

## 1. Source and general theorem

For a permutation \(T\) of a set \(X\), write
\[
 \operatorname{Fix}_n(T)=\{x:T^nx=x\},\qquad
 u(n)=|\operatorname{Fix}_n(T)|.
\]
The counting application assumes these cardinalities finite for every \(n\ge1\). A sequence so obtained is called realizable.

P. B. Moss, *The Arithmetic of Realizable Sequences*, University of East Anglia PhD thesis, October 2003, [actual thesis](https://www.math.stonybrook.edu/theses/thesis03-5/part1.pdf), Theorem 2.1.4 (printed pp. 17–19) proves realizability of \(u(n)^n\) by arithmetic divisibility and nonnegative orbit-count conditions. Corollaries 2.1.5–2.1.6 give \(u(n)^{a n^k}\) and then \(u(n)^{h(n)}\) for polynomials with nonnegative integer coefficients. These existence assertions are established prior results. On his [actual historical problem list, H45](https://cameroncounts.github.io/web/QM/oldprob.html), Peter Cameron specifically asks for a pair \((X',T')\) realizing the transformed sequence **in terms of** an original pair \((X,T)\). He also gives a direct construction for the separate transformation \(u(n^k)\) via a divisibility rule on orbit lengths. Our theorem solves the direct-variable-power construction, not the already-known existence assertion or Cameron's already-supplied time-change construction.

**Theorem 1 (Simultaneous-period collapse).** Let \(T_i\), \(i\in I\), be a well-ordered family of pairwise commuting permutations of a set \(Y\). Define
\[
 Y_*=\bigcup_{n\ge1}\bigcap_{i\in I}\operatorname{Fix}_n(T_i).
\]
There is an explicit permutation \(U\) of \(Y_*\), obtained by applying a finite product of powers of the \(T_i\)'s at each point, such that for every \(n\ge1\)
\[
 \operatorname{Fix}_n(U)=\bigcap_{i\in I}\operatorname{Fix}_n(T_i).
\qquad \text{(1)}
\]
The construction is natural under injective equivariant maps between systems with the same ordered indexing family; in particular it is invariant under equivariant relabelling. It does not require the common action orbits to be finite, provided their points belong to \(Y_*\). For a finite list of commuting permutations, membership in \(Y_*\) is just periodicity under each individual permutation.

**Proof.** For \(y\in Y_*\), let \(m_i(y)\) denote its smallest positive period under \(T_i\), and \(E(y)\) the least common multiple of all these periods. The latter is finite by the definition of \(Y_*\), since every period divides some common finite \(n\). For an empty family use \(E=1\). Each period \(m_i\), and hence \(E\), is invariant under every \(T_j\) by commutativity and invertibility. This remains true on their whole joint orbit, so all the choices made below are constant on that orbit.

Write \(E=\prod_{p\mid E}p^{a_p}\). For each prime divisor \(p\) of \(E\), choose the least index \(i_p\) for which \(v_p(m_{i_p}(y))=a_p\); it exists because the finite maximum is attained. By CRT choose the unique residue \(e_p\in\{0,1,\ldots,E-1\}\) with
\[
 e_p\equiv1\pmod{p^{a_p}},
 \qquad e_p\equiv0\pmod{E/p^{a_p}}.
\qquad \text{(2)}
\]
Define
\[
 U(y)=\left(\prod_{p\mid E}T_{i_p}^{\,e_p}\right)(y).
\qquad \text{(3)}
\]
For \(E=1\) the product is empty and is the identity. Since the choices are constant on the joint orbit, \(U\) restricts there to a fixed product of commuting permutations and is invertible, with inverse given by the same product with negative exponents. Thus \(U\) is a permutation of \(Y_*\).

On that joint orbit, each \(V_p=T_{i_p}^{e_p}\) has point period exactly \(p^{a_p}\). Indeed its period is \(m_{i_p}/\gcd(m_{i_p},e_p)=p^{a_p}\) by (2). The transformations commute, and all other primes have periods coprime to this prime-power period. Their product has period exactly \(E\) at every point: certainly \(U^E y=y\). Conversely if \(U^n y=y\), raise this relation to \(E/p^{a_p}\). The factors \(V_q\), \(q\ne p\), disappear, leaving \(V_p^{\,n E/p^{a_p}}y=y\). Since \(E/p^{a_p}\) is coprime to \(p\), this forces \(p^{a_p}\mid n\). Repeating for each prime proves \(E\mid n\).

By definition \(E\mid n\) is equivalent to \(T_i^n y=y\) for every \(i\), proving (1). Every injective equivariant map preserves each smallest point period exactly (equality in the target lifts by injectivity), hence preserves \(E,i_p,e_p\), and commutes with (3). This proves the naturality assertion. \(\square\)

This is a pointwise construction: even when a joint orbit is infinite we neither choose a transversal of an orbit partition nor introduce new points. The well-order matters only to make a choice canonical when two indices supply the same largest prime-power period. In the finite-list case it is just the given order of the list.

## 2. Direct solution to the word-power problem

Let \(k\ge1\), and on the set of all arrays \(Y=X^{\mathbb Z^k}\) define translations
\[
 (\sigma_j f)(v)=f(v+e_j)\quad(1\le j\le k),
 \qquad (\widehat T f)(v)=T(f(v)).
\]
All \(k+1\) permutations commute. Apply Theorem 1 in this order to their common finite-period portion \(Y_*\). This consists of arrays periodic along each coordinate axis whose finite set of occurring letters all have finite \(T\)-period. Indeed a common period gives these properties, and conversely the least common multiple of the coordinate periods and the periods of the finitely many letters is a common period.

The simultaneous fixed set at \(n\) is precisely the arrays obtained by choosing a function
\[
 (\mathbb Z/n\mathbb Z)^k\longrightarrow \operatorname{Fix}_n(T).
\]
The bijection is extension by \(n\)-periodicity in each coordinate. There are \(n^k\) positions, so Theorem 1 yields
\[
 |\operatorname{Fix}_n(U)|=u(n)^{n^k}.
\qquad \text{(4)}
\]
This is the requested direct dynamical construction for \(k=1\), and gives the full multidimensional form on a concrete array space for every \(k\ge1\). At a particular word it uses only its coordinate periods and the periods of its finitely many letters; the word itself need not be replaced by an artificially labelled orbit of a given size. No count inversion or positivity estimate enters.

For \(k=0\) the ordinary original permutation gives exponent \(n^0=1\). Finite Cartesian products of these constructions realize \(u(n)^{h(n)}\) for every polynomial \(h(n)=\sum_k c_k n^k\) with \(c_k\in\mathbb Z_{\ge0}\), using \(c_k\) copies of (4) in dimension \(k\); a zero exponent means the singleton identity system. This is a direct realization of Moss's previously proved polynomial-exponent existence theorem. Different factors may come from different original permutations, and their counts multiply as usual.

Theorem 1 also directly realizes the simultaneous fixed sets of any finite commuting family with finite joint fixed counts, including subactions on subspaces of arrays and other originally specified sets. The argument works for any cardinal number of positions where the simultaneous fixed sets make sense; the displayed finite counts are the consequence relevant to H45.

## 3. Why arbitrary equivariant quotients cannot be included in the naturality assertion

The construction above is canonical under equivariant bijections and embeddings. This is the strongest possible general category of naturality in the following precise negative sense.

**Proposition 2.** There is no rule which assigns to every set with two commuting permutations a permutation of its common finite-period portion satisfying (1), and which commutes with **all** equivariant maps (or even with all equivariant surjections).

**Proof.** Fix a prime \(p\) and consider the set \(V=\mathbb F_p^2\) with the two translations by the standard basis vectors as the commuting actions. Its entire set is the common finite-period portion. Every translation of \(V\) is an equivariant automorphism. If a proposed rule is natural for equivariant surjections, its assigned permutation \(U_V\) must commute with every translation. Hence \(U_V(v)=v+w\) for a fixed \(w=U_V(0)\), by evaluating the commutation at the zero point. Condition (1) at \(n=1\) forces \(w\ne0\), since neither basis translation has any fixed point.

Form the quotient \(W=V/\langle w\rangle\), carrying the two induced commuting translations. The quotient map is equivariant and surjective. Naturality forces the assigned map on \(W\) to be the identity, since the image of \(U_V(v)=v+w\) equals the image of \(v\). But not both standard basis vectors can lie in the one-dimensional subspace \(\langle w\rangle\). Therefore at least one induced basis translation on \(W\) is nonidentity and has no fixed point. The simultaneous fixed set at \(n=1\) is empty, contradicting the fixed-set property (1) of the identity map on the nonempty \(W\). \(\square\)

Commutativity is likewise indispensable for a theorem on the same underlying set with these exact joint fixed sets. For instance on three points take the involutions \((1\,2)\) and \((2\,3)\). Their simultaneous fixed set at \(n=1\) is empty and at \(n=2\) consists of all three points. No permutation of a three-point set has every point fixed by its square but none fixed by itself, since that would partition an odd number of points into two-cycles. This illustrates an obstruction to generalizing the collapse to arbitrary noncommuting systems; no such generalization is asserted here.

## 4. Attribution and scope

The arithmetic realizability closure is exactly credited to Moss's 2003 thesis Theorem 2.1.4 and Corollaries 2.1.5–2.1.6, which were read directly. The source H45 explicitly requests the direct construction that was not furnished by the arithmetic existence proof. The related index-time-change work of Sawian Jaidee, Patrick Moss and Tom Ward, *Time-changes preserving zeta functions* (arXiv:1809.09199), concerns universally realizability-preserving time changes and is not asserted here as new.

The new proof is the explicit commuting-action collapse and its application to actual periodic arrays, together with its sharp functoriality limitation. It is not a claim that realizability of \(u(n)^n\) itself was open after 2003.

Fresh broad current keyword and actual primary searches identified the older arithmetic results, constant-alphabet shift, and time-change literature, but no matching simultaneous-period direct construction for H45. Independent raw WRS/AIRR and cached own aliases were searched without exact match; fresh own main 9e00318 (16:00 UTC, 86,966 paths) found no matching result. Independent full internal mathematical cold reconstructions by the prior reviewer and coordinating reviewer both passed; the 16:02 current primary recheck returned the exact source question and adjacent realizability/time-change literature, without a matching direct construction.
