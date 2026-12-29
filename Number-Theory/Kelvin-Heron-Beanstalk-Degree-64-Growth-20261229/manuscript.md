---
title: "Synchronized growth certificates for Heron beanstalks"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For the closure H_n of the integers 1 through n under positive integer triangle areas, we exhibit a 31-node six-layer homogeneous witness giving a uniform growth lower bound of degree 64 for its supremum. Independent exact closure algorithms extend the completed initial cases from n=64 to n=79. We also prove that a bounded family of common-scale self-reproducing templates does not exist. General finiteness remains unresolved."
---

# Problem and theorem

Let H_n be the smallest set containing 1,...,n and closed under the following operation: if a,b,c belong to H_n, are the sides of a nondegenerate triangle, and its area is a positive integer, then that integer belongs to H_n. Repeated side lengths are allowed. Write h(n)=sup H_n, allowing infinity. Philip Weiss asked in MathOverflow 515749 (October 2026) whether every H_n is finite and why the largest values jump so dramatically. The primary source reports completed finite results through n=64, including especially large jumps at 26 and 52.

**Theorem.** For every n≥68,

$$
h(n)\ge A\lfloor n/68\rfloor^{64},
$$

where A is the exact integer (spaces separate groups of three digits)

312 132 350 962 026 396 182 343 018 373 586 369 196 788 208 029 509 451 174 640 825 139 200 000 000.

In particular h(n)=Ω(n^64) uniformly, with the convention that infinite h(n) satisfies the bound. The witness does not establish finiteness, infinity, an upper growth rate, or optimality of the exponent. The finite numerical extension through n=79 is a separate result.

# Homogeneous synchronized layers

For a seed N, let A_0(N)={1,...,N} and A_(r+1)(N) consist of all positive integer areas formed with triangle sides in A_r(N). Unlike H_N, each layer only uses immediately preceding layer entries. This restriction gives a useful common-scale identity: for integer s≥1,

$$
x\in A_r(N)\quad\Longrightarrow\quad s^{2^r}x\in H_{sN}.
$$

The proof is induction. Initial entries multiply by s and lie in [1,sN]. At the next layer all three sides have the same scale s^(2^r); an area therefore scales by its square, by homogeneity of Heron's formula. Positivity, integrality and triangle inequalities persist. Setting s=floor(n/N), monotonicity H_(sN)⊆H_n proves the growth inequality from any verified synchronized witness.

The attached 31-node certificate has 15,6,4,3,2,1 entries in the successive six layers from N=68. Its root is A above. Every first-layer side is in [1,68], and each subsequent side occurs in the immediately preceding layer. For instance the first triangle (20,20,24) has area 192; at layer two, (192,756,780) has area 72576. The final two fifth-layer values are

19 082 830 226 559 619 586 913 269 522 104 320 000

34 076 482 547 427 892 119 487 981 289 472 000 000.

The final layer takes the first as one side and the second twice, yielding A. The entire certificate, not just these illustrative nodes, is in verify-closure.js and checked by exact integer arithmetic. Thus A∈A_6(68), giving exponent 2^6=64. Two other independent verifiers used the squared-side identity and binary integer square roots instead of the product calculation and confirmed all strict triangle inequalities and every preceding-layer dependency. The exponent is a consequence of synchronized homogeneous growth, not a fit to finite data.

Full synchronized-layer exploration also gave the large roots already appearing in the question at 26 and 52; those are consistent with four- and five-deep homogeneous growth. This explains one mechanism for immense jumps, but not the entire closure dynamics.

# Exact finite closure enumeration

Maintain an insertion-order list L of distinct positive integers and a processed cursor. Start with the empty list, add the next seed n if absent, and process each pending insertion index j in order. Enumerate all triples of indices i≤h≤j. Thus every unordered multiset of entries is processed exactly once when its largest insertion index is handled; repetitions are allowed. Append only valid new integer areas. The exact area test sorts sides a≤b≤c, rejects a+b≤c, and uses

