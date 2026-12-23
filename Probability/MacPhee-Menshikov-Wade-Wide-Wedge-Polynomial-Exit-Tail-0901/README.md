# Polynomial exit-time tails in wide wedges for critically drifting random walks

**Status:** Candidate resolution of the wide-wedge positive-moment question, supported by two independent internal mathematical audits. No external peer review or Lean verification.

MacPhee–Menshikov–Wade, [arXiv:0806.4561v2](https://arxiv.org/pdf/0806.4561v2), p. 6 Remark (a) and p. 23, leave open the positive finite exit-time-moment estimate for wide wedges under weak isotropy, bounded jumps, and drift O(1/r). The theorem proves a polynomial upper survival bound for **every** angle 0<α≤π in their model. At α=π it applies to hitting the source's thickened negative half-line, not an exact ray. Some positive moments are therefore finite from every start. The exponent need not be sharp.

The proof uses a small change of mean of the fixed-step skeleton: the uniformly available coordinate jumps allow a polygonal annulus trajectory at a bounded likelihood cost. Ordinary-time bounded jumps ensure a crossing of the thickened half-line. Uniform shell and time-block estimates then produce a polynomial tail.

The companion two-order result gives a positive finite moment order and a finite high divergent moment order for all sufficiently large starts. It includes a self-contained boundary-access argument rather than assuming irreducibility. It does not assert one common exact moment threshold across disconnected classes. This is the other wide-wedge direction of the paper's open questions, distinct from our [companion small-moment divergence result](https://github.com/blakestone-x/math/tree/6b9093b6f48b538edf2617130152fa8ebe258a7a/Probability/MacPhee-Menshikov-Wade-Arbitrarily-Small-Wedge-Exit-Moments-0855).

- [Proof PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Final independent audit 1](AUDIT-1.md)
- [Independent audit 2, initial version](AUDIT-2-INITIAL.md)
- [Independent audit 2, final version](AUDIT-2-FINAL.md)
- [Prior-art comparison](PRIOR-ART.md)
- [SHA-256 manifest](SHA256SUMS)

The original paper's skeleton, displacement, and angular-recurrence techniques are credited. The prior-art comparison remains provisional.
