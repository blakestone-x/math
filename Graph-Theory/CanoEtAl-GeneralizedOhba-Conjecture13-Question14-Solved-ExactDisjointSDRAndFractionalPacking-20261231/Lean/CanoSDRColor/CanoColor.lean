import CanoSDR
namespace CanoColor
open CanoSDR
variable {α : Type*} [DecidableEq α]
def Valid (Cs : List (Finset α)) (p : List α) : Prop := List.Forall₂ (fun C a=>a∈C) Cs p
omit [DecidableEq α] in
theorem valid_length (Cs : List (Finset α)) (p : List α) (h : Valid Cs p) : Cs.length=p.length :=
  h.length_eq
omit [DecidableEq α] in
theorem valid_append (Cs Ds : List (Finset α)) (p q : List α) (hp : Valid Cs p) (hq : Valid Ds q) :
    Valid (Cs++Ds) (p++q) := by
  induction hp with
  | nil => exact hq
  | cons ha ht ih => exact List.Forall₂.cons ha ih
omit [DecidableEq α] in
theorem valid_reorder (Cs Ds : List (Finset α)) (p : List α) (hperm : Cs.Perm Ds) (hp : Valid Cs p) :
    ∃ q : List α, Valid Ds q ∧ p.Perm q := by
  induction hperm generalizing p with
  | nil =>
    cases hp
    exact ⟨[],List.Forall₂.nil,List.Perm.nil⟩
  | @cons C Cs Ds h ih =>
    obtain ⟨a,ps,ha,ht,rfl⟩ := List.forall₂_cons_left_iff.1 hp
    obtain ⟨q,hq,hpq⟩ := ih _ ht
    exact ⟨a::q,List.Forall₂.cons ha hq,hpq.cons a⟩
  | swap C D Cs =>
    obtain ⟨a,ps,ha,ht,rfl⟩ := List.forall₂_cons_left_iff.1 hp
    obtain ⟨b,qs,hb,ht',rfl⟩ := List.forall₂_cons_left_iff.1 ht
    exact ⟨b::a::qs,List.Forall₂.cons hb (List.Forall₂.cons ha ht'),List.Perm.swap _ _ _⟩
  | trans h1 h2 ih1 ih2 =>
    obtain ⟨q,hq,hpq⟩ := ih1 _ hp
    obtain ⟨r,hr,hqr⟩ := ih2 _ hq
    exact ⟨r,hr,hpq.trans hqr⟩
theorem valid_range_subset (Cs : List (Finset α)) (p : List α) (h : Valid Cs p) :
    ∀ a∈p.toFinset,∃ C∈Cs,a∈C := by
  induction h with
  | nil => simp
  | @cons C a Cs p ha ht ih =>
    intro b hb
    simp only [List.toFinset_cons,Finset.mem_insert] at hb
    rcases hb with rfl|hb
    · exact ⟨C,List.mem_cons_self,ha⟩
    · obtain ⟨D,hD,hbD⟩ := ih b hb
      exact ⟨D,List.mem_cons_of_mem _ hD,hbD⟩
theorem valid_disjoint_nodup (Cs : List (Finset α)) (p : List α) (h : Valid Cs p) (hd : Cs.Pairwise Disjoint) :
    p.Nodup := by
  induction h with
  | nil => simp
  | @cons C a Cs p ha ht ih =>
    obtain ⟨h1,h2⟩ := List.pairwise_cons.1 hd
    apply List.nodup_cons.2
    refine ⟨?_,ih h2⟩
    intro hm
    obtain ⟨D,hD,haD⟩ := valid_range_subset Cs p ht a (List.mem_toFinset.2 hm)
    exact Finset.disjoint_left.1 (h1 D hD) ha haD
theorem ranges_valid (Cs : List (Finset α)) (S : Finset α) :
    S∈ranges Cs ↔ ∃ p : List α, Valid Cs p ∧ p.Nodup ∧ p.toFinset=S := by
  induction Cs generalizing S with
  | nil =>
    rw [mem_ranges_nil]
    constructor
    · rintro rfl; exact ⟨[],List.Forall₂.nil,by simp,rfl⟩
    · rintro ⟨p,hp,hn,rfl⟩
      cases hp
      rfl
  | cons C Cs ih =>
    rw [mem_ranges_cons]
    constructor
    · rintro ⟨a,ha,T,hT,hn,rfl⟩
      obtain ⟨p,hp,hnp,rfl⟩ := (ih T).1 hT
      exact ⟨a::p,List.Forall₂.cons ha hp,List.nodup_cons.2 ⟨fun h=>hn (List.mem_toFinset.2 h),hnp⟩,by simp⟩
    · rintro ⟨p,hp,hn,rfl⟩
      obtain ⟨a,q,ha,hq,rfl⟩ := List.forall₂_cons_left_iff.1 hp
      obtain ⟨hna,hnq⟩ := List.nodup_cons.1 hn
      exact ⟨a,ha,q.toFinset,(ih _).2 ⟨q,hq,hnq,rfl⟩,fun hm=>hna (List.mem_toFinset.1 hm),by simp⟩
omit [DecidableEq α] in
theorem valid_split (Cs Ds : List (Finset α)) (p : List α) (h : Valid (Cs++Ds) p) :
    ∃ q r : List α,p=q++r ∧ Valid Cs q ∧ Valid Ds r := by
  induction Cs generalizing p with
  | nil => exact ⟨[],p,rfl,List.Forall₂.nil,h⟩
  | cons C Cs ih =>
    obtain ⟨a,ps,ha,ht,rfl⟩ := List.forall₂_cons_left_iff.1 h
    obtain ⟨q,r,rfl,hq,hr⟩ := ih ps ht
    exact ⟨a::q,r,rfl,List.Forall₂.cons ha hq,hr⟩
-- Actual proper colors: clique distinct; all clique and terminal picks disjoint;
-- independent outside rows choose an available color outside the entire core.
def Colorable (Cs Xs Bs : List (Finset α)) : Prop :=
  ∃ p q : List α, Valid Cs p ∧ Valid Xs q ∧ p.Nodup ∧ Disjoint p.toFinset q.toFinset ∧
    ∀ Y∈Bs, ¬ Y⊆(p.toFinset∪q.toFinset)
theorem disjoint_colorable_iff (Cs Xs Bs : List (Finset α)) (hd : Xs.Pairwise Disjoint) :
    Colorable Cs Xs Bs ↔ extendable Cs Xs Bs := by
  constructor
  · rintro ⟨p,q,hp,hq,hn,hdpq,hB⟩
    have hqn := valid_disjoint_nodup Xs q hq hd
    have hpqn : (p++q).Nodup := List.nodup_append.2 ⟨hn,hqn,by
      intro a ha b hb he
      subst b
      exact Finset.disjoint_left.1 hdpq (List.mem_toFinset.2 ha) (List.mem_toFinset.2 hb)⟩
    refine ⟨(p++q).toFinset,(ranges_valid _ _).2 ⟨p++q,valid_append Cs Xs p q hp hq,hpqn,rfl⟩,?_⟩
    simpa using hB
  · rintro ⟨S,hS,hB⟩
    obtain ⟨p,hp,hn,rfl⟩ := (ranges_valid _ _).1 hS
    obtain ⟨q,r,rfl,hq,hr⟩ := valid_split Cs Xs p hp
    obtain ⟨hqn,hrn,hdis⟩ := List.nodup_append.1 hn
    have hdpq : Disjoint q.toFinset r.toFinset := by
      apply Finset.disjoint_left.2
      intro a ha hb
      exact hdis a (List.mem_toFinset.1 ha) a (List.mem_toFinset.1 hb) rfl
    exact ⟨q,r,hq,hr,hqn,hdpq,by simpa using hB⟩
theorem colorable_terminal_perm (Cs Xs Ys Bs : List (Finset α)) (hperm : Xs.Perm Ys) :
    Colorable Cs Xs Bs ↔ Colorable Cs Ys Bs := by
  constructor
  · rintro ⟨p,q,hp,hq,hn,hd,hB⟩
    obtain ⟨r,hr,hpr⟩ := valid_reorder Xs Ys q hperm hq
    have he : q.toFinset=r.toFinset := by ext a; simp [hpr.mem_iff]
    exact ⟨p,r,hp,hr,hn,he ▸ hd,he ▸ hB⟩
  · rintro ⟨p,q,hp,hq,hn,hd,hB⟩
    obtain ⟨r,hr,hpr⟩ := valid_reorder Ys Xs q hperm.symm hq
    have he : q.toFinset=r.toFinset := by ext a; simp [hpr.mem_iff]
    exact ⟨p,r,hp,hr,hn,he ▸ hd,he ▸ hB⟩
theorem overlap_pair (Xs : List (Finset α)) (h : ¬ Xs.Pairwise Disjoint) :
    ∃ A B : Finset α, ∃ Ys : List (Finset α), ∃ a : α,
      Xs.Perm (A::B::Ys) ∧ a∈A ∧ a∈B := by
  classical
  induction Xs with
  | nil => simp at h
  | cons X Xs ih =>
    by_cases hh : ∀ Y∈Xs,Disjoint X Y
    · have hn : ¬ Xs.Pairwise Disjoint := fun hd=>h (List.pairwise_cons.2 ⟨hh,hd⟩)
      obtain ⟨A,B,Ys,a,hp,ha,hb⟩ := ih hn
      have hp' : (X::Xs).Perm (A::B::X::Ys) :=
        ((hp.cons X).trans (List.Perm.swap A X (B::Ys))).trans ((List.Perm.swap B X Ys).cons A)
      exact ⟨A,B,X::Ys,a,hp',ha,hb⟩
    · push Not at hh
      obtain ⟨Y,hY,hd⟩ := hh
      obtain ⟨a,ha,hb⟩ : ∃ a,a∈X∧a∈Y := by
        by_contra! hn
        exact hd (Finset.disjoint_left.2 (fun a ha hb=>hn a ha hb))
      exact ⟨X,Y,Xs.erase Y,a,(List.perm_cons_erase hY).cons X,ha,hb⟩
theorem overlap_colorable (Cs Xs Bs : List (Finset α)) (k : ℕ)
    (hk : Cs.length+Xs.length=k) (hC : ∀ C∈Cs,C.card=k)
    (hX : ∀ X∈Xs,X.card=k) (hB : ∀ B∈Bs,B.card=k)
    (hover : ¬ Xs.Pairwise Disjoint) : Colorable Cs Xs Bs := by
  obtain ⟨A,B,Ys,a,hperm,ha,hb⟩ := overlap_pair Xs hover
  have hlen := hperm.length_eq
  simp only [List.length_cons] at hlen
  have hrows : ∀ C∈Cs++Ys,k≤C.card := by
    intro C hm
    rcases List.mem_append.1 hm with hm|hm
    · rw [hC C hm]
    · rw [hX C (hperm.mem_iff.2 (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hm)))]
  have hsize : (Cs++Ys).length=k-2 := by simp only [List.length_append]; omega
  have herase := list_erase_bound (Cs++Ys) a k hrows
  obtain ⟨S,hS⟩ := ranges_nonempty ((Cs++Ys).map (fun C=>C.erase a)) (k-1) (by rw [List.length_map,hsize]; omega) herase
  obtain ⟨hS',hna⟩ := (erase_ranges (Cs++Ys) a S).1 hS
  obtain ⟨p,hp,hn,hpS⟩ := (ranges_valid _ _).1 hS'
  obtain ⟨q,r,rfl,hq,hr⟩ := valid_split Cs Ys p hp
  obtain ⟨hnq,hnr,hdqr⟩ := List.nodup_append.1 hn
  have hna' : a∉q.toFinset∪r.toFinset := by rwa [← List.toFinset_append,hpS]
  have hd : Disjoint q.toFinset (a::a::r).toFinset := by
    apply Finset.disjoint_left.2
    intro u hu hv
    simp only [List.toFinset_cons,Finset.insert_idem,Finset.mem_insert] at hv
    rcases hv with rfl|hv
    · exact hna' (Finset.mem_union_left _ hu)
    · exact hdqr u (List.mem_toFinset.1 hu) u (List.mem_toFinset.1 hv) rfl
  have hcore : q.toFinset∪(a::a::r).toFinset=insert a S := by
    rw [← hpS,List.toFinset_append]
    ext u
    simp only [List.toFinset_cons,Finset.mem_union,Finset.mem_insert]
    tauto
  have hcard := ranges_card (Cs++Ys) S hS'
  rw [hsize] at hcard
  apply (colorable_terminal_perm Cs Xs (A::B::Ys) Bs hperm).2
  refine ⟨q,a::a::r,hq,List.Forall₂.cons ha (List.Forall₂.cons hb hr),hnq,hd,?_⟩
  intro T hT hs
  rw [hcore] at hs
  have hc := Finset.card_le_card hs
  rw [hB T hT,Finset.card_insert_of_notMem hna,hcard] at hc
  omega
