# Verification and limitations

## Analytic reconstruction
Three nonauthor reviewers (root, independent fresh lane, independent near-term lane) verified the local parameter reduction, Artinian module reduction, shifted syzygy identity, equality when Ext to the ring eventually vanishes, and the explicit simultaneous-finiteness counterexample. Two independent nonauthor lanes separately reconstructed and passed the global Cohen–Macaulay characterization, finite-length target strengthening, and global syzygy formula. These were analytic reviews, not external peer review.

Critical checks:
- A regular-sequence quotient is perfect; exact tensor evaluation and extension/restriction adjunction apply to the bounded finite inputs.
- Koszul cone cohomology injection and Nakayama preserve the top degree of every nonzero bounded finite complex, including derived Hom when it is bounded, and retain the lowest cohomology degree as needed.
- Finite Artinian local injective cogenerator and finite injective cosyzygy imply module-target reduction without a field hypothesis; Ext isomorphism holds above the exact cutoff, and lower values are bounded by the cogenerator baseline.
- Globally, the chosen maximal ideal is not associated during the construction of a regular sequence until its local depth is exhausted. Prime avoidance is global, and the Artinian localized quotient is a clopen direct ring factor and hence finite perfect over R. The localization preserves the selected top Ext degree; t(Y) can only decrease. Non-CM necessity uses finite module targets localized at the chosen maximal ideal and the Koszul–Matlis bounded derived target, with no global dualizing complex required.
- For the counterexample, Jorgensen–Şega main Theorem (1) gives one fixed module over A and finite targets with every prescribed highest Ext degree q. A is local finite-dimensional, and the fixed module is augmented by one free summand. The non-CM factor B=Q[[t,u]]/(t²,tu) has dimension1, depth0. The tensor ring R is finite free over B, one-dimensional complete local.
- The induced summand forces eventual Ext from the fixed M into any finite R-module to imply finite injective dimension of that module over B, excluded by the Bass theorem. This gives b=-infinity, not merely a poor finite bound.
- The normalized dualizing complex D is obtained explicitly from the regular power series ring using derived coinduction. The two-step free resolution has Ext²=k and no higher cohomology; RHom_B(k,D)=k in degree zero. Finite-rank free external resolutions and a bounded D representative justify degreewise finite Hom totals; field Künneth yields exact P_R(M,N_q⊗D)=q. The semilocal variant splits componentwise and has b=r attained.
- Source definitions and signs checked directly: original homological indexing becomes P=sup cohom RHom−sup cohom target. Source Example 4.6 explicitly calls its -infinity module bound finite, unambiguously matching the negative answer.

## Priority and provenance
Current source versions directly checked: Soto Levins arXiv:2402.06130v2 (Sep 22, 2025, journal DOI 10.1007/s00013-025-02179-x) and Xu–Zhou arXiv:2612.45782v1 (Dec29, 2026). Exact relevant source statements, original Jorgensen–Şega theorem and ring construction, classical Artinian Matlis duality (Stacks 47.6), and tensor evaluation (Stacks 15.100) were directly inspected. Recent 90-day searches and older exact-equivalent searches did not locate the claimed global CM equivalence or tensor counterexample; this is not a proof of priority. Canonical repository searches and concurrent-lane overlap checks found the recent Xu–Zhou source only on a research-backlog reserve for a distinct bounded-extension target and no prior proof of these scopes. The original Artinian counterexample and non-CM-local residue-field inequality are clearly attributed; no new result is claimed for the underlying Artinian ring or for Xu–Zhou bounded extensions.

## Reproducibility
The standalone manuscript was compiled twice using pdfLaTeX; all six rendered pages were visually inspected, with no undefined citations/references or overfull boxes in the final compile. Final checked PDF SHA-256:
`3fd1963b4a861eac4a66012447503b963d9a1aaadff9d013cd06289deb34544b`.
Hash records the checked local typeset proof, not a mathematical certificate. There are no numerical experiments or formal proof-assistant claims. The independently audited analytic arguments are the verification.

No classification of all individual equality pairs (R,M) in non-CM rings or external acceptance is claimed. The semilocal finite integer b variant is explicitly not a local finite-actual-integer counterexample.
