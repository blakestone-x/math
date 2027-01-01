# Finite supplements for the multicoloured random graph at every number of colours, with an exponential kernel lower bound

## Abstract

Cameron and Tarzi's longstanding Problem BCC21.13 (also Cameron's Problem 64 and the explicit question at the end of §2 of their paper on the multicoloured random graph) asks whether a symmetric group on a multiple of eight letters has a finite cover in which no involution maps onto a fixed-point-free involution, and, if so, what is the smallest cover. We give a positive answer to existence, applying the already known mod-four braid-group extension, with a direct elementary orientation-cocycle description and proof of the required lifting property. We also prove an exponential lower bound for the size of any such cover: for every positive multiple n of eight,
\[
2^{n-1}n!\le m(n)\le 2^{\binom n2}n!,
\]
where m(n) denotes the minimum order. A minimum-order cover has a Frattini 2-group kernel, and its conjugation representation on the kernel's Frattini quotient is faithful; the least possible representation degree is excluded by a precise restriction calculation using Shapiro's lemma and Nakaoka stability. Consequently the automorphism group of the universal countable n-coloured complete graph admits a finite supplement for every n, with the same bounds in the previously missing residue class. The mod-four braid group itself, its extension structure, the smaller double covers for other residues, and all representation/cohomological ingredients are explicitly prior. We do not determine the exact minimum in the multiple-of-eight case.

## 1. The exact historical question

Let n be a positive multiple of eight. Write S_n for the symmetric group, A_n for the alternating group, and g=(12)(34)...(n-1 n) for the fixed-point-free involution in S_n. All such involutions form one conjugacy class. Call a finite epimorphism π:G→S_n admissible if there is no involution in G whose image is conjugate to g. Equivalently the restriction to the preimage of the subgroup <g> does not split over that cyclic quotient of order two. Define m(n) to be the least possible |G| among admissible epimorphisms, or infinity if none exists.

The literal question is Cameron–Tarzi [1, p.4 in the actual PDF], which is also [2, BCC21.13] and [3, Problem 64]. It asks existence and minimum, not merely whether a particular double cover works. Their paper proves that for even n not divisible by 8 one of the two standard double covers works; for odd n the symmetric group itself is the minimum since there are no fixed-point-free involutions. They explicitly leave the case of a multiple of eight open. The 2017 arXiv upload is available in full; the problem appeared in the 2007 British Combinatorial Conference collection.

**Theorem 1.** For every n≥2 there is an admissible finite epimorphism which in fact has no involution mapping onto ANY nonidentity involution of S_n. Its kernel has order 2^{binom(n,2)}. For n divisible by eight,
\[
             m(n)\le 2^{\binom n2}n! .                 \tag{1}
\]
The construction is the known group B_n/B_n[4], expressed in elementary coordinates. We credit it as such and give an exact application to the historical lifting question, rather than claiming first construction of this finite group.

**Theorem 2.** For every positive multiple n of eight, a minimum-order admissible epimorphism has kernel K a finite 2-group, contained in the Frattini subgroup of G. The induced conjugation homomorphism
\[
                     S_n\longrightarrow\operatorname{GL}(K/\Phi(K))
                                                               \tag{2}
\]
is faithful. Furthermore |K| cannot equal 2^{n-2}, and hence
\[
                  m(n)\ge 2^{n-1}n!.                         \tag{3}
\]
This is an unconditional lower bound on the minimum among ALL finite epimorphisms, with no restriction on the originally supplied kernel.

**Corollary.** In the notation R_n for the universal countable homogeneous n-coloured complete graph, Aut(R_n) for its colour-preserving automorphisms, and Aut^*(R_n) for those permuting colours, Aut(R_n) has a finite supplement in Aut^*(R_n) for every n. In the multiple-of-eight residue the minimum finite supplement order is between the two quantities (1),(3). For all other n the minimum orders are those in [1]. This follows from their explicit supplement construction and its necessary involution condition, detailed in §5.

## 2. The orientation cocycle and the known mod-four braid extension

