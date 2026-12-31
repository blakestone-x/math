import Kakeya.Squares
import Mathlib.Data.List.Nodup
import Mathlib.Data.Finset.Dedup
open scoped BigOperators
namespace Kakeya
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def copies (m : ℕ) (l : List F) : List F :=
  match m with
  | 0 => []
  | m+1 => l++copies m l

omit [Field F] [Fintype F] [DecidableEq F] in
theorem copies_length (m : ℕ) (l : List F) : (copies F m l).length=m*l.length := by
  induction m with
  | zero => simp [copies]
  | succ m ih => simp [copies,ih,Nat.succ_mul,Nat.add_comm]

omit [Field F] [Fintype F] in
theorem copies_count (m : ℕ) (l : List F) (s : F) : (copies F m l).count s=m*l.count s := by
  induction m with
  | zero => simp [copies]
  | succ m ih => simp [copies,ih,Nat.succ_mul,Nat.add_comm]

noncomputable def enum : List F := (Finset.univ : Finset F).toList

omit [Field F] [DecidableEq F] in
theorem enum_length : (enum F).length=Fintype.card F := by
  simp [enum]

omit [Field F] [DecidableEq F] in
theorem enum_nodup : (enum F).Nodup := Finset.nodup_toList _

omit [Field F] in
theorem enum_count (c : F) : (enum F).count c=1 := by
  apply List.count_eq_one_of_mem (enum_nodup F)
  simp [enum]

noncomputable def balancedList (n : ℕ) : List F :=
  copies F (n/Fintype.card F) (enum F)++(enum F).take (n%Fintype.card F)

omit [DecidableEq F] in
theorem balanced_length (n : ℕ) : (balancedList F n).length=n := by
  have hq : 0<Fintype.card F := Fintype.card_pos
  simp only [balancedList,List.length_append,copies_length,enum_length,List.length_take,Nat.min_eq_left (Nat.mod_lt _ hq).le]
  have h := Nat.mod_add_div n (Fintype.card F)
  rw [Nat.mul_comm] at h
  omega

omit [Field F] in
theorem balanced_count (n : ℕ) (s : F) :
    (balancedList F n).count s=(n/Fintype.card F)+(if s∈(enum F).take (n%Fintype.card F) then 1 else 0) := by
  rw [balancedList,List.count_append,copies_count,enum_count,mul_one]
  have hn : ((enum F).take (n%Fintype.card F)).Nodup := (enum_nodup F).sublist (List.take_sublist _ _)
  rw [hn.count]

theorem balanced_power_sum (n : ℕ) :
    ∑ s : F, (2:ℚ)^((balancedList F n).count s) =
      (2:ℚ)^(n/Fintype.card F)*((Fintype.card F:ℚ)+(n%Fintype.card F:ℕ)) := by
  let l := (enum F).take (n%Fintype.card F)
  have hn : l.Nodup := (enum_nodup F).sublist (List.take_sublist _ _)
  have hl : l.length=n%Fintype.card F := by
    dsimp [l]
    rw [List.length_take,enum_length,Nat.min_eq_left (Nat.mod_lt _ Fintype.card_pos).le]
  have hcard : l.toFinset.card=n%Fintype.card F := by rw [List.toFinset_card_of_nodup hn,hl]
  simp_rw [balanced_count F n,pow_add]
  rw [←Finset.mul_sum]
  congr 1
  have he (s : F) : (2:ℚ)^(if s∈l then 1 else 0)=1+(if s∈l then 1 else 0) := by split_ifs <;> norm_num
  change ∑ s : F, (2:ℚ)^(if s∈l then 1 else 0)=_
  simp_rw [he,Finset.sum_add_distrib]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one]
  have hfilter : Finset.univ.filter (fun s : F=> s∈l)=l.toFinset := by ext s; simp
  rw [Finset.sum_ite,hfilter]
  simp [hcard]

theorem even_attainment_list (n : ℕ) (h2 : (2:F)=0) :
    let l := balancedList F n
    (kakeyaSize F l.length (shiftedOffsets F l):ℚ)=
      ((Fintype.card F:ℚ)/2)^n*(2:ℚ)^(n/Fintype.card F)*((Fintype.card F:ℚ)+(n%Fintype.card F:ℕ)) := by
  dsimp only
  rw [shifted_total F _ h2,balanced_length,balanced_power_sum]
  ring

theorem size_transport {m n : ℕ} (h : m=n) (f : Offsets F m) : kakeyaSize F n (h ▸ f)=kakeyaSize F m f := by subst n; rfl

theorem even_exact_attainment (n : ℕ) (h2 : (2:F)=0) :
    ∃ f : Offsets F n, (kakeyaSize F n f:ℚ)=
      ((Fintype.card F:ℚ)^(n+1)/(2:ℚ)^n)*(2:ℚ)^(n/Fintype.card F)*
      (1+(n:ℚ)/(Fintype.card F:ℚ)-(n/Fintype.card F:ℕ)) := by
  have hl := balanced_length F n
  let f : Offsets F n := hl ▸ shiftedOffsets F (balancedList F n)
  refine ⟨f,?_⟩
  have he : kakeyaSize F n f=kakeyaSize F (balancedList F n).length (shiftedOffsets F (balancedList F n)) := by
    exact size_transport F hl _
  rw [he,even_attainment_list F n h2]
  have hq : (0:ℚ)<Fintype.card F := by exact_mod_cast (Fintype.card_pos : 0<Fintype.card F)
  have hmod : (n%Fintype.card F:ℚ)=(n:ℚ)-(n/Fintype.card F:ℕ)*(Fintype.card F:ℚ) := by
    have h := congrArg (fun z : ℕ=>(z:ℚ)) (Nat.mod_add_div n (Fintype.card F))
    change (↑(n%Fintype.card F+Fintype.card F*(n/Fintype.card F)):ℚ)=_ at h
    simp only [Nat.cast_add,Nat.cast_mul] at h
    linarith [h]
  rw [hmod,div_pow]
  field_simp [hq.ne']
  ring
def boundValue (n : ℕ) : ℚ :=
  ((Fintype.card F:ℚ)^(n+1)/(2:ℚ)^n)*(2:ℚ)^(n/Fintype.card F)*
      (1+(n:ℚ)/(Fintype.card F:ℚ)-(n/Fintype.card F:ℕ))

theorem exact_char_two_minimum (n : ℕ) (h2 : (2:F)=0) :
    (∀ f : Offsets F n, boundValue F n≤(kakeyaSize F n f:ℚ)) ∧
    ∃ f : Offsets F n, (kakeyaSize F n f:ℚ)=boundValue F n := by
  exact ⟨fun f=>triangular_integer_jensen F n f,even_exact_attainment F n h2⟩

end Kakeya

#print axioms Kakeya.copies
#print axioms Kakeya.copies_length
#print axioms Kakeya.copies_count
#print axioms Kakeya.enum
#print axioms Kakeya.enum_length
#print axioms Kakeya.enum_nodup
#print axioms Kakeya.enum_count
#print axioms Kakeya.balancedList
#print axioms Kakeya.balanced_length
#print axioms Kakeya.balanced_count
#print axioms Kakeya.balanced_power_sum
#print axioms Kakeya.even_attainment_list
#print axioms Kakeya.size_transport
#print axioms Kakeya.even_exact_attainment
#print axioms Kakeya.boundValue
#print axioms Kakeya.exact_char_two_minimum
