# Exact checks of the closure and colour rule

Run `python3 closure_test.py` with Python 3.10 or newer. The standard library suffices. The expected output is in `closure_results.txt`. Every check runs even under `python3 -O`.

## Finite model

For each case, enumerate every length-`n` binary word with distinct length-`L−1` substrings. The spectrum is the set of its length-`L` substrings. Its bit indices are their binary values, including leading zeros. Distinct spectra and the expected cardinalities are checked directly. The setup adapts [En Gad, §2.1](https://arxiv.org/pdf/2609.19493).

Two distinct words are confusable when they share a subsequence of length `n−2`. Any common descendant after fewer deletions can be shortened to this length. Every distinct pair is counted once. Column `i` of the binary hash matrix consists of the low `bits` bits of the big-endian SHA-256 digest of the UTF-8 string `seed:i` with decimal integers. The hash of a spectrum is the XOR of its selected columns. The seed is zero in each case. This fixes test data without assuming a probability distribution.

For every confusable pair with equal hashes, include both rules
`A∖B → B∖A` and `B∖A → A∖B`. Here A and B denote their spectra. Pool the rules across all hash values. When the left set lies in the current support, adjoin the right set. Compare synchronous rounds using bitmasks with a second implementation that scans in reverse, updating explicit sets in place. The reported number of rounds is the maximum number of productive synchronous rounds over all starting words.

For the resulting fixed point S, impose one equation over the binary field for each enabled rule, using the union of its two sides as the row and one as its right-hand side. Eliminate by ascending row value with the lowest set bit as pivot and all free variables zero. Verify every returned solution against all rows. For each inconsistency, verify an odd-cardinality subfamily whose rows XOR to zero. Reject the word on inconsistency. Otherwise take the dot product of its original spectrum with the solution.

## What the tests establish

Across six cases, the program checked 3,422 word-instances, 602,356 confusable pairs and 678 equal-hash conflicts. Every conflict had identical fixed points and matching acceptance decisions at its endpoints. All 296 retained conflicts received distinct colours. For every one of the 39,618 distinct accepted input and descendant pairs, the descendant, hash and colour identified the input uniquely. There were 2,762 accepted word-instances in total. The largest class in the output means the maximum number of accepted words with one fixed hash and colour in that case.

The negative controls give specific confusable pairs where one-way rules or truncating to a single round produce unequal supports. Other pairs demonstrate collisions if one drops the colour bit, forces colour zero for rejected words, or chooses different valid solutions for the two endpoints. For this last test, all rows have even weight, so complementing the solution vector preserves every equation. On an odd-size spectrum complementing only one endpoint’s solution flips its colour.

## Limitations

The graph includes all equal-hash conflicts, including edits near boundaries or near one another. These tiny examples use short substrings and a fixed matrix. No asymptotic spacing conditions, random matrix estimates, or efficient enumeration of rules are tested. The harness enumerates words exponentially and is intended only for small instances. Global rule activation rejected 137 inputs that had no equal-hash neighbour. Thus retention does not follow from the absence of odd cycles in the seed word’s graph component.
