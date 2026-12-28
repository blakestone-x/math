# Harmonic extension and Cauchy representations of operator Lipschitz functions

**28 December 2026** · [15-page manuscript](paper.pdf) · [Editable source](paper.tex) · [Internal review](reviews/README.md) · [Lean coverage](formal/README.md) · [Handoff](HANDOFF.md) · [Program guide](../../Morgenshtern-Candes-Sharp-Positive-Superresolution-20261226/FINDINGS.md)

**Status** · Proposed negative answers to [Aleksandrov and Peller, §3.8, p. 70](https://arxiv.org/pdf/1611.01593v1#page=70) and [§3.9, p. 72](https://arxiv.org/pdf/1611.01593v1#page=72). Written proofs, pending specialist evaluation. No claim of priority or full formal verification.

## What goes wrong inside the disk

Suppose a function on a circle responds in a controlled way when we move the eigenvalues **and** rotate the eigenvectors of a unitary matrix. Fill the disk by solving the steady heat equation with these boundary values. Must the resulting temperature have the same kind of stability for normal matrices?

The proposed answer is **no**, even for real values with continuous first derivatives throughout the closed disk. The failure is already visible along the last part of a single radius. The mechanism is that many thin boundary regions can contribute to the same inward slope. With positive contributions even ordinary slopes can grow without bound. By arranging cancellations one can make the slopes go to zero, yet their oscillations still amplify matrix perturbations.

The [2026 extension paper](http://ftp.pdmi.ras.ru/pub/publicat/znsl/v559/p005.pdf), Theorems 3.2 and 4.5, shows that some operator Lipschitz extension always exists for circle data. Here we study the specific harmonic extension. The 2026 question on p. 6 concerning arbitrary subsets of the plane remains separate.

## Quantitative statements

Write $P$ for Poisson extension. Assume boundary operator Lipschitz seminorm at most one. For normal contractions of size $N$ at unnormalized Schatten $p$ distance at most $h$, put $s=h/N^{1/p}$, $L=1+\log(1/s)$ and $\ell=1+\log L$. For $s$ sufficiently small and $1\le p\le\infty$, the sharp worst-case orders of the output distance are

| Assumptions | Sharp order |
|---|---|
| Boundary condition only | $hL/\ell$ |
| Also $Pf$ scalar Lipschitz with constant at most one | $h\min\{\max(p,p'),1+\log N,\ell\}$ |

Here $p'$ is conjugate to $p$. Operator norm also allows unrestricted Hilbert spaces. A fixed real $C^1$ boundary example works for each row for all parameters. A third example has $C^1$ harmonic extension and fails operator Lipschitzness on every terminal subinterval of a radius. There is a compactly supported real-line counterpart.

## A second obstruction

Can every commutator Lipschitz function be represented as a modified Cauchy integral with the uniform inverse-square measure bound, allowing an affine term? For the circle and line, poles on **both** sides must be allowed. Such data force bounded variation of the normal difference quotient of a bounded function's Poisson extension. A convergent series of rational functions violates that condition while converging even in commutator Lipschitz norm. The examples have analytic extensions with continuous derivative.

For a full analytic family the paper characterizes representability, commutator Lipschitzness, and distance to the represented subspace up to absolute constants on four domains. On the circle take closures in boundary operator Lipschitz norm modulo constants. The following four classes are strictly increasing after closure. Every successive quotient contains a complemented copy of $\ell^\infty/c_0$.

1. Functions satisfying the measure condition.
2. Functions with operator Lipschitz harmonic extension.
3. Functions with scalar Lipschitz harmonic extension.
4. All operator Lipschitz functions on the circle.

## How to check the arguments

* [Symmetric second differences](scales.tex) and [normal matrices](upper.tex) give the upper bounds. The Hilbert matrix test controls the ordered sizes of all symmetric second differences at a common point. Keeping an entire matrix of partial sums together avoids paying an extra triangular truncation factor.
* [Geometric shells](shells.tex) and [oscillating slopes](oscillation.tex) prove the lower bounds. The sign test has two trace pairings for opposite sides of $p=2$.
* [Variation](cauchy.tex), [analytic model](model.tex), [closed subspaces](quotients.tex), [sampling maps](middle.tex) and [distance](distance.tex) prove the representation and quotient results.
* [Primary sources and prior results](reviews/harmonic-prior.md) distinguish these questions from earlier sufficient conditions. [Separate research on unrestricted extensions](reviews/extension-cycle.md) includes a finite dual criterion.

Run here with Python 3, latexmk, pdfLaTeX, Poppler and the [specified Lean environment](formal/README.md).

```bash
set -euo pipefail
python3 -B verify.py | diff -u checks.txt -
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
out=$(mktemp -d)
latexmk -pdf -halt-on-error -outdir="$out" paper.tex
diff -u <(pdftotext -layout paper.pdf -) <(pdftotext -layout "$out/paper.pdf" -)
```

[Exact checks](verify.py) cover finite Hilbert pairings, 4,554 depth identities, the two alternating trace pairings through size 24, and 51 poles at 48 sample depths. The [receipt](formal/receipt.txt) audits 11 Lean declarations, including a conditional contradiction for the sampled integral. These checks leave the operator and harmonic analysis to the written proof.
