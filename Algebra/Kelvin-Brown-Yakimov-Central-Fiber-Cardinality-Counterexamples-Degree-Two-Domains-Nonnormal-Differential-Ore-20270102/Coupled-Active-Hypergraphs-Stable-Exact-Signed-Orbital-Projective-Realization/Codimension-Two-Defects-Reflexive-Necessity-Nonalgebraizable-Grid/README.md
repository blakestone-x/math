# Reflexive-hull necessity and nonalgebraizable codimension-two defects in coupled cyclic orders

## What this proves

The exact signed orbital criterion for fixed coupled cyclic PI orders now has a natural necessary extension: an actual completed suborder that agrees with the prescribed ambient split grid at every height-one prime must satisfy the ambient signed marginal equations, even if the defect has positive-dimensional support in codimension at least two.

The sufficient direction cannot simply be extended. The paper gives an explicit active ramified degree-two grid with a unique feasible integral signed table and a formal codimension-two suborder that is not the completion of **any** finite torsion-free order over the fixed center. The obstruction is the intrinsic annihilator of its reflexive-hull quotient. In fixed central coordinates that ideal must extend from the algebraic local ring; a transcendental formal graph ensures it does not. The same obstruction works in characteristic two by an Artin–Schreier coefficient torsor.

This is an exact boundary result, not a classification of arbitrary formal defects.

## Files

- `paper.tex` — standalone proof and references.
- `paper.pdf` — compiled four-page proof.
- `check.py` — exact finite diagnostics for formal-graph kernel dimensions, matrix-generator closure and absence of bounded-bidegree polynomial relations in the indicated truncated lacunary examples.
- `check.log` — captured successful execution.
- `VERIFICATION.md` — independent mathematical audit and diagnostic scope.

## Run

```sh
python3 check.py
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
```

The finite diagnostic is not a substitute for the characteristic-free transcendence proof, the flat annihilator calculation, or reflexive-hull necessity.

## Scope

The prior positive theorem for finite-depth modifications is unchanged. There is no claim that all algebraic codimension-two defects are realizable, or that algebraicity of their annihilator suffices. All formal comparisons here fix the given completed central coordinates. Classical algebraization, reflexive-hull and flat-base-change machinery is credited. The new results are the exact PI-grid necessity extension and its explicit fixed-center counterexample to unrestricted sufficiency. External review and absolute priority remain provisional.
