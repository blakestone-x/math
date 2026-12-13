# Two rare distances beyond an explicit threshold

[Read the 14-page PDF](rare-distances.pdf) · [LaTeX](rare-distances.tex) · [BibTeX](references.bib) · [Erdős problem 132](https://www.erdosproblems.com/132)

A distance in a set of $n$ planar points is **rare** if it occurs on at least one and at most $n$ unordered pairs. This paper proves that every set of $n\ge 10^{36}$ distinct points has at least two different rare distances. It does **not** settle the question for every $n\ge 5$.

**A stronger sequel.** [Packet 1995](https://github.com/blakestone-x/math/blob/a85c90d0da1fb11333b2dd33eb8872d09491cc3d/Erdos-132-convex-lattice/all-cyclic-frames-two-rare-cutoff-1995/theorem.md) subsequently lowered the sufficient threshold to $10^{24}$ using all cyclic triples and a different population estimate. That separately audited proof is not an input here. The PDF keeps the $10^{36}$ argument intact; neither threshold is claimed optimal.

## Reading guide

- **Pages 2–5:** Equation (1) is a finite inequality relating the length of a strictly distance-monotone convex chain, the number of distances and the largest population on any one circle.
- **Page 6:** The asymptotic application uses [the heavy-circle theorem](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md). If there are at most $Cn$ distinct distances and at least $n^{15/16+\epsilon}$ sites in strictly convex position, then for fixed $C\ge1$, $0<\epsilon<1/16$ and sufficiently large $n$, the points lie on boundedly many concentric circles, possibly with one point at their center.
- **Pages 7–11:** The finite proof does not need that asymptotic application. A putative counterexample forces more than $n/25600$ sites onto one circle. Comparing equal distances from one or two circles then gives incompatible bounds.
- **Pages 12–13:** An alternate argument for a convex subset of fixed positive fraction. This is a guide to [the rank argument](https://github.com/blakestone-x/math/blob/5e42dda28bf8f95a3b8190b0f483dbaec82a108b/Erdos-132-convex-lattice/convex-fraction-inverse-linear-rarity-1984/theorem.md) and [its motion lemma](https://github.com/blakestone-x/math/blob/5e42dda28bf8f95a3b8190b0f483dbaec82a108b/Erdos-132-convex-lattice/convex-fraction-inverse-linear-rarity-1984/motions.md), not an ingredient of the finite proof. [Cinna Davis’s earlier theorem](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/) already covers that case under weaker assumptions. See the [prior-work note](https://github.com/blakestone-x/math/blob/5e42dda28bf8f95a3b8190b0f483dbaec82a108b/Erdos-132-convex-lattice/convex-fraction-inverse-linear-rarity-1984/context.md).
- **Page 14:** Proof dependencies, diagnostics and references.

## Original proofs and diagnostic checks

- [1989: Weighted triples and normalized frames](https://github.com/blakestone-x/math/blob/89ad05f3e48b99dab0971e5f6ee37bd8dc639fcd/Erdos-132-convex-lattice/weighted-frames-fifteen-sixteenths-1989/theorem.md) · [script](https://github.com/blakestone-x/math/blob/89ad05f3e48b99dab0971e5f6ee37bd8dc639fcd/Erdos-132-convex-lattice/weighted-frames-fifteen-sixteenths-1989/verify.py) · [expected output](https://github.com/blakestone-x/math/blob/89ad05f3e48b99dab0971e5f6ee37bd8dc639fcd/Erdos-132-convex-lattice/weighted-frames-fifteen-sixteenths-1989/replay.txt)
- [1990: A long monotone chain in a hypothetical counterexample](https://github.com/blakestone-x/math/blob/c8dfa57f3955d44c8b141e3e1c7d7c66ad24de3a/Erdos-132-convex-lattice/effective-convex-frames-two-rare-cutoff-1990/theorem.md) · [script](https://github.com/blakestone-x/math/blob/c8dfa57f3955d44c8b141e3e1c7d7c66ad24de3a/Erdos-132-convex-lattice/effective-convex-frames-two-rare-cutoff-1990/verify.py) · [expected output](https://github.com/blakestone-x/math/blob/c8dfa57f3955d44c8b141e3e1c7d7c66ad24de3a/Erdos-132-convex-lattice/effective-convex-frames-two-rare-cutoff-1990/replay.txt)
- [1992: Unequal target populations in an angular grid](https://github.com/blakestone-x/math/blob/e8f681deffdbb2078a84d30c01b1d649903c762b/Erdos-132-convex-lattice/effective-unequal-target-grid-two-rare-cutoff-1992/theorem.md) · [script](https://github.com/blakestone-x/math/blob/e8f681deffdbb2078a84d30c01b1d649903c762b/Erdos-132-convex-lattice/effective-unequal-target-grid-two-rare-cutoff-1992/verify.py) · [expected output](https://github.com/blakestone-x/math/blob/e8f681deffdbb2078a84d30c01b1d649903c762b/Erdos-132-convex-lattice/effective-unequal-target-grid-two-rare-cutoff-1992/replay.txt)

In a separate copy of each packet directory, run:

```sh
python3 -IB verify.py | cmp - replay.txt
cat theorem.md verify.py replay.txt | sha256sum
```

Expected SHA-256 digests, concatenating the three files in that order:

```text
1989  417154cf68382b85e11c3ea4f186ef5ae376c525cf17b80dca1a7f2720e28783
1990  a9675bd0a564f78539f702ed03910f7aab31f661f56d96e33b73e461be4215af
1992  c710f0105dea1f77bad845bad20bd1b478f39b1e77aee50f8885d347facbb8c6
```

The scripts check finite examples and exact arithmetic. They do not certify the entire proof or exhaust the remaining orders.

## Rebuilding the paper

With a standard TeX Live installation including TikZ, run the following in this directory:

```sh
pdflatex -no-shell-escape -halt-on-error rare-distances.tex
bibtex rare-distances
pdflatex -no-shell-escape -halt-on-error rare-distances.tex
pdflatex -no-shell-escape -halt-on-error rare-distances.tex
```

This AI-assisted research draft reorganizes internally audited proofs for review. Internal checks are not external peer review or a formal proof. The comparison with the [earlier $10^{182}$ threshold](https://github.com/blakestone-x/math/blob/e8f681deffdbb2078a84d30c01b1d649903c762b/Erdos-132-convex-lattice/effective-six-longest-two-layers-1603/theorem.md) is a comparison within this repository, not a claim of historical priority.

