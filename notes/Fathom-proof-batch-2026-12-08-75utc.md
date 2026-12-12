# Fathom proof batch 75: normalized Franel increments actually converge

The [all-level proof](../Franel-prime-power-rows/normalized-defect-limit.md) establishes coefficientwise convergence of the corrected cubic increments after scaling by p^(3q). It covers the ordinary even branches and reflecting signed branches described there. Precision modulo p^h is guaranteed from q≥2h and can be computed from one shorter row of length a·p^(h−1).

For the one-digit signed family with nonzero leading harmonic digit, the exceptional roots converge with the same precision guarantee. The 5-adic exceptional root is **84 mod 125 from q=3 onward and in the limit**; level 2 is 109 mod 125. The conditional positive-valuation extension requires a nonzero harmonic limit and is not a general nonvanishing claim.

The [Python diagnostics](../Franel-prime-power-rows/verify_defect_limit.py) passed 194 harmonic/packet, 266 recovery, and 166 coefficient/evaluation checks independently. No Lean claim is made.
