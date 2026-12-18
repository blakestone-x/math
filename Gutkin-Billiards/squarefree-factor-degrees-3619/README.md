# Factor degrees for odd squarefree Gutkin indices

The reduced Gutkin polynomial has an exact factor-degree pattern over each local field at a prime dividing an odd squarefree index. Combining those patterns forces every rational factor to own a nonempty block of the index primes other than 3. This gives explicit irreducibility at every prime in specified residue classes of three-prime indices, including 15q for q congruent to 3 or 4 modulo 5.

- [Theorem, complete proof, and prior work](theorem.md)
- [Independent internal mathematical audit](audit.md)
- `python3 check.py`: finite independent check of the residue-class sieve for p ≤ 500. This is not used to prove the theorem.
- `sha256sum -c 3619.sha256`: verify the exact release bytes.

The complete irreducibility conjecture remains open. This is separate from the disjoint-resonance theorem in batch 3606. Not external peer review or formal verification.
