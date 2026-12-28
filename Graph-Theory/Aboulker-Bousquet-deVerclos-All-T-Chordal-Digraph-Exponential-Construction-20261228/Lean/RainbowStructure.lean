import RainbowTower
import Mathlib.Tactic

namespace RainbowTower
open Fin.NatCast
noncomputable section

def InducedCycle {V : Type} {m : ℕ} (A : V → V → Prop)
    (w : Fin (m+1) → V) : Prop :=
  Function.Injective w ∧ ∀ i j, A (w i) (w j) ↔ j = i+1

def Chordal {V : Type} (A : V → V → Prop) (t : ℕ) : Prop :=
  ∀ (m : ℕ) (w : Fin (m+1) → V), InducedCycle A w → m+1=t

theorem fin_cast_val_self {m : ℕ} (i : Fin (m+1)) : (Nat.cast i.val : Fin (m+1)) = i := by
  apply Fin.ext
  rw [Fin.val_natCast, Nat.mod_eq_of_lt i.isLt]

theorem cyclic_induction {m : ℕ} {P : Fin (m+1) → Prop}
    (hs : ∀ i, P i → P (i+1)) {i : Fin (m+1)} (hi : P i) :
    ∀ j, P j := by
  have hwalk : ∀ d : ℕ, P (i+(Nat.cast d : Fin (m+1))) := by
    intro d
    induction d with
    | zero => simpa using hi
    | succ d ih =>
      simpa only [Nat.cast_succ, ← add_assoc] using hs _ ih
  intro j
  have h := hwalk (j-i).val
  rwa [fin_cast_val_self, add_comm i (j-i), sub_add_cancel] at h

theorem join_crossing_cycle_length {V : Type} {r t m : ℕ}
    {A : V → V → Prop} {lab : V → Fin r} {s : Fin r}
    {w : Fin (m+1) → Fin (t+3) × V}
    (hw : InducedCycle (cyclicJoin t A lab s) w)
    (hcross : ∃ i, (w (i+1)).1 ≠ (w i).1) : m+1=t+3 := by
  let P : Fin (m+1) → Prop := fun i => (w (i+1)).1 ≠ (w i).1
  have hstep : ∀ i, P i → (w (i+1)).1 = (w i).1+1 ∧
      lab (w i).2 = s ∧ lab (w (i+1)).2 = s := by
    intro i hi
    have ha := (hw.2 i (i+1)).mpr rfl
    rcases ha with ⟨he,_⟩ | ha
    · exact False.elim (hi he.symm)
    · exact ha
  have hnext : ∀ i, P i → P (i+1) := by
    intro i hi
    have hs := hstep i hi
    have hex : ∃ j, (w j).1 = (w (i+1)).1 ∧ P j := by
      by_contra! h
      have hall : ∀ j, (w j).1 = (w (i+1)).1 := by
        apply cyclic_induction (P := fun j => (w j).1 = (w (i+1)).1) (i := i+1)
        · intro j hj
          exact (not_not.mp (h j hj)).trans hj
        · rfl
      exact hi (hall i).symm
    obtain ⟨j,hj,hPj⟩ := hex
    have hsj := hstep j hPj
    have ha : cyclicJoin t A lab s (w i) (w j) :=
      Or.inr ⟨hj.trans hs.1,hs.2.1,hsj.2.1⟩
    have he := (hw.2 i j).mp ha
    simpa only [he] using hPj
  obtain ⟨i,hi⟩ := hcross
  have hall : ∀ j, P j := cyclic_induction hnext hi
  have hinj : Function.Injective (fun i : Fin (m+1) => (w i).1) := by
    intro a b hab
    let p := a-1
    have hp : p+1=a := sub_add_cancel a 1
    have hs := hstep p (hall p)
    have hsb := hstep b (hall b)
    have hpart : (w b).1 = (w p).1+1 := by rw [← hs.1,hp]; exact hab.symm
    have ha : cyclicJoin t A lab s (w p) (w b) :=
      Or.inr ⟨hpart,hs.2.1,hsb.2.1⟩
    exact hp.symm.trans ((hw.2 p b).mp ha).symm
  have hle := Fintype.card_le_of_injective _ hinj
  simp only [Fintype.card_fin] at hle
  have hwalk : ∀ d : ℕ, (w (i+(Nat.cast d : Fin (m+1)))).1 =
      (w i).1+(Nat.cast d : Fin (t+3)) := by
    intro d
    induction d with
    | zero => simp
    | succ d ih =>
      simp only [Nat.cast_succ, ← add_assoc]
      rw [(hstep _ (hall _)).1,ih]
  have hend := hwalk (m+1)
  rw [Fin.natCast_self, add_zero] at hend
  have hz : (Nat.cast (m+1) : Fin (t+3)) = 0 := by
    exact add_left_cancel (a := (w i).1) (by simpa using hend.symm)
  have hmod := congrArg Fin.val hz
  rw [Fin.val_natCast] at hmod
  change (m+1)%(t+3)=0 at hmod
  by_contra! hn
  have hlt : m+1<t+3 := by omega
  rw [Nat.mod_eq_of_lt hlt] at hmod
  omega

