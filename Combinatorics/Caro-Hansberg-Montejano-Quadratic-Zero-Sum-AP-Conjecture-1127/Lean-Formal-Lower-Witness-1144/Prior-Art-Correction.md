# Prior art and exact distinction

Zixuan He, *A uniform quadratic threshold for zero-sum arithmetic subsequences*, WRS-P008712-v1, first published December 13, 2026. [Stable primary version](https://worldresearchstate.com/research/papers/WRS-P008712/v/1/), historical version DOI [10.5281/zenodo.25145335](https://doi.org/10.5281/zenodo.25145335).

He's Theorem 1 (printed page 2) establishes the same quadratic order for fixed positive r,s and k divisible by r+s, explicitly addressing Caro–Hansberg–Montejano Conjecture 5.6 and Sun Conjecture 1.13. Thus the present result is not a first resolution of that conjecture.

He's Proposition 3 (printed pages 4–5) uses a cyclic period of length k, and a special 2-adic fibre/coset-weight construction (Lemma 2) to prevent zero-sum k-term APs, followed by balancing. This packet checks a different, simpler period-(k+1) construction: one contiguous negative interval of length l−max(r,s), where (r+s)l=sk. Extending a hypothetical k-term AP by one term gives C=l or l+1 negatives; full orbit divisibility by g=gcd(k+1,d) forces g|s or g|r, hence g≤max(r,s). The exact residue interval count contradicts C≥l. The Lean proof then balances using complete periods and a contiguous short negative tail.

The verified quantitative lower witness is a positive uniform quadratic lower bound for each fixed pair, with explicit length and an actual avoiding balanced sequence. It does not improve He's leading constant, nor claim priority for first formalization, nor independently formalize the known quadratic upper bound.
