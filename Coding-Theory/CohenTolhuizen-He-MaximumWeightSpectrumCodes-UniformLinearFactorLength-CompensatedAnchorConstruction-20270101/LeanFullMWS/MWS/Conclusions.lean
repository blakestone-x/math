import MWS.Sharp
import MWS.Spectrum
namespace MWS
noncomputable section
open Classical Finset
variable {F : Type*} [Field F] [Fintype F] {s : ℕ}
local notation "q" => Fintype.card F
/-- An actual maximum-weight-spectrum linear code, with spectrum size and full dimension. -/
def MaximumSpectrum (c : Mult F s) : Prop :=
  c 0=0 ∧ Module.finrank F (LinearMap.range (encodeLinear c))=s ∧
  (∀ u : Vec F s,u≠0→0<Fintype.card (support c u)) ∧
  (∀ u v : Vec F s,u≠0→v≠0→Fintype.card (support c u)=Fintype.card (support c v)→∃ a : F,a≠0∧v=scale a u) ∧
  (weightSpectrum c).card=(q^s-1)/(q-1)

theorem state_maximum {R : ℕ} (hR : 0<R) (c : Mult F s) (hc : State R c) : MaximumSpectrum c := by
  have hr : ∀ j,0<c (basis j) := fun j=>(Nat.mul_pos hR (pow_pos Fintype.card_pos _)).trans_le (hc.2.2 j)
  refine ⟨hc.1,code_dimension c hr,?_,?_,?_⟩
  · intro u hu; rw [code_weight]; exact positive_weight_of_basis c hr hu
  · intro u v hu hv he; rw [code_weight,code_weight] at he; exact projective_injective c hc.2.1 hu hv he
  · have hh := spectrum_exact c hc.2.1
    have he : q^s-1=(q-1)*(weightSpectrum c).card := by omega
    rw [he,Nat.mul_div_cancel_left _ (by have hq:=q_ge_two (F:=F); omega)]
/-- Exact bound (2) for every finite field and every positive dimension. -/
theorem MWS_all_fields (k : ℕ) (hk : 1≤k) : ∃ c : Mult F k,
    MaximumSpectrum c ∧ Fintype.card (Col c)≤(B (F:=F)*k+1)*q^(k-1)-1 := by
  obtain ⟨r,rfl⟩ : ∃ r,k=r+1 := ⟨k-1,by omega⟩
  obtain ⟨c,hc,hl⟩ := simple_existence (F:=F) r
  refine ⟨c,state_maximum B_pos c hc,?_⟩
  rw [code_length,Nat.add_sub_cancel]
  omega
/-- Exact improved bound (1), including the literal finite-dimensional linear code. -/
theorem MWS_sharp_fields (hq : 4≤q) (k : ℕ) (hk : 1≤k) : ∃ c : Mult F k,
    MaximumSpectrum c ∧ Fintype.card (Col c)≤((q-1)*k+1)*q^(k-1)-1 := by
  obtain ⟨r,rfl⟩ : ∃ r,k=r+1 := ⟨k-1,by omega⟩
  obtain ⟨c,hc,hl⟩ := general_build (F:=F) (q-1) (sharp_step hq) r
  refine ⟨c,state_maximum (by omega) c hc,?_⟩
  rw [code_length,Nat.add_sub_cancel]
  omega
end
end MWS

#print axioms MWS.MaximumSpectrum
#print axioms MWS.state_maximum
#print axioms MWS.MWS_all_fields
#print axioms MWS.MWS_sharp_fields
