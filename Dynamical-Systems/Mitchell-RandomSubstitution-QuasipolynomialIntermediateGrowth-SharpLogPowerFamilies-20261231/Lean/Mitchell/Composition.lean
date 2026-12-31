import Mitchell.ActualLanguage
namespace Mitchell

theorem expand_composition (F G : ℕ → Finset Word) (u : Word) :
    (expand G u).biUnion (expand F) = expand (fun a => (G a).biUnion (expand F)) u := by
  induction u with
  | nil => simp [expand]
  | cons a u ih =>
    ext w
    simp only [expand,Finset.mem_biUnion,mem_join]
    constructor
    · rintro ⟨z,⟨v,hv,y,hy,rfl⟩,hw⟩
      rw [expand_append] at hw
      rcases mem_join.mp hw with ⟨l,hl,r,hr,rfl⟩
      exact ⟨l,⟨v,hv,hl⟩,r,by rw [← ih]; exact Finset.mem_biUnion.mpr ⟨y,hy,hr⟩,rfl⟩
    · rintro ⟨l,⟨v,hv,hl⟩,r,hr,rfl⟩
      rw [← ih] at hr
      rcases Finset.mem_biUnion.mp hr with ⟨y,hy,hry⟩
      exact ⟨v++y,⟨v,hv,y,hy,rfl⟩,by rw [expand_append]; exact mem_join.mpr ⟨l,hl,r,hry,rfl⟩⟩

theorem words_add (P : Params) (l m a : ℕ) :
    words P (l+m) a = (words P l a).biUnion (expand (words P m)) := by
  induction l generalizing a with
  | zero => simp [words,expand_singleton]
  | succ l ih =>
    rw [show l+1+m=l+m+1 by omega,words,words]
    ext w
    simp only [Finset.mem_biUnion]
    constructor
    · rintro ⟨u,hu,hw⟩
      have he : expand (words P (l+m)) u = (expand (words P l) u).biUnion (expand (words P m)) := by
        rw [expand_composition]; congr 1; funext a; exact ih a
      rw [he] at hw
      rcases Finset.mem_biUnion.mp hw with ⟨v,hv,hw⟩
      exact ⟨v,⟨u,hu,hv⟩,hw⟩
    · rintro ⟨v,⟨u,hu,hv⟩,hw⟩
      have he : expand (words P (l+m)) u = (expand (words P l) u).biUnion (expand (words P m)) := by
        rw [expand_composition]; congr 1; funext a; exact ih a
      exact ⟨u,hu,by rw [he]; exact Finset.mem_biUnion.mpr ⟨v,hv,hw⟩⟩

theorem expand_letters (F : ℕ→Finset Word) (u w : Word) (hw : w∈expand F u)
    (b : ℕ) (hb : b∈w) : ∃ a∈u, ∃ v∈F a, b∈v := by
  induction u generalizing w with
  | nil => simp [expand] at hw; subst w; simp at hb
  | cons a u ih =>
    rcases mem_join.mp hw with ⟨l,hl,r,hr,rfl⟩
    rcases List.mem_append.mp hb with h|h
    · exact ⟨a,by simp,l,hl,h⟩
    · rcases ih r hr h with ⟨c,hc,v,hv,hb⟩
      exact ⟨c,by simp [hc],v,hv,hb⟩

theorem rule_letters (P : Params) (a : ℕ) (u : Word) (hu : u∈rule P a)
    (ha : a≤P.r+1) (b : ℕ) (hb : b∈u) : b≤P.r := by
  unfold rule at hu
  split at hu
  · simp at hu; subst u; simp at hb; rcases hb with ⟨_,rfl⟩; omega
  · split at hu
    · rcases Finset.mem_image.mp hu with ⟨j,hj,rfl⟩
      simp [posWord] at hb
      have hr := P.hr
      rcases hb with h|h|h
      · omega
      · omega
      · omega
    · split at hu
      · simp at hu; subst u
        simp at hb
        rcases hb with h|h|h <;> omega
      · simp at hu; subst u
        simp at hb
        rcases hb with h|h|h <;> omega

theorem words_letters (P : Params) (m a : ℕ) (w : Word) (hw : w∈words P m a)
    (ha : a≤P.r+1) (b : ℕ) (hb : b∈w) : b≤P.r+1 := by
  induction m generalizing a w with
  | zero => simp [words] at hw; subst w; simp at hb; omega
  | succ m ih =>
    rcases Finset.mem_biUnion.mp hw with ⟨u,hu,hw⟩
    rcases expand_letters (words P m) u w hw b hb with ⟨c,hc,v,hv,hb⟩
    exact ih c v hv (by have := rule_letters P a u hu ha c hc; omega) hb

