# Verification and scope

Exact primary source: Johari arXiv:2612.48960v1, Theorems A and E, Remark 4.14(ii). The source states arbitrary field, class-three, quadratic second lower central factor, and asks whether actual algebra must equal its graded model or nontrivial deformations also admit covering dimension three. The exhibited F2 case falls within that scope. Other subquestions remain outside the claim.

Two independent nonauthor mathematical reviewers reconstructed the bracket, Jacobi, all GL2(F4) lifts, higher-coordinate shears, orbit cover and intrinsic post-scalar-extension nonisomorphism. Both independently replayed the exact numerical checker. Both independent final manuscript fidelity reviews passed; the coordinating reviewer also reran the exact checker and matched every recorded count.

Exact checker is dependency-free JS using binary arithmetic for F4 and ten-bit encodings for Lie vectors. PASS: 1000 Jacobi basis triples; all 1024 alternating checks; 180 invertible coefficient matrices; 3240 scalar matrix checks; 212 explicit automorphisms, each bijective on all1024 vectors; 21200 ordered basis bracket checks; orbit union of eight subalgebra elements equals all1024 vectors; lower central dimensions 10,6,4,0. Nonisomorphism is proven analytically, not assumed by checker. No floating-point or Lean claim.

Proof-critical point: after separable extension to F4, the rank≤1 determinant-bracket locus is exactly the intrinsic union of two branch planes. In the deformation, an off-diagonal cross bracket has a vector component not proportional to its own branch input, and adding any higher-degree lift terms changes this component only by a scalar multiple of that input. Hence ordinary Lie-algebra isomorphism with the graded model is excluded.

Exact prior searches found the source's open clause and the classical background on central extensions, not the exhibited automorphic covering deformation. Priority remains provisional; external refereeing not claimed.

