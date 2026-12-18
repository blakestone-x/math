# The ten forbidden patterns of Bevan's C₂ grid

A permutation has a gridding into three descending cells and one ascending bottom-left cell exactly when it avoids these ten patterns:

`2134; 34125, 34152, 34512, 35124, 45123; 463152, 463512, 563142, 563412`.

The proof reduces every failure to at most eight points; a complete finite replay then rules out any other minimal forbidden pattern. This proves the ten-pattern basis size listed as conjectural in [Bevan's 2025 slide, PDF p. 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27), and gives the explicit list in that orientation.

- [Bounded-obstruction theorem and proof](theorem.md)
- [Audit and credit](audit.md)
- [Reproduce the finite certificate](check-c2-basis.js): `node check-c2-basis.js`
- [Earlier exact enumeration proof](../bevan-c2-exact-enumeration-3721/theorem.md)

This result does not decide the other basis conjectures on the slide.
