# Kimmerle’s Prime Graph Question

**FAILED** · Screened on 2026-12-23. No mathematical result claimed. No Lean file.

**Question.** For a finite group $G$, let $V(\mathbb ZG)$ consist of the units of its integral group ring whose coefficients sum to 1. The prime graph has one vertex for each prime occurring as an element order, and an edge between distinct $p,q$ exactly when some element has order $pq$. Kimmerle asks “Is it true that for each finite group $G$ the prime graphs of $G$ and $V(\mathbb ZG)$ coincide?” See [Kourovka Notebook 21, problem 20.6, p. 160](https://arxiv.org/pdf/1401.0300v52#page=160).

**Why it matters.** This tests how much group structure can be recovered from torsion units after the first Zassenhaus conjecture failed. A negative answer can be certified by giving a finite multiplication table and explicit coefficients of a unit of order $pq$ where $G$ has no such element. One can verify its powers by integral convolution. The reduction to [almost simple images](https://arxiv.org/abs/1612.05025) gives a narrower search space.

**Independent papers.** Each team states the question.

- [Bächle, Kiefer, Maheshwary and del Río](https://arxiv.org/abs/2112.08188), *Gruenberg-Kegel graphs*, introduction and Corollary H on rational groups.
- [Eisele and Margolis](https://arxiv.org/abs/2412.09525), *Units in group rings and blocks of Klein four or dihedral defect*, introduction.
- [Verbeken](https://arxiv.org/abs/2607.29105), *The N-Prime Graph Question is equivalent to the Prime Graph Question*, introduction.

**Status check.** Searched arXiv for “prime graph question” and 2026 DataCite and GitHub records for the same phrase and “Kourovka” + “20.6”, including machine-assisted claims. [Zenodo 25159607](https://doi.org/10.5281/zenodo.25159607) has a suggestive title, but the abstract explicitly describes the general case as open. Verbeken establishes an equivalence. The December 2026 Notebook marks neither a solution nor an unconfirmed AI solution here. No general resolution surfaced.

**Expert check first.** Verify that the proposed group lies outside solved families. A feasible vector of partial augmentations alone would not certify the existence of the unit.
