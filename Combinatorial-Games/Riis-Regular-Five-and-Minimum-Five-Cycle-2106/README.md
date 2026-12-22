# Two solved questions in independent binary-pattern races

We prove that Riis's regular-five cyclic tournament challenge is realizable, indeed every odd regular cyclic tournament admits a common biased coin and a family of independent binary pattern races. The proof uses a uniform limiting probability expansion and exact strict margins. The finite regular-five example uses rational bias 1/548800, the five explicit single-one patterns in the paper, and all ten pair comparisons are certified.

We also prove that the least possible maximum word length in a directed cycle of five distinct, free-length patterns is exactly **11**, answering the source's explicit open minimum. Riis's companion proof supplies the lower bound; the new rational-bias five-pattern construction gives the matching upper bound and every cyclic comparison is independently checked by exact integer KMP/Bareiss computation.

[Unified full paper (PDF)](Riis-Two-Open-Race-Questions-Regular-Cyclic-and-Minimum-Eleven-Review-2106.pdf) · [Final independent cold audit](riis-two-open-questions-final-cold-audit-rate-2108.md) · [Finite regular-five audit](riis-regular-five-finite-certificate-cold-audit-st-2103.md) · [Regular-five exact checker](riis-regular-five-sparse-single-one-interval-checker-thin-2101.js) · [Minimum-eleven exact checker](riis-shortest-five-cycle-exact-kmp-bareiss-checker-thin-2105.js) · [Independent local replay summary](local-replay-summary.txt)

Run the two Node.js checks. The ten regular-five outward interval outputs and the five minimum-length exact rational fractions/signs match their reference results. Source: [Riis, arXiv:2612.33153](https://arxiv.org/abs/2612.33153), including the technical companion's near-equal-rank expansion and lower bound. This does not settle arbitrary tournament realizability or other shortest-pattern questions. Internal audit is not external peer review.

