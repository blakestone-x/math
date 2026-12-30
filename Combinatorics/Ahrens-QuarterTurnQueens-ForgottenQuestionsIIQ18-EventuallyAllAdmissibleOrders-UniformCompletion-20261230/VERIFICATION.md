# Verification and antecedents

Two independent mathematical audits reconstructed the exact argument, including the shifted sum-diagonal rectangular weight bound, bounded two-color hypothesis, Bernoulli cut-density union bound, robustness under simultaneous endpoint and color removal, and partial-matching double count. Both reviewers passed the eventual theorem and the stronger uniform-completion/count theorem.

Primary sources:
- G. B. Huff, *On pairings of the first 2n natural numbers*, Acta Arith. 23 (1973), 117–126, [primary scan](https://matwbn.icm.edu.pl/ksiazki/aa/aa23/aa2322.pdf). Historical all-odd branch explicitly credited.
- T. Dai, T. Kelly, *On the existence of reflecting n-queens configurations*, Forum Math. Sigma 13 (2025), e169, [DOI](https://doi.org/10.1017/fms.2025.10097), especially Lemmas 2.2 and 3.2. This paper supplies the general rainbow lemma and the unshifted weight construction.
- S. Glock, D. Munhá Correia, B. Sudakov, *The n-queens completion problem*, Res. Math. Sci. 9, 41 (2022), [DOI](https://doi.org/10.1007/s40687-022-00335-1). Ordinary completion and rainbow methodology are antecedents, rather than the specific shifted quarter-turn completion.
- OEIS A033148 records finite quarter-turn-invariant counts. Finite existence certificates here are supplied directly, not inferred from that table.

Direct source/topic checks of the current research index, existing repository, and historical/current literature found no exact shifted even-order eventual theorem or the corresponding completion/count-order result. Existing finite symmetric counts and ordinary queens completion results are distinct.

Exact independent checker:
- Every original and shifted color-weight bound, m=1..200, including row and column degree weights and absolute shifted-color change.
- 196 explicit actual boards, every order 4m and 4m+1 for m=3..100, with exact doubled centered integer coordinates, row and column coverage, both diagonal families, and invariance. The supplied certificate search used a deterministic-seed randomized local search; verification itself is deterministic and exact.
- Output in checker.log. These checks do not establish the asymptotic theorem or resolve the finite gap beyond the tested orders.

The mathematical manuscript was typeset in two successful LaTeX passes and each page visually inspected.
