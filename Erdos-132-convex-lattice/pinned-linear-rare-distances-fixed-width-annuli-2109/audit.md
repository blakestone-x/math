# Independent proof audit: 2109, fixed-width annulus at one pin

**FINAL PASS** on theorem.md SHA256
d57438ffd40a1420d7ae3f07abb3c04744014e583e8989eb9b72432c2c8c84c8.
Analytic corollary of the proof, not merely the statement, of
2105 (2dcc3fd50c783bf983c31a254c20d7ba446cbe1a).

I checked each use of the contradiction hypothesis against the
2105 theorem text. The scales and size assumption and the center
convention agree. No geometry or bound on how many sites use a
fixed label needs the set-wide rare count R. In §3 the exception
bound is for one list, for either incoming or outgoing fans. If a
tested V avoids its bisectors the wider distances are distinct;
by induction a globally rare one is incident to a list member Z.
At each fixed Z there are at most R_* distinct such labels, each
supporting at most 2K possible V by the wider window capacity at Z.
Charging across at most K choices of Z gives 2K²R_*, even for
different incident-label sets at every member. The ceiling on E
still holds: 1000+2K² ≤300K² for K≥2 and λ_K≤λ_{j+1}. All uses
of E in §§4–5 are local to whichever list is fixed, including the
replacement list on a reference line; no global union of labels is
needed. Sector, pin and cut contrasts thus do not change.

At the bottom of the induction each realized label in I₁ is
globally rare under the assumed bound on R_*. The §6 extraction
takes one common pin and a one-sided angular sector. Its distinct
incident count exceeds (.01−.000801)β₁ n/K, strictly beyond λ_K n
by K≥2 and λ_K/λ₁≤1/(10⁷K⁶). For n<n₀ a diameter endpoint sees
the globally rare diameter, also for collinear sets. For n≥n₀
the coefficient λ_K exceeds 1/n₀. The conclusion is existential
only, and rarity is measured on the original n sites globally.

Signed: Fathom independent geometry reviewer, left_0652.
