# 1930 independent final audit — PASS

general_132_persistent_2125/one_v1:
theorem.md 38561b90e3321657f0fc8868221ed5d5a3c7b41cbb71cec409f4afb8fcb63836
verify.py c360aee0c62f18cbbb9ac57296f9e4be328b485cd0726ddeda601daf3e162c59
replay.txt 66e1977225ad5a1bf84238734ff10fafab404a391008584a348652ec9b3b54af

Cold python3 -B verify.py passed byte-for-byte against replay.txt:
nine identities, opposite-single strict margin 1357/125000, 20517
chains and 251 full, distinct exact-field counts [1,8,10,2] at
k=2 and [1,11,12,4,8,1] at k=3. I reconstructed the following
analytic checks separately.

1. A cut's closed half-lens excludes two other sites separated
by at least one on that side. Thus each cut crosses PQ and each
disjoint unit chord, giving a coordinatewise monotone list of cut
pairs using every index on the two sides. Only the four exposed
end contacts can occur, and a noncut B-site has at most one
unit partner. Richness saturates every independent upper bound
including c−1 cut pairs, so no unsupported sites remain. The
chain begins at the two first indices and ends at the last.
2. F is strictly increasing separately over the unsigned box
(except a possible zero derivative at the origin). Its symmetric
endpoint gives D≤sqrt(3), angle bounds [λ,ω], and the singleton
rules. Strict B-normals put singles consecutively on the two arcs.
Pinned order from P,Q counts at most two targets per endpoint
at fixed subunit distance even with the singles included: cut
vertices decrease strictly up to the near arc, then G continues
the decrease, with zero handled separately. At D=sqrt(3) both
cut lists have size one; the farthest B distance from a single is
strictly below its opposite mixed distance by the cosine identity.
At least one single exists since n≥5.
3. The endpoint square derivatives, F(z,z) and G(z) bounds give
m≤m_* and m<.7, validating the sector argument. For opposite
singles the horizontal lower bound at ω−δ is m only when the
two signed angles agree at ±λ and their common side is singleton.
There is at most one such pair at D<sqrt(3). Then D≥sqrt(2)
and the internal-parameter spacing contradiction excludes mixed
minimum pairs at strict inequality. Equality gives precisely
two lower cut endpoints by the angular span, both full arcs,
and n=7 with three nondiameter levels.
4. The integer ledger h−e≥3 forces two mixed minima at opposite
parameters on one arc forming a minimum side. The positive root
of the equilateral equation gives z=λ. A missing sign would
force h=3 and all minimum sides, stepping to the missing sign
anyway. The nonsingleton cubic bound and single exception in the
side steps yield 3λ and four singles. For singleton upper the
integer k and all step multiples follow by summing the arcs,
including the exceptional step. At k=3 all four nondiameter
lengths are distinct and n≤10; n=10 forces both arcs complete
and the claimed fifth distinct length.
5. In the remaining cases complex separation gives the lower
bound using |u+v|/2, not the individual angles. The nonsingleton
average-angle bound uses the distinct endpoint chord ≥m, and
for the singleton only the two first steps violate the ordinary
angle bound, giving a strictly shorter length. Thus opposite
singles do not realize r. Other B-pairs at r admit unit normals
with difference ≤1+r and the displayed strict sector bound; the
three-sum argument excludes longer skips, and a two-step chord
with single middle is too long. There are ≤c such skips and ≤1
side, hence ≤b+1 pairs after adding mixed contributions.

No hidden support or matching hypothesis needed. Scope is unique
diameter at n≥5 only; no claim on multiple diameters.
