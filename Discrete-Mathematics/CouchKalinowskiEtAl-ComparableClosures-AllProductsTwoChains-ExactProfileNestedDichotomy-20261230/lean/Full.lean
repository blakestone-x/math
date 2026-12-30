import Mathlib.Tactic
open Finset
namespace ComparableGrid
abbrev Grid (a b : ℕ) := Fin a × Fin b

def compClosure {a b : ℕ} (F : Finset (Grid a b)) : Finset (Grid a b) :=
  univ.filter (fun p => ∃ q ∈ F, (p.1 ≤ q.1 ∧ p.2 ≤ q.2) ∨ (q.1 ≤ p.1 ∧ q.2 ≤ p.2))

def rows {a b : ℕ} (F : Finset (Grid a b)) : Finset (Fin a) := F.image Prod.fst

def cols {a b : ℕ} (F : Finset (Grid a b)) (i : Fin a) : Finset (Fin b) :=
  univ.filter (fun j => (i,j) ∈ F)

theorem comp_mem {a b : ℕ} (F : Finset (Grid a b)) (p : Grid a b) :
    p ∈ compClosure F ↔ ∃ q ∈ F, (p.1 ≤ q.1 ∧ p.2 ≤ q.2) ∨ (q.1 ≤ p.1 ∧ q.2 ≤ p.2) := by
  simp [compClosure]

theorem comp_mono {a b : ℕ} {F H : Finset (Grid a b)} (h : F ⊆ H) :
    compClosure F ⊆ compClosure H := by
  intro p hp
  obtain ⟨q,hq,hc⟩ := (comp_mem F p).mp hp
  exact (comp_mem H p).mpr ⟨q,h hq,hc⟩

theorem cols_mem {a b : ℕ} (F : Finset (Grid a b)) (i : Fin a) (j : Fin b) :
    j ∈ cols F i ↔ (i,j) ∈ F := by simp [cols]

theorem cols_card_fiber {a b : ℕ} (F : Finset (Grid a b)) (i : Fin a) :
    (F.filter (fun p => p.1=i)).card = (cols F i).card := by
  have he : (cols F i).image (fun j => (i,j)) = F.filter (fun p => p.1=i) := by
    ext p
    obtain ⟨x,y⟩ := p
    simp [cols_mem,Prod.mk.injEq]
    aesop
  rw [← he,card_image_of_injective]
  exact fun x y h => congrArg Prod.snd h

theorem row_sum {a b : ℕ} (F : Finset (Grid a b)) :
    F.card = ∑ i ∈ rows F, (cols F i).card := by
  rw [show F.card = ∑ i ∈ rows F, (F.filter (fun p => p.1=i)).card from
    card_eq_sum_card_fiberwise (fun p hp => mem_image_of_mem Prod.fst hp)]
  apply Finset.sum_congr rfl
  exact fun i _ => cols_card_fiber F i

theorem row_cap {a b : ℕ} (F : Finset (Grid a b)) (c : ℕ)
    (h : ∀ i ∈ rows F, (cols F i).card ≤ c) : F.card ≤ (rows F).card*c := by
  rw [row_sum]
  calc
    _ ≤ ∑ i ∈ rows F, c := Finset.sum_le_sum h
    _ = _ := by simp

theorem occupied_rows_comparable {a b : ℕ} (F : Finset (Grid a b)) :
    rows F ×ˢ (univ : Finset (Fin b)) ⊆ compClosure F := by
  intro p hp
  obtain ⟨q,hq,he⟩ := mem_image.mp (mem_product.mp hp).1
  apply (comp_mem F p).mpr
  refine ⟨q,hq,?_⟩
  rcases le_total p.2 q.2 with h|h
  · exact Or.inl ⟨he.ge,h⟩
  · exact Or.inr ⟨he.le,h⟩

theorem heavy_columns_comparable {a b : ℕ} (F : Finset (Grid a b)) (i : Fin a) :
    ((univ : Finset (Fin a)) \ rows F) ×ˢ cols F i ⊆ compClosure F := by
  intro p hp
  have hj := (cols_mem F i p.2).mp (mem_product.mp hp).2
  apply (comp_mem F p).mpr
  refine ⟨(i,p.2),hj,?_⟩
  rcases le_total p.1 i with h|h
  · exact Or.inl ⟨h,le_rfl⟩
  · exact Or.inr ⟨h,le_rfl⟩

theorem closure_lower {a b : ℕ} (F : Finset (Grid a b)) (i : Fin a) :
    (rows F).card*b+(a-(rows F).card)*(cols F i).card ≤ (compClosure F).card := by
  let A := rows F ×ˢ (univ : Finset (Fin b))
  let B := ((univ : Finset (Fin a)) \ rows F) ×ˢ cols F i
  have hdis : Disjoint A B := by
    apply Finset.disjoint_left.mpr
    intro p hp hq
    exact (mem_sdiff.mp (mem_product.mp hq).1).2 (mem_product.mp hp).1
  have hs : A ∪ B ⊆ compClosure F := union_subset (occupied_rows_comparable F) (heavy_columns_comparable F i)
  have hh := card_le_card hs
  rwa [card_union_of_disjoint hdis,show A.card=(rows F).card*b by simp [A],
    show B.card=(a-(rows F).card)*(cols F i).card by simp [B,card_sdiff_of_subset]] at hh

