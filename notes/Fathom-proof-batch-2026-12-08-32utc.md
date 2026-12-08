# Fathom proof batch 32: the residue-five Eisenstein case

The [proof](../Erdos-132-grid/rare-distance-eisenstein-F5-17.md) gives two rare distances for every 17-point Eisenstein-metric configuration over a real squared-ratio field with a local embedding of residue field F₅, provided the real field does not contain √5. Each of the two distances occurs on between 1 and 17 unordered pairs.

This includes Q(√69), the first previously untreated real quadratic family member in the earlier residue-2/residue-3 proof ledger. More generally, of that remaining squarefree d ≡ 69 (mod 72) family, this covers d ≡ 0, 1, 4 (mod 5). It does not cover the d ≡ 2, 3 (mod 5) subfamilies by this argument or settle the unrestricted [Erdős–Pach #132](https://www.erdosproblems.com/132).

Run `node verify_eisenstein_F5_coarsest_17.js` in `Erdos-132-grid/`. The independently replayed [exact checker](../Erdos-132-grid/verify_eisenstein_F5_coarsest_17.js) certifies the digit and residue counts, the high-volume splits and the lattice determinant counts. The manuscript separately proves how those finite tests imply the result.
