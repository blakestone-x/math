# A polynomial-time finite-state encoding with an arbitrary prescribed optimal state count

Blake Stone — January 1, 2027

## 1. The general-encoding collapse problem

Calude, Salomaa, and Roblot [1, Open Problem 3, printed p.45], [2, Open Problem 3, printed p.47] ask whether there exists a computable encoding of deterministic finite transducers whose optimal-description state-size hierarchy collapses to a finite level. In the conclusion of [2, p.49] they identify this as their main remaining general-encoding question. Roblot's dissertation [3, Open Problem 53] records the same problem.

We prove a stronger affirmative answer. For every prescribed positive integer \(m\), there is an explicit polynomial-time encoding of all the transducers, with an efficient inverse as well, such that **every shortest description of every finite binary word uses exactly \(m\) states**. In particular the hierarchy can collapse at level one, or at any desired positive level. The construction gives a one-bit strict improvement in description length whenever a description uses the wrong number of states.

This is about changing the arbitrary computable encoding, exactly as the source permits in Open Problem 3. It is not a collapse of the standard encoding \(S_0\), for which the preceding companion establishes strictness at every level. The two statements concern different encodings and are consistent. See the immutable standard-encoding result [P].

## 2. Definitions and exact source model

In [1, Section 2], a transducer \(T\) has states \(\{1,\ldots,s\}\), initial state 1, and one deterministic transition for each state and input symbol in \(\{0,1\}\). The transition gives a destination state and a finite binary output word, possibly empty. All states are final. The output is the concatenation of transition output words along the input. There is no further output. The model does not require the states to be reachable or minimal as functions: the source identifies machines with their labeled transition functions.

A computable encoding is a pair \(S=(D_S,f_S)\), where \(D_S\subseteq\{0,1\}^*\) is decidable and \(f_S\) is a computable bijection from \(D_S\) onto the set of all such transducers. The source calls it polynomial-time if domain membership belongs to P and decoding outputs the full transition table in polynomial time in the code length, with state names represented in binary. Neither prefix-freeness nor a requirement that a code be a literal transition table is imposed. The standard encoding \(S_0\) defined in [1, Section 2, Eq.(2)] is a polynomial-time encoding. Writing the standard code of \(T\) as \(c(T)\), standard encoding from an explicit transition table is also polynomial-time, because it just lists a self-delimiting representation of each transition's output and destination (omitting self-loop destination numbers).

For \(S\) and machine code \(\sigma\in D_S\), denote the decoded machine by \(T_\sigma^S\). The cost of a description \((\sigma,p)\) of a binary word \(x\), satisfying \(T_\sigma^S(p)=x\), is
\[
                           |\sigma|+|p|.
\]
The finite-state complexity \(C^S(x)\) is the minimum of these costs. This minimum always exists: every word has a finite description (the one-state identity machine suffices), costs are nonnegative integers, and any finite bound permits finitely many pairs. The state-size set \(L_{\le k}^S\) consists of words with at least one shortest description using a machine with at most \(k\) states. By convention \(L_{\le0}^S=\varnothing\).

The definition is important: a code can direct the decoder to do a polynomial computation before producing the finite transition table. The transducer itself remains finite and deterministic, and there is no requirement that its standard encoding length be comparable to its new code length by a constant factor. We will nevertheless keep decoding polynomial, and also construct the inverse encoding efficiently.

## 3. Encoding that selects a fixed state count

**Theorem.** Fix any \(m\ge1\). There exists a polynomial-time bijective encoding \(S_m\) of all the source transducers such that, for every binary word \(x\), every shortest \(S_m\)-description of \(x\) has a transducer with exactly \(m\) states.

In particular
\[
 L_{\le k}^{S_m}=
 \begin{cases}
 \varnothing,&0\le k<m,\\
 \{0,1\}^*,&k\ge m,
 \end{cases} \tag{1}
\]
and \(L_{=m}^{S_m}=\{0,1\}^*\), while the optimum state-size languages at all other exact levels are empty.

**Proof.** For each binary string \(c\), put
\[
                       d(c)=1^{|c|}0c .
\]
This is an explicit self-delimiting representation: count initial ones up to the first zero, then read exactly that number of bits. The remaining suffix is separate information; the parser detects insufficient bits or a missing zero. In particular \(d(\varepsilon)=0\) is permitted. Write \(D_0\) for the domain of the standard encoding. We use \(T_c\) strictly for the standard machine \(f_{S_0}(c)\), with \(c\in D_0\).

