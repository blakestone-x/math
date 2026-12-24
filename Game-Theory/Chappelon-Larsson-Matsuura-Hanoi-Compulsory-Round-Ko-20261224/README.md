# Compulsory round-ko Hanoi: exact outcome classification

The 2015 Chappelon–Larsson–Matsuura open generalization (Section 7.2, EC5 p. 2) is answered for the stated compulsory-move, round-ko rules: Bao wins with 2–4 disks; all initial positions with 5 or more disks are draws under optimal play. The two- and three-disk cases were established in the source. The new proof uses the exact 972-state five-disk certificate and a symbolic reduction for every larger board.

- [Manuscript (PDF)](paper.pdf) and [LaTeX source](paper.tex)
- [Exact executable certificate](certificate.py): run `python3 certificate.py`.
- [Independent audit 1](AUDIT-1.md) and [independent audit 2](AUDIT-2.md), including separately implemented direct move enumeration through eight disks.
- [Integrity manifest](SHA256SUMS)

Status: internally mathematically audited, computer-assisted. No Lean formalization, external peer review, or definitive priority assertion. The source's established small cases are credited; citation page correction is EC5 p. 2 rather than p. 3.
