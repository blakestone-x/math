import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Nondegenerate
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
open scoped BigOperators
namespace SharpMarkov
variable (m:ℕ)
abbrev State := Fin (m+3)
def a0 : State m := ⟨0,by omega⟩
def a1 : State m := ⟨1,by omega⟩
def a2 : State m := ⟨2,by omega⟩
def last : State m := ⟨m+2,by omega⟩
def parity (i:State m) : ℕ := if i.val≤1 then i.val else (i.val-1)%2
def reset (i:State m) : State m := if parity m i=0 then a1 m else a0 m
def progress (i:State m) : State m :=
    if i=a0 m then a2 m else if h:i.val+1<m+3 then ⟨i.val+1,h⟩ else i
variable {R:Type*} [CommRing R]
def δ (i j:State m) : R := if i=j then 1 else 0
def P (t:State m→R) : Matrix (State m) (State m) R :=
    fun i j=>if i=a1 m then δ m (a0 m) j else
      (1-t i)*δ m (reset m i) j+t i*δ m (progress m i) j
def sign (i:State m) : R := if parity m i=0 then 1 else -1
theorem a0_ne_a1:a0 m≠a1 m:=by intro h;have hh:=congrArg Fin.val h;simp [a0,a1] at hh
theorem parity_cases (i:State m):parity m i=0∨parity m i=1:=by unfold parity;split <;> omega
theorem reset_sign (i:State m):sign m (R:=R) (reset m i)= -sign m i:=by
  unfold reset
  by_cases h:parity m i=0
  · rw [if_pos h,sign,sign,if_pos h];simp [parity,a1]
  · rw [if_neg h,sign,sign,if_neg h];simp [parity,a0]