theorem all_core_lower (r m k : ℕ) (Cs Xs Bs : List (Finset α))
    (hr : Cs.length=r) (hm : Xs.length=m+1) (hk : k=r+m+1)
    (hC : ∀ C∈Cs,C.card=k) (hX : ∀ Y∈Xs,Y.card=k)
    (hb : Bs.length < k.choose (r+1)*k^m) (hBs : ∀ Y∈Bs,Y.card=k) :
    Colorable Cs Xs Bs := by
  classical
  by_cases hd : Xs.Pairwise Disjoint
  · cases Xs with
    | nil => simp at hm
    | cons X Xs =>
      apply (disjoint_colorable_iff _ _ _ hd).2
      exact disjoint_core_lower r m k Cs X Xs Bs hr (by simp at hm; omega) hk hC (hX X List.mem_cons_self) (fun Y hY=>hX Y (List.mem_cons_of_mem _ hY)) hd hb hBs
  · exact overlap_colorable Cs Xs Bs k (by omega) hC hX hBs hd
theorem all_core_sharp (r m k b : ℕ) (X : Finset α) (Xs : List (Finset α))
    (hm : Xs.length=m) (hk : k=r+m+1) (hX : X.card=k)
    (hXs : ∀ Y∈Xs,Y.card=k) (hd : (X::Xs).Pairwise Disjoint)
    (hb : k.choose (r+1)*k^m≤b) :
    ∃ Cs Bs : List (Finset α), Cs.length=r ∧ Bs.length=b ∧
      (∀ C∈Cs,C.card=k) ∧ (∀ Y∈Bs,Y.card=k) ∧ ¬Colorable Cs (X::Xs) Bs := by
  obtain ⟨Cs,Bs,h1,h2,h3,h4,hno⟩ := disjoint_core_sharp r m k b X Xs hm hk hX hXs hd hb
  exact ⟨Cs,Bs,h1,h2,h3,h4,fun h=>hno ((disjoint_colorable_iff _ _ _ hd).1 h)⟩
