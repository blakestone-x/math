import FlexPartition
import Mathlib.Tactic

namespace DistinctFlex
noncomputable section
open scoped BigOperators
open Finset FlexPartition
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

abbrev PI (n : ℕ) := Fin 4 ⊕ (Fin n × Bool)

def B (a : Fin n→ℤ) : ℤ := 32*∑ i,a i

def H (a : Fin n→ℤ) : ℤ := B a+20

def W (a : Fin n→ℤ) (i : Fin n) : ℤ := (2*H a+1)*3^i.val

def small (i : Fin 4) : ℤ := 2*i.val+1

def hardWeight (a : Fin n→ℤ) : PI n→ℤ
  | .inl i => small i
  | .inr (i,b) => W a i+(if b then 32*a i else 0)

theorem B_nonneg (a : Fin n→ℤ) (ha : ∀ i,0<a i) : 0≤B a :=
  mul_nonneg (by norm_num) (Finset.sum_nonneg (fun i _=>(ha i).le))

theorem item_le_B (a : Fin n→ℤ) (ha : ∀ i,0<a i) (i : Fin n) :
    32*a i≤B a :=
  mul_le_mul_of_nonneg_left (Finset.single_le_sum (fun j _=>(ha j).le) (Finset.mem_univ i)) (by norm_num)

theorem W_large (a : Fin n→ℤ) (ha : ∀ i,0<a i) (i : Fin n) :
    B a+7<W a i := by
  have hb := B_nonneg a ha
  have hp : (1:ℤ)≤3^i.val := by
    simpa using (pow_le_pow_right₀ (by norm_num : (1:ℤ)≤3) (Nat.zero_le i.val))
  have hH : 0≤2*H a+1 := by unfold H; omega
  have hh := mul_le_mul_of_nonneg_left hp hH
  unfold W
  unfold H at *
  linarith

theorem W_gap (a : Fin n→ℤ) (ha : ∀ i,0<a i) (i j : Fin n) (hij : i.val<j.val) :
    W a i+B a<W a j := by
  have hW := W_large a ha i
  have hb := B_nonneg a ha
  have hp : (3:ℤ)^(i.val+1)≤3^j.val := pow_le_pow_right₀ (by norm_num) (by omega)
  have hH : 0≤2*H a+1 := by unfold H; omega
  have hh := mul_le_mul_of_nonneg_left hp hH
  rw [pow_succ] at hh
  unfold W at *
  nlinarith

theorem hard_positive (a : Fin n→ℤ) (ha : ∀ i,0<a i) :
    ∀ j,0<hardWeight a j := by
  rintro (i|⟨i,b⟩)
  · unfold hardWeight small
    positivity
  · have hw := W_large a ha i
    have hb := B_nonneg a ha
    cases b <;> simp [hardWeight] <;> linarith [ha i]

theorem hard_odd (a : Fin n→ℤ) : ∀ j,Odd (hardWeight a j) := by
  rintro (i|⟨i,b⟩)
  · exact ⟨i.val,by simp [hardWeight,small]⟩
  · have hW : Odd (W a i) := (show Odd (2*H a+1) from ⟨H a,by ring⟩).mul ((by decide : Odd (3:ℤ)).pow)
    cases b
    · simpa [hardWeight] using hW
    · exact hW.add_even ⟨16*a i,by simp; ring⟩

theorem hard_card (n : ℕ) : Fintype.card (PI n)=4+2*n := by
  simp [PI,Fintype.card_sum,Fintype.card_prod]
  omega

theorem hard_injective (a : Fin n→ℤ) (ha : ∀ i,0<a i) : Function.Injective (hardWeight a) := by
  rintro (i|⟨i,b⟩) (j|⟨j,c⟩) h
  · simp [hardWeight,small] at h
    exact congrArg Sum.inl (Fin.ext (by omega))
  · have hW := W_large a ha j
    have hb := B_nonneg a ha
    have hs : small i≤7 := by unfold small; omega
    cases c <;> simp [hardWeight] at h <;> linarith [ha j]
  · have hW := W_large a ha i
    have hb := B_nonneg a ha
    have hs : small j≤7 := by unfold small; omega
    cases b <;> simp [hardWeight] at h <;> linarith [ha i]
  · have hi := item_le_B a ha i
    have hj := item_le_B a ha j
    by_cases he : i=j
    · subst j
      cases b <;> cases c <;> simp [hardWeight] at h ⊢ <;> linarith [ha i]
    · have hh : i.val<j.val ∨ j.val < i.val := by
        have hne : i.val≠j.val := fun h=>he (Fin.ext h)
        omega
      rcases hh with hij|hji
      · have hg := W_gap a ha i j hij
        cases b <;> cases c <;> simp [hardWeight] at h <;> linarith [ha i,ha j]
      · have hg := W_gap a ha j i hji
        cases b <;> cases c <;> simp [hardWeight] at h <;> linarith [ha i,ha j]

theorem ternary_unique (n : ℕ) (d : Fin n→ℤ)
    (hd : ∀ i,d i= -2 ∨ d i=0 ∨ d i=2)
    (hz : ∑ i,d i*3^i.val=0) :
    ∀ i,d i=0 := by
  induction n with
  | zero => intro i; exact Fin.elim0 i
  | succ n ih =>
    rw [Fin.sum_univ_succ] at hz
    simp only [Fin.val_zero,pow_zero,mul_one,Fin.val_succ,pow_succ] at hz
    have hsum : (∑ i : Fin n,d i.succ*(3^i.val*3))=3*(∑ i : Fin n,d i.succ*3^i.val) := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun _ _=>by ring)
    rw [hsum] at hz
    have h0 : d 0=0 := by rcases hd 0 with h|h|h <;> omega
    rw [h0,zero_add] at hz
    have htail : ∑ i : Fin n,d i.succ*3^i.val=0 := by omega
    have ht := ih (fun i=>d i.succ) (fun i=>hd i.succ) htail
    intro i
    exact Fin.cases h0 ht i

def hardSum (a : Fin n→ℤ) (s : PI n→ℤ) : ℤ := ∑ i,s i*hardWeight a i

theorem hard_sum_formula (a : Fin n→ℤ) (s : PI n→ℤ) :
    hardSum a s =
      (2*H a+1)*(∑ i : Fin n,(s (.inr (i,true))+s (.inr (i,false)))*3^i.val) +
      32*(∑ i : Fin n,s (.inr (i,true))*a i) + ∑ i : Fin 4,s (.inl i)*small i := by
  unfold hardSum
  rw [Fintype.sum_sum_type,Fintype.sum_prod_type]
  simp_rw [Fintype.sum_bool,hardWeight]
  have h : (∑ i : Fin n,(s (.inr (i,true))*(W a i+32*a i)+s (.inr (i,false))*(W a i+0))) =
      ∑ i : Fin n,((2*H a+1)*((s (.inr (i,true))+s (.inr (i,false)))*3^i.val) +
        32*(s (.inr (i,true))*a i)) := by
    exact Finset.sum_congr rfl (fun i _=>by unfold W; ring)
  simp only [Bool.false_eq_true,if_false,if_true]
  rw [h,Finset.sum_add_distrib,←Finset.mul_sum,←Finset.mul_sum]
  ring

theorem small_total : ∑ i : Fin 4,small i=16 := by norm_num [small,Fin.sum_univ_succ]

theorem hard_residual_bound (a : Fin n→ℤ) (ha : ∀ i,0<a i) (s : PI n→ℤ)
    (hs : ∀ i,IsSign (s i)) :
    |32*(∑ i : Fin n,s (.inr (i,true))*a i)+ ∑ i : Fin 4,s (.inl i)*small i|≤B a+16 := by
  have h1 := sign_bound a (fun i=>s (.inr (i,true))) (fun i=>(ha i).le) (fun i=>hs _)
  have h2 := sign_bound small (fun i=>s (.inl i)) (by intro i; unfold small; positivity) (fun i=>hs _)
  rw [small_total] at h2
  calc
    _ ≤ |32*(∑ i : Fin n,s (.inr (i,true))*a i)|+|∑ i : Fin 4,s (.inl i)*small i| := abs_add_le _ _
    _ ≤ _ := by
      rw [abs_mul,abs_of_nonneg (by norm_num : (0:ℤ)≤32)]
      unfold B
      linarith

