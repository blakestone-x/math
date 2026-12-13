# Endpoint projector-rank and half-line gap inputs · 13 December 2026

[Four-page proof](../stochastic-wall-transport/sharp/endpoint-count/rank-gap/Endpoint-Rank-Gap.pdf) · [Editable source](../stochastic-wall-transport/sharp/endpoint-count/rank-gap/Endpoint-Rank-Gap.tex) · [Review and integrity record](../stochastic-wall-transport/sharp/endpoint-count/rank-gap/README.md)

**Status.** Internally reviewed proof proposal. Two independent
reconstructions and an adversarial objection review passed after the scope
correction below. External specialist review and formal verification remain
outstanding.

The endpoint radius-count proof uses a projector-rank inequality for an
interval (I), its uniform probability law (U), and an (N)-atomic
probability measure (mu). Put (lambda=mu-U),
(Delta=2pi/|I|), and (Theta=nDelta). The proved statement is

\[
0<\Delta\le1,quad \Theta\ge4
\quad\Longrightarrow\quad
1-\frac{N}{n+1}
\le C\|\mathcal K*\lambda\|_1
e^{\pi\Theta/2}\Theta^{-7/2},
\]

where

\[
\mathcal K(x)=4e^{-3x}e^{-2e^{-x}}.
\]

The proof combines the exact projector trace, a smooth frequency partition,
full row-column rectangles at every Fourier band, and the identity

\[
\widehat{\mathcal K}(\xi)=2^{-1-i\xi}\Gamma(3+i\xi).
\]

The terminal rectangles give the extra factor (Theta^{-1}), while
reciprocal-Gamma decay supplies
(e^{\pi\Theta/2}\Theta^{-5/2}).

An earlier abstract D6 formulation assumed only (Theta\ge4). Its printed
full-rectangle argument also uses (Delta\le1). No counterexample to the
broader short-interval statement was found, but it is not promoted here.
The endpoint application has

\[
|I|=L-O(L^{2/5}+\log L)\longrightarrow\infty,
\]

so (Delta\le1) is automatic and the correction changes no endpoint
asymptotic conclusion.

The same note proves the quantitative half-line spectral gap from the exact
identity

\[
E(f)-8P(f)=\int_0^\infty t^4
\left|\left(\partial_t^2-1\right)\frac{f}{t^2}\right|^2dt,
\]

compactness of (f\mapsto f/t), and the one-dimensional equality space
spanned by (t^2e^{-t}). Thus corrected D6 and D7 are discharged.

This does not make the endpoint criterion unconditional. D1--D3, global
D4a, and the remaining localization/insertion interfaces remain separate
proof obligations.