theorem outside_picks (Bs : List (Finset α)) (S : Finset α) :
    (∀ Y∈Bs,¬Y⊆S) ↔ ∃ p : List α, Valid Bs p ∧ Disjoint S p.toFinset := by
  induction Bs with
  | nil => simp [Valid]
  | cons Y Ys ih =>
    constructor
    · intro h
      have hn := h Y List.mem_cons_self
      obtain ⟨a,ha,hna⟩ : ∃ a∈Y,a∉S := by
        by_contra! hh
        exact hn hh
      obtain ⟨p,hp,hd⟩ := ih.1 (fun T hT=>h T (List.mem_cons_of_mem _ hT))
      refine ⟨a::p,List.Forall₂.cons ha hp,?_⟩
      rw [List.toFinset_cons]
      exact (Finset.disjoint_insert_right.2 ⟨hna,hd⟩)
    · rintro ⟨p,hp,hd⟩
      obtain ⟨a,q,ha,hq,rfl⟩ := List.forall₂_cons_left_iff.1 hp
      rw [List.toFinset_cons] at hd
      obtain ⟨hna,hdq⟩ := Finset.disjoint_insert_right.1 hd
      intro T hT
      rcases List.mem_cons.1 hT with rfl|hT
      · exact fun hs=>hna (hs ha)
      · exact ih.2 ⟨q,hq,hdq⟩ T hT