theorem words_positive_letters (P : Params) (m a : ℕ) (w : Word)
    (hw : w∈words P (m+1) a) (ha : a≤P.r+1) (b : ℕ) (hb : b∈w) : b≤P.r := by
  induction m generalizing a w with
  | zero =>
    have he : words P 1 a = rule P a := by
      rw [words]; ext u; simp only [Finset.mem_biUnion]
      have hsingle : ∀ v : Word, expand (words P 0) v={v} := by
        intro v; induction v with
        | nil => rfl
        | cons c v ih => rw [expand,words,ih]; ext z; simp [mem_join,eq_comm]
      simp only [hsingle,Finset.mem_singleton]
      constructor
      · rintro ⟨v,hv,rfl⟩; exact hv
      · intro h; exact ⟨u,h,rfl⟩
    rw [he] at hw
    exact rule_letters P a w hw ha b hb
  | succ m ih =>
    rcases Finset.mem_biUnion.mp hw with ⟨u,hu,hw⟩
    rcases expand_letters (words P (m+1)) u w hw b hb with ⟨c,hc,v,hv,hb⟩
    exact ih c v hv (by have := rule_letters P a u hu ha c hc; omega) hb

theorem rule_top (P : Params) (a : ℕ) (u : Word) (hu : u∈rule P a)
    (ha : a≤P.r+1) : u.count P.r ≤ (if a=P.r ∨ a=P.r+1 then 1 else 0) := by
  have hr := P.hr
  have h0 : 0≠P.r := by omega
  have h1 : 1≠P.r := by omega
  unfold rule at hu
  split at hu
  · rename_i h; subst a
    simp at hu; subst u
    simp [List.count_replicate,h0]
  · split at hu
    · rename_i h; subst a
      rcases Finset.mem_image.mp hu with ⟨j,hj,rfl⟩
      simp [posWord,List.count_append,List.count_replicate,h0,h1]
    · split at hu
      · rename_i h; subst a; simp at hu; subst u
        simp only [List.count_cons,List.count_replicate,beq_iff_eq,if_pos,if_neg h0]
        simp
      · rename_i hzero hone hd
        simp at hu; subst u
        have ham : a-1≠P.r := by omega
        by_cases h : a=P.r
        · simp only [List.count_cons,List.count_append,List.count_replicate,beq_iff_eq,h,if_pos,h0]
          simp [show P.r-1≠P.r by omega]
        · simp only [List.count_cons,List.count_append,List.count_replicate,beq_iff_eq,if_neg h,if_neg ham,if_neg h0]
          simp [h,hd]

theorem expand_top_bound (P : Params) (F : ℕ→Finset Word) (u w : Word) (hw : w∈expand F u)
    (hu : ∀ a∈u, a≤P.r)
    (hF : ∀ a : ℕ, a≤P.r → ∀ v∈F a, v.count P.r≤(if a=P.r then 1 else 0)) :
    w.count P.r≤u.count P.r := by
  induction u generalizing w with
  | nil => simp [expand] at hw; subst w; simp
  | cons a u ih =>
    rcases mem_join.mp hw with ⟨l,hl,r,hr,rfl⟩
    have h1 := hF a (hu a (by simp)) l hl
    have h2 := ih r hr (fun a ha => hu a (by simp [ha]))
    rw [List.count_append]
    by_cases h : a=P.r
    · subst a; simp at h1 ⊢; omega
    · simp [h] at h1 ⊢; omega

theorem words_top (P : Params) (m a : ℕ) (w : Word) (hw : w∈words P m a)
    (ha : a≤P.r) : w.count P.r ≤ (if a=P.r then 1 else 0) := by
  induction m generalizing a w with
  | zero => simp [words] at hw; subst w; by_cases h : a=P.r <;> simp [h]
  | succ m ih =>
    rcases Finset.mem_biUnion.mp hw with ⟨u,hu,hw⟩
    have h1 := expand_top_bound P (words P m) u w hw (fun b hb => rule_letters P a u hu (by omega) b hb) (fun a ha v hv => ih a v hv ha)
    have h2 := rule_top P a u hu (by omega)
    have hne : a≠P.r+1 := by omega
    simpa [hne] using h1.trans h2

theorem words_positive_top (P : Params) (m a : ℕ) (w : Word)
    (hw : w∈words P (m+1) a) (ha : a≤P.r+1) : w.count P.r≤1 := by
  rcases Finset.mem_biUnion.mp hw with ⟨u,hu,hw⟩
  have h1 := expand_top_bound P (words P m) u w hw (fun b hb => rule_letters P a u hu ha b hb) (fun a ha w hw => words_top P m a w hw ha)
  have h2 := rule_top P a u hu ha
  split at h2 <;> omega

end Mitchell

#print axioms Mitchell.expand_composition
#print axioms Mitchell.words_add
#print axioms Mitchell.expand_letters
#print axioms Mitchell.rule_letters
#print axioms Mitchell.words_letters
#print axioms Mitchell.words_positive_letters
#print axioms Mitchell.rule_top
#print axioms Mitchell.expand_top_bound
#print axioms Mitchell.words_top
#print axioms Mitchell.words_positive_top
