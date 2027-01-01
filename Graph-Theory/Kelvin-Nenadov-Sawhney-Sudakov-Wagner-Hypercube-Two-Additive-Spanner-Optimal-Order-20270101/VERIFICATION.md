# Verification

## Mathematical review
Two independent nonauthor internal audits (formal mathematics and broad research) reconstructed the finite construction, including unique one-flip syndrome access, the 6^t type count, undirected path quotient lifts, maximum degree, actual-coordinate nonrepetition across odd and even blocks, empty block cases, arbitrary control strings, and the asymptotic parameter choice. Both passed. The optimized lower ball-bound constant and the parity adjustment for odd detours were also independently checked. This is an internal mathematical review, not external publication refereeing or machine-formal verification.

## Prior and source
- AHK, On k-detour subgraphs of hypercubes, JGT 57(1) (2008), 55–64, DOI 10.1002/jgt.20281. Direct full text https://kostochk.web.illinois.edu/docs/2008/jgt07ah.pdf checked Theorem 1, Section 2 Eq. (6) shell counting, and Section 3 steps 1–3 using Hamming selector, free block subsets and coordinate-sum scheduling. The present lower argument is an optimized classical count; no claim that the lower mechanism is new.
- NSSW, arXiv:1910.09868v1 Theorem 1.3/Section 3, EJC 27(3) P3.3 (2020), DOI 10.37236/9074. Direct source checked old selected-subset scheduling and the iterated logarithm. Published Lemma 4 (arXiv v1 Lemma 2.1) uses block parity to lift a perfect code to a nearly perfect code; the projection itself is prior, not the catalog of pair-type quotient paths. Section 4's explicit open minimum-edge problem is distinct from the maximum-degree order gap addressed here.
- Exact recent 90-day and older targeted source searches included two-additive and two-detour hypercube spanners, maximum degree, parity block quotient, Hamming selector and recent improvements. Only earlier bounds were identified, not the parity-path upper mechanism. Parent also performed exact current canonical overlap gate, no matching result. Search cannot guarantee absolute absence of prior art.

## Actual exact diagnostic replay
Run: node checker.js (or another modern JavaScript engine).
The author checker enumerates t=1,...,5, with every initial parity p and all ternary statuses; three data coordinates per block. It checks every difference mask, lifted edge availability, physical coordinate nonrepetition and exact endpoint/length. It checks syndrome decoding for all pairs in F₂^r for r=1,...,8. Actual V8 output:
```
{"types":9330,"degreeChecks":271452,"routes":1118480,"flips":8276760,"syndromeChecks":87380}
```
Zero failures; run completed in about six seconds in the V8 execution environment. This checks the compressed parity itinerary, not brute-force enumeration of the enormous control cube. The proof applies to arbitrary admissible parameters and all block sizes. The exact result is finite maximum-degree construction and asymptotic order, not an exact optimal leading constant or a statement about edge minimization.
