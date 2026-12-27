# Complete three-orbit 3-sunlet dimension classification and exact subgroup-type image varieties

Candidate companion, independent audit needed. Same program, no separate named-conjecture count. Depends on the all-B cyclic/orbit-generating companion exact13541 bytes:
 Gross-Krone-Martin-Cox-3Sunlet-AllCyclicGroups-AllAutomorphismSubgroups-Exact-Dimension-OrbitGeneratingPartition-MixedUnit-JukesCantor-Companion-20261228.md
Use its exact reduced polynomial map and pure-orbit translation-invariance lemma (§3). Includes all generalized three-orbit Kimura-type models, not arbitrary B with more than three orbits. Source GKM arXiv2307.15166v2 (journal 2024 Table1 and Corollary3.4), CGM arXiv2409.17894v1 (journal 2025 §2 parameterization, §5 nontrivial B explicitly unexplored). Exact targeted current “three orbit”, “3-sunlet”, “Kimura 2-parameter dimension generalization” returned original source, standard four-state JC/K2P computations and four-leaf identifiability work, not general classification. K2P dimension10 and nonidentifiability of triangle reticulation in standard four-state setting already known; not a novelty claim. Prior gate provisional.

## 1. Complete statement

Let G finite abelian, B≤Aut(G), with exactly three B-orbits {0}, X, Y. Assume |G|≥4, so B nontrivial. Let V be the affine cone of 3-sunlet source model. Then
dim V = 10 if one of {0}∪X or {0}∪Y is a subgroup of index2 in G, and 11 otherwise.

In the subgroup-type case H={0}∪X a proper subgroup, Y=G\H (swap labels if needed), write h=|H|≥2, j=[G:H]≥2. Then the entire affine variety has an exact description on the orbit-triple coordinate classes: ambient linear subspace of dimension 10+1_{h≥3}+1_{j≥3}; if h=2 the model fills this subspace, and if h≥3 it is exactly the irreducible determinant hypersurface
Q_{XXX} Q_{0YY} − Q_{XYY} Q_{0XX}=0,
where the first coordinate is the leaf attached to the reticulation vertex, and labels on triples are orbits of consistent a,b,−a−b. Consequently the three possible choices of triangle reticulation leaf are algebraically indistinguishable in subgroup-type h=2, and pairwise distinguishable (neither variety contained in other) in subgroup-type h≥3. This is equality/distinction of complex Zariski closures, not actual stochastic images or full network identifiability.

For full level-1 binary semi-directed networks of the same model, uncontracted edge count m, c cycles and t triangles, dimension is 2(m−c)+1 minus t in the index-two case, and 2(m−c)+1 otherwise, by GKM prior gluing. If |G|=3 and three orbits, B trivial; separate known ambient dimension9 is excluded from theorem.

## 2. Exhaustive orbit structure

If both X,Y generate G (which cannot occur for the M=4 three-orbit case, where the singleton nonzero orbit has order two), disjoint generating unions satisfy criterion A of parent all-B companion, giving exactly 5r−4=11. Otherwise assume H=<X> proper. Since H is B-invariant, it is union of orbits and contains 0 and X, but not all Y; hence exactly {0}∪X. Every outside element lies in Y, and <Y>=G: choose y outside H, so y+h outside for every h∈H; difference gives h∈<Y>, and all outside already there. In particular both nonzero orbits cannot fail to generate. H and its complement are closed under negation, so when discussing subgroup-type, [a+b]=[−a−b] exactly. This exhausts all three-orbit possibilities.

## 3. Exact orbit-pattern ambient and upper in subgroup-type case

Use parent reduced map (superscripts subscripts indicate orbit labels)
f_{a,b}=B_[b] C_[a+b](D_[a+b] E_[a]+D_[b] F_[a]).
For any consistent leaf triple a,b,c'=-a-b with given orbit triple, the output depends on that triple only. Let Q_{ABC} denote this common coordinate value. Feasible orbit triples have the following exhaustive types (ordered by first leaf):
- first0: 000,0XX,0YY (3 types).
- firstX: X0X,XX0,XYY always, plus XXX iff h≥3 (3+indicator types).
- firstY: Y0Y,YX Y,YY0,YYX always, plus YYY iff j≥3 (4+indicator types; “YX Y” means YXY).
Indeed adding H to a coset outside H stays outside, and for firstX,b∈X there is a nonzero sum in H iff choose b distinct from0,−a, i.e. h≥3. For firstY,b∈Y a sum in H can be either0 or any member X by taking b=c-a with c∈H. Outside sum possible iff G/H has ≥3 elements: choose nonzero quotient class of b different from −a mod H. Every listed type has a representative; no other types. Thus the linear coordinate subspace imposing only equality within each label pattern has dimension 10+1_{h≥3}+1_{j≥3}.

When h≥3, the two coordinate products satisfy the displayed determinant: for t=X,Y the pair Q_{Xtt},Q_{0tt} equals B_t C_t D_t(E_X+F_X), B_t C_t D_t(E_0+F_0), respectively. Thus cross multiplication, no denominators required, gives universal relation. All four coordinates in this determinant are distinct independent coordinates on the pattern subspace. Polynomial U V−W Z irreducible over C (e.g. primitive linear in U over UFD C[V,W,Z], gcd(V,WZ)=1). Its vanishing set is an irreducible hypersurface of codimension1 in the pattern space. For h=2 no XXX coordinate exists and impose no determinant. These upper bounds give exactly dimension ≤10 when j=2 and ≤11 when j≥3, sharper than generic expected bound in the former case.

