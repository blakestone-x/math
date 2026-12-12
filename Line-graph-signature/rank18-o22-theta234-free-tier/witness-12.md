# Rank 18: twelve exact witness seeds from the theta(2,3,4)-free tier

**Finite theorem.** On the first twelve representatives \([0,12)\) of the frozen theta(2,3,4)-free, disjoint-pentagon exact-girth-five tier, every six-link decoration admits an eight-edge matching whose endpoints induce a forest. This covers exactly these twelve ordinary-order-22 seeds, not the rest of the 512-row frozen list and not unrestricted rank 18.

## Input checks independent of the incremental prune

The original tight-capped census source was compiled in a fresh directory, rerun with its unchanged budgets and 512-seed cap, and its full output compared byte-for-byte to the frozen dump. The replay runner repeats that comparison. The census rebuild is an input check only; it does not generate a longer list or extend matching coverage.

The preflight rechecks the twelve graphs for the exact degree and girth, for the prior cut hypotheses, and for vertex-disjoint pentagons and the absence of \(\Theta(2,3,3)\). To independently check absence of \(\Theta(2,3,4)\), it enumerates actual two-, three-, and four-edge paths between each possible pair of branch vertices, and checks whether they have pairwise disjoint interior masks. This neither uses the census's incremental cycle pools nor replaces the motif criterion by comparing pentagon/hexagon intersections.

The marking search only uses the already proved pentagon and clean six-port hexagon conditions. A counted hexagon has distinct exterior neighbors and is induced, and its exterior is connected by the prior nontrivial-cut exclusion: two exterior components would need three of its six spokes each. The preflight counts actual qualifying hexagons on every input graph; it does not require there to be any. It independently confirms the post-pentagon count from each original seed row, then enumerates all such marks and records the exact post-hexagon residual count before matching begins.

## Exact preflight and witness counts

| Seed | Clean hexagons | After pentagons | After clean hexagons |
| ---: | ---: | ---: | ---: |
| 0 | 13 | 315,487 | 7,734 |
| 1 | 15 | 315,487 | 6,121 |
| 2 | 15 | 642,390 | 11,154 |
| 3 | 15 | 642,390 | 11,284 |
| 4 | 11 | 315,487 | 9,796 |
| 5 | 13 | 642,390 | 13,830 |
| 6 | 13 | 642,390 | 13,715 |
| 7 | 12 | 321,607 | 8,858 |
| 8 | 10 | 321,607 | 11,321 |
| 9 | 14 | 642,390 | 12,911 |
| 10 | 11 | 315,487 | 10,116 |
| 11 | 13 | 642,390 | 14,706 |
| Total | 155 | 5,759,502 | 131,546 |

The unchanged deterministic matcher validates the per-seed counts again and audits every one of the 131,546 post-filter decorations. For each it reconstructs the actual subdivided graph independently of the search, checks membership of eight real edges and their sixteen distinct endpoints, and checks induced forestness by counting components and edges. Greedy search proposed witnesses in 131,719 trials and 3,076,621 edge visits. No exact fallback search was invoked. Thus all \(12\binom{33}{6}=13{,}290{,}816\) decorations in the fixed chunk are covered: 7,531,314 by the pentagon transfer, 5,627,956 more by the clean-hexagon transfer, and the remaining 131,546 by direct matching audits.

## Digest-bound replay and limits

Each child process has a 20-second CPU limit, a 25-second wall limit, and a 100,000 KiB address-space limit. The census retains its earlier tight node, proposal, key, and representative caps. The preflight has a 7,000,000 exact post-pentagon-mark budget and a 20-second internal deadline. The witness checker retains the original 2,000,000 fallback-node cap. No limit was reached.

Frozen census source SHA-256: `8432539e5121fedbc81c98416afbc019dbf4db049eaba714c0acdaea86c027aa`. Frozen dump SHA-256: `fbcec5b6b0892a4c686d7e15c22f1e6ea47430195d0829d94bc3ce4930a19fe2`. The preflight rows must hash to `f1f395b8686df6fc95ffcf53a29fa0ca11fa208f13c12d9bdd043272cdf45df2`. The unchanged witness verifier has source SHA-256 `a1fb17fd8dc5f6ce2e01e16e3f0358b14897c297f8caeabb165341a1ca43f867`. The runner binds the frozen clean-hexagon rule file as well, verifies the actual regenerated dump and measured input, and asserts the two exact live witness-output lines. It invokes the matching checker only on \([0,12)\).

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census_theta234_free_tier.cpp -o census_theta234_free_tier
g++ -O3 -std=c++20 -Wall -Wextra -pedantic preflight_theta234_free_12.cpp -o preflight_theta234_free_12
g++ -O3 -std=c++20 -Wall -Wextra -pedantic ../rank18-o22-theta-free-tiers/verify_theta_g5_witness_chunk.cpp -o verify_theta_g5_witness_chunk
g++ -O3 -std=c++20 -Wall -Wextra -pedantic ../rank18-o22-six-port-hexagons/verify_hex_six_ports.cpp -o verify_hex_six_ports
./verify_hex_six_ports > hexagon-local-rules.txt
(ulimit -v 100000; timeout 25 ./census_theta234_free_tier --dump > theta234-free-tier-final.txt)
python3 replay_theta234_free_witness_12.py ./census_theta234_free_tier \
  ./preflight_theta234_free_12 ./verify_theta_g5_witness_chunk \
  hexagon-local-rules.txt theta234-free-tier-final.txt
```

The matching witnesses are reproducible through this direct audit replay; an archive of all individual candidates is not required for the stated result.
