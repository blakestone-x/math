# Independent cold audit: Sá–Ribeiro–Prosen–Bernard literal real GL symmetry classification

Date 29 Dec 2026. Verdict PASS exact 15,571-byte candidate Sa-Ribeiro-Prosen-Bernard-ClassicalMarkovSymmetry-Section2-6-Exact-Nonunitary-Fifteenfold-Obstruction-AllEight-SignTriples-Single-EightStateGenerator-TauskyZassenhaus-Review-20261229.md. No author overlap. No mathematical blocker. Preserve exact interpretation and reducibility caveat.

## Primary source

Direct author's current arXiv HTML https://arxiv.org/html/2406.17955v2 lines 99–103 gives real matrices, nonnegative off-diagonals, zero column sums. Lines 112–120 explicitly relax orthogonality/unitarity of symmetry implementers, but classify blocks under absence of commuting unitary symmetry, and line 218 explicitly defines their irreducible parametrization by absence of additional unitary symmetries. Thus graph reducibility is not the operative source condition. The separate Appendix7 steady-state block conjecture is not used.

Lines 123–143 give precisely shifted matrix A, S/R+/R- relations and scalar signs, with R_+ and R_- invertible real. The derivation at lines 136–141 indeed uses composition of arbitrary GL implementers and exclusion of nonscalar commuting operators, which is not implied by the actual unitary irreducibility criterion. Table 1 (lines 146–165) and enumeration lines 166–178 explicitly count no symmetry/one symmetry/three symmetries as intrinsic classes. Four unavailable examples are exactly BDI, BDI_{+-}, BDI_{-+}, BDI_{--}; the source leaves examples/no-go theorems open at lines 484–487. Candidate correctly distinguishes literal absence from prescribed signs.

Direct Taussky–Zassenhaus 1959 primary PDF https://msp.org/pjm/1959/9-3/pjm-v9-n3-p25-s.pdf p.893 Theorem1 establishes invertible symmetric similarity to transpose over every field. This makes R_+ always valid with positive sign, for all real matrices. Reverse orientation is immaterial since inverse of a symmetric invertible matrix is symmetric. Candidate's real Jordan reversal direct construction is correct also for real conjugate-pair blocks. No claim this classical theorem is new. The source's "only R_-" missing BDI cannot exist in literal absence meaning; this is a direct prior-derived correction. The known stronger source interpretation that records only chosen structure is not an exclusive partition.

## Independent integer centralizer certificate

Reconstructed coefficient matrix by evaluating each elementary matrix E_ij separately, multiplying E_ijL−LE_ij and E_ijL^T−L^TE_ij and flattening. Used exact BigInt fraction-free Bareiss determinant (not the author's modular row reduction) on specified 63 rows and first 63 columns. Obtained exact determinant
−8921790970663760894663101552076263758929854464,
which is 27 modulo 101, as frozen manuscript claims. All eight column sums are zero; offdiagonals nonnegative by inspection. Identity means full 128×64 matrix rank ≤63; this nonzero minor yields rank exactly 63 over complexes too. If U unitary commutes with L, U^{-1} commutes, and adjoint gives U commuting with L^T; hence only scalar unitaries. Thus despite graph reducibility (two absorbing states), matrix is a single unitary-irreducible source block. Real orthogonal irreducibility follows a fortiori. No generic irreducibility of the ordinary GL commutant is claimed.

Diagonal blocks 0,−4,−12,−16 times I_2 give total trace −64, shift −8; distinct eigenvalues ensure block-upper-triangular eigenspace construction gives four 2D eigenspaces. In eigenbasis D=diag(8I,−8I,4I,−4I) after permutation.

## Independent algebra of all signed triples

For each 4D ±b block, B_+=diag(Q,kQ) with Q=I or J according to η_+, k=η_S η_+ η_-, and B_-=(0,I; η_- I,0). Both orthogonal; B_±^T=η_±B_±. B_+ commutes and B_- anticommutes with D, giving both transpose conditions. Multiplication yields B_+B_- = (0,Q;kη_-Q,0), B_-B_+=(0,kQ;η_-Q,0), so B_+B_-=k B_-B_+, and (B_+B_-)²=kη_-η_+I=η_S I. As B_± orthogonal, inverse transpose equals itself. Congruence R_±=PB_±P^T gives R_±^{-T}=P^{-T}B_±^{-T}P^{-1}, confirming all transpose signs, derived S=P B_+B_-P^{-1}, squares and commutation equations. All eight choices work with one fixed L. P rational exists, no numerical tolerance. This directly solves three previously missing triple-existence rows if only prescribed signs are required, but does not classify an exclusive partition and cannot be presented as three separate exclusive examples.

Graph-irreducible unique stationary case is correctly distinguished: skew R+ forces (A−zI)R+ skew, hence characteristic polynomial constant times square of Pfaffian polynomial. Simple Markov 0 eigenvalue prohibits. Candidate's reducible chain instead has double stationary eigenvalue, legitimate under Eqs2–4 and unitary block criterion. This Kramers doubling is source-known.

## Priority and release scope

Current direct conventional source and Taussky primary checked. Frozen prior gate states WRS source exact zero, Diderot no exact hit, and separate TruReturing steady-state block result credited. No claim of a new universal transpose similarity theorem, no claim first quantum classification counterexample, and no claim regarding graph-irreducible chains. The independent mathematically substantive result is a single exact finite rational Markov witness realizing all eight conflicting normalized sign triples inside one unitary-irreducible real GL source block, which demonstrates the actual failure of exclusivity beyond the direct classical R+ obstruction. No repo edits.