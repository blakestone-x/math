# Sharp Hermitian tournament eigenvalues

**Sahoo's Conjecture 9.3 holds.** Every tournament on n vertices has largest eigenvalue of J−I+iS at most cot(π/(4n))−1, with equality exactly for transitive tournaments.

The proof folds coordinate signs into a common open half-plane, resolving the missing step in Sahoo's variational formulation. It also proves exactness of his global signed-amplitude kernel relaxation.

More generally, with off-diagonal entries w_i w_j(a+i b s_ij), a,b>0, positive vertex weights w_i, and arbitrary real diagonal potentials d_i, the unique extremal value L>max d_i solves

    Σ_i atan[b/(a+(L−d_i)/w_i²)] = atan(b/a).

Every transitive order attains this value and no nontransitive tournament does. At a=0 the equality class is switching-equivalent to transitive. The unweighted skew endpoint and prior transitive spectra are credited.

- [Four-page manuscript](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Numerical diagnostic](check.py) (requires NumPy; not used in the analytic proof)
- [Research record](VERIFICATION.md)