theorem literal_coloring (Cs Xs Bs : List (Finset α)) :
    Colorable Cs Xs Bs ↔ ∃ p q t : List α,
      Valid Cs p ∧ Valid Xs q ∧ Valid Bs t ∧ p.Nodup ∧
        Disjoint p.toFinset q.toFinset ∧ Disjoint p.toFinset t.toFinset ∧ Disjoint q.toFinset t.toFinset := by
  constructor
  · rintro ⟨p,q,hp,hq,hn,hd,hB⟩
    obtain ⟨t,ht,hdt⟩ := (outside_picks Bs (p.toFinset∪q.toFinset)).1 hB
    obtain ⟨h1,h2⟩ := Finset.disjoint_union_left.1 hdt
    exact ⟨p,q,t,hp,hq,ht,hn,hd,h1,h2⟩
  · rintro ⟨p,q,t,hp,hq,ht,hn,hd,h1,h2⟩
    exact ⟨p,q,hp,hq,hn,hd,(outside_picks Bs (p.toFinset∪q.toFinset)).2 ⟨t,ht,Finset.disjoint_union_left.2 ⟨h1,h2⟩⟩⟩
def privateRow (k i : ℕ) : Finset (ℕ×ℕ) := (Finset.range k).image (fun j=>(i,j))
theorem privateRow_card (k i : ℕ) : (privateRow k i).card=k := by
  unfold privateRow
  rw [Finset.card_image_iff.2 (by
    intro a ha b hb he
    exact congrArg Prod.snd he),Finset.card_range]
