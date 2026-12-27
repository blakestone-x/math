# Independent argument for the cycle characterization

This is a blind derivation before reading the new proof. The original finite-height reconstruction proof suggested the clipped residual and dyadic weights, but the residual test here uses pointwise open conditions with a free scalar phase.

## Necessity

Extend the pullbacks of unit dual vectors to unit measures \(\alpha_b\) on the countable compactum. For a fixed open-ball \(x\) choose a common lift \(H_x\) of norm at most one. The measures form a separable family for variation norm. In the finite-dimensional \(c_0\) case they are relatively compact in variation norm. Indeed on a subsequence take limits coordinatewise and on the finite-dimensional unit sphere of the \(b\)'s. The \(\ell_1\) limit has norm at most one by Fatou and restricts to the pullback of the limiting unit vector by bounded convergence against each \(c_0\) vector, hence has norm exactly one. Coordinate convergence and convergence of the \(\ell_1\) norms imply norm convergence.

Fix small \(\eta\) relative to \(\epsilon\). Near any measure in variation norm choose finitely many positive masses \(q_k\le|\alpha_b(k)|\) on a common set \(J\) with total \(Q>1-\eta^2\), and branches of the arguments of the nonzero coefficients differing from fixed angles by at most \(1/100\). We may use patches of diameter \(1/10\) in \(b\), countably many in general, finitely many in the relatively compact case, applying the same construction to all points of the closure. For \(\zeta_b=\phi(bx)\) and \(u_k=\phi(\alpha_b(k))H_x(k)/\zeta_b\), we have
\[
\sum_k|\alpha_b(k)|u_k=1-g_b,\qquad
\sum_k|\alpha_b(k)||u_k-1|^2\le2g_b .
\]
For sufficiently small patch threshold \(g_b\le\gamma\) all \(u_k\) on \(J\) lie within \(1/100\) of one. Using \(|\operatorname{Arg} u-\Im u|\le C|1-u|^2\) there, cancellation of the total imaginary part and Cauchy–Schwarz for the discarded mass give
\[
\left|Q^{-1}\sum_{J}q_k\operatorname{Arg}u_k\right|
\le C(\eta\sqrt{g_b}+g_b).
\]
Subtract for \(b,b'\) with a common bridge. The differences of the chosen coefficient phases and of the \(u\)-angles are small and the principal angle of \(b'x/bx\) is small, so the identity modulo \(2\pi\) is exact. The edge angle is thus the difference of the averages of the coefficient arguments plus an error bounded by \(\epsilon(\sqrt{g_b}+\sqrt{g_{b'}})\). Sum around a cycle.

## Potentials and one residual step

Every patch with cycle constant \(\epsilon\) admits unit phases \(a(b),h(x)\) with
\[
 |a(b)h(x)-\phi(bx)|\le\epsilon\sqrt{g_b}
\]
for all bridges with \(g_b\le\gamma\), including those incident only on one \(b\). Use a directed edge \(b\to b'\) for each bridge with cost \(\operatorname{Arg}(b'x/bx)+\epsilon(\sqrt{g_b}+\sqrt{g_{b'}})\). In each connected component take an infimum path potential from a reference vertex. It is finite by using any path back, and the reverse edges give the other inequality. For each bridge the real intervals around the adjusted arguments with radii \(\epsilon\sqrt{g_b}\) intersect pairwise and hence jointly, using a common argument branch on the incident values, possible by the diameter bound and shrinking \(\gamma\) to \(\le1/4\). This proves the assertion.

At step \(j\ge1\) take the compact metric space \(P\) equal to the closure of the used parameters \(y=(b,(\alpha_i,k_i)_{i<j})\) in the product of the weak-star unit ball, circles and previous countable compact label spaces. For each fixed open-ball \(x\) write \(w_i=\alpha_i H_i(x)(k_i)\) and
\[
 M=2^{j-1},\qquad r=M b(x)-\sum_{i<j}2^{j-1-i}w_i.
\]
Assume \(|r|\le1\), inherited on the closure by continuity. Put \(g=1-|b(x)|>0\). The new output \(w=\alpha h(x)\) with unit scalar \(\alpha\) and \(|h(x)|\le1\) should satisfy the open conditions
\[
 |2r-w|<(2|r|-1)_+ +\min(g/4,2^{-j}),\qquad |w|<2|r|+2^{-j}.
\]
For fixed \(x\) these are open in the parameters and the new phase. We show that for every prescribed open phase arc one can cover \(P\) by projections of countably many compact sets in \(P\times\) arc, each equipped with a single function \(h(x)\) for which the tests hold throughout that compact set for all \(x\).

For sufficiently small \(g\), put \(\zeta=\phi(b(x))\). By the equality defining \(r\),
\[
 (1-\Re \bar\zeta r)+\sum_{i<j}2^{j-1-i}(1-\Re\bar\zeta w_i)=Mg .
\]
Consequently \(r,w_i\) are all within \(O_j(\sqrt g)\) of \(\zeta\) and have moduli \(1-O_j(g)\). Expanding the angles at \(\zeta\) and using the exact imaginary-part identity gives
\[
 \phi(r)=\zeta^M\prod_{i<j}\overline{\phi(w_i)}^{\,2^{j-1-i}}+O_j(g).
\]
Replace \(\zeta\) by the patch predictor \(a(b)h_P(x)\), with cycle constant small enough in terms of \(j\). This gives a unit output \(w\) within \(M\epsilon\sqrt g+C_jg\) of \(\phi(r)\). Since
\[
 |2r-w|^2=(2|r|-1)^2+2|r|\,|w-\phi(r)|^2
\]
and \(|r|\ge3/4\) at small \(g\), this satisfies the two tests with half the allowed additive tolerances after shrinking the patch threshold. The output separates into a phase depending only on the parameters and a function of \(x\) fixed once the patch and tuple of previous labels are fixed. Indeed the argument of \(\alpha_i H_i(x)(k_i)\) separates whenever it is nonzero, guaranteed in this regime.

Within each patch fix the countably many possible previous label tuples in turn. Refine into countably many sets where \(b\) is norm close, the previous phases are close and the new scalar is close, with tolerances as small as needed in terms of \(j,\gamma\). Shift each new group by a constant phase compensated by the opposite phase on its function so that all new scalars lie in a closed subarc of the prescribed open arc. At a representative \(y_0\), use the common separated phase function on \(x\)'s with \(g(y_0,x)\le\gamma/2\). All parameters in this group have \(g\le\gamma\) there. On all other \(x\)'s use \(\operatorname{clip}(2r(y_0,x))/\alpha(y_0)\). Here \(g(y,x)>\gamma/4\), hence sufficiently fine norm and phase tolerances give the two tests with half the additive allowances uniformly. Points of \(P\) with \(\|b\|<1\) may instead be grouped by a countable positive lower bound on \(1-\|b\|\) and treated only by clipping. Taking closures of the resulting graphs in \(P\times\mathbb T\) preserves the tests strictly at each open-ball \(x\), since half the additive allowance suffices and \(g>0\). This proves the covering assertion. In finite dimensions with finite previous labels, use \(P\) over the norm-one sphere itself, which is closed. The assumed finite cover gives finitely many groups by finite norm and phase nets, including after fixing the previous labels.

## Compactification

Take one countable covering by projections \(F_i\) of compact joint sets \(D_i\subset P\times\mathbb T\), with functions \(h_i(x)\). For any prescribed open phase arc each individual \(D_i\) can be replaced by finitely many compact pieces using only phases inside the arc, by subdividing the circle into small closed arcs and rotating each piece by a constant while rotating its output inversely. This is important because the following countable rank must not increase when smaller phase arcs are requested.

Define the derivative on compact subsets \(F\subset P\) by deleting the union of relatively open pieces covered by finitely many \(F_i\)'s. It strictly decreases nonempty compacta by Baire. Iterate from a compact \(F\), intersecting at limits. It becomes empty at a countable successor ordinal by second countability and compactness. We build by induction on this ordinal a countable compact space \(K\) of outputs \(H(x)\in B_{C(K)}\), allowing every \(y\in F\) a label and phase in any prescribed open arc for which the tests hold. This must hold for every prescribed arc at the same induction stage.

The last nonempty derivative \(T\) has a finite covering, by compactness, with finitely many joint pieces in the desired arc as just explained. Use their functions as distinct parent labels. Cover \(F\setminus T\) by compact pieces with positive distance from \(T\), diameters tending to zero and distances tending to zero. This is achieved by finite fine coverings of closed dyadic annuli. Each nonempty piece has strictly smaller rank by monotonicity of the derivative. Assign to it a nearby point of \(T\) and a parent label with allowed phase there. Request the inductive construction on this piece in an open arc about that phase of length tending to zero, still contained in the prescribed arc.

For each \(x\) separately overwrite the entire piece's outputs at \(x\) by the parent value if the parent value passes the open tests for all parameters in the piece with any allowed phase in the requested subarc. All sufficiently late pieces assigned to any one parent pass this condition, by compactness of the parent's joint set and openness for fixed \(x\). The overwrite is constant on a whole compact piece of labels, preserving continuity there, and does not invalidate the inductively chosen labels and phases. Attach to each parent the one-point compactification of the sum of the pieces assigned to it, the added point being the parent. Taking a finite union gives the desired countable compactum, continuous at the added points by eventual exact equality for each \(x\). If \(T=F\) the finite construction alone suffices.

## End of the recurrence

Choose such an output for each used parameter and retain only the closure of used labels. The new residual \(r_j=2r-w\) has gap to one at least \(g/2\) by induction. When \(|r|>1/2\), its gap is at least \(2(1-|r|)-g/4\ge(3/2)(1-|r|)\). When \(|r|\le1/2\), the new modulus is at most \(2^{-j}\) and at most \(1/4\). Thus for every fixed open-ball \(x\), the bound \(g\ge1-\|x\|\) gives uniform decay of \(r_j\) over all original \(b\). The second test gives uniform decay of \(H_j(x)\) on the remaining compact labels. On the one-point compactification of their sum these functions concatenate continuously, with value zero at infinity. The measures \(\sum_{j\ge1}2^{-j}\alpha_j\delta_{k_j}\) have variation at most one and recover every evaluation by telescoping. The preimage of the canonical isometric copy of \(X\) under the resulting contraction to \(\ell_\infty(S_{X^*})\) maps onto \(X\) with the metric quotient norm, by lifting the open ball. With finite labels at every stage the outputs lie in \(c_0\).
