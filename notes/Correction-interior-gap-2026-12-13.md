# Discarded interior terms strictly improve the correction bound · 13 December 2026

[Proof](../transport-correction/interior-gap/Correction-Interior-Gap.pdf) · [Editable source](../transport-correction/interior-gap/Correction-Interior-Gap.tex) · [Review record](../transport-correction/interior-gap/README.md)

**Status.** Internally reviewed proof proposal. A fresh reconstruction and a
separate adversarial review passed after correcting the radius domain.
External specialist review and formal verification remain outstanding.

The direct two-wall weight method for the bounded correction discards
nonnegative frequency-dependent terms. On every compact interval $J$
strictly inside the certified optimal weight's central affine arc, those
terms have a uniform positive spectral gap:

\[
\inf_{k\ge1}\ \inf_{\substack{w\in H^2_0(0,1)\\\int_Jw^2=1}}
\left(\frac{E_k(w)}8-\int_0^1H_a^2w^2\,dz\right)>0.
\]

The infimum covers every real $k\ge1$, hence all periodic radii whose
squares are integer sums of squares. The proof separates bounded radii from
$k\to\infty$. Bounded radii are excluded by subtracting the two inward
operators; at high radius a compact cutoff and the exact identity

\[
\|v''-k^2v\|_2^2
=\|v''\|_2^2+2k^2\|v'\|_2^2+k^4\|v\|_2^2
\]

contradict unit mass on $J$.

Summing the gap over all profiles adds a strictly positive interior
potential to the pointwise minimization. Under the existing limiting-
constant framework this proves

\[
\boxed{c_*>\mathcal B(a_{\mathrm{opt}}),}
\]

so the discarded terms rigorously break the proven optimum of the direct
weight class.

The gain is not quantified. Consequently this result does **not** improve
the current displayed decimal endpoint $c_*>-2.581853$, and it does not
close the gap to $-2.445$. A certified lower bound for the compact-interior
spectral constant is the next numerical proof target.
