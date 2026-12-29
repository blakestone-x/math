import Growth
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace PendantBootstrap
open Finset
open scoped BigOperators
variable {W V : Type*}

def Stage (F : SimpleGraph W) (G : SimpleGraph V) (A : V → V → Prop) : ℕ → V → V → Prop
  | 0 => fun a b => A a b ∨ A b a
  | n+1 => fun a b =>
    Stage F G A n a b ∨
      ∃ f : W → V, Function.Injective f ∧
        (∀ i j, F.Adj i j → G.Adj (f i) (f j)) ∧
        ∃ i j, F.Adj i j ∧
          (∀ c d, F.Adj c d → ¬((c=i ∧ d=j) ∨ (c=j ∧ d=i)) → Stage F G A n (f c) (f d)) ∧
          ((a=f i ∧ b=f j) ∨ (a=f j ∧ b=f i))

theorem stage_symmetric (F : SimpleGraph W) (G : SimpleGraph V) (A : V → V → Prop) (n : ℕ) :
    Symmetric (Stage F G A n) := by
  induction n with
  | zero => intro a b h; exact h.symm
  | succ n ih =>
    intro a b h
    rcases h with h|⟨f,hi,ha,i,j,hij,ho,he⟩
    · exact Or.inl (ih h)
    · refine Or.inr ⟨f,hi,ha,i,j,hij,ho,?_⟩
      rcases he with ⟨h1,h2⟩|⟨h1,h2⟩
      · exact Or.inr ⟨h2,h1⟩
      · exact Or.inl ⟨h2,h1⟩

theorem stage_step {F : SimpleGraph W} {G : SimpleGraph V} {A : V → V → Prop}
    {n : ℕ} {a b : V} (h : Stage F G A n a b) : Stage F G A (n+1) a b := Or.inl h

theorem stage_mono {F : SimpleGraph W} {G : SimpleGraph V} {A : V → V → Prop}
    {n m : ℕ} (hn : n≤m) {a b : V} (h : Stage F G A n a b) : Stage F G A m a b := by
  induction hn with
  | refl => exact h
  | step _ ih => exact stage_step ih

theorem stage_in_closure {F : SimpleGraph W} {G : SimpleGraph V} {A : V → V → Prop}
    (n : ℕ) : ∀ a b, Stage F G A n a b → BootstrapClosure F G A a b := by
  induction n with
  | zero =>
    intro a b h
    rcases h with h|h
    · exact bootstrap_contains a b h
    · exact bootstrap_symmetric (bootstrap_contains b a h)
  | succ n ih =>
    intro a b h
    rcases h with h|⟨f,hi,ha,i,j,hij,ho,he⟩
    · exact ih a b h
    · have hh := bootstrap_closed f hi ha i j hij (fun c d hcn hn => ih _ _ (ho c d hcn hn))
      rcases he with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
      · exact hh
      · exact bootstrap_symmetric hh

theorem stages_union_closed [Fintype W] {F : SimpleGraph W} {G : SimpleGraph V}
    {A : V → V → Prop} : Closed F G (fun a b => ∃ n, Stage F G A n a b) := by
  classical
  intro f hi ha i j hij ho
  have hw : ∀ p : W×W, ∃ n : ℕ, F.Adj p.1 p.2 →
      ¬((p.1=i ∧ p.2=j) ∨ (p.1=j ∧ p.2=i)) → Stage F G A n (f p.1) (f p.2) := by
    rintro ⟨c,d⟩
    by_cases h : F.Adj c d ∧ ¬((c=i ∧ d=j) ∨ (c=j ∧ d=i))
    · obtain ⟨n,hn⟩ := ho c d h.1 h.2
      exact ⟨n,fun _ _ => hn⟩
    · exact ⟨0,fun h1 h2 => (h ⟨h1,h2⟩).elim⟩
  choose w hw using hw
  let N := ∑ p : W×W, w p
  refine ⟨N+1,Or.inr ⟨f,hi,ha,i,j,hij,?_,Or.inl ⟨rfl,rfl⟩⟩⟩
  intro c d h1 h2
  have hle : w (c,d)≤N := single_le_sum (fun p _ => Nat.zero_le (w p)) (mem_univ _)
  exact stage_mono hle (hw (c,d) h1 h2)

theorem bootstrap_iff_finite_stage [Fintype W] {F : SimpleGraph W} {G : SimpleGraph V}
    {A : V → V → Prop} (a b : V) :
    BootstrapClosure F G A a b ↔ ∃ n, Stage F G A n a b := by
  constructor
  · intro h
    exact h _ (fun a b ⟨n,hn⟩ => ⟨n,stage_symmetric F G A n hn⟩)
      stages_union_closed (fun a b h => ⟨0,Or.inl h⟩)
  · rintro ⟨n,hn⟩
    exact stage_in_closure n a b hn

theorem pendant_bootstrap_finite_rounds [Fintype W] [Fintype V] [Fintype U]
    {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U}
    {u x z : W} {A : (V×U) → (V×U) → Prop} {h₀ : U}
    (hm : Motif F u x z) (hK : TransitiveGraph K) (hH : H.Connected)
    (hf : ∃ f : W → V, PartialEmbed F K (fun w => w=z) f)
    (hfull : LayerFull K A h₀) :
    ∃ n, ∀ a b, (Product K H).Adj a b → Stage F (Product K H) A n a b := by
  classical
  have hw : ∀ p : (V×U)×(V×U), ∃ n : ℕ, (Product K H).Adj p.1 p.2 →
      Stage F (Product K H) A n p.1 p.2 := by
    intro p
    by_cases hp : (Product K H).Adj p.1 p.2
    · obtain ⟨n,hn⟩ := (bootstrap_iff_finite_stage _ _).mp
        (pendant_bootstrap_percolates hm hK hH hf hfull _ _ hp)
      exact ⟨n,fun _ => hn⟩
    · exact ⟨0,fun h => (hp h).elim⟩
  choose w hw using hw
  let N := ∑ p : (V×U)×(V×U), w p
  refine ⟨N,?_⟩
  intro a b hab
  have hle : w (a,b) ≤ N := single_le_sum (fun p _ => Nat.zero_le (w p)) (mem_univ _)
  exact stage_mono hle (hw (a,b) hab)

end PendantBootstrap

#print axioms PendantBootstrap.stage_symmetric
#print axioms PendantBootstrap.stage_step
#print axioms PendantBootstrap.stage_mono
#print axioms PendantBootstrap.stage_in_closure
#print axioms PendantBootstrap.stages_union_closed
#print axioms PendantBootstrap.bootstrap_iff_finite_stage
#print axioms PendantBootstrap.pendant_bootstrap_finite_rounds