theorem privateRow_disjoint (k i j : ℕ) (hij : i≠j) :
    Disjoint (privateRow k i) (privateRow k j) := by
  apply Finset.disjoint_left.2
  intro a ha hb
  obtain ⟨u,_,rfl⟩ := Finset.mem_image.1 ha
  obtain ⟨v,_,he⟩ := Finset.mem_image.1 hb
  exact hij (congrArg Prod.fst he).symm
theorem private_lists (k m : ℕ) :
    ∃ X : Finset (ℕ×ℕ), ∃ Xs : List (Finset (ℕ×ℕ)),
      Xs.length=m ∧ X.card=k ∧ (∀ Y∈Xs,Y.card=k) ∧ (X::Xs).Pairwise Disjoint := by
  let X := privateRow k m
  let Xs := (List.range m).map (privateRow k)
  refine ⟨X,Xs,by simp [Xs],privateRow_card k m,?_,?_⟩
  · intro Y hY
    obtain ⟨i,hi,rfl⟩ := List.mem_map.1 hY
    exact privateRow_card k i
  · apply List.pairwise_cons.2
    constructor
    · intro Y hY
      obtain ⟨i,hi,rfl⟩ := List.mem_map.1 hY
      exact privateRow_disjoint k m i (by have := List.mem_range.1 hi; omega)
    · have hh := List.nodup_range (n:=m)
      rw [List.nodup_iff_pairwise_ne] at hh
      exact hh.map _ (fun i j hij=>privateRow_disjoint k i j hij)
