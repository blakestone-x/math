# Independent audit: reciprocal sewing and finite bridge quantifiers

**Date:** 13 December 2026  
**Status:** two internal audits agree; no external review or formal verification.

## Verdict

1. The run-13 sewing lemma with only an \(L^1\) error remainder is false.
   Exact replay is in [`check_counterexample.py`](check_counterexample.py).
2. The older H1--H5 reciprocal lemma is logically valid.  Its pointwise
   tail hypothesis H5(a), not its integral hypothesis H5(b), transfers the
   reference floor to the constructed denominator.  H5(b) then transfers
   denominator convergence to reciprocal convergence.
3. The finite positive bridge quadrature has the correct order of
   quantifiers to supply both additive \(L^\infty\) and \(L^1\) construction
   errors uniformly in insertion length.  The finite list and its
   cardinality may depend on each finite insertion length.
4. Therefore the false L1-only lemma does not by itself destroy
   correction-limit existence.  The existence proof survives **conditional
   on** H1--H5: in particular the inherited denominator floor, local trace
   theorem, and pointwise plus integral analytic tail estimates must all be
   established.  This audit does not independently reprove those upstream
   inputs.

## Exact counterexample to the weak lemma

Let \(A_n=1\), let \(\delta_n=1/n\), and on a measurable interval of length
\(\delta_n\) set \(a_n^{\rm new}=\delta_n^2\), leaving it equal to one
elsewhere.  Then

\[
 \|a_n^{\rm new}-A_n\|_1
 =\delta_n(1-\delta_n^2)<\delta_n\longrightarrow0,
\]

but

\[
 \left\|\frac1{a_n^{\rm new}}-\frac1{A_n}\right\|_1
 =\delta_n(\delta_n^{-2}-1)=n-\frac1n\longrightarrow\infty.
\]

Thus no proof may infer a denominator floor from vanishing \(L^1\) error
alone.

## Proof-assistant-ready strong theorem

Use a fixed measure space for each \(n,h\), a reference denominator
\(A_{n,h}\), a constructed denominator \(a_{n,h}=A_{n,h}+d_{n,h}\), and
join neighborhoods \(N_R(n,h)\).  The essential quantifiers are:

* There are \(m,C,\alpha>0\) and \(\sigma_n\downarrow0\) such that
  \(A_{n,h}\ge m\) almost everywhere for every sufficiently large \(n\)
  and every real \(h\ge0\).
* For every fixed finite \(R\ge1\),

  \[
  \lim_{n\to\infty}\sup_{h\ge0}
  \|d_{n,h}\|_{L^\infty(N_R(n,h))}=0.
  \]

* For every \(R\ge1\), every sufficiently large \(n\) (the threshold may
  depend on \(R\)), and every \(h\ge0\),

  \[
  \|d_{n,h}\|_{L^\infty(N_R^c)}
  \le Ce^{-\alpha R}+\sigma_n,
  \qquad
  \|d_{n,h}\|_{L^1(N_R^c)}
  \le Ce^{-\alpha R}+\sigma_n.
  \]

* The join neighborhoods have measure at most \(4R\), including when they
  overlap.

Then

\[
 \lim_{n\to\infty}\sup_{h\ge0}
 \left\|a_{n,h}^{-1}-A_{n,h}^{-1}\right\|_1=0.
\]

The proof order is mandatory.  Given \(\varepsilon>0\), first choose
\(R\) so \(Ce^{-\alpha R}<m/4\) and the desired integral tolerance.  Then
choose \(n\) uniformly for every \(h\) so that the join error and
\(\sigma_n\) are small.  The pointwise estimates give
\(a_{n,h}\ge m/2\) globally; the join measure bound and the complement
\(L^1\) estimate give \(\|d_{n,h}\|_1=o(1)\); finally

\[
 |a_{n,h}^{-1}-A_{n,h}^{-1}|
 \le 2m^{-2}|d_{n,h}|.
\]

Choosing \(n\) before \(R\), or allowing the error threshold to depend on
\(h\), would not prove the required uniform conclusion.

## Local trace quantifiers

The strong lemma derives the join estimate from the following form, which
is suitable for formalization:

* For every finite \(R\), the old denominator and both translated traces
  converge uniformly on \([-R,R]\).
* There are uniform one-sided exponential majorants for the two traces.
* The bridge synthesis error tends to zero locally uniformly at both joins,
  after taking a supremum over all \(h\ge0\).

The key translated-trace statement is

\[
 \forall W<\infty:\quad
 \lim_{n\to\infty}\sup_{h\ge0}\sup_{|s|\le W}
 |H_n(s-h)-F(s-h)|=0,
\]

and analogously for \(L_n(s+h)-(1-F(s+h))\).  It follows by choosing a
fixed tail cutoff first, using local convergence on the remaining compact
interval, and using the exponential majorant beyond the cutoff.  It does
not require a subsequence classification of \(h\).

## Finite positive quadrature quantifiers

Let \(\epsilon_T\downarrow0\).  The construction asserts

\[
 \forall T\ge T_0\;\forall h\in[0,\infty)
 \;\exists\text{ a finite admissible list }\mathcal L_{T,h}
\]

whose density errors satisfy global \(L^1\) and \(L^\infty\) bounds at most
\(\epsilon_T\), and whose energy error is at most \(\epsilon_T\).  The list
is obtained by splitting all frequency-rounding jumps and using mesh

\[
 \delta_{T,h}=\frac{\epsilon_T}
 {(1+h)(1+\|K'\|_1+\|K'\|_\infty)}.
\]

For each finite \(h\) there are finitely many jumps and a finite partition.
The estimates are

\[
 \|B_{T,h}^{\rm fin}-B_{T,h}\|_p
 \le \|K'\|_p h\delta_{T,h}\le\epsilon_T,
 \qquad p\in\{1,\infty\},
\]

and energy oscillation at most \(\epsilon_T/(1+h)\) integrates to at most
\(\epsilon_T\).  No single list, uniform list cardinality, or uniform mesh
independent of \(h\) is asserted or needed.  Because the variational
problem takes an infimum separately for every \(T+h\), this dependence on
\(h\) is admissible.

Cutoff error separately has both a global \(L^1\) bound and a global
pointwise bound tending to zero with the cut position.  Horizontal
frequency rounding changes no density.  These are exactly the two modes of
control that the false L1-only statement had conflated.

## Formal dependencies still open

For a complete correction-limit proof, a proof assistant would still need:

1. the old/reference denominator floor H1 with constants independent of
   \(n,h\);
2. compact local convergence of the denominator and low/high traces H2;
3. one-sided exponential trace bounds H3;
4. exact kernel partition identities at both joins;
5. the bridge cutoff, rounding, and positive quadrature estimates H4;
6. analytic pointwise **and** integral tails H5, with constants independent
   of \(h\).

Items 1--3 and the analytic part of item 6 are inherited claims, not proved
by the finite quadrature.  Accordingly the strongest justified conclusion
is conditional survival, not an unconditional new proof of limit existence.
