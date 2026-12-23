# Hora Question 5.7: explicit internal hom for Conway addition

**Result:** full explicit answer to the categorical internal-hom question in Hora, [Games as recursive coalgebras](https://arxiv.org/abs/2510.22886v3), §5.4.1, Question 5.7. Existence was proved abstractly by Hora (Corollary B.11); this packet constructs the object as extensional finite function-labelled trees satisfying the exact source morphism's path-lifting condition.

Includes the exact natural adjunction, finite count by inclusion–exclusion, concrete selective/conjunctive right adjoints, and a short-partisan extension. Does not classify arbitrary monoidal structures, solve the nested Nim question, or claim external peer review. Priority is provisional.

- `proof.tex`: complete symbolic proof.
- `checker.js`: exact finite regression for disjunctive/selective internal homs and their adjunctions. Run `node checker.js`.
- `AUTHOR-REPLAY.md`: author execution transcript.
- `INDEPENDENT-AUDIT.md`: independent cold mathematical audit.

Build manuscript with a standard LaTeX installation, e.g. `pdflatex proof.tex` twice. The proof is self-contained modulo its stated category definitions.

