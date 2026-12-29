# An all-order presentation and exact automorphism/derivation equations for finite-poset hyper incidence algebras (frozen 2026-12-29)

Primary: Khrypchenko–Quintero Vanegas, *Hyper incidence algebras*, arXiv:2612.44810v1, 28 December 2026, https://arxiv.org/html/2612.44810v1 , actual Eq.(3), Section 5.10 block products of order 3 (including weight-zero products zero), Lemma 6.4 endomorphism tests in order 3, Theorem 5.14 order-3 derivations and Theorem 6.5 order-3 multiplicative automorphisms, general decompositions Theorems 5.2, 6.2. Original Quintero Vanegas arXiv:2612.30672v1 §3 associative hypermatrix multiplication. Earlier nonassociative partial-flag products are distinct (source Introduction cites Johnson–Wakefield). We give a complete explicit quadratic-linear presentation in every order, with terminating rewrite to strict-chain normal form and a finite covering-arrow polynomial parametrization of all idempotent-fixing automorphisms and linearized equations for all idempotent-fixing derivations. This generalizes the order-3 block mechanism and prior general inner decompositions; not a first automorphism/derivation classification in order 3, not a simplified closed-form group decomposition for arbitrary interval types, and not a literally numbered open conjecture.

Depends on audited and compiled all-order filtration theorem exact15881B the published companion filtration proof, specifically its canonical compatible cube basis and product factorization. Base own exact IDs zero, fresh direct WRS13749 both IDs and topics zero, historical and 90d source gates previously clear for the structural companion. This new presentation has its own final precise priority gate pending; no external priority assertion. Source order3 Lemma5.10 and Lemma6.4 inspected directly, and are explicitly credited.

## 1. Generators, relations and theorem

Let P be a finite nonempty poset, R a nonzero commutative ring with unit, d≥2, n=d−2, and A the source associative hyper incidence algebra on weakly increasing d-tuples, with exact natural basis product (1) below. Take the directed graph with vertices P, and for every strict comparable pair x<y, introduce arrows p_xy and D_j(xy) for j=1,...,n. Its path algebra over R has vertex idempotents e_x; we use composition in the incidence convention x→y followed by y→z. For convenience set p_xx=e_x and D_j(xx)=0, not additional arrows. The quotient by the following relations, for every strict triple x<y<z and indices in [n], is exactly A:

(P) p_xy p_yz = p_xz;

(Z) D_j(xy) D_k(yz) = 0 if j≥k;

(L) p_xy D_j(yz) = D_j(xz) − D_j(xy)p_yz − ∑_{k=j+1}^n D_j(xy)D_k(yz).

Noncomposable products are zero as in the path algebra. In particular the equivalent rearranged (L) is a twisted Leibniz rule
D_j(xz)=p_xy D_j(yz)+D_j(xy)p_yz+∑_{k>j}D_j(xy)D_k(yz).

The presentation is a complete normal form: every element is uniquely an R-linear combination of words

D_{s1}(x,v1) D_{s2}(v1,v2) ... D_{sk}(v_{k−1},vk) p_{vk,y},

where x=v0<v1<...<vk≤y is a strict chain and s1<...<sk in [n], with terminal p allowed to be e_y if vk=y. The empty word of D's means p_xy (including e_x if x=y). Moreover p,D arrows for covers alone generate A; noncover arrows can be eliminated recursively via (P),(L). Thus this gives a concrete finite presentation on the Hasse quiver with d−1 colors, by substituting the specified recursive words into the finitely many relations, not claiming a minimal relation set.

Consequences: exact polynomial equations on a family of cover-block (d−1)×(d−1) matrices characterize all R-linear algebra endomorphisms fixing each e_x. Such a family gives an automorphism exactly when each cover matrix is invertible over R. Linearizing the same finitely many equations at the identity gives precisely R-linear derivations annihilating all e_x, with unique extension from their cover matrices. This extends the tractable all-order normal form to a concrete all-order algebraic parameterization; computing normalized derivation spaces over fields reduces to a finite explicit linear system. The full automorphism and derivation decompositions involving inner factors are already source results (Theorems 5.2,6.2), not claimed new.

## 2. Source multiplication and concrete generator identities

For matching endpoint y the actual source product, reindexed with n=d−2, is

E(x,a,y) E(y,b,z)
= ∑_{t=0}^n E(x,a_1,...,a_t,b_{t+1},...,b_n,z)
− ∑_{t=1}^n E(x,a_1,...,a_{t−1},y,b_{t+1},...,b_n,z).  (1)

A nonmatching endpoint yields zero, all tuples are sorted, and e_x=E(x,x,...,x,x) are complete orthogonal idempotents. Use the same notation for intended concrete generator images in A:

p_xy=E(x,x,...,x,y), all interior slots x.
D_j(xy) is the difference of two natural tuples with endpoints x,y: interior slots before j equal x, slots after j equal y, slot j equals y in positive term and x in negative term.

For x=y the formulas give e_x and zero as stipulated. For strict x<y, D_j are compatible one-slot cubes. Verify all relations:

