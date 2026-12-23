# Ordinary diameter two

23 December 2026 · [Two-page brief](brief.pdf) · [Search log](notes.md) · [Paired construction](proof.md) · [Cubic result](README.md)

**FAILED** I found no coefficient strictly above $\sqrt2-1$ for ordinary undirected diameter two. The [existing Lean result](../2026-12-23-parity/README.md) still applies. The robust theorem for growing multiplicity gives no such improvement at $m=1$.

| Source | Formal comparison |
| --- | --- |
| [Bevan, Erskine and Lewis, p. 2](https://arxiv.org/pdf/1506.04962#page=2) “CC(d, k) is the largest order of an undirected circulant graph with degree d and diameter k.” We seek a larger lower limit for $CC(D,2)/D^2$. | [Previous `RootTwo.lean`](../2026-12-23-parity/lean/RootTwo.lean) proves `theorem sqrt_two_sub_one (c : ℝ) (hc : c < Real.sqrt 2 - 1) : ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, c * (D : ℝ)^2 < (N : ℝ) ∧ ExactTwo N D`. The `m = 1` [graph version](../2026-12-23-parity/lean/GraphTheorem.lean) uses Mathlib's `ediam = 2`. |
| Auxiliary question from the parity construction. Can two symmetric sets, one in each parity, each cover the whole even subgroup by sums within that set? | [`Spread.lean`](lean/Spread.lean) proves `theorem paired (a b : ℕ) (hb : 0 < b) (h : 256*a < 198*b) : ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ (w : ℕ) (_ : NeZero w) (φ : ZMod w →+ ZMod 2), w%2=0 ∧ a*D^2 < b*w ∧ Good w φ D`. |

**LEAN-VERIFIED** The auxiliary construction covers an index-two subgroup of size $w/2$ with each set separately. From [`DoubleSeed.lean`](lean/DoubleSeed.lean),

```lean
def Good (n : ℕ) (φ : ZMod n →+ ZMod 2) (d : ℕ) : Prop :=
  ∀ e : ZMod 2, ∃ S : Finset (ZMod n), S.card ≤ d ∧
    (∀ a ∈ S, -a ∈ S) ∧ (∀ a ∈ S, φ a = e) ∧
    ∀ z : ZMod n, φ z = 0 → ∃ a ∈ S, ∃ b ∈ S, a+b=z
```

This does **not** cover all targets with two jumps. The size guarantee for the covered subgroup has limiting coefficient $99/256\approx0.38672$. The gain comes from using the two sets in separate projections at [diameter three](README.md).

**LEAN-VERIFIED** [Follow-up on necessary odd sums](../2026-12-23-odd-sums/README.md). A strict improvement above $\sqrt2-1+\varepsilon$ would force a finite witness with a positive proportion of even targets requiring two odd jumps. The [uneven-class experiments](../2026-12-23-odd-sums/notes.md) and [collision theorem](../2026-12-23-odd-sums/columns.md) pursue the next question below.

## Why it matters and where to look next

The quadratic counting upper coefficient is $1/2$. The existing parity recurrence $x\mapsto2x/(1+x)^2$ cannot cross $\sqrt2-1$ from below. [`ComparisonStrong.lean`](../2026-12-23-parity/lean/ComparisonStrong.lean) proves this for the recurrence alone.

**Expert check first.** In a proposed improvement by parity, measure the odd targets covered by mixed sums and the *additional* even targets covered by odd-plus-odd sums, charging each signed jump. We looked for label sets leaving just one subgroup to the latter sums. The [two searches](notes.md) found no admissible small configuration in the tested ranges. The next useful question is whether uneven numbers of labels across residue classes permit a near-complete mixed sumset while filling a positive fraction of the even targets missed by the even set.