theorem hard_small_implies_partition (a : Fin n→ℤ) (ha : ∀ i,0<a i) (s : PI n→ℤ)
    (hs : ∀ i,IsSign (s i)) (hsmall : |hardSum a s|≤2) : Partition a := by
  let z := ∑ i : Fin n,(s (.inr (i,true))+s (.inr (i,false)))*3^i.val
  let y := 32*(∑ i : Fin n,s (.inr (i,true))*a i)+ ∑ i : Fin 4,s (.inl i)*small i
  have hform : hardSum a s=(2*H a+1)*z+y := by rw [hard_sum_formula]; ring
  have hy : |y|≤B a+16 := hard_residual_bound a ha s hs
  have hb := B_nonneg a ha
  have hH : 0≤2*H a+1 := by unfold H; omega
  have hz : z=0 := by
    rw [hform,abs_le] at hsmall
    rw [abs_le] at hy
    by_contra hne
    rcases lt_or_gt_of_ne hne with hneg|hpos
    · have hm := mul_le_mul_of_nonneg_left (show z≤ -1 by omega) hH
      unfold H at *
      omega
    · have hm := mul_le_mul_of_nonneg_left (show 1≤z by omega) hH
      unfold H at *
      omega
  have hd : ∀ i : Fin n, s (.inr (i,true))+s (.inr (i,false))= -2 ∨
      s (.inr (i,true))+s (.inr (i,false))=0 ∨ s (.inr (i,true))+s (.inr (i,false))=2 := by
    intro i
    rcases hs (.inr (i,true)) with h|h <;> rcases hs (.inr (i,false)) with h'|h' <;> simp [h,h']
  have hpair := ternary_unique n _ hd hz
  refine ⟨fun i=>s (.inr (i,true)),fun i=>hs _,?_⟩
  have h2 := sign_bound small (fun i=>s (.inl i)) (by intro i; unfold small; positivity) (fun i=>hs _)
  rw [small_total,abs_le] at h2
  have hy2 : |y|≤2 := by rw [hform,hz,mul_zero,zero_add] at hsmall; exact hsmall
  change |32*(∑ i : Fin n,s (.inr (i,true))*a i)+ ∑ i : Fin 4,s (.inl i)*small i|≤2 at hy2
  rw [abs_le] at hy2
  change -(16:ℤ)≤(∑ i : Fin 4,s (.inl i)*small i) ∧ (∑ i : Fin 4,s (.inl i)*small i)≤16 at h2
  change (∑ i : Fin n,s (.inr (i,true))*a i)=0
  omega

def smallZero : Fin 4→ℤ := ![1,-1,-1,1]
def smallNeg : Fin 4→ℤ := ![-1,-1,-1,1]
def smallPos : Fin 4→ℤ := ![1,1,1,-1]

theorem small_residuals (r : ℤ) (hr : r=0 ∨ r= -2 ∨ r=2) :
    ∃ s : Fin 4→ℤ,(∀ i,IsSign (s i)) ∧ ∑ i,s i*small i=r := by
  rcases hr with rfl|rfl|rfl
  · exact ⟨smallZero,by intro i; fin_cases i <;> simp [smallZero,IsSign],
      by norm_num [smallZero,small,Fin.sum_univ_succ]⟩
  · exact ⟨smallNeg,by intro i; fin_cases i <;> simp [smallNeg,IsSign],
      by norm_num [smallNeg,small,Fin.sum_univ_succ]⟩
  · exact ⟨smallPos,by intro i; fin_cases i <;> simp [smallPos,IsSign],
      by norm_num [smallPos,small,Fin.sum_univ_succ]⟩

theorem hard_attains (a : Fin n→ℤ) (hP : Partition a) (r : ℤ) (hr : r=0 ∨ r= -2 ∨ r=2) :
    ∃ s : PI n→ℤ,(∀ i,IsSign (s i)) ∧ hardSum a s=r := by
  obtain ⟨s,hs,hzero⟩ := hP
  obtain ⟨t,ht,htsum⟩ := small_residuals r hr
  let v : PI n→ℤ := fun i=>match i with
    | .inl j=>t j
    | .inr (j,b)=>if b then s j else -s j
  refine ⟨v,?_,?_⟩
  · rintro (j|⟨j,b⟩)
    · exact ht j
    · cases b
      · exact sign_neg (hs j)
      · exact hs j
  · rw [hard_sum_formula]
    simp [v,hzero,htsum]

section Bases
variable {T : Type*} [Fintype T] [DecidableEq T]

def candidates (T : Type*) [Fintype T] (M : ℤ) : Finset ℤ :=
  (Finset.range (16*Fintype.card T+1)).image (fun i : ℕ=>M+2+2*(i:ℤ))

theorem candidates_card (T : Type*) [Fintype T] (M : ℤ) :
    (candidates T M).card=16*Fintype.card T+1 := by
  unfold candidates
  rw [Finset.card_image_of_injective,Finset.card_range]
  intro i j h
  change M+2+2*(i:ℤ)=M+2+2*(j:ℤ) at h
  omega

theorem candidates_properties (T : Type*) [Fintype T] (M L : ℤ) (hM : Odd M)
    (hL : L∈candidates T M) :
    M<L ∧ L≤M+32*(Fintype.card T:ℤ)+2 ∧ Odd L := by
  obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hL
  have hi' := Finset.mem_range.mp hi
  have hi'' : (i:ℤ)≤16*(Fintype.card T:ℤ) := by exact_mod_cast (show i≤16*Fintype.card T by omega)
  obtain ⟨z,hz⟩ := hM
  refine ⟨by omega,by omega,⟨z+1+(i:ℤ),by omega⟩⟩

def forbidden (offset : T→Fin 4→ℤ) (s : Finset T) (base : T→ℤ) (b : T) : Finset ℤ :=
  ((s.product (Finset.univ : Finset (Fin 4))).product (Finset.univ : Finset (Fin 4))).image
    (fun p=>base p.1.1+offset p.1.1 p.1.2-offset b p.2)

theorem forbidden_card (offset : T→Fin 4→ℤ) (s : Finset T) (base : T→ℤ) (b : T) :
    (forbidden offset s base b).card≤16*s.card := by
  unfold forbidden
  apply Finset.card_image_le.trans
  simp [Finset.card_product]
  omega

theorem exists_disjoint_bases (offset : T→Fin 4→ℤ) (M : ℤ) :
    ∃ base : T→ℤ,(∀ b,base b∈candidates T M) ∧
      ∀ b c : T,b≠c→∀ i j,base b+offset b i≠base c+offset c j := by
  have he : ∀ s : Finset T,∃ base : T→ℤ,(∀ b∈s,base b∈candidates T M) ∧
      ∀ b∈s,∀ c∈s,b≠c→∀ i j,base b+offset b i≠base c+offset c j := by
    intro s
    induction s using Finset.induction_on with
    | empty => exact ⟨fun _=>M,by simp,by simp⟩
    | @insert b s hb ih =>
      obtain ⟨base,hbase,hd⟩ := ih
      have hc : (forbidden offset s base b).card<(candidates T M).card := by
        rw [candidates_card]
        have hh := forbidden_card offset s base b
        have hs := Finset.card_le_univ s
        omega
      obtain ⟨L,hL,hnot⟩ := Finset.not_subset.mp
        (fun h=>Nat.not_lt_of_ge (Finset.card_le_card h) hc)
      let v : T→ℤ := fun x=>if x=b then L else base x
      refine ⟨v,?_,?_⟩
      · intro x hx
        rcases Finset.mem_insert.mp hx with rfl|hxs
        · simpa [v] using hL
        · have hn : x≠b := fun h=>hb (h ▸ hxs)
          simpa [v,hn] using hbase x hxs
      · intro x hx y hy hxy i j
        rcases Finset.mem_insert.mp hx with rfl|hxs
        · have hy' : y∈s := (Finset.mem_insert.mp hy).resolve_left (Ne.symm hxy)
          intro h
          simp [v,Ne.symm hxy] at h
          apply hnot
          exact Finset.mem_image.mpr ⟨((y,j),i),by simp [hy'],by dsimp; omega⟩
        · rcases Finset.mem_insert.mp hy with rfl|hys
          · intro h
            simp [v,hxy] at h
            apply hnot
            exact Finset.mem_image.mpr ⟨((x,i),j),by simp [hxs],by dsimp; omega⟩
          · have hxb : x≠b := fun h=>hb (h ▸ hxs)
            have hyb : y≠b := fun h=>hb (h ▸ hys)
            simpa [v,hxb,hyb] using hd x hxs y hys hxy i j
  obtain ⟨base,hbase,hd⟩ := he Finset.univ
  exact ⟨base,fun b=>hbase b (Finset.mem_univ b),fun b c h=>hd b (Finset.mem_univ b) c (Finset.mem_univ c) h⟩

end Bases

abbrev BI (J : ℕ) := (Fin J × Bool) ⊕ Bool
abbrev DI (J : ℕ) := Option (BI J × Fin 4)

def delta : BI J→ℤ
  | .inl (j,_) => 2^(j.val+1)
  | .inr _ => 2

def epsilon (b : BI J) : ℤ := if delta b=2 then 4 else 2

def offset (b : BI J) : Fin 4→ℤ := ![0,delta b,epsilon b,delta b+epsilon b]

theorem block_count (J : ℕ) : Fintype.card (BI J)=2*J+2 := by
  simp [BI,Fintype.card_sum,Fintype.card_prod]
  omega

theorem distinct_buffer_count (J : ℕ) : Fintype.card (DI J)=1+4*(2*J+2) := by
  simp only [DI,Fintype.card_option,Fintype.card_prod,Fintype.card_fin,block_count]
  omega

theorem delta_pos (b : BI J) : 0<delta b := by cases b <;> simp [delta]
theorem delta_even (b : BI J) : Even (delta b) := by
  cases b with
  | inl p => exact ⟨2^p.1.val,by simp [delta,pow_succ]; ring⟩
  | inr p => exact ⟨1,rfl⟩
theorem epsilon_pos (b : BI J) : 0<epsilon b := by unfold epsilon; split <;> norm_num
theorem epsilon_even (b : BI J) : Even (epsilon b) := by unfold epsilon; split <;> decide
theorem delta_ne_epsilon (b : BI J) : delta b≠epsilon b := by unfold epsilon; split <;> omega

theorem offset_nonneg (b : BI J) (i : Fin 4) : 0≤offset b i := by
  have h := delta_pos b
  have he := epsilon_pos b
  fin_cases i <;> simp [offset] <;> omega

theorem offset_even (b : BI J) (i : Fin 4) : Even (offset b i) := by
  fin_cases i
  · simp [offset]
  · exact delta_even b
  · exact epsilon_even b
  · exact (delta_even b).add (epsilon_even b)

theorem offset_injective (b : BI J) : Function.Injective (offset b) := by
  intro i j h
  have hd := delta_pos b
  have he := epsilon_pos b
  have hn := delta_ne_epsilon b
  fin_cases i <;> fin_cases j <;> simp [offset] at h ⊢ <;> omega

def diWeight (M : ℤ) (base : BI J→ℤ) : DI J→ℤ
  | none=>M
  | some (b,i)=>base b+offset b i

theorem di_injective (M : ℤ) (base : BI J→ℤ) (hbase : ∀ b,M<base b)
    (hd : ∀ b c,b≠c→∀ i j,base b+offset b i≠base c+offset c j) :
    Function.Injective (diWeight M base) := by
  rintro (_|⟨b,i⟩) (_|⟨c,j⟩) h
  · rfl
  · have h' := hbase c
    have hn := offset_nonneg c j
    simp [diWeight] at h
    omega
  · have h' := hbase b
    have hn := offset_nonneg b i
    simp [diWeight] at h
    omega
  · by_cases hb : b=c
    · subst c
      have he : offset b i=offset b j := by simp [diWeight] at h; omega
      simp [(offset_injective b) he]
    · exact (hd b c hb i j h).elim

theorem di_ge (M : ℤ) (base : BI J→ℤ) (hbase : ∀ b,M<base b) (i : DI J) :
    M≤diWeight M base i := by
  rcases i with _|⟨b,i⟩
  · rfl
  · have hn := offset_nonneg b i
    have hb := hbase b
    change M≤base b+offset b i
    omega

theorem di_odd (M : ℤ) (base : BI J→ℤ) (hM : Odd M) (hb : ∀ b,Odd (base b)) (i : DI J) :
    Odd (diWeight M base i) := by
  rcases i with _|⟨b,i⟩
  · exact hM
  · exact (hb b).add_even (offset_even b i)

inductive Mode where
  | zero | plus | minus | base

def baseline : Fin 4→ℤ := ![1,-1,-1,1]

def modeSign : Mode→Bool→Fin 4→ℤ
  | .zero,o,i => if o then -(baseline i) else baseline i
  | .plus,_,i => ![-1,1,-1,1] i
  | .minus,_,i => ![1,-1,1,-1] i
  | .base,_,i => ![1,1,1,-1] i

def modeValue (L Δ : ℤ) : Mode→ℤ
  | .zero => 0
  | .plus => 2*Δ
  | .minus => -(2*Δ)
  | .base => 2*L

def digitMode (d : ℤ) : Mode := if d=1 then .plus else if d= -1 then .minus else .zero

theorem modeSign_valid (m : Mode) (o : Bool) (i : Fin 4) :
    IsSign (modeSign m o i) := by
  cases m <;> cases o <;> fin_cases i <;> norm_num [modeSign,baseline,IsSign]

theorem mode_sum (b : BI J) (L : ℤ) (m : Mode) (o : Bool) :
    (∑ i : Fin 4,modeSign m o i*(L+offset b i))=modeValue L (delta b) m := by
  cases m <;> cases o <;> norm_num [modeSign,modeValue,baseline,offset,Fin.sum_univ_succ] <;> ring

theorem digitMode_value (L Δ d : ℤ) (hd : IsDigit d) :
    modeValue L Δ (digitMode d)=2*d*Δ := by
  rcases hd with rfl|rfl|rfl <;> norm_num [digitMode,modeValue]

theorem baseline_orient (i : Fin 4) :
    ∃ o : Bool,modeSign .zero o i=1 := by
  fin_cases i
  · exact ⟨false,rfl⟩
  · exact ⟨true,rfl⟩
  · exact ⟨true,rfl⟩
  · exact ⟨false,rfl⟩

def selectNonreserve (removed : Option (BI J)) (j : Fin J) : Bool :=
  if removed=some (.inl (j,false)) then true else false

def selectReserve (removed : Option (BI J)) : Bool :=
  if removed=some (.inr false) then true else false

theorem nonreserve_available (removed : Option (BI J)) (j : Fin J) :
    some (.inl (j,selectNonreserve removed j))≠removed := by
  unfold selectNonreserve
  split <;> rename_i h
  · rw [h]; simp
  · exact Ne.symm h

theorem reserve_available (removed : Option (BI J)) :
    some (.inr (selectReserve removed))≠removed := by
  unfold selectReserve
  split <;> rename_i h
  · rw [h]; simp
  · exact Ne.symm h

def chooseModes (r : Bool) (d : Fin J→ℤ) (removed : Option (BI J)) : BI J→Mode
  | .inl (j,p) => if p=selectNonreserve removed j then digitMode (d j) else .zero
  | .inr p => if r && (p==selectReserve removed) then .base else .zero

theorem chooseModes_removed (r : Bool) (d : Fin J→ℤ) (b : BI J) :
    chooseModes r d (some b) b=.zero := by
  cases b with
  | inl p =>
    rcases p with ⟨j,p⟩
    have h : p≠selectNonreserve (some (Sum.inl (j,p) : BI J)) j := by
      intro he
      exact nonreserve_available (some (.inl (j,p))) j (by rw [←he])
    simp [chooseModes,h]
  | inr p =>
    have h : p≠selectReserve (some (Sum.inr p : BI J)) := by
      intro he
      exact reserve_available (some (.inr p : BI J)) (by rw [←he])
    simp [chooseModes,h]

theorem chooseModes_sum (base : BI J→ℤ) (r : Bool) (d : Fin J→ℤ)
    (removed : Option (BI J)) (hd : ∀ j,IsDigit (d j)) :
    (∑ b : BI J,modeValue (base b) (delta b) (chooseModes r d removed b))=
      2*((if r then base (.inr (selectReserve removed)) else 0)+
        ∑ j,d j*2^(j.val+1)) := by
  rw [Fintype.sum_sum_type,Fintype.sum_prod_type]
  have hn : (∑ j : Fin J,∑ p : Bool,
      modeValue (base (.inl (j,p))) (delta (.inl (j,p))) (chooseModes r d removed (.inl (j,p))))=
      ∑ j,2*d j*2^(j.val+1) := by
    apply Finset.sum_congr rfl
    intro j hj
    cases h : selectNonreserve removed j <;>
      rcases hd j with hh|hh|hh <;>
      simp [Fintype.sum_bool,chooseModes,h,modeValue,delta,digitMode,hh]
  have hr : (∑ p : Bool,modeValue (base (.inr p)) (delta (.inr p : BI J))
      (chooseModes r d removed (.inr p)))=
      2*(if r then base (.inr (selectReserve removed)) else 0) := by
    cases r <;> cases h : selectReserve removed <;> simp [Fintype.sum_bool,chooseModes,h,modeValue]
  rw [hn,hr]
  have he : (∑ j : Fin J,2*d j*2^(j.val+1))=2*(∑ j,d j*2^(j.val+1)) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun j _=>by ring)
  rw [he]
  ring

theorem intact_modes (M c : ℤ) (base : BI J→ℤ) (removed : Option (BI J))
    (hM : 0<M) (hb : ∀ b,0<base b ∧ base b<2*M ∧ Odd (base b))
    (hJ : 5*M≤2*((2:ℤ)^J-1)) (hc : |c|≤3*M) :
    ∃ modes : BI J→Mode,
      (∀ b,removed=some b→modes b=.zero) ∧
      ∑ b,modeValue (base b) (delta b) (modes b)=2*c := by
  let r : Bool := decide (¬Even c)
  let L : ℤ := base (.inr (selectReserve removed))
  let v : ℤ := if r then L else 0
  have he : Even (c-v) := by
    by_cases h : Even c
    · simp [r,v,h]
    · have hco := (Int.even_or_odd c).resolve_left h
      obtain ⟨x,hx⟩ := hco
      obtain ⟨y,hy⟩ := (hb (.inr (selectReserve removed))).2.2
      refine ⟨x-y,?_⟩
      simp [v,r,h,L,hy]
      omega
  obtain ⟨z,hz⟩ := he
  have hz' : |z|≤2^J-1 := by
    have hv : 0≤v ∧ v<2*M := by
      dsimp [v]
      split
      · exact ⟨(hb _).1.le,(hb _).2.1⟩
      · omega
    rw [abs_le] at hc ⊢
    omega
  obtain ⟨d,hd,hs⟩ := signed_binary J z hz'
  refine ⟨chooseModes r d removed,?_,?_⟩
  · intro b h
    subst removed
    exact chooseModes_removed r d b
  · rw [chooseModes_sum _ _ _ _ hd]
    have hsum : (∑ j : Fin J,d j*2^(j.val+1))=2*z := by
      rw [←hs,Finset.mul_sum]
      exact Finset.sum_congr rfl (fun j _=>by rw [pow_succ]; ring)
    rw [hsum]
    change 2*(v+2*z)=2*c
    omega

def diSign (modes : BI J→Mode) (orient : BI J→Bool) : DI J→ℤ
  | none=>1
  | some (b,i)=>modeSign (modes b) (orient b) i

theorem diSign_valid (modes : BI J→Mode) (orient : BI J→Bool) : ∀ i,IsSign (diSign modes orient i) := by
  rintro (_|⟨b,i⟩)
  · simp [diSign,IsSign]
  · exact modeSign_valid _ _ _

theorem diSign_sum (M : ℤ) (base : BI J→ℤ) (modes : BI J→Mode) (orient : BI J→Bool) :
    (∑ i,diSign modes orient i*diWeight M base i)=
      M+∑ b,modeValue (base b) (delta b) (modes b) := by
  rw [Fintype.sum_option,Fintype.sum_prod_type]
  simp only [diSign,diWeight,one_mul]
  congr 1
  exact Finset.sum_congr rfl (fun b _=>mode_sum b (base b) (modes b) (orient b))

theorem di_residual (M r : ℤ) (base : BI J→ℤ)
    (hM : 0<M) (hMo : Odd M) (hb : ∀ b,0<base b ∧ base b<2*M ∧ Odd (base b))
    (hJ : 5*M≤2*((2:ℤ)^J-1)) (hr : |r|<M) (hro : Odd r) :
    ∃ s : DI J→ℤ,(∀ i,IsSign (s i)) ∧ ∑ i,s i*diWeight M base i=r := by
  obtain ⟨c,hc⟩ : Even (r-M) := by
    obtain ⟨x,hx⟩ := hro
    obtain ⟨y,hy⟩ := hMo
    exact ⟨x-y,by omega⟩
  have hc' : |c|≤3*M := by rw [abs_lt] at hr; rw [abs_le]; omega
  obtain ⟨modes,_,hs⟩ := intact_modes M c base none hM hb hJ hc'
  exact ⟨diSign modes (fun _=>false),diSign_valid _ _,by rw [diSign_sum,hs]; omega⟩

theorem di_flex (M : ℤ) (base : BI J→ℤ)
    (hM : 0<M) (hMo : Odd M) (hb : ∀ b,0<base b ∧ base b<2*M ∧ Odd (base b))
    (hJ : 5*M≤2*((2:ℤ)^J-1))
    (hsize : ∀ b i, M<diWeight M base (some (b,i)) ∧ diWeight M base (some (b,i))-M≤6*M) :
    Flex (diWeight M base) := by
  intro j
  rcases j with _|⟨b,i⟩
  · let modes : BI J→Mode := fun _=>.zero
    refine ⟨diSign modes (fun _=>false),diSign_valid _ _,?_⟩
    rw [erase_sum,diSign_sum]
    simp [modes,modeValue,diSign,diWeight]
  · let w := diWeight M base (some (b,i))
    have hwo : Odd w := di_odd M base hMo (fun b=>(hb b).2.2) _
    obtain ⟨c,hc⟩ : Even (w-M) := by
      obtain ⟨x,hx⟩ := hwo
      obtain ⟨y,hy⟩ := hMo
      exact ⟨x-y,by omega⟩
    have hc' : |c|≤3*M := by
      have hh := hsize b i
      change M<w ∧ w-M≤6*M at hh
      rw [abs_le]
      omega
    obtain ⟨modes,hm,hs⟩ := intact_modes M c base (some b) hM hb hJ hc'
    obtain ⟨o,ho⟩ := baseline_orient i
    let orient : BI J→Bool := fun j=>if j=b then o else false
    have hsi : diSign modes orient (some (b,i))=1 := by simpa [diSign,orient,hm b rfl] using ho
    refine ⟨diSign modes orient,diSign_valid _ _,?_⟩
    rw [erase_sum,diSign_sum,hs,hsi]
    change M+2*c-1*w=0
    omega

theorem exp_budget (N : ℕ) (hN : 12≤N) :
    (64:ℤ)*(N:ℤ)+198 < (2:ℤ)^N := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hN
  induction k with
  | zero => norm_num
  | succ k ih =>
    rw [show 12+(k+1)=12+k+1 by omega,pow_succ]
    push_cast at *
    omega

theorem delta_upper (J : ℕ) (hJ : 1≤J) (b : BI J) : delta b≤(2:ℤ)^J := by
  cases b with
  | inl p => exact pow_le_pow_right₀ (by norm_num) (by have h := p.1.isLt; omega)
  | inr p =>
    change (2:ℤ)^1≤2^J
    exact pow_le_pow_right₀ (by norm_num) hJ

theorem epsilon_upper (b : BI J) : epsilon b≤4 := by unfold epsilon; split <;> norm_num

theorem offset_upper (J : ℕ) (hJ : 1≤J) (b : BI J) (i : Fin 4) :
    offset b i≤(2:ℤ)^J+4 := by
  have hd := delta_upper J hJ b
  have he := epsilon_upper b
  have hp : 0≤(2:ℤ)^J := by positivity
  fin_cases i <;> simp [offset] <;> omega

def hardTotal (a : Fin n→ℤ) : ℤ := ∑ i,hardWeight a i

theorem hardTotal_pos (a : Fin n→ℤ) (ha : ∀ i,0<a i) : 0<hardTotal a := by
  have h := Finset.single_le_sum (f:=hardWeight a) (fun i _=>(hard_positive a ha i).le)
    (Finset.mem_univ (Sum.inl (0:Fin 4)))
  have hp := hard_positive a ha (.inl 0)
  exact hp.trans_le h

def chooseN (S : ℤ) : ℕ := max 12 ((S+2).toNat.log2+1)
def chooseM (S : ℤ) : ℤ := 2^(chooseN S)+1
def chooseJ (S : ℤ) : ℕ := chooseN S+2

theorem chooseN_ge (S : ℤ) : 12≤chooseN S := le_max_left _ _

theorem chooseU_large (S : ℤ) (hS : 0<S) : S+2<(2:ℤ)^chooseN S := by
  let T := (S+2).toNat
  have ht : (T:ℤ)=S+2 := Int.toNat_of_nonneg (by omega)
  have hn : T≠0 := by omega
  have hlow : T<2^(T.log2+1) := by
    by_contra h
    have hh := (Nat.le_log2 hn).2 (le_of_not_gt h)
    omega
  have hle : T.log2+1≤chooseN S := le_max_right _ _
  have hhi := hlow.trans_le (Nat.pow_le_pow_right (by decide : 0<2) hle)
  have h' : (T:ℤ)<2^chooseN S := by exact_mod_cast hhi
  simpa [ht] using h'

theorem chooseM_gap (S : ℤ) (hS : 0<S) : S+2<chooseM S := by
  unfold chooseM
  have h := chooseU_large S hS
  omega

theorem chooseM_positive (S : ℤ) : 0<chooseM S := by unfold chooseM; positivity

theorem chooseM_odd (S : ℤ) : Odd (chooseM S) := by
  have hh : 0<chooseN S := (by have := chooseN_ge S; omega)
  obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : chooseN S≠0)
  unfold chooseM
  rw [hk,pow_succ]
  exact ⟨2^k,by ring⟩

