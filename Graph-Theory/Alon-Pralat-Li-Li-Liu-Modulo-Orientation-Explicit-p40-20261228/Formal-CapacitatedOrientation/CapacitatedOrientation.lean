import SpectralOrientation
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

open Finset
namespace CapacitatedOrientation
variable {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E]

def endpoints (u v : E → V) (S : Finset E) := S.image u ∪ S.image v
def internal (u v : E → V) (X : Finset V) := univ.filter (fun e => u e∈X ∧ v e∈X)
def slots (b : V → ℕ) (X : Finset V) : Finset (Σ x : V, Fin (b x)) := X.sigma (fun x => univ)
def outdegree (tail : E → V) (x : V) : ℕ := (univ.filter (fun e => tail e=x)).card

theorem slots_card (b : V → ℕ) (X : Finset V) : (slots b X).card=∑ x ∈ X,b x := by
  simp [slots,Finset.card_sigma]

theorem mem_slots (b : V → ℕ) (X : Finset V) (s : Σ x : V,Fin (b x)) :
    s∈slots b X ↔ s.1∈X := by simp [slots]

theorem subset_internal (u v : E → V) (S : Finset E) :
    S ⊆ internal u v (endpoints u v S) := by
  intro e he
  simp only [internal,mem_filter,mem_univ,true_and,endpoints,mem_union]
  exact ⟨Or.inl (mem_image_of_mem u he),Or.inr (mem_image_of_mem v he)⟩

theorem hall_slots_eq (u v : E → V) (b : V → ℕ) (S : Finset E) :
    (univ.filter (fun s : Σ x : V, Fin (b x) => ∃ e∈S,s.1=u e ∨ s.1=v e)) =
       slots b (endpoints u v S) := by
  ext s
  simp only [mem_filter,mem_univ,true_and,mem_slots,endpoints,mem_union,mem_image]
  constructor
  · rintro ⟨e,he,h|h⟩
    · exact Or.inl ⟨e,he,h.symm⟩
    · exact Or.inr ⟨e,he,h.symm⟩
  · rintro (⟨e,he,h⟩|⟨e,he,h⟩)
    · exact ⟨e,he,Or.inl h.symm⟩
    · exact ⟨e,he,Or.inr h.symm⟩

