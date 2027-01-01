# Characteristic-free border determinantal complexity

This extends the characteristic-zero principal theorems of [Lempers, arXiv:2612.39306v2](https://arxiv.org/abs/2612.39306v2) to arbitrary characteristic, including two and three.

- Universal sums of $r$ disjoint products of degree $d$: exact ordinary and geometric border size $r(d-1)+1$ for $r\ge3$, size $d$ for $r=1,2$, and a sharp border Chow-rank maximum.
- Every weighted $3\times3$ matching cubic
  $G=Aaei+Bbfg+Ccdh+Dceg+Ebdi+Fafh$:
  exact size 1 for the zero form, 3 for nonzero $G$ with $ABC+DEF=0$, and 7 otherwise. In particular the three-by-three permanent has border size seven in every characteristic other than two, and three in characteristic two.
- The exact grouped-gate and depth-four formulas, and all total-cost squarefree-monomial support-packing certificates of our [previous characteristic-zero work](https://github.com/blakestone-x/math/tree/afe0d06b0a27390ef4a89e1b0ecfdf8a8aeb47c8/Complexity-Theory/Kelvin-Lempers-Grouped-Gated-Products-Cyclic-Cores-Squarefree-Factor-Transfer-Support-Packing-20270101), also transfer.

The central new step is retaining the **full rational translation and residue-volume identities** through both the Laurent specialization and the diagonal torus degeneration. A saturated exponent lattice keeps its rank in every field. Exact scaling of leaf coordinates recovers integer pivot counts rather than congruences; exact translated volume replaces the differential obstruction and Taylor propagation in the matching-cubic proof. All remaining characteristic-sensitive branches are checked.

Lempers's characteristic-zero theorems and source case divisions are credited, as are Xu's ordinary all-field disjoint-product theorem and Alper–Bogart–Velasco's ordinary order-three permanent result. The large-order asymptotic odd-characteristic literature is distinct. No first characteristic-zero proof, larger-order exact permanent bound, Lean compilation, external peer review or complexity-class separation is claimed.

[Manuscript](paper.tex) · [Verification](VERIFICATION.md)

