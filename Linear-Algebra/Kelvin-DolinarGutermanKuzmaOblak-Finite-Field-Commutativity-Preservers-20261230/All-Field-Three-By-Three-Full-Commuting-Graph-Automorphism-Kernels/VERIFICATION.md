# Verification

- Independent mathematical reviews by two nonauthor agents (root and pure) passed the arbitrary-field geometry, full group kernel, and exact finite-field multiplicities. The final manuscript restricts novelty to the full dimension-three kernel and graph automorphism group after direct comparison to the earlier canonical manuscript; threshold and induced group are prior.
- Run `python3 check.py`. The script uses exact finite-field arithmetic (including the polynomial field F4), independent Gaussian ranks of commutator maps, matrix multiplications, and exhaustive core intersection counts. No numerical solver or approximate arithmetic.
- The run checks all 25,380 projective matrices over F2, F3, F4, with 233,133 pair commutator checks and 112,392 restored-neighborhood intersection comparisons; all attachment types and individual multiplicities match. This is not exhaustive enumeration of graph automorphisms. Mathematical proof is independent of the diagnostics.
- Checker SHA256: `e0a980eb347af24e9f008b5da84e4c31a7e9421c26e003214646354b17b6cc07`.
- Output SHA256: `697fe5469e50b6ba59ca902e303b92f525a058e89b977af454631f76294fa1f0`.
- Direct primary references: Dolinar–Guterman–Kuzma–Oblak 2014 (correct volume 84, DOI 10.5486/PMD.2013.5775); Boroja–Kokol Bukovšek–Stopar arXiv:2602.07467v1 §§5–7; Zhilina–Pavlinov arXiv:2612.04576v1; Dorbidi–Manaviyat 2024 on finite-field graph-to-ring determination. Explicit earlier own manuscript at canonical f98e37e8e9ab5e9466f1c8b8f2fe7546b18f232b provides all-dimensional scope of induced-group theorem but explicitly leaves kernel open.
- Bounded older and 90-day source searches plus WRS public full-text posting intersections across 14,457 document versions, including direct author names, exact source IDs and centralizer/graph automorphism terminology, found no matching full kernel. Not an exhaustive priority certificate. External review pending.


Root checker replay byte-identical. Pure nonauthor final fidelity PASS on exact 21,914B source; full kernel only, prior all-field n≥3 threshold explicitly credited. Independent pure exact alternative checker checked 25,380 quotient vertices, 141/1301/6091 cubic algebras, same counts.
Two compile passes completed, all pages rendered and visually inspected. Final TeX SHA256 8d27b6bc6c7be17de3d60550100fc09245041ef889e6999854cf4d3eb756fecf; PDF SHA256 15b69e7b6065179971fad562824a76d3e375608f647aa836a42374a63c8d7c70.
