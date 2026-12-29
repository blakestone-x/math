import Mathlib.Tactic
open Finset
namespace ChainClosure
def pre (n : ℕ) (S : Finset ℕ) : Finset ℕ :=
  (range n).filter (fun y => ∃ x∈S,y ≤ x)
def suf (n : ℕ) (S : Finset ℕ) : Finset ℕ :=
  (range n).filter (fun y => ∃ x∈S,x ≤ y)
theorem pre_eq (n : ℕ) (S : Finset ℕ) (hS : S⊆range n) (hn : S.Nonempty) :
    pre n S=range (S.max' hn+1) := by
  ext y
  have hmax := mem_range.mp (hS (max'_mem S hn))
  constructor
  · intro hy
    obtain ⟨x,hx,hxy⟩ := (mem_filter.mp hy).2
    exact mem_range.mpr (by have := le_max' S x hx; omega)
  · intro hy
    have hy' := mem_range.mp hy
    exact mem_filter.mpr ⟨mem_range.mpr (by omega),⟨_,max'_mem S hn,by omega⟩⟩
theorem suf_eq (n : ℕ) (S : Finset ℕ) (hn : S.Nonempty) :
    suf n S=Ico (S.min' hn) n := by
  ext y
  constructor
  · intro hy
    obtain ⟨x,hx,hxy⟩ := (mem_filter.mp hy).2
    exact mem_Ico.mpr ⟨le_trans (min'_le S x hx) hxy,mem_range.mp (mem_filter.mp hy).1⟩
  · intro hy
    exact mem_filter.mpr ⟨mem_range.mpr (mem_Ico.mp hy).2,⟨_,min'_mem S hn,(mem_Ico.mp hy).1⟩⟩
theorem pre_card_ge (n : ℕ) (S : Finset ℕ) (hS : S⊆range n) :
    S.card≤(pre n S).card := by
  apply card_le_card
  intro x hx
  exact mem_filter.mpr ⟨hS hx,⟨x,hx,le_rfl⟩⟩
theorem suf_card_ge (n : ℕ) (S : Finset ℕ) (hS : S⊆range n) :
    S.card≤(suf n S).card := by
  apply card_le_card
  intro x hx
  exact mem_filter.mpr ⟨hS hx,⟨x,hx,le_rfl⟩⟩
theorem pre_suf_same (n : ℕ) (S : Finset ℕ) (hS : S⊆range n) (hn : S.Nonempty) :
    n+S.card≤(pre n S).card+(suf n S).card := by
  rw [pre_eq n S hS hn,suf_eq n S hn,card_range,Nat.card_Ico]
  have hlow := mem_range.mp (hS (min'_mem S hn))
  have hsub : S⊆Ico (S.min' hn) (S.max' hn+1) := by
    intro x hx
    exact mem_Ico.mpr ⟨min'_le S x hx,by have := le_max' S x hx; omega⟩
  have hcard := card_le_card hsub
  rw [Nat.card_Ico] at hcard
  have hminmax := min'_le S (S.max' hn) (max'_mem S hn)
  omega
theorem opposite_union (n : ℕ) (S T : Finset ℕ) (hS : S⊆range n) (hT : T⊆range n)
    (hs : S.Nonempty) (ht : T.Nonempty) (hST : S.card+T.card≤n) :
    S.card+T.card≤(suf n S ∪ pre n T).card := by
  rw [suf_eq n S hs,pre_eq n T hT ht]
  by_cases h : S.min' hs≤T.max' ht+1
  · have he : Ico (S.min' hs) n ∪ range (T.max' ht+1)=range n := by
      ext y
      simp only [mem_union,mem_Ico,mem_range]
      have hmax := mem_range.mp (hT (max'_mem T ht))
      omega
    rw [he,card_range]
    exact hST
  · have hd : Disjoint (Ico (S.min' hs) n) (range (T.max' ht+1)) := by
      apply disjoint_left.mpr
      intro x hx hy
      have hx' := mem_Ico.mp hx
      have hy' := mem_range.mp hy
      omega
    rw [card_union_of_disjoint hd]
    have h1 := suf_card_ge n S hS
    have h2 := pre_card_ge n T hT
    rw [suf_eq n S hs] at h1
    rw [pre_eq n T hT ht] at h2
    omega
def whole (n : ℕ) (S extra : Finset ℕ) := if S.Nonempty then range n else extra
def closure3 (n : ℕ) (A B D : Finset ℕ) : ℕ :=
  (whole n A (pre n B ∪ pre n D)).card+
  (whole n B (suf n A ∪ pre n D)).card+
  (whole n D (suf n A ∪ suf n B)).card
theorem lower3 (n : ℕ) (A B D : Finset ℕ)
    (hA : A⊆range n) (hB : B⊆range n) (hD : D⊆range n)
    (ht : 0<A.card+B.card+D.card) (htn : A.card+B.card+D.card≤n) :
    min (n+2*(A.card+B.card+D.card)) (2*n+(A.card+B.card+D.card+1)/2) ≤
       closure3 n A B D := by
  have ha := suf_card_ge n A hA
  have hb := suf_card_ge n B hB
  have hbp := pre_card_ge n B hB
  have hd := pre_card_ge n D hD
  by_cases a : A.Nonempty <;> by_cases b : B.Nonempty <;> by_cases d : D.Nonempty
  · simp [closure3,whole,a,b,d]
    right
    omega
  · have de := not_nonempty_iff_eq_empty.mp d
    have he : (suf n A).card≤(suf n A ∪ suf n B).card := card_le_card subset_union_left
    have he' : (suf n B).card≤(suf n A ∪ suf n B).card := card_le_card subset_union_right
    subst D
    simp [closure3,whole,a,b,pre,suf] at *
    right
    omega
  · have be := not_nonempty_iff_eq_empty.mp b
    have he := opposite_union n A D hA hD a d (by simp [be] at htn; exact htn)
    subst B
    simp [closure3,whole,a,d,pre,suf] at *
    right
    omega
  · have be := not_nonempty_iff_eq_empty.mp b
    have de := not_nonempty_iff_eq_empty.mp d
    subst B; subst D
    simp [closure3,whole,a,pre,suf] at *
    left
    omega
  · have ae := not_nonempty_iff_eq_empty.mp a
    have he : (pre n B).card≤(pre n B ∪ pre n D).card := card_le_card subset_union_left
    have he' : (pre n D).card≤(pre n B ∪ pre n D).card := card_le_card subset_union_right
    subst A
    simp [closure3,whole,b,d,pre,suf] at *
    right
    omega
  · have ae := not_nonempty_iff_eq_empty.mp a
    have de := not_nonempty_iff_eq_empty.mp d
    have he := pre_suf_same n B hB b
    subst A; subst D
    simp [closure3,whole,b,pre,suf] at *
    right
    omega
  · have ae := not_nonempty_iff_eq_empty.mp a
    have be := not_nonempty_iff_eq_empty.mp b
    subst A; subst B
    simp [closure3,whole,d,pre,suf] at *
    left
    omega
  · simp [not_nonempty_iff_eq_empty.mp a,not_nonempty_iff_eq_empty.mp b,not_nonempty_iff_eq_empty.mp d] at ht
theorem top_suffix (n t : ℕ) (_ht : 0<t) (_htn : t≤n) :
    suf n (Ico (n-t) n)=Ico (n-t) n := by
  ext y
  simp only [suf,mem_filter,mem_range,mem_Ico]
  constructor
  · intro h
    obtain ⟨x,hx,hxy⟩ := h.2
    omega
  · intro h
    exact ⟨h.2,⟨y,h,le_rfl⟩⟩
theorem top_nonempty (n t : ℕ) (ht : 0<t) (htn : t≤n) : (Ico (n-t) n).Nonempty :=
  ⟨n-t,mem_Ico.mpr ⟨le_rfl,by omega⟩⟩
theorem single_top_witness (n t : ℕ) (ht : 0<t) (htn : t≤n) :
    closure3 n (Ico (n-t) n) ∅ ∅ = n+2*t := by
  have hn := top_nonempty n t ht htn
  simp [closure3,whole,hn,suf,pre]
  have he : ((range n).filter (fun y => ∃ x∈Ico (n-t) n,x ≤ y))=Ico (n-t) n :=
    top_suffix n t ht htn
  rw [he,Nat.card_Ico]
  omega
theorem adjacent_top_witness (n t : ℕ) (ht : 2≤t) (htn : t≤n) :
    closure3 n (Ico (n-t/2) n) (Ico (n-(t+1)/2) n) ∅ = 2*n+(t+1)/2 := by
  have h1 : 0<t/2 := by omega
  have h2 : 0<(t+1)/2 := by omega
  have h1n : t/2≤n := by omega
  have h2n : (t+1)/2≤n := by omega
  have hn1 := top_nonempty n (t/2) h1 h1n
  have hn2 := top_nonempty n ((t+1)/2) h2 h2n
  simp [closure3,whole,hn1,hn2]
  rw [top_suffix n (t/2) h1 h1n,top_suffix n ((t+1)/2) h2 h2n]
  have hsub : Ico (n-t/2) n⊆Ico (n-(t+1)/2) n := by
    intro y hy
    have hy' := mem_Ico.mp hy
    exact mem_Ico.mpr ⟨by omega,hy'.2⟩
  rw [union_eq_right.mpr hsub,Nat.card_Ico]
  omega
theorem exact_min3 (n t : ℕ) (hn : 6≤n) (ht : 0<t) (htn : t≤n) :
    ∃ A B D : Finset ℕ, A⊆range n ∧ B⊆range n ∧ D⊆range n ∧
      A.card+B.card+D.card=t ∧ closure3 n A B D=min (n+2*t) (2*n+(t+1)/2) := by
  by_cases h : n+2*t≤2*n+(t+1)/2
  · refine ⟨Ico (n-t) n,∅,∅,?_,empty_subset _,empty_subset _,?_,?_⟩
    · intro x hx
      exact mem_range.mpr (mem_Ico.mp hx).2
    · simp; omega
    · rw [single_top_witness n t ht htn,min_eq_left h]
  · have ht2 : 2≤t := by omega
    refine ⟨Ico (n-t/2) n,Ico (n-(t+1)/2) n,∅,?_,?_,empty_subset _,?_,?_⟩
    · intro x hx
      exact mem_range.mpr (mem_Ico.mp hx).2
    · intro x hx
      exact mem_range.mpr (mem_Ico.mp hx).2
    · simp; omega
    · rw [adjacent_top_witness n t ht2 htn,min_eq_right (by omega)]
theorem non_extreme_bound (n : ℕ) (A B D : Finset ℕ)
    (hA : A⊆range n) (hB : B⊆range n) (hD : D⊆range n)
    (ht : 0<A.card+B.card+D.card) (htn : A.card+B.card+D.card≤n)
    (h : B.Nonempty ∨ A.Nonempty ∧ D.Nonempty) :
    2*n+(A.card+B.card+D.card+1)/2≤closure3 n A B D := by
  have ha := suf_card_ge n A hA
  have hb := suf_card_ge n B hB
  have hbp := pre_card_ge n B hB
  have hd := pre_card_ge n D hD
  by_cases a : A.Nonempty <;> by_cases b : B.Nonempty <;> by_cases d : D.Nonempty
  · simp [closure3,whole,a,b,d]
    omega
  · have de := not_nonempty_iff_eq_empty.mp d
    have he : (suf n A).card≤(suf n A ∪ suf n B).card := card_le_card subset_union_left
    have he' : (suf n B).card≤(suf n A ∪ suf n B).card := card_le_card subset_union_right
    subst D
    simp [closure3,whole,a,b,pre,suf] at *
    omega
  · have be := not_nonempty_iff_eq_empty.mp b
    have he := opposite_union n A D hA hD a d (by simp [be] at htn; exact htn)
    subst B
    simp [closure3,whole,a,d,pre,suf] at *
    omega
  · simp [b,d] at h
  · have ae := not_nonempty_iff_eq_empty.mp a
    have he : (pre n B).card≤(pre n B ∪ pre n D).card := card_le_card subset_union_left
    have he' : (pre n D).card≤(pre n B ∪ pre n D).card := card_le_card subset_union_right
    subst A
    simp [closure3,whole,b,d,pre,suf] at *
    omega
  · have ae := not_nonempty_iff_eq_empty.mp a
    have de := not_nonempty_iff_eq_empty.mp d
    have he := pre_suf_same n B hB b
    subst A; subst D
    simp [closure3,whole,b,pre,suf] at *
    omega
  · simp [a,b] at h
  · simp [a,b] at h
theorem extreme_A_extension_bound (n : ℕ) (A B D : Finset ℕ)
    (hA : A⊆range n) (a : A.Nonempty) (h : B.Nonempty ∨ D.Nonempty) :
    2*n+A.card≤closure3 n A B D := by
  have ha := suf_card_ge n A hA
  have han : A.card≤n := by simpa using card_le_card hA
  rcases h with b|d
  · by_cases d : D.Nonempty
    · simp [closure3,whole,a,b,d]; omega
    · have he : (suf n A).card≤(suf n A ∪ suf n B).card := card_le_card subset_union_left
      simp [closure3,whole,a,b,d]; omega
  · by_cases b : B.Nonempty
    · simp [closure3,whole,a,b,d]; omega
    · have he : (suf n A).card≤(suf n A ∪ pre n D).card := card_le_card subset_union_left
      simp [closure3,whole,a,b,d]; omega
theorem extreme_D_extension_bound (n : ℕ) (A B D : Finset ℕ)
    (hD : D⊆range n) (d : D.Nonempty) (h : A.Nonempty ∨ B.Nonempty) :
    2*n+D.card≤closure3 n A B D := by
  have hd := pre_card_ge n D hD
  have hdn : D.card≤n := by simpa using card_le_card hD
  rcases h with a|b
  · by_cases b : B.Nonempty
    · simp [closure3,whole,a,b,d]; omega
    · have he : (pre n D).card≤(suf n A ∪ pre n D).card := card_le_card subset_union_right
      simp [closure3,whole,a,b,d]; omega
  · by_cases a : A.Nonempty
    · simp [closure3,whole,a,b,d]; omega
    · have he : (pre n D).card≤(pre n B ∪ pre n D).card := card_le_card subset_union_right
      simp [closure3,whole,a,b,d]; omega
theorem threshold3 (n : ℕ) (hn : 6≤n) :
    let t := (2*n+1)/3
    4≤t ∧ t+1≤n ∧
    n+2*(t-1)<2*n+t/2 ∧ n+2*t≤2*n+(t+1)/2 ∧
    2*n+(t+2)/2<n+2*(t+1) ∧ (t+1)/2<t-1 ∧ (t+2)/2<t := by
  dsimp
  omega
theorem force_extreme (n : ℕ) (A B D : Finset ℕ)
    (hA : A⊆range n) (hB : B⊆range n) (hD : D⊆range n)
    (ht : 0<A.card+B.card+D.card) (htn : A.card+B.card+D.card≤n)
    (h : closure3 n A B D<2*n+(A.card+B.card+D.card+1)/2) :
    (A.Nonempty ∧ B=∅ ∧ D=∅) ∨ (D.Nonempty ∧ A=∅ ∧ B=∅) := by
  have hn : ¬(B.Nonempty ∨ A.Nonempty ∧ D.Nonempty) := by
    intro hb
    exact (not_lt_of_ge (non_extreme_bound n A B D hA hB hD ht htn hb)) h
  have be : B=∅ := not_nonempty_iff_eq_empty.mp (fun hb => hn (Or.inl hb))
  by_cases a : A.Nonempty
  · exact Or.inl ⟨a,be,not_nonempty_iff_eq_empty.mp (fun d => hn (Or.inr ⟨a,d⟩))⟩
  · have ae := not_nonempty_iff_eq_empty.mp a
    have d : D.Nonempty := by
      apply card_pos.mp
      simpa [ae,be] using ht
    exact Or.inr ⟨d,ae,be⟩
theorem only_A_lower (n : ℕ) (A : Finset ℕ) (hA : A⊆range n) (ha : A.Nonempty) :
    n+2*A.card≤closure3 n A ∅ ∅ := by
  have h := suf_card_ge n A hA
  simp [closure3,whole,ha,pre,suf] at *
  omega
theorem only_D_lower (n : ℕ) (D : Finset ℕ) (hD : D⊆range n) (hd : D.Nonempty) :
    n+2*D.card≤closure3 n ∅ ∅ D := by
  have h := pre_card_ge n D hD
  simp [closure3,whole,hd,pre,suf] at *
  omega
theorem no_nested3 (n : ℕ) (hn : 6≤n)
    (A B D : ℕ → Finset ℕ)
    (hA : ∀ t, A t⊆range n) (hB : ∀ t, B t⊆range n) (hD : ∀ t, D t⊆range n)
    (hsize : ∀ t≤n, (A t).card+(B t).card+(D t).card=t)
    (hopt : ∀ t≤n, closure3 n (A t) (B t) (D t)=min (n+2*t) (2*n+(t+1)/2))
    (hAn : ∀ t, A t⊆A (t+1)) (_hBn : ∀ t, B t⊆B (t+1)) (hDn : ∀ t,D t⊆D (t+1)) :
    False := by
  let t := (2*n+1)/3
  have h := threshold3 n hn
  change 4≤t ∧ t+1≤n ∧ n+2*(t-1)<2*n+t/2 ∧ n+2*t≤2*n+(t+1)/2 ∧
    2*n+(t+2)/2<n+2*(t+1) ∧ (t+1)/2<t-1 ∧ (t+2)/2<t at h
  rcases h with ⟨h4,htn,hbefore,htie,hafter,hgap,hgap'⟩
  have hs0 := hsize (t-1) (by omega)
  have hs1 := hsize t (by omega)
  have hs2 := hsize (t+1) htn
  have ho0 := hopt (t-1) (by omega)
  have ho1 := hopt t (by omega)
  have ho2 := hopt (t+1) htn
  rw [min_eq_left (by omega)] at ho0
  rw [min_eq_left htie] at ho1
  rw [min_eq_right (by omega)] at ho2
  have he := force_extreme n (A (t-1)) (B (t-1)) (D (t-1))
    (hA _) (hB _) (hD _) (by omega) (by omega) (by omega)
  have ha0 : A (t-1)⊆A t := by simpa [show t-1+1=t by omega] using hAn (t-1)
  have hd0 : D (t-1)⊆D t := by simpa [show t-1+1=t by omega] using hDn (t-1)
  rcases he with ⟨ha,be,de⟩|⟨hd,ae,be⟩
  · have hcard : (A (t-1)).card=t-1 := by simp [be,de] at hs0; exact hs0
    have hcard1 := card_le_card ha0
    have ha1 := ha.mono ha0
    have hn1 : ¬(B t).Nonempty ∧ ¬(D t).Nonempty := by
      have hcontra : ¬((B t).Nonempty ∨ (D t).Nonempty) := by
        intro hx
        have hb := extreme_A_extension_bound n (A t) (B t) (D t) (hA _) ha1 hx
        omega
      exact ⟨fun hb => hcontra (Or.inl hb),fun hd => hcontra (Or.inr hd)⟩
    have hc1 : (A t).card=t := by
      simp [not_nonempty_iff_eq_empty.mp hn1.1,not_nonempty_iff_eq_empty.mp hn1.2] at hs1
      exact hs1
    have hcard2 := card_le_card (hAn t)
    have ha2 := ha1.mono (hAn t)
    by_cases hx : (B (t+1)).Nonempty ∨ (D (t+1)).Nonempty
    · have hb := extreme_A_extension_bound n _ _ _ (hA _) ha2 hx
      omega
    · have be2 : B (t+1)=∅ := not_nonempty_iff_eq_empty.mp (fun hb => hx (Or.inl hb))
      have de2 : D (t+1)=∅ := not_nonempty_iff_eq_empty.mp (fun hd => hx (Or.inr hd))
      have hb := only_A_lower n (A (t+1)) (hA _) ha2
      rw [be2,de2] at ho2 hs2
      simp at hs2
      omega
  · have hcard : (D (t-1)).card=t-1 := by simp [ae,be] at hs0; exact hs0
    have hcard1 := card_le_card hd0
    have hd1 := hd.mono hd0
    have hn1 : ¬(A t).Nonempty ∧ ¬(B t).Nonempty := by
      have hcontra : ¬((A t).Nonempty ∨ (B t).Nonempty) := by
        intro hx
        have hb := extreme_D_extension_bound n (A t) (B t) (D t) (hD _) hd1 hx
        omega
      exact ⟨fun ha => hcontra (Or.inl ha),fun hb => hcontra (Or.inr hb)⟩
    have hc1 : (D t).card=t := by
      simp [not_nonempty_iff_eq_empty.mp hn1.1,not_nonempty_iff_eq_empty.mp hn1.2] at hs1
      exact hs1
    have hcard2 := card_le_card (hDn t)
    have hd2 := hd1.mono (hDn t)
    by_cases hx : (A (t+1)).Nonempty ∨ (B (t+1)).Nonempty
    · have hb := extreme_D_extension_bound n _ _ _ (hD _) hd2 hx
      omega
    · have ae2 : A (t+1)=∅ := not_nonempty_iff_eq_empty.mp (fun ha => hx (Or.inl ha))
      have be2 : B (t+1)=∅ := not_nonempty_iff_eq_empty.mp (fun hb => hx (Or.inr hb))
      have hb := only_D_lower n (D (t+1)) (hD _) hd2
      rw [ae2,be2] at ho2 hs2
      simp at hs2
      omega
def selected (A B D : Finset ℕ) (i : Fin 3) : Finset ℕ :=
  if i=0 then A else if i=1 then B else D
def actualRow (n : ℕ) (A B D : Finset ℕ) (i : Fin 3) : Finset ℕ :=
  (range n).filter (fun y => ∃ j : Fin 3, ∃ x∈selected A B D j,
    (i ≤ j ∧ y ≤ x) ∨ (j ≤ i ∧ x ≤ y))
theorem actualRow0 (n : ℕ) (A B D : Finset ℕ) :
    actualRow n A B D 0 = whole n A (pre n B ∪ pre n D) := by
  ext y
  simp only [actualRow,mem_filter,Fin.exists_fin_succ,selected]
  by_cases a : A.Nonempty
  · obtain ⟨x,hx⟩ := a
    simp [whole,show A.Nonempty from ⟨x,hx⟩]
    exact fun h => Or.inl ⟨x,hx,le_total y x⟩
  · have ae := not_nonempty_iff_eq_empty.mp a
    subst A
    simp [whole,pre]
    constructor
    · rintro ⟨hy,hb|hd⟩
      · exact Or.inl ⟨hy,hb⟩
      · exact Or.inr ⟨hy,hd⟩
    · rintro (⟨hy,hb⟩|⟨hy,hd⟩)
      · exact ⟨hy,Or.inl hb⟩
      · exact ⟨hy,Or.inr hd⟩
theorem actualRow1 (n : ℕ) (A B D : Finset ℕ) :
    actualRow n A B D 1 = whole n B (suf n A ∪ pre n D) := by
  ext y
  by_cases b : B.Nonempty
  · obtain ⟨x,hx⟩ := b
    simp [actualRow,Fin.exists_fin_succ,selected,whole,show B.Nonempty from ⟨x,hx⟩]
    exact fun h => Or.inr (Or.inl ⟨x,hx,le_total y x⟩)
  · have be := not_nonempty_iff_eq_empty.mp b
    subst B
    simp [actualRow,Fin.exists_fin_succ,selected,whole,pre,suf]
    constructor
    · rintro ⟨hy,ha|hd⟩
      · exact Or.inl ⟨hy,ha⟩
      · exact Or.inr ⟨hy,hd⟩
    · rintro (⟨hy,ha⟩|⟨hy,hd⟩)
      · exact ⟨hy,Or.inl ha⟩
      · exact ⟨hy,Or.inr hd⟩
theorem actualRow2 (n : ℕ) (A B D : Finset ℕ) :
    actualRow n A B D 2 = whole n D (suf n A ∪ suf n B) := by
  ext y
  by_cases d : D.Nonempty
  · obtain ⟨x,hx⟩ := d
    simp [actualRow,Fin.exists_fin_succ,selected,whole,show D.Nonempty from ⟨x,hx⟩]
    exact fun h => Or.inr (Or.inr ⟨x,hx,le_total y x⟩)
  · have de := not_nonempty_iff_eq_empty.mp d
    subst D
    simp [actualRow,Fin.exists_fin_succ,selected,whole,suf]
    constructor
    · rintro ⟨hy,ha|hb⟩
      · exact Or.inl ⟨hy,ha⟩
      · exact Or.inr ⟨hy,hb⟩
    · rintro (⟨hy,ha⟩|⟨hy,hb⟩)
      · exact ⟨hy,Or.inl ha⟩
      · exact ⟨hy,Or.inr hb⟩
theorem actualClosure_eq (n : ℕ) (A B D : Finset ℕ) :
    (∑ i : Fin 3,(actualRow n A B D i).card)=closure3 n A B D := by
  rw [Fin.sum_univ_three,actualRow0,actualRow1,actualRow2]
  rfl
end ChainClosure
#print axioms ChainClosure.pre_eq
#print axioms ChainClosure.suf_eq
#print axioms ChainClosure.pre_card_ge
#print axioms ChainClosure.suf_card_ge
#print axioms ChainClosure.pre_suf_same
#print axioms ChainClosure.opposite_union
#print axioms ChainClosure.lower3
#print axioms ChainClosure.top_suffix
#print axioms ChainClosure.top_nonempty
#print axioms ChainClosure.single_top_witness
#print axioms ChainClosure.adjacent_top_witness
#print axioms ChainClosure.exact_min3
#print axioms ChainClosure.non_extreme_bound
#print axioms ChainClosure.extreme_A_extension_bound
#print axioms ChainClosure.extreme_D_extension_bound
#print axioms ChainClosure.threshold3
#print axioms ChainClosure.force_extreme
#print axioms ChainClosure.only_A_lower
#print axioms ChainClosure.only_D_lower
#print axioms ChainClosure.no_nested3
#print axioms ChainClosure.actualRow0
#print axioms ChainClosure.actualRow1
#print axioms ChainClosure.actualRow2
#print axioms ChainClosure.actualClosure_eq
