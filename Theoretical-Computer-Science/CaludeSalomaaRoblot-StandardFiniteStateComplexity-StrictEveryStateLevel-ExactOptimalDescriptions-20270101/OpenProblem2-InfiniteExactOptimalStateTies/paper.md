# Two distinct optimal state counts under the standard finite-state encoding: an infinite exact family

Blake Stone — January 1, 2027

## 1. The source question and answer

Calude, Salomaa, and Roblot [1, Section 4, Open Problem 2, printed p.45] ask if a finite binary word can have two shortest descriptions under their **standard** encoding \(S_0\) whose transducers have different numbers of states. Their expanded journal article [2, Open Problem 2, printed p.46] repeats the question. In their notation this asks whether \(L_{=m}^{S_0}\ne L_{\exists\min m}^{S_0}\) can occur for some \(m\). Their constructions for artificially chosen alternative encodings do not answer the standard-encoding question.

We answer affirmatively with infinitely many explicit words. Every word in the family below has shortest descriptions using both one and two states, and no shortest description using three or more states. The argument gives the exact optimum description bit length and requires no enumeration of all possible transducers. The words are given by their two run lengths, so even the very large first example has a short exact specification.

This is the standard encoding used in [1, Eq.(2)], not the arbitrary-encoding collapse construction in our other companion. The preceding strict hierarchy theorem [P] is mathematically compatible with this result: it exhibits words all of whose optimal descriptions have exactly the desired state count, while here we exhibit other words with genuinely different tied counts.

## 2. Exact construction

A transducer has \(s\ge1\) labeled states \(1,\ldots,s\), start state 1, two input transitions 0 and 1 per state, and all states are final. Each transition outputs a finite binary word \(w_e\) and goes to state \(j_e\); there is no final output. Under the standard encoding of the source, machine plus input cost equals
\[
  \mathcal C(T,p)=4s+2\sum_e|w_e|
       +2\sum_{e\ {\rm nonloop}}|\operatorname{bin}(j_e)|+|p|. \tag{1}
\]
This exact formula is verified directly by the source's output coding length \(2|w_e|+2\) and destination coding length \(2|\operatorname{bin}(j_e)|\) for non-self-loops and zero for self-loops; see [1, Section 2, Eq.(2) and printed p.44].

For integers \(s\ge1\) let
\[
                 H(s)=4s+2\sum_{j=2}^s|\operatorname{bin}(j)|.
\]
Thus \(H(1)=4,\ H(2)=12,\ H(3)=20\), and \(H(s)\) is increasing.

**Theorem.** Let \(t\ge0\) be any integer and put
\[
 u=12+5005t,\quad L=88u^2+10u-1,\quad M=2L^2,\qquad x=0^M1^{M+1}.
 \tag{2}
\]
Then
\[
                         C^{S_0}(x)=8L+15 . \tag{3}
\]
The set of state sizes attained by shortest descriptions of \(x\) is exactly \(\{1,2\}\).

The first member has \(L=12791\), word length \(4L^2+1=654438725\), and optimum description length \(102343\) bits. The family is infinite since \(L\) strictly increases with \(t\).

### 2.1 A scalar factorization property

For any positive divisor \(a\) of \(M=2L^2\),
\[
                    2a+M/a\ge4L,
\]
with equality at \(a=L\). For the odd run length \(M+1\), the exact optimum over positive divisors \(b\mid M+1\) is
\[
             \min_{b\mid M+1,\ b>0}\bigl(2b+(M+1)/b\bigr)=4L+11 .
             \tag{4}
\]
To prove this, write any such integer cost as \(4L+d\) for an integer \(d\). Since \(M+1>2L^2\), the arithmetic-geometric mean inequality gives \(2b+(M+1)/b>4L\), so \(d\ge1\). The quadratic equation in \(b\) has discriminant
\[
                    \Delta_d=(4L+d)^2-8(M+1)=8Ld+d^2-8 .
                    \tag{5}
\]
It must be an integer square if the factored cost is achievable. But with \(u\equiv12\pmod{5005}\), the following exact modular table excludes all \(1\le d\le10\):
\[
\begin{array}{c|rrrrrrrrrr}
d&1&2&3&4&5&6&7&8&9&10\\\hline
\text{prime }p&11&5&11&11&5&7&5&13&11&5\\
\Delta_d\bmod p&10&2&8&10&2&5&2&5&6&2
\end{array}
\]
Every displayed residue is a quadratic nonresidue of the indicated prime (the check involves at most 13 residues). The table can be evaluated at \(u=12\): all the primes divide \(5005=5\cdot7\cdot11\cdot13\), so the same residues hold for every \(t\).

