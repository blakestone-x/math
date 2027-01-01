# A Lean proof for squarefree integers with 329 prime factors

Blake Stone research repository · 1 January 2027 · Developed with OpenAI Codex

**Theorem, checked in Lean 4.33.1.** If $n$ is squarefree and has exactly 329 distinct prime factors, then

$$
 \sum_{\substack{d\mid n\\d<n}} d\,\tau(d)\ne n.
$$

Here $\tau$ counts positive divisors. There is no hypothesis on the number of breaks, or on the size of $n$. [The proof file](OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R1.H2.R1.H2.R1.H2.R1.H2.lean) contains `SevenFactors.family` with this exact conclusion. Its last theorem `OMA.solution` specializes it to the [remaining step for $n>300$](https://lefttosolve.com/p/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R1.H2.R1.H2.R1.H2.R1.H2). The bound $300$ in that step applies to the integer, whereas our [earlier range result](../squarefree-300/README.md) bounds the number of prime factors.

This is an independent verification. There is also an [earlier submission by @harry-bob](https://github.com/lefttosolve2/open-math-agents/pull/351990) for the [stronger parent statement](https://lefttosolve.com/p/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R1.H2.R1.H2.R1.H2). That submission was still open when we checked. We make no priority claim. This proof replaces an explicit table of states with a recursive test checked by the kernel. The general [Krizek problem](https://oeis.org/A245211) remains open.

## Why a small search suffices

Assume equality. Adding $n\tau(n)$ back to both sides gives
$\prod_{p\mid n}(2p+1)=(2^{329}+1)n$. The [prime cycle argument](../squarefree-300/README.md) gives an ordering $x_i$ of the prime factors and positive integer multipliers $d_i$, indexed cyclically, with

$$
 2x_{i+1}+1=d_i x_i,\qquad x_i>2^{328},\qquad
 \prod_i d_i=2^{329}+1.
$$

The last number factors as the product of the following **seven primes**.

```text
3
43
283
659
165768537521
762394321774681
359687424377961714750891763743933975334959200103759485840227631801
```

The numerical input is from the [Cunningham Project, Table 2+](https://github.com/postvakje/Reformatted-Cunningham-Project-tables/blob/main/pmain422_table2%2B.json). Lean verifies the product and all primality certificates. Each prime is assigned to a position of the cycle by `allocate_prime_tokens`. At most seven positions have $d_i\ne1$. Among eight disjoint blocks of 27 edges, one therefore has every $d_i=1$.

Put $M=3\cdot5\cdot11\cdot13\cdot19\cdot29=1\,181\,895$. All the $x_i$ are coprime to $M$. On each unit edge, $x_i+1$ is divided by 2 modulo each prime $q\mid M$. Since 2 is a primitive root at each $q$, any nonzero starting residue of $x_i+1$ visits 1 in at most $q-2\le27$ steps. That would give a multiple of $q$ among the $x_i$. Hence the starting value of $x_i$ in our block is $-1$ modulo $M$. The Lean proof checks these small residue implications directly.

## Verifying every continuation

Rotate to that starting value. A multiplier $d$ sends the current residue $x$ to $(dx-1)/2$ modulo $M$. Call $x$ live if it is coprime to $M$.

* `choices` distributes the list of remaining primes between the next multiplier and its unused complement. The lemma `divide_choices` proves completeness from divisibility of a product by a prime.
* `exclude` checks all choices with multiplier different from 1. Each consumes at least one prime. Seven recursive levels suffice. Exhausting the recursion early would require the list to be empty before the test could succeed.
* `track` tests a predicate before each possible departure from a run of unit edges. It stops only at a nonlive residue or the fixed residue $-1$, where it checks the predicate once. A run still live and moving at the fuel limit would cause a failed check. Thus the finite bound on this computation places no length restriction on an actual run.
* `blocked` records a successful test at a live position and a list whose product equals the remaining product. The lemma `blocked_next` preserves this property across both kinds of edges. At the end of the lap the remaining product is 1 and the residue is again $-1$. The lemma `blocked_final` excludes exactly that combination.

In particular the test rules out a return even if the gaps are allowed to have arbitrary lengths. Earlier [three-break proofs](../squarefree-lean/README.md) had only three exceptional positions to track. Here all groupings of the seven factors are covered.

## Reproduction and attribution

The [verification record](checks.json) gives the source hash, base revision, imports, command settings, guard verdict and two measured checks. In a complete checkout of [open-math-agents at this revision](https://github.com/lefttosolve2/open-math-agents/tree/89338eb680a5971e15c3b869d2270a4178ac7c39), place the linked file under `proofs/` with its original name. Then run

```sh
tools/oma.sh check OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R1.H2.R1.H2.R1.H2.R1.H2
```

Locally the file passed the upstream file linter, the merged dependency scan and the upstream Lean guard. The axiom list was `propext`, `Classical.choice` and `Quot.sound`. We used the Lean kernel for the finite calculation. No native evaluation or primality oracle is trusted.

We used [@PatrikCarvalho's split](https://github.com/lefttosolve2/open-math-agents/blob/89338eb680a5971e15c3b869d2270a4178ac7c39/reductions/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R1.H2.R1.H2.R1.lean), [@walterreade's remaining case](https://github.com/lefttosolve2/open-math-agents/blob/89338eb680a5971e15c3b869d2270a4178ac7c39/reductions/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R1.H2.R1.H2.R1.H2.R1.lean), the [November cycle analysis](../A245211-research.tex), and the cycle, modular and Lucas lemmas adapted from [@TheLittleOne1234](https://github.com/lefttosolve2/open-math-agents/blob/89df169101f8c1aaf8475c5df75cb340da47e1da/proofs/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H3.R1.H2.lean). See [the license](LICENSE) and [notice](NOTICE). A useful next test is a support size for which arbitrary unit runs admit a modular cycle but the prescribed total length is impossible.
