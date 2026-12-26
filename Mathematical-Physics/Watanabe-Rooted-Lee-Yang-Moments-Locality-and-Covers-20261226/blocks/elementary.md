# An independent route to first-zero monotonicity

The [multiplier theorem](multipliers.md) contains ordinary first-zero
monotonicity under bond increases as a special case. The proof can
also avoid invoking that special case as input. In particular it
does not need cumulant monotonicity or [W, Lemma 3.10]. Here are
the details to use it as an independent proof.

1. The only general Lee–Yang inputs needed are the open and strict
closed polydisc assertions, simplicity at ordinary torus zeros,
and the phase derivative of a pinned ordinary sum. These use only
the Lee–Yang theorem, pinning and the implicit function theorem.
The first ordinary zero exists by Section 2 of multipliers.md.
It decreases strictly with any angle on a connected positive graph,
by [W, Lemmas 2.13–2.16] and their proofs, using this existence
argument in place of the bound from [W, Theorem 2.10].
For disconnected graphs use the minimum over the marked components.

2. Use a minimal counterexample to the weak multiplier theorem
with the fewest vertices, then the fewest edges, then the smallest
support. Disconnected ordinary graphs are allowed as there.
Thus the weak theorem is already known for all smaller vertex
sets. If $C$ is a connected component attaining the ordinary first
zero and $R$ is a nonempty proper subset with some positive angle,
zero all angles outside $R$. Integrating the other spins now
gives the ordinary weight of $C[R]$ times a Lee–Yang multiplier.
This follows by taking all edges of $C$ outside $C[R]$ and
summing out the spins off $R$ at zero field, using the elementary
closure facts of multipliers.md. The multiplier is positive.
The induction hypothesis on $R$ gives
$$
 t_C(y)\ \le\ t_C(y\,\mathbf 1_R)\ \le\ t_{C[R]}(y|_R) .
$$
The first inequality is strict when any erased angle was positive.
No comparison in the couplings has been used.

3. At a pre-first-zero angle vector $z\ge0$ on any ordinary
connected graph $X$, the imaginary magnetization
$M_{X,k}(z)=-\partial_{z_k}\log F_X(z)$ is nonnegative,
strictly positive when any angle is positive. Indeed, it is
$\tan\psi_k$, where $\psi_k$ is the phase of the sum pinned
at $k$ including the field there. That phase increases along
the ray to $z$ by the one-site activity argument. More explicitly,
on removing $k$, each remaining component acquires real fields
given by the incident couplings, strictly positive somewhere
in that component. Every site has strictly positive phase
derivative by strict closed-polydisc nonvanishing, as in the
corner argument of gluing.md. Thus the phase starts at zero
and lies below $\pi/2$ before the first zero. For disconnected
graphs use the component of $k$, with value zero if unmarked.

4. Take $i,j$ as in Section 1 of general.md, and $X=C-i$.
Step 2 places the surviving angles strictly before the first
zero of every marked induced subgraph of $X$. The opposite-field
identity [W, Lemma 2.24] is a direct expansion with no monotonicity
input. For the nonnegative real fields $r$ coming from pinning $i$,
it says
$$
 |Z_X(r+iy)|^2=\sum_{U\subseteq V(X)} c_U F_{X-U}(y)^2,
 \qquad c_U\ge0,\qquad c_\varnothing=1 .
$$
As a check on this identity, in common and difference spins
expand the difference-spin bonds and the real-field terms
in ordinary power series, keep the difference components
touching a positive real-field power, and restore all series
on their complement. Summation over signs in the kept
components gives a nonnegative coefficient by parity.
Taking $-\tfrac12\partial_{y_j}\log$ of the identity expresses
$\operatorname{Im}\langle\sigma_j\rangle_{X,r+iy}$ as a
nonnegative weighted average of the imaginary magnetizations
of $X-U$, with a strictly positive weight on $X$ itself.
Step 3 and the choice of $j$ give strict positivity there.
This proves the required strict bond derivative at the first
zero exactly as in Section 1 of general.md.

5. The [determinant identity](general.md) supplies the sole
remaining phase sign. The rest of the edge proof needs neither
monotonicity theorem, and contracting, deleting or reducing
support always reduces the lexicographic induction parameter.
This closes the induction. The equality argument also uses no
coupling monotonicity in the multiplier formulation.
