# Full-local-support square completely entangled spaces: a rank-four counterexample in every dimension at least five

Two independent cold mathematical/source audits passed on the exact frozen proof. R. Augusiak, G. Sarbicki, M. Lewenstein, Optimal decomposable witnesses without the spanning property, Phys. Rev. A 84, 052323 (2011), DOI 10.1103/PhysRevA.84.052323. Latest published arXiv version is v3 20 Dec 2011, https://arxiv.org/pdf/1107.0505v3. Section II p2 expressly defines “supported in” as full local support: V cannot be contained in A⊗B with either A or B proper. Section IV p9 after Theorem 2 conjectures that every CES (completely entangled subspace) supported in C^n⊗C^n and dimension ≤n−1 has the spanning property. Conclusion p10 explicitly reiterates it and says it remains to prove. Section IV Eq40–42 and immediately succeeding worked example give an unequal-dimension C³⊗C⁴ nonspanning CES. The source's rectangular obstruction is fully credited: the following theorem is a short prior-derived lifting construction answering the *equal local dimension, full support* conjecture, not the discovery of nonspanning witnesses. The original paper already proves existence of optimal decomposable witnesses without spanning, and we do not claim new optimality or nonoptimality results. The paper's affirmative square cases n=2,3,4 from its own Theorem2 and earlier work are credited.

Current priority: direct current arXiv abstract confirms v3 published edition and APS landing confirms DOI; direct full text verifies both exact source conjecture and rectangular prior. Broad live repo query 1107.0505 and Augusiak decomposable witness returned zero, and "completely entangled subspace spanning" returned only unrelated computational-time qudit material at current indexed commit f44d44f788c37112990b629880b89ed9e57b38b5. Exact title/conjecture and ID searches incl WRS/Hexagon/AIProofWatch/LeftToSolve/certXiv yielded original and general already-known optimal nonspanning witness literature, not the full-support square rank-four lift. 2012 Kye positive maps survey, arXiv1202.4255, discusses rectangular/general nonspanning and optimal positive maps; no novelty claim for those. Priority remains provisional; both independent cold audits passed.

## Theorem

For each integer n≥5 there is an explicitly constructed four-dimensional subspace V_n⊂C^n⊗C^n such that:
(i) V_n is completely entangled (no nonzero product vector);
(ii) both local supports are all of C^n;
(iii) the complex span of partial conjugates of product vectors in V_n^⊥ is not the whole space, indeed is orthogonal to a fixed nonzero product vector.
Since 4≤n−1, this disproves the exact 2011 square full-support conjecture in every n≥5. In particular its universal dimension threshold is sharp together with the source's lower-dimensional affirmative cases (not a rank-four lower bound for all n>5).

## Proof

Use indices starting at zero, identifying tensors with coefficient matrices in the standard orthonormal bases. A tensor is a nonzero product exactly when its matrix rank is one. A subspace has full left and right support exactly when the span of all column spaces and the span of all row spaces, respectively, are full.

First reproduce the authors' explicit C³⊗C⁴ rectangular example (Eq40–42 and text p9). Let
 ψ1=|0,1⟩−|1,0⟩,
 ψ2=|0,2⟩−|2,0⟩,
 ψ3=|0,3⟩−|1,2⟩+|2,1⟩.
Let V0=span_C{ψ1,ψ2,ψ3}. The vectors have pairwise disjoint coordinate supports, hence independent. For coefficients a,b,c its matrix is
 [[0,a,b,c],[-a,0,-c,0],[-b,c,0,0]].
If c≠0, rows1 and2 and columns1 and2 form an invertible 2×2 block of determinant c². If c=0 and (a,b)≠(0,0), the leading 3×3 skew-symmetric matrix contains an invertible 2×2 block. Thus any nonzero combination has rank at least two. Left support covers standard basis e0,e1,e2 via ψ1,ψ2; right support covers e0,e1,e2,e3 via ψ1,ψ2,ψ3. This establishes the rectangular CES and full support directly.

A product x⊗y lies in V0^⊥ iff
 x0 y1−x1 y0=0,
 x0 y2−x2 y0=0,
 x0 y3−x1 y2+x2 y1=0,
since the three vectors have real coefficients. If x0≠0, substitute y1=x1 y0/x0 and y2=x2 y0/x0 in the third relation to conclude y3=0. Consequently x0 y3=0 in every case, implying also x0 overline(y3)=0 and overline(x0)y3=0. Thus |0,3⟩ is perpendicular to the partial conjugates of every product in V0^⊥. This part is exactly the source example, with complete elementary proof.

Embed V0 in the first three rows and first four columns of n×n matrices. Let M be the rank-(n−3) matrix with one 1 at (row3,col0), and 1 at (row i,col i) for i=4,...,n−1, zero elsewhere. This includes n−3 entries in distinct rows and columns, all outside the first three rows. Set V_n=V0⊕span_C{M}. The sum is direct because of disjoint row supports; dimension is 4.

For any matrix A+tM in V_n with A∈V0, if t≠0 then its restriction to rows3,...,n−1 equals tM there and has rank n−3≥2. Hence full matrix rank ≥2. If t=0 and A≠0 the previous CES proof applies. V_n is completely entangled. Left supports of V0 cover e0,e1,e2 and M covers e3,...,e_{n−1}; right supports of V0 cover e0,...,e3 and M covers e4,...,e_{n−1} (as well as e0). Their union spans both full local spaces. Thus the construction is not the trivial zero padding excluded by source definition.

Finally every product x⊗y orthogonal to V_n is orthogonal to each ψj, so the same three equations hold in the first coordinates and imply x0 y3=0. This statement requires no assumption about the other coordinates, normalization, or new M equation. Its partial conjugate is orthogonal to |0,3⟩; hence their span is proper. This proves the theorem. All data are integers ±1; no numerical argument.

## Witness consequence

For any positive semidefinite Q with support exactly V_n (e.g. the sum of rank-one ψj projectors plus M's unnormalized rank-one projector), Q has rank4 and the decomposable witness W=Q^Γ (partial transpose on second factor) is block positive, since product expectation equals the Q expectation on x⊗overline y. For the explicit Q above, W is not positive semidefinite: use the restriction to rows0,1 and cols0,1, where ψ1 contributes a negative 2×2 offdiagonal −1 between |0,0⟩ and |1,1⟩, with zero diagonal at both. The other ψj have no diagonal at these coordinates, and M has none there; Q^Γ restricted to these two vectors equals [[0,−1],[-1,0]], with negative eigenvalue. This applies to the explicit Q above, sufficient to produce a rank-four witness. For any Q with support exactly V_n, zero product expectations are exactly partial conjugates of products in V_n^⊥ (positive semidefinite Q has zero quadratic form iff vector lies in its kernel). Thus the explicit decomposable witness has no spanning property. We do not assert whether it is optimal. This is a disproof of source's subspace spanning conjecture, not the different conjecture that every completely entangled support implies optimality.

## Scope and related observations

The new dimension-lifting step uses one matrix on previously unused rows. It crucially covers all missing columns too, without altering the three original conditions that force the missing product; dimension cost is constant rather than growing with n. The source's earlier rectangular 3×4 examples and already-known positive cases are credited, and novelty of the simple lift is provisional. The proof does not assert that rank3 suffices for bigger n or that rank4 is minimal for n≥6. No physical experiments or general quantum classification claims.
