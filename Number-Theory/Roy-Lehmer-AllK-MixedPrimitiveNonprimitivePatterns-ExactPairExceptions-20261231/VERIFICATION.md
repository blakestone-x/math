# Mathematical and computational record

## Source and scope

Roy's 2024 Remark 1 explicitly identifies Question 5 as the consecutive nonprimitive analogue of Theorem 3; Misra–Roy 2612.48369v1, Introduction lines 52–53, repeats the question and treats k=2 with stronger nonsquare restrictions. Lelis–Punch 2612.32014v1, sections 3–5, treats the individual nonprimitive case and ordinary/primitive runs; their Lemmas 4, 9, 14 are used directly with all their hypotheses verified. Jiafan Zhang, Electronic Research Archive 31 (2023) 6913–6927, Theorem 2 and Corollary 1, is prior all-primitive polynomial-shift work. Cohen–Trudgian supplies the sharper parity transform bound used in the cutoff.

Current and historical exact-scope search on December 31, 2026 included 90-day and broader searches, exact source identifiers, titles, authors, alternative phrasing, source manuscript text, WRS 14,045-entry and AI Research Registry 5,021-entry indexes, Trure/Transoperability/Evidence Press, and own GitHub search. No same mixed/nonprimitive all-length theorem or unrestricted pair-exception list was found. This paper does not claim primitive-only novelty.

## Replay

From this directory:

    g++ -std=c++17 -O3 -Wall -Wextra check2.cpp -o check2
    ./check2
    g++ -std=c++17 -O3 -Wall -Wextra check2_independent.cpp -o check2_independent
    ./check2_independent
    g++ -std=c++17 -O3 -Wall -Wextra check_patterns.cpp -o check_patterns
    ./check_patterns
    g++ -std=c++17 -O3 -Wall -Wextra check_patterns_independent.cpp -o check_patterns_independent
    ./check_patterns_independent

The analytic proof gives positivity of all sixteen two-letter square/Lehmer words for p≥50,000,000, via the sharper parity bound of Cohen–Trudgian. The full finite verification below the cutoff is 3,001,133 odd primes, counting every start if no witness is found. The two implementations for pair exceptions independently use Jacobi/Euclidean inverses and Euler/Fermat inverses, respectively, and differ also in the order test (factorization versus direct order). Both obtain checksum 12190110677302011219 over first witnesses, square-exception list {3,5,7,13,37,61}, and LNPR-exception list {3,5,7,13}. The two pattern checkers independently match all sixteen exception lists. The maximum missing prime in the full pattern table is 353.

The general Fourier proof, effective bounds, and analytic cutoff were independently reconstructed mathematically. Finite exact claims are backed by these complete reproducible enumerations. No claim of a formal Lean check is made.