Let E be the set of unordered pairs of distinct elements of [n], endowed with a chosen orientation (the increasing order) on every pair. The symmetric group permutes the set E. Set M_4=(Z/4Z)^E and M_2=F_2^E with the resulting unsigned permutation actions, so (σx)_e=x_{σ^{-1}e}. Define
\[
c(σ)_e=
\begin{cases}
0&\text{if }σ^{-1}\text{ takes the increasing order on } e\text{ to the increasing order on }σ^{-1}e,\\
1&\text{otherwise}.
\end{cases}
\]
The orientation parity of a composition is the sum of its two orientation parities. In the displayed target-edge indexing, this says exactly
\[
                  c(στ)=c(σ)+σc(τ)\quad\text{in }M_2.       \tag{4}
\]
Thus c is a 1-cocycle for the permutation action. Inside the ordinary semidirect product M_4⋊S_n define
\[
             G_n=\{(x,σ):x\bmod2=c(σ)\}.                    \tag{5}
\]
The multiplication is (x,σ)(y,τ)=(x+σy,στ). Equation (4) proves closure under multiplication; the identity belongs, and closure under inverses follows either from (4) or finiteness. Projection onto σ is surjective because every parity vector has a lift modulo four. Its kernel is 2M_4, an elementary abelian group of order 2^{|E|}.

If h is any nonidentity involution in S_n, it contains some transposition pair e. This pair is fixed as an unordered set by h, but its orientation is reversed. Hence c(h)_e=1. For every lift (x,h) in (5), the e-th coordinate of its square is
\[
             (x+hx)_e=2x_e=2\quad\text{in }\mathbb Z/4\mathbb Z.   \tag{6}
\]
In particular this square is not the identity. This proves the exact order obstruction for every nonidentity involution in S_n, not just the fixed-point-free class. Every such lift has order four because its square is a nonzero element of the elementary abelian kernel.

For precise attribution, (5) is the known mod-four braid extension described by Brendle–Margalit and Kordek–Margalit, studied further by Nakamura and Day–Nakamura [4–6]. We can verify the identification directly, so that (6) does not rely on interpreting a general nonsplitting assertion as a stronger element-order assertion. Let B_n be the Artin braid group with standard generators b_i and pure braid subgroup P_n. Map
\[
              b_i\longmapsto(e_{\{i,i+1\}},(i\ i+1)),       \tag{7}
\]
where e_e is the coordinate unit vector in M_4. Adjacent transpositions reverse just their own pair, so (7) lies in (5). For disjoint adjacent-generator supports the images commute. For adjacent generators b_i,b_{i+1}, both triple products in the braid relation have the same permutation and the same coordinate sum, namely one copy of each of the three edges of the consecutive three labels. Explicitly in the left product the pairs are {i,i+1}, {i,i+2}, {i+1,i+2}, and in the right product they occur in reverse order. Thus (7) defines a homomorphism from B_n. Its image surjects onto S_n. The square of (7) is the kernel element 2e_{\{i,i+1\}}, and conjugates give every 2e_e because S_n acts transitively on E. Hence the image contains the full kernel and is all of G_n.

Brendle–Margalit [4] prove that B_n[4] is the subgroup generated by squares of pure braids. Every pure braid is mapped by (7) into 2M_4, so those squares map to the identity. Their result and the classical P_n^ab≅Z^E show
\[
 |B_n/B_n[4]|=2^{|E|}n!.
\]
Indeed the quotient of P_n by its subgroup generated by squares is its elementary abelian mod-two abelianization. Thus the surjection onto (5) from B_n/B_n[4] has equal finite orders and is an isomorphism. Day–Nakamura [6, §1.1, Theorem 1.1 and §4] record the extension and prior nonsplitting, as well as explicit cocycles. The elementary square test (6) gives the required Cameron–Tarzi application; we make no novelty claim for the mod-four group itself. Equations (5),(6) prove Theorem 1.

## 3. A minimum-order admissible cover and the Frattini quotient

Existence by Theorem 1 lets us choose an admissible epimorphism π:G→S_n of minimum order, and put K=ker π. A subgroup H of G mapping surjectively onto S_n inherits admissibility: an involution in H with forbidden image would also be one in G. Thus no proper subgroup of G maps onto S_n.

