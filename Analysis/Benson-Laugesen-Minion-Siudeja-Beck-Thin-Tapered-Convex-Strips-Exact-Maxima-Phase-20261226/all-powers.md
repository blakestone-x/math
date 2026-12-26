# All positive taper powers: exact mass localization and macroscopic maximum-position phase

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [energy-audit.md](energy-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 d439464a5613fc53c43cb010d8b44b989604b1bac07a4ca82dabbbdae8ed93d8. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private addendum to exact12042B SHA61212ee71c5a0267eba01402ff2770aa602b4142d1da9725e86689d94037682b Benson–Laugesen–Minion–Siudeja–Beck near-parallel thin-strip theorem. Same source program, not separate count. Independent audit required.

## Statement
Use the parent convex domain Ω_ε={(x,y):0<x<1, |y|<ε(1+ε^α f(x))/2}, but now any α>0; f∈C²([0,1]) concave with unique maximum x_f∈[0,1]. Let λ_ε and u_ε be first Dirichlet eigenvalue and positive normalized eigenfunction, T_ε torsion; t_ε,z_ε their respective maximizing points (torsion first). Let w_ε(x,s)=√ε u_ε(x,εs) denote normalized rescaled ground-state zero extension.

For 0<α<2,
\[
 \epsilon^{2-\alpha}(\lambda_\epsilon-\pi²/\epsilon²)
 \longrightarrow -2\pi²\max_{[0,1]}f,
 \qquad
 \int_{|x-x_f|>\delta}|w_\epsilon(x,s)|²\,dx\,ds\to0\quad(\delta>0).
\]
Every ground-state maximizer has x-coordinate tending to x_f, as does every torsion maximizer. Hence their physical separation/diameter→0. Together with the parent theorem this gives the full *macroscopic* positional phase within the indicated strip family:
* 0<α<2: both positions converge longitudinally to geometric width maximum x_f.
* α=2: torsion →x_f, ground →unique maximum of 1D Dirichlet ground state of −d²/dx²−2π²f(x), and exact profile/value limit as parent.
* α>2: torsion →x_f, ground →1/2; exact normalized reverse landscape value sinπx_f, separation |x_f−1/2|.

No reverse landscape-value limit or finer positional rate for 0<α<2 is asserted; concentration of L² mass and macroscopic points is not such an estimate. No unrestricted convex-domain maximum separation or all semilinear result.

## Proof
The parent torsion super/subsolution argument did not use α≥2: the exact vertical quadratic has equation defect O_f(ε^{2+α}), multiplied by T=O(ε²) to make error O_f(ε^{4+α}), plus harmonic exponentially small end barriers at fixed interior x. For every α>0, both are o(ε^{2+α}), sufficient to compare two distinct f values and force all torsion maximizing x→x_f, including endpoint maximizers of f. The same comparison shows their rescaled transverse coordinates tend to zero.

Let q_ε=ε^{α−2}→∞ for 0<α<2. The exact transverse Dirichlet Poincaré inequality from parent gives for the actual ground state,
\[
 \frac{\lambda_\epsilon-\pi²/\epsilon²}{q_\epsilon}
 \ge q_\epsilon^{-1}\|\partial_x w_\epsilon\|_2²
   +\int \widetilde V_\epsilon(x)|w_\epsilon(x,s)|²\,dx\,ds,
 \qquad
 \widetilde V_\epsilon(x)=\pi²\frac{(1+\epsilon^\alpha f(x))^{-2}-1}{\epsilon^\alpha}.
\]
The nonnegative longitudinal energy may be dropped. Uniformly x∈[0,1], \widetilde V_ε→−2π²f(x), so liminf energy scaled ≥−2π² fmax. For upper bound, choose any fixed η>0 and sufficiently small open interval I⊂(0,1) where f≥fmax−η, even when maximizer at endpoint. Test with F∈C_c^\infty(I), norm1, times the parent's normalized moving transverse ground mode φ_{ε,x}(s)=√(2/hε) cos(πs/hε) on its slice, extended by zero. The x-energy ∥F'∥²+O_f(ε^{2α}) is bounded for this fixed F; divided by qε it vanishes. Transverse energy gives ∫ \widetilde Vε F²→−2π²∫fF² ≤−2π²(fmax−η). Send η↓0 after limsup. Thus exact shifted/scaled limit.

In the lower bound, since wε norm1 and \widetilde Vε uniformly approximates −2π² f,
\[
 0\le 2π²\int (f_{\max}-f(x))|w_\epsilon|²
 \le \frac{\lambda_\epsilon-\pi²/\epsilon²}{q_\epsilon}
 +2π² f_{\max}+o(1)\to0.
\]
Unique maximum f on compact [0,1] gives strictly positive gap outside every fixed neighborhood of x_f; hence claimed L² concentration.

To pass to maximizing points without assuming uniform convergence/divergent normalization, use log-concavity (Brascamp–Lieb; affine rescaling/zero extension preserve it) and an elementary mass transfer. Suppose a subsequence has rescaled maximizing point pε=(z_{ε,x},z_{ε,y}/ε) with |p_{ε,x}−x_f|≥δ. Let Eε consist of points of Ω'_ε with |x−x_f|<δ/4; its squared mass tends to one. For y∈Eε, set midpoint y'=(pε+y)/2; by convexity y'∈Ω'_ε. Its longitudinal distance from x_f is ≥δ/2−δ/8=3δ/8 (triangle inequality). Log-concavity gives wε(y')²≥wε(pε)wε(y)≥wε(y)² by maximality and positivity. Midpoint map has constant 2D Jacobian1/4 for each ε, so
\[
 \int_{|x-x_f|\ge 3\delta/8}|w_\epsilon|²
 \ge \frac14\int_{E_\epsilon}|w_\epsilon|²\to\frac14
\]
in liminf, contradicting mass concentration outside a fixed neighborhood. Thus all maximizing longitudinal positions →x_f. (Indeed any fixed relative near-maximizer with wε≥c max gives lower mass c/4 and same contradiction.)

The physical transverse coordinates vanish since widths O(ε). For ground state evenness in s follows uniqueness under reflection; log-concavity would force a constant maximal interval on a vertical line if a maximizing point had s≠0. Interior analyticity along that line would extend the constant to entire slice, contradicting zero trace/continuous Dirichlet boundary. Thus even rescaled ground-state s-coordinate is zero for every ε, although physical separation argument needs only vanishing width. Since diameter→1, physical separation→0. This proves the missing phase.

## Prior and scope
Classical thin-domain ground-state localization is established; see Grieser–Jerison references in Beck arXiv1809.09212 §§1.3–2. The main prior shape question Benson et al arXiv1507.01565 §1 and Beck Prop2.4 macroscopic separation are explicitly credited in parent. The contribution here is an elementary exact phase continuation of the frozen joint strip theorem, including the precise macroscopic positional implication from mass concentration; no priority assertion on standard thin-domain localization or spectral effective operators. Exact primary references and current conventional prior search already checked in parent. No physical claim or external edits.