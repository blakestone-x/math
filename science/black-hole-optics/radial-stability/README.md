# Black hole optics research checkpoint

20 December 2026 · Candidate proofs prepared for Blake Stone

Start with the [41-page manuscript](Black-hole-radial-stability.pdf). The main result to verify is the combination of Theorems 3.1, 8.1 and 9.1. The paper contains its own static construction and states the experiment on page 2. Chapters 8 and 9 start on pages 34 and 38. All statements await independent mathematical verification. Priority remains open.

## What would follow if the proof holds

At fixed total mass, smooth static spherical Einstein–Vlasov pairs can have any prescribed horizon area ratio while returning identical free electromagnetic signals to the shared far exterior. Both members can satisfy an exterior nonlinear stability estimate under small spherical disturbances. The matter can account for most of the mass. Some inward loss is permitted.

Each member has its own inner mass and smallness threshold. The input data initially lie beyond 5/2 times that mass. The result controls the accumulated inward mass at this sphere and the exterior response at all finite polar times. Corollary 8.2 gives an escape region. The argument never computes the evolving event horizon.

For each fixed finite-duration electromagnetic experiment with smooth compact data in finitely many angular modes, the pointwise received field error is controlled by the sum of the two initial deviations. The two launch times can be arbitrarily late. This includes readings in detector proper time. The constants depend on the experiment. Exact agreement is an equilibrium statement. Rotation, nonspherical disturbances, plasma interactions, and probes that gravitate remain outside these results.

## Reproduce

Use a TeX installation with pdfLaTeX, Latin Modern, amsmath, amssymb, amsthm, graphicx, booktabs, geometry, xcolor, fancyhdr, titlesec, microtype and hyperref. Python 3.12.16 was used for the checks. Run from the directory containing this README.

```sh
cd src
for run in 1 2 3; do pdflatex -halt-on-error -interaction=nonstopmode main.tex || exit 1; done
python -m pip install -r requirements.txt
python verifyradial.py
python verifyflux.py
python checkshell.py
```

The symbolic scripts test selected identities from Sections 5, 8 and 9. The shell experiment samples one scaled static seed in Section 3 at two quadrature orders. Compare to shell.txt with allowance for floating-point differences. The zero-sigma run retains positive smoothing and inner mass parameters. No script constructs the full nested pair, simulates the time-dependent equations or checks the functional analysis.

## Next tests

1. Check the scale-dependent support and derivative estimates in Lemma 1.2 and the outer orbit labels in Lemma 6.1. Try to force occupation in an unintended radial well.
2. Reconstruct the accessibility argument and nonlinear weak limit independently. Test compactness against a faint ultrarelativistic stream and a small remote shell. Check the loss terms at the inner sphere using a second coordinate system.
3. In Section 9, test narrow pulses of matter crossing a radial ray. The missing population has compact support even when the added population does not share the equilibrium velocity bound. Verify both moving domains in the ray estimate.
4. Pursue the far-field question for gravitational waves coupled to the particles. Distinguish reflection data accessible to a distant observer from transmission measured near the horizon. Investigate angular perturbations of the matter and finite-duration estimates without the finite mode restriction.


This public edition changes the title page status from private to public. The proofs and checks are unchanged. Preliminary side calculations are excluded.
