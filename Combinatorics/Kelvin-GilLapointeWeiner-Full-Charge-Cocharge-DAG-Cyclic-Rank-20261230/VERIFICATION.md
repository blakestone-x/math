# Verification

Independent analytic review checked the exact definitions, peeled cocharge/lifted position identity, strict integer exchange inequality (all third-point locations, crossing cases, and noninteger fractional distances), inversion sorting for arbitrary distinct integer sums, equality via cocharge injectivity, and the nonconsecutive-gap bound j(n−j)≥n−1. The rank bound and source correction-chain scope were checked directly.

Exact independent C++17 checker (integer comparisons): compile with `g++ -O3 -std=c++17 checker.cpp -o checker`, run `./checker`. It enumerates permutations n=1..7, computes cyclic rank both by peeled word and pairwise lifted positions, and scans every ordered pair for distinct sum-vector entries. Results:

| n | permutations | ordered pairs | nontrivial full arrows | nonconsecutive arrows | maximum rank |
|---|---:|---:|---:|---:|---:|
|1|1|1|0|0|0|
|2|2|4|0|0|0|
|3|6|36|0|0|1|
|4|24|576|8|0|4|
|5|120|14,400|180|40|10|
|6|720|518,400|3,408|1,020|20|
|7|5,040|25,401,600|69,748|25,088|35|
|Total|5,913|25,935,017|73,344|26,148|| 

All rank identities and arrow inequalities pass. Minimum observed nontrivial drop is 3; minimum observed nonconsecutive drops for n=5,6,7 are 7,8,9. These finite observations are not asserted as exact all-n bounds. The proof, independent of enumeration, gives strict decrease and at least n−1 for nonconsecutive arrows.

The source's full acyclicity and refined rank decrease are credited. Exact priority is not certified; internal review is not external peer review or formal proof-assistant certification.

A second nonauthor analytic review independently reconstructed the lift identity, all floor-distance cases, and strict equality criterion.