For each standard code \(c\) of a transducer with a number of states different from \(m\), and every binary word \(p\), define a special \(m\)-state machine \(U(c,p)\) as follows:
- state 1 has a 0 self-loop outputting \(T_c(p)\);
- state 1 has a 1 self-loop outputting \(d(c)p\);
- every other state, if present, has both self-loops outputting the empty word.

All states are final, as required. The second output is an identifier, not part of the intended one-symbol description on input 0. Because \(d(c)\) is self-delimiting, it and the remaining suffix \(p\) are recovered uniquely from that second output word. Therefore distinct pairs \((c,p)\) give distinct labeled machines, even when their first output words are equal. The machine has exactly \(m\) states, including when \(m=1\).

A given explicit \(m\)-state machine is recognized as special \(U(c,p)\) by the following finite procedure. Verify its transition topology and all the empty outputs outside state 1. Parse the second output of state 1 as \(d(c)p\), check \(c\in D_0\) and that the decoded standard transducer has state size different from \(m\), evaluate its output on \(p\), and check equality with the first output of state 1. Failure of any test means the machine is nonspecial. All these operations are deterministic and polynomial-time in the explicit transition-table bit length: the parsed strings have lengths at most this input length, the standard decoder is polynomial-time, and the generated output length is bounded by the number of input symbols times the maximum output-label length of the decoded standard machine. For the literal standard encoding the latter length is at most \(|c|\).

We now specify the codebook of \(S_m\) by three disjoint parts:
\[
\begin{array}{c|c|l}
\text{code}&\text{decoded machine}&\text{condition}\\ \hline
000\,d(c)&T_c&c\in D_0,\quad {\rm size}(T_c)\ne m\\
1\,d(c)p&U(c,p)&c\in D_0,\quad {\rm size}(T_c)\ne m,\quad
                                      p\in\{0,1\}^*\\
01\,c&T_c&c\in D_0,\quad {\rm size}(T_c)=m,\quad T_c\text{ nonspecial}.
\end{array} \tag{2}
\]
Concatenation is literal. All codes outside these cases are invalid. In the first row one requires the string to end just after the self-delimiting \(d(c)\); in the second row the remaining suffix is the input \(p\) (possibly empty); in the third row the entire suffix is the standard code. The prefixes \(000,1,01\) are pairwise prefix-disjoint. The full codebook itself need not be prefix-free, and need not be: the original definition has no such requirement and descriptions consist of two separately specified strings.

The decoding map (2) is a bijection onto the set of all finite transducers. Each non-\(m\)-state machine occurs exactly once in the first row by standard bijectivity. Each special \(m\)-state machine occurs exactly once in the second row by its unique identifier. All other \(m\)-state machines occur exactly once in the third row by standard bijectivity. The three images are disjoint by state size and by the special-machine test. This also shows there is no recursion in recognizing special machines: their defining pair always refers to the standard encoding of a non-\(m\)-state machine, and not to the new encoding or to another special machine.

Domain membership and decoding are polynomial-time. Prefix and self-delimiting parsing are linear-time; testing standard membership and state size is polynomial; recognizing special machines in the third row is polynomial as just established. In the second row the full output transition table has size at most a constant depending on \(m\), plus \(O(|c||p|+|c|+|p|)\) bits for the output words, bounded by a quadratic polynomial in the code length. The simulation of a finite standard transducer on \(p\) is polynomial in the same length (read the transition table, follow one transition per input bit, and concatenate the explicitly bounded outputs). Thus we have the full polynomial-time decoder required in [1]. The constant depending on \(m\) is harmless because \(S_m\) is a fixed encoding for each prescribed \(m\).

The inverse encoding is also polynomial-time in the explicit transition-table input size: test the state size; for non-\(m\) machines compute their standard code and the first row; for \(m\)-state machines run the special-machine test returning its uniquely parsed pair if successful, or compute its standard code and use the third row otherwise. This additional property is not necessary for the source definition, but shows that the construction is computationally explicit in both directions.

