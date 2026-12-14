# A 22-point counterexample must have one diameter tree and no unit cut (3023)

Let $S$ be a set of 22 distinct points in the Euclidean plane. A positive realized distance is **rare** if at most 22 unordered pairs of original sites realize it. Its **diameter graph** has all sites as vertices and joins each pair at the diameter. A component is **edge-bearing** if it contains at least one edge. Normalize the second-greatest distinct distance to one, and call an original unit pair with both endpoints isolated in the original diameter graph an **actual cut**.

**Theorem.** If the original diameter graph has a cycle, if at least two of its components are edge-bearing, or if an actual cut exists, then two distinct realized distances are rare. Thus any counterexample at order 22 must consist of one original edge-bearing diameter tree and diameter-isolates, with no actual unit cut. This is a reduction, not a proof for that remaining class.

**Proof.** A second realized distance exists: four mutually equidistant planar points of separation $a>0$ would give three displacement vectors at one of them with positive-definite Gram matrix $a^2(I+J)/2$, which has rank three.

A cycle is excluded by [2199]. An actual cut is handled by [3002]. It remains to consider the original forest without cuts and with at least two edge-bearing components. If there are at least three, apply [2961]. If there are exactly two, treat a single edge as a star. When both components are stars use [2215]; when neither is a star use [2990].

It remains to prove rarity with exactly one nonstar and one star. Suppose fewer than two distances are rare. Write $D>1$ for the diameter, $m$ for the original minimum, and $i$ for the original number of diameter-isolates with no unit partner. By [2965], $m>D-1$, $i\ge1$, and there is at least one actual selection at a retained pivot of the nonstar, with actual displacement $m>1/13$. Its two unit contacts are the original extreme diameter mates of its pivot. This normal form only suppresses strictly intermediate true leaves in *describing* the path; it does not delete sites for distance counts. The nonstar's retained order $t$ is one of 5, 6, 7 and 8.

* For $t=5$, use [2977].
* For $t\in\{6,7\}$ and $i=1$, use [2989]. At $t=6$, $i\ge2$, there is an actual selected span $x$ by [2965]. Use [2984] if $x^2<D(D-1)$ and [2991, Theorem A] if $x^2\ge D(D-1)$.
* For $t=7$, $i\ge2$, apply the original order-22 two-pin transfer in [3018]. In the original no-cut ledger there are at least two genuine home selections of displacement $m>1/13$, as required by that transfer.
* For $t=8$, apply the original order-22 one-nonstar corollary in [3011].

All antecedents provide two rare distances with original multiplicities. These alternatives contradict the proposed failure. ∎

Batch 3023 is a public-scope synthesis of the exact pinned antecedents, not a new priority claim or formalization.

Proof replay: `sha256sum -c 3023.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The latter checks the structure of the frozen reference table; the case proof is above.

[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2215]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[2961]: https://github.com/blakestone-x/math/blob/e54ec8601fe862a0a8e7bd932fc9d46d4c41eb06/Erdos-132-convex-lattice/n22-higher-component-closure-2961/theorem.md
[2965]: https://github.com/blakestone-x/math/blob/94c0745c2ba1ae9232c6998b49ca1d3962dcf921/Erdos-132-convex-lattice/n22-one-nonstar-normal-form-2965/theorem.md
[2977]: https://github.com/blakestone-x/math/blob/2f74cb16ed395851786066b384f9069e45fb85f6/Erdos-132-convex-lattice/n22-no-cut-retained-five-2977/theorem.md
[2984]: https://github.com/blakestone-x/math/blob/b3400635681487cb3591590ea2490daf93ad0236/Erdos-132-convex-lattice/n22-no-cut-sole-nonstar-six-eight-strict-2984/theorem.md
[2989]: https://github.com/blakestone-x/math/blob/703ae4d835bdbc103a5e93846778f5c16818bf8e/Erdos-132-convex-lattice/n22-cut-free-matched-boundary-one-pin-2989/theorem.md
[2990]: https://github.com/blakestone-x/math/blob/27fafd112c7dd3a6416c0c2332891052b9a1ffba/Erdos-132-convex-lattice/n22-two-nonstars-all-pins-all-cuts-2990/theorem.md
[2991, Theorem A]: https://github.com/blakestone-x/math/blob/12fa6f69e15367fcb798fff97861b08617e0e771/Erdos-132-convex-lattice/n22-no-cut-p6-multipin-wide-equality-2991/theorem.md
[3002]: https://github.com/blakestone-x/math/blob/f5ff61ecff94d5886218f3e09004f7d7e39ca0b7/Erdos-132-convex-lattice/n22-any-actual-cut-3002/theorem.md
[3011]: https://github.com/blakestone-x/math/blob/6bf3cebb2dc810cbfaac40ba28cec1d7c208ae9c/Erdos-132-convex-lattice/selected-eight-path-ten-lengths-3011/theorem.md
[3018]: https://github.com/blakestone-x/math/blob/3184284940e0f89587b465041f552dfa1845c44d/Erdos-132-convex-lattice/selected-seven-path-nine-lengths-3018/theorem.md
