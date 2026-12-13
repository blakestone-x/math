# Hermite continuation, reciprocal sewing correction and the last total-twelve rank role

**13 December 2026 (US Central) · internal review only**

This checkpoint records two theorem-level advances in their stated scopes and one correction to a private proof simplification. No claim here has received external specialist review, proof-assistant verification or priority confirmation.

## 1. Universal Hermite-complementarity continuation

The [standalone theorem](../transport-correction/hermite-complementarity/README.md) proves the continuum bridge used by the coefficient-two heat certificate. Cubic Hermite interpolation is used only for exact nodal traces; the clamped remainder is controlled analytically. On interior cells the completion uses

\[
\gamma=1+\eta^2\min(C,0),\qquad
q(p+v)\ge q(p)-\frac{\eta^2}{4\gamma}\|-4tp''+2Cp\|_2^2.
\]

On wall cells the exact estimate

\[
\int_0^h \frac{v^2}{z^2}\,dz\le \frac{h^2}{6}\int_0^h(v'')^2\,dz
\]

gives the singular coefficient (1-\frac43th^2). Continuation is performed on the uncompleted fixed product space, where the minimum of zero and an affine mass is concave; no affine-Schur assertion is used. A fresh referee checked negative-mass branches, the wall terms, zero nodal traces, density and equality with the production matrices. This discharges the previously listed universal Hermite-complementarity dependency of the coefficient-two certificate, subject to its separate finite endpoint and potential-envelope obligations.

## 2. Reciprocal-sewing correction

The [sewing audit](../transport-extensions/asymptotics/sewing-audit-2026-12-13/README.md) retracts a private run-13 lemma that tried to pass from denominator convergence in (L^1) alone to reciprocal convergence. A denominator equal to (n^{-2}) on a set of measure (n^{-1}) has denominator error tending to zero but reciprocal error (n-1/n\to\infty).

The public correction-limit conclusion is not withdrawn. It survives conditionally through the stronger run-8 H1--H5 lemma, whose tail hypothesis requires simultaneous (L^\infty) and (L^1) control. The finite positive bridge quadrature supplies both, uniformly in the inserted length, with a mesh allowed to depend on each finite length. The remaining inherited obligations are the reference floor, common-cut trace convergence and one-sided analytic tails. Thus the current correction enclosure remains

\[
-2.529060670<c_*<-2.445,
\]

conditional on the repaired existence and physical-identification chain.

## 3. Final enumerated total-support-12 rank-six role

The [exact-support obstruction](../stochastic-wall-transport/sharp/driver-support/total-twelve-final/README.md) eliminates the remaining rank-six role on shells (32,2466,33,441,2467) with multiplicities (1,1,2,4,4). Collision-free Fourier relations force a fixed (2+2+2) coefficient-space splitting. Projection onto the two single planes produces real scalar carriers on shells 1 and 409. A Laurent-domain determinant argument gives (d^2+a^2=1), while the distinct positive shells make that identity impossible.

A fresh referee and a hostile reconstruction independently checked (P\perp Q), every shell shift, nonvanishing of the residual component and the unique doubled frequencies. Together with the prior partition replays, every enumerated total-support-12 role is now excluded in rank six. This is **not** a global seven-driver lower bound: a support-minimality reduction or treatment of all larger-support patterns is still required.

## Best next questions

1. Prove a support-minimality theorem reducing any rank-six five-shell frame to total support 12, or construct a larger-support counterexample.
2. Formalize the universal Hermite theorem and the strong H1--H5 reciprocal sewing lemma.
3. Reprove the inherited denominator floor, common-cut trace theorem and one-sided tails with all constants uniform in insertion length.
