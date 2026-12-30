# Verification

Two independent analytic audits checked the final weighted theorem, including the stronger overlap-only pair condition, and the source-specific ordinary sampling consequence. The center scale converse was also independently reconstructed. The audits tested uniqueness of short paths, rooted-ball tree formation, pair intersection path length bound, all higher intersections, anchor necessity/sufficiency and tree Helly, finite closed subcomplex covers, strict endpoint counterexamples, and exact λ-center scale. Source positive results and earlier Virk tree-hull proof are explicitly credited; no formal proof-assistant certification or external expert acceptance is asserted.

## Exact diagnostic

Run with Python 3 (standard library only):

```sh
python3 checker.py
```

Actual output:

```
{'cases': 5457, 'checks': 658431, 'cliques': 155506, 'triples': 374590, 'large_radius_cases': 128, 'uniform_attempts': 2400}
```

The diagnostic constructs 600 connected positively weighted graph fixtures (orders 3–8, including weighted cycles), subdivides integer-length edges, computes girth and distances by BFS, and tests every nonempty subfamily of finite sampled center sets in valid radius configurations. It compares nerve membership from exact geometric intersection against both all-triangle and anchor-only tests, and checks that every nonempty actual intersection is a tree. The edge inclusion test handles the case of two ball-boundary endpoints enclosing an excluded edge interior: an actual unit edge is retained only when the smaller endpoint distance is strictly below the integer radius for every participating ball. The 128 large-radius cases use at least one radius ≥s/4 while meeting the overlap-dependent conditions. The reported 2,400 uniform attempts count configurations generated before the acceptance filter, not extra accepted tests.

Checker SHA-256: `5f50716b9b0a5dfdcbcd8959de9909de8798b3b02118839ba949fb1e70e47306`.

The manuscript was compiled twice with pdflatex (four pages, no final overfull boxes or warnings) and visually inspected. The theorem is analytic; computational diagnostics do not establish the general result.

## Attribution and limitations

Komendarczyk's 2026 Theorem 9.1 supplies the prior sufficient intrinsic-sample constants and Example 2.3 the positive half-center scale. The older Virk 2019 Proposition 4.11(4) already establishes the small-diameter tree hull, and Theorem 4.13 the sharp full-ambient closed-Rips scale; the ordinary identity and sampling corollary use that known geometry. The exact weighted anchored triangle criterion was checked against the recent and older literature, with no exact equivalent located within the inspected scope. This is not worldwide priority certification. The work involves known ambient intrinsic metrics and geodesic paths, not arbitrary noisy sample distances.

Independent root replay of the exact unchanged checker (SHA above) reproduced all six counts; root compiled the identical TeX twice and visually inspected all four pages, with no overfull or undefined-reference warnings.