theorem exact_coloring_threshold (r m k b : ℕ) (hk : k=r+m+1) :
    (∀ Cs Xs Bs : List (Finset (ℕ×ℕ)), Cs.length=r → Xs.length=m+1 → Bs.length=b →
      (∀ C∈Cs,C.card=k) → (∀ X∈Xs,X.card=k) → (∀ B∈Bs,B.card=k) → Colorable Cs Xs Bs)
      ↔ b < k.choose (r+1)*k^m := by
  constructor
  · intro h
    by_contra! hn
    obtain ⟨X,Xs,hm,hX,hXs,hd⟩ := private_lists k m
    obtain ⟨Cs,Bs,hCs,hBs,hC,hB,hno⟩ := all_core_sharp r m k b X Xs hm hk hX hXs hd hn
    exact hno (h Cs (X::Xs) Bs hCs (by simp [hm]) hBs hC (fun Y hY=>by
      rcases List.mem_cons.1 hY with rfl|hY
      · exact hX
      · exact hXs Y hY) hB)
  · intro hb Cs Xs Bs hr hm hbl hC hX hB
    exact all_core_lower r m k Cs Xs Bs hr hm hk hC hX (hbl ▸ hb) hB
def threshold (s t : ℕ) : ℕ := (t+s+2).choose (t+1)*(t+s+2)^(s+1)
theorem threshold_symm (s t : ℕ) :
    threshold s t=(t+s+2).choose (s+1)*(t+s+2)^(s+1) := by
  unfold threshold
  have h := Nat.choose_symm (n:=t+s+2) (k:=s+1) (by omega)
  have he : t+s+2-(s+1)=t+1 := by omega
  rw [he] at h
  rw [h]
theorem threshold_strict (s : ℕ) : StrictMono (threshold s) := by
  intro a b hab
  rw [threshold_symm,threshold_symm]
  have h1 := Nat.choose_le_choose (s+1) (show a+s+2≤b+s+2 by omega)
  have h2 := Nat.pow_lt_pow_left (n:=s+1) (show a+s+2<b+s+2 by omega) (by omega)
  have hp : 0<(a+s+2).choose (s+1) := Nat.choose_pos (by omega)
  exact (Nat.mul_lt_mul_of_pos_left h2 hp).trans_le (Nat.mul_le_mul_right _ h1)
theorem threshold_unbounded (s b : ℕ) : ∃ t,b<threshold s t := by
  refine ⟨b,?_⟩
  unfold threshold
  have h1 : 1≤(b+s+2).choose (b+1) := Nat.choose_pos (by omega)
  have h2 : b+s+2≤(b+s+2)^(s+1) := Nat.le_self_pow (by omega) _
  have h3 := Nat.mul_le_mul_right ((b+s+2)^(s+1)) h1
  omega
noncomputable def tau (s b : ℕ) : ℕ := Nat.find (threshold_unbounded s b)
theorem tau_spec (s b : ℕ) : b<threshold s (tau s b) := Nat.find_spec (threshold_unbounded s b)
theorem tau_eq_iff (s b l : ℕ) (hl : 0<l) :
    tau s b=l ↔ threshold s (l-1)≤b ∧ b<threshold s l := by
  constructor
  · intro he
    refine ⟨?_,he ▸ tau_spec s b⟩
    have hm : l-1<tau s b := by omega
    exact not_lt.1 (Nat.find_min (threshold_unbounded s b) hm)
  · rintro ⟨h1,h2⟩
    have hu : tau s b≤l := Nat.find_min' (threshold_unbounded s b) h2
    by_contra! he
    have hlt : tau s b≤l-1 := by omega
    have hh := (threshold_strict s).monotone hlt
    exact (not_lt_of_ge (hh.trans h1)) (tau_spec s b)
theorem source_threshold (s t b : ℕ) :
    (∀ Cs Xs Bs : List (Finset (ℕ×ℕ)), Cs.length=t → Xs.length=s+2 → Bs.length=b →
      (∀ C∈Cs,C.card=t+s+2) → (∀ X∈Xs,X.card=t+s+2) → (∀ B∈Bs,B.card=t+s+2) → Colorable Cs Xs Bs)
      ↔ b<threshold s t := exact_coloring_threshold t (s+1) (t+s+2) b (by omega)