theorem join_noncrossing_cycle {V : Type} {r t m : ℕ}
    {A : V → V → Prop} {lab : V → Fin r} {s : Fin r}
    {w : Fin (m+1) → Fin (t+3) × V}
    (hw : InducedCycle (cyclicJoin t A lab s) w)
    (hcross : ∀ i, (w (i+1)).1 = (w i).1) :
    InducedCycle A (fun i => (w i).2) := by
  have hconst : ∀ i, (w i).1 = (w 0).1 := by
    apply cyclic_induction (P := fun i => (w i).1 = (w 0).1) (i := 0)
    · intro i hi
      exact (hcross i).trans hi
    · rfl
  refine ⟨?_,?_⟩
  · intro a b hab
    apply hw.1
    exact Prod.ext ((hconst a).trans (hconst b).symm) hab
  · intro i j
    constructor
    · intro ha
      exact (hw.2 i j).mp (Or.inl ⟨(hconst i).trans (hconst j).symm,ha⟩)
    · intro hij
      rcases (hw.2 i j).mpr hij with ⟨_,ha⟩ | ⟨hpart,_,_⟩
      · exact ha
      · exact False.elim (fin_succ_ne (w i).1 (hpart.symm.trans
          ((hconst j).trans (hconst i).symm)))

theorem join_chordal {V : Type} {r t : ℕ} {A : V → V → Prop}
    {lab : V → Fin r} {s : Fin r}
    (hA : Chordal A (t+3)) : Chordal (cyclicJoin t A lab s) (t+3) := by
  intro m w hw
  by_cases h : ∃ i, (w (i+1)).1 ≠ (w i).1
  · exact join_crossing_cycle_length hw h
  · push Not at h
    exact hA m _ (join_noncrossing_cycle hw h)

theorem base_chordal {r n t : ℕ} {D : Fin n → Fin n → Prop}
    (hD : Chordal D t) : Chordal (@baseArc r n D) t := by
  intro m w hw
  have hconst : ∀ i, (w i).1 = (w 0).1 := by
    apply cyclic_induction (P := fun i => (w i).1 = (w 0).1) (i := 0)
    · intro i hi
      exact ((hw.2 i (i+1)).mpr rfl).1.symm.trans hi
    · rfl
  apply hD m (fun i => (w i).2)
  refine ⟨?_,?_⟩
  · intro i j hij
    exact hw.1 (Prod.ext ((hconst i).trans (hconst j).symm) hij)
  · intro i j
    constructor
    · intro ha
      exact (hw.2 i j).mp ⟨(hconst i).trans (hconst j).symm,ha⟩
    · intro hij
      exact ((hw.2 i j).mpr hij).2

def Adj {V : Type} (A : V → V → Prop) (x y : V) : Prop := A x y ∨ A y x

def CliqueBound {V : Type} (A : V → V → Prop) (b : ℕ) : Prop :=
  ∀ (m : ℕ) (w : Fin m → V), Function.Injective w →
    (∀ i j, i ≠ j → Adj A (w i) (w j)) → m≤b

def TT3Free {V : Type} (A : V → V → Prop) : Prop :=
  ∀ x y z, A x y → A y z → ¬ A x z

theorem adj_cross_label {V : Type} {r t : ℕ} {A : V → V → Prop}
    {lab : V → Fin r} {s : Fin r} {x y : Fin (t+3) × V}
    (hxy : x.1 ≠ y.1) (h : Adj (cyclicJoin t A lab s) x y) :
    lab x.2 = s ∧ lab y.2 = s ∧ (y.1 = x.1+1 ∨ x.1 = y.1+1) := by
  rcases h with (⟨he,_⟩ | ⟨he,hx,hy⟩) | (⟨he,_⟩ | ⟨he,hy,hx⟩)
  · contradiction
  · exact ⟨hx,hy,Or.inl he⟩
  · exact False.elim (hxy he.symm)
  · exact ⟨hx,hy,Or.inr he⟩

