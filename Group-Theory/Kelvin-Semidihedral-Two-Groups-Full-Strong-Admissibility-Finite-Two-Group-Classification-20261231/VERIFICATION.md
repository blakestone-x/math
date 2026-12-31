# Independent verification

**Status: two independent full analytical PASS reviews of the semidihedral theorem and its combination with the existing finite 2-group results.**

Each reconstructed:
1. Exact semidihedral group/inverse laws and both parity-complementary product lists, including the necessary pairing of reflection p,p+m labels on equal x parity.
2. Full low fibers from explicit arithmetic progression pairs and the four exact reflection-label trades; checked m=16 boundary and all index ranges.
3. Consistency of the rotation high-bit equations via X+RR forest and the parity incidence characterization for reflected high-bit toggles.
4. Exact X+P graph components (one even-x cycle of size m and two odd-x cycles of sizes 3m/4 and m/4), their four trade rewirings, and the explicit SS bridge connecting the two odd-x components.
5. The raw arithmetic carry syndrome: lane-1 shift contributes 3m to each x-parity sum; the total required toggle parity in each x class is even. The SS bridge corrects both odd-component syndromes together.
6. Actual swap sequencing: fix original output-label identities after the low trades, execute selected disjoint X swaps first and then disjoint P swaps at the current label positions. X moves each output identity and toggles high; P toggles at the current row. No ambiguity from product-label identity movement after the final stage.
7. Exact SD32 witness, old SD16 case, and combination with the separately established canonical C2, modular and D/Q scopes and ACG's c≥3 and abelian results.

## Runnable independent diagnostics
- `checker-author.js`: graph traversal and incidence forest; 14 groups, 524256 inputs, 1572768 direct output comparisons.
- `checker-independent-incidence.js`: independently built from formulas before inspection of author code, exact graph acyclicity and component sizes, direct multiplication/inversion; same 14 groups and counts.
- `checker-independent-unionfind.js`: independent parity union-find and explicit SS bridge, alternating cycle prefix parity instead of author forest; same 14 groups and counts.
All three actual executions passed. These are independent implementations of overlapping instances, not 42 distinct group orders. Finite diagnostics supplement the general proof.

## Scope and prior
Akhtar–Charboneau–Gagola DM348(2025)114568, Theorems 2.1, 2.4–2.7, 3.4 and p15/16 remark: classical C1 taxonomy, cyclic and D8/Q8 negative cases, abelian and order16 positive cases, and all c≥3, with C1 residual. Evans JCMCC98(2016) Theorems9–12 is credited for exact D/Q negative and restricted positive families. Pogorelov–Pudovkina DM1691 (English DOI10.1515/dma-2024-0002) classifies separate complete transformations and orthomorphisms within a prescribed contiguous-half-interval class; the construction here uses non-contiguous parity pairs and label trades. Existing independent results on cyclic-index-four groups, modular groups and D/Q are explicitly cited in the full classification corollary. No arbitrary nilpotent or finite-group iff claim.

Recent 90-day and older exact/equivalent-term literature searches and canonical repository inspection found no earlier duplicate of the unrestricted semidihedral family theorem or final combined 2-group classification. This is bounded priority due diligence, not an assertion of external priority. No formal theorem-prover or external certification.