$$
16A^2=(a+b+c)(-a+b+c)(a-b+c)(a+b-c).
$$

Reject a product not divisible by 16, use exact modular square residue filters on the quotient, and test integer square root by exact squaring. No approximate calculation can certify an area.

If a seed's cursor catches up with the list, every triple of its current elements has been processed. The list is then closed. Every element was constructed within H_n, and a closed superset of the original seeds must contain H_n. Hence the finished list equals H_n exactly. Reusing the closed list for n+1 is valid by monotonicity. When a cap on the list's size is exceeded, terminate and report an unfinished closure, never a proof of infinity.

The root implementation and two independently written exact implementations agree on all finite closures through 79, and the original source table through 64. Important new plateaus:


- n=64: 328 entries, maximum 19 082 830 226 559 619 586 913 269 522 104 320 000 (source maximum at 52).

- n=65: 502 entries, maximum 29 118 088 114 257 232 035 695 296 512 000 000 000 000.

- n=68: 600 entries, maximum A, the degree-64 witness root.

- n=70: 632 entries, maximum 2 700 195 946 492 959 996 564 262 301 503 768 030 269 728 296 316 609 123 032 556 542 982 055 002 112.

- n=73: 704 entries, maximum 10 818 208 855 052 550 683 627 937 089 171 210 516 891 054 612 740 475 583 289 276 534 923 239 199 080 448.

- n=79: 977 entries, same maximum as 73. The full row-by-row output is attached.

At n=80 the run exceeded its declared cap of 1,000 entries, stopping with 1,003 distinct entries and 987 processed entries. The total exact triple checks through that stopping point were 160,738,214. This is an unfinished computation. It proves neither finiteness nor infinity of H_80. A separate synchronized-layer run for n=80 found empty seventh layer, but those layers omit mixed-age triangles, so that is also not a finiteness proof.

# A bounded self-reproduction obstruction

Consider a sufficient mechanism for infinity: a finite nonempty S⊂positive integers and integer c≥1 such that cS⊆Area(S), where Area(S) denotes all integer areas of nondegenerate triangles with sides in S. If H contains λS for integer λ≥2, homogeneity forces it to contain cλ² S. Iterating λ_(j+1)=cλ_j² produces an unbounded sequence. Thus such a finite normalized template would certify infinity for a suitable finite seed.

We rule out all S⊆[1,500] of this form. If M=max S, the largest possible integer area from sides≤M is at most M²/2, hence cM≤M²/2 and c≤M/2≤250. The supplied search even examines c to 1000. It enumerates all unordered Heronian triangles with side lengths≤500; exactly 4,740 qualify. For each integer c, each such triangle of area A divisible by c gives a hyperedge from its three sides to target A/c when the latter is ≤500. Start with every number in [1,500]. Delete any target with no generating hyperedge all of whose inputs still survive; continue to a fixed point. Any feasible template must survive every round by induction, and every nonempty fixed point is itself a template. Thus an empty final set certifies exclusion for that c.

The attached small-range code performs exact integer product arithmetic (bounded well below 2^53) with candidate square roots verified by exact squaring. All fixed points are empty. Independent BigInt-style checks used a different pruning order and the sufficient sharper multiplier limit 250, with the same result. This exhausts only the stated finite normalized common-scale template family, not all possible growth constructions or general infinity.

# Scope and verification

The 31-node witness verifies the mathematical lower bound without the large closure scan. Two separately implemented exact closure computations independently reproduced the 79 finite closures and the precise cap-80 stopping state. A second primary-source search found no later source table or matching degree-64 bound. No definitive priority or external referee acceptance is claimed. The open difficulty remains to prove H_n finite for all n, or to obtain a rigorous unbounded witness for a particular finite seed.

# Reference

Philip Weiss, Are Heron beanstalks always finite?, MathOverflow 515749 (5 October 2026). https://mathoverflow.net/questions/515749