theorem adj_same_part {V : Type} {r t : ℕ} {A : V → V → Prop}
    {lab : V → Fin r} {s : Fin r} {x y : Fin (t+3) × V}
    (hxy : x.1 = y.1) (h : Adj (cyclicJoin t A lab s) x y) :
    Adj A x.2 y.2 := by
  rcases h with (⟨_,ha⟩ | ⟨he,_,_⟩) | (⟨_,ha⟩ | ⟨he,_,_⟩)
  · exact Or.inl ha
  · exact False.elim (fin_succ_ne x.1 (he.symm.trans hxy.symm))
  · exact Or.inr ha
  · exact False.elim (fin_succ_ne y.1 (he.symm.trans hxy))

theorem crossing_clique_part_injective {V : Type} {r t m : ℕ}
    {A : V → V → Prop} {lab : V → Fin r} {s : Fin r}
    (hind : ∀ x y, lab x = s → lab y = s → ¬ A x y)
    (w : Fin m → Fin (t+3) × V)
    (hc : ∀ i j, i ≠ j → Adj (cyclicJoin t A lab s) (w i) (w j))
    (hcross : ∃ i j, (w i).1 ≠ (w j).1) :
    Function.Injective (fun i => (w i).1) := by
  intro i j hij
  change (w i).1 = (w j).1 at hij
  by_contra hn
  obtain ⟨a,b,hab⟩ := hcross
  have hx : ∃ k, (w i).1 ≠ (w k).1 := by
    by_cases hia : (w i).1 = (w a).1
    · exact ⟨b,by rwa [hia]⟩
    · exact ⟨a,hia⟩
  obtain ⟨k,hik⟩ := hx
  have hjk : (w j).1 ≠ (w k).1 := by rwa [← hij]
  have hi := (adj_cross_label hik (hc i k (fun h => hik (congrArg (fun a => (w a).1) h)))).1
  have hj := (adj_cross_label hjk (hc j k (fun h => hjk (congrArg (fun a => (w a).1) h)))).1
  rcases adj_same_part hij (hc i j hn) with h | h
  · exact hind _ _ hi hj h
  · exact hind _ _ hj hi h

theorem cyclic_three_clique {t : ℕ} (ht : 0<t) {a b c : Fin (t+3)}
    (hab : b=a+1 ∨ a=b+1) (hbc : c=b+1 ∨ b=c+1)
    (hac : c=a+1 ∨ a=c+1) (_hba : b≠a) (hca : c≠a) (hcb : c≠b) : False := by
  have hthree (i : Fin (t+3)) : (i+1)+1+1 ≠ i := by
    intro h
    have hz : (1+1+1 : Fin (t+3)) = 0 := by
      apply add_left_cancel (a := i)
      simpa only [← add_assoc,add_zero] using h
    have hz' : (Nat.cast 3 : Fin (t+3)) = 0 := by norm_num at hz ⊢; exact hz
    have hd := Fin.natCast_eq_zero.mp hz'
    have hh := Nat.le_of_dvd (by decide : 0<3) hd
    omega
  rcases hab with hab | hab <;> rcases hbc with hbc | hbc <;> rcases hac with hac | hac
  · exact hcb (hac.trans hab.symm)
  · exact hthree a (by rw [← hab,← hbc,← hac])
  · exact hca (add_right_cancel (hbc.symm.trans hab))
  · exact hca (add_right_cancel (hbc.symm.trans hab))
  · exact hca (hbc.trans hab.symm)
  · exact hca (hbc.trans hab.symm)
  · exact hthree c (by rw [← hbc,← hab,← hac])
  · exact hcb (add_right_cancel (hac.symm.trans hab))