theorem source_conjecture13 (s b l : ℕ) (hl : 0<l) :
    tau s b=l ↔
        (l+s+1).choose l*(l+s+1)^(s+1)≤b ∧
        b≤(l+s+2).choose (l+1)*(l+s+2)^(s+1)-1 := by
  rw [tau_eq_iff s b l hl]
  have he1 : l-1+s+2=l+s+1 := by omega
  have he2 : l-1+1=l := by omega
  unfold threshold
  rw [he1,he2]
  have hpos : 0<(l+s+2).choose (l+1)*(l+s+2)^(s+1) := Nat.mul_pos (Nat.choose_pos (by omega)) (pow_pos (by omega) _)
  omega
def SourceColorable (s t b : ℕ) : Prop :=
    ∀ Cs Xs Bs : List (Finset (ℕ×ℕ)), Cs.length=t → Xs.length=s+2 → Bs.length=b →
      (∀ C∈Cs,C.card=t+s+2) → (∀ X∈Xs,X.card=t+s+2) → (∀ B∈Bs,B.card=t+s+2) →
      ∃ p q u : List (ℕ×ℕ), Valid Cs p ∧ Valid Xs q ∧ Valid Bs u ∧ p.Nodup ∧
        Disjoint p.toFinset q.toFinset ∧ Disjoint p.toFinset u.toFinset ∧ Disjoint q.toFinset u.toFinset
theorem source_literal_threshold (s t b : ℕ) : SourceColorable s t b ↔ b<threshold s t := by
  constructor
  · intro h
    apply (source_threshold s t b).1
    intro Cs Xs Bs h1 h2 h3 h4 h5 h6
    exact (literal_coloring Cs Xs Bs).2 (h Cs Xs Bs h1 h2 h3 h4 h5 h6)
  · intro h Cs Xs Bs h1 h2 h3 h4 h5 h6
    exact (literal_coloring Cs Xs Bs).1 ((source_threshold s t b).2 h Cs Xs Bs h1 h2 h3 h4 h5 h6)
theorem tau_literal_minimum (s b : ℕ) :
    SourceColorable s (tau s b) b ∧ ∀ t,SourceColorable s t b→tau s b≤t := by
  refine ⟨(source_literal_threshold s _ b).2 (tau_spec s b),?_⟩
  intro t ht
  exact Nat.find_min' (threshold_unbounded s b) ((source_literal_threshold s t b).1 ht)
end CanoColor

#print axioms CanoColor.valid_length
#print axioms CanoColor.valid_append
#print axioms CanoColor.valid_reorder
#print axioms CanoColor.valid_range_subset
#print axioms CanoColor.valid_disjoint_nodup
#print axioms CanoColor.ranges_valid
#print axioms CanoColor.valid_split
#print axioms CanoColor.disjoint_colorable_iff
#print axioms CanoColor.colorable_terminal_perm
#print axioms CanoColor.overlap_pair
#print axioms CanoColor.overlap_colorable
#print axioms CanoColor.all_core_lower
#print axioms CanoColor.all_core_sharp
#print axioms CanoColor.outside_picks
#print axioms CanoColor.literal_coloring
#print axioms CanoColor.privateRow_card
#print axioms CanoColor.privateRow_disjoint
#print axioms CanoColor.private_lists
#print axioms CanoColor.exact_coloring_threshold
#print axioms CanoColor.threshold_symm
#print axioms CanoColor.threshold_strict
#print axioms CanoColor.threshold_unbounded
#print axioms CanoColor.tau_spec
#print axioms CanoColor.tau_eq_iff
#print axioms CanoColor.source_threshold
#print axioms CanoColor.source_conjecture13
#print axioms CanoColor.source_literal_threshold
#print axioms CanoColor.tau_literal_minimum
