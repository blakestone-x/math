# A new family of forest Stanley–Wilf growth limits

**What is proved:** the normalized exponential growth rates of both rooted labeled forests and rooted labeled trees exist and agree whenever the forbidden classical permutation patterns include a length-three pattern starting with the smallest entry and one starting with the largest entry. Additional forbidden patterns may have any lengths, including an infinite set. Combined with Ren's earlier uncovered-set theorem and the elementary length-two cases, this establishes the common growth limits for every set of patterns of length at most three.

The method is broader than a list of length-three cases. We reduce to a finite-state, monotone-coloured subsequence language, prove a growth-limit theorem for every nonnegative colour weight vector, and integrate over the original root label.

**Additional strict bound:** for the specific set `{132,312}`, the common rate is greater than `7/(6e)`. Zixuan He already disproved Ren's reduction Conjecture 4.6 on 1 December 2026 using this same pair and proving a lower limsup bound `50/(47e)`. Our result strengthens that bound and establishes actual limit existence; it is **not** a first disproof claim.

**What remains open:** arbitrary covered sets without a controlling pair of triples, exact rate values, and the separate stronger successive-ratio asymptotic conjecture.

## Materials

- [Paper PDF](paper.pdf) · [LaTeX source](paper.tex)
- [Independent internal mathematical audit](audit.md)
- [Prior-art and scope comparison](prior-art.md)
- [SHA-256 manifest](SHA256SUMS.txt)

The complete argument is analytic and combinatorial; no unverified numerical computation or external solver is required. Rebuild with `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice.

**Status:** exact manuscript independently audited by a separate AI mathematical referee; not externally peer-reviewed or formally verified in Lean. Novelty/priority remains provisional.

Primary problem: [Ren arXiv:2310.02499](https://arxiv.org/abs/2310.02499), Conjecture 1.1, and [Garg–Peng arXiv:2005.08889](https://arxiv.org/abs/2005.08889), Conjecture 7.2 (existence/equality portion). Earlier disproof of the reduction conjecture: [He WRS-P001048-v1](https://worldresearchstate.com/research/papers/WRS-P001048/v/1/).