For \(d=11\), on the other hand,
\[
 \Delta_{11}=88L+113=(5+88u)^2.
\]
The root
\[
 b=\frac{4L+11+5+88u}{4}=L+4+22u
\]
is a positive integer and satisfies \(2b^2-(4L+11)b+(M+1)=0\). In particular it divides \(M+1\) with positive quotient \(4L+11-2b\); positivity also follows from the positive product and positive roots of this quadratic. This proves (4).

### 2.2 Two descriptions of length \(8L+15\)

A one-state machine can use the two self-loop output words \(0^L\) and \(1^b\), where \(b\) is the divisor in (4). Feed it \(2L=M/L\) copies of 0 followed by \((M+1)/b\) copies of 1. Its cost by (1) and (4) is
\[
        H(1)+(2L+M/L)+(2b+(M+1)/b)
                  =4+4L+(4L+11)=8L+15 . \tag{6}
\]

A different, two-state machine has the following four transitions:
\[
\begin{array}{c|cc}
\text{state}&\text{input }0&\text{input }1\\\hline
1&(1,0^L)&(2,1)\\
2&(2,1^L)&(2,\varepsilon).
\end{array}
\]
Its input is \(0^{2L}1\,0^{2L}\). The jump from state 1 to state 2 emits the single initial one of the longer one-run; the second loop emits the remaining \(M\) ones. Its state baseline and nonloop destination cost are \(H(2)=12\). The output words contribute \(2(2L+1)=4L+2\) bits, and the input length is \(4L+1\). Its total cost is again \(8L+15\). Both descriptions are valid even when some machine transitions are not used: unused transition labels in this construction are empty where possible.

## 3. Global lower bound for every optimum

Fix a shortest description \((T,p)\) of \(x\), whose existence follows from (6) and finiteness of bounded-length code/input pairs. Let \(s\) be its state count. By (6) its cost is at most \(8L+15\le23L\). Every transition output length and the number of input steps are therefore bounded by \(23L\).

Every state of this shortest-description machine is visited in the actual computation. Otherwise delete unvisited states, redirect any remaining unused transition into deleted states to an empty self-loop, and renumber surviving states in increasing old order. This preserves the input computation and output. Nonloop target numbers weakly decrease in their binary lengths, and redirected transitions have zero destination cost. The state baseline \(4s\) strictly decreases, while all other costs do not increase. That contradicts minimality. It follows that the state baseline plus destination cost is at least \(H(s)\), since every visited state \(j\ge2\) has a distinct entering nonloop transition at its first visit. Also any unused nonempty output word in a shortest description can be erased, keeping its destination unchanged and preserving the computation, strictly decreasing (1). We will use this simple fact below.

There is exactly one boundary in \(x\), between its long zero-run and long one-run. A nonempty output occurrence is called pure when wholly contained in either run; otherwise it crosses this boundary. At most one occurrence crosses. Any transition word with at least one zero and at least one one can only appear at the boundary, because the word has only one change of letter. In particular such a used crossing word occurs at most once. A nonempty pure zero-word is \(0^a\) and cannot contribute any symbol to the one-run, and likewise for a pure one-word.

The amount of each run's output not coming from pure occurrences is at most \(23L\), the length bound on the possible crossing word. Since \(M-23L\ge L^2\) (using \(L\ge12791\)), each run has at least \(L^2\) symbols emitted purely. There are at most \(23L\) input steps. For each run choose a transition of maximal length among those having a pure occurrence in that run. Write these lengths as \(a_0,a_1\) and their transitions as \(e_0,e_1\). Both are positive and
\[
                 a_*=\min(a_0,a_1)\ge L/23. \tag{7}
\]
They are distinct transitions, with labels \(0^{a_0}\) and \(1^{a_1}\). Let their combined output length be separated from all other transition table output lengths:
\[
                 A=\sum_e|w_e|,\qquad E=A-a_0-a_1\ge0. \tag{8}
\]
All these sums count distinct transition table entries, even if they happen to have equal output words.

First assign input occurrences of pure labels to their actual run, with empty occurrences arbitrarily. Ignore the possible mixed crossing occurrence for this estimate. Every pure label length in run \(i\) is at most \(a_i\), by its definition. Denote the respective assigned step counts by \(n_0,n_1\), so \(n_0+n_1\le |p|\). The omitted mixed occurrence, if any, comes from neither dominant transition \(e_0,e_1\) and contributes at most \(E\) symbols across the two runs. Thus
\[
 \begin{aligned}
 2A+|p|
 &\ge(2a_0+M/a_0)+(2a_1+(M+1)/a_1)+2E-E/a_*\\
 &\ge 8L+2E-E/a_*\ge8L+E .
 \end{aligned} \tag{9}
\]
The second inequality follows from \(2a+M/a\ge4L\) for all real \(a>0\); for the second run its length is even larger. In the final inequality \(a_*\ge1\). Since the total description cost is at most \(8L+15\), we obtain \(E\le15\).

