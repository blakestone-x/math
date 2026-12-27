# Absolute continuity of Galton–Watson conductance (Lyons–Pemantle–Peres Question 4.1)

**Status:** candidate complete solution of the nondegenerate, finite-mean, no-leaf case of [the 1997 open question](https://rdlyons.pages.iu.edu/pdf/opentree7.pdf), which remains explicitly posed in the author's October 25, 2025 version (Question 4.1). Three independent mathematical/source audits passed. The proof also establishes the conditional-on-survival theorem for nonconstant offspring with extinction possible and every fixed transient bias 0<λ<m. Deterministic trees and the extinction atom are excluded from the continuous-law claim.

The mechanism connects the exact conductance recursion to stationary random Möbius maps with Zariski-dense support, invokes [Li's polynomial Fourier-decay theorem](https://arxiv.org/pdf/1811.06484) (Thm 1.5, prior), constructs a positive absolutely continuous component by Sobolev/convolution bootstrapping and eliminates all remaining singular mass by the branching fixed point. No global L² or smoothness claim in this proof.

**Material prior:** A. Perlin (2001), *Probability Theory on Galton-Watson Trees*, MIT PhD thesis [repository record](https://hdl.handle.net/1721.1/8673), already proved bounded density for unit-bias Galton–Watson laws with bounded offspring and at least two children almost surely, as explicitly reported in [Lyons–Peres, Probability on Trees and Networks, §17.10](https://rdlyons.pages.iu.edu/prbtree/book_pb.pdf#page=605). We do not claim this restricted case as a new first solution. The proposed contribution is absolute continuity in the remaining generality, notably unary offspring and unbounded finite-mean distributions, via a mechanism that also applies to every transient bias. Full thesis unavailable through the current public lookup; priority otherwise provisional. No external acceptance or first-priority certification.

[Proof](paper.md) · [Audit A](audit-a.md) · [Audit B](audit-b.md) · [Audit C](audit-c.md).

[Required Perlin 2001 prior-attribution addendum](prior-addendum.md).

## Sharp global regularity companion

[Sharp Sobolev theorem](sharp-regularity.md): for the bounded escape-coordinate law, if K≥2 almost surely at any fixed transient bias, or for unit bias allowing unary offspring, finite mean gives H^(1/6) and L³ density, sharp over the entire finite-mean class. More generally the specified moment E K^(3/4+3s/2)<∞ yields H^s; all moments yield smooth compactly supported escape density; bounded offspring also yield compactly supported smooth conductance density. The unbounded-conductance coordinate has an L³ guarantee but no same sharp Sobolev claim. Perlin 2001's prior bounded-density result for bounded no-unary offspring explicitly credited; full thesis not available for higher smoothness comparison. [Audit A](sharp-regularity-audit-a.md) · [Audit B](sharp-regularity-audit-b.md). Both independent audits PASS. No nonunit unary higher-regularity claim in this companion.


[Actual Möbius Zariski-density and scalar branching AC-mass Lean core](Formal/README.md) independently replayed: 21 standard-only checks. Full Fourier/Sobolev and measure proof remains audited prose.

## Unary-pipe regularity at every transient bias

[Exact unary threshold companion](unary-threshold.md), two independent cold audits PASS. With p=Pr(K=1), ρ=min(λ,1/λ), membership of the bounded escape-coordinate density in H^s requires p<ρ^(s+1/2) for λ≠1, and this is sufficient under the explicit high-offspring moment E K^(3/4+3s/2)<∞. With all offspring moments, this is an exact iff, including failure at threshold equality. Unit bias p<1 is automatic under nondegeneracy. No converse high-offspring moment requirement asserted. [Audit A](unary-audit-a.md) · [Audit B](unary-audit-b.md). No priority guarantee or global unbounded-coordinate Sobolev assertion.
