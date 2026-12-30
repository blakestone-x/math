# Verification and scope

The earlier qualitative framing is superseded. Tang (Hexagon 2611.00206v2, November 8, 2026), Theorem 1.1, directly establishes a stronger qualitative theorem over all fields, with traceless inputs; Proposition 6.2 directly covers the scalar block in sufficiently large positive characteristic. Tang's work is credited prominently. He (WRS-P006112-v1) supplies the explicit complex bound and cyclotomic exception estimate. Vitas (arXiv:2612.07291v1) supplies the complex regular witnesses and block gluing, and Vitas (arXiv:2106.13140v1), Corollary 1.4, supplies the Weyl algebra surjectivity used in the alternative scalar proof.

The asserted scope is only the explicit dimension bound from He retained for infinite characteristic-zero fields and infinite fields of sufficiently large characteristic, where the characteristic cutoff depends on degree alone. It is not claimed numerically superior to Tang's existential bound. The alternate Weyl scalar proof is not a first scalar existence result. No finite field or small-characteristic theorem is claimed here.

Independent manuscript audits:
- Regular monomial normalization, polynomial descent, block gluing and characteristic-zero argument: root and independent discovery reviewer checked the exact 12,798-byte and 10,735-byte proof freezes. 
- Positive-characteristic rational block splitting (including inseparable eigenvalues and rank-one residual), uniform finite-polynomial transfer and Weyl algebra scalar argument: root and independent discovery reviewer checked the exact 10,963-byte proof freeze. Both verified the actual Vitas 2021 Corollary 1.4 and its stated field scope.
- Direct primary-source priority correction: Tang's actual November v2 PDF Theorem 1.1, Proposition 6.2, Lemmas 6.1 and 7.2; earlier He explicit complex bound and Vitas source propositions. 
- Mathematical argument checked in prose; no Lean formalization or external peer review represented.

The corrected manuscript is a combined standalone presentation of these audits, with Tang's prior qualitative theorem distinguished from the explicit bound retained here. Numerical characteristic cutoff is effective but not evaluated.

Recompiled corrected source with two pdfLaTeX passes, seven pages, no warnings or overflow; all pages visually inspected.
