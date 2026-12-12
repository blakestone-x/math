# From activation to an invertible witness

Run `python3 -B linked_activation.py` with Python 3.10 or later and the standard library. Keep `witness_codec.py` and `seed_test.py` alongside the script. The file `linked_activation.txt` records a successful run.

This test links five operations on the same adversarial inputs.

1. Form genuine local substitutions from a binary source and check their two directed spectra against the differences of the entire endpoint words. Each record consists of four substitutions satisfying the separation margins. The source has 129,024 letters and each full word used to generate a rule has distinct length-39 substrings.
2. Run the survival and full-negative-edge activation tests on a restricted catalogue. It contains the generated rules, their reversals, a surviving spectator unrelated to the obstruction and a non-surviving decoy. Eliminate on the original gram supports, skipping repeated reductions and tracking provenance. Stop on the first dependence or on a block exceeding the threshold of 17 retained rules.
3. Extract a witness from the actual stopping history. The dependence case retains all blocks contributing to the relation. The oversized-block case selects earlier blocks supplying missing designated windows and adds adjacent blocks if necessary. Compute the actual component count and verify that it attains the corresponding upper bound. Verify in these examples that the selected sequence even replays with full negative-edge generation.
4. Use the sibling codec to serialize the selected bubbles. Pad the description to \(rR-1\) bits and append the nonpivot entries of the seed matrix. The inverse receives only the binary payload, public parameters and packed bits. It reconstructs the witness, recomputes its projection and pivots and restores the seed. Compare every recovered path and seed bit, repeat activation from scratch, and verify bitwise-identical recompression.
5. Remove a necessary supplier to check that generation fails. Independently flip a seed coordinate used by a witness equation to check that survival fails.

## Outcomes

| Stopping event | Activation rounds | Retained rules | Extracted rank | Components | Supplier copies | Nested calls | Max depth |
|---|---:|---:|---:|---:|---:|---:|---:|
| Odd dependence | 2 | 4 | 3 | 9 | 2 | 0 | 1 |
| Large block | 10 | 25 | 19 | 58 | 40 | 14 | 8 |

The dependence consists of three pairwise unions of disjoint pairs of changes. An earlier rule supplies a displaced local window for two of the unions, so the certificate must retain that supplier as well as the two independent terms in the relation. The large-block fixture has two nine-step supplier chains and a five-step third arm. The joining rule touches this third arm at an endpoint, without requiring it as a supplier. The witness discards that arm and the unrelated spectator. Revisiting central sites induces recursive recovery from partly known paths.

## Scope

The test uses vertex adjacency from the main proof and the early stopping criterion. It constructs a matrix deliberately annihilating specified rule vectors and derives the actual witness by activation. It tests a restricted catalogue and omits the separate irregular-record test. It does not establish that these particular seeds would reach this stage of a full encoder.

For feasible memory the test uses the first four Vandermonde powers over the binary field of degree 128, with binary gram indices. The field polynomial is checked for irreducibility. The test checks independence of the projected witness equations directly. A matrix with these 512 active columns can be extended by zero columns to the larger projection. The transcript counts only the active matrix bits. Both fixtures compress 22,832,640 bits to 22,832,639 bits. The short-field widths follow the manuscript, while the sibling codec uses its own instruction framing and the test adds a description length field. This is a finite integration check of the rejection and inverse mechanisms. It does not simulate a full codeword at the displayed nominal length, verify the universal Vandermonde bound, or measure the complexity of the proposed asymptotic code.
