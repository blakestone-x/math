# Quartic decreases in maximum crossing number under matching insertion

**Status:** independent internal mathematical audits passed; external review and priority assessment remain provisional.

[Read the nine-page manuscript](paper.pdf) · [LaTeX source](paper.tex) · [Verification record](VERIFICATION.md) · [SHA-256 manifest](SHA256SUMS)

## Results

For every sufficiently large order n:

- Adding a **matching** to a finite simple graph can decrease its maximum crossing number by **Ω(n⁴)**, the largest possible asymptotic order.
- Adding a single edge can decrease it by **Ω(n³)**.
- More generally, any fixed strict weighted one-edge gap with positive old weights and a zero-weight new edge can be converted into an unweighted blow-up gap of order k⁴ using only a bounded number of matching bundles.

The proof uses a new sparse relative-discrepancy transfer: a fixed number of random perfect matchings, the Fox–Pach–Suk homogeneous regularity theorem for pseudosegments, and a sparse-first conditional replacement argument. It is an asymptotic existence proof, not a computational enumeration or an explicit efficient graph generator.

## Relation to prior work

Alex Newcombe's [December 29, 2026 preprint](https://arxiv.org/abs/2612.41548v2) already disproves ordinary subgraph monotonicity and proves a single-edge loss of Ω(n^(2+1/50)). We credit its weighted obstruction, dense clone drawing, and conditional comparison. The new work improves the single-edge power and shows that inserting just one matching can cause a quartic loss.

The induced-subgraph question remains open here. The cubic single-edge loss is conditionally sharp if induced monotonicity holds; no unconditional cubic upper bound is claimed.

**New structural dichotomy:** if induced monotonicity fails at all, then for every sufficiently large n deleting a single universal vertex can increase maximum crossing number by Ω(n⁴), the largest possible order. Thus it suffices to establish even an o(n⁴) upper bound on the loss from adding a universal vertex. The weighted and unweighted induced conjectures are equivalent. These are conditional statements, not a disproof or proof of induced monotonicity.