theorem chooseJ_budget (S : ℤ) : 5*chooseM S≤2*((2:ℤ)^chooseJ S-1) := by
  have hu := exp_budget (chooseN S) (chooseN_ge S)
  unfold chooseM chooseJ
  rw [pow_add]
  norm_num
  omega

theorem choose_base_bounds (S : ℤ) (L : ℤ) (hL : L∈candidates (BI (chooseJ S)) (chooseM S)) :
    chooseM S<L ∧ L<2*chooseM S ∧ Odd L := by
  obtain ⟨hlo,hhi,ho⟩ := candidates_properties (BI (chooseJ S)) (chooseM S) L (chooseM_odd S) hL
  rw [block_count] at hhi
  have hu := exp_budget (chooseN S) (chooseN_ge S)
  unfold chooseJ at hhi
  push_cast at hhi
  refine ⟨hlo,?_,ho⟩
  unfold chooseM at *
  omega

theorem choose_size_bounds (S : ℤ) (base : BI (chooseJ S)→ℤ)
    (hb : ∀ b,base b∈candidates (BI (chooseJ S)) (chooseM S)) :
    ∀ b i,chooseM S<diWeight (chooseM S) base (some (b,i)) ∧
      diWeight (chooseM S) base (some (b,i))-chooseM S≤6*chooseM S := by
  intro b i
  obtain ⟨hlo,hhi,ho⟩ := candidates_properties (BI (chooseJ S)) (chooseM S) (base b) (chooseM_odd S) (hb b)
  rw [block_count] at hhi
  have hu := exp_budget (chooseN S) (chooseN_ge S)
  have ho' : offset b i≤(2:ℤ)^(chooseN S+2)+4 :=
    offset_upper (chooseJ S) (by unfold chooseJ; omega) b i
  have hn := offset_nonneg b i
  unfold chooseJ at hhi
  push_cast at hhi
  rw [pow_add] at ho'
  norm_num at ho'
  change chooseM S<base b+offset b i ∧ base b+offset b i-chooseM S≤6*chooseM S
  unfold chooseM at *
  omega

