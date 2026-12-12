# A two-sided obstruction at row 34, cut 0, slot 20

Use the row-33 permutation P = (13, 26, 5, 18, 31, 10, 23, 2, 15, 28, 7, 20, 33, 12, 25, 4, 17, 30, 9, 22, 14, 1, 27, 6, 19, 32, 11, 24, 16, 3, 29, 8, 21), from the [pinned row-33-parent record](https://github.com/blakestone-x/math/blob/8bd730b2287393a8bd27d9757ae3cd4707fabfe3/Golden-permutation-patterns/row-34-ancestor-endpoints-904/verify-row34-ancestor-endpoints.cjs). Cut zero keeps this written order. Slot g inserts 34 immediately after exactly g old entries, forming H_g; all position indices below start at zero. The attained reference is 13,184,901,083; the current exclusion ledger stands at 878/1122. We do not score this candidate or exclude any new candidate here.

For consecutive slots g,g+1 let x=P[g]. In both hosts, the language of patterns realized without selecting both x and 34 is identical, denoted U. It is the union of the languages of P (delete 34) and H_g with x removed. Let M_L,M_R be the patterns realized when both are selected. There is a canonical bijection S between these two sets: swap the maximum with the selected immediately adjacent element to its right in a left-host pattern. The inverse swaps the maximum with its left neighbor. Each aligned pair of selected position sets is related by S since x and 34 were adjacent before and after the move. Thus the two scores differ only by the cardinalities of M_L intersect U and M_R intersect U. When pulled back along S these old-overlap sets **are incomparable**, already in the single length-16 layer, for each of g=19 and 20. Consequently neither direction of dominance follows from a pointwise inclusion under this natural alignment. The claim does not exclude alternative injections, weighted dominance, or favorable net differences.

The four examples below specify positions selected in *both* 34-point hosts. For each edge, 'left' means only the left pattern also belongs to U; 'right' means only the right pattern does:

19→20: left 0,5,7,10,11,12,15,17,19,20,24,25,26,27,31,33; right 4,5,6,10,14,16,17,19,20,21,24,26,27,28,29,32.

20→21: left 0,6,7,14,16,17,18,19,20,21,25,26,28,29,31,32; right 1,5,7,9,10,11,12,13,20,21,24,25,26,28,31,32.

The checker certifies these signs by exact pattern containment in both old hosts: while scanning the host positions it checks the closest smaller and larger values among the previously selected pattern entries. Those tests imply every required earlier pairwise comparison by transitivity. It enumerates each admissible increasing position tuple unless an embedding has already been found. Thus the failures establish nonoccurrence, not just unsuccessful examples.

For an independent observation without transporting patterns, lengths 34,33,32,31,30 have exactly 1,34,561,5984,46376 types in each of the three hosts; comparing either neighboring host with slot 20, the numbers found in just one host in each direction are 1,32,496,4960,35960. At length 29 the three scores are 278255,278256,278256. For these additional claims the checker enumerates each subset of positions and stores its standardized value tuple literally. No hashes substitute for equality. Run `node verify.cjs` (allow about 300 MB of memory).

The four central witnesses also pass the separate all-pairs order checker: run `python3 verify-independent.py`.
