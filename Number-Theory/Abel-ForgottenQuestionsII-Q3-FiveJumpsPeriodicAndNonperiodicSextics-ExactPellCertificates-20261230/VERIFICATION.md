# Verification and priority scope

Two independent mathematical reconstructions checked the examples, polynomial recurrence, minimal periodic index, polynomial Pell divisor relation, prime-to-characteristic torsion reduction and the local forbidden-run proof.

The exact checker uses SymPy in QQ, GF(7), GF(11), tests squarefreeness and the recurrence invariant at every step, independently verifies ordinary polynomial-part quotients equal twice the Abel quotients along the traces, and computes the convergent polynomial Pell norms by exact multiplication. The independent fresh replay matched the checker and output hashes. Reproduce with python3 check_abel.py. The nonperiodic example's infinite order uses reduction modulo two good primes; no finite nontermination diagnostic is used as proof.

The manuscript compiled twice without warnings and all four pages were visually inspected.

Exact primary source: Forgotten Open Questions II, Hexagon 2612.08091v1, printed pp. 7–8, Question 3. The question explicitly asks whether five or more degree-two jumps occur in a periodic monic squarefree sextic, gives explicit examples attaining four, and asks corresponding sharp maxima and palindromic word classification. The five-jump periodic construction answers the existence question only; the nonperiodic lower bound and local run constraints are separate. It does not determine either sharp maximum or all words. Abel's continued-fraction recurrence and polynomial Pell connection, and subsequent geometric finiteness theory, are classical and credited.

Focused historical and current priority searches, direct own-repository and World Research State registry searches (14,045 entries), and the source author's public issue list found no matching earlier five-jump witness. The source's existing examples and restrictions are credited.
