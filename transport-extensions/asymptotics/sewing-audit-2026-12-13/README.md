# Correction to the run13 standalone sewing lemma

**Correction, 13 December 2026.**  The lemma in
the run-13 standalone `L^1`-only reciprocal sewing lemma
is false as written.  Its tail hypothesis allows an additive error that
vanishes only in `L^1`; this does not prevent a narrow denominator collapse.

## Explicit counterexample

Take the reference `A_n=1` on a fixed interval.  Away from the declared join
neighborhoods, choose a subinterval `I_n` of length `n^-2` and put

\[
 a_n^{new}=n^{-2}\quad\hbox{on }I_n,
 \qquad a_n^{new}=1\quad\hbox{elsewhere}.
\]

Then `d_n=a_n^{new}-A_n` obeys

\[
 \|d_n\|_{L^1}\le n^{-2}\longrightarrow0,             \tag{1}
\]

and it can be zero on every fixed join neighborhood.  Nevertheless

\[
 \int\left|{1\over a_n^{new}}-{1\over A_n}\right|dx
 =n^{-2}(n^2-1)\longrightarrow1.                       \tag{2}
\]

Thus `L^1`-small denominator error does not imply reciprocal convergence.
The missing condition is pointwise control strong enough to preserve a
uniform positive floor.

## Correct inherited lemma

The valid statement is
the stronger run-8 H1--H5 reciprocal lemma.  Its hypothesis H5
requires both

\[
 \operatorname*{ess\,sup}_{\Omega\setminus N_R}|d_{n,h}|
 \le Ce^{-\alpha R}+\sigma_n                              \tag{3}
\]

and

\[
 \int_{\Omega\setminus N_R}|d_{n,h}|
 \le Ce^{-\alpha R}+\sigma_n,                            \tag{4}
\]

with the same `sigma_n->0`, uniformly in inserted length.  Local synthesis
gives the corresponding `L^infinity` control on the join neighborhoods.
Equations (3) and the reference floor imply
`a_n^{new}>=m/2`; only then may (4) be converted into reciprocal convergence.

The quantitative lemma in the quantitative floor-and-sewing lemma
is valid because, in addition to its displayed `L^1` estimate, it explicitly
assumes `|d|<=c_0/2` on the complement and `L^infinity` control on the joins.
It must not be cited as following from `L^1` control alone.

## Are the stronger hypotheses supplied by the finite bridge?

Yes, conditional on the inherited analytic low/high trace and tail estimates.
the run-8 finite bridge/rounding/quadrature construction supplies them as follows.

1. **Bridge cutoff.**  The fixed cutoff error is zero near both joins for
   large cut frequency, is superexponentially small in global `L^1`, and is
   bounded by `F(log4-Y)` globally in `L^infinity`.
2. **Bridge frequency rounding.**  The integer label changes energy but not
   the vertical profile, hence produces no denominator error.
3. **Shifted-high rounding.**  Again only the Fourier label changes; the
   denominator is unchanged.  Unit-log-shell energy makes the energy error
   `O(e^{-Y})` uniformly in `h`.
4. **Finite positive quadrature.**  For prescribed `epsilon_T->0`, use mesh
   width

   \[
   \delta_{T,h}={\epsilon_T\over
   (1+h)(1+\|K'\|_1+\|K'\|_\infty)}.                   \tag{5}
   \]

   Translation estimates give both global `L^1` and global `L^infinity`
   density error at most `epsilon_T`, while a separate energy refinement
   gives energy error at most `epsilon_T`.  The mesh may depend on `h`; the
   list remains finite for every finite `h`.
5. **Analytic tails.**  The inherited component and kernel estimates supply
   the exponential pointwise and integrated errors in (3)--(4).  Adding the
   cutoff and quadrature errors gives `sigma_n->0` in both norms.

Therefore H4--H5 of the valid run8 reciprocal lemma do hold after finite
quadrature.  H1--H3 remain upstream analytic dependencies: the old
denominator floor, common-cut local trace convergence, and one-sided tails.

## Exact claim boundary

- The run13 `L^1`-only standalone lemma is retracted.
- The [public limit proof](../limit.md) paragraph is too compressed to display the necessary
  simultaneous `L^infinity`/`L^1` construction, but its conclusion survives
  when read with the run8 reciprocal lemma and bridge-quadrature repair.
- This is still internal analytic review.  The correction endpoints remain
  conditional on the full correction-limit existence and physical-
  identification theorem until that theorem and its run8 repair receive
  external or formal verification.
- The finite transfer arithmetic is unaffected.  Conditional on the valid
  existence chain and the frozen all-real `alpha=2` theorem, the strongest
  current endpoint
  remains

  \[
  \boxed{c_*>-2.529060670}.
  \]
