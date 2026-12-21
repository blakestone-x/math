# Black holes with indistinguishable light signals

Research draft dated 20 December 2026. The first paper and baseline code are in the [original publication on GitHub](https://github.com/blakestone-x/math/tree/e5d041fa6fed0925dcc74f94ce8c8b427d066673/science/black-hole-optics). This follow-up can be built independently. See [the new paper](Black-hole-optics-extensions.pdf) and the [review record](CHECKPOINT-2026-12-20-extensions.md).

The most important result to challenge is Theorem 2.1 on page 7. Under exactly the same equations for smooth collisionless matter, can two black holes have an arbitrary horizon area ratio while giving identical signals to every free Maxwell experiment conducted from outside the matter? The proof uses a local inverse for the two velocity moments and a finite nesting of geometrically scaled shells.

## Map of the arguments

| Result | Proof |
| --- | --- |
| Local control of smooth particle distributions | [Theorem 1.1 and Lemma 1.2](source/smooth_pair.tex) |
| Extending a small area change to any factor | [Theorem 2.1 and the reservoir shell construction](source/smooth_amplification.tex) |
| Exact finite scalar data at arbitrary contrast | [Maximal rank argument](source/finite_exact.tex) and [explicit local control](source/control.tex) |
| Matching a Schwarzschild temperature and shadow | [Theorem 4.1](source/matching.tex) |
| Rotation with nonnegative pressures | [Kerr attachment proof](source/rotating.tex) and [two variants](source/rotating-fixed.tex) |

The first two rows use a common microscopic theory. The other rows use prescribed stresses. Treat the rotating, scalar and smooth particle examples separately. They have different assumptions.

## Separate inverse scattering notes

1. [A shared nonvacuum end suffices. Unspecified matter far away can defeat recovery.](asymptotics/further.md)
2. [Agreement through a prescribed finite number of asymptotic coefficients can still fail.](asymptotics/jets.md)
3. [Agreement to all orders restores uniqueness under stated frequency hypotheses.](asymptotics/infinite-jet.md)

The nonuniqueness examples in these notes have **equal horizon area**. They address recovery of the rest of the geometry. Their electromagnetic comparison is at the asymptotic scattering ends.

## Reproduce

Run inside the source folder. Tested on Python 3.12.16 with NumPy 2.3.5 and SciPy 1.17.0. The rotation check uses the Python standard library. Use normal assertion settings.

```sh
cd source
python -m pip install -r requirements.txt
python check_extensions.py
python check_rotating.py
pdflatex -interaction=nonstopmode -halt-on-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error main.tex
```

Compare the output against [the smooth matter and control tests](source/extensions-output.txt) and [the rotation tests](source/rotating-output.txt). The last digits may change between environments. The paper needs pdfLaTeX with Latin Modern, AMS packages, graphicx, booktabs, geometry, xcolor, fancyhdr, titlesec, microtype and hyperref. The result is main.pdf.

The tests cover pieces of the proposed proofs. No peer review, proof assistant verification, empirical detection or stability result is claimed.
