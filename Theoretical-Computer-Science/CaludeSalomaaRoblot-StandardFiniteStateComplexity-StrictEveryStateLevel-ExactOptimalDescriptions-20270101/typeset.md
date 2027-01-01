# Every level of the standard finite-state description hierarchy is strict

Blake Stone — January 1, 2027

## 1. Old question, exact answer

Calude, Salomaa, and Roblot, *Finite-State Complexity and the Size of Transducers* (DCFS 2010, arXiv:1008.1667), introduce the standard finite-state description encoding \(S_0\), and prove an infinite state-size hierarchy. Their Introduction and Conjecture 4.2 (printed p.44) explicitly leave open whether it is strict at every level; the expanded 2012 journal paper labels the same assertion Conjecture 7 (printed p.46). In their notation \(L_{=m}^{S_0}\) consists of binary words whose shortest finite-state description can be realized with \(m\) states but with no fewer. We answer this question affirmatively for every \(m\), with explicit polynomial-length witnesses. In fact every shortest description of the witnesses below has exactly \(m\) states, a stronger conclusion than just existence of a shortest \(m\)-state description.

The proof does not use an artificially designed alternative encoding. It uses the literal transition-by-transition bit lengths of their standard encoding and a quantitative analysis of any description achieving the constructed upper bound. The main mechanism is that efficient descriptions of several consecutive distinct periodic blocks must eventually devote one separate, repeatedly used self-loop transition to each block. All other transition words have bounded total length and are used only boundedly many times. Counting the actual visited states and their nonloop destination costs then gives the exact optimum.

## 2. Exact encoding and witness

A transducer has a finite nonempty labeled state set \(\{1,\dots,s\}\), start state 1, and for each state two input transitions, labeled 0 and 1; each transition has a destination and an arbitrary finite binary output word (possibly empty). Every state is final. A word is described by a machine and a finite binary input whose concatenated transition outputs equal that word. No final-output word is appended.

We use the exact standard encoding of [1, Section 2, Eq. (2)] and its length identity. If \(w_e\) is the output of transition \(e\) and \(j_e\) is its destination, the description cost is
\[
 \mathcal C(T,p)=4s+2\sum_e |w_e|+
     2\sum_{e\ {\rm nonloop}}|\operatorname{bin}(j_e)|+|p|. \tag{1}
\]
Indeed each of the \(2s\) output encodings has length \(2|w_e|+2\), each non-self-loop destination number contributes twice its binary length, and self-loop destinations contribute zero. This is exactly their self-delimiting output and destination convention, not an asymptotically equivalent replacement. Define
\[
 H(s)=4s+2\sum_{j=2}^{s}|\operatorname{bin}(j)|,\qquad s\ge1. \tag{2}
\]
In particular \(H(1)=4\), and \(H\) is strictly increasing.

**Theorem.** For every integer \(m\ge1\), set
\[
 B=m+1,\quad \ell=2B+3,\quad K=2\ell,\quad
 u_i=1\,0^i\,1\,0^{2B+1-i}\quad(1\le i\le B).
 \tag{3}
\]
Every \(u_i\) has length \(\ell\). Let
\[
 C_0=H(m)+m-1,\quad C=4B+C_0,
 \qquad L\in\ell\mathbb N,\quad
 L>10 C\,[KB+(C_0+2)^2+B]. \tag{4}
\]
The binary word
\[
 x_{m,L}=u_1^{\,2L^2/\ell}\,
          u_2^{\,2L^2/\ell}\cdots
          u_B^{\,2L^2/\ell} \tag{5}
\]
has exact finite-state complexity
\[
                  C^{S_0}(x_{m,L})=4LB+H(m)+m-1 . \tag{6}
\]
Every shortest description uses exactly \(m\) states. In particular
\[
       L_{\le m-1}^{S_0}\subsetneq L_{\le m}^{S_0}
          \quad\hbox{for every }m\ge1,\qquad L_{=m}^{S_0}\ne\varnothing .
\]
Here \(L_{\le0}^{S_0}=\varnothing\) as in their Section 3.

Choosing the least positive multiple of \(\ell\) above the threshold in (4) gives \(L=O(B^3\log^3(B+1))\) and \(|x_{m,L}|=2BL^2=O(B^7\log^6(B+1))\). Thus these are explicit polynomial-length words in the desired state level. This gives a polynomial upper bound on the shortest witness length in [1, Open Problem 1, p.45], not its sharp asymptotic. The comparatively generous threshold is for clarity, not optimality.

### Construction achieving (6)

