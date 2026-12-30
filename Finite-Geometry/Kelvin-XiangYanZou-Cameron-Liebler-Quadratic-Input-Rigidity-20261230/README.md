# Quadratic-input rigidity in a characteristic-two Cameron–Liebler construction

This note studies the explicit input-set question in Section 7 of Qing Xiang, Haode Yan and Hanlin Zou, [*New infinite families of Cameron–Liebler line classes*, arXiv:2612.46640v1](https://arxiv.org/abs/2612.46640).

For every odd h ≥ 3, let q = 2^h and put B = {b in F_q^* : b^3 is in A}. If the punctured indicator of B has an extension of Boolean degree at most two, the source's function f is integer-valued everywhere **if and only if the extension is affine**. In the source's nonempty size range, this leaves precisely the cubes of punctured binary linear hyperplanes, all scalar versions of the known input. For q = 8, every punctured Boolean function admits such an extension, so the result covers all inputs in this particular construction.

The proof converts the source condition to an exact family of Walsh correlations, proves a union-surjectivity identity for dual quadratic forms via an irreducible cubic root-incidence count, and uses that identity to force a polar radical for every nonaffine quadratic perturbation. For higher-degree Boolean functions, the Walsh criterion remains exact but the quadratic proof does not apply.

**Scope:** this is a complete quadratic-input classification, not a general classification for larger q, not a classification of Cameron–Liebler line classes, and not a new line-class parameter family. The original hyperplane construction and source normalization/moments are credited to Xiang–Yan–Zou. Existing Rodgers examples are prior.

## Files and reproduction

- `manuscript.tex`: standalone proof, including the unrestricted Walsh criterion and q = 8 corollary.
- `quadratic-profile-checker.py`: exact finite-field diagnostic, no third-party Python dependencies.
- `union-surjectivity-independent-checker.py`: independent constructive test of the union lemma through q = 2,048.
- `VERIFICATION.md`: checks, independent audits, and priority/scope remarks.

Run `python3 quadratic-profile-checker.py` and `python3 union-surjectivity-independent-checker.py` and build the manuscript with two standard `pdflatex manuscript.tex` passes.


[Compiled manuscript](manuscript.pdf).
