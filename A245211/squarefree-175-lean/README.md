# The 175-factor obstruction in A245211

Blake Stone research repository · 1 January 2027 · Developed with OpenAI Codex

**Theorem.** Let $d_0,\ldots,d_{174}$ be natural numbers of product $2^{175}+1$ with cyclic subscripts. For each $i$, start at $s=0$ and, in order from $j=0$ through $174$, update

$$s\longleftarrow d_{i+j}s+2^j.$$

Write $x_i$ for the final value. For some $i$ there is an integer $q$ with $1<q<2^{174}$ and $q\mid x_i$.

This proves the [175-factor step on Left to Solve](https://lefttosolve.com/p/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H1.R1.H1.R1.H3). The theorem does not require the three hypotheses on the multipliers modulo 3. It also works without assuming the folded values are distinct or that a squarefree integer has already been constructed.

The [Lean file](OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H1.R1.H1.R1.H3.lean) proves `ElevenFactors.divisor` and specializes it to `OMA.solution`. The [independent Python check](replay.py) reads the explicit data from that file and compares two sets of residues directly. [Local guard and toolchain details](checks.json) accompany the proof.

## From ordered factors to a residue cycle

A direct shift of the fold gives

$$2x_{i+1}+1=d_i x_i.$$

Indeed the fold of length $176$ starting at $i$ is $d_i x_i+2^{175}$ from the last step, and $(2^{175}+1)+2x_{i+1}$ on separating its first term. Each $x_i$ is at least $2^{174}$ by the last summand alone.

Put $M=3\cdot5\cdot11\cdot13\cdot19\cdot29\cdot37\cdot53\cdot59=136744069605$. If a vertex is not coprime to $M$, its gcd with $M$ works as $q$. Assume instead that every vertex is a unit modulo $M$. The eleven prime factors of $2^{175}+1$ in the order used below are

$$3,\ 11,\ 43,\ 251,\ 281,\ 1051,\ 4051,\ 86171,\ 110251,\ 347833278451,\ 34010032331525251.$$

The product and 28 primality certificates, including auxiliary primes, are checked by exact arithmetic. Each nonunit multiplier $d_i>1$ spends a nonempty subset of the eleven factors. A unit multiplier divides $x+1$ by two modulo every probe. For each prime $p$ in $M$, 2 runs through all nonzero residues, so $p-2$ consecutive unit edges force $x=-1\bmod p$ throughout that run. Otherwise $x+1$ encounters 1, which is impossible.

## Forcing a vertex equal to $-1$ modulo $M$

A gap count alone only guarantees 15 consecutive units. We give the extra argument that makes the larger modulus available.

Call the endpoint of a nonunit edge a landing if it is $-1\bmod 40755$, where $40755=3\cdot5\cdot11\cdot13\cdot19$. Give prime 1051 weight 3 and the last prime weight 2. All the others have weight 1, giving total weight 14. Starting at residue $-1\bmod 40755$, there is no return ending in a nonunit with total weight at most four. This is a short finite check. Try every nonempty subset within the remaining weight and follow unit edges until a forbidden residue or a return. Leading unit edges fix the starting residue. There are 878 calls in the independent check, including its initial call. Every arc from one landing to the next consequently costs at least five, and there are at most two landings.

Suppose no vertex is $-1\bmod M$. Each unit run then has length at most 56. The run immediately after any nonunit edge not ending at a landing has length at most 16. The constants here come from the largest probes 59 and 19.

To bound all the short runs simultaneously, assign the following prices to the eleven factors, in the order above,

$$139,\ 155,\ 198,\ 143,\ 115,\ 186,\ 146,\ 125,\ 198,\ 186,\ 374.$$

Let $V$ be the table of 429 nonnegative integers in the Lean file, indexed from 0. It is encoded in nine-bit fields. The two checked inequalities below use arguments reduced modulo $429=3\cdot11\cdot13$.

$$
\begin{aligned}
22+V(y)&\le V(2y+1) &&\text{for units }y\ne-1,\\
V(pa)+374\,\mathbf1_{pa=-1}&\le V(a)+\mathrm{price}(p) &&\text{for all }a\text{ and all eleven }p.
\end{aligned}
$$

These inequalities were found by linear optimization, then checked as integer inequalities at every argument. The second extends to any nonempty product of available primes by summing and retaining only the final nonnegative surcharge.

Let $h_i$ be the number of consecutive unit edges beginning at vertex $i$. Define

$$B_i=V(x_i)+22h_i\,\mathbf1_{x_i=-1\bmod429}.$$

Then

$$22+B_{i+1}\le B_i+\mathrm{price}(d_i)+880\,\mathbf1_{\text{landing at }i+1}.$$

For $x_{i+1}\ne-1\bmod429$, use the first inequality and then the multiplier bound when $d_i>1$. If the next residue is $-1$ and $d_i=1$, the preceding residue is the same and $h_i=h_{i+1}+1$. Otherwise the surcharge $374=22(1+16)$ covers the incoming step and up to 16 following units. The additional $880=22(56-16)$ covers the remaining possibility at a landing.

Summing around the cycle gives $3850=22\cdot175\le1965+2\cdot880=3725$, a contradiction. We may therefore rotate to $x_0=-1\bmod M$.

## Separating two short walks

Choose the edge containing prime number six when counted around the path, with factors in a common edge grouped together. Both the prefix before that edge and the suffix after it spend at most five primes. If $x,y$ are the vertices on its two sides, $w$ is the product left after the prefix, $d$ the edge multiplier and $u$ the suffix product, then $w=du$ and

$$wx=u(2y+1)\pmod M.$$

Try all prefixes and suffixes from the identified residue. The forward walk keeps $x$, updates it to $(dx-1)/2\bmod M$, requires $\gcd(x,M)=1$ and records $wx\bmod M$. The reverse walk keeps $z=uy$. Crossing a multiplier $e$ backwards sends $(z,u)$ to $(2z+u,ue)$, with both coordinates reduced modulo $M$. Test $\gcd(z,M)=\gcd(u,M)$ and record $2z+u\bmod M$. In particular, no inverse of a multiplier sharing factors with $M$ is used.

Before taking the next nonunit, each walk may stop now or after unit steps. A unit step fixes $x=-1$ on the forward side and $z=-u$ on the reverse side. Away from those states the computation checks that the legality test eventually fails. In Lean the last step of a bounded walk accepts only a failed legality test. Running out of recursion fuel cannot silently discard a legal position.

| Factors spent | Forward visits | Reverse visits |
|---|---:|---:|
| 0 | 1 | 1 |
| 1 | 9 | 20 |
| 2 | 106 | 227 |
| 3 | 1,171 | 2,056 |
| 4 | 10,424 | 16,093 |
| 5 | 81,189 | 109,506 |
| Total | 92,900 | 127,903 |
| Distinct keys | 92,900 | 127,889 |

There is no common key, even without checking whether the two walks consume disjoint prime sets. This contradicts the displayed congruence.

To avoid sorting the two sets inside Lean, the function `mark` takes the parity of three bits. A key $x$ selects them by its residues modulo $94109,94111,94117$. One can find the tables by treating each desired bit sum as an equation, eliminating a bit occurring in only one remaining equation, then assigning the bits in reverse order. The proof uses no assumption about this construction, collisions or the distribution of residues. The kernel checks a true result for every required forward key and a false result for every required reverse key. Sixteen forward and twenty-five reverse checks partition the computation. The lemmas `gather_left` and `gather_right` prove that all the parts cover the original searches.

## Scope, verification and sources

Run `python replay.py` here with Python 3.10 or later and assertions enabled. It parses the numerical witnesses, explores the walks with subset masks, checks that the two sets are disjoint and verifies the bit tables. The formal proof uses its own recursive subset enumeration. The Lean calculation uses `decide +kernel`. No Python assertion or optimization output is an axiom of the Lean theorem.

The file passed the upstream linter, merged dependency linter and `#oma_guard` for the exact target. The revised proof collects the 41 checks in one theorem named `separated`. Its local check using Lean 4.33.1 on Windows with `-j1 --json -M 6900` finished in 1,331.65 seconds with a peak working set of 6,121 MiB. The previous version checked with asynchronous elaboration disabled and ran out of memory on a second trial with the default elaborator. Grouping the checks resolved that local failure. The output of `#print axioms` for `OMA.solution` was `[propext, Classical.choice, Quot.sound]`. The [record](checks.json) pins all nine reduction files, three checker files, the Lean settings and the proof digest. These results document local verification. The time and memory can differ on the upstream service.

The [November argument](../A245211-research.tex) supplies the cycle and the [329-factor certificate](../squarefree-329-lean/README.md) provides the earlier fixed-residue approach. We used the reduction by [@para1lel](https://github.com/lefttosolve2/open-math-agents/blob/dc682fe78f5d80dbee9490c1bb9fbfe806fa2580/reductions/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H1.R1.lean), including its cyclic reindexing, and [@science-prince's split](https://github.com/lefttosolve2/open-math-agents/blob/dc682fe78f5d80dbee9490c1bb9fbfe806fa2580/reductions/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H1.R1.H1.R1.lean). Lucas lemmas were adapted from [@TheLittleOne1234](https://github.com/lefttosolve2/open-math-agents/blob/89df169101f8c1aaf8475c5df75cb340da47e1da/proofs/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H3.R1.H2.lean). Numerical inputs come from the [Cunningham Project tables](https://github.com/postvakje/Reformatted-Cunningham-Project-tables). See [license](LICENSE) and [notice](NOTICE).

The [full fixed-point conjecture](https://oeis.org/A245211) remains open. A useful next test is a count divisible by three where several copies of 3 occur and the two searches have common residues that require incompatible multiplicities.
