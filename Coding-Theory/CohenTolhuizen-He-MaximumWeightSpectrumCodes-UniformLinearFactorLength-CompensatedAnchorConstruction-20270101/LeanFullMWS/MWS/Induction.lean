import MWS.Digits
import MWS.Code
namespace MWS
noncomputable section
open Classical Finset
variable {F : Type*} [Field F] [Fintype F]
local notation "q" => Fintype.card F

def State (R : ℕ) (c : Mult F s) : Prop := c 0=0 ∧ Good c ∧ ∀ j,R*q^j.val≤c (basis j)

theorem base_state (R : ℕ) : State R (anchorPart (F:=F) (s:=0) R) := by
  refine ⟨?_,?_,?_⟩
  · change (if (0:Vec F (0+1))=basis (Fin.last 0) then R else 0)=0
    rw [if_neg (Ne.symm (basis_ne_zero (Fin.last 0)))]
  · intro u v hu hv _
    have hu' : u (Fin.last 0)=1 := by simpa [norm] using hu
    have hv' : v (Fin.last 0)=1 := by simpa [norm] using hv
    funext i
    have hi : i=Fin.last 0 := by apply Fin.ext; have hh:=i.isLt; simp at hh ⊢
    rw [hi,hu',hv']
  · intro j
    have hj : j=Fin.last 0 := by apply Fin.ext; have hh:=j.isLt; simp at hh ⊢
    rw [hj]
    simp [anchorPart]

theorem extend_state {s R : ℕ} (c : Mult F s) (C : Fin s→ℕ) (b : Fin s→F→ℕ) (L : ℕ)
    (hc : State R c) (hC : ∀ j,C j≤R*q^j.val) (hb : ∀ j,∑ a,b j a=q*C j)
    (hb0 : ∀ j,C j≤b j 0) (hL : R*q^s≤L)
    (hinj : Function.Injective (fun u : Vec F s=>∑ j,b j (-u j)))
    (hres : ∀ u : Vec F s,wt (extend c C b L) (Fin.snoc u 1)%q≠0) : State R (extend c C b L) := by
  have hr : ∀ j,C j≤c (basis j) := fun j=>(hC j).trans (hc.2.2 j)
  refine ⟨extend_zero c C b L hc.1,extend_good c C b L hr hb hc.2.1 hinj hres,?_⟩
  intro i
  refine Fin.lastCases ?_ (fun j=>?_) i
  · exact hL.trans (extend_basis_new c C b L)
  · exact (hc.2.2 j).trans (extend_basis_old c C b L j (hr j) (hb0 j))

theorem general_build (R : ℕ)
    (step : ∀ s≥1,∀ c : Mult F s,State R c→∃ d : Mult F (s+1),State R d∧len d≤q*len c+R*q^s+q-1)
    (k : ℕ) : ∃ c : Mult F (k+1),State R c∧len c+1≤(R*(k+1)+1)*q^k := by
  have hq : 0<q := Fintype.card_pos
  induction k with
  | zero=>exact ⟨anchorPart R,base_state R,by rw [len_anchor]; simp⟩
  | succ k ih=>
    obtain ⟨c,hc,hl⟩ := ih
    obtain ⟨d,hd,hdlen⟩ := step (k+1) (Nat.succ_le_succ (Nat.zero_le k)) c hc
    refine ⟨d,hd,?_⟩
    have hh : len d+1≤q*(len c+1)+R*q^(k+1) := by
      rw [Nat.mul_add,mul_one]
      omega
    calc
      _ ≤ q*(len c+1)+R*q^(k+1) := hh
      _ ≤ q*((R*(k+1)+1)*q^k)+R*q^(k+1) := Nat.add_le_add_right (Nat.mul_le_mul_left _ hl) _
      _ = _ := by rw [pow_succ]; ring

theorem simple_step (s : ℕ) (hs : 1≤s) (c : Mult F s) (hc : State (B (F:=F)) c) :
    ∃ d : Mult F (s+1),State (B (F:=F)) d∧len d≤q*len c+B (F:=F)*q^s+q-1 := by
  let d := extend c (simpleC (F:=F)) simpleB (Lsimple c)
  have hr : ∀ j,simpleC (F:=F) j≤c (basis j) := hc.2.2
  refine ⟨d,extend_state c _ _ _ hc (fun _=>le_rfl) simple_average simple_zero_reserve (Lsimple_lower c) simpleDigitSum_inj (fun u=>by rw [simple_residue c (by omega) u]; decide),?_⟩
  dsimp [d]
  rw [extend_length c _ _ _ hr simple_average]
  have hh:=Lsimple_upper c
  have hq : 0<q := Fintype.card_pos
  omega

theorem simple_existence (k : ℕ) : ∃ c : Mult F (k+1),State (B (F:=F)) c∧len c+1≤(B (F:=F)*(k+1)+1)*q^k :=
  general_build (B (F:=F)) simple_step k
/-- The actual finite-dimensional linear code bound of equation (2), not only a recurrence. -/
theorem simple_code_bound (k : ℕ) : ∃ c : Mult F (k+1),
    c 0=0 ∧ Module.finrank F (LinearMap.range (encodeLinear c))=k+1 ∧
    (∀ u : Vec F (k+1),u≠0→0<Fintype.card (support c u)) ∧
    (∀ u v : Vec F (k+1),u≠0→v≠0→Fintype.card (support c u)=Fintype.card (support c v)→∃ a : F,a≠0∧v=scale a u) ∧
    Fintype.card (Col c)+1≤(B (F:=F)*(k+1)+1)*q^k := by
  obtain ⟨c,hc,hl⟩ := simple_existence (F:=F) k
  have hr : ∀ j,0<c (basis j) := fun j=>(Nat.mul_pos B_pos (pow_pos Fintype.card_pos _)).trans_le (hc.2.2 j)
  refine ⟨c,hc.1,code_dimension c hr,?_,?_,by rwa [code_length]⟩
  · intro u hu; rw [code_weight]; exact positive_weight_of_basis c hr hu
  · intro u v hu hv he; rw [code_weight,code_weight] at he; exact projective_injective c hc.2.1 hu hv he
end
end MWS

#print axioms MWS.State
#print axioms MWS.base_state
#print axioms MWS.extend_state
#print axioms MWS.general_build
#print axioms MWS.simple_step
#print axioms MWS.simple_existence
#print axioms MWS.simple_code_bound
