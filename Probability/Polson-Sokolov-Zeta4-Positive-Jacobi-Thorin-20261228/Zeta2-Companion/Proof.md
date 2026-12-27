# Apéry ζ(2) sign issue: positive Thorin representation after exact alternate-level contraction

This is a concise addendum to the prior-derived ζ(4) portion of Polson–Sokolov Open Problem30.5, using its identical general positive continued-fraction construction, not an independent new named problem. Exact dependency: Polson-Sokolov-Langlands-OpenProblem30-5-Zeta4-Positive-Jacobi-Thorin-Measure-Exact-EvenContraction-CohenRhinSorokinZudilin-PriorDerived-Editorial-20261228.md, 10483B SHA1feea6dbeba970f11d79af8232d03eaf33fe9ce12ff4251647110dfab30a4bd2.

Source actual book v1.4.0 Ch30 remark on sign pattern, https://github.com/VadimSokolov/langlands/blob/v1.4.0/book/chapters/ch_zeta.tex lines970–981, recalls

ζ(2)/5 = 1/[b_0+c_1/(b_1+c_2/(b_2+...))],
b_n=11n²+11n+3, c_n=n⁴.

The authors correctly identify an indefinite real symmetric tridiagonal model with alternating-sign diagonal retaining every original recurrence level. They note that its spectral measure has both negative and positive support, unlike their positive ζ(3) Jacobi measure; the indefinite measure itself is not a Thorin measure. They do not state a universal impossibility theorem. We show that after a standard contraction of alternate levels the same exact scalar ζ(2)/5 has a positive Jacobi/Thorin interpretation, so the sign pattern is not an obstruction at the level of existence of a positive contracted representation. This does not invalidate their original uncontracted spectral calculation.

Set d_n=n². On even levels j=0,1,... define the form

q(x)=Σ b_{2j}|x_j|²+Σ |d_{2j+1}x_j−d_{2j+2}x_{j+1}|²/b_{2j+1}.

Here q≈Σ (j+1)²|x_j|² because b_n≈(n+1)², d_n≈n². Its closed form on the weighted ℓ² domain has compact inclusion and q≥3||x||². After alternating-sign gauge, the resulting selfadjoint Jacobi matrix J_2 has diagonal

B_j=b_{2j}+ (2j)^4/b_{2j−1}+(2j+1)^4/b_{2j+1},

omitting the first fraction at j=0, and offdiagonal

A_{j+1}=(2j+1)²(2j+2)²/b_{2j+1}>0.

Thus B_0=3+1/25=76/25 and A_1=4/25. By the finite Schur complement identity of the dependency note, the inverse at e_0 of the leading (N+1) block equals the original continued fraction truncated at its odd last index 2N+1. The form-core variational identity then gives (e_0,J_2^-1 e_0)=ζ(2)/5. This is an explicit alternate-level realization, not a made-up positive scalar multiple of the identity.

Compact resolvent and positive offdiagonal imply simple spectrum Λ_k≥3 with positive spectral weights W_k at e_0 summing to one, and ∫x μ_2(dx)=B_0. Therefore μ_2 is a probability Thorin measure and Y_2=Σ G_{W_k}/Λ_k has mean ζ(2)/5, with exact GGC transform exp[−∫log(1+s/x) μ_2(dx)]. All steps follow from the same general positive-fraction theorem and require no new assumption. The classical Apéry ζ(2) fraction, continued fraction contraction (DLMF1.12.23 https://dlmf.nist.gov/1.12), and the source indefinite model are credited as prior. The contribution is the specific positive contracted alternative; no claim that the indefinite and positive spectral measures agree as distributions or that the two original recurrence sign patterns disappear on their literal uncontracted levels.
