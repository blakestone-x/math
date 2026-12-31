import Mitchell.Words
import Mathlib.Data.List.Basic
namespace Mitchell

def pad (P : Params) (m j : ℕ) (w : Word) : Word :=
    List.replicate (j*(P.k^m)) 0 ++ w ++ List.replicate ((P.k-1-j)*(P.k^m)) 0

theorem expand_zero (P : Params) (m j : ℕ) :
    expand (words P m) (List.replicate j 0) = {List.replicate (j*(P.k^m)) 0} := by
  rw [expand_replicate_single _ _ _ _ (words_zero P m),flatten_replicate_constant]

theorem words_one_next (P : Params) (m : ℕ) :
    words P (m+1) 1 = (P.S ×ˢ words P m 1).image (fun p => pad P m p.1 p.2) := by
  ext w
  rw [words,rule_one,Finset.mem_biUnion,Finset.mem_image]
  constructor
  · rintro ⟨u,hu,hw⟩
    rcases Finset.mem_image.mp hu with ⟨j,hj,rfl⟩
    rw [posWord,expand_append,expand_append,expand_zero,expand_zero,expand_singleton] at hw
    rcases mem_join.mp hw with ⟨v,hv,z,hz,rfl⟩
    rcases mem_join.mp hv with ⟨a,ha,b,hb,rfl⟩
    simp only [Finset.mem_singleton] at ha hz
    subst a; subst z
    exact ⟨(j,b),Finset.mem_product.mpr ⟨hj,hb⟩,rfl⟩
  · rintro ⟨⟨j,b⟩,hp,rfl⟩
    rcases Finset.mem_product.mp hp with ⟨hj,hb⟩
    refine ⟨posWord P.k j,Finset.mem_image.mpr ⟨j,hj,rfl⟩,?_⟩
    rw [posWord,expand_append,expand_append,expand_zero,expand_zero,expand_singleton]
    exact mem_join.mpr ⟨List.replicate (j*(P.k^m)) 0++b,
      mem_join.mpr ⟨_,by simp,b,hb,rfl⟩,_,by simp,rfl⟩

theorem words_one_mem1 (P : Params) (m : ℕ) (w : Word) (hw : w ∈ words P m 1) :
    1∈w := by
  induction m generalizing w with
  | zero => simp [words] at hw; subst w; simp
  | succ m ih =>
    rw [words_one_next,Finset.mem_image] at hw
    rcases hw with ⟨⟨j,v⟩,hv,rfl⟩
    have hh := ih v (Finset.mem_product.mp hv).2
    simp [pad,hh]

theorem pad_idx (P : Params) (m j : ℕ) (w : Word) (hw : w ∈ words P m 1) :
    (pad P m j w).idxOf 1 = j*(P.k^m)+w.idxOf 1 := by
  unfold pad
  rw [List.idxOf_append_of_mem (by simp [words_one_mem1 P m w hw]),
    List.idxOf_append_of_notMem (by simp)]
  simp

theorem pad_inj (P : Params) (m : ℕ) :
    Set.InjOn (fun p : ℕ × Word => pad P m p.1 p.2) ↑(P.S ×ˢ words P m 1) := by
  rintro ⟨j,u⟩ hj ⟨k,v⟩ hk he
  rcases Finset.mem_product.mp hj with ⟨_,hu⟩
  rcases Finset.mem_product.mp hk with ⟨_,hv⟩
  have hL : 0 < P.k^m := pow_pos (by have := P.hk; omega) _
  have hiu : u.idxOf 1 < P.k^m := by rw [← words_length P m 1 u hu]; exact List.idxOf_lt_length_of_mem (words_one_mem1 P m u hu)
  have hiv : v.idxOf 1 < P.k^m := by rw [← words_length P m 1 v hv]; exact List.idxOf_lt_length_of_mem (words_one_mem1 P m v hv)
  have heq := congrArg (List.idxOf 1) he
  change (pad P m j u).idxOf 1=(pad P m k v).idxOf 1 at heq
  rw [pad_idx P m j u hu,pad_idx P m k v hv] at heq
  have hjk : j=k := by
    rcases lt_trichotomy j k with h|h|h
    · have hh : (j+1)*(P.k^m) ≤ k*(P.k^m) := Nat.mul_le_mul_right _ (by omega)
      rw [Nat.add_mul,one_mul] at hh; omega
    · exact h
    · have hh : (k+1)*(P.k^m) ≤ j*(P.k^m) := Nat.mul_le_mul_right _ (by omega)
      rw [Nat.add_mul,one_mul] at hh; omega
  subst k
  apply Prod.ext; · rfl
  change pad P m j u=pad P m j v at he
  unfold pad at he
  have hh := (List.append_inj he (by simp [words_length P m 1 u hu,words_length P m 1 v hv])).1
  exact (List.append_inj hh rfl).2

theorem count_one (P : Params) (m : ℕ) : (words P m 1).card=P.S.card^m := by
  induction m with
  | zero => simp [words]
  | succ m ih =>
    rw [words_one_next,Finset.card_image_iff.mpr (pad_inj P m),Finset.card_product,ih,pow_succ,Nat.mul_comm]

theorem count_level_step (P : Params) (m a : ℕ) (h2 : 2≤a) (ha : a≤P.r) :
    (words P (m+1) a).card=(words P m a).card*(words P m (a-1)).card^(P.t a) := by
  rw [words,rule_level P a h2 ha,Finset.singleton_biUnion,
    expand_card _ _ (words_length P m) _]
  simp [List.map_append,List.map_replicate,List.prod_append,List.prod_replicate,words_zero]

def factorT (P : Params) : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | a+2 => P.t (a+2)*factorT P (a+1)

theorem factorT_step (P : Params) (a : ℕ) (ha : 2≤a) :
    factorT P a=P.t a*factorT P (a-1) := by
  rcases a with _|_|a <;> simp_all [factorT]

theorem count_formula (P : Params) (m a : ℕ) (h1 : 1≤a) (ha : a≤P.r) :
    (words P m a).card = P.S.card^(factorT P a * m.choose a) := by
  induction m generalizing a with
  | zero =>
    have hz : (0:ℕ).choose a=0 := Nat.choose_eq_zero_of_lt (by omega)
    simp [words,hz]
  | succ m ih =>
    by_cases h : a=1
    · subst a; simp [count_one,factorT]
    · have h2 : 2≤a := by omega
      rw [count_level_step P m a h2 ha,ih a h1 ha,ih (a-1) (by omega) (by omega),
        ← pow_mul,← pow_add]
      congr 1
      have hc : (m+1).choose a=m.choose (a-1)+m.choose a := by
        cases a with
        | zero => omega
        | succ a => exact Nat.choose_succ_succ _ _
      rw [hc,Nat.mul_add]
      rw [factorT_step P a h2]
      ring

end Mitchell

#print axioms Mitchell.expand_zero
#print axioms Mitchell.words_one_next
#print axioms Mitchell.words_one_mem1
#print axioms Mitchell.pad_idx
#print axioms Mitchell.pad_inj
#print axioms Mitchell.count_one
#print axioms Mitchell.count_level_step
#print axioms Mitchell.factorT_step
#print axioms Mitchell.count_formula
