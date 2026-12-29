# Exponential upper bound on the number of vertices of primitive polytopes

Internally independently audited research. We prove a uniform upper bound less than 2^(4/5) · 2.305^d for the number of vertices of every full-dimensional primitive d-polytope, improving the previously available upper-bound estimate of about 2.598^d. The proof compresses repeated extreme pairs in the classical Gale positive-basis description, counts vertices of the slack fibres exactly, and combines weighted support counting with the upper bound theorem.

Rangineeni's counterexamples already refute Ivanov's old 2^d conjecture and provide lower growth above 2.16. The exact optimal growth rate and general illumination problem remain open.

- [Compiled manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification receipt](verification.md).
- Run python3 verify.py for exact integer rate certificates and cyclic matching coefficients.


**Reviewed stronger bound:** [Random slack-face refinement](Random-Slack-Face-Refinement/README.md) gives a universal bound below 4(2.191488...)^d, without nonsimplicity restrictions. Exact optimum remains open.
