# A conditioned functional Yaglom limit in slowly varying Galton–Watson environments

Blake Stone, December 23, 2026.

[Paper (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Base manuscript](../Cardona-Tobon-Harris-Palau-Pardo-Slowly-Varying-Yaglom-Conditioned-Laws-1354/README.md)

This companion upgrades the base paper's conditioned finite-dimensional result to the full Skorokhod J1 functional limit, with exactly the base hypotheses. The intrinsic-time population process, scaled in the martingale coordinate and conditioned on survival at terminal time, converges to the stable continuous-state branching process entrance law conditioned to survive to time one. The proof provides compact containment under the rare conditioning and uniform conditioned short-time transitions including small states, and verifies Aldous tightness and the absence of fixed jumps.

The base theorem and segment lemma are used explicitly; the base paper is a dependency. This is not a claim about arbitrary unrelated slowly varying generation-specific factors or arbitrary cumulative means. Two independent internal exact cold audits passed the final source; not human peer-reviewed or Lean-verified.

See [prior-work assessment](PRIOR-ART.md), [audit 1](AUDIT-1.md), [audit 2](AUDIT-2.md). Run sha256sum -c SHA256SUMS; the four-page PDF was compiled with pdflatex and visually checked.