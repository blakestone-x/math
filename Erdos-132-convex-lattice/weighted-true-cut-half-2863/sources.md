# Proof inputs and exact replay

Checked 2026-12-14. An internal mathematical result with a computer-assisted finite reduction for the explicit cut sector in [theorem.md](theorem.md). No external review, novelty priority, Lean formalization, or resolution of unrestricted order 21 is claimed.

## Pinned inputs and comparison

* [1960, §1](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md): cut and active geometry, also proved locally here. SHA-256 `7f6e3aa1c37a6b4c1ce0770f9d4f8f614113ab288f470eecb8ee67d8ce3b0880`.
* [2795](https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md): common-minimum two-component seam reduction. SHA-256 `a925a9b12fd222d22d0815866d3a3525a75dc985d022b3a63f7bd7ba603c105b`.
* [2803](https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md): common selected span, strict lower bound, mixed-neighbor conditions. SHA-256 `2a1279a928a9473ed29639d7567cb9e3f8ce6bef42f311b01ec114b1190568c7`.
* [2812, §1](https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md): scale and nonstar requirement in the original word. Only the pre-branch scale argument, not the no-pins conclusion, is used. SHA-256 `eb52ba733dd471347c100fe5478e65acea3e604ccb9d60b782ff358f14ac116d`.
* [2797](https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md): a supported mixed minimum is a matching contact; all unit partners of its inactive end are mates of the active, with at most two such partners. SHA-256 `febc7130e42e40af67bd18c262a2d30f6cdd62205c999a2a164d23973c1ed996`.
* [2787, Theorem A](https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md): short active pairs are true siblings. SHA-256 `96ceb7acbc155f7d0c271e20419027da856647f6a159b13c17adf2be04d83515`.
* [1319](https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md): upper bound on the next length above a rich minimum. SHA-256 `2e4504f196917ba3f946919c36cf6dace9cae4f23f9616b3caab72cc294cc3ed`.
* [2454](https://github.com/blakestone-x/math/blob/c39a548468f5773eab56f8f055c77ee0c0f45465/Erdos-132-convex-lattice/rich-minimum-nonstar-cut-arc-rank-bound-2454/theorem.md): previous cut-arc method, unweighted seven-step transport and regular chains, cited for comparison. The finite profiles and the numerical regular-arc obstruction here are proved separately. SHA-256 `2f7fb1bd7fe4aa5ef913c3815c365556b9a0d8bce4b4ff0c9b7d7d9530081aad`.

## Reproduction

```sh
sha256sum -c 2863.sha256
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

Use Python 3.9+ standard library with assertions enabled. All Gram calculations are integer row reductions over the rational span, and numeric constants are rational. Output reports the actual enumerated profiles, including both endpoint-tie possibilities when extending from seven strict slots, and the eight-slot test. Endpoint rank 9 is permitted even though the cut itself already has rank 9. No strict comparison to the final cut is assumed.

The transport stage uses three-index orientation data only with a middle active in three different blocks. The last-stage arrays keep all inner and outer members as different sites at their original distance ranks. The Gram test requires only vanishing minors of the translated planar Gram matrix; no assumed distances to unlisted sites are introduced. The public comparison with 2454 concerns the choice of roster: here a selected pivot pays one extra slot in addition to its active slot, with no slot for any other kind of diameter-isolate.