theorem tail_exists (u v : E → V) (b : V → ℕ)
    (htotal : ∑ x, b x=Fintype.card E)
    (hcap : ∀ X : Finset V, (internal u v X).card ≤ ∑ x∈X,b x) :
    ∃ tail : E → V, (∀ e, tail e=u e ∨ tail e=v e) ∧ ∀ x, outdegree tail x=b x := by
  classical
  let r : E → (Σ x : V, Fin (b x)) → Prop := fun e s => s.1=u e ∨ s.1=v e
  have hH : ∀ S : Finset E, S.card≤(univ.filter (fun s => ∃ e∈S,r e s)).card := by
    intro S
    change S.card ≤ (univ.filter (fun s : Σ x : V,Fin (b x) => ∃ e∈S,s.1=u e ∨ s.1=v e)).card
    rw [hall_slots_eq,slots_card]
    exact (card_le_card (subset_internal u v S)).trans (hcap _)
  obtain ⟨f,hfinj,hfr⟩ := (Fintype.all_card_le_filter_rel_iff_exists_injective r).1 hH
  have hc : Fintype.card E=Fintype.card (Σ x : V,Fin (b x)) := by
    rw [Fintype.card_sigma]
    simp [htotal]
  have hbij := (Fintype.bijective_iff_injective_and_card f).2 ⟨hfinj,hc⟩
  let tail := fun e => (f e).1
  refine ⟨tail,hfr,?_⟩
  intro x
  let emb : E ↪ (Σ x : V, Fin (b x)) := ⟨f,hfinj⟩
  have hm : (univ.filter (fun e => tail e=x)).map emb =
      slots b {x} := by
    ext s
    simp only [mem_map,mem_filter,mem_univ,true_and,mem_slots,mem_singleton,
      emb,Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨e,he,rfl⟩
      exact he
    · intro hs
      obtain ⟨e,rfl⟩ := hbij.2 s
      exact ⟨e,hs,rfl⟩
  have hcard := congrArg Finset.card hm
  rw [card_map,slots_card,sum_singleton] at hcard
  exact hcard
open SpectralOrientation Matrix
noncomputable section

def delta (x y : V) : ℝ := if x=y then 1 else 0

def adjM (u v : E → V) : Matrix V V ℝ := fun i j =>
  ∑ e, (delta (u e) i * delta (v e) j + delta (v e) i * delta (u e) j)

def degree (u v : E → V) (x : V) : ℕ :=
  ((univ.filter (fun e => u e=x)).card)+((univ.filter (fun e => v e=x)).card)

theorem adjM_symm (u v : E → V) (i j : V) : adjM u v i j = adjM u v j i := by
  unfold adjM
  apply sum_congr rfl
  intro e _
  ring

theorem sum_delta_mul (x : V) (y : V → ℝ) : ∑ i, delta x i * y i = y x := by
  simp [delta,ite_mul]

theorem sum_mul_delta (x : V) (y : V → ℝ) : ∑ i, y i * delta x i = y x := by
  simpa [mul_comm] using sum_delta_mul x y

theorem adjM_mulVec (u v : E → V) (y : V → ℝ) (i : V) :
    (adjM u v *ᵥ y) i = ∑ e, (delta (u e) i*y (v e)+delta (v e) i*y (u e)) := by
  simp only [mulVec,dotProduct,adjM,sum_mul,add_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro e _
  rw [sum_add_distrib]
  simp_rw [mul_assoc,← mul_sum]
  rw [sum_delta_mul,sum_delta_mul]

theorem adjM_bilin (u v : E → V) (x y : V → ℝ) :
    bilin (adjM u v) x y = ∑ e, (x (u e)*y (v e)+x (v e)*y (u e)) := by
  simp only [bilin,dotProduct,adjM_mulVec,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro e _
  simp only [mul_add,sum_add_distrib]
  simp_rw [← mul_assoc,← sum_mul]
  rw [sum_mul_delta,sum_mul_delta]

theorem row_sum_degree (u v : E → V) (i : V) :
    (∑ j, adjM u v i j) = degree u v i := by
  have h := adjM_mulVec u v (ones : V → ℝ) i
  simp only [mulVec,dotProduct,ones,mul_one] at h
  rw [h,degree,Nat.cast_add,sum_add_distrib]
  simp [delta]

theorem internal_quad (u v : E → V) (X : Finset V) :
    bilin (adjM u v) (ind X) (ind X) = 2*((internal u v X).card:ℝ) := by
  rw [adjM_bilin]
  unfold internal
  have hc : ((univ.filter (fun e => u e∈X ∧ v e∈X)).card:ℝ) = ∑ e, if u e∈X ∧ v e∈X then (1:ℝ) else 0 := by simp
  rw [hc,mul_sum]
  apply sum_congr rfl
  intro e _
  by_cases hu : u e∈X <;> by_cases hv : v e∈X <;> norm_num [ind,hu,hv]

theorem internal_cut_identity (u v : E → V) (d : ℝ) (hd : ∀ x, (degree u v x:ℝ)=d)
    (X : Finset V) :
    2*((internal u v X).card:ℝ) = d*(X.card:ℝ)-cut (adjM u v) X := by
  have hrow : ∀ x, ∑ y,adjM u v x y=d := fun x => (row_sum_degree u v x).trans (hd x)
  have hs := adjM_symm u v
  rw [← internal_quad u v X,cut_eq_qcut _ d hrow hs,qcut,sig_relation,
    bilin_sub_left,bilin_sub_right,bilin_sub_right,bilin_smul_left,bilin_smul_left,
    bilin_smul_right,bilin_smul_right,bilin_ones _ d hrow (ind X),
    bilin_symm _ hs ones (ind X),bilin_ones _ d hrow (ind X),bilin_ones _ d hrow ones,total_ind,total_ones]
  ring

theorem total_degree_identity (u v : E → V) (d : ℝ) (hd : ∀ x, (degree u v x:ℝ)=d) :
    2*(Fintype.card E:ℝ) = d*n (V:=V) := by
  have hrow : ∀ x, ∑ y,adjM u v x y=d := fun x => (row_sum_degree u v x).trans (hd x)
  have h1 := bilin_ones (adjM u v) d hrow (ones : V → ℝ)
  rw [adjM_bilin,total_ones] at h1
  simpa [ones,two_mul] using h1

def demand (p : ℕ) (L : Finset V) (x : V) : ℕ := if x∈L then 3*p+1 else p

theorem demand_formula (p : ℕ) (L : Finset V) (x : V) :
    2*(demand p L x:ℝ) = (4*(p:ℝ)+1)+(2*(p:ℝ)+1)*sig L x := by
  by_cases h : x∈L <;> simp [demand,sig,h] <;> ring

theorem demand_sum (p : ℕ) (L X : Finset V) :
    2*((∑ x∈X,demand p L x : ℕ):ℝ) =
      (4*(p:ℝ)+1)*(X.card:ℝ)+(2*(p:ℝ)+1)*discrepancy L X := by
  push_cast
  rw [mul_sum]
  simp_rw [demand_formula]
  rw [sum_add_distrib,← mul_sum]
  simp [discrepancy,nsmul_eq_mul,mul_comm]
  ring

theorem actual_modulo_orientation (u v : E → V) (p : ℕ) (lam : ℝ)
    (hd : ∀ x, degree u v x=4*p+1)
    (hn : 0<n (V:=V)) (hlam : 0≤lam) (hgap : 3*lam<4*(p:ℝ)+1)
    (sp : Spectral (adjM u v) lam) (L : Finset V) (hbal : total (sig L)=0)
    (hdeep : n (V:=V)*(4*(p:ℝ)+1)/4+(1/4+lam^2/(2*(4*(p:ℝ)+1-3*lam)))*n (V:=V) ≤ cut (adjM u v) L) :
    ∃ tail : E → V, (∀ e, tail e=u e ∨ tail e=v e) ∧
      ∀ x, outdegree tail x=demand p L x := by
  let d := 4*(p:ℝ)+1
  have hdr : ∀ x, (degree u v x:ℝ)=d := by intro x; rw [hd x]; push_cast; rfl
  have hrow : ∀ x, ∑ y,adjM u v x y=d := fun x => (row_sum_degree u v x).trans (hdr x)
  have hc := spectral_cut_criterion (adjM u v) d lam hrow (adjM_symm u v) hn hlam hgap sp L hbal hdeep
  have ht : ∑ x, demand p L x=Fintype.card E := by
    have h := demand_sum p L (univ : Finset V)
    have hdis : discrepancy L (univ : Finset V)=0 := hbal
    rw [hdis,mul_zero,add_zero,card_univ] at h
    have hE := total_degree_identity u v d hdr
    unfold n at hE
    have he : ((∑ x,demand p L x : ℕ):ℝ)=(Fintype.card E:ℝ) := by dsimp [d] at hE; linarith
    exact_mod_cast he
  apply tail_exists u v (demand p L) ht
  intro X
  have h1 := internal_cut_identity u v d hdr X
  have h2 := demand_sum p L X
  have h3 := hc X
  have h4 : -(2*(p:ℝ)+1)*discrepancy L X ≤ cut (adjM u v) X := by
    calc
      _ = (2*(p:ℝ)+1)*(-discrepancy L X) := by ring
      _ ≤ (2*(p:ℝ)+1)*|discrepancy L X| := mul_le_mul_of_nonneg_left (neg_le_abs _) (by positivity)
      _ = (d+1)/2*|discrepancy L X| := by dsimp [d]; ring
      _ ≤ _ := h3
  have hcap : ((internal u v X).card:ℝ)≤((∑ x∈X,demand p L x : ℕ):ℝ) := by
    dsimp [d] at h1
    linarith
  exact_mod_cast hcap

def head (u v tail : E → V) (e : E) : V := if tail e=u e then v e else u e

theorem edge_orientation (u v tail : E → V) (ht : ∀ e, tail e=u e ∨ tail e=v e) :
    ∀ e, (tail e=u e ∧ head u v tail e=v e) ∨ (tail e=v e ∧ head u v tail e=u e) := by
  intro e
  by_cases h : tail e=u e
  · exact Or.inl ⟨h,by simp [head,h]⟩
  · exact Or.inr ⟨(ht e).resolve_left h,by simp [head,h]⟩

theorem outdegree_sum (f : E → V) (x : V) :
    outdegree f x = ∑ e, if f e=x then (1:ℕ) else 0 := by
  simp [outdegree]

theorem degree_split (u v tail : E → V) (ht : ∀ e, tail e=u e ∨ tail e=v e) (x : V) :
    outdegree tail x+outdegree (head u v tail) x=degree u v x := by
  rw [outdegree_sum,outdegree_sum]
  change (∑ e, if tail e=x then (1:ℕ) else 0)+(∑ e, if head u v tail e=x then (1:ℕ) else 0) =
    outdegree u x+outdegree v x
  rw [outdegree_sum,outdegree_sum,← sum_add_distrib,← sum_add_distrib]
  apply sum_congr rfl
  intro e _
  rcases edge_orientation u v tail ht e with h|h
  · rw [h.1,h.2]
  · rw [h.1,h.2]
    omega

theorem demand_modulo_pair (p : ℕ) : Nat.ModEq (2*p+1) p (3*p+1) := by
  unfold Nat.ModEq
  have h : 3*p+1=p+(2*p+1) := by omega
  rw [h,Nat.add_mod_right]

theorem actual_modulo_orientation_balanced (u v : E → V) (p : ℕ) (lam : ℝ)
    (hd : ∀ x, degree u v x=4*p+1)
    (hn : 0<n (V:=V)) (hlam : 0≤lam) (hgap : 3*lam<4*(p:ℝ)+1)
    (sp : Spectral (adjM u v) lam) (L : Finset V) (hbal : total (sig L)=0)
    (hdeep : n (V:=V)*(4*(p:ℝ)+1)/4+(1/4+lam^2/(2*(4*(p:ℝ)+1-3*lam)))*n (V:=V) ≤ cut (adjM u v) L) :
    ∃ tail head : E → V, (∀ e,(tail e=u e ∧ head e=v e) ∨ (tail e=v e ∧ head e=u e)) ∧
      ∀ x, outdegree tail x=demand p L x ∧ Nat.ModEq (2*p+1) (outdegree tail x) (outdegree head x) := by
  obtain ⟨tail,ht,hdem⟩ := actual_modulo_orientation u v p lam hd hn hlam hgap sp L hbal hdeep
  refine ⟨tail,head u v tail,edge_orientation u v tail ht,?_⟩
  intro x
  refine ⟨hdem x,?_⟩
  have hs := degree_split u v tail ht x
  rw [hd x,hdem x] at hs
  rw [hdem x]
  by_cases h : x∈L
  · have hout : demand p L x=3*p+1 := by simp [demand,h]
    rw [hout] at hs ⊢
    have hin : outdegree (head u v tail) x=p := by omega
    rw [hin]
    exact (demand_modulo_pair p).symm
  · have hout : demand p L x=p := by simp [demand,h]
    rw [hout] at hs ⊢
    have hin : outdegree (head u v tail) x=3*p+1 := by omega
    rw [hin]
    exact demand_modulo_pair p

theorem spectral_from_centered_norm (M : Matrix V V ℝ) (lam : ℝ) (hlam : 0≤lam)
    (h : ∀ y : V → ℝ, total y=0 → normSq (M *ᵥ y) ≤ lam^2*normSq y) :
    Spectral M lam := by
  intro x y _ hy
  have hcs : (bilin M x y)^2 ≤ normSq x * normSq (M *ᵥ y) :=
    sum_mul_sq_le_sq_mul_sq univ x (M *ᵥ y)
  have hu := h y hy
  have hsq : (bilin M x y)^2 ≤ (lam*Real.sqrt (normSq x*normSq y))^2 := by
    calc
      _ ≤ normSq x * normSq (M *ᵥ y) := hcs
      _ ≤ normSq x * (lam^2*normSq y) := mul_le_mul_of_nonneg_left hu (normSq_nonneg _)
      _ = _ := by
        rw [mul_pow,Real.sq_sqrt (mul_nonneg (normSq_nonneg _) (normSq_nonneg _))]
        ring
  exact abs_le_of_sq_le_sq hsq (mul_nonneg hlam (Real.sqrt_nonneg _))

theorem actual_modulo_orientation_from_norm (u v : E → V) (p : ℕ) (lam : ℝ)
    (hd : ∀ x, degree u v x=4*p+1)
    (hn : 0<n (V:=V)) (hlam : 0≤lam) (hgap : 3*lam<4*(p:ℝ)+1)
    (sp : ∀ y : V → ℝ, total y=0 → normSq (adjM u v *ᵥ y) ≤ lam^2*normSq y)
    (L : Finset V) (hbal : total (sig L)=0)
    (hdeep : n (V:=V)*(4*(p:ℝ)+1)/4+(1/4+lam^2/(2*(4*(p:ℝ)+1-3*lam)))*n (V:=V) ≤ cut (adjM u v) L) :
    ∃ tail head : E → V, (∀ e,(tail e=u e ∧ head e=v e) ∨ (tail e=v e ∧ head e=u e)) ∧
      ∀ x, outdegree tail x=demand p L x ∧ Nat.ModEq (2*p+1) (outdegree tail x) (outdegree head x) :=
  actual_modulo_orientation_balanced u v p lam hd hn hlam hgap
    (spectral_from_centered_norm (adjM u v) lam hlam sp) L hbal hdeep

end
end CapacitatedOrientation

#print axioms CapacitatedOrientation.endpoints
#print axioms CapacitatedOrientation.internal
#print axioms CapacitatedOrientation.slots
#print axioms CapacitatedOrientation.outdegree
#print axioms CapacitatedOrientation.slots_card
#print axioms CapacitatedOrientation.mem_slots
#print axioms CapacitatedOrientation.subset_internal
#print axioms CapacitatedOrientation.hall_slots_eq
#print axioms CapacitatedOrientation.tail_exists
#print axioms CapacitatedOrientation.delta
#print axioms CapacitatedOrientation.adjM
#print axioms CapacitatedOrientation.degree
#print axioms CapacitatedOrientation.adjM_symm
#print axioms CapacitatedOrientation.sum_delta_mul
#print axioms CapacitatedOrientation.sum_mul_delta
#print axioms CapacitatedOrientation.adjM_mulVec
#print axioms CapacitatedOrientation.adjM_bilin
#print axioms CapacitatedOrientation.row_sum_degree
#print axioms CapacitatedOrientation.internal_quad
#print axioms CapacitatedOrientation.internal_cut_identity
#print axioms CapacitatedOrientation.total_degree_identity
#print axioms CapacitatedOrientation.demand
#print axioms CapacitatedOrientation.demand_formula
#print axioms CapacitatedOrientation.demand_sum
#print axioms CapacitatedOrientation.actual_modulo_orientation
#print axioms CapacitatedOrientation.head
#print axioms CapacitatedOrientation.edge_orientation
#print axioms CapacitatedOrientation.outdegree_sum
#print axioms CapacitatedOrientation.degree_split
#print axioms CapacitatedOrientation.demand_modulo_pair
#print axioms CapacitatedOrientation.actual_modulo_orientation_balanced
#print axioms CapacitatedOrientation.spectral_from_centered_norm
#print axioms CapacitatedOrientation.actual_modulo_orientation_from_norm
