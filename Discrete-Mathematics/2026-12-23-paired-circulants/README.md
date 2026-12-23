# Undirected circulants of diameter three

23 December 2026 · [Two-page brief](brief.pdf) · [Proof](proof.md) · [Ordinary diameter two](ordinary.md) · [Search notes and prior work](notes.md) · [Lean transcript](verification.txt) · [Kernel replay](kernel.txt)

**LEAN-VERIFIED** For every real $c<99/1024$, every sufficiently large integer degree $D$ admits an undirected circulant of diameter exactly three with more than $cD^3$ vertices. Thus

$$\liminf_{D\to\infty}\frac{CC(D,3)}{D^3}\ge\frac{99}{1024}=0.0966796875.$$

This covers both odd and even degrees. The threshold depends on $c$. The theorem leaves the endpoint inequality at each finite degree and the value of the optimal coefficient open.

## Source and Lean statement

| Source | Lean 4 with Mathlib |
| --- | --- |
| [Bevan, Erskine and Lewis, p. 2](https://arxiv.org/pdf/1506.04962#page=2) “CC(d, k) is the largest order of an undirected circulant graph with degree d and diameter k.” | [Diameter.lean](lean/Diameter.lean) uses `circulantGraph` on `ZMod n` with a symmetric, zero-free connection set of size `d`. It proves `IsRegularOfDegree d` and `ediam = 3`. |
| [Same source, p. 2](https://arxiv.org/pdf/1506.04962#page=2) “For a given diameter k, we are interested in determining the asymptotics of CC(d, k) and DCC(d, k) as the degree d tends to infinity.” The lower-limit question here specializes $CC$ to $k=3$. | [Cubic.lean](lean/Cubic.lean) proves `theorem cubic (c : ℝ) (hc : c < 99/1024) : ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, c * (D : ℝ)^3 < (N : ℝ) ∧ ExactThree N D`. |

```lean
def ExactThree (n d : ℕ) : Prop :=
  ∃ (_ : NeZero n) (S : Finset (ZMod n)), 0 ∉ S ∧ (∀ a ∈ S, -a ∈ S) ∧ S.card=d ∧
    (circulantGraph (S : Set (ZMod n))).IsRegularOfDegree d ∧
    (circulantGraph (S : Set (ZMod n))).ediam = 3
```

## Why it matters

Bevan, Erskine and Lewis give an all-degree lower coefficient of $7/125$ in preprint Theorem 8(a). The repo’s [earlier coupled construction](../Undirected-Circulants-Cubic-Coupled-Lifts-0401/README.md) gives $(\sqrt3-1)/8$ and retains its **INFORMAL PROOF** label. The [verified comparison](lean/Cubic.lean) places $99/1024$ strictly above that number, an increase of about 5.65%. Counting unordered triples gives the upper coefficient $1/6$. Priority remains unconfirmed.

**Expert check first.** The two sets use the same parity map. In [WingSet.lean](lean/WingSet.lean) each prescribed projection must have a representative of the correct parity, including exceptional residues. In [Join.lean](lean/Join.lean) one such jump leaves an even residual element, which the other set supplies with two jumps. This avoids needing an odd-order common factor. [Moduli.lean](lean/Moduli.lean) checks that the whole product is cyclic.

## Reproduction

Run `./verify.sh` then `./kernel.sh` here with Git and Elan. The first script accepts an optional absolute path to a clean Mathlib checkout at the pinned revision. The scripts build 38 modules including 12 in this directory. Lean's kernel replays 692 local declarations after external imports, rejecting local axiom declarations and duplicate names. The compiler reports only `propext`, `Classical.choice` and `Quot.sound` for the main theorems. The two checks use the same kernel. See [notes](notes.md) for independent finite tests and limitations.