theorem choose_buffer_properties (S : ℤ) (hS : 0<S) :
    ∃ base : BI (chooseJ S)→ℤ,
      Function.Injective (diWeight (chooseM S) base) ∧
      (∀ i,S+2<diWeight (chooseM S) base i ∧ Odd (diWeight (chooseM S) base i)) ∧
      Flex (diWeight (chooseM S) base) ∧
      (∀ r : ℤ,Odd r→|r|≤S+2→∃ s : DI (chooseJ S)→ℤ,(∀ i,IsSign (s i)) ∧
        ∑ i,s i*diWeight (chooseM S) base i=r) := by
  obtain ⟨base,hC,hd⟩ := exists_disjoint_bases (offset (J:=chooseJ S)) (chooseM S)
  have hb := fun b=>choose_base_bounds S (base b) (hC b)
  have hM := chooseM_positive S
  have hMo := chooseM_odd S
  have hbr : ∀ b,0<base b ∧ base b<2*chooseM S ∧ Odd (base b) :=
    fun b=>⟨hM.trans (hb b).1,(hb b).2⟩
  have hJ := chooseJ_budget S
  refine ⟨base,di_injective _ _ (fun b=>(hb b).1) hd,?_,di_flex _ _ hM hMo hbr hJ (choose_size_bounds S base hC),?_⟩
  · intro i
    exact ⟨(chooseM_gap S hS).trans_le (di_ge _ _ (fun b=>(hb b).1) i),
      di_odd _ _ hMo (fun b=>(hb b).2.2) i⟩
  · intro r hr hle
    exact di_residual _ _ _ hM hMo hbr hJ (hle.trans_lt (chooseM_gap S hS)) hr

