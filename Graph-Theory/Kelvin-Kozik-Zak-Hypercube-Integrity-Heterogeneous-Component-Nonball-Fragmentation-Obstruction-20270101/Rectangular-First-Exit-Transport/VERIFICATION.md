# Verification record

- Two nonauthor cold analytical reviews independently reconstructed the exact transport density, distinct exit coordinates, two required disjoint coordinate sets, telescoping capacity, and both fragmentation consequences. Both passed. One reviewer additionally reran the unchanged checker with identical output; the second reviewed the exact rational checker source.
- The source uses arbitrary finite positive product marginals, and the application uses complete graph factors only. No transfer to approximate rectangles is asserted.
- The Python checker uses exact `Fraction` arithmetic, evaluates the prefix-load formula at every atom of each tested family, and checks total exit mass, density at most one, telescoping and the nonlinear packing inequality. It is diagnostic rather than the proof. It does not enumerate all starting/replacement pairs.
- Run `python3 checker.py`. Recorded output:

```
PASS separated pairs=1594 families=2989 exit point checks=43876 telescoping terms=33433
```

- Original checker SHA-256: `e58c5189f116407cd8dba30d4e27f27cfff4498be5a83bef216ecad11589c086`.
- Primary prior: Balogh–Mészáros–Wagner arXiv:1710.08509v1 and Kozik–Żak arXiv:2612.47453v1 concern hypercube integrity. Mubayi–Turán–Zhao, *The DNF Exception Problem*, TCS 352 (2006), 85–96, Proposition 2(b) proof, uses a classical parity distance-two subcube packing. Weighted first-exit capacity is distinct from this special example. The earlier companion on nonball fragmentation and the universal Cartesian-product upper bound are cited at immutable repository revisions. Recent and older source searches and the live canonical overlap gate found no matching weighted nonlinear theorem; this is a documented search, not a claim of exhaustive novelty certification.
