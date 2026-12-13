# Near-exponential correction rate for stochastic wall transport

The internally reviewed supplement
[`transport-correction/action-rate`](../transport-correction/action-rate/README.md)
proves

\[
P(T)=4T+C_*+O(e^{-cT/\log T})
\]

for the unrestricted finite-list clamped-profile action.  Its exact
fixed-budget consequence is

\[
\frac{B^2/2}{M(B)}=32U(U+2)+O(e^{-cU/\log U}),\qquad
Ue^U=e^{C_*/4-1}\frac{B^2}{32}.
\]

This sharpens the earlier `O(1/T)` action remainder and determines the next
`1/T` coefficient in the physical square-root flux once `C_*` is known.
Two structurally different proofs agree, a hostile reconstruction passed
after two scope clarifications, and exact algebraic checks are included.
The rate is not claimed sharp, `C_*` is not numerically improved here, and
the work remains internally reviewed rather than externally peer reviewed.
