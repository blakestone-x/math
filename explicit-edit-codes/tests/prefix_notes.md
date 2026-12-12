# Encoding by positive prefix capacities

The Python 3.10+ module `prefix_encoder.py` implements the encoder and inverse with integers and tuples. Run `python3 prefix_test.py` in this directory to reproduce `prefix_results.txt`. Only the test harness enumerates words.

## Construction

For an alphabet of size \(q\), a length \(m\) word is \(k\)-unique if all length-\(k\) substrings are different. For a prefix \(p\), define
\[
 C(p)=q^{m-|p|}-\sum_{0\le i<j\le m-k} N_{ij}(p).
\]
Here \(N_{ij}(p)\) is the number of completions in which the windows starting at \(i\) and \(j\) are equal. Construct an equivalence relation on positions by merging \(i+h\) and \(j+h\) for \(0\le h<k\). A conflicting pair of fixed symbols in one class gives zero completions. Otherwise there are \(q^f\) completions, where \(f\) counts the classes untouched by \(p\). This counts overlapping windows correctly. The equality edges are distinct, point forward by \(j-i\), and have indegree and outdegree at most one. They form disjoint paths, so each event has exactly \(m-k\) free classes at the empty prefix. Thus
\[
 C(\varnothing)=q^m-\binom{m-k+1}{2}q^{m-k}.
\]

The union bound gives a lower bound on the number of unique completions. More importantly, signed counts are exactly additive,
\(C(p)=\sum_a C(pa)\).
At any positive-capacity prefix, allocate children in alphabet order with sizes \(\max(0,C(pa))\). Their total is at least \(C(p)\). Enter with a rank in \([0,C(p))\), subtract earlier sibling sizes, and recurse into the selected child. Only the first \(C(p)\) slots across all its children are needed. A positive-capacity leaf has capacity one and no repeated window. This proves an injection by disjoint rank intervals.

For the inverse, sum the positive capacities of all earlier siblings along the path. Reject if this candidate rank lies outside the root range or if re-encoding it gives a different word. Every encoder-produced word passes because all subtractions are reversed. The re-encoding test also proves that every accepted word belongs to the image. For fixed-length payloads, take \(\lfloor\log_q C(\varnothing)\rfloor\) digits and reject ranks beyond their range. If \(C(\varnothing)\ge q^{m-1}\), all payloads of length \(m-1\) fit.

The encoder precomputes at most \(m^2\) partitions of \(m\) positions and performs at most \(qm\) child-capacity evaluations per rank. Each evaluation scans at most \(m\) prefix positions per event and uses integers of \(O(m\log q+\log m)\) bits. The implementation uses polynomial time for fixed \(q\) and polynomial space.

## Exhaustive checks

The five test triples \((q,m,k)\) are \((2,8,4),(2,9,4),(3,7,3),(3,8,6),(2,12,10)\). For every prefix, the tests compare direct enumeration and the union-find count separately for each pair of windows, then check the signed capacity, the valid-word bound, additivity and the clipped child inequality. The results cover 22,846 prefixes and 107,351 event counts, including 93,931 overlapping-window counts, 476 negative signed capacities and 114 positive prefixes with strictly more clipped child slots than parent slots. All 12,123 available ranks and all 5,060 fixed-length payloads round-trip. Every word outside either image is rejected by the corresponding inverse. These counts aggregate independent cases.

For a concrete negative control at \((q,m,k)=(2,8,4)\), the word `00010100` is unique at length four. The capacities along its path, starting at the root, are 96, 48, 20, 2, 12, 5, 3, 1, 1. Summing earlier sibling sizes yields rank 2, which is in range but encodes as `00100001`. The inverse rejects `00010100`. This is why a root range check by itself is insufficient.

This module only maps payloads into words with distinct windows. It has no deletion-correction guarantee on its own. A nonpositive root capacity is rejected even when unique words exist.
