# Reproduction

Run Python 3 and Node.js (no third-party packages):
```sh
python lower-witness.py
python triangulations.py
node triangulated-caps.js
node low-edge-caps.js
python nonsimplicial-enumerator.py
node nonsimplicial-caps.js
```
Expected: 56 exact triples, 12 strict facets, lower bound >8.12223. 14 triangulation types and 159 legal flips. Ten strict graph cap comparisons; all upper numerators printed are less than 8122230000000000000. Low-edge cap bounds E=12,13,14: 8000055917576073648, 8045776578056176616, 8091424086429578088. Nonsimplicial candidate subsets 2961, invalid 1840, excluded by another triangulation 1027, surviving labeled subsets 94, distinct graph skeletons 10. Three actual graph caps: 8111615741318396350, 8111612608259202468, 8111609767699141358. This leaves seven actual nonsimplicial graphs and three strict triangulated graphs.

The root independently replayed all six programs and checked the geometry and balanced-degree perspective argument. A cold reviewer independently enumerated all 14 triangulation representatives, deleted 1–3 edges, retained 3-connected graphs, and used Whitney embedding uniqueness to reject any skeleton admitting another excluded triangulation: 13,818 subsets, 2707 3-connected labeled skeletons, 188 distinct, with exactly the same 10 skeletons before the final three caps. Final audit receipts should be attached by the publishing coordinator and reviewed at the exact published revision. No external review, no full optimality claim, and no novelty claim for the numerical point configuration.

Final integrating reviewer compiled TeX twice and inspected every rendered page. Root separately replayed all six exact programs and an independent 3-vertex-connected deletion enumeration. The latter examines all 13,818 deletion subsets from all 14 triangulations, 2,707 3-connected candidates, 188 distinct skeletons, retaining identical ten pre-final skeletons by Whitney embedding uniqueness; three further actual-edge caps leave seven nonsimplicial and three strict types. Run `python triangulations.py > triangulation-output.txt` then `python independent-deletion.py triangulation-output.txt triangulated-caps.js nonsimplicial-caps.js`. All exact outputs and SHA-256 are included in replay.log. High-area origin-boundary types with uniform gaps excluded by continuity; no strict-interior claim for arbitrary nonsimplicial maximizers. No proof-assistant or external referee acceptance is asserted.
