# Bevan's four-cell permutation class: exact count

Draw a permutation as a plot. Can one vertical cut and one horizontal cut make the bottom-left quarter rise and the other three fall? This proof counts exactly how many distinct permutations of every size pass that test:
`binom(2n,n) - 3^n + F_(2n+1)`, where `F_0=0, F_1=1`.

This is the generating-function question for [class C2 on PDF page 27 of Bevan's Permutation Patterns 2025 slides](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27). The proof counts each griddable permutation once using vertices, edges and squares of its valid cut positions. It does not address the conjectured ten-pattern basis or the general unicyclic enumeration question.

- [All-size proof](theorem.md)
- [Audit and prior-art scope](audit.md)
- [Exact finite replay](check-c2.js): run `node check-c2.js` through size 8; `node check-c2.js 9` also checks size 9.
- [Counts through size 9](counts.csv)

Status: internally audited mathematical proof, not externally reviewed or formally verified in Lean.
