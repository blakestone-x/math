# Polynomial Wronskians obstruct removal of apparent singularities by ordinary integration

## Independently cold-audited mathematical manuscript (26 December 2026)

A global obstruction to both conjectures in S. Yu. Slavyanov, D. A. Satco (also transliterated D. F. Shat'ko), A. M. Ishkhanyan and T. A. Rotinyan, *Generation and removal of apparent singularities in linear ordinary differential equations with polynomial coefficients*, Theoretical and Mathematical Physics 189 (2016), 1726–1733, DOI 10.1134/S0040577916120059, [arXiv:1606.01476](https://arxiv.org/abs/1606.01476). Independent internal mathematical/source audits passed on exact frozen manuscript SHA256 cde4e201fec351c4e278756dbee2e13d7590147dfd67fb3694840b2924ecc42a. This is not an accepted correction or a settled first-priority assertion.

We give a second-order equation with primitive polynomial coefficients, nonzero zeroth-order coefficient, three distinct finite apparent singularities with exponents 0 and 2, and regular singular infinity. It cannot be the ordinary derivative, of any positive integer order, of the full solution space of any apparent-free homogeneous finite-order scalar rational differential equation, even if the original equation is allowed arbitrary finite order and arbitrary integration constants. In fact we classify every finite-dimensional polynomial solution space in this respect and prove a quantitative lower bound on the total Wronskian zero multiplicity that survives integration.

## 1. Source and scope

The source introduction, pp.2–3 of the arXiv PDF, considers scalar linear equations with polynomial coefficients, highest-order coefficient of degree greater than the differential order, and regular singularities including infinity. The differentiation operation is explicit at Eq.(8): set u=w', differentiate the original equation and eliminate w to obtain an equation for u; the examples use equal-order equations when possible. Section 3, p.6, formulates Conjecture 1 that arbitrary Fuchsian polynomial-coefficient equations containing apparent singularities arise by differentiating ones without them, and Conjecture 2 that inverse differentiation (integration) can remove the apparent singularities. The source allows selecting parameters; the counterexample below uses a fixed rational-coefficient equation and permits every precursor and all integration constants. Section 6, p.9, describes apparent singularities via holomorphic local solutions. Here we use the standard full-basis convention: a finite genuine singular point is apparent when every local solution is holomorphic there. Our target has a full holomorphic basis, one solution nonzero at each singularity, so it also satisfies the source's stated exponent-zero framework. The argument concerns ordinary differentiation, not arbitrary polynomial/rational gauges, cyclic-vector changes, matrix systems, left multiples permitting extraneous derivative solutions, integral transforms other than antiderivatives, or general differential-operator desingularization.

For mathematical clarity, an equation of order N is considered on a small simply connected ordinary disc, with solution-space dimension N. An ordinary k-th derivative transformation from a source to a target means equality of the image of the ENTIRE source solution space under D^k with the target solution space, as germs on such a common disc. This includes elimination of the original dependent variable and any differentiation order, and allows source order larger than target order if integration constants produce a kernel. If merely some selected source solutions were required to differentiate to target solutions, the conjecture would have a different and generally trivial meaning on polynomial examples: all of them sit in the solution space of D^M w=0 for sufficiently large M, but differentiating the entire solution space produces a different equation. The explicit operation in Eq.(8) is not this inclusion-only notion.

## 2. Concrete example

Put

    f(z)=z+1,       g(z)=z^3+2,
    W(z)=f g' - f' g = 2z^3+3z^2-2.

Consider the equation

    (2z^3+3z^2-2) u'' - 6z(z+1) u' + 6z u = 0.      (A)

Direct substitution shows both f and g solve (A). They are linearly independent, and on any ordinary disc their span over C is consequently the full solution space. The coefficients are primitive: W(0)=-2 does not vanish, whereas the zeroth-order coefficient has only the root 0. The leading polynomial has degree 3 > 2, and both lower coefficients have precisely the allowed respective degrees 2 and 1. Moreover W'=6z(z+1), W(-1)=-1 and W(0)=-2, so W is squarefree and has three distinct finite complex roots. At each root q the monic first-derivative coefficient is -W'/W, with residue -1; the zeroth-order coefficient has at most a simple pole. Thus q is a genuine regular singularity, and its indicial polynomial is

    r(r-1) - r = r(r-2).

Both polynomial solutions extend holomorphically across q. They have no common root because f's only root is -1 and g(-1)=1. The local exponents 0 and 2 can also be seen directly: choose a nonzero solution at q and subtract its multiple from the other, giving a solution vanishing there, whose first derivative vanishes by W(q)=0 and whose second derivative is nonzero by W'(q)≠0. There is no logarithmic solution. Infinity is regular singular: after division by W, the first-derivative and zeroth-order coefficients are O(1/z) and O(1/z²), respectively. In fact their leading coefficients are -3/z and 3/z², giving powers z^1 and z^3, as expected from f and g. Infinity need not be classified as apparent for the proof; we use only the three genuine finite points. Equation (A) satisfies the source's polynomial-degree and regular-singularity framework, and is not the pure zero-zeroth-order degeneracy.

## 3. Polynomial Wronskian lemma, with proof

For a nonzero finite-dimensional subspace U of C[z], write N=dim U. Row elimination in the coefficient vectors gives a basis p_1,...,p_N with strictly increasing degrees e_1<...<e_N and nonzero leading coefficients a_i. Define

    Wr(U)(z)=det(D^{j-1}p_i(z))_{1≤j,i≤N}.

Changing the basis scales it by a nonzero constant, so its zeros and degree are intrinsic. We prove the exact formula

    deg Wr(U)= Σ_i e_i - N(N-1)/2.                     (1)

Indeed the coefficient of z raised to the indicated power is

    (∏_i a_i) det((e_i)_{j-1})_{j,i}
    = (∏_i a_i) ∏_{i<ℓ}(e_ℓ-e_i) ≠ 0.

Here (e)_j is the falling factorial; it is zero for 0≤e<j. The determinant identity follows because these falling factorials are monic polynomials of consecutive degrees, so triangular row operations yield the ordinary Vandermonde determinant. Every determinant term involving a lower-degree coefficient has smaller total degree. Since e_i≥i-1, the asserted degree is nonnegative. In particular Wr(U) is a nonzero constant if and only if e_i=i-1 for all i, equivalently U=C[z]_{<N}.

Any monic order-N scalar homogeneous ordinary differential equation with full solution space U has next-to-leading coefficient

    a_{N-1}(z) = -Wr(U)'(z)/Wr(U)(z).                 (2)

This is Abel's identity, obtained by differentiating the determinant row by row. All terms but the last vanish due to repeated rows, and replacing the last row using the equation leaves only the next-to-leading coefficient. Alternatively Cramer's rule gives the unique monic rational operator annihilating U. At any finite root q of Wr(U) of multiplicity s≥1, the coefficient in (2) has a pole of residue -s. This is a genuine singular point of the normalized equation, not a common polynomial factor artifact. All solutions are polynomial and hence holomorphic across it, so it is apparent. Away from the Wronskian roots the Cramer determinants give analytic coefficients. Hence the finite apparent singularities of a polynomial solution space are precisely the Wronskian roots.

For completeness the unique operator annihilating any polynomial U is Fuchsian. Near a finite q, choose a basis of U with distinct increasing orders of vanishing ν_i≥0 at q, by coefficient elimination in the Taylor expansions. The same Vandermonde calculation gives ord_q Wr(U)=Σν_i-N(N-1)/2. Each determinant numerator for coefficient a_j, j=0,...,N-1, uses derivative orders 0,...,N with j omitted, hence vanishes to order at least Σν_i-N(N+1)/2+j. (If this lower bound is negative, it is trivially satisfied.) Division by the denominator shows a_j has pole order at most N-j. At infinity perform the degree-echélon calculation instead: the numerator has degree at most Σe_i-N(N+1)/2+j, giving a_j=O(z^{j-N}). These are exactly the finite and infinite regular-singular coefficient criteria. Clearing denominators and canceling a common polynomial gcd gives primitive polynomial coefficients. The proof also covers N=1, where the Wronskian is the single polynomial, and U with common zero factors, where all solutions are still holomorphic. The target (A) avoids the latter convention issue.

## 4. Integration classification and quantitative obstruction

Theorem. Let V⊂C[z] be nonzero and finite-dimensional, n=dim V. Let k≥1, and let an arbitrary finite-order scalar homogeneous linear differential equation with rational coefficients have full local solution space U such that D^k U=V as germs on a common ordinary disc. Then every germ in U is a polynomial and U is canonically a polynomial subspace. Set m=dim(U∩C[z]_{<k}); necessarily 0≤m≤k and N=dim U=n+m. Then

    deg Wr(U) ≥ deg Wr(V) + n(k-m).                  (3)

In particular the total multiplicity of finite genuine apparent singularities cannot decrease under integration. Equality of the weaker bound deg Wr(U)≥deg Wr(V) is attained by the full k-fold antiderivative space. If the original equation is required to have no finite apparent singularities, such a representation of V is possible if and only if V=C[z]_{<n}. This equivalence holds for each k≥1 when arbitrary original order is permitted. If the source and target are required to have the same order n, then m=0 and no nonzero polynomial V can be obtained from a finite-apparent-free precursor by any k≥1.

Proof. Since D^k u is a polynomial for every u∈U, subtract a polynomial k-fold antiderivative of this derivative from the germ u. The difference has zero k-th derivative, thus is a polynomial of degree <k on the ordinary disc. Every u is therefore polynomial. This proves local-to-global extension without needing a monodromy or branch assumption. Each such polynomial annihilated on the disc by the rational-coefficient equation satisfies it identically as a rational identity.

Choose an increasing-degree echelon basis of V, with degrees d_1<...<d_n, and lift each basis element to an element of U. Its degree is exactly d_i+k, because differentiation lowers degrees ≥k by k with nonzero leading coefficient. Choose increasing-degree echelon basis of the kernel, with degrees h_1<...<h_m<k. The combined lifts and kernel vectors are a degree-echelon basis of U: their degrees are distinct and separated by k, and they span by rank-nullity. Formula (1) gives exactly

    deg Wr(U) = Σ_i(d_i+k)+Σ_j h_j -(n+m)(n+m-1)/2
              = deg Wr(V) + n(k-m)
                + Σ_j h_j - m(m-1)/2.

Because h_j≥j-1, this proves (3), including m=0. The total finite multiplicity statement follows from the fundamental theorem of algebra and (2). For the full antiderivative space U={u∈C[z]:D^k u∈V}, m=k and h_j=j-1, giving equality. Indeed choosing kernel basis 1,z,...,z^{k-1} and lifts with chosen k-fold derivative, the Wronskian matrix is block upper triangular at derivative row k, so Wr(U) is even a nonzero constant times Wr(V); it has exactly the same divisor, not just degree.

If U's equation has no finite apparent singular points, (2) gives deg Wr(U)=0. Equation (3) implies deg Wr(V)=0 and m=k since n>0, so V=C[z]_{<n} by (1). Conversely for V=C[z]_{<n}, the constant-coefficient equation D^{n+k}u=0 has no finite singularities, is Fuchsian at infinity, and the derivative D^k maps its entire solution space onto V. This converse is stated for the finite-singularity convention; if a definition at infinity also classifies a pole solution space as apparent, only the impossibility direction is needed for the source disproof. Requiring equal order N=n forces m=0, and (3) yields strictly positive degree ∀k≥1. This establishes the theorem.

Applying it to (A), n=2 and V=span{z+1,z^3+2}; its degree sequence is (1,3), so deg Wr(V)=3. Any source with D^k U=V has total finite Wronskian root multiplicity at least 3+2(k-m)≥3. In particular it cannot be free of finite apparent points. If one insists on same order, the lower bound is 3+2k. Full antiderivatives preserve all three original roots exactly by the block determinant observation. Thus neither the universal generation nor the inverse-integration conjecture can hold, even in this simple source-admissible second-order example.

## 5. Relation to known tools and priority

The Wronskian/Vandermonde identity, Abel's identity, the scalar regular-singular criteria, and polynomial solution-space representation are classical, and no novelty is asserted for these ingredients. The distinct result is their global application to the specific two universal ordinary-differentiation/integration conjectures and the exact quantitative bound under integration. The source itself differentiates successfully in special Heun and confluent Heun families; this does not conflict with those examples. The argument does not address removing apparent singularities by gauge changes, left-multiple desingularization, increasing equation order with extra solutions, or first-order matrix representations. For instance an equation annihilating only a selected subset of the derivatives of D^M u=0 is not a derivative equation for its full solution space.

Priority screen: the direct source PDF and journal DOI were checked. Same-author follow-up titles include *Symmetries and apparent singularities for the simplest Fuchsian equations* (2017) and *Confluent Heun Equation and Confluent Hypergeometric Equation* (2018), whose accessible abstracts concern special families, not this polynomial obstruction. The MathNet record https://www.mathnet.ru/eng/tmf9229 reports 12 citing publications; its accessible citation panel did not enumerate them in the returned text, so exhaustive citation verification is not claimed. Conventional targeted title/author/conjecture queries, including indexed aiXiv, Hexagon, TrueTuring and World Research searches, returned no exact prior refutation or the general integration bound. This is provisional, not proof of originality. Live repository code searches for 1606.01476 and Slavyanov apparent singularities returned no matches before work and should be repeated before a release. No external contact or accepted correction. The conjectures may have an intended narrower non-polynomial or nontrivial-monodromy family; the paper's written universal formulation explicitly covers (A), while no claim is made about such narrower reformulations.
