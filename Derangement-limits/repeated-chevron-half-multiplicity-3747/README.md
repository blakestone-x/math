# Half the marks, in every fully occupied repeated-chevron grid

For any fixed number of columns with decreasing top cells and increasing bottom cells, the distinct-to-marked count ratio tends to exactly 1/2. [The proof](theorem.md) gives the full leading constant and the limiting law of the number of valid griddings. The statement is for this fully occupied family, not for arbitrary blanks or mixed signs.

`node check.js` independently checks the finite marked identity through size seven for widths up to four, and verifies the limiting probability identity through width forty with exact integer arithmetic.