theorem join_clique_bound {V : Type} {r t b : ℕ}
    {A : V → V → Prop} {lab : V → Fin r} {s : Fin r}
    (hind : ∀ x y, lab x = s → lab y = s → ¬ A x y)
    (hA : CliqueBound A b) (hb : (if t=0 then 3 else 2) ≤ b) :
    CliqueBound (cyclicJoin t A lab s) b := by
  intro m w hinj hc
  by_cases hcross : ∃ i j, (w i).1 ≠ (w j).1
  · have hp := crossing_clique_part_injective hind w hc hcross
    by_cases ht : t=0
    · have hcard := Fintype.card_le_of_injective _ hp
      simp [ht] at hcard hb
      omega
    · simp [ht] at hb
      by_contra! hm
      let a : Fin m := ⟨0,by omega⟩
      let d : Fin m := ⟨1,by omega⟩
      let e : Fin m := ⟨2,by omega⟩
      have had : a ≠ d := by intro h; have hv := congrArg Fin.val h; simp [a,d] at hv
      have hae : a ≠ e := by intro h; have hv := congrArg Fin.val h; simp [a,e] at hv
      have hde : d ≠ e := by intro h; have hv := congrArg Fin.val h; simp [d,e] at hv
      have hpd : (w a).1 ≠ (w d).1 := fun h => had (hp h)
      have hpe : (w a).1 ≠ (w e).1 := fun h => hae (hp h)
      have hpde : (w d).1 ≠ (w e).1 := fun h => hde (hp h)
      exact cyclic_three_clique (by omega)
        (adj_cross_label hpd (hc a d had)).2.2
        (adj_cross_label hpde (hc d e hde)).2.2
        (adj_cross_label hpe (hc a e hae)).2.2 hpd.symm hpe.symm hpde.symm
  · push Not at hcross
    exact hA m (fun i => (w i).2) (fun i j h => hinj (Prod.ext (hcross i j) h))
      (fun i j hij => adj_same_part (hcross i j) (hc i j hij))

theorem base_clique_bound {r n b : ℕ} {D : Fin n → Fin n → Prop}
    (hD : CliqueBound D b) : CliqueBound (@baseArc r n D) b := by
  intro m w hinj hc
  have he : ∀ i j, (w i).1 = (w j).1 := by
    intro i j
    by_cases hij : i=j
    · subst j; rfl
    · rcases hc i j hij with h|h
      · exact h.1
      · exact h.1.symm
  exact hD m (fun i => (w i).2) (fun i j h => hinj (Prod.ext (he i j) h))
    (fun i j hij => by rcases hc i j hij with h|h; exact Or.inl h.2; exact Or.inr h.2)

theorem base_TT3Free {r n : ℕ} {D : Fin n → Fin n → Prop}
    (hD : TT3Free D) : TT3Free (@baseArc r n D) := by
  intro x y z hxy hyz hxz
  exact hD _ _ _ hxy.2 hyz.2 hxz.2

theorem join_TT3Free {V : Type} {r t : ℕ} {A : V → V → Prop}
    {lab : V → Fin r} {s : Fin r}
    (hind : ∀ x y, lab x = s → lab y = s → ¬ A x y)
    (hA : TT3Free A) : TT3Free (cyclicJoin t A lab s) := by
  intro x y z hxy hyz hxz
  rcases hxy with ⟨hxy,hAxy⟩ | ⟨hxy,hxs,hys⟩ <;>
    rcases hyz with ⟨hyz,hAyz⟩ | ⟨hyz,hys',hzs⟩ <;>
    rcases hxz with ⟨hxz,hAxz⟩ | ⟨hxz,hxs',hzs'⟩
  · exact hA _ _ _ hAxy hAyz hAxz
  · exact fin_succ_ne _ (hxz.symm.trans (hxy.trans hyz).symm)
  · exact fin_succ_ne _ (hyz.symm.trans (hxz.symm.trans hxy))
  · exact hind _ _ hxs' hys' hAxy
  · exact fin_succ_ne _ (hxy.symm.trans (hyz.trans hxz.symm))
  · exact hind _ _ hys hzs' hAyz
  · exact fin_succ_not_reciprocal x.1 (by rw [← hxy,← hyz,← hxz])
  · exact fin_succ_ne y.1 (hyz.symm.trans (hxz.trans hxy.symm))