(P) With left interiors x and right interiors y in product p_xy p_yz, negative cut t equals positive cut t−1. The only unmatched positive cut n equals p_xz.

(Z) In a positive cut of a product of the two single-slot cubes, survival requires retaining j in left prefix and k in right suffix, i.e. j≤t<k; in a negative cut it requires j<t<k. When j≥k none survives. This is already the compatible-cube product lemma from the all-order filtration theorem. When j<k, every surviving term is the same two-mark cube with interior nominal x before j, y between j and k, z after k, marks y−x at j and z−y at k. Positive count is one more than negative, giving precisely that cube.

(L) Work in the free tensor module on interior coordinates with fixed endpoints x,z (sorted tuples span a submodule). Denote coordinate vector at v by e_v. For p_xy D_j(yz), all positive cuts t<j and negative cuts t<j survive; the negative cut t corresponds to positive t−1 because the right nominal coordinate before j is y, also the inserted value. Hence only positive cut j−1 remains, yielding

e_x^{⊗(j−1)} ⊗ (e_z−e_y) ⊗ e_z^{⊗(n−j)}.

For D_j(xy)p_yz, cuts survive t≥j (positive) and t>j (negative), and every surviving cut yields the identical tensor (all coordinates after mark are y), with signed count one. The result is

e_x^{⊗(j−1)} ⊗ (e_y−e_x) ⊗ e_y^{⊗(n−j)}.

The concrete D_j(xz) has prefix x, mark e_z−e_x, suffix all z. Subtracting p_xy D_j(yz) and D_j(xy)p_yz therefore leaves

e_x^{⊗(j−1)} ⊗ (e_y−e_x) ⊗ [e_z^{⊗(n−j)}−e_y^{⊗(n−j)}].

The suffix difference telescopes over k=j+1,...,n as a sum with initial y coordinates, one difference e_z−e_y at slot k, and final z coordinates. By the increasing-color product calculation in (Z), each summand is exactly D_j(xy)D_k(yz). This proves (L). If j=n the suffix is empty and difference zero. If any consecutive endpoints coincide, the same relation reduces to identities with p_xx=e_x, D_j(xx)=0. No division or characteristic restriction.

## 3. Presentation and terminating reduction

Let Q be the asserted quotient path algebra. The concrete generators in A satisfy the relations just verified, hence define an R-algebra homomorphism F:Q→A preserving vertex idempotents. Orient (P) to combine adjacent p letters, (Z) to replace non-increasing adjacent D colors by zero, and (L) from a subword pD to the combination on its right-hand side.

For any nonempty path word consider the lexicographically ordered pair of nonnegative integers
(number of p letters, number of pairs of positions consisting of a p letter preceding a D letter).
Each nonzero rewritten summand strictly decreases this pair:
- (P) removes one p;
- (L)'s D_j(xz) term removes one p;
- its D_j(xy)p_yz term merely swaps adjacent p,D, leaving the number of p unchanged and reducing inversions by exactly one;
- each D_j(xy)D_k(yz) term removes the p;
- (Z) terminates that term.
Counts include all positions in the whole word, not just the selected subword. All terms remain valid paths with the same endpoints. Hence induction on this well-founded pair proves every path word is a combination of words with no adjacent pD, no adjacent pp, and no non-increasing adjacent D colors. Such a path is a strictly increasing-color sequence of D's followed by at most one p; if it ends at a D, append the terminal vertex idempotent p_yy. The empty path is already e_x. Thus the displayed normal forms span Q. No separate confluence claim is needed.

Under F, the normal word with marked slots s1<...<sk and chain x<v1<...<vk≤y maps to exactly the canonical compatible cube indexed by these slots and nominal chain values, defined in the prior filtration theorem; we briefly justify here. A single D has nominal x before its mark and y thereafter. Multiply increasing marks through consecutive chain endpoints: all surviving positive and negative cut terms agree in the common gap, and positive count exceeds negative by one, so induction gives the canonical cube for all marks, ending at vk. Multiplication by terminal p_{vk,y} holds vk in all slots, leaving the same cube with endpoint extended to y by the same cut cancellation. Empty mark words are p_xy. These images are independent and span A: their leading natural tuples choose the later nominal value at every mark, and all other terms decrease a coordinate; the leading tuples are in bijection with natural sorted tuples by marking strict ascents in the interior, starting at x. This is an integral unitriangular basis. Consequently F is surjective, and any element of ker F expressed as a linear combination of normal forms must have all coefficients zero. Thus F is injective and normal form is unique. The presentation works in arbitrary characteristic including |P|=1 (singleton poset) and n=0 ordinary incidence algebra.

For cover generation: if x<z is not a cover, choose y covering x with y<z (possible on a saturated chain). Relation (P) expresses p_xz via p_xy p_yz; rearranged (L) expresses D_j(xz) as sum of products involving only arrows on the strictly shorter intervals [x,y] and [y,z]. Induct on interval cardinality. This terminates for all noncover arrows; choose one such y for each comparable noncover pair and retain these as fixed recursive expressions in covers. Substitution in (P),(Z),(L) gives explicitly finitely many relations on cover arrows alone. This is a standard elimination of defined generators: the recursive equations are original relations, so replacing these generators does not change the algebra. No claim of a minimal relation system.

