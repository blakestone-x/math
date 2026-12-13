# Independent internal audit: rotational energy

**PASS**, scoped to the standalone theorem. Files checked (SHA-256):

```
74c94c5b1c80016129088489e1cda29212d807ac6d79c30bcc2c282228291c56  theorem.md
4279d66f699fe9e874e58e40eab8caf167c6a3f2c8ecac1962490ba8ab149184  verify.py
a9bd785b74145e6c503ec9923985a2e7eb28f5800a0d48026cb7326e65edb557  replay.txt
```

I checked both support estimates, including ties. At fixed block
sum and left parity the ranges nest in the requisite weak order:
each outer pair compares through the intermediate pair with just
one endpoint extended. Thus tied boundary ranks cause no extra
cost in the widths. A difference of two blocks still gives an
index gap at least b even at a short last block. In the rotation
support, two parity-matched entries with both indices different
give a nonzero dot product of prescribed sign from the cone.
If the cosine vanishes this is impossible; entries sharing a
coordinate are comparable, so the chain estimate still applies.

The dyadic contradiction loses only a logarithm; ordered pairs
away from the center give one rotation each when radii agree.
Thus t−δ≤τ. The retained triple count at a layer is unchanged
in exponent after dropping neighboring blocks and trimming widths
to twice their average or more. For a fixed rotation, target and
anchor blocks admit at most b² triples. The resulting average
width has exponent a+δ. Counting records must return to the
unrotated input block; summing the rotation support over both
block indices gives the stated average record count without a
bound on each input block's number of images.

The half-angle parametrization omits no chosen rotation. The
determinant enters with positive sign, and the leading coefficient
is the squared length of the sum. For a horizontal graph the same
coefficient recovery still works. The two candidate squared radii
of x, with a double root counted only once if present, cost at
most twice the local anchor-circle cap; the nonzero anchor gives
the other site uniquely. Excluding the center also prevents a
single ordered pair at zero from supporting arbitrary rotations.

I checked [Sharir–Zahl, Definition 3.1 and equation (3)](https://arxiv.org/pdf/1604.07877v1#page=13).
The coefficient family lies in a fixed projective linear space
of dimension three, degree one, and the distinct affine graphs
are irreducible and have no shared component. The incidence
powers are 6/11 and 9/11+ε. Applying them to nested weight
levels gives the multiplicity cost H^(2/11) after bounding
the ε factor separately. Similarly the 2/3 term costs H^(1/3).
Concavity over the block cells uses only the aggregate count.

Recomputing the first two exponent differences after multiplying
by 3 and 11 gives γ−t+5δ and 2a+2γ−5t+17δ+22ε. Substitution
t=e+2δ and δ≤τ−e yields the claimed first two bounds; the
linear costs give γ−a+2δ and −e−δ. One sufficiently small
fixed positive ε works on the supposed violating subsequence.
At the displayed parameters the three nonzero terms in the
maximum are 919/2000, 173/400 and 103/250.

Cold replay with `python3 -B verify.py` matched replay.txt,
including 25,764 evaluations, 13,870 weighted record checks
and 600 rational ledgers. These are consistency checks, not a
substitute for the asymptotic proof. No transfer to another
problem or exponent is certified by this review.