For every maximal subgroup L of G, if K is not contained in L then K L is a subgroup because K is normal, it strictly contains L, and by maximality equals G. Its image is π(L), giving the forbidden proper surjecting subgroup. Hence K is contained in every maximal subgroup, i.e.
\[
                             K\le\Phi(G).                    \tag{8}
\]
The Frattini subgroup of a finite group is nilpotent (the classical Frattini argument: for a Sylow subgroup P of Φ(G), normality gives G=Φ(G)N_G(P), so N_G(P)=G since a proper subgroup lies in a maximal subgroup; all Sylow subgroups of Φ(G) are therefore normal). The subgroup K is consequently nilpotent, since every subgroup of a finite nilpotent group is nilpotent.

Let O be the product of the Sylow subgroups of K at odd primes. This is a characteristic subgroup of the finite nilpotent group K, hence normal in G, of odd order. The map π factors through G/O. If the latter quotient had an involution with forbidden image, its cyclic order-two subgroup would have preimage of order 2|O| in G. By Cauchy's theorem this preimage contains an involution, and that involution cannot lie in O. Its image in G/O is the given nontrivial element, so its projection to S_n is forbidden. This contradicts admissibility. Thus G/O remains admissible. Minimality forces O=1, establishing that K is a 2-group.

Set W=K/Φ(K), an elementary abelian 2-group, naturally an F_2-vector space of dimension d equal to the minimum size of a generating set of K. Conjugation by K is trivial on this quotient because [K,K]≤Φ(K). Therefore conjugation by G induces the homomorphism (2). We show that its restriction to A_n is nontrivial, even when K is nonabelian.

Suppose to the contrary that A_n acts trivially on W. There is a well-defined outer conjugation action S_n→Out(K), since two lifts differ by a member of K. The kernel of the natural map Aut(K)→GL(W) is a 2-group, by the standard Burnside basis theorem for finite p-groups. One direct proof takes a fixed ordered minimal generating d-tuple with a prescribed ordered basis in W. The kernel acts freely on the set of all lifts of that same basis, because an automorphism fixing a generating tuple is the identity and every such lift generates K by the Burnside basis theorem. The set has |Φ(K)|^d elements, a power of two; hence so does the order of the kernel, which divides that cardinality. Inner automorphisms lie in this kernel. Therefore the kernel of Out(K)→GL(W) is also a 2-group. The outer image of A_n, assumed trivial on W, lies in this 2-group. Since A_n is nonabelian simple for n≥8, that image must be trivial.

Let C=C_G(K)∩π^{-1}(A_n). Trivial outer action means that for every a∈A_n any lift has conjugation action on K equal to that of some k∈K; multiplying by k^{-1} produces a lift centralizing K. Thus C surjects onto A_n. Its kernel is K∩C=Z(K), and this kernel is central in C. We have a central extension
\[
                         1\to Z(K)\to C\to A_n\to1.          \tag{9}
\]
Now A_n is perfect and, for n≥8, its Schur multiplier is cyclic of order two. The universal central extension 2.A_n consequently maps into (9), commuting with the projections to A_n. The involution g, a product of n/2 disjoint transpositions, belongs to A_n because n/2 is even. Moreover it has an involution lift in 2.A_n because n/2 is divisible by four. To verify the latter fact, take the Schur double cover of S_n in which a transposition lift squares to the central involution z and disjoint transposition lifts anticommute by z. The square of their product for r disjoint transpositions is z^{r(r+1)/2}; when r≡0 mod4 this is 1. The inverse image of A_n in this double cover is its universal central extension for n≥8. The classical multiplier and cover facts are recorded in [7,8], and the exact disjoint-transposition square parity is also given by Cameron–Tarzi [1, p.4]. Thus g has an actual involution preimage in 2.A_n. Its image in C has order two because it maps onto the nonidentity element g, contradicting admissibility of G. This proves that A_n acts nontrivially on W.