theorem tower_structural {r n k : ℕ} (D : Fin n → Fin n → Prop)
    (hD : Oriented D) (hk : 0<k) (t : ℕ)
    (hch : Chordal D (t+3)) (hb : CliqueBound D (if t=0 then 3 else 2))
    (htt : t=0 → TT3Free D) (j : ℕ) (hj : j≤r) :
    ∃ (V : Type) (_ : Fintype V) (A : V → V → Prop) (lab : V → Fin r),
      Fintype.card V = n * r.choose n * (t+3)^j ∧ @Stage r n k D j V A lab ∧
      Chordal A (t+3) ∧ CliqueBound A (if t=0 then 3 else 2) ∧
      (t=0 → TT3Free A) := by
  induction j with
  | zero =>
    exact ⟨Base r n,inferInstance,baseArc D,label,
      by simpa using base_card r n,stage_zero hD,base_chordal hch,
      base_clique_bound hb,fun h => base_TT3Free (htt h)⟩
  | succ j ih =>
    obtain ⟨V,fV,A,lab,hcard,hstage,hch',hb',htt'⟩ := ih (by omega)
    letI := fV
    let s : Fin r := ⟨j,by omega⟩
    have hind := hstage.2.1 s le_rfl
    refine ⟨Fin (t+3) × V,inferInstance,cyclicJoin t A lab s,
      fun x => lab x.2,?_,stage_succ hk (by omega) hstage,
      join_chordal hch', join_clique_bound hind hb' le_rfl,
      fun h => join_TT3Free hind (htt' h)⟩
    rw [Fintype.card_prod, Fintype.card_fin, hcard, pow_succ]
    ac_rfl

theorem complete_source_theorem {n k : ℕ} (hn : 0<n) (hk : 0<k)
    (D : Fin n → Fin n → Prop) (hD : Oriented D)
    (hall : ∀ c : Fin n → Fin k, Legal D c → Function.Surjective c)
    (t : ℕ) (ht : 3≤t)
    (hch : Chordal D t) (hb : CliqueBound D (if t=3 then 3 else 2))
    (htt : t=3 → TT3Free D) :
    let r := k*(n-1)+1
    ∃ (V : Type) (_ : Fintype V) (A : V → V → Prop),
      Fintype.card V = n * r.choose n * t^r ∧ Oriented A ∧
      Chordal A t ∧ CliqueBound A (if t=3 then 3 else 2) ∧
      (t=3 → TT3Free A) ∧ ∀ c : V → Fin k, ¬ Legal A c := by
  let r := k*(n-1)+1
  let u := t-3
  have he : u+3=t := by dsimp [u]; omega
  have hiff : u=0 ↔ t=3 := by dsimp [u]; omega
  have hch' : Chordal D (u+3) := by rwa [he]
  have hb' : CliqueBound D (if u=0 then 3 else 2) := by simpa only [hiff] using hb
  obtain ⟨V,fV,A,lab,hcard,hstage,hchA,hbA,httA⟩ :=
    tower_structural (r := r) D hD hk u hch' hb' (fun h => htt (hiff.mp h)) r le_rfl
  have hcard' : Fintype.card V = n * r.choose n * t^r := by rwa [he] at hcard
  refine ⟨V,fV,A,hcard',hstage.1,by rwa [he] at hchA,by simpa only [hiff] using hbA,
    fun h => httA (hiff.mpr h),?_⟩
  intro c hc
  obtain ⟨e,_,_,hearc,hmiss⟩ := hstage.2.2 c hc
  have hlegal : Legal (baseArc D) (c ∘ e) :=
    legal_pull hc e (fun x y => (hearc x y).mp)
  obtain ⟨s,hs⟩ := disjoint_rainbow (r := r) hn (by dsimp [r]; omega) D hall (c ∘ e) hlegal
  obtain ⟨a,ha⟩ := hmiss s s.isLt
  obtain ⟨x,hx,hcx⟩ := hs a
  exact ha x hx hcx

theorem closed_walk_shortcut {V C : Type} {A : V → V → Prop} {c : V → C}
    {m : ℕ} {w : Fin (m+1) → V} {b : C}
    (hw : ∀ i, A (w i) (w (i+1))) (hc : ∀ i, c (w i) = b)
    {i j : Fin (m+1)} (ha : A (w i) (w j)) (hij : j ≠ i+1) :
    ∃ d < m, ∃ v : Fin (d+1) → V,
      (∀ a, A (v a) (v (a+1))) ∧ (∀ a, c (v a) = b) := by
  let d := (i-j).val
  have hdle : d≤m := by have h := (i-j).isLt; dsimp [d]; omega
  have hdlt : d<m := by
    by_contra! h
    have hdm : d=m := by omega
    have hlast : (i-j)+1=0 := by
      rw [← fin_cast_val_self (i-j)]
      change (Nat.cast d : Fin (m+1))+1=0
      rw [hdm]
      simpa only [Nat.cast_succ] using Fin.natCast_self (m+1)
    apply hij
    calc
      j = j+0 := by simp
      _ = j+((i-j)+1) := by rw [hlast]
      _ = i+1 := by rw [← add_assoc,add_comm j (i-j),sub_add_cancel]
  let v : Fin (d+1) → V := fun a => w (j+(Nat.cast a.val : Fin (m+1)))
  refine ⟨d,hdlt,v,?_,fun _ => hc _⟩
  intro a
  have hale : a.val≤d := by have := a.isLt; omega
  by_cases hal : a.val=d
  · have hs : a+1=0 := by
      rw [← fin_cast_val_self a]
      rw [hal]
      simpa only [Nat.cast_succ] using Fin.natCast_self (d+1)
    have he : j+(Nat.cast a.val : Fin (m+1))=i := by
      rw [hal]
      change j+(Nat.cast (i-j).val : Fin (m+1))=i
      rw [fin_cast_val_self,add_comm j (i-j),sub_add_cancel]
    simpa only [v,he,hs,Fin.val_zero,Nat.cast_zero,add_zero] using ha
  · have hs : (a+1).val = a.val+1 := by
      rw [Fin.val_add, Fin.val_one', Nat.mod_eq_of_lt (by omega : 1<d+1),
        Nat.mod_eq_of_lt (by omega : a.val+1<d+1)]
    simp only [v,hs,Nat.cast_succ,← add_assoc]
    exact hw _

theorem legal_iff_no_monochromatic_induced {V C : Type} {A : V → V → Prop} {c : V → C} :
    Legal A c ↔ ∀ (m : ℕ) (w : Fin (m+1) → V) (b : C),
      InducedCycle A w → (∀ i, c (w i) = b) → False := by
  constructor
  · intro h m w b hw hc
    exact h m w b (fun i => (hw.2 i (i+1)).mpr rfl) hc
  · intro h
    by_contra! hn
    unfold Legal at hn
    push Not at hn
    obtain ⟨m,w,b,hw,hc,_⟩ := hn
    let P : ℕ → Prop := fun d => ∃ v : Fin (d+1) → V, ∃ a : C,
      (∀ i, A (v i) (v (i+1))) ∧ (∀ i, c (v i)=a)
    have hp : ∃ d, P d := ⟨m,w,b,hw,hc⟩
    classical
    let d := Nat.find hp
    obtain ⟨v,a,hv,hva⟩ := Nat.find_spec hp
    have hsucc : ∀ i j, A (v i) (v j) → j=i+1 := by
      intro i j hA
      by_contra hne
      obtain ⟨e,he,u,hu,hua⟩ := closed_walk_shortcut hv hva hA hne
      exact (Nat.find_min hp he) ⟨u,a,hu,hua⟩
    have hinj : Function.Injective v := by
      intro i j hij
      have he : A (v i) (v (j+1)) := by rw [hij]; exact hv j
      exact (add_right_cancel (hsucc i (j+1) he)).symm
    exact h d v a ⟨hinj,fun i j => ⟨hsucc i j,fun he => he ▸ hv i⟩⟩ hva

theorem legal_iff_no_monochromatic_simple {V C : Type} {A : V → V → Prop} {c : V → C} :
    Legal A c ↔ ∀ (m : ℕ) (w : Fin (m+1) → V) (b : C),
      Function.Injective w → (∀ i, A (w i) (w (i+1))) →
      (∀ i, c (w i) = b) → False := by
  constructor
  · intro h m w b _ hw hc
    exact h m w b hw hc
  · intro h
    apply legal_iff_no_monochromatic_induced.mpr
    intro m w b hw hc
    exact h m w b hw.1 (fun i => (hw.2 i (i+1)).mpr rfl) hc

#print axioms fin_cast_val_self
#print axioms cyclic_induction
#print axioms join_crossing_cycle_length
#print axioms join_noncrossing_cycle
#print axioms join_chordal
#print axioms base_chordal
#print axioms adj_cross_label
#print axioms adj_same_part
#print axioms crossing_clique_part_injective
#print axioms cyclic_three_clique
#print axioms join_clique_bound
#print axioms base_clique_bound
#print axioms base_TT3Free
#print axioms join_TT3Free
#print axioms tower_structural
#print axioms complete_source_theorem
#print axioms closed_walk_shortcut
#print axioms legal_iff_no_monochromatic_induced
#print axioms legal_iff_no_monochromatic_simple

end
end RainbowTower