There are \(m=B-1\) states. At each state \(j<m\), the 0 transition is a self-loop outputting \(u_j^{L/\ell}\), and the 1 transition goes to state \(j+1\) with empty output. At state \(m\), both transitions are self-loops, outputting \(u_m^{L/\ell}\) and \(u_{m+1}^{L/\ell}\), respectively (on input 0 and 1). Thus the \(B\) nonempty output words have length \(L\) each. On the input
\[
       (0^{2L}1)^{m-1}\,0^{2L}\,1^{2L}
\]
the machine outputs (5), including when \(m=1\). The input length is \(2LB+m-1\). The nonloop destinations are exactly \(2,\dots,m\), once each in the transition table, and the machine state cost in (1) is \(H(m)\) plus \(2BL\) for the output labels. This gives the stated cost \(4LB+C_0\).

## 3. Distinct phases and short errors

Call the \(B\) indicated factors in (5) the *phases*, each of length
\[
                             M=2L^2.
\]
We distinguish transition occurrences in the actual input computation from the transition table entries themselves. A nonempty output occurrence is *pure* when it lies wholly within a single phase of the completed word. It is *crossing* otherwise. Endpoints at phase boundaries do not count as crossings unless the output has positive-length portions on both sides. An empty output is allowed anywhere.

The periodic words in (3) have the following useful separation: a substring of length at least \(K=2\ell\) of one phase cannot occur wholly in another phase. Indeed a substring of that length in the repetition of \(u_i\) contains the marker \(1\,0^i\,1\), since a full period and the next start are available in any such window. In the repetition of \(u_j\), the gaps between consecutive ones are either \(j\le B\) or \(2B+1-j\ge B+1\), so \(1\,0^i\,1\) occurs only if \(i=j\). This argument is unchanged at finite-phase endpoints provided the substring fits inside the phase.

Now fix any shortest description \((T,p)\) of (5), with \(s\) states. A shortest description exists because there is a finite upper bound from the construction and only finitely many encoded machine/input pairs of bounded length. By that upper bound and (4),
\[
             \mathcal C(T,p)\le4LB+C_0\le CL. \tag{7}
\]
Consequently every transition word has length at most \(CL\), and the number of input steps is at most \(CL\). The condition \(L>C\) ensures that no output occurrence spans an entire phase, and thus a crossing occurrence meets at most two consecutive phases. The number of crossing occurrences is at most \(B-1\), since the output occurrences partition the final word, and each crossing contains at least one of its \(B-1\) interior phase boundaries strictly in its interior.

For each phase \(i\), let \(a_i\) be the maximum output length of a transition with a nonempty pure occurrence there. Such a transition exists: the outputs crossing phase boundaries cover at most \((B-1)CL\) of its symbols, so its pure output has length at least
\[
               M-(B-1)CL\ge L^2 .
\]
It is produced by at most \(CL\) steps. Therefore
\[
                 L/C\le a_i\le CL.
                 \tag{8}
\]
Put \(a_*=\min_i a_i\). The threshold (4) implies \(a_*>K\). Choose one transition \(e_i\) attaining \(a_i\) for each phase. Their output words are long enough to distinguish the phases; thus these are \(B\) distinct transitions, and a pure occurrence of \(e_i\) cannot appear in any other phase. We call them the dominant transitions (the choice is arbitrary if several attain the maximum).

Let
\[
                 A=\sum_e |w_e|,\qquad
                 E=A-\sum_{i=1}^B a_i .
                 \tag{9}
\]
Here all transition table entries, even unused ones or identical word labels on distinct entries, are counted separately. The quantity \(E\ge0\) is exactly the sum of all other transition output lengths.

We next show that \(E\) is bounded independently of \(L\). For this first estimate call any label of length at least \(K\) *good* if it has a pure occurrence, and *bad* otherwise. Each good long transition has a unique pure phase by the marker separation. A crossing occurrence of a good long transition can contribute fewer than \(K\) symbols to any phase other than that unique phase: otherwise those symbols are a long substring of its label, hence occur in the unique pure phase also, impossible. Since a crossing meets at most two phases, its total contribution outside its assigned phase is at most \(2K\). Every occurrence of a bad long transition is crossing, and thus the total output length from these occurrences is bounded by
\[
       (B-1)\sum_{e\ {\rm bad\ long}}|w_e|
                       \le (B-1)E. \tag{10}
\]
No bad long transition is among the chosen dominant ones, which all have pure occurrences.

Assign every input step except bad-long crossing steps as follows. Assign a good-long occurrence to its unique pure phase, a short pure occurrence to its actual phase, a short crossing occurrence to either adjacent phase, and empty occurrences arbitrarily. Here short means length less than \(K\). Every step assigned to phase \(i\) has output length at most \(a_i\): for a good-long transition this follows by definition of \(a_i\), and for short labels by \(a_i>K\). If \(n_i\) is the number of assigned steps, then
\[
       M\le a_i n_i+\epsilon_i,\qquad
       \sum_i\epsilon_i\le 2K(B-1)+(B-1)E,\quad
       \sum_i n_i\le |p|, \tag{11}
\]
where \(\epsilon_i\) counts symbols of phase \(i\) emitted by an unassigned step or a step assigned to a different phase. Pure assigned outputs contribute no leakage, and crossing leakage is bounded above as explained. This remains true if a good crossing occurrence is assigned to a phase not among the phases it touches: both actual portions then have length below \(K\).

