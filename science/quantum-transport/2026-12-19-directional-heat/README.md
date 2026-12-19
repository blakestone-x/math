# Directional advantage with two one-mode probes

**Update.** The [global directional proof](../2026-12-19-directional-maximum/README.md) now resolves the optimality question left open in this note.

[Brief](brief.pdf) · [Paper](directional.md) ([PDF](directional.pdf)) · [Exact verification](verify.py) · [Run log](verify.log)

At the direct reference heat and lead temperatures 2 and 1, directional operation achieves **0.37428424456118044** in power, more than 1.0539% above the [global reciprocal maximum](../2026-12-19-two-probe-optimum/optimum.md). The ideal device uses only permutations of four ports. Finite passive rational unitaries approach its power with exact probe balance and heat.

A three-cycle on one small interval already proves strict advantage by perturbation. The sharper numerical value comes from sorting the incoming occupations against affine prices. The certified directional value is a strict local maximum in state variables with arbitrary directional routing. Its global optimality remains open.

## Replay

Use Python 3.11 or later with assertions enabled. The exact proof needs the standard library, [ten decimal coordinates](stationary.txt), [the affine price matrix](prices.txt) and the arithmetic in the sibling [reciprocal checker](../2026-12-19-local/certify.py). Run in this directory.

~~~sh
python3 -B verify.py
~~~

The [independent quadrature](quadrature.py) integrates the thirteen permutations directly with mpmath at the decimal center. Its [results](quadrature.log) are a numerical diagnostic. Rebuild the PDF using Pandoc and pdfLaTeX.

~~~sh
python3 -B quadrature.py
pandoc directional.md --pdf-engine=pdflatex -o directional.pdf
pdflatex brief.tex
~~~

This is an AI-assisted research proposal for independent review.
