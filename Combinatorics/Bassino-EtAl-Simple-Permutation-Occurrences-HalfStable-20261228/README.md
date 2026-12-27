# Exact half-stable law for simple-pattern occurrences

Two cold mathematical/source audits. For every simple permutation of length k≥4 occurring in a standard H1 substitution-closed class (including infinite simple-label sets), its occurrence count divided by n²(log n)^(2k−2) converges to a nondegenerate positive half-stable law with explicit coefficient. This answers the simple-pattern portion of the 2018 source §1.6 distribution question, not arbitrary nonsimple patterns or H2/H3. The leaf-surgery and logarithmic product-tail proof explicitly controls nested, macroscopic and unbounded-arity marks. Source prior moment asymptotics are credited; no first-moment convergence claimed. Internally audited, priority provisional.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md)

**Formal scope:** [actual deterministic inflation selector (Eq. 2)](Actual-Simple-Inflation-Lean/README.md) and [exact canonical-tree fringe surgery and finite uniform averages (Eqs. 3–4)](Actual-Fringe-Surgery-Lean/README.md) are Lean-checked together in a fresh independent 69-declaration replay. The probabilistic half-stable limit and generating-function asymptotics remain written proofs.
