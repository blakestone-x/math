# Full all-order max-norm convergence for the midpoint fractional heat scheme

Hendy–Macías-Díaz (Mathematics 2020, DOI10.3390/math8091539) explicitly leave the low fractional-order regime open for their modified midpoint L1 compact Crank–Nicolson nonlinear heat method. This audited candidate establishes uniform spatial max-norm stability and convergence O(h⁴+τ^{2−α}) for all 0<α<1 under the source smoothness assumptions, using exact positive-real symbol and uniform spatial ℓ∞ resolvent, causal coefficient bounds and nonlinear Volterra contraction. An explicit initialization convention is needed because the source's extrapolation references an undefined ghost step. The main theorem takes u^-1=u0 with source-compatible time smoothness and the initial PDE compatibility. The separately audited companion defines u^-1=2u0−u1, an implicit first midpoint reaction only; later steps unchanged. It proves the same bound with merely Lipschitz-u reaction and exact-solution smoothness, without f_t. [Proof](startup.md) · [PDF](startup.pdf) · [Audit 1](startup-audit.md) · [Audit 2](startup-audit2.md).

- [Mathematical proof](manuscript.md) · [PDF](paper.pdf)
- [First cold audit](independent-audit.md) · [Second cold audit](second-independent-audit.md)

No claim for an arbitrary ghost or rough solution, no empirical solver benchmark, no external review. Mathematical priority provisional.
