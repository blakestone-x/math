# Verification

**Three independent nonauthor analytical reviews: PASS.** All reviewed the complete conjecture proof including the general all-f inertia lemma. No computation or formal proof assistant is required by the argument, and no invented numerical or Lean verification is claimed.

## Independently checked steps

- The inertia subgroup T need not be normal in N. The stabilizer H of the whole N-orbit of the chosen character preserves the N-conjugacy class of T, making the coset permutation character H-invariant.
- The exact index bound [G:H]≤f/θ(1), and weighted H-orbit degree at least f/[G:H], follow from Clifford theory and a coset cover of the G-orbit. Every nontrivial orbit of a non-G-fixed-linear constituent would consume at least the full permutation-character degree, contradicting its separate trivial constituent of multiplicity one.
- The kernel of the permutation representation is the core of T. Each G-fixed linear constituent annihilates [N,G]. Thus [N,G] fixes all irreducible characters of any G-normal subgroup inside N; abelian ones are centralized, and their inertia stabilizers contain [N,G].
- In the pure p-group case, source Proposition 3.2 supplies hypercentrality; the nontrivial quotient of the relative commutator by its center has a central order-p subgroup, whose preimage is abelian normal but not central in the relative commutator, contradicting the inertia lemma.
- Prime-power ordinary character degrees imply a characteristic abelian Hall p'-subgroup via Itô–Michler (alternatively source Theorem 2.8 and Clifford divisibility). It is centralized by the relative commutator. Inflation of quotient characters preserves orbit size; the quotient all-one edge case is trivial. Centrality of the Hall p'-part gives a direct product with a Sylow p-subgroup, which is abelian by the quotient theorem.
- For non-prime-power f, Theorem C of the source is prior and invoked explicitly. Source Theorem D for f=p is also credited. No unsupported stronger scope.

## Source and priority

The official arXiv histories accessed December 30, 2026, show only v1 for both the original June 12 paper (2606.14333, Conjecture B) and the June 18 survey (2606.20379, Section 6 directly reiterating that the conjecture was open). Searches for the exact arXiv ID, title, authors, Conjecture B, and permutation-character variants for the preceding ninety days (October 1–December 30) and older literature identified those sources and related work, but no exact prior solution. Direct public solver-registry issue and PR exact-ID queries returned no match. Canonical repository search and historical archive screening found no matching result at the checked head. These searches do not guarantee priority. The reviews are internal independent mathematical checks, not external referee acceptance or journal publication.