theorem choose_max_row {a b : ℕ} (F : Finset (Grid a b)) (hF : F.Nonempty) :
    ∃ i ∈ rows F, ∀ j ∈ rows F, (cols F j).card ≤ (cols F i).card := by
  have hn : (rows F).Nonempty := hF.image _
  let S := (rows F).image (fun i => (cols F i).card)
  have hs : S.Nonempty := hn.image _
  obtain ⟨i,hi,he⟩ := mem_image.mp (max'_mem S hs)
  exact ⟨i,hi,fun j hj => he ▸ le_max' S _ (mem_image_of_mem _ hj)⟩

theorem lower_feasible_pair {a b : ℕ} (F : Finset (Grid a b)) (hF : F.Nonempty) :
    ∃ r c : ℕ, 1≤r ∧ r≤a ∧ 1≤c ∧ c≤b ∧ F.card≤r*c ∧
      r*b+(a-r)*c ≤ (compClosure F).card := by
  obtain ⟨i,hi,hmax⟩ := choose_max_row F hF
  have hcols : (cols F i).Nonempty := by
    obtain ⟨p,hp,he⟩ := mem_image.mp hi
    exact ⟨p.2,(cols_mem F i _).mpr (by rw [← he]; exact hp)⟩
  refine ⟨(rows F).card,(cols F i).card,?_,?_,?_,?_,row_cap F _ hmax,closure_lower F i⟩
  · exact card_pos.mpr (hF.image _)
  · simpa using card_le_univ (rows F)
  · exact card_pos.mpr hcols
  · simpa using card_le_univ (cols F i)

def firstRows (a r : ℕ) : Finset (Fin a) := univ.filter (fun i => i.val<r)
def lastCols (b c : ℕ) : Finset (Fin b) := univ.filter (fun j => b-c≤j.val)

theorem firstRows_card (a r : ℕ) (hr : r≤a) : (firstRows a r).card = r := by
  let f : Fin r ↪ Fin a := ⟨fun i => ⟨i.val,lt_of_lt_of_le i.isLt hr⟩,fun i j h => Fin.ext (congrArg (fun x : Fin a => x.val) h)⟩
  have he : (univ : Finset (Fin r)).map f = firstRows a r := by
    ext i
    simp only [mem_map,mem_univ,true_and,firstRows,mem_filter]
    constructor
    · rintro ⟨j,rfl⟩
      exact j.isLt
    · intro hi
      exact ⟨⟨i.val,hi⟩,Fin.ext rfl⟩
  rw [← he,card_map,card_univ,Fintype.card_fin]

theorem lastCols_card (b c : ℕ) (hc : c≤b) : (lastCols b c).card = c := by
  let f : Fin c ↪ Fin b := ⟨fun j => ⟨b-c+j.val,by omega⟩,
    fun i j h => Fin.ext (by have he := congrArg Fin.val h; change b-c+i.val=b-c+j.val at he; omega)⟩
  have he : (univ : Finset (Fin c)).map f = lastCols b c := by
    ext i
    simp only [mem_map,mem_univ,true_and,lastCols,mem_filter]
    constructor
    · rintro ⟨j,rfl⟩
      change b-c≤b-c+j.val
      omega
    · intro hi
      exact ⟨⟨i.val-(b-c),by omega⟩,Fin.ext (by change b-c+(i.val-(b-c))=i.val; omega)⟩
  rw [← he,card_map,card_univ,Fintype.card_fin]

def corner (a b r c : ℕ) : Finset (Grid a b) :=
  firstRows a r ×ˢ lastCols b c

theorem corner_card (a b r c : ℕ) (hr : r≤a) (hc : c≤b) :
    (corner a b r c).card = r*c := by
  simp [corner,card_product,firstRows_card _ _ hr,lastCols_card _ _ hc]

theorem corner_mono {a b r c r' c' : ℕ} (hr : r≤r') (hc : c≤c') :
    corner a b r c ⊆ corner a b r' c' := by
  intro p hp
  simp only [corner,mem_product,firstRows,lastCols,mem_filter,mem_univ,true_and] at hp ⊢
  omega

theorem corner_closure_upper (a b r c : ℕ) (hr : r≤a) (hc : c≤b) :
    (compClosure (corner a b r c)).card ≤ r*b+(a-r)*c := by
  let A := firstRows a r ×ˢ (univ : Finset (Fin b))
  let B := ((univ : Finset (Fin a)) \ firstRows a r) ×ˢ lastCols b c
  have hs : compClosure (corner a b r c) ⊆ A ∪ B := by
    intro p hp
    obtain ⟨q,hq,hc⟩ := (comp_mem _ _).mp hp
    have hq' := mem_product.mp hq
    by_cases h : p.1 ∈ firstRows a r
    · exact mem_union.mpr (Or.inl (mem_product.mpr ⟨h,mem_univ _⟩))
    · apply mem_union.mpr
      right
      refine mem_product.mpr ⟨mem_sdiff.mpr ⟨mem_univ _,h⟩,?_⟩
      simp [firstRows,lastCols] at h hq' ⊢
      rcases hc with hc|hc
      · have hle : p.1.val≤q.1.val := hc.1
        omega
      · have hle : q.2.val≤p.2.val := hc.2
        omega
  have hd : Disjoint A B := by
    apply Finset.disjoint_left.mpr
    intro p hp hq
    exact (mem_sdiff.mp (mem_product.mp hq).1).2 (mem_product.mp hp).1
  have h := card_le_card hs
  rwa [card_union_of_disjoint hd,show A.card=r*b by simp [A,firstRows_card _ _ hr],
    show B.card=(a-r)*c by simp [B,card_sdiff_of_subset,firstRows_card _ _ hr,lastCols_card _ _ hc]] at h

def IsMinimum {a b : ℕ} (F : Finset (Grid a b)) : Prop :=
  ∀ H : Finset (Grid a b), H.card=F.card → (compClosure F).card ≤ (compClosure H).card

theorem feasible_upper {a b : ℕ} (m r c : ℕ) (hr : r≤a) (hc : c≤b) (hm : m≤r*c) :
    ∃ F : Finset (Grid a b), F.card=m ∧ (compClosure F).card≤r*b+(a-r)*c := by
  obtain ⟨F,hF,hcard⟩ := exists_subset_card_eq (s := corner a b r c) (n := m)
    (by simpa [corner_card _ _ _ _ hr hc] using hm)
  exact ⟨F,hcard,(card_le_card (comp_mono hF)).trans (corner_closure_upper _ _ _ _ hr hc)⟩

theorem minimum_value_formula {a b : ℕ} (F : Finset (Grid a b)) (hF : F.Nonempty)
    (hmin : IsMinimum F) :
    ∃ r c : ℕ, 1≤r ∧ r≤a ∧ 1≤c ∧ c≤b ∧ F.card≤r*c ∧
      (compClosure F).card = r*b+(a-r)*c ∧
      ∀ r' c' : ℕ, 1≤r' → r'≤a → 1≤c' → c'≤b → F.card≤r'*c' →
      r*b+(a-r)*c≤r'*b+(a-r')*c' := by
  obtain ⟨r,c,hr0,hr,hc0,hc,hm,hl⟩ := lower_feasible_pair F hF
  have hu (r' c' : ℕ) (hr' : r'≤a) (hc' : c'≤b) (hm' : F.card≤r'*c') :
      (compClosure F).card≤r'*b+(a-r')*c' := by
    obtain ⟨F',hcF',hbound⟩ := feasible_upper F.card r' c' hr' hc' hm'
    exact (hmin F' hcF').trans hbound
  exact ⟨r,c,hr0,hr,hc0,hc,hm,le_antisymm (hu r c hr hc hm) hl,
    fun r' c' _ hr' _ hc' hm' => hl.trans (hu r' c' hr' hc' hm')⟩

