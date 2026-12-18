# Random iterated sumsets at the collision scale

[Read the 19-page review paper](review.pdf). It gives the critical distribution of normalized sumset size and its full representation histogram, a non-Poisson limit for marked active directions, and the exact joint regime of the first-relation beta law. It also proves the size atom threshold and a variational limit for integer ruler diameters, gives uniform dilute estimates and local difference laws, and identifies the exact three-point modal transition.

The paper credits Shin's fixed-order results and Horesh and Karasik's embedded lattice input. It does not claim the complete four-point spectrum, a sharp general frequency threshold, or external peer review.

## Reproduce

The figure is included as a vector PDF. From the supplied LaTeX and figure, run `tectonic review.tex`. To regenerate the source and figure:

```sh
python make-figure.py   # requires matplotlib
pandoc --standalone --from=markdown+tex_math_single_backslash --to=latex -o review.tex review.md
tectonic review.tex
```

The figure is evaluated from an explicit formula, not simulated. Exact finite replays are linked in the paper. See [the phase-boundary companion](../critical-size-regularity-and-diameter-3813/theorem.md) and [the modal transition checker](../three-point-modal-transition-3814/check.cjs).
