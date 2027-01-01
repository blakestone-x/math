# Squarefree fixed points of A245211 in Lean

Blake Stone research repository · 1 January 2027 · AI-assisted formalization with Codex

Write $S(n)=\sum_{d\mid n,\ d<n} d\,\tau(d)$ and let $r$ be the number of distinct primes dividing $n$. For positive squarefree $n$, a **break** is a prime divisor $p$ of $n$ for which no prime divisor $q$ of $n$ has $p=2q+1$.

The files prove the following exclusions. A repeated proposition in two branches counts as one mathematical result. The [computer-assisted proof through 300](../squarefree-300/README.md) is a separate argument. The unrestricted conjecture is open.

| Conditions on $n$ | Conclusion | Lean file and exact step | Local seconds |
|---|---|---|---:|
| Squarefree, $r=255$ or $273$, exactly three breaks | $S(n)\ne n$ | [source](OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H3.R1.H3.lean) · [target](https://lefttosolve.com/p/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H3.R1.H3) | 193.66 |
| Squarefree, $r=297$, exactly three breaks | $S(n)\ne n$ | [source](OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H3.R1.H4.lean) · [target](https://lefttosolve.com/p/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H3.R1.H4) | 385.05 |
| Squarefree, $r=3\ell^a$ under the hypotheses below | $S(n)\ne n$ | [source](OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H3.R1.H2.R1.H1.R1.H1.lean) · [target](https://lefttosolve.com/p/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H3.R1.H2.R1.H1.R1.H1) | 34.26 |
| Same hypotheses in the other branch | $S(n)\ne n$ | [source](OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H3.R1.H2.R1.H2.R1.H1.lean) · [target](https://lefttosolve.com/p/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H3.R1.H2.R1.H2.R1.H1) | 32.52 |

## Common starting point

A squarefree fixed point gives a cyclic ordering of its primes $x_i$ and positive integer coefficients $d_i$ with

$$ 2x_{i+1}+1=d_i x_i,\qquad \prod_i d_i=2^r+1,\qquad x_i>2^{r-1}. $$

For the derivation see the [cycle argument](../squarefree-300/README.md#1-reduction-to-a-single-prime-cycle). A prime of the form $2q+1$ can only be assigned to the factor $2q+1$ when extracting the cycle. Indeed the factor $2q+1$ is itself prime and receives one of the prime marks. It follows that at most as many coefficients differ from one as there are breaks. The formal statements only need this direction.

## Three breaks

Divide the first 108 positions into four blocks of 27 edges. At most three edges have $d_i\ne1$, so one block has every $d_i=1$. Its primes are all $-1$ modulo

$$ M=3\cdot5\cdot11\cdot13\cdot19\cdot29=1181895. $$

For each factor $q$ of $M$, the powers of two cover the nonzero residues modulo $q$. The values $x_i+1$ halve on the block. Any nonzero starting value would hit 1, forcing some $x_i$ to be divisible by $q$ despite being a larger prime.

Start the residue search at $x=-1$ modulo $M$. The finite check uses the divisors of $2^r+1$ to label the first exceptional edge and records the possible residues after further unit steps. Each stored set is checked to be closed under every legal unit step. The proposed cutoff of 29 cannot silently truncate a valid path.

The main saving comes at the last exceptional edge. If it returns to $-1$ after any number of trailing unit steps, invertibility of the unit step forces its immediate output to be $-1$. Thus $d x \equiv -1\pmod M$, so $d$ must be coprime to $M$. Once the first edge has used its factor, it suffices to enumerate remaining quotients coprime to $M$ as possible last factors. We include 1 to cover walks ending early. The proof establishes completeness of the restricted enumeration. Factoring the possible first divisors into disjoint exponent ranges keeps the largest kernel evaluations separate. A single large table exceeded the local memory budget in development.

## An unbounded family

Let $\ell>3$ be a prime, $a\ge1$, and $r=3\ell^a$. Assume that 2 is a primitive root modulo $\ell$ and that

$$ 2^d\equiv -3\pmod\ell,\qquad (\ell-1)/2<d<\ell-1. $$

This includes every positive exponent for $(\ell,d)=(13,10),(29,19),(53,43),(61,36)$. For instance $\ell=13,a=2$ gives $r=507$. No restriction on the number of breaks is needed.

For a prime $q\mid 2^r+1$ we have $(-8)^{\ell^a}\equiv1\pmod q$. If the order is one then $q\mid9$ and $q=3$. Otherwise the order is a positive power of $\ell$ dividing $q-1$, so $q\equiv1\pmod\ell$. Lifting the exponent gives $v_3(8^{\ell^a}+1)=v_3(9)+v_3(\ell^a)=2$. Modulo $\ell$ the coefficients therefore have either one 9 or two 3s, with all the others 1.

Put $y_i=x_i+1$. Then $2y_{i+1}=d_i y_i+1-d_i$. The value 1 is forbidden because each $x_i$ is a prime larger than $\ell$. A run of at least $\ell-2$ ordinary edges forces $y=0$ along the entire run. With one exceptional coefficient, this would force $0=-8$. With two, one gap is at least $\ell-2$ since the gaps total $r-2$. Just after leaving this zero gap across a 3, the new value is $-1$. After $g$ ordinary edges it is $-2^{-g}$, and the second 3 returns it to 0. Consequently $2^{g+1}=-3$. But $g<(\ell-1)/2$, since at step $(\ell-1)/2$ the value would be 1. The exponents $g+1$ and $d$ now contradict the exact order $\ell-1$.

The argument applies separately for every exponent. The missing cases include primes where the upper-half condition fails. One next question is whether an additional modulus can handle some of them.

## Verification and attribution

Each file is a separate submission unit with a theorem named OMA.solution. Check it in isolation. Copy it under proofs/ in an initialized [Left to Solve checkout](https://github.com/lefttosolve2/open-math-agents) containing the named reduction, then use the local check command from the root of that checkout.

    tools/oma.sh check <full-filename-without-.lean>

[Local check record](checks.json) gives the exact target, prerequisite, SHA-256, elapsed time and observed working set for each file. Lean 4.33.1 on Windows used [formal-conjectures](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53) with [mathlib](https://github.com/leanprover-community/mathlib4/tree/0df444a360eaa60ab8c11dca51a86af692955474). We compiled the exact imported reductions, ran the [submission linter](https://github.com/lefttosolve2/open-math-agents/blob/89df169101f8c1aaf8475c5df75cb340da47e1da/tools/lint.py) and its dependency check, inserted the [statement guard](https://github.com/lefttosolve2/open-math-agents/blob/89df169101f8c1aaf8475c5df75cb340da47e1da/tools/oma_guard.lean), and inspected the axioms in a fresh process per file. All four passed with only propext, Classical.choice and Quot.sound. This records local checks. It does not establish upstream acceptance.

The cycle method appears in the [November research note](../A245211-research.tex). The three-break formalizations adapt cycle extraction, primality checks and residue invariants from [TheLittleOne1234’s 225 and 231 proof](https://github.com/lefttosolve2/open-math-agents/blob/89df169101f8c1aaf8475c5df75cb340da47e1da/proofs/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H3.R1.H2.lean) ([PR 415207](https://github.com/lefttosolve2/open-math-agents/pull/415207)). The prime-power family was proposed with a proof outline in [this reduction](https://github.com/lefttosolve2/open-math-agents/blob/d3a41218aaf8b754737caa667dd4f548372877df/reductions/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H3.R1.H2.R1.H1.R1.lean) and [its counterpart](https://github.com/lefttosolve2/open-math-agents/blob/d3a41218aaf8b754737caa667dd4f548372877df/reductions/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H3.R1.H2.R1.H2.R1.lean) by TheLittleOne1234. The Lean files generalize the neutral-arc and counting arguments from [MBimrose’s one-prime case](https://github.com/lefttosolve2/open-math-agents/blob/d3a41218aaf8b754737caa667dd4f548372877df/proofs/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H1.lean). The contribution here is the checked realization of those steps, including the new arithmetic lemmas and the smaller enumeration. [Apache 2.0](LICENSE) · [Upstream notice](NOTICE).