## 4. Polynomial parameterization of automorphisms and endomorphisms

Denote by E_x the constant-tuple idempotent in A, to distinguish from its path generator if necessary. Any R-algebra endomorphism Φ fixing each E_x maps the endpoint block E_x A E_y to itself, because Φ(E_x a E_y)=E_x Φ(a) E_y. For a cover x<y the block has free rank n+1=d−1: precisely one tuple jump, in any of d−1 gaps. Our p_xy,D_1(xy),...,D_n(xy) form a free basis of this block (alternatively canonical marked basis on a cover, with at most one strict interior ascent).

Thus normalized endomorphisms must assign to each cover an arbitrary (n+1)×(n+1) matrix M_xy, with columns the images of p,D_j in this block. Conversely, given such matrices, define candidate images X_xy,Y_j(xy) in A recursively: on covers use their columns; on diagonal put X_xx=E_x,Y_j(xx)=0; on noncovers x<z use the fixed cover split y selected above and put
X_xz=X_xy X_yz,
Y_j(xz)=X_xy Y_j(yz)+Y_j(xy)X_yz+∑_{k>j}Y_j(xy)Y_k(yz).
Everything is determined and in its correct endpoint block. For every strict triple x<y<z, check the finite equation system
X_xy X_yz=X_xz,
Y_j(xy)Y_k(yz)=0 for j≥k,
X_xyY_j(yz)=Y_j(xz)−Y_j(xy)X_yz−∑_{k>j}Y_j(xy)Y_k(yz).
Equations are explicit polynomials in finitely many cover matrix entries, checked coordinatewise in the known natural product algebra; recursive expressions may be retained as arithmetic circuits rather than excessively expanded. They are necessary for all normalized endomorphisms and sufficient by the presentation theorem. Endpoint and noncomposable relations already hold since each image lies in prescribed block and E_x fixed. Uniqueness follows cover generation.

For automorphisms, the cover matrices must be invertible: an automorphism fixing E_x has inverse fixing E_x and restricts to each block as an R-module automorphism. Conversely if every cover matrix is invertible, the image contains every cover generator as a linear combination of its column images, and all E_x. Cover generation gives surjectivity. A surjective linear endomorphism of a finite free module over a commutative ring is invertible: a matrix right inverse is obtained by choosing preimages of basis vectors, hence determinant is a unit. The algebra map is therefore an automorphism. Consequently the normalized automorphism group is exactly the explicitly prescribed equation subset of ∏_{covers}GL_{d−1}(R), with componentwise matrix multiplication (composition of maps on a cover stays in that block). For zero covers this is the trivial normalized group, as expected. This is a concrete exact finite polynomial parameterization for all d, not a claim that the polynomial constraints are always independent or trivial.

## 5. Normalized derivations as exact linear equations

Let R_ε=R[ε]/(ε²), A_ε=A⊗_R R_ε. An R-linear derivation δ of A vanishing on every E_x is equivalent to the R_ε-algebra automorphism id+εδ of A_ε fixing all E_x and reducing to identity modulo ε. Indeed multiplicativity of this map is precisely δ(ab)=δ(a)b+aδ(b), and inverse is id−εδ; conversely map reducing to identity has unique form id+εδ by freeness and R_ε-linearity.

Its cover matrices are I+εM_xy with arbitrary square matrices M_xy over R (automatically invertible over dual numbers). Substitute these matrices into the recursive expressions and polynomial triple equations of Section 4 over R_ε. Constant terms already satisfy all equations because they describe the identity. Taking the ε-coefficients gives explicit homogeneous R-linear equations in the cover matrix entries. Necessity follows from the equivalence; sufficiency gives by the presentation an automorphism reducing to identity on covers, thus on all A, and hence a unique normalized derivation. Conversely every normalized derivation gives exactly these matrices. This identifies the normalized derivation module with the solution module of an explicitly constructed finite linear system, and over fields its dimension by ordinary linear algebra. The system may be assembled using dual-number evaluation on each variable separately and original basis products, polynomial time in the explicitly supplied algebra basis size, number of comparable triples, and number of cover matrix entries. No claim of polynomial time in a succinct/compressed representation of huge d. Existing source Theorem 5.2 separates inner and normalized derivations in general; our contribution is the explicit all-order normalized equations.

## 6. Reproducible check

File verify.py independently implements original source cut formula and all generators, checks relations over exact integers on every naturally labelled poset up to five vertices, for every order d=2,...,6. A naturally labelled finite poset is a transitively closed subset of increasing pairs, so every isomorphism type of these orders is included. 2,035 poset/order cases pass, involving 29,025 p compositions, 116,100 ordered-zero relations and 58,050 twisted Leibniz relations. Degenerate triples including equal endpoints are checked too. This is corroboration, not a substitute for the all-order algebra and normal-form proof. Companion checker separately verifies canonical compatible cube normal forms.

No external priority assertion, no first order-3 solution, no simplified automorphism group beyond exact equations. Await dual independent HARD audits and direct precise prior gate.
