import Rates
import Shrink

/-! Necessary expansion by odd jumps at every strict improvement
above the parity fixed point, after optimizing the guaranteed rate. -/
namespace Descent
open Finset Lewis
set_option maxHeartbeats 1100000

def Essential (ε u : ℝ) : Prop :=
  ∃ L : ℕ, ∀ (w : ℕ) [NeZero w] (S : Finset (ZMod (2*w))), L ≤ S.card →
    (∀ a ∈ S, -a ∈ S) → (∀ z, ∃ x ∈ S, ∃ y ∈ S, x+y=z) →
    u*(S.card:ℝ)^2 < 2*(w:ℝ) →
    (ε*(S.card:ℝ))^2 < 16*((missing S).card:ℝ)

theorem improve {ε u : ℝ} (hε : 0 < ε) (hu : Real.sqrt 2-1+ε < u) (u1 : u ≤ 1)
    {w : ℕ} [NeZero w] (S : Finset (ZMod (2*w))) (big : 1000 ≤ ε^2*(S.card:ℝ))
    (sym : ∀ a ∈ S, -a ∈ S) (sum : ∀ z, ∃ x ∈ S, ∃ y ∈ S, x+y=z)
    (good : u*(S.card:ℝ)^2 < 2*(w:ℝ))
    (few : 16*((missing S).card:ℝ) ≤ (ε*(S.card:ℝ))^2) :
    Rate (u+ε/100) := by
  have ps : 1 ≤ S.card := by
    by_contra! g
    rw [show S.card=0 by omega,Nat.cast_zero,mul_zero] at big
    norm_num at big
  have mix : (w:ℝ) ≤ ((evenPart S).card:ℝ)*((S.card:ℝ)-(evenPart S).card) := by
    rw [← counts S,Nat.cast_add,add_sub_cancel_left]
    exact_mod_cast mixed S sum
  obtain ⟨r,hr,hb,lt⟩ := shrink (by exact_mod_cast ps) (by positivity) hε hu u1 good mix big few
  obtain ⟨s,c⟩ := restricted S sym
  exact lift (by linarith [rootBounds.1]) hr (evenPart S) (missing S)
    le_rfl (by exact_mod_cast hb) s c lt

private theorem step {ε u : ℝ} (hε : 0 < ε) (hu : Real.sqrt 2-1+ε < u)
    (good : Rate u) (bad : ¬ Essential ε u) : Rate (u+ε/100) := by
  have u1 := good.le_one (by linarith [rootBounds.1])
  obtain ⟨L,hL⟩ := exists_nat_gt (1000/ε^2)
  unfold Essential at bad
  rw [not_exists] at bad
  have h := bad L
  push Not at h
  obtain ⟨w,hw,S,hS,s,c,k,f⟩ := h
  have big : 1000 ≤ ε^2*(S.card:ℝ) := by
    have z := (div_lt_iff₀ (by positivity : 0<ε^2)).mp
      (hL.trans_le (show (L:ℝ) ≤ S.card by exact_mod_cast hS))
    rw [mul_comm]
    exact z.le
  exact improve hε hu u1 S big s c k f

theorem criterion (ε : ℝ) (hε : 0 < ε) :
    Ordinary (Real.sqrt 2-1+ε) ↔
      ∃ u : ℝ, Real.sqrt 2-1+ε < u ∧ Rate u ∧ Essential ε u := by
  have p : 0 < Real.sqrt 2-1+ε := by linarith [rootBounds.1]
  constructor
  · intro h
    obtain ⟨u,hu,g⟩ := initial p h
    by_contra none
    have next (v : ℝ) (hv : Real.sqrt 2-1+ε < v) (rv : Rate v) : Rate (v+ε/100) :=
      step hε hv rv (fun e => none ⟨v,hv,rv,e⟩)
    have all (n : ℕ) : Rate (u + n*(ε/100)) := by
      induction n with
      | zero => simpa using g
      | succ n ih =>
        rw [Nat.cast_succ,add_mul,one_mul,← add_assoc]
        exact next _ (hu.trans_le (le_add_of_nonneg_right (by positivity))) ih
    obtain ⟨n,hn⟩ := exists_nat_gt (1/(ε/100))
    have v := (div_lt_iff₀ (by positivity : 0 < ε/100)).mp hn
    have one := (all n).le_one (by linarith)
    linarith
  · rintro ⟨u,hu,⟨D₀,h⟩,_⟩
    refine ⟨u,hu,D₀,fun D hD => ?_⟩
    obtain ⟨N,_,a,b⟩ := h D hD
    exact ⟨N,lt_of_le_of_lt (mul_le_mul_of_nonneg_left (by nlinarith [(Nat.cast_nonneg (α:=ℝ) D)])
      (p.trans hu).le) a,b⟩

-- Explicit ordinary graph witness. Every counted residue needs two odd jumps.
theorem witnesses (ε : ℝ) (hε : 0 < ε) (h : Ordinary (Real.sqrt 2-1+ε)) :
    ∃ u : ℝ, Real.sqrt 2-1+ε < u ∧
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ (w : ℕ) (_ : NeZero w) (T : Finset (ZMod (2*w))),
      u*((D:ℝ)+1)^2 < 2*(w:ℝ) ∧ 0 ∉ T ∧ (∀ a ∈ T, -a ∈ T) ∧ T.card = D ∧
      (∀ z, ∃ x ∈ insert 0 T, ∃ y ∈ insert 0 T, x+y=z) ∧ (∃ z, z ∉ insert 0 T) ∧
      (ε*((D:ℝ)+1))^2 < 16*((missing (insert 0 T)).card:ℝ) := by
  obtain ⟨u,hu,⟨L,g⟩,K,hK⟩ := (criterion ε hε).mp h
  refine ⟨u,hu,L+K,fun D hD => ?_⟩
  obtain ⟨N,ev,big,graph⟩ := g D (by omega)
  have pu : 0 < u := by linarith [rootBounds.1]
  have pn : 0 < N := Nat.cast_pos.mp (lt_trans (by positivity) big)
  obtain ⟨w,rfl⟩ := Nat.dvd_of_mod_eq_zero ev
  let : NeZero w := ⟨by omega⟩
  obtain ⟨T,no,sym,sz,rep,miss⟩ := graph
  push_cast at big
  have sc : (insert 0 T).card = D+1 := (card_insert_of_notMem no).trans (by rw [sz])
  have ss (x) (hx : x ∈ insert 0 T) : -x ∈ insert 0 T := by
    rcases mem_insert.mp hx with rfl|g
    · exact mem_insert.mpr (.inl neg_zero)
    exact mem_insert_of_mem (sym _ g)
  have a := hK w (insert 0 T) (by omega) ss rep (by rw [sc,Nat.cast_add,Nat.cast_one];exact big)
  rw [sc,Nat.cast_add,Nat.cast_one] at a
  exact ⟨w,inferInstance,T,big,no,sym,sz,rep,miss,a⟩

#print axioms improve
#print axioms criterion
#print axioms witnesses
end Descent
