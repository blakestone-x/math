# Adversarial audit of the nine-shell 1/80000 reserve

Date: 13 December 2026. Internal review; external review remains pending.

## Verdict

**Pass.** The `1/80000` multiplier reserve is independently certified and
strictly supersedes the earlier `1/40000` upper bound for the same integer
witness.

The exact multiplier is

\[
 \lambda=\frac{18108629635041}{3200000000000000000000}.
\]

The independent monomial-bubble replay obtains

\[
U_3=
\frac{58257937876823474153945993285803569510771964129594023607988}
{214401178564933891465512923434616375103875498261190682875}
=271.723962838102495982490967776\ldots.
\]

Together with the explicit physical four-dimensional lower certificate

\[
L_4=\frac{5000000000000000000000000}{18400822603157160215809},
\]

this gives

\[
L_4-U_3=
\frac{11912727490414185339989820950028653755327771119029122624994653447965103717708}
{3945158052681169988772327951826835581973181544314855083238301155594935080570875}
=0.003019581809230221642055354884\ldots.
\]

Safe compact statements are `N3(1000)<271.723963` and
`N4(1000)-N3(1000)>0.00301958`.

## Independent spectral replay

The replay uses the same hash-pinned integer witness but not the primary local
form implementation. It uses raw monomial moments, monomial bubbles, nearest
rounding with a diagonal reserve, left-first scalar elimination, and the
sharper Legendre triangle pointwise bound. Its separately implemented
sum-of-two-squares interval traversal made 1,802 local-form calls and checked
18 admissible terminal leaves directly; none failed.

The independent triangle tail cutoff is 176,712,464. The primary Bernstein
bound gives cutoff 176,712,507. Above the independent cutoff,
`m lambda>||H||_infinity^2`, so the mass term is nonnegative and the full
infinite tail is automatic. The slight difference between cutoffs is expected:
the two implementations use different valid pointwise bounds for `H`.

Shell `3601=1^2+60^2` is physical and also passes an explicit singleton form
test. All proof decisions use integers or exact fractions. Floating conversion
is unnecessary for the certificate and is used above only to display decimals.

Witness SHA-256:
`746c5b8144213e0084fd25557b59c626cb0e2916b58e7f06badac81ed09ecf28`.

The code and transcript are `independent_replay_80000.py` and
`independent_replay_80000.txt` in this directory.

## Claim boundary

The certificate proves the strict optimum comparison and the displayed upper
bound. It does not by itself prove that all nine generating shells are
necessary, unique, or a minimum-support/driver realization.