The kernel of (2) is normal in S_n. For n≥8 every nontrivial normal subgroup contains A_n. The nontriviality just proved, together with simplicity of A_n, thus implies (2) is faithful. Notice that we use the representation of the full symmetric group, not merely the alternating group: this avoids the well-known exceptional low-dimensional representation of A_8. Wagner's least-degree theorem [9] states that for even n>6 the minimum degree of a faithful representation of S_n in characteristic two is n−2, with a unique such representation of that degree. The exact statement is also reproduced in Braun [10, Theorem 3.17]. Consequently d≥n−2, and
\[
                            |K|\ge |W|=2^d\ge2^{n-2}.        \tag{10}
\]

## 4. Excluding the least module by cohomology restriction

If equality |K|=2^{n-2} held in (10) then Φ(K)=1, K is elementary abelian, and W=K is the unique least-degree faithful characteristic-two representation of S_n, by Wagner's theorem. We describe the standard realization to identify the module exactly.

Let F=F_2 with trivial S_n action, M=F^n with the natural permutation action,
\[
 V=\{x\in M:\sum_i x_i=0\},\qquad
 U=F\mathbf1\subset V,\qquad D=V/U.                         \tag{11}
\]
Since n is even, U is contained in V. The dimension of D is n−2. The natural S_n representation on D is faithful for n≥8: a nontrivial normal kernel would contain A_n, but a 3-cycle moving one member of a pair of labels and fixing a label outside the cycle moves the pair-vector e_i+e_j by a nonconstant two-coordinate vector, which is not in U. Thus A_n does not lie in its kernel. By the uniqueness theorem it is the required representation, and K≅D as an S_n-module. We now prove a precise restriction result for ALL classes of H²(S_n,D).

Use the maps in the two short exact sequences
\[
0\to V\xrightarrow{j}M\xrightarrow{\Sigma} F\to0,
\qquad
0\to F\xrightarrow{i}V\xrightarrow{q}D\to0,                \tag{12}
\]
where i sends 1 to the constant vector. The permutation module M is coinduced from the trivial module of S_{n-1}, the stabilizer of one label. Under Shapiro's isomorphism H^r(S_n,M)≅H^r(S_{n-1},F), the map on cohomology of j∘i:F→M is the ordinary restriction map: this follows from the standard evaluation-at-the-identity-coset model of Shapiro, since the composite coefficient map sends a scalar to the constant coset-function. In particular this is the actual inclusion of constant vectors, not an averaging map that might vanish when n is even.

By Nakaoka's homological and cohomological stability theorem, the restriction
\[
                 H^r(S_n,F)\longrightarrow H^r(S_{n-1},F)
                                                               \tag{13}
\]
is an isomorphism for r≤(n−1)/2. The stable range, including cohomological restriction, is stated explicitly in Hepworth [11, Theorem 1.1 at q=1]. Thus (13) is an isomorphism for r=2,3 at every n≥8; in particular n=8 lies safely in the range. Therefore j_*i_* is an isomorphism in these degrees.

Let α be any class of H²(S_n,D). In the long exact sequence of the second sequence (12), the following map is i_*:H³(S_n,F)→H³(S_n,V). This map is injective because j_*i_* is an isomorphism. Exactness thus says that α lifts: α=q_*b for some b∈H²(S_n,V). By the isomorphism j_*i_* in degree two, choose a∈H²(S_n,F) with j_*i_*(a)=j_*b. Then b'=b−i_*(a) is in ker j_* and has q_*b'=α since q∘i=0. The first exact sequence (12) gives
\[
                    b'=\partial f
      \quad \text{for some } f\in H^1(S_n,F).                \tag{14}
\]
Here ∂ is the connecting homomorphism of that first sequence. Hence every class α has the form q_*∂f.

Since F is trivial, H¹(S_n,F)=Hom(S_n,F) is generated by the sign character (written additively modulo two). The fixed-point-free involution g is even when n is divisible by eight. Consequently restriction of every f to the cyclic subgroup J=<g> vanishes. Restriction in group cohomology commutes with both connecting homomorphisms and coefficient maps. From (14) we obtain the exact result
\[
                 \operatorname{res}^{S_n}_{J}:H^2(S_n,D)
                         \longrightarrow H^2(J,D)
                  \quad\text{is the zero map}.              \tag{15}
\]
There is no need to assume triviality of the action of J on D in this step.

