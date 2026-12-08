# Rank 18: matching proof for the first twelve disjoint-pentagon seeds

**Finite theorem.** For the twelve seed representatives at indices \([0,12)\) of the frozen disjoint-pentagon girth-five tier, any six of the 33 seed edges may be subdivided once, and the resulting graph has an eight-edge matching whose endpoints induce a forest. The theorem concerns these twelve new seed representatives, not the other 500 rows or the entire restricted family. None of the twelve appears in the old 8,192-seed dump, whose rows all have intersecting pentagons.

## Measured residual sizes before matching

The preflight uses only the earlier pentagon and clean-hexagon local transfers. It checks identity of the frozen source via the runner, rechecks simplicity, cubic degree, exact girth five, absence of the earlier theta, and the prior cut hypotheses, then independently enumerates the seed's pentagons and checks they are vertex-disjoint. It finds every eligible clean hexagon rather than assuming a hexagon exists. It compares exhaustive six-mark mask enumeration after the pentagon filters against the independent branch-and-binomial count and the original seed row. For each such mask the preflight tests the frozen 171-rule clean-hexagon table. That method allows any subset of a hexagon's actual marked exterior spokes to be modeled, but uses its exact interior mark mask. The per-seed counts are bound through the exact preflight output file.

| Seed | Clean hexagons | After pentagons | After clean hexagons |
| ---: | ---: | ---: | ---: |
| 0 | 15 | 642,390 | 10,314 |
| 1 | 9 | 122,640 | 7,351 |
| 2 | 10 | 122,727 | 6,323 |
| 3 | 12 | 315,487 | 9,157 |
| 4 | 11 | 315,487 | 10,654 |
| 5 | 11 | 315,487 | 10,679 |
| 6 | 11 | 321,607 | 10,909 |
| 7 | 9 | 118,878 | 7,434 |
| 8 | 9 | 122,727 | 7,447 |
| 9 | 8 | 122,640 | 8,569 |
| 10 | 9 | 118,878 | 7,435 |
| 11 | 14 | 642,390 | 11,823 |
| Total | 128 | 3,281,338 | 108,095 |

Thus the twelve seeds actually do each have clean hexagons. This describes the fixed sample only.

## Exact direct coverage and bounds

The unchanged witness checker then independently repeats the per-seed counts and exhausts those same 108,095 residual decorations. For each one it constructs an eight-edge witness and independently reconstructs the actual marked graph to check edge membership, the sixteen distinct endpoints, and forestness by flood-fill and exact edge count. The greedy orders only propose witnesses; the direct verifier audits every one. It used 108,350 greedy trials and 2,457,956 edge visits, with zero fallback. The local transfers cover the 10,009,478 marks removed by pentagon conflicts and the 3,173,243 more removed by clean hexagons. Altogether this covers \(12\binom{33}{6}=13{,}290{,}816\) decorations on this exact chunk.

The preflight caps 4,000,000 post-pentagon mark masks and has a 20-second internal deadline. The unchanged verifier retains its 2,000,000-node exact-fallback cap and original total-mark budget. The outer runner constrains each of the two processes to 20 CPU seconds, 25 wall seconds and 100,000 KiB (102,400,000 bytes) address space. No limit was reached. The entire successful replay used about 0.35 CPU seconds.

## Replay

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic preflight_disjoint_pentagon_12.cpp -o preflight_disjoint_pentagon_12
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_theta_g5_witness_chunk.cpp -o verify_theta_g5_witness_chunk
python3 replay_disjoint_pentagon_witness_12.py ./preflight_disjoint_pentagon_12 \
  ./verify_theta_g5_witness_chunk hexagon-local-rules.txt disjoint-pentagon-tier-final.txt
```

Generate the exact draft dump and frozen rule table from the checked-in sources before the above commands:

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census_disjoint_pentagon_tier.cpp -o census_disjoint_pentagon_tier
(ulimit -v 100000; timeout 25 ./census_disjoint_pentagon_tier --dump > disjoint-pentagon-tier-final.txt)
g++ -O3 -std=c++20 -Wall -Wextra -pedantic ../rank18-o22-six-port-hexagons/verify_hex_six_ports.cpp -o verify_hex_six_ports
./verify_hex_six_ports > hexagon-local-rules.txt
cp ../rank18-o22-theta-free-tiers/verify_theta_g5_witness_chunk.cpp .
```

The runner binds both generated inputs and the precise twelve measured rows, then verifies both live outputs. It performs no census and has no option for a larger witness interval.
