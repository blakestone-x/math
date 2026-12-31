# Strong APA and ample generics for unrestricted finite functional languages

For a fixed finite signature with relations and arbitrary **positive-arity** partial, total and set-valued functions, fix truth values of nullary relations. The class of all finite structures has strong amalgamation with automorphisms: amalgamate by the union over a closed substructure, keeping full output sets on each factor, and using empty or first-coordinate singleton outputs on crossing tuples. Every compatible automorphism pair acts piecewise, simultaneously.

Combined with the [coherent EPPA theorem](https://github.com/blakestone-x/math/commit/89ad1ddfffe812801cb0b802815a5894e0a71220), the locally finite Fraïssé limit has ample generics and a dense locally finite automorphism subgroup. Amenability, small index and automatic continuity follow.

The abstract tools are classical Kechris–Rosendal and Siniora–Solecki. Ordinary EPPA already follows from Otto's atlas theorem, so no first ordinary EPPA or abstract dynamics claim is made. This companion applies to unrestricted functional languages, not classes satisfying arbitrary identities, and makes no oligomorphicity claim. Nullary functions are excluded; a prescribed isomorphism type of the constant-generated substructure alone does not guarantee ample generics.

- `paper.tex`: complete proof, exact scope and prior references.
- `VERIFICATION.md`: independent analytical checks.

Compile with `pdflatex paper.tex` twice.


[Compiled manuscript (PDF)](paper.pdf)