theorem minimizing_corner_subset {a b r c : ℕ} (F : Finset (Grid a b))
    (hF : F.Nonempty) (hr : r≤a) (hc : c≤b) (hs : F ⊆ corner a b r c)
    (hm : ∀ r' c' : ℕ, 1≤r' → r'≤a → 1≤c' → c'≤b → F.card≤r'*c' →
      r*b+(a-r)*c≤r'*b+(a-r')*c') : IsMinimum F := by
  intro H hH
  have hHn : H.Nonempty := card_pos.mp (hH.symm ▸ card_pos.mpr hF)
  obtain ⟨r',c',hr0,hr',hc0,hc',hm',hl⟩ := lower_feasible_pair H hHn
  exact (card_le_card (comp_mono hs)).trans ((corner_closure_upper _ _ _ _ hr hc).trans
    ((hm r' c' hr0 hr' hc0 hc' (hH ▸ hm')).trans hl))


theorem minimum_upper {a b : ℕ} {F : Finset (Grid a b)} (h : IsMinimum F)
    (r c : ℕ) (hr : r≤a) (hc : c≤b) (hm : F.card≤r*c) :
    (compClosure F).card≤r*b+(a-r)*c := by
  obtain ⟨H,hcH,hu⟩ := feasible_upper F.card r c hr hc hm
  exact (h H hcH).trans hu

theorem rows_card_le {a b : ℕ} (F : Finset (Grid a b)) : (rows F).card≤F.card := card_image_le

theorem rows_positive {a b : ℕ} {F : Finset (Grid a b)} (hF : F.Nonempty) :
    0<(rows F).card := card_pos.mpr (hF.image _)

theorem early_one_row {a b : ℕ} (ha : 3≤a) (hab : a+2≤b)
    (F : Finset (Grid a b)) (hm1 : 1≤F.card) (hm3 : F.card≤3)
    (hmin : IsMinimum F) : (rows F).card=1 := by
  have hn : F.Nonempty := card_pos.mp hm1
  have hrpos := rows_positive hn
  have hrle := rows_card_le F
  have hu := minimum_upper hmin 1 F.card (by omega) (by omega) (by simp)
  obtain ⟨i,hi,hmax⟩ := choose_max_row F hn
  have hc := row_cap F (cols F i).card hmax
  have hl := closure_lower F i
  have han1 : a-1+1=a := by omega
  have han2 : a-2+2=a := by omega
  have han3 : a-3+3=a := by omega
  by_contra hne
  have hr : (rows F).card=2 ∨ (rows F).card=3 := by omega
  rcases hr with hr|hr
  · rw [hr] at hc hl
    have hm : F.card=2 ∨ F.card=3 := by omega
    rcases hm with hm|hm
    · rw [hm] at hc hu
      have hc1 : 1≤(cols F i).card := by omega
      have hh := Nat.mul_le_mul_left (a-2) hc1
      nlinarith
    · rw [hm] at hc hu
      have hc2 : 2≤(cols F i).card := by omega
      have hh := Nat.mul_le_mul_left (a-2) hc2
      nlinarith
  · rw [hr] at hc hl
    have hm : F.card=3 := by omega
    rw [hm] at hu hc
    have hc1 : 1≤(cols F i).card := by omega
    have hh := Nat.mul_le_mul_left (a-3) hc1
    nlinarith

theorem rows_mono {a b : ℕ} {F H : Finset (Grid a b)} (h : F ⊆ H) : rows F ⊆ rows H := by
  exact image_subset_image h

theorem one_row_fiber {a b : ℕ} {F : Finset (Grid a b)} (h : (rows F).card=1) :
    ∃ i : Fin a, rows F={i} ∧ (cols F i).card=F.card := by
  obtain ⟨i,hi⟩ := card_eq_one.mp h
  refine ⟨i,hi,?_⟩
  rw [row_sum,hi,Finset.sum_singleton]

theorem one_row_extend {a b : ℕ} (ha : 3≤a) (F H : Finset (Grid a b))
    (hs : F ⊆ H) (hcard : H.card=F.card+1) (h4 : 4≤H.card) (hb : H.card≤b)
    (hrow : (rows F).card=1) (hmin : IsMinimum H) : (rows H).card=1 := by
  have hrlo := card_le_card (rows_mono hs)
  have hU : rows H = rows F ∪ rows (H\F) := by
    unfold rows
    rw [← image_union,union_sdiff_of_subset hs]
  have hrhi := card_union_le (rows F) (rows (H\F))
  rw [← hU,hrow] at hrhi
  have hr2 := rows_card_le (H\F)
  rw [card_sdiff_of_subset hs,hcard] at hr2
  obtain ⟨i,hi,hcols⟩ := one_row_fiber hrow
  have hc : (cols F i).card≤(cols H i).card :=
    card_le_card (fun j hj => (cols_mem H i j).mpr (hs ((cols_mem F i j).mp hj)))
  have hM : F.card≤(cols H i).card := hcols ▸ hc
  by_contra hrne
  have hr : (rows H).card=2 := by omega
  have hl := closure_lower H i
  rw [hr] at hl
  let c := (H.card+1)/2
  have hc' : c≤b := by unfold c; omega
  have hm' : H.card≤2*c := by unfold c; omega
  have hu := minimum_upper hmin 2 c (by omega) hc' hm'
  have hstrict : c<(cols H i).card := by unfold c; omega
  have hmul := Nat.mul_lt_mul_of_pos_left hstrict (show 0<a-2 by omega)
  omega

theorem full_row_not_minimum {a b : ℕ} (ha : 3≤a) (hab : a+2≤b)
    (F : Finset (Grid a b)) (hcard : F.card=b) (hrow : (rows F).card=1) : ¬ IsMinimum F := by
  intro hmin
  obtain ⟨i,hi,hc⟩ := one_row_fiber hrow
  have hl := closure_lower F i
  rw [hrow,hc,hcard] at hl
  let c := (b+1)/2
  have hu := minimum_upper hmin 2 c (by omega) (by unfold c; omega) (by rw [hcard]; unfold c; omega)
  have hh : c<b := by unfold c; omega
  have hm := Nat.mul_lt_mul_of_pos_left hh (show 0<a-2 by omega)
  have hx : a-1+1=a := by omega
  have hy : a-2+2=a := by omega
  simp only [one_mul] at hl
  nlinarith

def NestedMinimizers (a b : ℕ) (F : ℕ → Finset (Grid a b)) (N : ℕ) : Prop :=
  (∀ m≤N, (F m).card=m) ∧ (∀ m≤N, IsMinimum (F m)) ∧ (∀ m<N, F m ⊆ F (m+1))

theorem no_nested_wide {a b : ℕ} (ha : 3≤a) (hab : a+2≤b) :
    ¬ ∃ F : ℕ → Finset (Grid a b), NestedMinimizers a b F b := by
  rintro ⟨F,hcard,hmin,hn⟩
  have hrow : ∀ m, 1≤m → m≤b → (rows (F m)).card=1 := by
    intro m
    induction m with
    | zero => omega
    | succ m ih =>
      intro hm hmb
      by_cases h3 : m+1≤3
      · exact early_one_row ha hab (F (m+1)) (by rw [hcard _ hmb]; exact hm)
          (by rw [hcard _ hmb]; exact h3) (hmin _ hmb)
      · have hcs : (F (m+1)).card=(F m).card+1 := by rw [hcard _ hmb,hcard _ (by omega)]
        exact one_row_extend ha (F m) (F (m+1)) (hn _ (by omega)) hcs
          (by rw [hcard _ hmb]; omega) (by rw [hcard _ hmb]; omega)
          (ih (by omega) (by omega)) (hmin _ hmb)
  exact full_row_not_minimum ha hab (F b) (hcard _ le_rfl) (hrow b (by omega) le_rfl) (hmin b le_rfl)


theorem balanced_product (r c x y : ℕ) (hs : r+c=x+y) (hxy : x≤y+1) (hyx : y≤x+1) :
    r*c≤x*y := by
  have hcases : (r≤x ∧ r≤y) ∨ (x≤r ∧ y≤r) := by omega
  zify at *
  rcases hcases with ⟨h1,h2⟩|⟨h1,h2⟩
  · have h := mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr h2)
    nlinarith
  · have h := mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr h2)
    nlinarith

def balR (s : ℕ) : ℕ := s/2
def balC (s : ℕ) : ℕ := (s+1)/2

theorem balanced_bounds (a b s : ℕ) (hab : a≤b) (hb : b≤a+1)
    (hs : 2≤s) (hs' : s≤a+b) :
    1≤balR s ∧ balR s≤a ∧ 1≤balC s ∧ balC s≤b := by
  unfold balR balC
  omega

theorem balanced_same_sum (a b r c : ℕ) (hab : a≤b) (hb : b≤a+1)
    (hr : 1≤r) (hr' : r≤a) (hc : 1≤c) (hc' : c≤b) :
    r*c≤balR (r+c)*balC (r+c) ∧
    (a-r)*(b-c)≤(a-balR (r+c))*(b-balC (r+c)) := by
  have hbds := balanced_bounds a b (r+c) hab hb (by omega) (by omega)
  constructor
  · apply balanced_product <;> simp [balR,balC] <;> omega
  · apply balanced_product <;> simp [balR,balC] at hbds ⊢ <;> omega

theorem complement_trade (a b r c : ℕ) (hr : r≤a) (hc : c≤b) :
    r*b+(a-r)*c+(a-r)*(b-c)=a*b := by
  have ha : r+(a-r)=a := by omega
  have hb : c+(b-c)=b := by omega
  nlinarith

theorem balanced_cost (a b r c : ℕ) (hab : a≤b) (hb : b≤a+1)
    (hr : 1≤r) (hr' : r≤a) (hc : 1≤c) (hc' : c≤b) :
    balR (r+c)*b+(a-balR (r+c))*balC (r+c) ≤ r*b+(a-r)*c := by
  have hh := (balanced_same_sum a b r c hab hb hr hr' hc hc').2
  obtain ⟨_,hrb,_,hcb⟩ := balanced_bounds a b (r+c) hab hb (by omega) (by omega)
  have h1 := complement_trade a b r c hr' hc'
  have h2 := complement_trade a b (balR (r+c)) (balC (r+c)) hrb hcb
  omega

theorem balanced_monotone (a b s t : ℕ) (hst : s≤t) (ht : balR t≤a) (ht' : balC t≤b) :
    balR s*b+(a-balR s)*balC s≤balR t*b+(a-balR t)*balC t := by
  have hR : balR s≤balR t := by unfold balR; omega
  have hC : balC s≤balC t := by unfold balC; omega
  have hc : (a-balR t)*(b-balC t) ≤ (a-balR s)*(b-balC s) :=
    Nat.mul_le_mul (Nat.sub_le_sub_left hR _) (Nat.sub_le_sub_left hC _)
  have h1 := complement_trade a b (balR s) (balC s) (hR.trans ht) (hC.trans ht')
  have h2 := complement_trade a b (balR t) (balC t) ht ht'
  omega

theorem balanced_optimal (a b m s : ℕ) (hab : a≤b) (hb : b≤a+1)
    (hs : 2≤s)
    (hmin : ∀ t, 2≤t → t<s → balR t*balC t<m) :
    ∀ r c : ℕ, 1≤r → r≤a → 1≤c → c≤b → m≤r*c →
      balR s*b+(a-balR s)*balC s≤r*b+(a-r)*c := by
  intro r c hr hr' hc hc' hm'
  have hbal := (balanced_same_sum a b r c hab hb hr hr' hc hc').1
  have hst : s≤r+c := by
    by_contra h
    have hh := hmin (r+c) (by omega) (by omega)
    omega
  obtain ⟨_,hrb,_,hcb⟩ := balanced_bounds a b (r+c) hab hb (by omega) (by omega)
  exact (balanced_monotone a b s (r+c) hst hrb hcb).trans (balanced_cost a b r c hab hb hr hr' hc hc')


theorem minimizer_exists (a b m : ℕ) (hm : m≤a*b) :
    ∃ F : Finset (Grid a b), F.card=m ∧ IsMinimum F := by
  classical
  let C := (univ : Finset (Finset (Grid a b))).filter (fun F => F.card=m)
  have hn : C.Nonempty := by
    obtain ⟨F,_,hF⟩ := exists_subset_card_eq (s := (univ : Finset (Grid a b))) (n := m)
      (by simpa [Grid] using hm)
    exact ⟨F,by simp [C,hF]⟩
  let S := C.image (fun F => (compClosure F).card)
  have hs : S.Nonempty := hn.image _
  obtain ⟨F,hF,he⟩ := mem_image.mp (min'_mem S hs)
  refine ⟨F,(mem_filter.mp hF).2,?_⟩
  intro H hH
  have hH' : H ∈ C := by simp [C,hH,(mem_filter.mp hF).2]
  exact he ▸ min'_le S _ (mem_image_of_mem _ hH')

/-- A chain of adequate nested containers always admits nested subsets of all sizes. -/
theorem nested_subset_chain {A : Type*} [DecidableEq A] (R : ℕ → Finset A) (N : ℕ)
    (hc : ∀ m≤N, m≤(R m).card) (hm : ∀ m<N, R m ⊆ R (m+1)) :
    ∃ F : ℕ → Finset A, (∀ m≤N, (F m).card=m ∧ F m⊆R m) ∧
      (∀ m<N, F m ⊆ F (m+1)) := by
  induction N with
  | zero =>
    exact ⟨fun _ => ∅,fun m hm => ⟨by simp; omega,empty_subset _⟩,fun m hm => by omega⟩
  | succ N ih =>
    obtain ⟨F,hF,hmono⟩ := ih (fun m hmb => hc m (by omega)) (fun m hmb => hm m (by omega))
    have hs : F N⊆R (N+1) := (hF N le_rfl).2.trans (hm N (by omega))
    have hlt : (F N).card<(R (N+1)).card := by
      rw [(hF N le_rfl).1]
      exact lt_of_lt_of_le (by omega) (hc (N+1) le_rfl)
    obtain ⟨x,hx⟩ := exists_mem_notMem_of_card_lt_card hlt
    let F' := Function.update F (N+1) (insert x (F N))
    have hn : F' (N+1)=insert x (F N) := by simp [F']
    have he (m : ℕ) (h : m≤N) : F' m = F m := Function.update_of_ne (by omega) _ _
    refine ⟨F',?_,?_⟩
    · intro m hm
      by_cases h : m=N+1
      · subst m
        rw [hn,card_insert_of_notMem hx.2,(hF N le_rfl).1]
        exact ⟨rfl,insert_subset hx.1 hs⟩
      · rw [he m (by omega)]
        exact hF m (by omega)
    · intro m hm
      by_cases h : m=N
      · subst m
        rw [he N le_rfl,hn]
        exact subset_insert _ _
      · rw [he m (by omega),he (m+1) (by omega)]
        exact hmono m (by omega)

theorem balanced_search_exists (m : ℕ) : ∃ s : ℕ, 2≤s ∧ m≤balR s*balC s := by
  refine ⟨2*(m+1),by omega,?_⟩
  have hr : balR (2*(m+1))=m+1 := by unfold balR; omega
  have hc : balC (2*(m+1))=m+1 := by unfold balC; omega
  rw [hr,hc]
  nlinarith

noncomputable def chosenSum (m : ℕ) : ℕ := Nat.find (balanced_search_exists m)

theorem chosenSum_spec (m : ℕ) : 2≤chosenSum m ∧ m≤balR (chosenSum m)*balC (chosenSum m) :=
  Nat.find_spec (balanced_search_exists m)

theorem chosenSum_min (m t : ℕ) (ht : 2≤t) (hm : m≤balR t*balC t) : chosenSum m≤t :=
  Nat.find_min' _ ⟨ht,hm⟩

theorem chosenSum_mono {m n : ℕ} (hm : m≤n) : chosenSum m≤chosenSum n :=
  chosenSum_min m (chosenSum n) (chosenSum_spec n).1 (hm.trans (chosenSum_spec n).2)

theorem chosenSum_bound (a b m : ℕ) (ha : 1≤a) (hab : a≤b) (hb : b≤a+1) (hm : m≤a*b) :
    chosenSum m≤a+b := by
  have hr : balR (a+b)=a := by unfold balR; omega
  have hc : balC (a+b)=b := by unfold balC; omega
  apply chosenSum_min
  · omega
  · simpa [hr,hc] using hm

theorem balanced_nested (a b : ℕ) (ha : 1≤a) (hab : a≤b) (hb : b≤a+1) :
    ∃ F : ℕ → Finset (Grid a b), NestedMinimizers a b F (a*b) := by
  let R (m : ℕ) := corner a b (balR (chosenSum m)) (balC (chosenSum m))
  have hbds (m : ℕ) (hm : m≤a*b) := balanced_bounds a b (chosenSum m) hab hb
    (chosenSum_spec m).1 (chosenSum_bound a b m ha hab hb hm)
  have hR (m : ℕ) (hm : m≤a*b) : m≤(R m).card := by
    obtain ⟨_,hr,_,hc⟩ := hbds m hm
    simpa [R,corner_card _ _ _ _ hr hc] using (chosenSum_spec m).2
  have hRmono (m : ℕ) (hm : m<a*b) : R m⊆R (m+1) := by
    have hh := chosenSum_mono (show m≤m+1 by omega)
    apply corner_mono <;> simp [balR,balC] <;> omega
  obtain ⟨F,hF,hmono⟩ := nested_subset_chain R (a*b) hR hRmono
  refine ⟨F,fun m hm => (hF m hm).1,?_,hmono⟩
  intro m hm
  by_cases hz : m=0
  · intro H hH
    have hf : F m=∅ := card_eq_zero.mp (hz ▸ (hF m hm).1)
    simp [hf,compClosure]
  · obtain ⟨hr0,hr,hc0,hc⟩ := hbds m hm
    apply minimizing_corner_subset (F m) (card_pos.mp (by rw [(hF m hm).1]; omega)) hr hc (hF m hm).2
    intro r' c' hr' hrb hc' hcb hmc
    apply balanced_optimal a b m (chosenSum m) hab hb (chosenSum_spec m).1
      (fun t ht hs => by by_contra! hn; exact (not_le_of_gt hs) (chosenSum_min m t ht hn)) _ _ hr' hrb hc' hcb
    simpa [(hF m hm).1] using hmc


theorem thin_minimum_corner (a b m : ℕ) (ha : 1≤a) (ha2 : a≤2) (hab : a≤b)
    (hm : m≤a*b) :
    let r := if m≤b then 1 else a
    let c := if m≤b then m else b
    r≤a ∧ c≤b ∧ m≤r*c ∧
      ∀ r' c' : ℕ, 1≤r' → r'≤a → 1≤c' → c'≤b → m≤r'*c' →
        r*b+(a-r)*c≤r'*b+(a-r')*c' := by
  dsimp only
  by_cases ht : m≤b
  · simp only [if_pos ht]
    refine ⟨ha,ht,by simp,?_⟩
    intro r' c' hr hr' hc hc' hm'
    have he : r'=1 ∨ r'=2 := by omega
    rcases he with rfl|rfl
    · simp only [one_mul] at hm' ⊢
      exact Nat.add_le_add_left (Nat.mul_le_mul_left _ hm') _
    · have haeq : a=2 := by omega
      subst a
      simp
      omega
  · simp only [if_neg ht]
    refine ⟨le_rfl,le_rfl,hm,?_⟩
    intro r' c' hr hr' hc hc' hm'
    have he : r'=1 ∨ r'=2 := by omega
    rcases he with rfl|rfl
    · simp at hm'
      omega
    · have haeq : a=2 := by omega
      simp [haeq]

theorem thin_nested (a b : ℕ) (ha : 1≤a) (ha2 : a≤2) (hab : a≤b) :
    ∃ F : ℕ → Finset (Grid a b), NestedMinimizers a b F (a*b) := by
  let r (m : ℕ) := if m≤b then 1 else a
  let c (m : ℕ) := if m≤b then m else b
  let R (m : ℕ) := corner a b (r m) (c m)
  have hR (m : ℕ) (hm : m≤a*b) : m≤(R m).card := by
    by_cases ht : m≤b
    · simp [R,r,c,ht,corner_card _ _ _ _ ha ht]
    · simpa [R,r,c,ht,corner_card _ _ _ _ le_rfl le_rfl] using hm
  have hRmono (m : ℕ) (hm : m<a*b) : R m⊆R (m+1) := by
    apply corner_mono
    · by_cases h : m≤b <;> by_cases h' : m+1≤b <;> simp [r,h,h'] <;> omega
    · by_cases h : m≤b <;> by_cases h' : m+1≤b <;> simp [c,h,h']; omega
  obtain ⟨F,hF,hmono⟩ := nested_subset_chain R (a*b) hR hRmono
  refine ⟨F,fun m hm => (hF m hm).1,?_,hmono⟩
  intro m hm
  by_cases hz : m=0
  · intro H hH
    have hf : F m=∅ := card_eq_zero.mp (hz ▸ (hF m hm).1)
    simp [hf,compClosure]
  · have hh : 1≤m := by omega
    obtain ⟨hr,hc,hmc,hopt⟩ := thin_minimum_corner a b m ha ha2 hab hm
    apply minimizing_corner_subset (F m) (card_pos.mp (by rw [(hF m hm).1]; omega))
      hr hc (hF m hm).2
    intro r' c' hr' hrb hc' hcb hh'
    exact hopt r' c' hr' hrb hc' hcb (by simpa [(hF m hm).1] using hh')

def swap {a b : ℕ} (F : Finset (Grid a b)) : Finset (Grid b a) :=
  F.map (Equiv.prodComm (Fin a) (Fin b)).toEmbedding

theorem swap_mem {a b : ℕ} (F : Finset (Grid a b)) (p : Grid b a) :
    p ∈ swap F ↔ p.swap ∈ F := by
  simp [swap]

theorem swap_card {a b : ℕ} (F : Finset (Grid a b)) : (swap F).card=F.card := card_map _

theorem swap_swap {a b : ℕ} (F : Finset (Grid a b)) : swap (swap F)=F := by
  ext p
  simp [swap_mem]

theorem swap_closure {a b : ℕ} (F : Finset (Grid a b)) :
    compClosure (swap F) = swap (compClosure F) := by
  ext p
  rw [swap_mem,comp_mem,comp_mem]
  constructor
  · rintro ⟨q,hq,hc⟩
    have hq' := (swap_mem F q).mp hq
    exact ⟨q.swap,hq',hc.elim (fun h => Or.inl ⟨h.2,h.1⟩) (fun h => Or.inr ⟨h.2,h.1⟩)⟩
  · rintro ⟨q,hq,hc⟩
    have hq' : q.swap ∈ swap F := (swap_mem F q.swap).mpr (by simpa using hq)
    exact ⟨q.swap,hq',hc.elim (fun h => Or.inl ⟨h.2,h.1⟩) (fun h => Or.inr ⟨h.2,h.1⟩)⟩

theorem swap_minimum {a b : ℕ} (F : Finset (Grid a b)) (h : IsMinimum F) : IsMinimum (swap F) := by
  intro H hH
  have hc : (swap H).card=F.card := by simpa [swap_card] using hH
  have hh := h (swap H) hc
  rw [swap_closure,swap_card] at hh
  rw [swap_closure,swap_card]
  exact hh

theorem swap_nested {a b N : ℕ} (F : ℕ → Finset (Grid a b)) (h : NestedMinimizers a b F N) :
    NestedMinimizers b a (fun m => swap (F m)) N := by
  refine ⟨fun m hm => by simpa [swap_card] using h.1 m hm,
    fun m hm => swap_minimum _ (h.2.1 m hm),?_⟩
  intro m hm p hp
  exact (swap_mem _ _).mpr (h.2.2 m hm ((swap_mem _ _).mp hp))

theorem nested_iff_ordered (a b : ℕ) (ha : 1≤a) (hab : a≤b) :
    (∃ F : ℕ → Finset (Grid a b), NestedMinimizers a b F (a*b)) ↔
      a≤2 ∨ b≤a+1 := by
  constructor
  · rintro ⟨F,hF⟩
    by_contra! hn
    have hN : b≤a*b := by nlinarith
    have hh : NestedMinimizers a b F b :=
      ⟨fun m hm => hF.1 m (hm.trans hN),fun m hm => hF.2.1 m (hm.trans hN),
        fun m hm => hF.2.2 m (hm.trans_le hN)⟩
    exact no_nested_wide (by omega) (by omega) ⟨F,hh⟩
  · rintro (h|h)
    · exact thin_nested a b ha h hab
    · exact balanced_nested a b ha hab h

theorem full_nested_dichotomy (a b : ℕ) (ha : 1≤a) (hb : 1≤b) :
    (∃ F : ℕ → Finset (Grid a b), NestedMinimizers a b F (a*b)) ↔
      min a b≤2 ∨ (a≤b+1 ∧ b≤a+1) := by
  by_cases h : a≤b
  · rw [nested_iff_ordered a b ha h,Nat.min_eq_left h]
    omega
  · have hh : b≤a := by omega
    have he : (∃ F : ℕ → Finset (Grid a b), NestedMinimizers a b F (a*b)) ↔
        ∃ F : ℕ → Finset (Grid b a), NestedMinimizers b a F (b*a) := by
      constructor
      · rintro ⟨F,hF⟩
        exact ⟨_,by simpa [Nat.mul_comm b a] using swap_nested F hF⟩
      · rintro ⟨F,hF⟩
        exact ⟨_,by simpa [Nat.mul_comm a b] using swap_nested F hF⟩
    rw [he,nested_iff_ordered b a hb hh,Nat.min_eq_right hh]
    omega


theorem exact_nonempty_profile (a b m : ℕ) (hm : 1≤m) (hmb : m≤a*b) :
    ∃ (F : Finset (Grid a b)) (r c : ℕ), F.card=m ∧ IsMinimum F ∧
      1≤r ∧ r≤a ∧ 1≤c ∧ c≤b ∧ m≤r*c ∧
      (compClosure F).card=r*b+(a-r)*c ∧
      ∀ r' c', 1≤r' → r'≤a → 1≤c' → c'≤b → m≤r'*c' →
        r*b+(a-r)*c≤r'*b+(a-r')*c' := by
  obtain ⟨F,hF,hmin⟩ := minimizer_exists a b m hmb
  obtain ⟨r,c,hr0,hr,hc0,hc,hrc,he,hopt⟩ := minimum_value_formula F
    (card_pos.mp (by rwa [hF])) hmin
  refine ⟨F,r,c,hF,hmin,hr0,hr,hc0,hc,?_,he,?_⟩
  · simpa [hF] using hrc
  · intro r' c' hr' hrb hc' hcb hrc'
    exact hopt r' c' hr' hrb hc' hcb (by simpa [hF] using hrc')

theorem closure_empty (a b : ℕ) : compClosure (∅ : Finset (Grid a b))=∅ := by
  ext p
  simp [comp_mem]

theorem chain_monotone {A : Type*} {F : ℕ → Finset A} {N i j : ℕ}
    (h : ∀ m<N, F m ⊆ F (m+1)) (hij : i≤j) (hj : j≤N) : F i ⊆ F j := by
  induction j with
  | zero =>
    have hi : i=0 := by omega
    rw [hi]
  | succ j ih =>
    by_cases he : i=j+1
    · subst i; exact Subset.rfl
    · exact (ih (by omega) (by omega)).trans (h j (by omega))

noncomputable def enumFromChain {A : Type*} [DecidableEq A] {N : ℕ} (F : ℕ → Finset A)
    (hcard : ∀ m≤N, (F m).card=m) : Fin N → A :=
  fun i => Classical.choose (exists_mem_notMem_of_card_lt_card
    (show (F i.val).card<(F (i.val+1)).card by rw [hcard _ i.isLt.le,hcard _ i.isLt]; omega))

theorem enum_properties {A : Type*} [DecidableEq A] {N : ℕ} (F : ℕ → Finset A)
    (hcard : ∀ m≤N, (F m).card=m) (i : Fin N) :
    enumFromChain F hcard i ∈ F (i.val+1) ∧ enumFromChain F hcard i ∉ F i.val := by
  unfold enumFromChain
  exact Classical.choose_spec (exists_mem_notMem_of_card_lt_card
    (show (F i.val).card<(F (i.val+1)).card by rw [hcard _ i.isLt.le,hcard _ i.isLt]; omega))

theorem enum_injective {A : Type*} [DecidableEq A] {N : ℕ} (F : ℕ → Finset A)
    (hcard : ∀ m≤N, (F m).card=m) (hmono : ∀ m<N, F m⊆F (m+1)) :
    Function.Injective (enumFromChain F hcard) := by
  intro i j he
  apply Fin.ext
  rcases lt_trichotomy i.val j.val with h|h|h
  · have hi := (enum_properties F hcard i).1
    have hj := (enum_properties F hcard j).2
    rw [he] at hi
    exact (hj (chain_monotone hmono (by omega) j.isLt.le hi)).elim
  · exact h
  · have hj := (enum_properties F hcard j).1
    have hi := (enum_properties F hcard i).2
    rw [← he] at hj
    exact (hi (chain_monotone hmono (by omega) i.isLt.le hj)).elim

theorem enum_prefix {A : Type*} [DecidableEq A] {N : ℕ} (F : ℕ → Finset A)
    (hcard : ∀ m≤N, (F m).card=m) (hmono : ∀ m<N, F m⊆F (m+1)) (m : ℕ) (hm : m≤N) :
    (firstRows N m).image (enumFromChain F hcard) = F m := by
  apply eq_of_subset_of_card_le
  · intro x hx
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    have hil : i.val<m := (mem_filter.mp hi).2
    exact chain_monotone hmono (by omega) hm (enum_properties F hcard i).1
  · rw [card_image_of_injective _ (enum_injective F hcard hmono),firstRows_card _ _ hm,hcard _ hm]

def OptimalEnumeration (a b : ℕ) (f : Fin (a*b) → Grid a b) : Prop :=
  Function.Injective f ∧ ∀ m≤a*b, IsMinimum ((firstRows (a*b) m).image f)

theorem enumeration_iff_chain (a b : ℕ) :
    (∃ f : Fin (a*b) → Grid a b, OptimalEnumeration a b f) ↔
      ∃ F : ℕ → Finset (Grid a b), NestedMinimizers a b F (a*b) := by
  constructor
  · rintro ⟨f,hf,hopt⟩
    refine ⟨fun m => (firstRows (a*b) m).image f,?_,hopt,?_⟩
    · intro m hm
      rw [card_image_of_injective _ hf,firstRows_card _ _ hm]
    · intro m hm
      apply image_subset_image
      intro i hi
      simp [firstRows] at hi ⊢
      omega
  · rintro ⟨F,hF,hmin,hmono⟩
    refine ⟨enumFromChain F hF,enum_injective F hF hmono,?_⟩
    intro m hm
    rw [enum_prefix F hF hmono m hm]
    exact hmin m hm

theorem full_order_dichotomy (a b : ℕ) (ha : 1≤a) (hb : 1≤b) :
    (∃ f : Fin (a*b) → Grid a b, OptimalEnumeration a b f) ↔
      min a b≤2 ∨ (a≤b+1 ∧ b≤a+1) :=
  (enumeration_iff_chain a b).trans (full_nested_dichotomy a b ha hb)


end ComparableGrid
#print axioms ComparableGrid.comp_mem
#print axioms ComparableGrid.comp_mono
#print axioms ComparableGrid.cols_mem
#print axioms ComparableGrid.cols_card_fiber
#print axioms ComparableGrid.row_sum
#print axioms ComparableGrid.row_cap
#print axioms ComparableGrid.occupied_rows_comparable
#print axioms ComparableGrid.heavy_columns_comparable
#print axioms ComparableGrid.closure_lower
#print axioms ComparableGrid.choose_max_row
#print axioms ComparableGrid.lower_feasible_pair
#print axioms ComparableGrid.firstRows_card
#print axioms ComparableGrid.lastCols_card
#print axioms ComparableGrid.corner_card
#print axioms ComparableGrid.corner_mono
#print axioms ComparableGrid.corner_closure_upper
#print axioms ComparableGrid.feasible_upper
#print axioms ComparableGrid.minimum_value_formula
#print axioms ComparableGrid.minimizing_corner_subset
#print axioms ComparableGrid.minimum_upper
#print axioms ComparableGrid.rows_card_le
#print axioms ComparableGrid.rows_positive
#print axioms ComparableGrid.early_one_row
#print axioms ComparableGrid.rows_mono
#print axioms ComparableGrid.one_row_fiber
#print axioms ComparableGrid.one_row_extend
#print axioms ComparableGrid.full_row_not_minimum
#print axioms ComparableGrid.no_nested_wide
#print axioms ComparableGrid.balanced_product
#print axioms ComparableGrid.balanced_bounds
#print axioms ComparableGrid.balanced_same_sum
#print axioms ComparableGrid.complement_trade
#print axioms ComparableGrid.balanced_cost
#print axioms ComparableGrid.balanced_monotone
#print axioms ComparableGrid.balanced_optimal
#print axioms ComparableGrid.minimizer_exists
#print axioms ComparableGrid.nested_subset_chain
#print axioms ComparableGrid.balanced_search_exists
#print axioms ComparableGrid.chosenSum_spec
#print axioms ComparableGrid.chosenSum_min
#print axioms ComparableGrid.chosenSum_mono
#print axioms ComparableGrid.chosenSum_bound
#print axioms ComparableGrid.balanced_nested
#print axioms ComparableGrid.thin_minimum_corner
#print axioms ComparableGrid.thin_nested
#print axioms ComparableGrid.swap_mem
#print axioms ComparableGrid.swap_card
#print axioms ComparableGrid.swap_swap
#print axioms ComparableGrid.swap_closure
#print axioms ComparableGrid.swap_minimum
#print axioms ComparableGrid.swap_nested
#print axioms ComparableGrid.nested_iff_ordered
#print axioms ComparableGrid.full_nested_dichotomy
#print axioms ComparableGrid.exact_nonempty_profile
#print axioms ComparableGrid.closure_empty
#print axioms ComparableGrid.chain_monotone
#print axioms ComparableGrid.enum_properties
#print axioms ComparableGrid.enum_injective
#print axioms ComparableGrid.enum_prefix
#print axioms ComparableGrid.enumeration_iff_chain
#print axioms ComparableGrid.full_order_dichotomy
