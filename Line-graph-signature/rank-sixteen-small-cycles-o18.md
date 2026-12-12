## Ordinary order 18: exact bounded generators

Run the memory-bounded companion `verify_small_cycles_o18.cpp` at ordinary order 18, with six marks. The square mode uses the same triangle-free generator as order 16. For the triangle mode it is unnecessary to generate all connected cubic graphs or keep their relabelings in memory. Instead, fix a triangle at labels \(0,1,2\), put root 0's remaining neighbor at label 3, and start row completion at label 1, with edge \(12\) already present. In each row, proposing \(uv\) creates one triangle for each common neighbor of \(u,v\) in the current partial graph. If there are two or more common neighbors, or one with a vertex already belonging to an earlier triangle, reject this edge. Maintain the bitset of vertices on earlier triangles as part of recursive state. Each final residual seed with a triangle admits a breadth-first order starting this way, and none of its edges can violate the overlap test, so the generator is complete for that class.

The exact isomorphism cache now inserts only admissible breadth-first relabelings: take every root lying on a triangle, assign its two triangle neighbors to labels 1,2 in both orders, and assign its third neighbor to 3. The original breadth-first relabel routine handles the remaining rows. Isomorphisms preserve having a triangle at the root and preserve the allowed orders, so the restricted cache deduplicates exactly. It coincides with the independent unfiltered order-16 generator on the required output classes: 2,397 non-overlapping triangle seed isotypes, of which 1,040 admit markings, and all 2,887,283 masks pass.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_small_cycles_o18.cpp -o verify_small_cycles_o18
./verify_small_cycles_o18 18 3
./verify_small_cycles_o18 18 4
```

At order 18 the triangle run generated 25,781 seed isotypes and 3,029,273 exact restricted breadth-first relabelings. There were 2,306 triangle types with no square and 23,475 triangle types with a square. The 19,487 active seeds yielded 88,053,643 admissible masks and all had independently checked seven-edge acyclic matching witnesses. No exact fallback was needed. The run took about 3 minutes 42 seconds of CPU time.

At ordinary order 18 the square run generated 7,805 girth-at-least-four seed isotypes, including 7,350 with a square, and 16,369,762 exact breadth-first relabelings. The 7,103 active square seeds yielded 162,387,500 admissible masks. All passed with independently audited greedy witnesses, and no exact fallback was needed. The run took about 6 minutes 55 seconds of CPU time.