For completeness a differential upper check for j=2: at a generic point with nonzero B,C,D, E0+F0, zero row gives v_b+w_b+z_b=H_t constant. That row contributes at most three scalar constraints. After it holds, firstX row formulas have at most three distinct equations: b0→cX, bX→c0, and same orbit b,c (X or Y) yield q=1, Δv=Δx=0 and identical K_X+L_X=0. FirstY row has at most four equations, b0/X→cY or bY→c0/X. Thus generic rank≤3+3+4=10, also when h=2. This matches ambient/determinant bound.

## 4. Exact lower via mixed and pure orbit tangent rows

As in parent, specialize B,C=1, D0,DX,DY independent indeterminates, E0=1,F0=0. Orbit tangent coordinates v,w,z for relative B,C,D, S,T additive E,F. Set x=v+z and H_t=−S0−T0 from zero row. For c=a+b and q=D_[b]/D_[c], general zero differential:
E_[a](v_b−v_c)+q F_[a](x_b−x_c)+K_a+q L_a=0,
K_a=E_[a]H_t+S_a, L_a=F_[a]H_t+T_a.
Pure first row on orbit implies v invariant under all its translations, unused tangent T=0 and S=−H_t; pure second analogous for x. This lemma from reviewed parent companion uses discrete curl for nonsingleton orbit and orbit-average argument for singleton nongenerator; valid for every nontrivial B, including negative not chosen.

If j=2, set Y pure first, X pure second. As <Y>=G, v globally constant. x invariant under H; since x orbit-constant there are precisely two free x values, one on H (0,X), one on Y. All used S or T equal −H_t, unused zero; zero-row split free. Exact kernel dimension 1 (v) +2 (x) +1 (H_t)+1(split)=5, all these choices satisfy row equations. Rank =15−5=10. This argument also directly works standard 4-state K2P, whose numerical dimension is prior.

If j≥3, set X pure first, Y mixed E=F=1. Then v translation invariant by H and orbit-constant, so v takes just two values, one on H, one on Y. Fix any a∈Y (thus −a∈Y), let A=v_H−v_Y. Mixed rows (a,b), (−a,b+a) have shared K=H_t+S_Y,L=H_t+T_Y and equations
Δv+qΔx+K+qL=0,
−Δv−q^{-1}Δx+K+q^{-1}L=0.
Choose b in nonzero quotient class different from −a mod H, so b and b+a both lie Y, q=1 and Δv=Δx=0. Thus K+L=0. For b∈H, c=b+a∈Y and Δv=A. Then the same two equations imply
A=[(q²+1)K+2qL]/(q²−1)=K(q−1)/(q+1).
Take b=0 and any b∈X; q values D0/DY and DX/DY distinct indeterminates. Both yield same A and distinct fractions, so K=L=A=0. v now constant globally. The mixed row equation (since its E=F=1,q nonzero) then gives x_b=x_{b+a} for all b and each a∈Y, hence x globally constant because Y generates. Mixed variations S_Y=T_Y=−H_t, pure X already forced, zero split free. Kernel dimension4 and rank11. All algebra over rational-function field, yields a nonzero polynomial minor in ordinary complex Jacobian. Combined with upper bounds yields exact theorem.

## 5. Exact variety and reticulate-leaf comparison

Image closure irreducible because domain affine space irreducible and polynomial map. If h=2 it has same dimension as linear pattern subspace containing it, so equals that subspace. If h≥3, it lies in irreducible determinant hypersurface described in §3 and has same dimension (10 for j2,11 otherwise), so equals entire hypersurface. This is independent of hidden generic parameters.

Under different choice of first/reticulate leaf, orbit-pattern linear subspace is the same symmetric one. For h=2 all three models thus have identical image closure. For h≥3, swapping first and second leaves gives different equation
Q_{XXX} Q_{Y0Y} − Q_{YXY} Q_{X0X}=0,
and similarly swapping first and third yields third distinct polynomial. All named patterns exist and the coordinate variables Q_{0YY},Q_{Y0Y},Q_{YY0} are distinct on this linear subspace. Therefore the three irreducible defining determinant polynomials are nonassociate, so their hypersurfaces distinct. Equal dimension and irreducibility exclude containment. This proves pairwise algebraic distinguishability of the three 3-sunlet reticulation leaves in subgroup-type h≥3, not a statistical guarantee nor unrestricted topology theorem. This is stronger than the standard small-alphabet no-identifiability observation: the standard K2P case has h=2 and hence identical linear image, prior; for larger subgroup alphabets the determinant witness gives exact distinction even if index2 dimension defective.

Whole level-1 consequence: previous source 3-claw and ≥4-sunlet dimensions hold for any B and |G|>2. As r=3, previous formula (r−1)(m−c)+1 yields 2(m−c)+1, subtract one per triangle iff j=2, because local expected value11 replaced by10 and GKM Cor3.4 gluing subtracts r invariantly. No new gluing mechanism claimed.

## 6. Exact checks

Attached ordinary modular Jacobian checker for G=(Z/p)^d and B the full stabilizer of a coordinate h-dimensional subspace H. This B is transitive on nonzero H and its complement: independently invertible linear actions on H and quotient, plus shears from quotient to H. Thus exactly the three orbit classes. Code uses D=[2,5,11] over F1009, actual reduced derivative matrix, and enumerates all M² ordered rows. It tests every h=1,…,d−1 for p=2,3,5, d=2,3,4 with p^d≤100 (13 cases including known K2P p2,d2). All attained rank10 iff quotient order2, rank11 otherwise. Orbit-pattern counts matched 10+1_{|H|≥3}+1_{index≥3}. Main proof independent of finite check. Current priority provisional and no public edits or external acceptance.