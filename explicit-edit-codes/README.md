# Explicit edit codes with a uniform redundancy bound

**12 December 2026 · Blake Stone research project · Developed with OpenAI Codex · Proof proposals for external review**

[Main paper](Explicit-Edit-Codes.pdf) · [LaTeX](Explicit-Edit-Codes.tex) · [Faster algorithm](Matching-Local-Changes.pdf) · [Growing spans](Growing-Edit-Length.pdf) · [Review record](../notes/Explicit-Edit-Codes-2026-12-12.md)

## What is new here?

Eyal En Gad already proved the explicit leading coefficient $2t-1$ for fixed parameters. His [November 2026 preprint](https://github.com/eengad/deletion-codes-lean/blob/00ed87c61525c2de65b45c4d84466d63cc16f83e/paper/explicit_codes_2t_minus_1.pdf) includes the theorem on pp. 1–2 and asks in §10, p. 64, whether a constant in the smaller redundancy term can be chosen independently of the alphabet size. His [Lean development](https://github.com/eengad/deletion-codes-lean) concerns his theorem. The results here have internal AI review and finite checks only.

We propose an affirmative answer to that specific question and a faster algorithm. We make no priority claim for the leading term, and we have no proof that it is optimal.

A single edit can replace one contiguous substring by a different substring. Each has length at most $b$, and either may be empty. At $b=1$ these are single insertions, deletions and substitutions. The guarantee is unique correction of up to $t$ edits **in total**, with no spacing restriction. A length-$n$ code encoding $k$ message symbols has $n-k$ redundant symbols.

## The main claim

For every fixed number of edits $t\ge2$, every alphabet size $q\ge2$ and every fixed integer span $b\ge1$, the proposed deterministic polynomial-time code satisfies, for every sufficiently large $n$,

$$
n-k\le (2t-1)\log_q n+(1040t+1033)\log_q\log_q n.
$$

The second coefficient depends only on $t$. The length at which this inequality starts to hold may depend on all three parameters. See **Corollary 2**, its proof on p. 10 and the uniform estimate of Theorem 1. The constant is deliberately conservative.

| Scope | Proposed bound | Source |
|---|---|---|
| $q^b\le n^C$ for fixed $C>0$ | Remainder $O_t(b+\log_q(1+\log_q n))$ after the leading term. The threshold depends only on $t,C$. | [Main proof](Explicit-Edit-Codes.pdf) · [Source](Explicit-Edit-Codes.tex) |
| $q^b\le n$ | Remainder $2tb+O_t(1+\log_q\log_q n)$, using a separate table construction. | [Growing spans](Growing-Edit-Length.pdf) · [Source](Growing-Edit-Length.tex) |
| Fixed $q,t,b$ | Proposed worst-case $\widetilde O(n^t)$ time and space on a word RAM. The supplement also treats $q^b\le(\log_2 n)^A$ for fixed $A$. | [Matching local changes](Matching-Local-Changes.pdf) · [Source](Matching-Local-Changes.tex) |
| $q=t=2$, $b=1$ | Optional shorter witness format for the original irregular-record test. | [Compact certificate](compact.md) · [Length calculations](tests/uniform_check.txt) |

These are separate variants. The sharper growing-span formula and the optional compact certificate have no claimed joint guarantee with the fastest algorithm. The tilde suppresses powers of logarithms. The algorithms have large constants and high memory costs. No practical advantage is established.

## Why a failed hash can help

The encoder starts with a string in which short substrings are unique. It counts longer substrings and closes the observed set under local changes that preserve a hash. Nearby candidates with the same hash reach the same closure. When the corresponding binary equations are consistent, one canonical parity bit separates them.

When this test fails, a small list of changes describes independent linear constraints that the hash matrix satisfies. Those constraints let the encoder omit more bits of the matrix than it spends recording the list. It can therefore store a failed seed in one fewer bit. The seed itself carries data. The decoder reverses the operation, including the case in which every attempt failed.

The proof depends on recovering the constraints **before** the matrix is known. Section 4 treats the order in which changes become available, including changes that need not be realizable by an actual sequence of edits.

## Reproduce the checks

Run these commands from this directory with Python 3.10 or newer and the standard library. The recorded runs used Python 3.12.16 with assertions enabled.

```sh
sha256sum -c SHA256SUMS.txt
python3 tests/run_all.py
```

The runner compares each program's output with the recorded transcript. See the [test guide](tests/README.md) for the scope of every check. The [integrated rejection test](tests/linked_activation.md) starts from a restricted set of actual edit rules and ends by reconstructing and replaying a failed seed. It does not run a complete encoder at the theoretical lengths.

Each paper builds separately. Use two passes of pdfLaTeX on the corresponding source in a full TeX Live installation. The checked-in PDFs are for convenient reading. Regeneration can change PDF metadata.

## Open issues

The packing lower bound still has leading coefficient $t$. The two-edit binary question of lowering the coefficient below three remains open here. The proposed encoder also changes the payload. A systematic construction would leave every message intact. Independent proof checking, a concurrent-literature check and an end-to-end implementation remain valuable.
