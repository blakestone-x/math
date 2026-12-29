# Independent verification — 29 December 2026

**Referee 1:** Independently derived odd path port matching/PM face maps, parity adjustment for PM cubic completion, three-connectivity through surviving face rings and alternating subdivision pairs, host-size calculation and toric transfer. Exact local tests: 16,382 external masks, 91 valid, 1,456 affine indicators. PASS.

**Referee 2:** Independently reconstructed the ring completion with an edge-cut proof of three-vertex-connectivity and even-ring parity correction, including bridge/leaf and disconnected cases, arbitrary orientable rotation, and exact transfer of toric fibers. PASS analytically.

**Author diagnostics:** Exhaustive 1,099 small matching hosts and 814 no-isolate perfect-matching cases; original ring diagnostics covered 665 connected subcubic rotations, 414 planar, 57,764 cubic host vertices, 2,957,571 deletion-of-up-to-two connectivity checks. A further PM parity suite recorded 89 even-order rotations, 13 parity corrections, 868,429 deletion checks; even-order does not assert a PM for every instance. The bundled checker gives a reproducible seeded replay; counts may differ from those initial unseeded tests.

**Root:** Seven-page manuscript compiled and visually inspected. Earlier source obstruction, classical degree reduction, exact odd-subdivision matching-face result of Mori et al., and dual parity techniques are credited. Not a new planar PM obstruction or principal cubic claim; internal independent verification only.
**Root seeded replay:** 1,099 matching graphs, 814 PM graphs, 1,031 degree-two pair checks and 983 fibers. Six-subdivision suite: 665 rotations, 428 planar, 57,524 vertices, 1,221 rings, 2,928,891 deletion tests. Even-order PM parity suite: 89 rotations, 47 planar, 11,168 vertices, 160 rings, 13 parity adjustments, 868,429 deletion tests. All passed.