theorem progress_sign (i:State m) (h1:i≠a1 m) (hl:i≠last m):
    sign m (R:=R) (progress m i)= -sign m i := by
  have hv1:i.val≠1:=fun h=>h1 (Fin.ext h)
  have hvl:i.val≠m+2:=fun h=>hl (Fin.ext h)
  by_cases h0:i=a0 m
  · subst i;simp [progress,sign,parity,a0,a2]
  · have hv0:i.val≠0:=fun h=>h0 (Fin.ext h)
    have hh:i.val+1<m+3:=by omega
    have hp:parity m i=(i.val-1)%2:=by unfold parity;rw [if_neg (by omega)]
    have hp':parity m (progress m i)=i.val%2:=by
      simp only [progress,h0,if_false,dif_pos hh,parity]
      rw [if_neg (by omega)]
      congr 1
    unfold sign
    rw [hp,hp']
    have modd:i.val%2=0↔(i.val-1)%2≠0:=by omega
    by_cases h:i.val%2=0
    · simp [h,modd.1 h]
    · have hh':(i.val-1)%2=0:=by omega
      simp [h,hh']
theorem row_sum (t:State m→R) (i:State m) : ∑ j:State m,P m t i j=1 := by
  have hs:∀ a:State m,∑ j:State m,δ m (R:=R) a j=1:=by
    intro a
    unfold δ
    rw [Finset.sum_eq_single a]
    · simp
    · intro j _ hj
      simp [Ne.symm hj]
    · simp
  unfold P
  by_cases h:i=a1 m
  · simp [h,hs]
  · simp only [h,if_false,Finset.sum_add_distrib,←Finset.mul_sum,hs]
    ring
def InPrefix (k i:State m):Prop := i.val≤max 1 k.val
instance (k i:State m) : Decidable (InPrefix m k i) := inferInstanceAs (Decidable (i.val≤max 1 k.val))
theorem reset_prefix (k i:State m) : InPrefix m k (reset m i) := by
  unfold reset InPrefix
  split <;> simp [a0,a1]
theorem progress_prefix (k i:State m) (hk:k≠a1 m) (hi:InPrefix m k i) (hne:i≠k) (h1:i≠a1 m) :
    InPrefix m k (progress m i) := by
  have hkv:k.val≠1:=fun h=>hk (Fin.ext h)
  have hiv:i.val≠1:=fun h=>h1 (Fin.ext h)
  have hneq:i.val≠k.val:=fun h=>hne (Fin.ext h)
  unfold InPrefix at hi ⊢
  unfold progress
  split
  · rename_i h0
    rw [h0] at hneq
    simp [a0,a2] at hneq ⊢
    omega
  · split
    · simp
      omega
    · exact hi
theorem last_in_prefix (k:State m) (h:InPrefix m k (last m)) : k=last m := by
  apply Fin.ext
  unfold InPrefix at h
  simp [last] at h ⊢
  omega
theorem zero_cross (t:State m→R) (k:State m) (hk:k≠a1 m) (ht:t k=0) :
    ∀ i,InPrefix m k i→∀ j,¬InPrefix m k j→(1+P m t) i j=0 := by
  intro i hi j hj
  have hij:i≠j:=fun h=>hj (h ▸ hi)
  have hreset:reset m i≠j:=fun h=>hj (h ▸ reset_prefix m k i)
  have ha0:a0 m≠j:=fun h=>hj (h ▸ (by simp [InPrefix,a0]))
  change (1:Matrix (State m) (State m) R) i j+P m t i j=0
  rw [Matrix.one_apply,if_neg hij,zero_add]
  by_cases h1:i=a1 m
  · simp [P,h1,δ,ha0]
  · simp only [P,h1,if_false,δ,if_neg hreset,mul_zero,zero_add]
    by_cases he:i=k
    · rw [he,ht,zero_mul]
    · have hn:progress m i≠j:=fun h=>hj (h ▸ progress_prefix m k i hk hi he h1)
      rw [if_neg hn,mul_zero]
theorem δ_sum_prefix (k a:State m) (ha:InPrefix m k a) :
    ∑ j:{i:State m//InPrefix m k i},δ m (R:=R) a j.val*sign m j.val=sign m a := by
  classical
  rw [Finset.sum_eq_single ⟨a,ha⟩]
  · simp [δ]
  · intro j _ hne
    have h':a≠j.val:=fun h=>hne (Subtype.ext h.symm)
    simp [δ,h']
  · simp
theorem prefix_sign_null (t:State m→R) (k:State m) (hk:k≠a1 m) (ht:t k=0) :
    ((1+P m t).toSquareBlockProp (InPrefix m k)).mulVec (fun i=>sign m i.val)=0 := by
  classical
  funext i
  simp only [Matrix.mulVec,dotProduct,Matrix.toSquareBlockProp,Matrix.toBlock_apply,Matrix.add_apply,Matrix.one_apply,Pi.zero_apply]
  change (∑ j:{i:State m//InPrefix m k i},(δ m (R:=R) i.val j.val+P m t i.val j.val)*sign m j.val)=0
  rw [Finset.sum_congr rfl (fun j _=>add_mul ..),Finset.sum_add_distrib,δ_sum_prefix m k i.val i.property]
  by_cases h1:i.val=a1 m
  · have hbase:InPrefix m k (a0 m):=by simp [InPrefix,a0]
    simp only [P,h1,if_true,δ_sum_prefix m k (a0 m) hbase]
    simp [sign,parity,a0,a1]
  · simp only [P,h1,if_false,add_mul,mul_assoc,Finset.sum_add_distrib,←Finset.mul_sum]
    rw [δ_sum_prefix m k _ (reset_prefix m k i.val),reset_sign]
    by_cases hi:i.val=k
    · rw [hi,ht]
      ring
    · have hp:=progress_prefix m k i.val hk i.property hi h1
      have hl:i.val≠last m:=fun he=>hi (he.trans (last_in_prefix m k (he ▸ i.property)).symm)
      rw [δ_sum_prefix m k _ hp,progress_sign m i.val h1 hl]
      ring
theorem determinant_zero_when_parameter_zero [IsDomain R] (t:State m→R) (k:State m)
    (hk:k≠a1 m) (ht:t k=0) :
    (1+P m t).det=0 := by
  classical
  let M:Matrix (State m) (State m) R:=1+P m t
  rw [Matrix.twoBlockTriangular_det' M (InPrefix m k) (zero_cross m t k hk ht)]
  have hz:(M.toSquareBlockProp (InPrefix m k)).det=0:=by
    by_contra hne
    have h:=Matrix.eq_zero_of_mulVec_eq_zero hne (prefix_sign_null m t k hk ht)
    have h0:=congrFun h (⟨a0 m,by simp [InPrefix,a0]⟩:{i:State m//InPrefix m k i})
    simp [sign,parity,a0] at h0
  rw [hz,zero_mul]
def M (t:State m→R) : Matrix (State m) (State m) R := 1+P m t
theorem M_update (t:State m→R) (k:State m) (x:R) :
    M m (Function.update t k x)=(M m t).updateRow k (M m (Function.update t k x) k) := by
  ext i j
  by_cases h:i=k
  · subst i;simp [Matrix.updateRow_apply]
  · simp [M,P,Matrix.updateRow_apply,h]
theorem M_row_affine (t:State m→R) (k:State m) :
    M m t k=(1-t k)•M m (Function.update t k 0) k+t k•M m (Function.update t k 1) k := by
  funext j
  simp only [M,Matrix.add_apply,Pi.add_apply,Pi.smul_apply,smul_eq_mul,P,Function.update_self]
  by_cases h:k=a1 m <;> simp only [h,if_true,if_false] <;> ring
theorem M_det_affine (t:State m→R) (k:State m) :
    (M m t).det=(1-t k)*(M m (Function.update t k 0)).det+t k*(M m (Function.update t k 1)).det := by
  calc
    _=((M m t).updateRow k (M m t k)).det:=by rw [Matrix.updateRow_eq_self]
    _=_:=by
      rw [show M m t k=(1-t k)•M m (Function.update t k 0) k+t k•M m (Function.update t k 1) k from M_row_affine m t k]
      rw [Matrix.det_updateRow_add,Matrix.det_updateRow_smul,Matrix.det_updateRow_smul,←M_update,←M_update]
theorem M_det_factor [IsDomain R] (t:State m→R) (k:State m) (hk:k≠a1 m) :
    (M m t).det=t k*(M m (Function.update t k 1)).det := by
  have hz:(M m (Function.update t k 0)).det=0:=determinant_zero_when_parameter_zero m _ k hk (Function.update_self ..)
  rw [M_det_affine m t k,hz,mul_zero,zero_add]
def setOne (t:State m→R) (T:Finset (State m)) (i:State m) : R := if i∈T then 1 else t i
theorem det_factor_set [IsDomain R] (T:Finset (State m)) (hT:a1 m∉T) :
    ∀ t:State m→R,(M m t).det=(∏ i∈T,t i)*(M m (setOne m t T)).det := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    intro t
    have hh:setOne m t ∅=t:=by funext i;simp [setOne]
    simp [hh]
  | @insert k T hk ih =>
    intro t
    have hne:k≠a1 m:=fun h=>hT (h ▸ Finset.mem_insert_self k T)
    rw [M_det_factor m t k hne,ih (fun h=>hT (Finset.mem_insert_of_mem h))]
    have hp:(∏ i∈T,Function.update t k 1 i)=(∏ i∈T,t i):=by
      apply Finset.prod_congr rfl
      intro i hi
      have hne:i≠k:=fun h=>hk (h ▸ hi)
      simp [Function.update_of_ne hne]
    have hfun:setOne m (Function.update t k 1) T=setOne m t (insert k T):=by
      funext i
      by_cases hi:i=k
      · subst i;simp [setOne,hk]
      · by_cases hit:i∈T <;> simp [setOne,hi,hit]
    rw [hp,hfun,Finset.prod_insert hk,mul_assoc]
theorem M_param_one_indifferent (t:State m→R) (ht:∀ i≠a1 m,t i=1) :
    M m t=M m (fun _=>1) := by
  ext i j
  by_cases hi:i=a1 m
  · simp [M,P,hi]
  · simp [M,P,hi,ht i hi]
theorem det_factor_all [IsDomain R] (t:State m→R) :
    (M m t).det=(∏ i∈Finset.univ.erase (a1 m),t i)*(M m (fun _=>1)).det := by
  rw [det_factor_set m (Finset.univ.erase (a1 m)) (by simp)]
  congr 1
  rw [M_param_one_indifferent m _ (by intro i hi;simp [setOne,hi])]
def swap01 : State m ≃ State m:=Equiv.swap (a0 m) (a1 m)
def next (i:State m) : State m:=if i=a1 m then a0 m else progress m i
theorem swap0 : swap01 m (a0 m)=a1 m:=Equiv.swap_apply_left ..
theorem swap1 : swap01 m (a1 m)=a0 m:=Equiv.swap_apply_right ..
theorem swap_other (i:State m) (h0:i≠a0 m) (h1:i≠a1 m) : swap01 m i=i:=Equiv.swap_apply_of_ne_of_ne h0 h1
theorem swap_involutive (i:State m) : swap01 m (swap01 m i)=i:=Equiv.swap_apply_self .. 
theorem progress_ge (i:State m) : i.val≤(progress m i).val := by
  unfold progress
  split
  · rename_i h
    rw [h];simp [a0,a2]
  · split <;> simp
theorem next_rank_mono (i:State m) : (swap01 m i).val≤(swap01 m (next m i)).val := by
  by_cases h0:i=a0 m
  · subst i
    rw [swap0,next,if_neg (a0_ne_a1 m),progress,if_pos rfl]
    rw [swap_other m (a2 m) (by intro h;have hh:=congrArg Fin.val h;simp [a2,a0] at hh)
      (by intro h;have hh:=congrArg Fin.val h;simp [a2,a1] at hh)]
    simp [a1,a2]
  · by_cases h1:i=a1 m
    · subst i;rw [swap1,next,if_pos rfl,swap0];simp [a0,a1]
    · rw [swap_other m i h0 h1,next,if_neg h1]
      have h:=progress_ge m i
      have hi0:i.val≠0:=fun hh=>h0 (Fin.ext hh)
      have hi1:i.val≠1:=fun hh=>h1 (Fin.ext hh)
      have hp0:progress m i≠a0 m:=by intro he;rw [he] at h; change i.val≤0 at h;omega
      have hp1:progress m i≠a1 m:=by intro he;rw [he] at h; change i.val≤1 at h;omega
      rw [swap_other m _ hp0 hp1]
      exact h
theorem next_eq_self_iff (i:State m) : next m i=i↔i=last m := by
  unfold next
  by_cases h1:i=a1 m
  · subst i;rw [if_pos rfl];constructor
    · intro h;exact (a0_ne_a1 m h).elim
    · intro h;exfalso;have hh:=congrArg Fin.val h;simp [a1,last] at hh
  · rw [if_neg h1]
    unfold progress
    split
    · rename_i h0
      subst i
      constructor
      · intro h;exfalso;have hh:=congrArg Fin.val h;simp [a2,a0] at hh
      · intro h;exfalso;have hh:=congrArg Fin.val h;simp [a0,last] at hh
    · split
      · rename_i h
        constructor
        · intro he;have hh:=congrArg Fin.val he;simp at hh
        · intro he;have hh:=congrArg Fin.val he;simp [last] at hh;omega
      · rename_i h
        constructor
        · intro _;apply Fin.ext;simp [last];omega
        · intro _;rfl
theorem M_all_one (i j:State m) :
    M m (R:=R) (fun _=>1) i j=δ m i j+δ m (next m i) j := by
  by_cases h:i=a1 m <;> simp [M,P,next,δ,Matrix.one_apply,h]
theorem M_all_one_upper :
    ((M m (R:=R) (fun _=>1)).submatrix (swap01 m) (swap01 m)).BlockTriangular id := by
  intro i j hij
  change j < i at hij
  rw [Matrix.submatrix_apply,M_all_one]
  have hne:swap01 m i≠swap01 m j:=fun h=>ne_of_gt hij ((swap01 m).injective h)
  have hne':next m (swap01 m i)≠swap01 m j:=by
    intro he
    have hh:=next_rank_mono m (swap01 m i)
    rw [he,swap_involutive,swap_involutive] at hh
    exact (not_le_of_gt hij) hh
  simp [δ,hne,hne']
theorem det_all_one :
    (M m (R:=R) (fun _=>1)).det=2 := by
  rw [←Matrix.det_submatrix_equiv_self (swap01 m),Matrix.det_of_upperTriangular (M_all_one_upper m)]
  simp only [Matrix.submatrix_apply]
  rw [Equiv.prod_comp (swap01 m) (fun i=>M m (R:=R) (fun _=>1) i i)]
  rw [Finset.prod_eq_single (last m)]
  · rw [M_all_one]
    have hh:= (next_eq_self_iff m (last m)).2 rfl
    simp [δ,hh]
    norm_num
  · intro i _ hi
    rw [M_all_one]
    simp [δ,(next_eq_self_iff m i).not.2 hi]
  · simp
theorem determinant_formula [IsDomain R] (t:State m→R) :
    (1+P m t).det=2*(∏ i∈Finset.univ.erase (a1 m),t i) := by
  change (M m t).det=_
  rw [det_factor_all m t,det_all_one,mul_comm]
theorem determinant_constant [IsDomain R] (p:R) :
    (1+P m (fun _=>p)).det=2*p^(m+2) := by
  rw [determinant_formula,Finset.prod_const,Finset.card_erase_of_mem (Finset.mem_univ _),
    Finset.card_univ,Fintype.card_fin]
  congr 2
theorem reset_val_le (i:State m) : (reset m i).val≤1 := by unfold reset;split <;> simp [a0,a1]
theorem progress_ne_reset (i:State m) (h1:i≠a1 m) : progress m i≠reset m i := by
  have h:2≤(progress m i).val:=by
    unfold progress
    split
    · simp [a2]
    · rename_i h0
      have hi0:i.val≠0:=fun h=>h0 (Fin.ext h)
      have hi1:i.val≠1:=fun h=>h1 (Fin.ext h)
      split <;> simp <;> omega
  intro he
  rw [he] at h
  have hh:=reset_val_le m i
  omega
theorem stochastic_nonnegative (p:ℝ) (hp:0≤p) (hp1:p≤1) (i j:State m) :
    0≤P m (fun _=>p) i j := by
  have hn:∀ i j:State m,0≤δ m (R:=ℝ) i j:=by intro i j;unfold δ;split <;> norm_num
  unfold P
  split
  · exact hn _ _
  · exact add_nonneg (mul_nonneg (sub_nonneg.2 hp1) (hn _ _)) (mul_nonneg hp (hn _ _))
theorem transition_values (p:ℝ) (i j:State m) :
    P m (fun _=>p) i j=0∨P m (fun _=>p) i j=p∨P m (fun _=>p) i j=1-p∨P m (fun _=>p) i j=1 := by
  by_cases h1:i=a1 m
  · by_cases h0:a0 m=j <;> simp [P,h1,δ,h0]
  · have hne:=progress_ne_reset m i h1
    by_cases h:reset m i=j
    · have h':progress m i≠j:=fun hh=>hne (hh.trans h.symm)
      simp [P,h1,δ,h,h']
    · by_cases h':progress m i=j <;> simp [P,h1,δ,h,h']
theorem minimum_transition (p:ℝ) (hp:0<p) (hp2:p≤1/2) :
    (∀ i j,0<P m (fun _=>p) i j→p≤P m (fun _=>p) i j)∧
    ∃ i j,P m (fun _=>p) i j=p := by
  refine ⟨?_,⟨a0 m,a2 m,?_⟩⟩
  · intro i j h
    rcases transition_values m p i j with h0|h1|h2|h3 <;> linarith
  · have h12:a1 m≠a2 m:=by intro hh;have hh':=congrArg Fin.val hh;simp [a1,a2] at hh'
    rw [P,if_neg (a0_ne_a1 m)]
    change (1-p)*δ m (reset m (a0 m)) (a2 m)+p*δ m (progress m (a0 m)) (a2 m)=p
    have hr:reset m (a0 m)=a1 m:=by simp [reset,parity,a0]
    rw [hr,progress,if_pos rfl]
    simp [δ,h12]
def splitEquiv : Fin 2 ⊕ Fin (m+1) ≃ State m :=
    finSumFinEquiv.trans (finCongr (by omega))
theorem split_left_val (i:Fin 2) : (splitEquiv m (Sum.inl i)).val=i.val := by
  simp [splitEquiv,finSumFinEquiv_apply_left]
theorem split_right_val (i:Fin (m+1)) : (splitEquiv m (Sum.inr i)).val=2+i.val := by
  simp [splitEquiv,finSumFinEquiv_apply_right];omega
theorem P_zero (i j:State m) : P m (R:=R) (fun _=>0) i j=δ m (reset m i) j := by
  by_cases h:i=a1 m
  · subst i;simp [P,reset,parity,a1]
  · simp [P,h]
def cycleTwo : Matrix (Fin 2) (Fin 2) R:=fun i j=>if i=j then 0 else 1
theorem p0_blocks :
    (P m (R:=R) (fun _=>0)).submatrix (splitEquiv m) (splitEquiv m)=
      Matrix.fromBlocks cycleTwo 0
        (fun i j=>P m (fun _=>0) (splitEquiv m (Sum.inr i)) (splitEquiv m (Sum.inl j))) 0 := by
  ext i j
  cases i with
  | inl i=>
    cases j with
    | inl j=>
      rw [Matrix.submatrix_apply,Matrix.fromBlocks_apply₁₁,P_zero]
      have h0:splitEquiv m (Sum.inl (0:Fin 2))=a0 m:=Fin.ext (split_left_val m 0)
      have h1:splitEquiv m (Sum.inl (1:Fin 2))=a1 m:=Fin.ext (split_left_val m 1)
      fin_cases i <;> fin_cases j <;> simp [h0,h1,reset,parity,δ,cycleTwo,a0,a1]
    | inr j=>
      rw [Matrix.submatrix_apply,Matrix.fromBlocks_apply₁₂,P_zero]
      have hne:reset m (splitEquiv m (Sum.inl i))≠splitEquiv m (Sum.inr j):=by
        intro he
        have h:=reset_val_le m (splitEquiv m (Sum.inl i))
        rw [he,split_right_val] at h
        omega
      simp [δ,hne]
  | inr i=>
    cases j with
    | inl j=>rfl
    | inr j=>
      rw [Matrix.submatrix_apply,Matrix.fromBlocks_apply₂₂,P_zero]
      have hne:reset m (splitEquiv m (Sum.inr i))≠splitEquiv m (Sum.inr j):=by
        intro he
        have h:=reset_val_le m (splitEquiv m (Sum.inr i))
        rw [he,split_right_val] at h
        omega
      simp [δ,hne]
theorem cycleTwo_charpoly [Nontrivial R] :
    (cycleTwo:Matrix (Fin 2) (Fin 2) R).charpoly=Polynomial.X^2-1 := by
  rw [Matrix.charpoly_fin_two,Matrix.trace_fin_two,Matrix.det_fin_two]
  simp [cycleTwo,Polynomial.C_neg,sub_eq_add_neg]
theorem p0_charpoly [Nontrivial R] :
    (P m (R:=R) (fun _=>0)).charpoly=(Polynomial.X^2-1)*Polynomial.X^(m+1) := by
  rw [←Matrix.charpoly_reindex (splitEquiv m).symm,Matrix.reindex_apply,Equiv.symm_symm,
      p0_blocks,Matrix.charpoly_fromBlocks_zero₁₂,cycleTwo_charpoly,Matrix.charpoly_zero,Fintype.card_fin]
def rank (i:State m) : ℕ := (swap01 m i).val
theorem rank_zero : rank m (a1 m)=0:=by simp [rank,swap1,a0]
theorem rank_last : rank m (last m)=m+2:=by
  have h0:last m≠a0 m:=by intro he;have hh:=congrArg Fin.val he;simp [last,a0] at hh
  have h1:last m≠a1 m:=by intro he;have hh:=congrArg Fin.val he;simp [last,a1] at hh
  unfold rank
  rw [swap_other m _ h0 h1]
  rfl
theorem rank_injective : Function.Injective (rank m) :=
  fun _ _ h=>(swap01 m).injective (Fin.ext h)
theorem rank_bound (i:State m) : rank m i≤m+2:=by unfold rank;omega
theorem next_rank_step (i:State m) (hl:i≠last m) : rank m (next m i)=rank m i+1 := by
  unfold rank
  by_cases h0:i=a0 m
  · subst i
    rw [swap0,next,if_neg (a0_ne_a1 m),progress,if_pos rfl]
    rw [swap_other m (a2 m) (by intro h;have hh:=congrArg Fin.val h;simp [a2,a0] at hh)
      (by intro h;have hh:=congrArg Fin.val h;simp [a2,a1] at hh)]
    simp [a1,a2]
  · by_cases h1:i=a1 m
    · subst i;rw [swap1,next,if_pos rfl,swap0];simp [a0,a1]
    · rw [swap_other m i h0 h1,next,if_neg h1]
      have hi0:i.val≠0:=fun hh=>h0 (Fin.ext hh)
      have hi1:i.val≠1:=fun hh=>h1 (Fin.ext hh)
      have hil:i.val≠m+2:=fun hh=>hl (Fin.ext hh)
      have hp:i.val+1<m+3:=by omega
      rw [progress,if_neg h0,dif_pos hp]
      rw [swap_other m _ (by intro h;have hh:=congrArg Fin.val h;change i.val+1=0 at hh;omega)
        (by intro h;have hh:=congrArg Fin.val h;change i.val+1=1 at hh;omega)]
theorem reset_rank_le1 (i:State m) : rank m (reset m i)≤1 := by
  unfold reset
  split
  · rw [rank_zero];omega
  · unfold rank;rw [swap0];rfl
theorem next_edge (p:ℝ) (hp:0<p) (i:State m) :
    0<P m (fun _=>p) i (next m i) := by
  by_cases hi:i=a1 m
  · rw [P,next,if_pos hi,if_pos hi];simp [δ]
  · simp [P,next,hi,δ,Ne.symm (progress_ne_reset m i hi),hp]
theorem reset_edge (p:ℝ) (hp1:p<1) (i:State m) :
    0<P m (fun _=>p) i (reset m i) := by
  by_cases hi:i=a1 m
  · subst i;simp [P,reset,parity,a1,δ]
  · have hne:=progress_ne_reset m i hi
    simp [P,hi,δ,hne,hp1]
theorem support_rank_step (p:ℝ) (i j:State m) (h:0<P m (fun _=>p) i j) :
    rank m j≤rank m i+1 := by
  by_cases h1:i=a1 m
  · subst i
    have he:j=a0 m:=by by_contra hh; simp [P,δ,Ne.symm hh] at h
    rw [he,rank_zero]
    simp [rank,swap0,a1]
  · by_cases hreset:j=reset m i
    · rw [hreset];have hh:=reset_rank_le1 m i;omega
    · have he:j=next m i:=by
        by_contra hh
        have hne:progress m i≠j:=fun h' =>hh (by rw [next,if_neg h1];exact h'.symm)
        simp [P,h1,δ,Ne.symm hreset,hne] at h
      rw [he]
      by_cases hl:i=last m
      · have hh:next m i=i:=(next_eq_self_iff m i).2 hl
        rw [hh];omega
      · rw [next_rank_step m i hl]
inductive Walk (p:ℝ) : ℕ→State m→State m→Prop
  | nil (i:State m):Walk p 0 i i
  | step {k:ℕ} {i j l:State m}:0<P m (fun _=>p) i j→Walk p k j l→Walk p (k+1) i l
theorem Walk.append (p:ℝ) {a b:ℕ} {i j l:State m} (h1:Walk m p a i j) (h2:Walk m p b j l) :
    Walk m p (a+b) i l := by
  induction h1 with
  | nil i=>simpa using h2
  | @step k i j l h htail ih =>
    have hh:=Walk.step h (ih h2)
    convert hh using 1; omega
theorem rank_walk_bound (p:ℝ) {a:ℕ} {i j:State m} (h:Walk m p a i j) :
    rank m j≤rank m i+a := by
  induction h with
  | nil=>omega
  | step he htail ih=>have hh:=support_rank_step m p _ _ he;omega
theorem forward_walk (p:ℝ) (hp:0<p) :
    ∀ k i j,rank m j=rank m i+k→Walk m p k i j := by
  intro k
  induction k with
  | zero =>
    intro i j h
    have he:rank m j=rank m i:=by omega
    have hh:=rank_injective m he
    subst j;exact Walk.nil _
  | succ k ih =>
    intro i j h
    have hne:i≠last m:=by
      intro he
      rw [he,rank_last] at h
      have hh:=rank_bound m j
      omega
    have hh:rank m j=rank m (next m i)+k:=by rw [next_rank_step m i hne];omega
    exact Walk.step (next_edge m p hp i) (ih _ _ hh)
theorem directed_diameter_upper (p:ℝ) (hp:0<p) (hp1:p<1) (i j:State m) :
    ∃ k≤m+2,Walk m p k i j := by
  by_cases h:rank m i≤rank m j
  · exact ⟨rank m j-rank m i,by have hh:=rank_bound m j;omega,forward_walk m p hp _ _ _ (by omega)⟩
  · by_cases hreset:rank m (reset m i)≤rank m j
    · let k:=rank m j-rank m (reset m i)
      have hh:Walk m p k (reset m i) j:=forward_walk m p hp _ _ _ (by dsimp [k];omega)
      exact ⟨k+1,by dsimp [k];have hh:=rank_bound m i;omega,Walk.step (reset_edge m p hp1 i) hh⟩
    · have hsmall:=reset_rank_le1 m i
      have hj:rank m j=0:=by omega
      have he:j=a1 m:=rank_injective m (hj.trans (rank_zero m).symm)
      have hri:reset m i=a0 m:=by
        apply rank_injective m
        have hh:rank m (a0 m)=1:=by simp [rank,swap0,a1]
        omega
      subst j
      have hh:Walk m p 1 (reset m i) (a1 m):=by
        rw [hri]
        apply Walk.step (j:=a1 m) (k:=0) _ (Walk.nil _)
        have hre:reset m (a0 m)=a1 m:=by simp [reset,parity,a0]
        rw [←hre]
        exact reset_edge m p hp1 _
      exact ⟨2,by omega,Walk.step (reset_edge m p hp1 i) hh⟩
theorem diameter_witness (p:ℝ) (hp:0<p) :
    Walk m p (m+2) (a1 m) (last m)∧
      ∀ k,Walk m p k (a1 m) (last m)→m+2≤k := by
  refine ⟨forward_walk m p hp _ _ _ (by rw [rank_zero,rank_last,zero_add]),?_⟩
  intro k h
  have hh:=rank_walk_bound m p h
  rwa [rank_zero,rank_last,zero_add] at hh
theorem terminal_loop (p:ℝ) (hp:0<p) : 0<P m (fun _=>p) (last m) (last m) := by
  have hh:next m (last m)=last m:=(next_eq_self_iff m (last m)).2 rfl
  simpa only [hh] using next_edge m p hp (last m)
theorem terminal_wait (p:ℝ) (hp:0<p) (k:ℕ) : Walk m p k (last m) (last m) := by
  induction k with
  | zero => exact Walk.nil _
  | succ k ih=>exact Walk.step (terminal_loop m p hp) ih
theorem primitive_walk (p:ℝ) (hp:0<p) (hp1:p<1) (i j:State m) :
    Walk m p (2*(m+2)) i j := by
  obtain ⟨a,ha,haw⟩:=directed_diameter_upper m p hp hp1 i (last m)
  obtain ⟨b,hb,hbw⟩:=directed_diameter_upper m p hp hp1 (last m) j
  have h:=Walk.append m p (Walk.append m p haw (terminal_wait m p hp (2*(m+2)-a-b))) hbw
  convert h using 1;omega
theorem power_nonnegative (p:ℝ) (hp:0≤p) (hp1:p≤1) (k:ℕ) (i j:State m) :
    0≤((P m (fun _=>p))^k) i j := by
  induction k generalizing i j with
  | zero =>
    rw [pow_zero,Matrix.one_apply]
    split <;> norm_num
  | succ k ih=>
    rw [pow_succ',Matrix.mul_apply]
    exact Finset.sum_nonneg (fun l _=>mul_nonneg (stochastic_nonnegative m p hp hp1 i l) (ih l j))
theorem walk_power_pos (p:ℝ) (hp:0≤p) (hp1:p≤1) {k:ℕ} {i j:State m} (h:Walk m p k i j) :
    0<((P m (fun _=>p))^k) i j := by
  induction h with
  | nil i=>simp
  | @step k i j l he htail ih =>
    rw [pow_succ',Matrix.mul_apply]
    have hh:=Finset.single_le_sum (f:=fun x=>P m (fun _=>p) i x*((P m (fun _=>p))^k) x l)
      (fun x _=>mul_nonneg (stochastic_nonnegative m p hp hp1 i x) (power_nonnegative m p hp hp1 k x l))
      (Finset.mem_univ j)
    exact (mul_pos he ih).trans_le hh
theorem primitive_matrix (p:ℝ) (hp:0<p) (hp1:p<1) :
    ∀ i j:State m,0<((P m (fun _=>p))^(2*(m+2))) i j :=
  fun i j=>walk_power_pos m p hp.le hp1.le (primitive_walk m p hp hp1 i j)
def Ptwo (p:R) : Matrix (Fin 2) (Fin 2) R :=
    fun i j=>if i=0 then if j=0 then 0 else 1 else if j=0 then 1-p else p
theorem Ptwo_det (p:R) : (1+Ptwo p).det=2*p := by
  rw [Matrix.det_fin_two]
  simp [Ptwo,Matrix.add_apply]
  ring
theorem Ptwo_charpoly [Nontrivial R] (p:R) :
    (Ptwo p).charpoly=(Polynomial.X-1)*(Polynomial.X+1-Polynomial.C p) := by
  rw [Matrix.charpoly_fin_two,Matrix.trace_fin_two,Matrix.det_fin_two]
  simp [Ptwo,Polynomial.C_sub]
  ring
theorem Ptwo_stochastic (p:ℝ) (hp:0<p) (hp2:p≤1/2) :
    (∀ i j,0≤Ptwo p i j)∧(∀ i,∑ j:Fin 2,Ptwo p i j=1)∧
    (∀ i j,0<Ptwo p i j→p≤Ptwo p i j)∧(∃ i j,Ptwo p i j=p) := by
  refine ⟨?_,?_,?_,⟨1,1,by simp [Ptwo]⟩⟩
  · intro i j;fin_cases i <;> fin_cases j <;> simp [Ptwo] <;> linarith
  · intro i;fin_cases i <;> simp [Fin.sum_univ_two,Ptwo]
  · intro i j h;fin_cases i <;> fin_cases j <;> simp [Ptwo] at h ⊢ <;> linarith
theorem Ptwo_primitive (p:ℝ) (hp:0<p) (hp1:p<1) :
    ∀ i j:Fin 2,0<(Ptwo p^2) i j := by
  intro i j
  rw [pow_two,Matrix.mul_apply,Fin.sum_univ_two]
  have hprod:0<p*(1-p):=mul_pos hp (sub_pos.2 hp1)
  fin_cases i <;> fin_cases j <;> simp [Ptwo] <;> nlinarith
end SharpMarkov
#print axioms SharpMarkov.a0_ne_a1
#print axioms SharpMarkov.parity_cases
#print axioms SharpMarkov.reset_sign
#print axioms SharpMarkov.progress_sign
#print axioms SharpMarkov.row_sum
#print axioms SharpMarkov.reset_prefix
#print axioms SharpMarkov.progress_prefix
#print axioms SharpMarkov.last_in_prefix
#print axioms SharpMarkov.zero_cross
#print axioms SharpMarkov.prefix_sign_null
#print axioms SharpMarkov.determinant_zero_when_parameter_zero
#print axioms SharpMarkov.M_update
#print axioms SharpMarkov.M_row_affine
#print axioms SharpMarkov.M_det_affine
#print axioms SharpMarkov.M_det_factor
#print axioms SharpMarkov.det_factor_set
#print axioms SharpMarkov.M_param_one_indifferent
#print axioms SharpMarkov.det_factor_all
#print axioms SharpMarkov.swap0
#print axioms SharpMarkov.swap1
#print axioms SharpMarkov.swap_other
#print axioms SharpMarkov.swap_involutive
#print axioms SharpMarkov.progress_ge
#print axioms SharpMarkov.next_rank_mono
#print axioms SharpMarkov.next_eq_self_iff
#print axioms SharpMarkov.M_all_one
#print axioms SharpMarkov.M_all_one_upper
#print axioms SharpMarkov.det_all_one
#print axioms SharpMarkov.determinant_formula
#print axioms SharpMarkov.determinant_constant
#print axioms SharpMarkov.reset_val_le
#print axioms SharpMarkov.progress_ne_reset
#print axioms SharpMarkov.stochastic_nonnegative
#print axioms SharpMarkov.transition_values
#print axioms SharpMarkov.minimum_transition
#print axioms SharpMarkov.split_left_val
#print axioms SharpMarkov.split_right_val
#print axioms SharpMarkov.P_zero
#print axioms SharpMarkov.p0_blocks
#print axioms SharpMarkov.cycleTwo_charpoly
#print axioms SharpMarkov.p0_charpoly
#print axioms SharpMarkov.rank_zero
#print axioms SharpMarkov.rank_last
#print axioms SharpMarkov.rank_injective
#print axioms SharpMarkov.rank_bound
#print axioms SharpMarkov.next_rank_step
#print axioms SharpMarkov.reset_rank_le1
#print axioms SharpMarkov.next_edge
#print axioms SharpMarkov.reset_edge
#print axioms SharpMarkov.support_rank_step
#print axioms SharpMarkov.Walk.append
#print axioms SharpMarkov.rank_walk_bound
#print axioms SharpMarkov.forward_walk
#print axioms SharpMarkov.directed_diameter_upper
#print axioms SharpMarkov.diameter_witness
#print axioms SharpMarkov.terminal_loop
#print axioms SharpMarkov.terminal_wait
#print axioms SharpMarkov.primitive_walk
#print axioms SharpMarkov.power_nonnegative
#print axioms SharpMarkov.walk_power_pos
#print axioms SharpMarkov.primitive_matrix
#print axioms SharpMarkov.Ptwo_det
#print axioms SharpMarkov.Ptwo_charpoly
#print axioms SharpMarkov.Ptwo_stochastic
#print axioms SharpMarkov.Ptwo_primitive
