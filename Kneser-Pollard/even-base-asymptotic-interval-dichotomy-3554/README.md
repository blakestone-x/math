# When interval digits lose in even-base modular addition

In the cyclic carrying model, every even base at least four has infinitely many numbers of addends for which **every noninterval digit alphabet beats every affine interval alphabet**. In the other direction, affine intervals are eventually optimal for every residue class of the number of addends except this one and two unresolved classes. In those optimal classes, a simple cosine rule identifies all ties.

Specifically, for base b and modulus q=b², let n be the number of independent uniform digits and use the same alphabet for input and output. The reversal occurs eventually when n−1 ≡ q (mod 2q). Outside the three exceptional residues q/2, q and 3q/2, the winning interval translations are determined exactly by their leading Fourier phase. No winner is claimed at q/2 or 3q/2, and no least cutoff is claimed. These concern modular carrying, not ordinary multi-column addition.

- [Theorem and full proof](theorem.md)
- [Independent mathematical audit](independent-audit.md)
- Exact finite illustrations: run `node verify.js` (no dependencies). These examples are not the proof of the infinite theorem.
