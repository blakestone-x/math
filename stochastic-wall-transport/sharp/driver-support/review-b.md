# Fresh adversarial review of the eleven-pair obstruction

Date: 12 December 2026. Internal adversarial review.

## Verdict

**The core `(4,2,2,1,1)` exclusion passes.**  I found no missing collision
type, coefficient-space loophole, support multiplicity error, or failure in
the square-frame energy argument.

I reconstructed the finite census without the candidate's `X/D` split and
without any earlier half-axis implementation.  The independent code uses the
complete set of differences between signed support points.  It reproduced all
shell/support counts, exactly the same three role rows and all 4,032 labelled
survivors.  It also performed 16,128 literal repeated-cross-sum assertions on
the survivors.

The advertised eleven-pair lower bound remains a roll-up: in addition to the
core theorem reviewed here, it depends on the separately archived exclusions
through nine pairs, the other three ten-pair patterns, and the reduction from
the heat-design driver problem to the five-shell frame.  This report does not
silently replace those dependencies.

## 1. Independent complete collision model

For an unsigned support `A`, let `Atilde=+/-A` and define its complete
difference signature

\[
 \Delta(A)=\{[a-a']:a,a'\in\widetilde A,\ a\ne a'\}.
\]

For supports `A,B` on distinct spheres, the signed cross-sum map fails to be
injective precisely when

\[
a+b=a'+b'
\]

for two distinct pairs.  Distinct shell radii imply that neither coordinate
can remain unchanged, and rearrangement gives the nonzero common difference

\[
a-a'=b'-b.
\]

Thus

\[
A\text{ collides with }B
\quad\Longleftrightarrow\quad
\Delta(A)\cap\Delta(B)\ne\varnothing.               \tag{1}
\]

This is a definition-level criterion, not a half-axis proxy.  Moreover

\[
\Delta(A)=X_A\cup D_A.
\]

For distinct spheres `D_A intersect D_B` is empty, since equality of doubled
lines would force equal radii.  Expanding (1) therefore gives exactly the
candidate's three intersections

\[
(X_A\cap X_B)\cup(D_A\cap X_B)\cup(X_A\cap D_B).
\]

This independently verifies that no signed orientation or doubled-line
collision was omitted.

## 2. Independent enumeration

`independent_census.py` differs structurally from the candidate code:

- shell points are generated from nonnegative triples, coordinate
  permutations and sign choices, rather than scanning a signed box;
- every support uses the single complete-difference signature above, with no
  `X/D` classification;
- internally colliding four-line supports are generated from equal signed
  differences rather than shared half-axes;
- every final relation is checked again by literal signed cross-sum lists.

The output is:

| shell | 32 | 33 | 441 | 2466 | 2467 |
|---:|---:|---:|---:|---:|---:|
| antipodal lines | 6 | 24 | 135 | 360 | 84 |
| two-line supports | 15 | 276 | 9,045 | 64,620 | 3,486 |
| internally colliding four-line supports | 3 | 54 | 2,013 | 11,409 | 393 |

Exactly these role rows survive:

| four shell | singles | doubles | required double attachments | count |
|---:|---:|---:|---:|---:|
| 33 | 32, 2467 | 441, 2466 | both to 32 | 2,016 |
| 441 | 32, 2467 | 33, 2466 | both to 32 | 1,008 |
| 2466 | 32, 2467 | 33, 441 | both to 32 | 1,008 |

Every survivor has four-to-single collision mask `(True,False)`: the
four-line support collides with shell 32 and not shell 2467.  The total is
4,032.  The first labelled survivor agrees exactly with the candidate output,
despite the different generation and collision representation.

The candidate manifest passed, and a fresh candidate replay matched its frozen
transcript byte for byte.

## 3. Necessity audit

The five conditions enumerated by the census are genuinely necessary.

### 3.1 Each support line contributes a real two-plane

At frequency `2p`, constant norm isolates `c_p dot c_p=0`.  Writing
`c_p=a+ib` gives

\[
|a|=|b|>0,\qquad a\cdot b=0.
\]

Thus every nonzero antipodal line has a two-dimensional real cosine--sine
coefficient plane.  Zero coefficients have already been deleted from the
support count.

### 3.2 A two-line shell has coefficient dimension four

For two distinct equal-radius lines, a collision using only three lines would
have, after signs, `2p=q+r`.  Strict convexity of the Euclidean sphere forces
`p=q=r`, so no nondegenerate three-line collision exists.  The sum and
difference convolution coefficients therefore isolate both
`c_p dot c_q=0` and `c_p dot conjugate(c_q)=0`.  These two complex equations
make the two real coefficient planes mutually orthogonal.  Hence the double
has dimension exactly four.

This closes a possible support-multiplicity loophole: a two-line support cannot
secretly occupy only three real dimensions.

### 3.3 The four-line support needs a four-distinct-line collision

Absent such a collision, every cross-plane convolution term is isolated.  A
three-line alternative is impossible by the same midpoint argument, so all
four real two-planes would be mutually orthogonal and require eight target
dimensions.  The internal-four census therefore tests a necessary condition,
not an extra assumption.

### 3.4 Cross-shell dimension necessities

If two distinct-shell supports do not collide, every cross-convolution term is
isolated.  Using both a frequency and its negative-conjugate counterpart shows
that all four real cosine--sine inner products vanish, so the complete real
coefficient spaces are orthogonal.

It follows that:

1. each four-dimensional double must collide with at least one of the two
   mutually orthogonal single planes;
2. the two doubles must collide, since orthogonal four-spaces cannot fit in
   `R^6`;
3. the four-line map must collide with each double, or its coefficient space
   would lie in a two-dimensional complement;
4. the four-line map must collide with at least one single for the same
   reason.

The last two uses of dimension two are valid because a constant-norm
positive-eigenvalue trigonometric map in a fixed real plane has one support
line.  After identifying the plane with `C`, its Laurent polynomial `h`
satisfies `h h*=1`; a Laurent unit is a constant times a monomial.  Hence a
four-line support cannot have coefficient dimension at most two.

The independent enumeration implements exactly these existential necessities.
Assignments merely select one witnessed single collision for each double; if
a double collided with both, at least one assignment would still enumerate it.
Thus the attachment device causes no false negative.

## 4. High-shell separation

Against a single line `q`, collision of a support `A` means

\[
2q=\pm p\pm r
\]

for two lines on the shell of `A`.  Therefore

\[
|q|\le (|p|+|r|)/2=\sqrt{t_A}.
\]

Every surviving role has single shells 32 and 2467; all other shell radii are
strictly below 2467.  Consequently none of the other four maps can collide
with the shell-2467 single.  By the complete collision lemma, every one of
their real coefficient spaces lies in the fixed four-space `E=Q_perp`, where
`Q` is the exactly two-dimensional coefficient plane of the high single.

The four remaining maps are pointwise orthonormal in a four-dimensional fixed
space, so they form a basis of `E` at every point.  No hidden normal derivative
component is possible.

## 5. Independent square-frame energy audit

For a pointwise orthonormal basis `G_1,...,G_4` of fixed `E`, define

\[
\omega^a_{ij}=G_i\cdot\partial_aG_j.
\]

Differentiating orthonormality makes each connection matrix skew-symmetric,
and completeness of the basis gives

\[
\partial_aG_j=\sum_i\omega^a_{ij}G_i.
\]

Therefore, with

\[
w_{ij}=\int\sum_a(\omega^a_{ij})^2=w_{ji}\ge0,
\]

the eigenvalue identity and unit norm imply

\[
t_j=\int|\nabla G_j|^2=\sum_{i\ne j}w_{ij}.          \tag{2}
\]

Thus each eigenvalue is a nonnegative weighted graph degree.  Summing the
other three degrees includes every edge incident to `j` once and adds twice
the nonnegative edges among the other vertices.  Hence

\[
t_j\le\sum_{i\ne j}t_i.                             \tag{3}
\]

For the four maps in `Q_perp`, the eigenvalues are always

\[
32,33,441,2466.
\]

Equation (3) at the last vertex would require

\[
2466\le32+33+441=506,
\]

which is impossible.  This argument uses the square four-frame only after the
fixed-complement conclusion has been established; it is not incorrectly
applied to the original five-frame in `R^6`.

## 6. Claim boundaries and residual dependencies

- Passed: the self-contained theorem excluding multiplicity pattern
  `(4,2,2,1,1)` for the stated five shells in six real target dimensions.
- Passed: completeness of the corrected collision relation and the 4,032-row
  finite census.
- Passed: high-single complement and energy-polygon contradiction.
- Not re-established by this report: the earlier exclusions of all patterns
  through nine pairs and the other three ten-pair patterns.  They remain named
  dependencies of the eleven-pair roll-up.
- Not claimed: impossibility of six drivers with eleven or more pairs, frame
  existence, optimizer support necessity, or external peer review.

## Files and reproduction

- `independent_census.py`: independent complete-difference implementation.
- `independent-output.txt`: frozen output from that implementation.

Commands run:

```
python3 -B run5/driver-eleven-adversary/independent_census.py
cd run5/driver-eleven-public-candidate
sha256sum -c manifest.sha256
python3 -B census.py > replay.txt
cmp replay.txt census-output.txt
```

All exited zero.

