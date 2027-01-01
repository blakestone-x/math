# Powers can erase every required state: a counterexample to the finite-state hierarchy power conjecture

Blake Stone — January 1, 2027

## 1. Exact named conjecture

Calude, Salomaa, and Roblot [1, Conjecture 6.1, printed p.46], and their expanded journal article [2, Conjecture 11, printed p.49], conjecture that if a binary word \(w\) requires at least \(m\) states for its shortest description under their standard finite-state encoding \(S_0\), then every positive power \(w^k\) still requires at least \(m\) states. In the later notation, for \(w\in L_{=m}\) they assert \(w^k\notin L_{\le m-1}\) for every \(k\ge1\).

This conjecture is false, uniformly across every nonempty binary word: infinitely many explicit powers always have a shortest description with just one state, and every shortest description of those powers uses exactly one state. Since the source itself proves that some words require more than one state, the counterexample already follows from their unbounded hierarchy theorem. Our preceding exact strict-hierarchy result [P] supplies such words at every prescribed state level, yielding a full state-collapse statement from every \(m\ge2\).

## 2. Exact cost at certain powers

Recall that a machine in the source is a deterministic transducer with \(s\ge1\) labeled states, two input transitions per state, all states final and no final output. Under the literal standard encoding, its description cost with input \(p\) is
\[
 4s+2\sum_e |w_e|+
 2\sum_{e\ {\rm nonloop}}|\operatorname{bin}(j_e)|+|p|, \tag{1}
\]
where \(w_e\) is the transition output word and \(j_e\) the destination label. The source's Eq.(2) and the encoding-length calculation on printed p.44 in [1] give exactly these coefficients: each output contributes \(2|w_e|+2\), with zero destination cost for a self-loop, and \(2|\operatorname{bin}(j_e)|\) for any other transition.

**Theorem.** Let \(w\) be any nonempty binary word of length \(n\). For every integer \(q\ge1\), put
\[
                            k=2nq^2.
\]
Then
\[
                      C^{S_0}(w^k)=4+4nq, \tag{2}
\]
and every shortest description of \(w^k\) uses exactly one state.

**Proof.** The word \(w^k\) has length \(N=nk=2n^2q^2>0\). Consider any description \((T,p)\) with \(s\) states. Let \(a=\max_e |w_e|\) be the maximum transition output length. Since the total output is nonempty, \(a\ge1\). The machine emits at most \(a\) bits per input symbol, so \(|p|a\ge N\). Its output dictionary contributes at least \(2a\) bits to (1), and all destination costs are nonnegative. Thus
\[
 \begin{aligned}
 |c(T)|+|p|
 &\ge 4s+2a+\frac{N}{a}\\
 &=4s+2a+\frac{2(nq)^2}{a}\\
 &\ge4s+4nq .
 \end{aligned} \tag{3}
\]
The last inequality is the arithmetic-geometric mean inequality, or the identity
\(2a+2(nq)^2/a-4nq=2(a-nq)^2/a\ge0\).

To attain equality with \(s=1\), use the one-state machine whose 0 self-loop emits \(w^q\) and whose 1 self-loop emits the empty word. Its standard code has length \(4+2nq\). On input \(0^{2nq}\) it emits exactly
\[
                      (w^q)^{2nq}=w^{2nq^2}
\]
and its input length is \(2nq\). The cost is \(4+4nq\), proving (2).

If \(s>1\), (3) gives a strictly larger cost. Therefore every shortest description has one state. \(\square\)

The argument needs neither primitivity of \(w\) nor distinct cyclic rotations. The power sequence is explicit for every nonempty word, not merely for words chosen to enforce a hierarchy level. It also gives an exact cost, not only an asymptotic upper bound.

## 3. Full counterexamples at every higher state level

The source's Theorem 4.1 in [1] and Theorem 5 in [2] establish words not in \(L_{\le1}\), indeed an unbounded hierarchy of optimum state counts. Such a word is nonempty (the empty word has a shortest one-state description), and because its optimum description exists it belongs to \(L_{=m}\) for some \(m\ge2\). Applying the theorem with \(q=1\) gives \(w^{2|w|}\in L_{=1}\subseteq L_{\le m-1}\), directly contradicting their power conjecture.

Both stronger quantifiers now follow from the preceding exact standard-hierarchy theorem [P]. For every prescribed \(m\ge2\), take its explicit polynomial-length witness \(w=x_{m,L}\) from [P, Theorem]. Every shortest description of \(w\) has exactly \(m\) states. Yet every power
\[
                         w^{\,2|w|q^2},\qquad q=1,2,\ldots,
\]
has every shortest description of state size exactly one. Thus the possible drop in required state count is unbounded, and occurs at infinitely many power exponents for each of the chosen words. In particular the single power \(2|w|\) already gives a polynomial power exponent in the explicit compressed witness parameter \(m\).

No claim is made that every sufficiently high power has a one-state optimum, that all fixed small exponents can cause such a drop, or that the statement extends to arbitrary computable machine encodings. It uses the exact linear output-length coefficient and state overhead of the standard source encoding.

## References

[1] Cristian S. Calude, Kai Salomaa, Tania K. Roblot, *Finite-State Complexity and the Size of Transducers*, DCFS 2010, EPTCS 31, 38–47, arXiv:1008.1667v1, https://arxiv.org/pdf/1008.1667 . Actual standard encoding Section 2 Eq.(2), Section 3 description length and state hierarchy, Theorem 4.1, and Conjecture 6.1 at printed p.46.

[2] Same authors, *State-Size Hierarchy for Finite-State Complexity*, International Journal of Foundations of Computer Science 23 (2012), 37–50, DOI 10.1142/S0129054112400035, https://www.cs.auckland.ac.nz/~cristian/crispapers/statesize_hierarchy.pdf . Actual Theorem 5 and Conjecture 11 (printed p.49), which uses \(w\in L_{=m}\).

[P] Blake Stone, *Every level of the standard finite-state description hierarchy is strict*, January 1, 2027. Immutable source https://github.com/blakestone-x/math/blob/293ae72c8e450be3841efbe39c8367e56ae584be/Theoretical-Computer-Science/CaludeSalomaaRoblot-StandardFiniteStateComplexity-StrictEveryStateLevel-ExactOptimalDescriptions-20270101/paper.md . Exact all-state standard encoding witnesses from that proof supply the stronger universal-\(m\) conclusion in Section 3. The elementary power theorem in Section 2 is self-contained and the source's already existing unboundedness theorem alone suffices for disproving their conjecture.

The scoped current and historical screen found no matching standard-encoding power resolution. No first general finite-state encoding or elementary output-length inequality claim is made.