From (9), (11) and \(\sum_i M/a_i\le\sum_i n_i+\sum_i\epsilon_i/a_*\), we obtain
\[
 \begin{aligned}
 2A+|p|
 &\ge \sum_{i=1}^B(2a_i+M/a_i)
      +2E-\frac{2K(B-1)+(B-1)E}{a_*}\\
 &\ge 4LB+E-\frac{2K(B-1)}{a_*}. 
 \end{aligned}\tag{12}
\]
In the last line we used \(a_*\ge B-1\) and, for any positive real \(a\),
\(2a+2L^2/a\ge4L\) by the arithmetic-geometric mean inequality. The last error is below 1 by (4), (8). Since \(2A+|p|\le4LB+C_0\) by (7) with the sharper original upper bound, we have
\[
                          E\le C_0+1 . \tag{13}
\]
In particular every nondominant output word has bounded length. There is no assumption that the number of machine states was bounded beforehand, nor that the machine already had the desired form.

## 4. Dominant transitions must be self-loops

Let \(d_i\) be the total number of occurrences of the chosen transition \(e_i\) in the input, and \(r\) the number of all other input steps. Thus
\[
                       |p|=\sum_i d_i+r.
\]
All occurrences of \(e_i\) are either pure in its phase or crossing. Their total leakage into other phases, summed over all \(B\) chosen transitions, is at most \(2K(B-1)\) by the same marker argument. All nondominant occurrences together emit at most \(Er\) symbols, because each nondominant label has length at most \(E\). Consequently there are nonnegative errors \(\epsilon'_i\) with
\[
          M\le a_i d_i+\epsilon'_i,\qquad
          \sum_i\epsilon'_i\le2K(B-1)+Er . \tag{14}
\]
This bound uses actual output lengths; it does not count the same input step as two independent productive steps.

Exactly as in (12), but now keeping \(r\) separately,
\[
 2A+|p|\ge
  4LB+2E+r-\frac{2K(B-1)+Er}{a_*}. \tag{15}
\]
The explicit threshold (4) and (13) imply \(E/a_*\le1/2\), \(2K(B-1)/a_*<1\). Comparison with the upper bound \(4LB+C_0\) thus gives
\[
                    r\le 2(C_0+1). \tag{16}
\]
Use (13) and (16) again in (15) to see that its last error is strictly below one, since
\[
 \frac{2K(B-1)+(C_0+1)2(C_0+1)}{a_*}
   \le \frac{C[2K(B-1)+2(C_0+1)^2]}{L}<1
\]
by (4). The quantity \(2A+|p|\) is an integer, as is \(4LB+r\). Since \(2E\ge0\), (15) yields the exact integer inequality
\[
                          2A+|p|\ge4LB+r . \tag{17}
\]
This rounding is why the finite encoding problem, rather than only a leading asymptotic state count, can be resolved.

Each chosen \(e_i\) is used many times. By (14)–(16) its output in phase \(i\) has to cover \(M-O_B(1)\) symbols and its label length is at most \(CL\). In particular the explicit threshold gives \(M-\epsilon'_i\ge L^2\), so
\[
                    d_i\ge L/C>r+B. \tag{18}
\]
There are at most \(B-1\) crossing occurrences altogether. Thus \(e_i\) has more than \(r+1\) pure occurrences wholly inside phase \(i\). Suppose \(e_i\) were not a self-loop. Between every pair of successive pure occurrences of the same transition, some additional input transition must return to its starting state. All intermediate outputs lie inside the same phase, by the monotone concatenation of output positions, and no other dominant transition \(e_j\), \(j\ne i\), can have a pure occurrence there. Neither can another occurrence of \(e_i\) intervene, by successiveness (its output is nonempty). Thus each such gap contains at least one nondominant input step. These gaps are disjoint intervals in the input computation, and there are more than \(r\) of them. This contradicts the definition of \(r\).

It follows that every dominant transition is a self-loop. The proof handles empty nondominant output labels automatically: they still consume input steps, already counted in \(r\).

## 5. All shortest descriptions have exactly the prescribed states

We first check that every state in a shortest description is visited in its actual input computation. If some state is not visited, delete all such states. Redirect any transition from a retained state to a deleted one to an empty-output self-loop of that retained state; those transitions are never used in the computation. Renumber visiting states in increasing order of their old state numbers, with label 1 still at the start. Every retained nonloop target number weakly decreases, so its binary length cannot increase. Old self-loops remain self-loops; redirected transitions are self-loops. The computation on the same input is unchanged up to renumbering. Each deleted state removes four output-encoding baseline bits in (1), as well as its nonnegative destination and output costs. The description length strictly decreases, a contradiction. Thus all \(s\) states are actually visited.

Each visited state \(j\ne1\) has some incoming nonloop transition used at its first visit; these transition table entries are distinct for distinct destinations. Hence their combined destination cost in (1) is at least \(2\sum_{j=2}^s|\operatorname{bin}(j)|\), and all state baseline and destination costs together are at least \(H(s)\). Also each first arrival consumes a nonloop input step. Because every dominant transition is a self-loop, all these first arrivals are nondominant steps, so
\[
                                 r\ge s-1. \tag{19}
\]
Finally, the machine has two transitions per state. A state carrying two dominant self-loops has both of its possible transitions staying there and is absorbing. The actual computation can visit at most one such state. Every other visited state carries at most one dominant self-loop. The \(B\) distinct dominant transitions all occur in the actual computation, hence
\[
                           B\le s+1,\qquad s\ge B-1=m. \tag{20}
\]
This directly counts the effective states and works even if the input ends in a state not used to emit the final phase.

Combining (1), (17), (19) gives
\[
                    \mathcal C(T,p)\ge4LB+H(s)+s-1 .
\]
By (20) and strict monotonicity of \(H\), this is at least \(4LB+H(m)+m-1\), with strict inequality if \(s>m\). The construction in Section 2 achieves equality, so every shortest description must have \(s=m\) and cost exactly (6). The theorem is proved.

## 6. Consequences and scope

The witness distinguishes every successive pair of state-size hierarchy levels for the actual standard encoding. It also provides an explicitly computable family of infinitely many witnesses at each level: every multiple \(L\) satisfying (4) works. The exact shortest cost is independent of possible alternative state numberings or alternate compressed parses, because all shortest descriptions were bounded by (7) and treated together. The argument does not assume that a given machine has only reachable states according to its abstract transition graph; it proves that even states omitted from the actual computation cannot occur in a shortest description.

The distinction between least state count among optimum descriptions (\(L_{=m}\)) and existence of an optimum with \(m\) states (\(L_{\exists\min m}\)) matters in the source. The present construction satisfies the stronger statement that **all** optimum descriptions have exactly \(m\) states, so it gives common witnesses for both notions while ruling out every other optimum state count on these words.

We make no claim about NP-hardness of computing finite-state complexity, about all minimum descriptions of arbitrary words, or about arbitrary computable encodings. In particular the proof uses the exact length identity (1), not merely the assumption that outputs are stored with linear overhead. The source separately establishes an infinite hierarchy for a broader family of encodings and discusses specially designed computable encodings; those prior results are not claimed here.

## References and priority

[1] Cristian S. Calude, Kai Salomaa, Tania K. Roblot, *Finite-State Complexity and the Size of Transducers*, Proceedings of DCFS 2010, EPTCS 31, pp.38–47, arXiv:1008.1667v1, https://arxiv.org/pdf/1008.1667 . The actual Introduction on printed p.39 asks whether the standard state-size hierarchy is strict at every level; Section 2, Eq.(2), defines the standard encoding with omitted self-loop destinations and exact binary output words; Section 3 defines the optimum description cost and the \(L_{=m}\), \(L_{\exists\min m}\) distinction; Theorem 4.1 establishes only unboundedness of the optimum state count. We use these definitions and credit their periodic-block lower-bound idea; the exact optimum argument above is not their unboundedness theorem.

[2] Cristian S. Calude, Kai Salomaa, Tania K. Roblot, *State-Size Hierarchy for Finite-State Complexity*, International Journal of Foundations of Computer Science **23** (2012), 37–50, DOI 10.1142/S0129054112400035, https://www.cs.auckland.ac.nz/~cristian/crispapers/statesize_hierarchy.pdf . Actual printed p.39 again explicitly identifies strictness at every level of the standard hierarchy as open; Theorem 5 on printed p.44 establishes unboundedness, and Conjecture 7 on printed p.46 states the exact strictness assertion. The expanded alternate-encoding strictness results are not the (S_0) assertion here. Roblot's dissertation, §2.3 p.42, likewise records this standard-encoding question.

A supplementary standalone `StandardFiniteStateHierarchyExactWitnessDiagnostic.js` verifies 12,020 literal cyclic marker-substring checks through (m=24), and 128 BigInt exact explicit-threshold, canonical period-count, state-cost and integer-rounding inequalities through (m=128). The computations use compressed word descriptions and do not enumerate machines or claim finite computation as a substitute for the general proof. The current independent source/priority gate is scoped to the exact standard hierarchy, not artificially chosen encodings.