section DistinctAnchors
variable {P F : Type*} [Fintype P] [Fintype F]

def distinctAnchor (p : P→ℤ) (f : F→ℤ) : AI P F→ℤ
  | .inl (.inl i)=>p i
  | .inl (.inr i)=>f i
  | .inr b=>(∑ i,f i)+(if b then 2 else 0)

theorem distinctAnchor_sum (p : P→ℤ) (f : F→ℤ) (s : AI P F→ℤ) :
    (∑ i,s i*distinctAnchor p f i)=
      (∑ i,s (.inl (.inl i))*p i)+(∑ i,s (.inl (.inr i))*f i)+
        (s (.inr true)+s (.inr false))*(∑ i,f i)+2*s (.inr true) := by
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type,Fintype.sum_bool]
  simp [distinctAnchor]
  ring

theorem distinctCombine_sum (p : P→ℤ) (f : F→ℤ) (s : P→ℤ) (t : F→ℤ) (a : Bool→ℤ) :
    (∑ i,combine s t a i*distinctAnchor p f i)=
      (∑ i,s i*p i)+(∑ i,t i*f i)+(a true+a false)*(∑ i,f i)+2*a true := by
  rw [distinctAnchor_sum]
  rfl

theorem distinct_anchor_forces (p : P→ℤ) (f : F→ℤ)
    (hp : ∀ i,0≤p i) (hf : ∀ i,(∑ j,p j)<f i)
    (h : Flex (distinctAnchor p f)) : Partition p := by
  obtain ⟨s,hs,he⟩ := h (.inr true)
  let d := s (.inr false)
  let u : P→ℤ := fun i=>d*s (.inl (.inl i))
  let v : F→ℤ := fun i=>d*s (.inl (.inr i))
  have hu : ∀ i,IsSign (u i) := fun i=>sign_mul (hs _) (hs _)
  have hv : ∀ i,IsSign (v i) := fun i=>sign_mul (hs _) (hs _)
  rw [erase_sum,distinctAnchor_sum] at he
  simp [distinctAnchor] at he
  have hsum : (∑ i,u i*p i)+(∑ i,v i*f i)+(∑ i,f i)=0 := by
    have hh : (∑ i,s (.inl (.inl i))*p i)+(∑ i,s (.inl (.inr i))*f i)+d*(∑ i,f i)=0 := by
      dsimp [d]
      linarith
    have hd := congrArg (fun x : ℤ=>d*x) hh
    have hdd : d*d=1 := sign_sq (hs _)
    simp only [mul_add,mul_zero] at hd
    rw [←mul_assoc,hdd,one_mul] at hd
    unfold u v
    simp_rw [mul_assoc]
    rw [←Finset.mul_sum,←Finset.mul_sum]
    exact hd
  let S := ∑ i,p i
  have hS : 0≤S := Finset.sum_nonneg (fun i _=>hp i)
  have hbound : |∑ i,u i*p i|≤S := sign_bound p u hp hu
  have hfpos : ∀ i,0≤f i := fun i=>by have hh := hf i; change S<f i at hh; omega
  have hnon : ∀ i,0≤(v i+1)*f i := by
    intro i
    apply mul_nonneg _ (hfpos i)
    rcases hv i with h|h <;> omega
  have hneg : ∀ i,v i= -1 := by
    intro i
    rcases hv i with hpos|hneg
    · have hh : (v i+1)*f i≤∑ j,(v j+1)*f j :=
        Finset.single_le_sum (fun j _=>hnon j) (Finset.mem_univ i)
      simp only [add_mul,Finset.sum_add_distrib,one_mul] at hh
      rw [hpos] at hh
      have hf' := hf i
      change S<f i at hf'
      rw [abs_le] at hbound
      omega
    · exact hneg
  have hvs : (∑ i,v i*f i)= -(∑ i,f i) := by
    rw [←Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl (fun i _=>by simp [hneg i])
  refine ⟨u,hu,?_⟩
  rw [hvs] at hsum
  linarith

def lowerAnchorPositive : Bool→ℤ := fun b=>if b then -1 else 1

theorem lowerAnchorPositive_valid (b : Bool) : IsSign (lowerAnchorPositive b) := by cases b <;> simp [lowerAnchorPositive,IsSign]

theorem distinct_anchor_suffices (p : P→ℤ) (f : F→ℤ) (hp : ∀ i,0≤p i)
    (hpo : ∀ i,Odd (p i)) (hflex : Flex f)
    (hres : ∀ r : ℤ,Odd r→|r|≤(∑ i,p i)+2→∃ t : F→ℤ,(∀ i,IsSign (t i)) ∧ ∑ i,t i*f i=r)
    (hP : ∀ r : ℤ, r=0 ∨ r= -2 ∨ r=2→∃ s : P→ℤ,(∀ i,IsSign (s i)) ∧ ∑ i,s i*p i=r) :
    Flex (distinctAnchor p f) := by
  classical
  intro j
  rcases j with (i|b)
  · cases i with
    | inl i =>
      obtain ⟨s,hs,hzero⟩ := hP 0 (Or.inl rfl)
      let r := s i*p i+2
      have hro : Odd r := by
        obtain ⟨x,hx⟩ := hpo i
        rcases hs i with h|h
        · exact ⟨x+1,by dsimp [r]; rw [h]; omega⟩
        · exact ⟨-x,by dsimp [r]; rw [h]; omega⟩
      have hpb : p i≤∑ j,p j := Finset.single_le_sum (fun j _=>hp j) (Finset.mem_univ i)
      have hrb : |r|≤(∑ j,p j)+2 := by
        calc
          _ ≤ |s i*p i|+|(2:ℤ)| := abs_add_le _ _
          _ ≤ _ := by rw [abs_mul,sign_abs (hs i),abs_of_nonneg (hp i)]; norm_num; omega
      obtain ⟨t,ht,htsum⟩ := hres r hro hrb
      refine ⟨combine s t lowerAnchorPositive,combine_valid s t lowerAnchorPositive hs ht lowerAnchorPositive_valid,?_⟩
      rw [erase_sum,distinctCombine_sum,hzero,htsum]
      simp [lowerAnchorPositive,combine,distinctAnchor,r]
    | inr i =>
      obtain ⟨s,hs,hplus⟩ := hP 2 (Or.inr (Or.inr rfl))
      obtain ⟨t,ht,htsum⟩ := hflex i
      rw [erase_sum] at htsum
      refine ⟨combine s t lowerAnchorPositive,combine_valid s t lowerAnchorPositive hs ht lowerAnchorPositive_valid,?_⟩
      rw [erase_sum,distinctCombine_sum,hplus]
      simp [lowerAnchorPositive,combine,distinctAnchor]
      linarith
  · let t : F→ℤ := fun _=> -1
    have ht : ∀ i,IsSign (t i) := by simp [t,IsSign]
    have htsum : ∑ i,t i*f i= -(∑ i,f i) := by simp [t,Finset.sum_neg_distrib]
    cases b
    · obtain ⟨s,hs,hsum⟩ := hP (-2) (Or.inr (Or.inl rfl))
      refine ⟨combine s t (fun _=>1),combine_valid s t _ hs ht (by simp [IsSign]),?_⟩
      rw [erase_sum,distinctCombine_sum,hsum,htsum]
      simp [combine,distinctAnchor]
      ring
    · obtain ⟨s,hs,hsum⟩ := hP 0 (Or.inl rfl)
      refine ⟨combine s t (fun _=>1),combine_valid s t _ hs ht (by simp [IsSign]),?_⟩
      rw [erase_sum,distinctCombine_sum,hsum,htsum]
      simp [combine,distinctAnchor]
      ring

theorem distinctAnchor_injective (p : P→ℤ) (f : F→ℤ) (hp : Function.Injective p)
    (hf : Function.Injective f) (hpo : ∀ i,0≤p i) (hgap : ∀ i,(∑ j,p j)<f i)
    (hK : ∀ i,f i<∑ j,f j) (hne : Nonempty F) :
    Function.Injective (distinctAnchor p f) := by
  have hpF : ∀ i j,p i<f j := fun i j=>(Finset.single_le_sum (fun i _=>hpo i) (Finset.mem_univ i)).trans_lt (hgap j)
  have hpK : ∀ i,p i<∑ j,f j := fun i=> (hpF i (Classical.choice hne)).trans (hK _)
  rintro ((i|i)|b) ((j|j)|c) h
  · exact congrArg _ (congrArg _ (hp h))
  · exact (hpF i j).ne h |>.elim
  · have hh := hpK i
    cases c <;> simp [distinctAnchor] at h <;> omega
  · exact (hpF j i).ne h.symm |>.elim
  · exact congrArg _ (congrArg _ (hf h))
  · have hh := hK i
    cases c <;> simp [distinctAnchor] at h <;> omega
  · have hh := hpK j
    cases b <;> simp [distinctAnchor] at h <;> omega
  · have hh := hK j
    cases b <;> simp [distinctAnchor] at h <;> omega
  · cases b <;> cases c <;> simp [distinctAnchor] at h ⊢

end DistinctAnchors

theorem diTotal_above (M : ℤ) (base : BI J→ℤ) (h : ∀ i,0<diWeight M base i) (i : DI J) :
    diWeight M base i<∑ j,diWeight M base j := by
  classical
  obtain ⟨j,hji⟩ : ∃ j : DI J,j≠i := by
    cases i with
    | none => exact ⟨some (.inr false,0),by simp⟩
    | some i => exact ⟨none,by simp⟩
  have hmem : j∈(Finset.univ.erase i : Finset (DI J)) :=
    Finset.mem_erase.mpr ⟨hji,Finset.mem_univ _⟩
  have hh : diWeight M base j≤∑ j∈Finset.univ.erase i,diWeight M base j :=
    Finset.single_le_sum (fun j _=>(h j).le) hmem
  have he := Finset.sum_erase_add Finset.univ (diWeight M base) (Finset.mem_univ i)
  have hp := h j
  linarith

def chosenBase (S : ℤ) (hS : 0<S) : BI (chooseJ S)→ℤ :=
  Classical.choose (choose_buffer_properties S hS)

theorem chosenBase_spec (S : ℤ) (hS : 0<S) :
    let base := chosenBase S hS
    Function.Injective (diWeight (chooseM S) base) ∧
      (∀ i,S+2<diWeight (chooseM S) base i ∧ Odd (diWeight (chooseM S) base i)) ∧
      Flex (diWeight (chooseM S) base) ∧
      (∀ r : ℤ,Odd r→|r|≤S+2→∃ s : DI (chooseJ S)→ℤ,(∀ i,IsSign (s i)) ∧
        ∑ i,s i*diWeight (chooseM S) base i=r) :=
  Classical.choose_spec (choose_buffer_properties S hS)

abbrev OI (a : Fin n→ℤ) := AI (PI n) (DI (chooseJ (hardTotal a)))

def outputWeight (a : Fin n→ℤ) (ha : ∀ i,0<a i) : OI a→ℤ :=
  distinctAnchor (hardWeight a)
    (diWeight (chooseM (hardTotal a)) (chosenBase (hardTotal a) (hardTotal_pos a ha)))

theorem reduction_iff (a : Fin n→ℤ) (ha : ∀ i,0<a i) :
    Flex (outputWeight a ha) ↔ Partition a := by
  let S := hardTotal a
  let f := diWeight (chooseM S) (chosenBase S (hardTotal_pos a ha))
  obtain ⟨hinj,hfo,hflex,hres⟩ := chosenBase_spec S (hardTotal_pos a ha)
  change Flex (distinctAnchor (hardWeight a) f) ↔ Partition a
  constructor
  · intro h
    have hP := distinct_anchor_forces (hardWeight a) f (fun i=>(hard_positive a ha i).le)
      (fun i=>by
        have hh := (hfo i).1
        change S+2<f i at hh
        change S<f i
        omega) h
    obtain ⟨s,hs,hzero⟩ := hP
    exact hard_small_implies_partition a ha s hs (by unfold hardSum; simp [hzero])
  · intro h
    apply distinct_anchor_suffices (hardWeight a) f (fun i=>(hard_positive a ha i).le) (hard_odd a) hflex hres
    exact hard_attains a h

theorem output_injective (a : Fin n→ℤ) (ha : ∀ i,0<a i) :
    Function.Injective (outputWeight a ha) := by
  let S := hardTotal a
  let f := diWeight (chooseM S) (chosenBase S (hardTotal_pos a ha))
  obtain ⟨hinj,hfo,_,_⟩ := chosenBase_spec S (hardTotal_pos a ha)
  have hp : ∀ i,0<f i := fun i=>by
    have hh := (hfo i).1
    change S+2<f i at hh
    have hS := hardTotal_pos a ha
    change 0<S at hS
    omega
  change Function.Injective (distinctAnchor (hardWeight a) f)
  exact distinctAnchor_injective _ _ (hard_injective a ha) hinj (fun i=>(hard_positive a ha i).le)
    (fun i=>by have hh := (hfo i).1; change S+2<f i at hh; change S<f i; omega)
    (diTotal_above _ _ hp) ⟨none⟩

theorem output_positive_odd (a : Fin n→ℤ) (ha : ∀ i,0<a i) :
    ∀ i,0<outputWeight a ha i ∧ Odd (outputWeight a ha i) := by
  let S := hardTotal a
  let f := diWeight (chooseM S) (chosenBase S (hardTotal_pos a ha))
  obtain ⟨_,hfo,_,_⟩ := chosenBase_spec S (hardTotal_pos a ha)
  have hp : ∀ i,0<f i := fun i=>by
    have hh := (hfo i).1
    change S+2<f i at hh
    have hS := hardTotal_pos a ha
    change 0<S at hS
    omega
  have hKp : 0<∑ i,f i := by
    have h := Finset.single_le_sum (fun i _=>(hp i).le) (Finset.mem_univ none)
    exact (hp none).trans_le h
  have hKo : Odd (∑ i,f i) := sum_odd_of_odd_card _ (fun i=>(hfo i).2)
    (by rw [distinct_buffer_count]; exact ⟨2*(2*chooseJ S+2),by omega⟩)
  change ∀ i,0<distinctAnchor (hardWeight a) f i ∧ Odd (distinctAnchor (hardWeight a) f i)
  rintro ((i|i)|b)
  · exact ⟨hard_positive a ha i,hard_odd a i⟩
  · exact ⟨hp i,(hfo i).2⟩
  · cases b
    · simpa [distinctAnchor] using And.intro hKp hKo
    · exact ⟨by change 0<(∑ i,f i)+2; omega,hKo.add_even (by decide : Even (2:ℤ))⟩

theorem output_card (a : Fin n→ℤ) :
    Fintype.card (OI a)=4+2*n+(1+4*(2*chooseJ (hardTotal a)+2))+2 := by
  change Fintype.card (((PI n)⊕DI (chooseJ (hardTotal a)))⊕Bool)=_
  rw [Fintype.card_sum,Fintype.card_sum,hard_card,distinct_buffer_count,Fintype.card_bool]

section Sets

def SetFlex (A : Finset ℤ) : Prop :=
  ∀ x∈A,∃ s : ℤ→ℤ,(∀ y∈A,IsSign (s y)) ∧ ∑ y∈A.erase x,s y*y=0

def values {I : Type*} [Fintype I] (w : I→ℤ) : Finset ℤ := Finset.univ.image w

theorem values_mem {I : Type*} [Fintype I] (w : I→ℤ) (i : I) : w i∈values w :=
  Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩

theorem values_sum {I : Type*} [Fintype I] (w : I→ℤ) (hw : Function.Injective w)
    (s : ℤ→ℤ) : ∑ x∈values w,s x*x=∑ i,s (w i)*w i := by
  unfold values
  exact Finset.sum_image (fun _ _ _ _ h=>hw h)

theorem values_flex_iff {I : Type*} [Fintype I] (w : I→ℤ) (hw : Function.Injective w) :
    SetFlex (values w) ↔ Flex w := by
  classical
  constructor
  · intro h i
    obtain ⟨s,hs,hzero⟩ := h (w i) (values_mem w i)
    refine ⟨fun j=>s (w j),fun j=>hs _ (values_mem w j),?_⟩
    rw [erase_sum]
    have he := Finset.sum_erase_add (values w) (fun y=>s y*y) (values_mem w i)
    rw [values_sum w hw s,hzero,zero_add] at he
    exact sub_eq_zero.mpr he.symm
  · intro h x hx
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨s,hs,hzero⟩ := h i
    let t : ℤ→ℤ := fun y=>if h : ∃ j : I,w j=y then s (Classical.choose h) else 1
    have ht : ∀ j,t (w j)=s j := by
      intro j
      have he : ∃ k : I,w k=w j := ⟨j,rfl⟩
      have he' := hw (Classical.choose_spec he)
      simp [t,dif_pos he,he']
    refine ⟨t,?_,?_⟩
    · intro y hy
      obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hy
      simpa [ht] using hs j
    · have he := Finset.sum_erase_add (values w) (fun y=>t y*y) (values_mem w i)
      rw [values_sum w hw t] at he
      simp only [ht] at he
      rw [erase_sum] at hzero
      linarith

def outputSet (a : Fin n→ℤ) (ha : ∀ i,0<a i) : Finset ℤ := values (outputWeight a ha)

theorem output_set_card (a : Fin n→ℤ) (ha : ∀ i,0<a i) :
    (outputSet a ha).card=4+2*n+(1+4*(2*chooseJ (hardTotal a)+2))+2 := by
  unfold outputSet values
  rw [Finset.card_image_of_injective _ (output_injective a ha),Finset.card_univ,output_card]

theorem full_distinct_set_theorem (a : Fin n→ℤ) (ha : ∀ i,0<a i) :
    (∀ x∈outputSet a ha,0<x ∧ Odd x) ∧ Odd (outputSet a ha).card ∧
      (SetFlex (outputSet a ha) ↔ Partition a) := by
  refine ⟨?_,?_,?_⟩
  · intro x hx
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hx
    exact output_positive_odd a ha i
  · rw [output_set_card]
    exact ⟨n+2*(2*chooseJ (hardTotal a)+2)+3,by omega⟩
  · exact (values_flex_iff _ (output_injective a ha)).trans (reduction_iff a ha)

theorem full_distinct_list_input (l : List ℤ) (hl : ∀ x ∈ l, 0 < x) :
    ∃ A : Finset ℤ,(∀ x∈A,0<x ∧ Odd x) ∧ Odd A.card ∧
      (SetFlex A ↔ ListPartition l) := by
  have ha : ∀ i : Fin l.length,0<l.get i := fun i=>hl _ (List.mem_iff_get.mpr ⟨i,rfl⟩)
  exact ⟨outputSet l.get ha,full_distinct_set_theorem l.get ha⟩

end Sets
end
end DistinctFlex






#print axioms DistinctFlex.PI
#print axioms DistinctFlex.B
#print axioms DistinctFlex.H
#print axioms DistinctFlex.W
#print axioms DistinctFlex.small
#print axioms DistinctFlex.hardWeight
#print axioms DistinctFlex.B_nonneg
#print axioms DistinctFlex.item_le_B
#print axioms DistinctFlex.W_large
#print axioms DistinctFlex.W_gap
#print axioms DistinctFlex.hard_positive
#print axioms DistinctFlex.hard_odd
#print axioms DistinctFlex.hard_card
#print axioms DistinctFlex.hard_injective
#print axioms DistinctFlex.ternary_unique
#print axioms DistinctFlex.hardSum
#print axioms DistinctFlex.hard_sum_formula
#print axioms DistinctFlex.small_total
#print axioms DistinctFlex.hard_residual_bound
#print axioms DistinctFlex.hard_small_implies_partition
#print axioms DistinctFlex.smallZero
#print axioms DistinctFlex.smallNeg
#print axioms DistinctFlex.smallPos
#print axioms DistinctFlex.small_residuals
#print axioms DistinctFlex.hard_attains
#print axioms DistinctFlex.candidates
#print axioms DistinctFlex.candidates_card
#print axioms DistinctFlex.candidates_properties
#print axioms DistinctFlex.forbidden
#print axioms DistinctFlex.forbidden_card
#print axioms DistinctFlex.exists_disjoint_bases
#print axioms DistinctFlex.BI
#print axioms DistinctFlex.DI
#print axioms DistinctFlex.delta
#print axioms DistinctFlex.epsilon
#print axioms DistinctFlex.offset
#print axioms DistinctFlex.block_count
#print axioms DistinctFlex.distinct_buffer_count
#print axioms DistinctFlex.delta_pos
#print axioms DistinctFlex.delta_even
#print axioms DistinctFlex.epsilon_pos
#print axioms DistinctFlex.epsilon_even
#print axioms DistinctFlex.delta_ne_epsilon
#print axioms DistinctFlex.offset_nonneg
#print axioms DistinctFlex.offset_even
#print axioms DistinctFlex.offset_injective
#print axioms DistinctFlex.diWeight
#print axioms DistinctFlex.di_injective
#print axioms DistinctFlex.di_ge
#print axioms DistinctFlex.di_odd
#print axioms DistinctFlex.Mode
#print axioms DistinctFlex.baseline
#print axioms DistinctFlex.modeSign
#print axioms DistinctFlex.modeValue
#print axioms DistinctFlex.digitMode
#print axioms DistinctFlex.modeSign_valid
#print axioms DistinctFlex.mode_sum
#print axioms DistinctFlex.digitMode_value
#print axioms DistinctFlex.baseline_orient
#print axioms DistinctFlex.selectNonreserve
#print axioms DistinctFlex.selectReserve
#print axioms DistinctFlex.nonreserve_available
#print axioms DistinctFlex.reserve_available
#print axioms DistinctFlex.chooseModes
#print axioms DistinctFlex.chooseModes_removed
#print axioms DistinctFlex.chooseModes_sum
#print axioms DistinctFlex.intact_modes
#print axioms DistinctFlex.diSign
#print axioms DistinctFlex.diSign_valid
#print axioms DistinctFlex.diSign_sum
#print axioms DistinctFlex.di_residual
#print axioms DistinctFlex.di_flex
#print axioms DistinctFlex.exp_budget
#print axioms DistinctFlex.delta_upper
#print axioms DistinctFlex.epsilon_upper
#print axioms DistinctFlex.offset_upper
#print axioms DistinctFlex.hardTotal
#print axioms DistinctFlex.hardTotal_pos
#print axioms DistinctFlex.chooseN
#print axioms DistinctFlex.chooseM
#print axioms DistinctFlex.chooseJ
#print axioms DistinctFlex.chooseN_ge
#print axioms DistinctFlex.chooseU_large
#print axioms DistinctFlex.chooseM_gap
#print axioms DistinctFlex.chooseM_positive
#print axioms DistinctFlex.chooseM_odd
#print axioms DistinctFlex.chooseJ_budget
#print axioms DistinctFlex.choose_base_bounds
#print axioms DistinctFlex.choose_size_bounds
#print axioms DistinctFlex.choose_buffer_properties
#print axioms DistinctFlex.distinctAnchor
#print axioms DistinctFlex.distinctAnchor_sum
#print axioms DistinctFlex.distinctCombine_sum
#print axioms DistinctFlex.distinct_anchor_forces
#print axioms DistinctFlex.lowerAnchorPositive
#print axioms DistinctFlex.lowerAnchorPositive_valid
#print axioms DistinctFlex.distinct_anchor_suffices
#print axioms DistinctFlex.distinctAnchor_injective
#print axioms DistinctFlex.diTotal_above
#print axioms DistinctFlex.chosenBase
#print axioms DistinctFlex.chosenBase_spec
#print axioms DistinctFlex.OI
#print axioms DistinctFlex.outputWeight
#print axioms DistinctFlex.reduction_iff
#print axioms DistinctFlex.output_injective
#print axioms DistinctFlex.output_positive_odd
#print axioms DistinctFlex.output_card
#print axioms DistinctFlex.SetFlex
#print axioms DistinctFlex.values
#print axioms DistinctFlex.values_mem
#print axioms DistinctFlex.values_sum
#print axioms DistinctFlex.values_flex_iff
#print axioms DistinctFlex.outputSet
#print axioms DistinctFlex.output_set_card
#print axioms DistinctFlex.full_distinct_set_theorem
#print axioms DistinctFlex.full_distinct_list_input
