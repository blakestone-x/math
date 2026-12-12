# Complete shared-edge hexagon partition: exactly two surviving squares

## Result and scope

This covers the **40,631** shared-edge types of the [pinned exactly-two sterile-triangle square-core lane](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). A simple cyclically-four cubic order-18 core of girth four is expanded at two independent centers to sterile triangles; the ordinary-order-22 expanded seed has exactly two surviving squares that share one edge. Exactly six distinct short links are marked, avoiding both triangles and their spokes. This is **count-only**: no expanded graphs were built, no full raw space was scanned, and no matching is searched here. Disjoint types are in a separate count package; there is no unrestricted rank-18 conclusion.

| Stage | Placements |
| --- | ---: |
| Raw cardinality, not scanned | 2,204,800,584 |
| After square gate | 122,014,893 |
| After clean-pentagon gate | 32,094,242 |
| Discharged by old clean hexagon chart | 26,022,801 |
| Discharged by pure clean hexagon after old chart | 1,570,536 |
| Remaining direct obligations, **not attempted** | **4,500,905** |

Post-pentagon cases occur on 36,633 types. Direct obligations occur on 31,193 types; the four local gates already settle every marking on 9,438 entire types. Among post-pentagon-active types, 29,364 types have at least one clean hexagon, with 51,173 incidences. Combined with the independently counted disjoint branch, exactly-two-square totals are 82,696,404 post-pentagon, 60,597,256 old-hex, 4,755,087 pure-hex, and **17,344,061 unsearched direct obligations** on 146,158 types; 46,051 types have no direct obligations. Those combined numbers are not a witness theorem.

## Exactness and the marked shared-edge motif

The pinned [core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) and earlier independent pair quotient give the exact type order. Any expanded square avoids both triangles and is a core square avoiding both centers, since otherwise contraction would shorten it below core girth four. As proved in the four-shard geometry package, two different intersecting squares share exactly one edge: cubic degree forces a common edge at a common vertex, and sharing a second would yield a forbidden five-vertex 3-cut shore. Their six-vertex union is an induced theta of path lengths 1,3,3; any additional internal edge produces a triangle or a third surviving square. Its four spokes have distinct exterior neighbors, since adding a repeated exterior neighbor would give a forbidden at-most-three cut of a seven-vertex shore. Its exterior is connected by the four-spoke bound and minimum cut three. Expansion preserves these properties. Any center can make only one spoke ineligible. Both opposite-spoke exclusions for either square use an internal edge from the other square, which is already deleted by the [square port rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md). Thus all 14 eligible links after deleting the seven theta interior links survive the square gate with no conflict, giving exactly choose(14,6)=3,003 per type.

The checker validates inducedness, all seven interior links, four distinct exterior spokes, connected exterior and exact 2/3/4 eligible-spoke counts on every core row. The [clean-pentagon filter](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) supplies the exact mark conflicts after those square deletions. A clean expanded hexagon avoids the triangles (one used internal edge would give repeated exterior neighbors, two a chord). It is precisely a core induced hexagon avoiding the centers, with connected exterior and any repeated core exterior neighbor split by being one of the selected centers. Thus one can generate every surviving independent six-set and evaluate the [old chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and [pure rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) without constructing literal expansions. The old chart takes priority. No extra marked-theta transfer is assumed.

There are 2,386 / 18,810 / 19,435 types with 2 / 3 / 4 eligible spokes.

| Number of actually marked theta spokes | Old-hex | Pure-hex | Direct obligations |
| ---: | ---: | ---: | ---: |
| 0 | 2,589,585 | 341,982 | 299,851 |
| 1 | 10,030,310 | 674,349 | 1,413,783 |
| 2 | 10,113,692 | 439,902 | 1,878,134 |
| 3 | 3,075,991 | 108,569 | 823,478 |
| 4 | 213,223 | 5,734 | 85,659 |

## Replay and exact future witness budgets

The 64 disjoint intervals are [floor(j*40631/64),floor((j+1)*40631/64)). Four SHA-bound pilot receipts (0,16,32,48) are read, not rerun; the other 60 run sequentially. The driver checks exactly all original source rows including zeros, each interval SHA, absolute block and type caps, independent receipt folds, and complete aggregate equality. No previous artifact is modified. Per block: at most 635 rows, 611 active types, 702,169 projected masks, up to 3,003 per type, 150 MiB address space, 30 CPU seconds and 40 wall seconds. The final count-only replay took 4.112 seconds after compilation. Exact future maxima: 146,562 direct per block (block 50), 539 direct-active types per block (block 38), and 3,003 direct per type. For a distinct future spread pilot on the four earlier intervals, maxima are 575 active expansions, 512,120 projected checks and 73,822 direct obligations, totals 2,242 / 1,849,609 / 256,212 respectively; this package does not perform that work.

Use the hash-bound cores.txt (75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084), exacttwo-count-final.txt (12406375345515f6210c99e456839c01a25f9fd44cebd920e6c8c9c7c90676ca), exacttwo-block-bounds-final.txt (35ad683b34bb36a68f70ad6357353b37cad2192ed20265355b6a2e1cbd7bfa4b) and the four receipt files from the sibling shared-pilot replay.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exacttwo_shared_hex_rest.cpp -o count_o22_t2_squarecore_exacttwo_shared_hex_rest
(ulimit -Sv 153600; python3 run_exacttwo_shared_hex_rest.py cores.txt exacttwo-count-final.txt exacttwo-block-bounds-final.txt frozen-four fresh-empty-dir ./count_o22_t2_squarecore_exacttwo_shared_hex_rest > exacttwo-shared-hex-full-final.txt)
sha256sum exacttwo-shared-hex-full-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exacttwo_shared_hex_rest.cpp | 6679503d87b42c1a6d7be38cada139f2bbe0289086811030911106b4aaf78a7f |
| run_exacttwo_shared_hex_rest.py | 6080fdea28bc5cb5fcd11b16dd03bcd587bb15de2164ab29d3428c73e9a6d4d3 |
| exacttwo-shared-hex-full-final.txt | 7f3637a04a5da2046b934f559acf3e428b53b5d2675b5ee38dae7e60086192fb |
| shared64-0-hex-final.txt | da03ad245eb9c887166a28296bde850f6b4e51b7fd7a0be7fa31c7cdbaf5fd30 |
| shared64-16-hex-final.txt | 9f474aefe915a50385fa0cef9ce923601c77d85450825a94c214b2456a7da165 |
| shared64-32-hex-final.txt | 82eb46aa06169573107fd716fedade1ed5f05b0ef223c12a7beb8ec900de5bc7 |
| shared64-48-hex-final.txt | 63c5b761cf8d3569e570b5b349b9eb09c67793fa9aa7af828d14245b8e574691 |
