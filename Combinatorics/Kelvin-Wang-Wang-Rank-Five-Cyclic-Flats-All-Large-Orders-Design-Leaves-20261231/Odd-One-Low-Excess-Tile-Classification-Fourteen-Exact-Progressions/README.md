# Regular-component tiles and exact low-excess classifications

For the remaining rank-five packing residue n≡1 mod6, put C=binom(n,2), λ=2C/3, and let u denote leave excess.

The exact feasible support graph residues for each small correction (subject to u≡binom(n,4)−λ mod5) are:

| u | C mod24 |
|---|---|
| 5 | 0 |
| 6 | 15,21 |
| 7 | 15 |

Together with the previous upper-bound constructions, these results establish fourteen new exact progressions:

- n≡139 mod240: minimum u=7.
- n≡193 mod240: minimum u=8.
- n≡31,55,91,115,151,175,211,235 mod240: minimum u=10.
- n≡127 mod240: minimum u=11.
- n≡109,169,229 mod240: minimum u=12.

The rank-five cyclic-flat maximum is 2+(binom(n,4)−λ−u)/5 at those progressions.

The proof classifies regular-component tiles after octahedral link splitting, normalizes them to finite incidence signatures, and exhaustively checks 212 exceptional defect graph representatives. A deterministic exact integer checker is provided. No solver optimality assertions are used. The earlier u1/u2/u3 exclusions give minimality for the new exact progressions. The complete u8 classification and remaining global minimum table are not claimed.

Reproduce:

    g++ -O3 -std=c++17 tile-check.cpp -o tile-check
    for u in 5 6 7; do
      for h in $(seq 2 "$u"); do
        python tile-data.py "$u" "$h" > tile-data.txt
        ./tile-check < tile-data.txt
      done
    done
    python witness-139.py
    python witness-193.py
    python progressions-check.py
    python additional-witnesses.py

The prior rank-five theorem, low-defect results (index 909), odd-good exact result (index 911), and bounded-kernel criterion with upper40 are credited. No numerical first valid order or higher-rank claim.
