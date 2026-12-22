# Simpler isolated cubic A5 construction

Dependency: audited [A5 theorem](A5.md) §§1,3–6. This note replaces §2 with independently reconstructed argument. No new external claim; same tuning and selection proof, independently checked.
## Alternative simpler initial cubic gadget (independently reconstructed)

The whole intersection-forest weighted 5A/3B gadget of §2 can be replaced by **32 isolated pentagons**, one for every element of the 3-cycle conjugacy class (20), one for every element of chosen 5-cycle class (12). These same cycles are an even simpler balanced rank4 selector: on Γ/C3 label profile each 3-cycle fixes fraction α=1/10 and 5-cycle fixes none, while on Γ/C5 each chosen 5-cycle fixes fraction β=1/6 and 3-cycle fixes none, giving 20α=12β=2 and regular zero. This uses no interactions between initial polygons.

For L=5 and normalized count of individual cycle with fixed fraction F, ordinary proper count q A_5−qF, divide by q^5:
\[
Z_F(t)=c(t)-t^4F,\quad c(t)=A_5/q^4,\quad c(0)=1,\quad t=1/q.
\]
Its normalized log is log c(t)+log(1−t^4F/c(t)). The latter expands −t^4F/c−t^8F²/(2c²)−t^{12}F³/(3c³)+... . On desired orbit fraction r of O_a, use F=αr for each of first 20 cycles and F=β(1−r) for last12. The rank4 coefficient is constant; all coefficients through rank11 at most quadratic in r, and rank12 cubic coefficient exactly
\[
-\frac{20\alpha^3-12\beta^3}{3}
=\frac{1/18-1/50}{3}=\frac8{675}>0.
\]
Unlike the original weighted intersection gadget, this uses r itself rather than R=1−r for positive cubic. Rank8 quadratic need not cancel initially; paired helpers cancel it at that rank. Since normalized logs add on disjoint union, no cross terms need analysis. The same conjugacy-complete 32-pentagon marked module and covariance signs from §4 supply both quadratic signs; unary cycles of lengths≥6 supply both linear signs. After integer scaling and tuning as before, achieve C(r³−r) rank12 and kill all earlier variable coefficients. All initial selectors reward exactly2 per desired label, 0 on regular; all later paired helpers reward2 per module for both desired types, and unary cycles lengths≥6 do not change the rank4 score. One involution four-cycle and long generator/bridge/collar completion unchanged. Thus the same nonquasipolynomial A5 result follows with a simpler purely isolated starting cubic gadget and no intersection counts. All mark conditional formulas and borrowing identical to audited previous proof.