It remains to compare description lengths. Suppose a word \(x\) has an \(S_m\)-description using a machine with a number of states different from \(m\). By (2) its machine code is \(000d(c)\) and it has some input \(p\), producing \(x=T_c(p)\). Its total description length is
\[
                    3+|d(c)|+|p|.
\]
The special \(m\)-state machine \(U(c,p)\), whose code is \(1d(c)p\), outputs exactly \(x\) on the single input symbol 0. This alternative description has total length
\[
                    1+|d(c)|+|p|+1
                       =2+|d(c)|+|p|.
\]
It is strictly shorter by one bit. This comparison even holds if \(p\) or \(x\) is empty. Thus no description with a non-\(m\)-state machine can be shortest for any word. Every word has some shortest description, so every shortest description necessarily has state size \(m\). Formula (1) follows. \(\square\)

The same construction can use an entirely explicit base codec instead of \(S_0\), without any dependence on its syntax. For a labeled transition table of \(s\) states use the word \(1^s0\), followed for each of its \(2s\) transitions in the fixed source-state/input order by \(1^j0d(w)\), where \(j\) is the destination and \(w\) the output word. Parse the number of states, then exactly the indicated entries, requiring \(1\le j\le s\) and no trailing bits. This is a polynomial-time bijective base codec in both directions, and every output label is at most its code length. Replace \(D_0,c(T),T_c\) everywhere in (2) by this codec; all proof steps are identical. The supplemental executable uses this concrete version.

## 4. Consequences and limitations

Taking \(m=1\) proves the requested existence of a finite collapsing level, in the strongest form that no shortest description ever uses more than one state. Taking any other fixed \(m\) prescribes the unique optimum state size for every word. This does not imply that the transducer computing an arbitrary function can be replaced by an equivalent one-state transducer. Only the output of a *specified finite input* is compiled into the first output word of a new finite transducer, and the second output records the pair to make the codebook injective. The decoder performs this computation; the transducer itself does not simulate a larger machine.

The use of unreachable states when \(m>1\) respects the source model, which identifies transducers by labeled transition tables and already employs added unused states in its arbitrary-encoding examples. If a model required every state to be reachable, the special \(m\)-state construction for \(m>1\) could not be used unchanged. The case \(m=1\), answering the literal existence problem, has no unreachable-state issue.

Nor is the result a statement about prefix-free codebooks, additive invariance under changes of encoding, or a linear-time decoded machine-size bound. The codebook is deliberately constructed to include a polynomial simulation; decoded output labels may be quadratically longer than their new code. Polynomial-time is verified exactly as the paper defines it, and the new code is still an injective description of the full explicit transition table, not simply a promise to compute one particular output.

## References

[1] Cristian S. Calude, Kai Salomaa, Tania K. Roblot, *Finite-State Complexity and the Size of Transducers*, DCFS 2010, EPTCS 31, 38–47, arXiv:1008.1667v1, https://arxiv.org/pdf/1008.1667 . The actual definitions of computable and polynomial-time encodings are in Section 2, and Open Problem 3 appears in Section 5, printed p.45. Their Section 5 constructs encodings with strict hierarchies or tied optimum state counts; this does not settle the opposite collapse question.

[2] Same authors, *State-Size Hierarchy for Finite-State Complexity*, International Journal of Foundations of Computer Science 23 (2012), 37–50, DOI 10.1142/S0129054112400035, https://www.cs.auckland.ac.nz/~cristian/crispapers/statesize_hierarchy.pdf . Actual Open Problem 3 (printed p.47) and conclusion (p.49).

[3] Tania K. Roblot, master's thesis, *The Computation of Finite-State Complexity*, University of Auckland (2011), https://www.cs.auckland.ac.nz/~tkr/MScTKRoblot.pdf , Chapter 2, Open Problem 53 and concluding Section 2.4 (printed p.42–43).

[P] Blake Stone, *Every level of the standard finite-state description hierarchy is strict*, January 1, 2027, https://github.com/blakestone-x/math/blob/293ae72c8e450be3841efbe39c8367e56ae584be/Theoretical-Computer-Science/CaludeSalomaaRoblot-StandardFiniteStateComplexity-StrictEveryStateLevel-ExactOptimalDescriptions-20270101/paper.md . Exact standard encoding strictness, not an input to the present proof.

Supplementary standalone `FiniteStateEncodingCollapseDiagnostic.js` implements the explicit base codec following Section 3. It verifies 6,420 table roundtrips and 152,365 compiled-description output, strict one-bit cost and identifier checks for target state counts 1–4, including empty inputs/outputs. The implementation tests supplement the exact proof; they are not a finite enumeration of all transducers. The scoped primary historical/current raw review confirms that the previous strict-encoding and tied-state-count constructions do not give a finite collapse. No novelty claim about arbitrary encoding constructions in general is made.