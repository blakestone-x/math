# Independent reconstruction of the last ten-pair obstruction

## Verdict

An independent clean census and analytic reconstruction excludes the last
ten-pair multiplicity pattern
\[
 (4,2,2,1,1)
\]
for six-driver frames on shells
\(\{32,33,441,2466,2467\}\).

Combined with the separately reproduced exclusions in `certificate.py`, this
strengthens the internal support bound to:

> Every six-driver realization on the five B=100 shells, if one exists,
> uses at least eleven antipodal Fourier pairs.

This remains an internally reviewed result and does not prove \(M\ge7\).

## Clean census specification

The script imports only the independently rebuilt signed-difference engine,
not the theory-candidate implementation. A cross-support collision is
tested by intersection of full signed-difference sets.

A four-pair constant-norm field in \(\mathbb R^6\) must have a nonzero
internal Fourier-sum collision. Otherwise its four real coefficient planes
would be mutually orthogonal, requiring eight target dimensions. The
census constructs every four-line support containing two distinct
decompositions of the same nonzero signed sum. The exact counts are
\[
\begin{array}{c|rrrrr}
\text{shell}&32&33&441&2466&2467\\
\hline
\text{internally active four-supports}&3&54&2013&11409&393.
\end{array}
\]

Each two-pair field has a four-dimensional coefficient space. It attaches
to exactly one of the two single planes, by the no-sum property and target
dimension. The four-pair coefficient space has dimension at least three: a
positive-eigenvalue constant-norm field in a fixed two-plane is single-pair.
Therefore the four-pair support must collide with each double support, and the
two double supports must collide with one another.

The exact census tests every choice of:

- two single shells;
- one four-pair shell and an internally active support;
- the two remaining double shells;
- one of four assignments of the doubles to the singles;
- every attached double support;
- every required complete signed-difference collision.

Only three roles survive these necessary collision tests:

| single shells | four shell | double shells | candidates |
|---|---:|---|---:|
| 32, 2467 | 33 | 441, 2466 | 24 |
| 32, 2467 | 441 | 33, 2466 | 12 |
| 32, 2467 | 2466 | 33, 441 | 12 |

In every candidate, both double fields attach to the shell-32 single.

## Energy-polygon lemma

Let \(E_1,\ldots,E_d\) be a pointwise orthonormal frame of a fixed real
\(d\)-space, with
\(-\Delta E_i=\lambda_iE_i\). Define the connection coefficients
\[
 a_{ji}^\alpha=E_j\cdot\partial_\alpha E_i.
\]
They are skew in \(i,j\). Since the frame is complete,
\[
 \partial_\alpha E_i=\sum_j a_{ji}^\alpha E_j.
\]
The unit-eigenmap identity gives
\[
 \lambda_i=|\nabla E_i|^2
 =\sum_{j\ne i}w_{ij},
 \qquad
 w_{ij}=\sum_\alpha(a_{ji}^\alpha)^2=w_{ji}\ge0.       \tag{1}
\]
Thus the eigenvalues are the weighted degrees of an undirected graph. For
every \(i\),
\[
 \lambda_i\le\sum_{j\ne i}\lambda_j.                  \tag{2}
\]
Indeed, the sum on the right contains every edge incident to \(i\) once
and every edge among the remaining vertices twice. This is the energy
polygon inequality.

## Excluding the three census roles

In every surviving role the shell-2467 single has larger frequency than
the four-pair and both double fields. None of those lower-shell supports can
collide with its single frequency: a difference of two vectors on shell
\(t<2467\) has length at most \(2\sqrt t<2\sqrt{2467}\).
Their coefficient spaces are therefore orthogonal to the fixed plane of
the shell-2467 single.

The shell-32 single, the four-pair field and the two double fields are four
pointwise orthonormal maps taking values in that fixed four-dimensional
orthogonal complement. Their shells are exactly
\[
 32, 33, 441, 2466.
\]
The energy polygon inequality fails:
\[
 2466>32+33+441=506.
\]
Hence none of the 48 collision candidates can be realized.

## Reproduction and limitations

Run:

    python run5/independent-fourpair/independent_fourpair.py

The script asserts the internal-support counts, the three raw role counts,
zero survivors after the fixed-complement filter, and the numerical
energy-polygon inequality using exact integers.

The argument is a Fourier-support lower bound in target dimension six. It
does not exclude supports with eleven or more pairs and does not establish
a driver lower bound. The coefficient-dimension-at-least-four lemma, census
completeness, and energy-polygon argument require independent referee
reconstruction before the stronger \(\ge11\) statement is promoted.
