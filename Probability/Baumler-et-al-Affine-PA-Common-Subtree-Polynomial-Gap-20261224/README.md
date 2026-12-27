# Polynomial upper gaps for common subtrees of all affine preferential attachment trees

**Status:** candidate research, two independent mathematical audits passed (one reviewer separately derived an alternative entropy approach, disclosed). Not peer-reviewed or Lean-formalized; research priority provisional.

Candidate negative answer to Bäumler et al. §1.3 near-linear PA question for every fixed a>−1, including ordinary PA. Polynomial gap with high probability and eventually a.s. Two-stage high-moment Hellinger contraction and Chinese restaurant moments with negative concentration permitted. Mattk7 and collaborators Dec1 Lean disproof of UA is explicitly prior; no first UA claim. No nonaffine or exact optimal exponent.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)
- [Original source §1.3](https://arxiv.org/html/2609.30098v1#S1.SS3) · [Prior verified UA disproof](https://lefttosolve.com/p/arxiv-2609.30098) · [Lean PR](https://github.com/lefttosolve2/open-math-agents/pull/122274). The affine extension is the intended candidate contribution; the UA case is independently reconstructed, not new.

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.

- [Third full independent mathematical audit](AUDIT-3.md)

## Independent attribution (27 December 2026)

Sarvesh Kapre's [revision 2 of *Common subtrees of preferential attachment trees*](https://sarveshkapre.com/papers/preferential-subtrees/preferential-subtrees.pdf), dated 26 December 2026, cites this manuscript as reference [2] and attributes the negative answer for the affine family to Stone (pp. 1–2, 12). Kapre separately proves a stronger fixed-host bound and a variational almost-sure exponent. This is independent scholarly citation and explicit credit, not a referee report, formal verification, or a claim that all related priority is settled. PDF snapshot verified 27 December 2026, SHA256 `64de1f8025aa016a2c5551b57000715226c939be22e60a7d84ddb5c37c1542eb`.