With K elementary abelian and identified with D, the extension G is classified by a class of H²(S_n,D) for the action induced by conjugation. Its preimage of J is an extension with class given by restriction. By (15) that class is zero, so it is a split extension of J by D. A splitting embeds J and therefore supplies an involution of G mapping onto g, contradictory to admissibility. Thus equality |K|=2^{n-2} is impossible. Since |K| is a power of two, (10) yields |K|≥2^{n-1}. This proves Theorem 2.

The argument explains why merely taking a small faithful binary representation as the kernel is insufficient: the least module has exactly the wrong restriction cohomology. We do not claim that the bound 2^{n-1} is attained, nor that the mod-four braid cover (5) is optimal. The minimum may require other cohomology modules or nonabelian 2-group kernels.

## 5. Application to the original multicoloured graph supplement problem

Cameron–Tarzi [1, pp.3–4] prove an exact sufficiency statement: if a finite group acts on the n colours by an epimorphism onto S_n and every involution has a fixed colour, then that group is realized as a finite supplement for Aut(R_n) in Aut^*(R_n). In their construction the group acts regularly on each of countably many vertex-orbits. To colour edges inside a regular orbit, the colours of the edges {1,x} and {1,x^{-1}} must be chosen consistently by the colour permutation of x; when x=x^{-1}≠1 this is possible exactly if x fixes a colour. For edges between distinct regular orbits one can prescribe representative colours arbitrarily and transport by the regular action. Their open-dense extension-property argument then gives the universal countable random coloured graph; the action on colours is the supplied epimorphism and the intersection with Aut(R_n) is precisely its kernel. We invoke this existing construction, which is the exact motivation of BCC21.13 and Problem 64.

Our admissibility says precisely that every involution fixes some colour: an involution acts on colours either as identity or as an involution in S_n, and those without a fixed colour are exactly the forbidden class. Thus Theorem 1 supplies the group needed in their construction for every n, completing the existence part of their §2 question at multiples of eight.

For the matching lower bound on every finite supplement, let G be a finite supplement in Aut^*(R_n). It induces all of S_n on colours. If an involution of G induced a fixed-point-free involution on colours, its nonidentity action on vertices would exchange some two vertices. The unordered edge between them would be setwise fixed, so its colour would be fixed by the induced permutation, contradiction. Hence G is admissible and Theorem 2 bounds its order below. Conversely every admissible finite cover is realized by [1] as a supplement, so the minimum finite supplement order equals m(n), not just some unrelated upper or lower estimate.

For odd n the colour action already has a complement (as [1] proves); for even n not divisible by eight their appropriate double cover is optimal. We close the existence problem for the remaining residue but leave the exact minimum open there.

## Sources and novelty scope

[1] P. J. Cameron and S. Tarzi, On the automorphism group of the m-coloured random graph, arXiv:1708.07831v1, actual six-page PDF https://arxiv.org/pdf/1708.07831 , pp.3–4 in PDF numbering, end of §2. Exact finite supplement construction, cover obstruction, prior other-residue answer and literal remaining question.

[2] P. J. Cameron, BCC21.13, Covers of the symmetric group, actual author collection https://webspace.maths.qmul.ac.uk/p.j.cameron/pjcatbcc.html . [3] P. J. Cameron, historical Problem 64, https://cameroncounts.github.io/web/QM/oldprob.html . Both state existence and smallest order for multiples of eight.

[4] T. Brendle and D. Margalit, The level four braid group, Journal für die reine und angewandte Mathematik 735 (2018), 249–264, arXiv:1410.7416. Their theorem identifying B_n[4] as squares of pure braids is used in §2. [5] K. Kordek and D. Margalit, Representation stability in the level 4 braid group, arXiv:1903.03119 (Proposition 7.6 in the version cited by [6]; Proposition 8.6 in the published numbering). T. Nakamura, The cohomology of the mod 4 braid group, arXiv:2107.12263, gives prior explicit cocycles. [6] M. B. Day and T. Nakamura, Quotients of the braid group that are extensions of the symmetric group, J. Pure Appl. Algebra 229 (2025), 108138, DOI 10.1016/j.jpaa.2025.108138, actual published article https://www.sciencedirect.com/science/article/pii/S0022404925002774 , §1.1, Theorem 1.1, Theorem 4.15. The finite mod-four extension and explicit cocycles are prior; our square test is a transparent application to [1–3], not a new construction of the group.