Now let \(d_i\) be the total number of input occurrences of the chosen transition \(e_i\), and \(r\) the number of all other input steps. Thus \(|p|=d_0+d_1+r\). Every output emitted by \(e_i\) lies wholly in its own run; no crossing leakage is possible for its pure label. All remaining output occurrences together contribute at most \(Er\) symbols, since each other transition word has length at most \(E\). Keeping \(r\) separately gives
\[
              2A+|p|\ge8L+2E+r-Er/a_* . \tag{10}
\]
Precisely, if \(\varepsilon_0,\varepsilon_1\) are the nondominant output lengths in the two runs, then \(\varepsilon_0+\varepsilon_1\le Er\), \(M\le a_0d_0+\varepsilon_0\), and \(M+1\le a_1d_1+\varepsilon_1\). Substitute these into \(2A+|p|=2(a_0+a_1+E)+d_0+d_1+r\) and use the same AM–GM inequalities. This counts each input occurrence only once.

By \(a_*\ge L/23>30\) and \(E\le15\), we have \(1-E/a_*\ge1/2\). Thus (10) and the total upper bound imply \(r\le30\). With these bounds the error \(Er/a_*\le15\cdot30\cdot23/L<1\), using \(L\ge12791>10350\). Since \(2A+|p|\) and \(8L+2E+r\) are integers, (10) sharpens to
\[
                         2A+|p|\ge8L+2E+r . \tag{11}
\]

We finish by considering the two possible cases.

**Case \(E=0\).** All other transition words are empty, so the two run lengths are integer multiples of their respective positive dominant output lengths. In fact \(a_0d_0=M\), \(a_1d_1=M+1\). Equation (4) and the first-run bound give
\[
 2A+|p|=2a_0+M/a_0+2a_1+(M+1)/a_1+r\ge8L+11+r.
\]
Adding the state/destination cost at least \(H(s)\) yields a total cost at least \(8L+15\), strict if \(s\ge2\).

**Case \(E>0\).** There is some nondominant nonempty transition word and, because the description is shortest, that transition cannot be unused. Thus \(r\ge1\). A one-state transducer has exactly two transition table entries, already occupied by the distinct chosen \(e_0,e_1\); hence \(E>0\) implies \(s\ge2\). The integer estimate (11) therefore gives
\[
 \mathcal C(T,p)\ge8L+2E+r+H(s)\ge8L+2+1+12=8L+15.
\]
This bound is strictly larger if \(s\ge3\), because \(H(3)=20>12\).

The two cases show every shortest description has cost at least \(8L+15\), and no shortest description can have \(s\ge3\). Section 2.2 provides matching descriptions with \(s=1\) and \(s=2\). This proves the theorem.

## 4. Scope and exact arithmetic

Since the smallest optimum state count for each word in (2) is one and there is also an optimum with two states, the source's \(L_{=2}\) is a strict subset of the language of words admitting a shortest two-state description. The result is therefore the affirmative answer in the literal standard-encoding setting. It is not an assertion that arbitrary prescribed pairs \(m,n\) occur as tied optimum state counts in that encoding.

Both the factor arithmetic and the description argument are infinite-family proofs. The supplemental executable checks the residue table and the exact canonical outputs/costs using integer arithmetic and compressed run representations. It does not search through every possible finite-state machine or materialize the hundreds of millions of bits of the first word.

## References

[1] Cristian S. Calude, Kai Salomaa, Tania K. Roblot, *Finite-State Complexity and the Size of Transducers*, DCFS 2010, EPTCS 31, 38–47, arXiv:1008.1667v1, https://arxiv.org/pdf/1008.1667 . Actual Section 2 Eq.(2) defines the standard encoding; Section 3 defines optimum state counts; Section 4 Open Problem 2 at printed p.45 states the standard-encoding tie question.

[2] Same authors, *State-Size Hierarchy for Finite-State Complexity*, International Journal of Foundations of Computer Science 23 (2012), 37–50, DOI 10.1142/S0129054112400035, https://www.cs.auckland.ac.nz/~cristian/crispapers/statesize_hierarchy.pdf . Actual printed p.46 Open Problem 2 repeats the standard-encoding tie question, whereas Theorem 10 concerns a specially devised alternative computable encoding.

[P] Blake Stone, *Every level of the standard finite-state description hierarchy is strict*, January 1, 2027, immutable https://github.com/blakestone-x/math/blob/293ae72c8e450be3841efbe39c8367e56ae584be/Theoretical-Computer-Science/CaludeSalomaaRoblot-StandardFiniteStateComplexity-StrictEveryStateLevel-ExactOptimalDescriptions-20270101/paper.md . Its exact periodic-block technique motivates the two-run cost argument in Section 3, but the present proof is self-contained and answers a different question.

The scoped current and historical screen found no matching standard-encoding tie result. The standalone `StandardFiniteStateOptimalTiesDiagnostic.js` checks 2,560 exact CRT nonresidue certificates and 256 family instances.