# What light cannot tell us about a black hole

Research draft prepared for Blake Stone, 20 December 2026. The full manuscript is in main.tex and the chapter files it includes. The three scripts run locally without observations or remote services. Test results from the original run are in the three files ending in -output.txt.

## Reproduce the calculations

Use a clean directory. The recorded environment used Python 3.12.16 and the versions in requirements.txt. From the extracted folder run

```sh
python -m venv .venv
. .venv/bin/activate
python -m pip install -r requirements.txt
python check_example.py
python check_kinetic.py
python check_waves.py
```

The scripts use assertions. Run with normal Python settings. The final digits can depend on the platform, solver and floating point libraries.

* check_example.py checks rational pressure inequalities and transition endpoints, evaluates the area integral, and regenerates example.pdf. Expect an area ratio close to 1,000,000. The exact ratio follows by integrating a unit-mass convolution in Section 1.
* check_kinetic.py checks the separate particle construction. It refines an integration grid at S = 24 and compares two nonzero amplitudes through S = 192. The angular stress residual is a more discriminating test than the radial pressure residual. The large separation at S = 4500 is proved by inequalities in Appendix B. The replay does not simulate an object at that extreme scale.
* check_waves.py integrates the radial equation for test waves on known spherical backgrounds. It compares the first relative correction against 2 pi at unit mass and repeats with different cutoffs. These are finite-radius sensitivity checks. The code does not simulate the full inverse reconstruction or use telescope data.

## Build the paper

A TeX Live installation with pdfLaTeX, Latin Modern, AMS packages, graphicx, booktabs, geometry, xcolor, fancyhdr, titlesec, microtype and hyperref is sufficient. The plot is included. Run twice from this directory to resolve the cross-references.

```sh
pdflatex -interaction=nonstopmode -halt-on-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error main.tex
```

## Review priorities

For the optical counterexample start with Sections 1 and 2, then Appendix B. The pressure shell and the collisionless shell are separate constructions. The latter includes a measure concentrated on circular particle orbits. For the inverse result focus on the mass coefficient in Section 5, the real logarithmic term and analytic data separation in Section 6, then the quantifiers in Section 7. The uniqueness statement uses exact data. It gives no numerical stability guarantee.

This is an AI-generated candidate proof for independent review. Agreement of the numerical checks cannot establish uniqueness, priority, dynamical stability or astrophysical formation.
