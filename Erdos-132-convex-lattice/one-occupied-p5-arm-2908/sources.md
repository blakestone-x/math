# Inputs and reproduction

Pinned text and SHA-256 checks, 2026-12-14:

* [2897](https://github.com/blakestone-x/math/blob/6e96fa5e687f76463a7d6c3a63ad413f2e9c1d42/Erdos-132-convex-lattice/matched-boundary-true-cut-budget-2897/theorem.md) (`6f793aa230abf9c42b50fa75c26dbce0704ed2bfd759c33a2f24982690f48fdb`): Original residual rows, unit identity (2), and scale table for retained order five.
* [1960](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) (`7f6e3aa1c37a6b4c1ce0770f9d4f8f614113ab288f470eecb8ee67d8ce3b0880`): Original half-period, spokes, switches and four occupied arm slots.
* [2863](https://github.com/blakestone-x/math/blob/07a09927aad7a5bcc902eaeb1e730b0014990811/Erdos-132-convex-lattice/weighted-true-cut-half-2863/theorem.md) (`46f98c6cb817485570d60bf24a147c3747fbd5b0cfe7f6c33957320a414e85d5`): Section 1 only: actual ten labels and rich-minimum ratio with its cited inputs.
* [2797](https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md) (`febc7130e42e40af67bd18c262a2d30f6cdd62205c999a2a164d23973c1ed996`): Parts 1 and 2 for an original diameter forest with two components containing edges.
* [2858](https://github.com/blakestone-x/math/blob/5bcf0c033999f3d74821b9d2e77a3e5ba0df7348/Erdos-132-convex-lattice/p5-two-pins-one-occupied-small-span-2858/theorem.md) (`a93383af56cc7ec9f3446a9439770c52674d0141751bcdebb1b02e0f7d7a6a62`): Prior theorem for the strict small-span subcase. Section 2 supplies the centered frame; its vacant-jump witnesses and strict order of the two spans are not assumed.
* [2858 checker](https://github.com/blakestone-x/math/blob/5bcf0c033999f3d74821b9d2e77a3e5ba0df7348/Erdos-132-convex-lattice/p5-two-pins-one-occupied-small-span-2858/verify.js) (`6078642468936ac5dd9b638c13a31d3cd45a7c387329db8abd19662ec6296205`): Source of the directed fixed-point primitives. The occupied-arm masks, home incidences and case test here are separate.

The only new case claimed beyond the earlier narrow-span proof is the complement, including equality, with the hypotheses in [theorem.md](theorem.md). The present local test recomputes both branches and uses no committed result about larger retained orders except the reductions just identified. It does not use a no-cut closure, a size-six extension, a priority claim or a peer-review assumption.

Run the checks below from this directory with Node.js 20 or later. No packages are required.

```sh
sha256sum -c 2908.sha256
node verify.js | diff -u replay.txt -
```

In each form the eight entries of the attempts vector count calls of the arm test in order $j=0,1,3,4$, at each index positive then negative vertical offset. A branch may close from the home sites alone. The four checks at the start of the replay are local metric controls, not assertions that a whole cut, set of 21 sites, or prescribed full incidence pattern with those data exists.

Take $D=27/25$, $T=P_0+(1/2,-\sqrt3/2)$. Test the adjacent form, terminals at $x=9/25$ and at $x=\sqrt{D(D-1)}$, and the split form. In the split check the continuous residual
$$
 2a\sqrt{1-a^2}-a-(D^2-1)/(2Dx),\qquad a=x/(2D)
$$
has opposite strict signs at $x=.41577$ and $.41578$, certified by the script. A zero realizes the split switch equation $\sin\alpha=\sin(\eta+\alpha/2)$ at $\eta=\alpha/2$. The enclosure covers that whole bracket. In each control the other displayed distances from $T$ have squares strictly between $1/25$ and one. The local intervals already certify at least 14, 15, 14 and 21 distinct squared lengths respectively. Thus the metric stage admits individual terminal contacts even though the label test rejects them. Neither the control intervals nor any presumed strict inequality between $x$ and $L$ restrict the main search.
