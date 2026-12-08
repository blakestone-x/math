# A=37, positive-near (59,97): immutable complement distribution

**Scope.** This is a candidate-free, arithmetic-only complete partition of the remainder of the already proved positive-near finite cover for (59,97) at v2=36. It is not, by itself, an exclusion. The prefix family u=59, e=1..14 has its own pilot/exact proofs and contributes exactly 529 affine columns and 10,843 slots, not a single owner in this complement. All other first-prime choices or prime counts are outside this scope.

The pinned preceding arithmetic preflight, source SHA 41c873f96bf7a5464a08ae51125d1331075ba71bb1b7d557a9c6b648df4fb272, proves a disjoint orientation split: u=59, 1≤e≤510, v=97, f≥1; or u=97, 1≤e≤422, v=59, f≥511. It accounts for 347,336 exact columns / 93,473,680 retained affine-bit slots. The existing grouped proof gives exact last-base recovery, maximal owner intervals, proper-divisor and modular rejection, exact valuation and dual signed residuals. These mathematical bounds are not changed here.

## Independent exact catalog and maximum-value checks

The catalog generator replays the pinned preflight manifest and hashes, including the canonical order of all original rows and columns. It directly omits u=59, e≤14 from emitted owner data and asserts absence and exact counts. The previous e≤14 prefix arithmetic is replayed only for comparison against the parent preflight digests, with no terminal calculation. Each emitted C row carries (u,e,v,f,Dlo,Dhi,Rbits,powerBits,Zbits,R). Here powerBits=Rbits·(Dhi−1), Zbits=max(bit_length(P),Rbits+bit_length(Q)), and bound R is exactly 1+floor(H v/(W(v−1)−Hv)) for negative prefix gap (0 when the negative-prefix bound does not apply). The following P row authenticates the original preflight row and the original unextended C-owner stream for that prefix, even for an empty prefix. The F footer records the exact prior frozen preflight row and column hashes and totals. The checker never computes ceil(N/g) or tests divisibility by any prospective last base.

An independent Python packer checks each C row and reconstructs the fixed local integers, sign/range bound, both signed affine endpoint inequalities, exact binary-log endpoint comparisons, bit clipping, all guard maxima, and the original owner hash for each prefix. It validates every P row's counts and maximum quantities against its preceding owners. This independently verifies the resource envelope per selector without computing a last base. The u=59/e≤14 omission is enforced in both the exact prefix order and every owner row.

Greedy selectors are maximal consecutive runs of entire C rows, cutting before a new orientation or any future row violating 150,000 slots, 2,200 columns or 160,000 bytes. The finite catalogs are strictly ordered by (u,e,f) within fixed orientation, so no row is split or repeated; the first and last owner and half-open dense ordinal range are explicit. The 918 remaining prefix hashes record 803 nonempty prefixes and 115 arithmetic-only empty prefixes. Selector rows concatenate to a single immutable JSON-lines manifest and authenticate both their exact packet bytes and historical owner bytes. A SHA-256 Merkle tree commits to the complete ordered manifest. A worker validates a packet's row and Merkle proof, packet byte cap and SHA, and recomputes actual fixed powers and verifies every per-packet maximum before it can recover a last base. Exact exponent materialization is always <20,000.

| Item | Result |
|:---|---:|
| Selectors | 625 |
| Exact original owner columns | 346,807 |
| Prospective slots | 93,462,837 |
| Maximum slots / columns / packet bytes | 150,000 / 2,200 / 79,140 |
| Maximum f / d / last-base bit length / last-power bits | 1,479 / 517 / 41 / 11,517 |
| Maximum Z bit cap / fixed local-power bits (u,v) | 11,558 / (3,001, 9,762) |
| Greatest actual fixed arithmetic exponent | 1,480 |

The mathematically smallest selector is #625, owner interval [346563,346807), 244 whole columns and 68,249 slots. Its first/last owners are (97,401,59,520) and (97,422,59,511). Its packet has 9,041 bytes, last-base/power bits 38/8,100, maximum |Z| bits 5,857, and maximum fixed actual exponent 533. The smallest of the u=59 orientation is #1, 2,200 columns and 84,317 slots, and the maximum endpoint ranges are not inferred from these two examples.

## Reproduce frozen compact data

Create the catalog once; reuse it for the independent verifier and all later authorized packet retrieval:
    timeout -k 1 45 node --max-old-space-size=32 --max-semi-space-size=4 catalog.js catalog > catalog.csv
    timeout -k 1 45 python3 packer.py summary < catalog.csv
    timeout -k 1 45 python3 packer.py manifest < catalog.csv > selectors.ndjson
    timeout -k 1 45 python3 packer.py prefixes < catalog.csv > prefixes.ndjson

It is also valid to pipe the bounded catalog and packer directly. The final optimized full arithmetic-only pipeline ran in 39.466s / 85,004 KiB for Node and 39.783s / 16,512 KiB for the independently checking Python reader; the noncached preserved run gave the identical hash results. Keep the 32 MiB old / 4 MiB semi-heap flags: a prior larger-heap attempt aborted safely on RSS. No per-selector terminal runtime is inferred from catalog verification.

- Catalog source SHA: eca306dc5a9395d1e1154fe4b1d9605c8443c557855aedf0ef89b5392202ea49.
- Packer source SHA: 455cfa89623c7c50e94011d8bfb6c9be4e1b55e31ccf82adc62afd8de7e6f873.
- Catalog emitted bytes SHA: 0625c34a5f3bcc8744dfbabccdfd97ff71f488cb137f27fe26c3d55685b1756d.
- Ordered original complete complement owner SHA: e48817f4acdc07b3eb77e236286d263d0a7c010c7f992ff2b94f0fbc8ddb7e91.
- Exact selector manifest SHA: 6455a768cfdd916c6f27dc7edd0bc9cd930294e58a6b5ef53a358a22bb2f19cf.
- Prefix hash manifest SHA: 4b7fe0a34bac087067f2066a11a544b4ac46c207f944df151f5d2f8d6fab5a66.
- Exact ordered selector Merkle root: 5652901040a513d8ac07c69bd8b03a13359a92b705897c175c462d3f32152ed6.
- Merkle leaf is SHA-256("leaf" + NUL + canonical selector JSON line); node is SHA-256("node" + NUL + raw 32-byte left + raw 32-byte right). Duplicate the last leaf of any odd-width intermediate level.
- Worker source SHA: a654791b44fed757c790b752223f38df8acaa2c051003b522cc17dcf0f76b7fe.
- Resumable sequential runner source SHA: 57458f8538a27269fab88d443ebe43996df46327653a4674e3e2090fac26f423.

The runner first authenticates the full local catalog, whole manifest and worker bytes, builds the authenticated packet for each explicitly selected index, and executes at most one process at a time, each with 45s / 64 MiB old heap / 150 MiB RSS. Default "model" performs candidate-free bounds verification only. For a separately authorized exact range, explicit matching "--mode exact --exact-scope q97:L-H" is required. The runner saves successful raw stdout atomically before canonicalization, never repeats a present valid raw result on resumption, records stderr separately on failure, and stops the sequence on guard, inconsistent residual or unresolved equality. It also independently verifies any residual in the successful raw file using explicit local divisor sums before preserving its canonical digest. Merely generating or reading the catalog, manifest, packet or model does not grant authority to run terminal selectors.

The checked terminal subset of this complement is documented in [the three pilot proofs](pilots.md). No complement-wide exclusion is asserted here.
