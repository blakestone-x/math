# Verification

## Mathematical status

Three nonauthor analytic reconstructions passed independently, checking the strongly regular graph eigenvalues, exact cross Gram and inverse, Cauchy–Schwarz integrality in both adjacent and nonadjacent cases (including the possible adjacent h=0 before the eigenrelation), rank/equality of simplex type weights, elimination of within-type edges via degree counts, all-coclique intersection inequality, uniqueness/orthogonality, count and linked designs, orthogonal array and equality recovery. The proof is analytic, not dependent on finite computation, numerical evidence, formal proof assistant, or an actual graph at unknown parameters. These independent internal reviews are not external peer review.

## Source/priority

- Swartz [arXiv:2612.45508v1](https://arxiv.org/html/2612.45508v1), Theorem 1.1 and Corollary 1.2. His nonexistence proof at t=s²−s and Lean artifact are separate prior work.
- Makhnev & Makhnev (2003), [Russian full text](https://www.mathnet.ru/links/9916828ff67989967a0c61518c1e9ec0/mzm235.pdf) pp878–885, Propositions 1–2 and Lemma 2, concerns t=s²−s; intersection (s−1)² there is prior. Remaining results address s=4 bipartite/μ-subgraph constraints, not the next-boundary unique coloring.
- Haemers–Tonchev [Spreads in strongly regular graphs](https://repository.tilburguniversity.edu/bitstreams/8c40a980-8b36-4d6e-a3ae-3bec43c25ca5/download), Theorem 5.1, and Fiala–Haemers [5-Chromatic Strongly Regular Graphs](https://pure.uvt.nl/ws/files/545307/45.pdf), Theorem 4.9 and Section 9, give the existing Hoffman-coloring to linked symmetric design characterization at these eigenvalues, explicitly the 225-vertex example. The proposed distinction is one coclique implying its unique color partition and classification of the partition system.
- Kodalen arXiv:1712.02911v1, Section 2, gives the linked-design definition. Mathon 1981 classification includes eleven nonisomorphic linked-design incidence graphs with parameters (64,18,2,6). Payne's classical ovoid classification for GQ(3,5) is reviewed in De Bruyn's [pseudo-hyperplanes article](https://backoffice.biblio.ugent.be/download/4241831/4241867), §1; its affine-plane description already implies six fans of four ovoids. No priority asserted for those classical objects.
- Searches in the last 90 days and older literature for the exact next-boundary, ovoid fans, Hoffman coclique extension to a coloring, and linked symmetric design families did not locate the same general one-coclique theorem. Priority remains provisional. Canonical research index/coordination and linked prior archives plus exact source ID search and actual main delta were checked through 404eb99c5eaf8fd5f9ae518a7935ff4bbbf77c92 before preparation.
- Brouwer's [SRG table](https://aeb.win.tue.nl/graphs/srg/srgtab201-250.html) retains (225,48,3,12) without a construction/exclusion. This work does not resolve the existence problem.

## Artifact check

The standalone LaTeX source was compiled twice successfully with pdfLaTeX; the resulting five-page PDF was rendered and visually inspected. There is no checker because the theorem is entirely analytic. No claims are made about the separate general SRG residual-diagonal principle, which was not part of these reviews.

Additional explicit prior: Fiala–Haemers (2003), Theorem 8.9, proves the s=3 equivalence for **all** SRG(64,18,2,6) via enumeration: chromatic number 4 iff a 16-coclique exists. We do not claim this case as new. The all-s structural proof and classification of colorings through specified cocliques is the intended scope.
