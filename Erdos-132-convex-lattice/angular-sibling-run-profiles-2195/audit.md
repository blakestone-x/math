# Independent internal mathematical review: angular profiles (2195)

**PASS** for the four-file freeze, alphabetic concatenation SHA-256 c9d701bbabd307e94a0d13e86294a1cdb7d1058b95e92883128c712ea3743fe1.

* realization.md d5a7ae4b304b2e880c7201699fc3799d2074849c1ebe0bd3cdbf3f4a9176a11a
* replay.txt 35fa2d7558c4107fd29f660ebb601f36c8eddcfb783bfa1bf5cca2f5e1690aad
* theorem.md 77b49ceaaae1a38ad51f5cf63d2fd59ea2dfbc52a3c8df474a04f7a2ae38807a
* verify.py 59ac85d0d4a1c5faa51ab19c1fff39b8a5eb644d19ea41753e37a760e5ab1fed

I checked the cited 2150 and 2159 hypotheses and identities. The support-containment test works for x<q under (3), with no extension to arbitrary x: q<.204 and δ/x>√3−x>D. The projection and unit cap exclusions thus still apply. The inactive path count uses the open threshold at 2λ, not a closed test. The tilt follows by squaring positive sides, with one shared witness possible just at the half-step. A common real lift is legitimate since the witness interval including the two endpoint tilts stays shorter than a half-turn.

I reconstructed all six ordered regimes. In row 2 a two-index outward step would need a bridge strictly inside the middle forbidden interval. The alternating extremizer with even record count needs both endpoint gaps of size one; adjacent tight intervals therefore cannot coexist, yielding the correction at multiples of four. At the quarter-step the two-index inward pair has gap exactly T, which accounts for the separate row. In row 5 successive one-gaps force a compensating gap at least three, including across different paths. At the shared endpoint a path cannot link two allowed half-integers within the run. Nondecreasing run and path indices count each join once; the group subtraction then gives (6) exactly, including empty selections, g=1 and m<σ.

I checked the recipes including incomplete final blocks, the one/two unmarked-leaf extensions, merges between runs, and simultaneous choices at adjacent core vertices. Every added midpoint is legal; each bridge deletes precisely one path, and its two gaps l are strictly above the forbidden radius after accounting for the offsets. Distinct unoriented core lines have separation at least γ, the ideal-insertion squared-distance margin exceeds .22γ² below one, and displacements of .002γ² per endpoint leave the asserted .08γ² distance margin. The sole core-pair adjustment for m<σ has γ<η<2γ and leaves all remaining nonconsecutive comparisons separated. The three closed-threshold examples exceed even the old coefficient (including the seven edges on five singles), and the tilt parametrization attains z=1/4 at arbitrarily small scale. No total-size or multiplicity constraint is inferred.

Isolated Python replay matched byte-for-byte: 6,936 exact lattice maxima, 19,176 layouts and 408 closed failures. These supplement, not replace, the analytic argument. This is a nonauthor internal review, not external peer review.
