# Separate six-to-five single-channel test for the cyclic convention

This note uses the [same coordinates and literal sum](theorem.md).
It concerns an extra, explicitly normalized **one-channel**
factorization identity, not the maximal-cut positivity inequalities.
It is not a claim that the identity follows in the presence of
arbitrary degenerate ground states or other couplings.

In the six-point integral put x=x₁, y=x₂, z=x₃. Use fan
exponents X₁₃=−s, X₁₄=p, X₁₅=q and positive nonfan exponents

    X₂₄=X₃₅=X₄₆=1,    X₂₅=X₃₆=2,    X₂₆=3.

From §2 of the theorem the nonfan product is
(1−x)(1−y)(1−z); for example u₂₄=(1−x)/(1−xy),
u₂₅=(1−xy)/(1−xyz), u₂₆=1−xyz,
u₃₅=(1−xyz)(1−y)/((1−xy)(1−yz)),
u₃₆=(1−yz)/(1−xyz), u₄₆=(1−z)/(1−yz).
Define A₆ by integrating x^(−s−1)y^(p−1)z^(q−1)P₆ over the unit
cube. The corresponding five-point boundary integral has the
same p,q as its fan exponents and the three nonfan exponents
1,2,1 of §3 of the theorem. The ratios starting at index 2 in
the six-point polygon tend to 1 at x=0 and the other nonfan
ratios reduce to the indicated five-point ratios.

**Claim.** For continuous real g with g(0)=g(1)=0, assume for
all positive integers p,q the normalized identity

    lim_{s↑0} (−s) A₆(s,p,q) =
       ∫₀¹∫₀¹ y^(p−1) z^(q−1) P₅(y,z) dy dz.                  (B)

Then g vanishes identically. No endpoint flatness is assumed.

Indeed (−s)x^(−s−1) dx for s<0 is a probability measure on
(0,1) concentrating at 0 as s↑0. The form factors are bounded
and for each 0<y,z<1 the limit at x=0 exists. Dominated
convergence therefore replaces the left side by the same moments
of P₆(0,y,z). Polynomials are dense in continuous functions on
the closed square, so the two bounded densities agree almost
everywhere, and hence everywhere in the open square by continuity
there. In the literal cyclic sum, at x=0 the remaining terms in
log P₆ are

    g(z)+g((1−y)/(1−yz))+g((1−z)/(1−yz)).

In log P₅(y,z) these are accompanied by g(y)+g(1−yz).
Equality therefore gives g(y)+g(1−yz)=0. Sending z↓0
forces g(y)=0 for every 0<y<1.

The distinction between form factors matters. This calculation
uses only the cyclic short chords and does not apply to the
[all-diagonal variant](../gross-all-diagonals-1273/theorem.md),
where the extra terms occur already on the six-point boundary.
In particular, imposing (B) on a nontrivial model described as
factorizing requires checking the exact normalization, intermediate
states and chord convention. No universal identification of such a
model with (B) is asserted.
