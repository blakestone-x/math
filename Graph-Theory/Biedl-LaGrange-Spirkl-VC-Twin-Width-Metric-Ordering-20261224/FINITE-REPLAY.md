# Author-side finite sanity test (not independent audit)

Exact frozen source: 18,913 B SHA-256 `764119dff8ae0dfeb987e702204ac66e3837100809eb3012a7ffdeb6564713dc`.

Exhaustively generated all labeled simple graphs of orders 1–6, total 33,867. Tested absence of shattered pair by exact open-neighborhood trace masks. Among 3,539 graphs of VC-dimension at most 1, recursively enumerated valid contraction sequences of width 0 or 1 directly from original adjacency and partition state, checking every resulting red degree (mixed adjacency strictly between zero and full number of cross edges). Result: 1,127 width 0, 2,412 width 1, zero failures. By order (width 0,width1): n1 (1,0), n2 (2,0), n3 (8,0), n4 (36,12), n5 (172,180), n6 (908,2220). All disconnected and isolated-vertex cases included. This supports sharp low-VC statement and is not a proof or independent reviewer substitute.

Sharpness P4 explicit: sorted unordered pairs 01,02,03,12,13,23 have at most three open-neighborhood traces; P4 is non-cograph by classical forbidden P4 characterization. Merge endpoint 0 with 1, yielding one red edge to 2, merge resulting part with 2 (one red edge to3), then merge last parts. Its VC dimension exactly 1 because it has an edge, and tww1. No new mathematical source edits.
