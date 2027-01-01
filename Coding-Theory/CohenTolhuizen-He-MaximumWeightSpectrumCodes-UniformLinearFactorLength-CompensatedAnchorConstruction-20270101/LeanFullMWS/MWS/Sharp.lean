import MWS.LowDigit
import MWS.Induction
namespace MWS
noncomputable section
open Classical Finset
variable {F : Type*} [Field F] [Fintype F] {s : ℕ}
local notation "q" => Fintype.card F

def sharpC (j : Fin s) : ℕ := if j.val=0 then lowC q else (q-1)*q^j.val
def sharpB (j : Fin s) (a : F) : ℕ := if j.val=0 then lowDigit q (digitEquiv a) else 2*q^j.val*(digitEquiv a).val

omit [Field F] in theorem sharpC_reserve (hq : 4≤q) (j : Fin s) : sharpC (F:=F) j≤(q-1)*q^j.val := by
  unfold sharpC
  split_ifs with hj
  · rw [hj,pow_zero,mul_one]; exact lowC_le hq
  · exact le_rfl

theorem sharp_average (hq : 4≤q) (j : Fin s) : ∑ a : F,sharpB j a=q*sharpC (F:=F) j := by
  unfold sharpB sharpC
  by_cases hj : j.val=0
  · simp only [hj,if_true]
    rw [(digitEquiv (F:=F)).sum_comp (lowDigit q),lowDigit_sum hq]
  · simp only [hj,if_false,←Finset.mul_sum,sum_digit]
    have he : 2*B (F:=F)=q*(q-1) := by
      unfold B
      have hh : 2∣q*(q-1) := by
        by_cases h : q%2=0
        · exact dvd_mul_of_dvd_left (Nat.dvd_of_mod_eq_zero h) _
        · have h' : (q-1)%2=0 := by omega
          exact dvd_mul_of_dvd_right (Nat.dvd_of_mod_eq_zero h') _
      exact Nat.mul_div_cancel' hh
    calc
      _ = q^j.val*(2*B (F:=F)) := by ring
      _ = _ := by rw [he]; ring

theorem sharp_zero_reserve (hq : 4≤q) (j : Fin s) : sharpC (F:=F) j≤sharpB (F:=F) j 0 := by
  unfold sharpC sharpB
  by_cases hj : j.val=0
  · simp only [hj,if_true]
    have he : digitEquiv (F:=F) 0=⟨q-1,by omega⟩ := Fin.ext digit_zero
    rw [he]; exact low_average_le_max hq
  · rw [if_neg hj,if_neg hj,digit_zero]
    calc
      _ = q^j.val*(q-1) := by ring
      _ ≤ 2*(q^j.val*(q-1)) := Nat.le_mul_of_pos_left _ (by decide : 0<2)
      _ = _ := by ring

theorem sharp_digit_formula (u : Vec F (s+1)) : (∑ j,sharpB j (-u j))=
    lowDigit q (digitEquiv (-u 0)) + 2*q*((finFunctionFinEquiv (fun j : Fin s=>digitEquiv (-u j.succ)) : Fin (q^s)):ℕ) := by
  rw [Fin.sum_univ_succ,finFunctionFinEquiv_apply,Finset.mul_sum]
  unfold sharpB
  simp only [Fin.val_zero,if_true,Fin.val_succ,Nat.succ_ne_zero,if_false]
  congr 1
  exact Finset.sum_congr rfl (fun j _=>by rw [pow_succ]; ring)

theorem sharpDigitSum_inj (hq : 4≤q) (hs : 0<s) : Function.Injective (fun u : Vec F s=>∑ j,sharpB j (-u j)) := by
  obtain ⟨k,rfl⟩ : ∃ k,s=k+1 := ⟨s-1,by omega⟩
  intro u v he
  change (∑ j,sharpB j (-u j))=(∑ j,sharpB j (-v j)) at he
  rw [sharp_digit_formula u,sharp_digit_formula v] at he
  have hmod := congrArg (fun a : ℕ=>a%(2*q)) he
  simp only [Nat.add_mod,Nat.mul_mod_right,Nat.mod_mod,add_zero] at hmod
  rw [Nat.mod_eq_of_lt (lowDigit_bounds hq _).2.1,Nat.mod_eq_of_lt (lowDigit_bounds hq _).2.1] at hmod
  have hh : u 0=v 0 := neg_injective (digitEquiv.injective ((lowDigit_strict q).injective hmod))
  have htail : (finFunctionFinEquiv (fun j : Fin k=>digitEquiv (-u j.succ)) : Fin (q^k))=
    finFunctionFinEquiv (fun j : Fin k=>digitEquiv (-v j.succ)) := by
    apply Fin.ext
    have he' : 2*q*(finFunctionFinEquiv (fun j : Fin k=>digitEquiv (-u j.succ)) : Fin (q^k)).val=
      2*q*(finFunctionFinEquiv (fun j : Fin k=>digitEquiv (-v j.succ)) : Fin (q^k)).val := by omega
    exact Nat.eq_of_mul_eq_mul_left (by positivity : 0<2*q) he'
  have htail' := finFunctionFinEquiv.injective htail
  funext j
  refine Fin.cases hh (fun i=>?_) j
  exact neg_injective (digitEquiv.injective (congrFun htail' i))

def Lsharp (c : Mult F s) : ℕ := (q-1)*q^s+correction (F:=F) ((q-1)*len (remove c (sharpC (F:=F)))) 0

theorem sharp_residue (hq : 4≤q) (hs : 0<s) (c : Mult F s) (u : Vec F s) :
    wt (extend c (sharpC (F:=F)) sharpB (Lsharp c)) (Fin.snoc u 1)%q≠0 := by
  obtain ⟨k,rfl⟩ : ∃ k,s=k+1 := ⟨s-1,by omega⟩
  intro hzero
  have he := extend_new_weight c (sharpC (F:=F)) sharpB (Lsharp c) (sharp_average hq) u
  rw [sharp_digit_formula] at he
  have hLmod : Lsharp c%q=correction (F:=F) ((q-1)*len (remove c (sharpC (F:=F)))) 0%q := by
    unfold Lsharp
    have hdiv : q∣(q-1)*q^(k+1) := dvd_mul_of_dvd_right (dvd_pow_self q (by omega)) _
    rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hdiv,zero_add,Nat.mod_mod]
  have hh := congrArg (fun a : ℕ=>a%q) he
  have hm := correction_mod (F:=F) ((q-1)*len (remove c (sharpC (F:=F)))) 0 (by omega)
  have hbad := (lowDigit_bounds hq (digitEquiv (-u 0))).2.2
  apply hbad
  simp only [Nat.add_mod,Nat.mul_mod_right,Nat.mod_mod,add_zero] at hh
  simp [hzero,hLmod] at hh
  have hz := hh.trans hm
  have hdiv : q∣2*q*(∑ i : Fin k,(digitEquiv (-u i.succ)).val*q^i.val) :=
    dvd_mul_of_dvd_left (dvd_mul_left q 2) _
  rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hdiv,add_zero,Nat.mod_mod] at hz
  exact hz

theorem sharp_step (hq : 4≤q) (s : ℕ) (hs : 1≤s) (c : Mult F s) (hc : State (q-1) c) :
    ∃ d : Mult F (s+1),State (q-1) d ∧ len d≤q*len c+(q-1)*q^s+q-1 := by
  let d := extend c (sharpC (F:=F)) sharpB (Lsharp c)
  have hr := fun j=>(sharpC_reserve hq j).trans (hc.2.2 j)
  refine ⟨d,extend_state c _ _ _ hc (sharpC_reserve hq) (sharp_average hq) (sharp_zero_reserve hq) (Nat.le_add_right _ _) (sharpDigitSum_inj hq (by omega)) (sharp_residue hq (by omega) c),?_⟩
  dsimp[d]
  rw [extend_length c _ _ _ hr (sharp_average hq)]
  unfold Lsharp
  have hh := correction_lt (F:=F) ((q-1)*len (remove c (sharpC (F:=F)))) 0
  omega

theorem sharp_code_bound (hq : 4≤q) (k : ℕ) : ∃ c : Mult F (k+1),
    c 0=0 ∧ Module.finrank F (LinearMap.range (encodeLinear c))=k+1 ∧
    (∀ u : Vec F (k+1),u≠0→0<Fintype.card (support c u)) ∧
    (∀ u v : Vec F (k+1),u≠0→v≠0→Fintype.card (support c u)=Fintype.card (support c v)→∃ a : F,a≠0∧v=scale a u) ∧
    Fintype.card (Col c)+1≤((q-1)*(k+1)+1)*q^k := by
  obtain ⟨c,hc,hl⟩ := general_build (F:=F) (q-1) (sharp_step hq) k
  have hr : ∀ j,0<c (basis j) := fun j=>(Nat.mul_pos (by omega) (pow_pos Fintype.card_pos _)).trans_le (hc.2.2 j)
  refine ⟨c,hc.1,code_dimension c hr,?_,?_,by rwa [code_length]⟩
  · intro u hu; rw [code_weight]; exact positive_weight_of_basis c hr hu
  · intro u v hu hv he; rw [code_weight,code_weight] at he; exact projective_injective c hc.2.1 hu hv he
/-- Every finite field of order at least four: literal strict k q^k length. -/
theorem sharp_strict_length (hq : 4≤q) (k : ℕ) : ∃ c : Mult F (k+1),
    Module.finrank F (LinearMap.range (encodeLinear c))=k+1 ∧
    (∀ u : Vec F (k+1),u≠0→0<Fintype.card (support c u)) ∧
    (∀ u v : Vec F (k+1),u≠0→v≠0→Fintype.card (support c u)=Fintype.card (support c v)→∃ a : F,a≠0∧v=scale a u) ∧
    Fintype.card (Col c)<(k+1)*q^(k+1) := by
  obtain ⟨c,_,hd,hpos,hmws,hlen⟩ := sharp_code_bound (F:=F) hq k
  refine ⟨c,hd,hpos,hmws,?_⟩
  have hc : (q-1)*(k+1)+1≤q*(k+1) := by
    rw [Nat.sub_mul,one_mul]
    have hh : k+1≤q*(k+1) := Nat.le_mul_of_pos_left _ (by omega)
    omega
  have hlen' := hlen.trans (Nat.mul_le_mul_right (q^k) hc)
  rw [pow_succ]
  have he : q*(k+1)*q^k=(k+1)*(q^k*q) := by ring
  rw [he] at hlen'
  omega
/-- Uniform bound <2k q^k over every finite field. -/
theorem uniform_strict_length (k : ℕ) : ∃ c : Mult F (k+1),
    Module.finrank F (LinearMap.range (encodeLinear c))=k+1 ∧
    (∀ u : Vec F (k+1),u≠0→0<Fintype.card (support c u)) ∧
    (∀ u v : Vec F (k+1),u≠0→v≠0→Fintype.card (support c u)=Fintype.card (support c v)→∃ a : F,a≠0∧v=scale a u) ∧
    Fintype.card (Col c)<2*(k+1)*q^(k+1) := by
  by_cases hq : 4≤q
  · obtain ⟨c,hd,hpos,hmws,hlen⟩ := sharp_strict_length (F:=F) hq k
    refine ⟨c,hd,hpos,hmws,hlen.trans_le ?_⟩
    rw [mul_assoc]
    exact Nat.le_mul_of_pos_left _ (by decide : 0<2)
  · obtain ⟨c,_,hd,hpos,hmws,hlen⟩ := simple_code_bound (F:=F) k
    refine ⟨c,hd,hpos,hmws,?_⟩
    have hq2 := q_ge_two (F:=F)
    have hB : B (F:=F)≤2*q-1 := by
      rcases (show q=2∨q=3 by omega) with h|h <;> simp [B,h]
    have hc : B (F:=F)*(k+1)+1≤2*q*(k+1) := by
      have hh := Nat.mul_le_mul_right (k+1) hB
      rw [Nat.sub_mul,one_mul] at hh
      have hh' : k+1≤2*q*(k+1) := Nat.le_mul_of_pos_left _ (by positivity)
      omega
    have hlen' := hlen.trans (Nat.mul_le_mul_right (q^k) hc)
    rw [pow_succ]
    have he : 2*q*(k+1)*q^k=2*(k+1)*(q^k*q) := by ring
    rw [he] at hlen'
    omega
end
end MWS

#print axioms MWS.sharpC
#print axioms MWS.sharpB
#print axioms MWS.sharpC_reserve
#print axioms MWS.sharp_average
#print axioms MWS.sharp_zero_reserve
#print axioms MWS.sharp_digit_formula
#print axioms MWS.sharpDigitSum_inj
#print axioms MWS.Lsharp
#print axioms MWS.sharp_residue
#print axioms MWS.sharp_step
#print axioms MWS.sharp_code_bound
#print axioms MWS.sharp_strict_length
#print axioms MWS.uniform_strict_length
