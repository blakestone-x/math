# Strict dimension gap at $B=1000$

**Status, 12 December 2026:** proposed computer-assisted theorem, internally
reconstructed and adversarially checked. This package has not been externally
peer reviewed and is not a formal proof-assistant development.

For the height-one periodic slab with horizontal periods $2\pi$, let
$N_d(B)$ be the maximal vertical heat flux in total dimension $d$ under the
normalized total gradient-energy constraint $B^2$, in the covariance model
with mean conductivity $I+\frac12\sum_j u_j\otimes u_j$. The modes are
smooth, no-slip and incompressible. Dimension includes the vertical
coordinate.

## Proposed theorem

$$\boxed{N_3(1000)<N_4(1000).}$$

The exact certificates prove
$$
N_3(1000)\le
\frac{162586108254348571461102941104483865000000000000}
{598344195242200878039679215153788860362487249}
<271.726725
$$
and
$$
271.726982\le
\frac{5000000000000000000000000}
{18400822603157160215809}
\le N_4(1000).
$$
Their exact difference is the positive rational
$$
\frac{2840485030255555373484030242017398490348959041578215000000000000}
{11010025392280570878951302354087983457166367345117077809020850719441}
=0.000257990779226\ldots .
$$
This concerns the fixed periodic covariance problem, not a change to the
geometry of a physical device.

## Proof certificate

The four-dimensional lower bound is a physical cubic-Hermite trial using
vectors
$$
(5,2,2),(4,22),(16,61),(99,111),(159,276),(403,607),(1375,1417),
$$
with squared radii
$33,500,3977,22122,101457,530858,3898514$. The checker rounds each modal
panel energy upward, bounds reciprocal conductivity with exact Bernstein
data, and inverts the rational resistance upper bound.

The three-dimensional upper bound is a positive step-function dual built
from planar squared radii
$$32,34,485,3866,21640,100570,530180,3898161.$$
For every shell $t=x^2+y^2>0$, the checker proves
$$
\int_0^1g^2w^2\le
\int_0^1\left(tw^2+2(w')^2+t^{-1}(w'')^2\right)
$$
for every clamped profile $w$. Exact endpoint-chord tests cover blocks,
failed blocks are subdivided, the two-square criterion filters unresolved
leaves, and the positive mass term handles the tail beyond $176710557$.
The dual Cauchy--Schwarz inequality gives the stated upper bound.

All proof decisions in certify.py use integers or Fraction. Decimal output
is diagnostic only. The “lower 3” line is an unused primal diagnostic for
the family from which the dual was constructed.

## Reproduction

Use Python 3.10 or later with assertions enabled:

    sha256sum -c SHA256SUMS
    python3 -B certify.py
    python3 -B audits/independent_planar.py
    python3 -B audits/independent_primal.py
    python3 -B audits/adversarial_reconstruction.py

Expected output is in certificate.txt and audits/transcript.txt.

| File | Role |
|---|---|
| certify.py | Exact primary comparison and strict rational chain |
| verify_core.py | Local-form and cubic-Hermite routines |
| dim3-1000.json | Integer planar-dual data |
| dim4-1000.json | Integer physical four-dimensional trial |
| audits/independent_planar.py | Direct-search audit of unresolved two-square shells |
| audits/independent_primal.py | Direct rational reconstruction of the primal bound |
| audits/adversarial_reconstruction.py | Separate Gram-matrix and scalar-elimination replay |

The independent primal audit does not import verify_core.py. The adversarial
planar replay regenerates the Hermite matrices and reimplements the local
form and elimination. The second planar audit directly searches for
$x^2+y^2$ on unresolved leaves instead of using factorization.

The package does not prove unique optimizer supports, exact optimum values,
or a minimum driver count. The analytic reduction, chord argument and tail
are exact mathematical arguments embodied in code, not proof-assistant
lemmas. External specialist review remains outstanding.