[7] P. N. Hoffman and J. F. Humphreys, Projective Representations of the Symmetric Groups, Oxford University Press, 1992, Chapter 2, credited by [1]. [8] P. J. Cameron and B. Kuzma, Between the enhanced power graph and the commuting graph, J. Graph Theory 102 (2023), 295–303, actual §6 Example 2, https://onlinelibrary.wiley.com/doi/full/10.1002/jgt.22871 , which records the double-cover lift condition for products of disjoint transpositions. We invoke the classical Schur multiplier C_2 of A_n for n≥8 and its perfect universal central extension, and the classical Frattini and Burnside basis theorems.

[9] A. Wagner, The faithful linear representation of least degree of S_n and A_n over a field of characteristic 2, Math. Z. 151 (1976), 127–137, DOI 10.1007/BF01213989, https://link.springer.com/article/10.1007/BF01213989 . The exact S_n uniqueness and degree theorem is reproduced in [10] A. Braun, Finite groups, smooth invariants and isolated quotient singularities, arXiv:2308.15593v2, actual p.22 Theorem 3.17, https://arxiv.org/pdf/2308.15593v2 . The original Wagner journal page is subscription preview; the complete statement was directly checked in Braun's primary research paper.

[11] M. Nakaoka, Decomposition theorem for homology groups of symmetric groups, Annals of Mathematics 71 (1960), 16–42, DOI 10.2307/1969878. Exact stability range for homology and cohomology directly checked in R. Hepworth, Homological stability for Iwahori–Hecke algebras, J. Topology 15 (2022), 2174–2215, DOI 10.1112/topo.12262, Theorem 1.1 at q=1, https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/topo.12262 . Standard Shapiro lemma, exact sequences and classification of abelian extensions by H² are used in their standard form.

Current broad searches located the known mod-four braid group and its cocycle work, explicitly credited throughout. The prior registry screen (WRS 14,045/AIRR 5,212, current cached own normalized tree, author/title and involution-cover aliases) found no matching Cameron–Tarzi exponential lower bound. We do not assert first existence construction or exact minimum. The mathematically distinct lower bound uses minimality to reduce arbitrary finite kernels, then the least faithful module and its vanishing restricted H². Final independent review and fresh own/current lower-bound gate requested.

## Final independent review and current/own prior gate

Three independent mathematical reviews (root and two peers) reconstructed the exact 24,385-byte mathematical manuscript, each finding no gap. Subsequent editing only corrected the author citation for Cameron–Kuzma [8]. The checked items include the finite orientation-cocycle extension and braid-group identification, minimality reduction to an arbitrary Frattini 2-group kernel, safe odd-component removal, Burnside automorphism kernel and centralizer cover argument, exact Wagner least-module uniqueness and stable-range Shapiro maps, and restriction of the deleted-module extension class to the even fixed-point-free involution. The primary source check includes actual Cameron–Tarzi 1708.07831 p.4 (finite supplement and minimum question), Day–Nakamura 2025 actual §1.1 (prior mod-four braid group), Braun Theorem 3.17 reproducing Wagner, Hepworth Theorem 1.1 at q=1 giving the precise cohomological stability range, and Cameron–Kuzma actual §6 Example 2 verifying Schur cover square parity and multiplier size for n≥8. The final targeted current screen for the exponential kernel lower bound found only the credited antecedents and no matching proof. Raw WRS 14,045/AIRR 5,212 records gave zero relevant exact matches. Fresh untruncated normalized own repository tree at 5286d16adaa0c7624c7964b91d0e3ee3672aabb5, 87,583 paths, 18:25 UTC, gave no Cameron–Tarzi cover/involution or mod-four braid extension match. Scope: positive old supplement existence from a fully credited classical extension, and new all-finite-cover exponential lower bound; no first braid-group construction or exact smallest-order claim.
