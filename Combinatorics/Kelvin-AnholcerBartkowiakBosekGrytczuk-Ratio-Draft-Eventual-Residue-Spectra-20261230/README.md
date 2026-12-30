# Exact eventual length spectra of ratio-bounded universal picking drafts

**Status:** internally independently audited prose theorem; external review and originality remain provisional, no formalization claimed.

This strengthens Anholcer–Bartkowiak–Bosek–Grytczuk's [December 2026 paper](https://arxiv.org/abs/2612.45489), Theorem 7.1 and Corollary 7.2, which give feasible count vectors and decide unboundedness. We determine precisely which large lengths occur. For a connected graph on n agents, diameter d, deletion budget h, ratio bound R, put D=max(0,ceil(R−1−h)). For 1≤D≤h, set P=h+D and g=gcd(n,P). Every length L≥n(h+1+hd) occurs iff L modulo g equals the sum of a (P,D)-circular coloring modulo g. A unit-coordinate descent on the difference-constraint lift lattice proves the residue criterion. The accompanying paper also treats disconnected graphs exactly, an explicit conductor, the endpoint D=h, and the previously implied bounded branch D>h (source Theorem 8.1(i)).

This is not a solution to the unrelated Section 9 questions, nor a claim of a new count characterization. See manuscript.tex for complete proof and VERIFICATION.md for the scope and receipts. Run `node checker.js` for exact finite diagnostics (all connected labeled graphs on ≤5 vertices, h≤3); the theorem itself is unrestricted by those limits.


[Compiled manuscript](manuscript.pdf).