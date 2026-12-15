# Big Math Research — checkpoint 20

**14 December 2026 (US Central) · Six GPT-6.3 Astra / extra-high research tracks, six hostile reviews and one cross-package audit**

This checkpoint completes the finite cost-two population table, proves two further accumulation levels in the restricted Shankar hierarchy, and establishes the generic monodromy and local laws of the 378 quadratic defect pairs. Three other tracks give new effective or second-order theorems. Every claim is an AI-assisted proof proposal awaiting external specialist review, formal verification and priority confirmation.

## Complete theorem-level results in their stated scope

### 1. Complete cost-two table and sharp finite-formula onset

The [complete table](../Greedy-Bh/tenth/cost/density/finite/table/README.md) lists all 23,323 values. The 3,762 values previously computed only on demand sum to 696,362,471,493,361. Overall the count is positive at 18,330 orders and totals 596,029,498,186,192,481,685.

For the repaired thirteen-inequality count \(L(h)\), the inequality \(L(h)\le N_2(h)\) has sharp permanent onset 800, failing at 799 with \(L=2,175,787\) and \(N_2=98,744\). Exact equality has sharp permanent onset 5,647, failing at 5,646 by one. Exactly 463 orders have a nonzero signed correction: 412 positive and 51 negative. A repaired six-part predecessor replay and independent modular cone calculations passed. A second complete replay of every new search remains desirable.

### 2. Two more Shankar accumulation levels

The [twin-accumulation package](../Shankar-lattice-words/log-concavity/twin-accumulations/README.md) proves that \((44,4)\) is the unique equality at stage \(\omega\cdot2+45\), with exponent

\[
\log_{155/122}\!\left(\frac{2116563438732809275}{1325539473563033572}\right)=1.954746313366800\ldots .
\]

It classifies every stage through \(\omega\cdot4+4\), including two further accumulation levels with left limits \(\log_{5/4}(47059375/30353688)\) and \(\log_{3/2}(57245/25803)\). The main and alternate central covers contain 1,865,520 and 2,013,777 boxes. The last upper-offset insertion occurs at rank \(\omega\cdot2+1,985,454\), less than \(3\times10^{-14}\) below the next column value. At \(\omega\cdot4+5\), \((51,32)\) is only an upper candidate; sharpness remains open.

### 3. Full monodromy and million-height rational exclusions

For the [378 generic quadratic defect pairs](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/parameters/irrational/monodromy/README.md), both the geometric and arithmetic Galois groups on the 756 roots are the full wreath product \((C_2)^{378}\rtimes S_{378}\). The asymptotic local-solubility proportion is \(\eta(1)\), approximately 63.21%, while each of the split and nonsplit proportions is \(\eta(1/2)\), approximately 39.35%, where \(\eta(u)=\sum_{j=1}^{378}(-1)^{j+1}u^j/j!\).

Independently, every rational defect-one exception must have parameter height, constant-term height and every rational-root height greater than one million. A split exception has primitive coefficient height at least 618,035,224,819. The finite certificate enumerates 12,029,803,890 triples over 83 prime fields and runs three exact height sieves. Existence of a rational defect-one quadratic remains open.

## Substantial partial theorems

### Tree-transmission cubic spectrum and effective denominators

The [cubic package](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/lines/spectrum/cubic/README.md) proves that every further tie has

\[
\lambda_1\lambda_2>2^{-20}K^{1/8},\qquad \lambda_1\lambda_3>2^{-20}K^{1/4},
\]

and exact denominator greater than \(K^{442/625}\). In 81 of 88 shifts the relevant gcd divides an explicit nonzero integer of absolute value at most 494. Seven exceptional shifts are controlled by seven exact 861-row jet ranks and degree-36 resultants. The ordinary cubic relation spectrum consists of fifteen minima with exponent \(2/15\) and four with exponent \(1/4\). The spectrum theorem remains ineffective; the absolute last tie is open.

### A369303 ordered cutoffs

The [ordered-cutoff package](../A369303/ordered/README.md) raises the necessary protected-band clearance thresholds to more than 61.53%, 98.59% and 99.97% before \(\tau_5,\tau_6,\tau_7\), and more than 99.59% of the no-8 subset before \(\tau_7\). Under one deficit, clearance allows at most six possible final-ten orders, including consecutive requests \(9h,7,97,7\). An exact artificial 23-step continuation realizes one order with a deliberately different seed history, showing compatibility with greedy choice. The actual giant counts and eventual leading-8 bit remain open.

### Erdős 614 second-order twelve-cycle scale

For finite admissible \(d\)-regular bipartite graphs of girth at least ten, the [cycle-scale package](../Erdos-614-fifteen-vertices/cycle-scale/README.md) proves

\[
\frac{24C_{12}}n\le d^7-\frac92d^6+O(d^{35/6}),
\]

with explicit nongood-path and support-boundary savings. Near equality forces an induced subgraph of order \(2d^5-11d^4+o(d^4)\) and mean degree \(d-o(1)\). In the connected side-transitive infinite mass-transport class, the coefficient improves to \(23/2\). This separates finite near-extremizers from that infinite class, but does not force a fixed positive nongood fraction or improve the unrestricted interval \([2/5,11/20]\).

## Review record and limitations

Six independent Astra/xhigh hostile reviews replayed or independently reconstructed the principal certificates. Review required one A369303 wording correction and two tree-proof precision edits; the PDFs and checks were rebuilt afterward. The greedy reviewer reconstructed every table row and used a different modular Brion computation at the critical orders. The Erdős reviewer independently checked all crossing cases, a 6,588-vertex cubic graph and a generalized-hexagon benchmark. No blocking mathematical error remained. A seventh cross-package audit checked links, theorem scope, inherited dependencies and open-problem disclaimers.

These are internal AI reviews, not external peer review. This checkpoint does **not** prove rational defect-one existence or nonexistence, the absolute last tree tie, the A369303 bit, or a better unrestricted Erdős 614 linear coefficient.

## Sharpest next questions

1. Decide whether the rational defect-one locus has any global rational point; local density and height sieves alone cannot decide this.
2. Prove or refute sharpness of \((51,32)\) at Shankar stage \(\omega\cdot4+5\).
3. Replace the 81 finite greedy corrections from the transfer by direct contact inequalities, and formally verify the complete table.
4. Make the cubic strip theorem effective for the 88 exact score cubics and derive an absolute last-tie bound.
5. Evaluate the true A369303 count before \(\tau_5\), using incoming-hole information strong enough to exclude all requests 95, 96 and 98.
6. Force a positive lower bound on \(q+\mathbb E\beta_o/d^6\) in finite regular Erdős-614 graphs, then extend beyond the regular girth-ten class.
