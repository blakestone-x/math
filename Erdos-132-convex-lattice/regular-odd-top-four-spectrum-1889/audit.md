# Transfer and independent proof check of the heavy prefix

**PASS.** I am an author of the underlying regular odd polygon
lemma (1887), not of the subsequent top-four classification audited here.
SHA-256 of the reviewed files:

- theorem.md e27bbc1ea5075d824b4f477320a5eb807b53c4ffaf6fa8922a25f7a0888852c8
- verify.py 21df37faacfa6c209376fc7f0c4ca63b7a5a25e674e8e69a053be655eeb63aa5
- replay.txt d3dde6ef516a286407f62d46a92ccb84f354c727cb8d5dddd89d6b9f71c1ad52

Double heaviness indeed forces k≥7, zero first-layer singles and
j+t>k by 1887. The extremal chord cycle is then occupied. Only
active-to-interior pairs can occur strictly between z and one, too
few to be heavy. This puts every new site in K_z. At or above y
but below z the only old contributions are the selected y chords.
The polynomial rationalization for W and the three squared gaps
match the two disk radii. The rational margins separate the next
single-contact minimum strictly above y for k=7 and below for k≥9,
with the next double-contact length strictly lower throughout.

The extra row at k=7 and a>0 corresponds to forcing every second
layer single onto its zero-offset ray simultaneously; a positive
offset gives only one contact at the next level. Below that row the
site-by-site realization covers the full intervals, since every
third-layer choice lies strictly in K_z and no new pair inside
K_1 can add at y. Equality needs j=k and d₄=y, since 2h−2<k+h−2.
For k=7 this forces a=0 and leaves the parity loss when h is even.
For a nonempty positive-offset layer no reflection fixes one of
its sites. Each reflection fixes one possible site in each junction
layer; rotations act freely since k is odd and b−f equals one or two.
The Burnside formulas follow, including the ability to pick both
single offsets at one support.

Cold replay was byte-identical. A separate finite check via permutation
cycle sizes (audit.py) confirmed the optimizing integer families through
k=59 and all 56 families for k=7,9,11 against the dihedral count.
Finite checks do not replace the analytic proof above.
