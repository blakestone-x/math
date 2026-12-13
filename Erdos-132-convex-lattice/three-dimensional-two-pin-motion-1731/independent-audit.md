# Independent check of the two-pin skew-line transfer

**Scope.** Internal mathematical audit, not external peer review or formal verification. This checks the standalone inequality (2), not any application to a power-law bound. I reviewed these SHA-256 inputs:

    166782aba43459aee6a95079b35a376c8642c78c3f16823ccb33b0a772d7d02c  theorem.md
    f343120acc7439d8a029ea1ec48133196d466d38ee8c9b4884ae4af11dbc967f  motions.md
    9f741994295bc4fb14c1f2e9c8659d31c2b713c64a46d2f6c1e01b6819080c9d  verify.py
    fbce96254aaeee3f606d85de0c4351c56b368af6e2c42db4ff53dbbb4e0b840b  replay.txt

**Verdict:** pass, conditional on the explicitly stated geometric hypotheses and standard incidence inputs. No mathematical blocker found.

1. The inverse graphs are distinct, and each pair has at most one coincidence point. The projected real-slope representation can separate the finitely many intercept and intersection differences that matter. The resulting planar rich-point estimate yields the two claimed moments of the small classes; at power 2 the first summand is constant in the dyadic scale, accounting for the logarithm. The large-class total membership bound permits repeated owners: it counts shared indices of distinct classes, not distinct owners.

2. In the three-dimensional representation both labels are recovered from the intercept and direction. At fixed center different inverse values give nonparallel lines that cannot meet for real parameter, so the plane load is at most the number of represented centers. This gives the advertised $2N/u$ even at center zero. I compared with [Sharir–Solomon, Theorem 2, (2)–(3)](https://arxiv.org/pdf/1501.02544v1#page=2): no regulus condition, and the coefficient exponent is at most 3 in the used range $2\le a\le N$. For $N<a$ the crude bound suffices because $u^4\le a$. Either dominant incidence term gives $N\ll a^2/u^4$ after absorbing $N$ for large $u$; bounded $u$ costs only the elementary pair count.

3. The rectangular second moment counts a subset of the input survivors for each fixed triple of frames. For translations, within each fixed linear part the owners are distinct. The short gaps in a subset are still measured in the original order. For rotations, conjugation carries the center to its inverse image and preserves the rotation matrix. In (6) each surviving input and target has only $O(B)$ possible short-gap outputs, each with fewer than $2u$ eligible target indices because $I-U$ is invertible. This genuinely costs $O(BuZ)$, not $O(Bumg)$. Long-gap displacement is fixed per target pair and the first output recovers the input.

4. The two dense-scale bounds rise as $u$ and fall as $u^{-1/3}$; dyadic summation costs a constant multiple of their common value $a^{9/4}B^{3/4}$ at $(a/B)^{1/4}$, even when the meeting point is outside the summation range. The sparse and singleton scales separately cost $O(a^{5/2}+Ba^2)$ before restoring $m$. For the tail $u\ge a^{1/4}$, $a\ge2$, no singletons occur, and the rich-point bound gives total membership $O(a^{3/2})$; the square sum is $O(a^{5/2})$. Pairing with the second small-class moment gives $O(ma^{11/4}\sqrt{\lambda_a})$. The large-source term uses an equal-radius circle count only at nonzero center differences; repeated source matrices have multiplicity at most the large membership at that center. Dividing the resulting bounds by the rectangular lower bound gives (M).

5. For pinning I compared with [Guth–Katz, Proposition 2.2](https://arxiv.org/pdf/1011.4105v3#page=5). Only co-occurring pairs are restricted to $n$ distances, and their energy is bounded by that of all pairs in the layer, adding the square of the size for zero. Dividing the resulting pair bound by the good-row count gives $O(m\sqrt{\nu qL/p})$. The capped first selection preserves average density. Freezing large classes **after** this cap, deletion costs $o(a_1m/L)$ since total memberships are at most $2a_1$. This is small relative to $p_1a_1m$. The second common point cannot equal the forbidden class center. Its preimages in one frozen class are distinct and on a positive-radius circle, so there are at most $t$ survivors there. This does not require persistence of the first pin.

6. Substituting the second layer and its density gives exponents $-(13+3z)/2$ on $p_1$ and $z+3/4$ on $u_2$. The remaining exponent on $u_1$ is $(7+17z)/40$. Both are positive for all five uses. No additional logarithmic loss arises from the density floor or geometric summations.

A fresh run of the Python checker matched the replay exactly: 28 frames, 269 nonsingleton classes, 92 same-center skew pairs, 911 target-scale rows and 51,782 survivors; all exponent checks passed. These are diagnostics, not a replacement for the arguments above.
