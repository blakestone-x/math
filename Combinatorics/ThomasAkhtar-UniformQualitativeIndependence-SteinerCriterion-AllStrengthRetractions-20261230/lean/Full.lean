import Mathlib.Tactic
namespace BinaryStrength
open Finset

abbrev Pattern (l : ℕ) := Fin l → Bool

def flipPattern (l : ℕ) : Pattern l ≃ Pattern l where
  toFun p := fun j => !p j
  invFun p := fun j => !p j
  left_inv p := by funext j; simp
  right_inv p := by funext j; simp

def patternOnes (l : ℕ) (j : Fin l) : ℕ := ∑ p : Pattern l, if p j then 1 else 0

theorem patternOnes_double (l : ℕ) (j : Fin l) : patternOnes l j + patternOnes l j = 2^l := by
  have h : (∑ p : Pattern l, if p j then (1:ℕ) else 0) =
      ∑ p : Pattern l, if p j then 0 else 1 := by
    rw [← (flipPattern l).sum_comp (fun p : Pattern l => if p j then (0:ℕ) else 1)]
    apply sum_congr rfl
    intro p _
    cases hj : p j <;> simp [flipPattern,hj]
  unfold patternOnes
  nth_rw 2 [h]
  rw [← sum_add_distrib]
  have hh : (∑ p : Pattern l, ((if p j then (1:ℕ) else 0)+(if p j then 0 else 1))) =
      ∑ _ : Pattern l, (1:ℕ) := by
    apply sum_congr rfl
    intro p _
    cases p j <;> decide
  rw [hh,sum_const,card_univ,Fintype.card_fun,Fintype.card_bool,Fintype.card_fin]
  simp

abbrev Inside (l r : ℕ) := Pattern l ⊕ Fin r
abbrev Outside (l r e : ℕ) := Pattern l ⊕ (Fin (r+1) ⊕ Fin e)
abbrev Rows (l r e : ℕ) := Inside l r ⊕ Outside l r e

def anchor {l r e : ℕ} : Rows l r e → Bool
  | .inl _ => true
  | .inr _ => false

def assigned {l r e : ℕ} : Rows l r e → Pattern l
  | .inl (.inl p) => p
  | .inl (.inr _) => fun _ => false
  | .inr (.inl p) => p
  | .inr (.inr (.inl _)) => fun _ => true
  | .inr (.inr (.inr _)) => fun _ => false

theorem allPatterns (l r e : ℕ) (a : Bool) (p : Pattern l) :
    ∃ z : Rows l r e, anchor z = a ∧ assigned z = p := by
  cases a
  · exact ⟨Sum.inr (Sum.inl p),rfl,rfl⟩
  · exact ⟨Sum.inl (Sum.inl p),rfl,rfl⟩

theorem balancedCanonical (l r e : ℕ) (j : Fin l) :
    (∑ z : Rows l r e, if assigned z j then (1:ℕ) else 0) = 2^l+r+1 := by
  rw [Fintype.sum_sum_type]
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type]
  rw [Fintype.sum_sum_type]
  simp only [assigned, Bool.false_eq_true, ↓reduceIte, sum_const_zero,add_zero,
    sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one]
  change patternOnes l j + (patternOnes l j + (r+1)) = 2^l + r + 1
  have := patternOnes_double l j
  omega

theorem mixed_uniqueOutside {l r e : ℕ} (p : Pattern l)
    (h0 : p ≠ fun _ => false) (h1 : p ≠ fun _ => true)
    (z : Rows l r e) (ha : anchor z = false) (hp : assigned z = p) :
    z = Sum.inr (Sum.inl p) := by
  rcases z with z|z
  · contradiction
  · rcases z with q|z
    · change q=p at hp
      rw [hp]
    · rcases z with a|b
      · exact False.elim (h1 hp.symm)
      · exact False.elim (h0 hp.symm)

theorem mixedExists (l : ℕ) (hl : 2 ≤ l) :
    ∃ p : Pattern l, p ≠ (fun _ => false) ∧ p ≠ (fun _ => true) := by
  let p : Pattern l := fun j => decide (j.val=0)
  refine ⟨p,?_,?_⟩
  · intro h
    have hh := congrFun h (⟨0,by omega⟩ : Fin l)
    simp [p] at hh
  · intro h
    have hh := congrFun h (⟨1,by omega⟩ : Fin l)
    simp [p] at hh

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Covering support for one distinguished binary column and all further columns. -/
def FullSupport (A : Finset V) {l : ℕ} (f : V → Pattern l) : Prop :=
  ∀ p : Pattern l, (∃ v ∈ A, f v = p) ∧ (∃ v ∉ A, f v = p)

def col {l : ℕ} (f : V → Pattern l) (j : Fin l) : Finset V :=
  univ.filter (fun v => f v j = true)

theorem arbitraryGroundConstruction (l r e : ℕ) (A Y : Finset V) (x : V)
    (hl : 2 ≤ l) (hA : A.card = 2^l+r)
    (hAc : Fintype.card V-A.card = 2^l+(r+1)+e)
    (hAY : A ⊆ Y) (hxY : x ∈ Y) (hxA : x ∉ A) :
    ∃ f : V → Pattern l, FullSupport A f ∧
      (∀ j, (col f j).card = 2^l+r+1) ∧ ¬ FullSupport Y f := by
  classical
  obtain ⟨p,hp0,hp1⟩ := mixedExists l hl
  have hcardA : Fintype.card {v : V // v ∈ A} = Fintype.card (Inside l r) := by
    rw [Fintype.card_subtype]
    simp [hA]
  have hcardAc : Fintype.card {v : V // v ∉ A} = Fintype.card (Outside l r e) := by
    rw [Fintype.card_subtype_compl]
    rw [Fintype.card_subtype]
    simp [hAc,add_assoc]
  let eA := Fintype.equivOfCardEq hcardA
  let eAc := Fintype.equivOfCardEq hcardAc
  let eAc' := eAc.trans (Equiv.swap (eAc ⟨x,hxA⟩) (Sum.inl p))
  let E : V ≃ Rows l r e := (Equiv.sumCompl (fun v => v ∈ A)).symm.trans (eA.sumCongr eAc')
  have hEpos : ∀ v, v ∈ A → anchor (E v) = true := by
    intro v hv
    simp [E,Equiv.sumCompl_symm_apply_of_pos hv,Equiv.sumCongr_apply,anchor]
  have hEneg : ∀ v, v ∉ A → anchor (E v) = false := by
    intro v hv
    simp [E,Equiv.sumCompl_symm_apply_of_neg hv,Equiv.sumCongr_apply,anchor]
  have hEx : E x = Sum.inr (Sum.inl p) := by
    simp [E,Equiv.sumCompl_symm_apply_of_neg hxA,Equiv.sumCongr_apply,eAc']
  let f := fun v => assigned (E v)
  refine ⟨f,?_,?_,?_⟩
  · intro q
    obtain ⟨z,hz,hq⟩ := allPatterns l r e true q
    obtain ⟨z',hz',hq'⟩ := allPatterns l r e false q
    refine ⟨⟨E.symm z,?_,?_⟩,⟨E.symm z',?_,?_⟩⟩
    · by_contra hh
      have hc := hEneg (E.symm z) hh
      simp [hz] at hc
    · simpa [f] using hq
    · intro hh
      have hc := hEpos (E.symm z') hh
      simp [hz'] at hc
    · simpa [f] using hq'
  · intro j
    rw [col,card_filter]
    change (∑ v : V, if assigned (E v) j then (1:ℕ) else 0) = 2^l+r+1
    exact (E.sum_comp (fun z : Rows l r e => if assigned z j then (1:ℕ) else 0)).trans (balancedCanonical l r e j)
  · intro H
    obtain ⟨v,hvY,hv⟩ := (H p).2
    have hvA : v ∉ A := fun h => hvY (hAY h)
    have hEq : E v = E x := (mixed_uniqueOutside p hp0 hp1 (E v) (hEneg v hvA) hv).trans hEx.symm
    exact hvY (E.injective hEq ▸ hxY)

/-- The four cell sizes are each at least c, using their exact integer cardinal expressions. -/
def PairOK (c : ℕ) (A B : Finset V) : Prop :=
  c ≤ (A∩B).card ∧ (A∩B).card+c ≤ A.card ∧
  (A∩B).card+c ≤ B.card ∧ A.card+B.card+c ≤ Fintype.card V+(A∩B).card

theorem pairOK_cells (c : ℕ) (A B : Finset V) :
    PairOK c A B ↔ c ≤ (A∩B).card ∧ c ≤ (A \ B).card ∧
      c ≤ (B \ A).card ∧ c ≤ (A∪B)ᶜ.card := by
  have h1 := card_inter_add_card_sdiff A B
  have h2 := card_inter_add_card_sdiff B A
  rw [inter_comm B A] at h2
  have h3 := card_union_add_card_inter A B
  have h4 := card_compl_add_card (A∪B)
  unfold PairOK
  omega

theorem swapSizes (A Y X Z : Finset V)
    (hX : X ⊆ Y) (hZ : Z ⊆ Yᶜ \ A) (hcard : X.card = Z.card) :
    let B := (Y \ X) ∪ Z
    B.card = Y.card ∧ (Y∩B).card = Y.card-X.card ∧
      A∩B = (A∩Y) \ X := by
  have hd : Disjoint (Y \ X) Z := by
    rw [disjoint_left]
    intro v hv hz
    exact (mem_compl.mp (mem_sdiff.mp (hZ hz)).1) (mem_sdiff.mp hv).1
  have h1 : Y ∩ ((Y \ X) ∪ Z) = Y \ X := by
    ext v
    simp only [mem_inter,mem_union,mem_sdiff]
    have h := fun hz : v ∈ Z => mem_compl.mp (mem_sdiff.mp (hZ hz)).1
    tauto
  have h2 : A ∩ ((Y \ X) ∪ Z) = (A∩Y) \ X := by
    ext v
    simp only [mem_inter,mem_union,mem_sdiff]
    have h := fun hz : v ∈ Z => (mem_sdiff.mp (hZ hz)).2
    tauto
  dsimp
  refine ⟨?_,?_,h2⟩
  · rw [card_union_of_disjoint hd,card_sdiff_of_subset hX]
    have := card_le_card hX
    omega
  · rw [h1,card_sdiff_of_subset hX]

theorem separatingSwap (c n : ℕ) (A Y : Finset V)
    (hc : 2 ≤ c) (hn : 2*c+1 ≤ n) (hA : A.card = n-1)
    (hY : n ≤ Y.card) (hYc : n ≤ Yᶜ.card)
    (hr : c ≤ (A∩Y).card) (hnot : ¬ A ⊆ Y) :
    ∃ B : Finset V, B.card = Y.card ∧ PairOK c A B ∧ ¬ PairOK c Y B := by
  let r := (A∩Y).card
  have hAr := card_inter_add_card_sdiff A Y
  have hnot' := card_pos.mpr (sdiff_nonempty.mpr hnot)
  have hrle : r ≤ n-2 := by dsimp [r]; omega
  have hAc : Yᶜ ∩ A = A \ Y := by
    ext v
    simp [mem_compl,mem_sdiff]
    tauto
  have hZsize : r+1 ≤ (Yᶜ \ A).card := by
    have hh := card_inter_add_card_sdiff Yᶜ A
    rw [hAc] at hh
    omega
  have hXexist : ∃ X ⊆ Y, 0 < X.card ∧ X.card < c ∧
      c ≤ ((A∩Y) \ X).card ∧ ((A∩Y) \ X).card+c ≤ A.card := by
    by_cases hsmall : r+c ≤ A.card
    · have hnonempty : (Y \ A).Nonempty := by
        apply sdiff_nonempty.mpr
        intro hh
        have := card_le_card hh
        omega
      obtain ⟨v,hv⟩ := hnonempty
      have hvm := mem_sdiff.mp hv
      refine ⟨{v},singleton_subset_iff.mpr hvm.1,by simp,by simpa using hc,?_,?_⟩
      all_goals
        have he : (A∩Y) \ {v} = A∩Y := by
          ext w
          simp only [mem_sdiff,mem_inter,mem_singleton]
          constructor
          · tauto
          · intro hw
            refine ⟨hw,?_⟩
            rintro rfl
            exact hvm.2 hw.1
        rw [he]
      · exact hr
      · exact hsmall
    · let k := r-(A.card-c)
      have hk0 : 0 < k := by dsimp [k]; omega
      have hkc : k < c := by dsimp [k]; omega
      have hkr : k ≤ (A∩Y).card := by dsimp [k,r]; omega
      obtain ⟨X,hX,hXc⟩ := exists_subset_card_eq hkr
      refine ⟨X,hX.trans inter_subset_right,by omega,by omega,?_,?_⟩
      all_goals rw [card_sdiff_of_subset hX,hXc]; dsimp [k] ; omega
  obtain ⟨X,hX,hX0,hXlt,hXA,hAX⟩ := hXexist
  have hXle : X.card ≤ (Yᶜ \ A).card := by dsimp [r] at hZsize; omega
  obtain ⟨Z,hZ,hZc⟩ := exists_subset_card_eq hXle
  let B := (Y \ X) ∪ Z
  have hs := swapSizes A Y X Z hX hZ hZc.symm
  change B.card=Y.card ∧ (Y∩B).card=Y.card-X.card ∧ A∩B=(A∩Y) \ X at hs
  have hSize := card_compl_add_card Y
  have hsBound : (A∩B).card+c ≤ A.card := hs.2.2 ▸ hAX
  refine ⟨B,hs.1,?_,?_⟩
  · unfold PairOK
    rw [hs.1,hs.2.2]
    omega
  · intro h
    have hh := h.2.1
    rw [hs.2.1] at hh
    have := card_le_card hX
    omega

def bit (A : Finset V) (v : V) : Bool := decide (v ∈ A)

def cell (A B : Finset V) (a b : Bool) : Finset V :=
  univ.filter (fun v => bit A v = a ∧ bit B v = b)

theorem cell_mem (A B : Finset V) (a b : Bool) (v : V) :
    v ∈ cell A B a b ↔ bit A v = a ∧ bit B v = b := by simp [cell]

theorem cells_card_iff (c : ℕ) (A B : Finset V) :
    PairOK c A B ↔ ∀ a b, c ≤ (cell A B a b).card := by
  rw [pairOK_cells]
  have h11 : cell A B true true = A∩B := by ext v; simp [cell,bit]
  have h10 : cell A B true false = A \ B := by ext v; simp [cell,bit]
  have h01 : cell A B false true = B \ A := by ext v; simp [cell,bit,and_comm]
  have h00 : cell A B false false = (A∪B)ᶜ := by ext v; simp [cell,bit]
  constructor
  · intro h a b
    cases a <;> cases b
    · simpa [h00] using h.2.2.2
    · simpa [h01] using h.2.2.1
    · simpa [h10] using h.2.1
    · simpa [h11] using h.1
  · intro h
    exact ⟨h11 ▸ h true true,h10 ▸ h true false,h01 ▸ h false true,h00 ▸ h false false⟩

def JointSupport (A B : Finset V) {l : ℕ} (g : V → Pattern l) : Prop :=
  ∀ a b (p : Pattern l), ∃ v ∈ cell A B a b, g v = p

theorem pairExtension_iff (l : ℕ) (A B : Finset V) :
    PairOK (2^l) A B ↔ ∃ g : V → Pattern l, JointSupport A B g := by
  classical
  rw [cells_card_iff]
  constructor
  · intro h
    have hC : ∀ a b, Fintype.card (Pattern l) ≤ Fintype.card ↥(cell A B a b) := by
      intro a b
      simpa using h a b
    let E := fun a b => (Fintype.equivFin (Pattern l)).toEmbedding.trans
      ((Fin.castLEEmb (hC a b)).trans (Fintype.equivFin ↥(cell A B a b)).symm.toEmbedding)
    let gCell : Bool → Bool → V → Pattern l := fun a b v =>
      if hv : ∃ p : Pattern l, (E a b p).val = v then Classical.choose hv
      else fun _ => false
    let g : V → Pattern l := fun v => gCell (bit A v) (bit B v) v
    refine ⟨g,?_⟩
    intro a b p
    let v := (E a b p).val
    have hm : v ∈ cell A B a b := (E a b p).property
    have hb := (cell_mem A B a b v).mp hm
    refine ⟨v,hm,?_⟩
    change gCell (bit A v) (bit B v) v = p
    rw [hb.1,hb.2]
    have he : ∃ q : Pattern l, (E a b q).val=v := ⟨p,rfl⟩
    change (if hv : ∃ q : Pattern l, (E a b q).val=v then Classical.choose hv else fun _ => false) = p
    rw [dif_pos he]
    have hchosen := Classical.choose_spec he
    exact (E a b).injective (Subtype.ext hchosen)
  · rintro ⟨g,hg⟩ a b
    choose v hv hp using hg a b
    have hinj : Function.Injective (fun p : Pattern l => (⟨v p,hv p⟩ : ↥(cell A B a b))) := by
      intro p q he
      have he' : v p=v q := congrArg Subtype.val he
      rw [← hp p,← hp q,he']
    have h := Fintype.card_le_of_injective _ hinj
    simpa using h

def prepend {l : ℕ} (B : Finset V) (g : V → Pattern l) (v : V) : Pattern (l+1) :=
  Fin.cases (bit B v) (g v)

theorem jointFullSupport {l : ℕ} (A B : Finset V) (g : V → Pattern l) :
    JointSupport A B g ↔ FullSupport A (prepend B g) := by
  constructor
  · intro h p
    let q : Pattern l := fun j => p j.succ
    obtain ⟨v,hv,hq⟩ := h true (p 0) q
    obtain ⟨w,hw,hq'⟩ := h false (p 0) q
    have hv' := (cell_mem A B true (p 0) v).mp hv
    have hw' := (cell_mem A B false (p 0) w).mp hw
    refine ⟨⟨v,by simpa [bit] using hv'.1,?_⟩,⟨w,by simpa [bit] using hw'.1,?_⟩⟩
    · funext j
      refine Fin.cases ?_ (fun j => ?_) j
      · exact hv'.2
      · simpa [prepend,q] using congrFun hq j
    · funext j
      refine Fin.cases ?_ (fun j => ?_) j
      · exact hw'.2
      · simpa [prepend,q] using congrFun hq' j
  · intro h a b p
    let P : Pattern (l+1) := Fin.cases b p
    cases a
    · obtain ⟨v,hv,hvp⟩ := (h P).2
      refine ⟨v,(cell_mem A B false b v).mpr ⟨by simpa [bit] using hv,?_⟩,?_⟩
      · simpa [prepend,P] using congrFun hvp 0
      · funext j
        simpa [prepend,P] using congrFun hvp j.succ
    · obtain ⟨v,hv,hvp⟩ := (h P).1
      refine ⟨v,(cell_mem A B true b v).mpr ⟨by simpa [bit] using hv,?_⟩,?_⟩
      · simpa [prepend,P] using congrFun hvp 0
      · funext j
        simpa [prepend,P] using congrFun hvp j.succ

theorem prepend_col_zero {l : ℕ} (B : Finset V) (g : V → Pattern l) : col (prepend B g) 0 = B := by
  ext v
  simp [col,prepend,bit]

theorem bit_col {l : ℕ} (f : V → Pattern l) (v : V) (j : Fin l) : bit (col f j) v = f v j := by
  cases h : f v j <;> simp [bit,col,h]

theorem fullSupport_compl {l : ℕ} (A : Finset V) (f : V → Pattern l) :
    FullSupport Aᶜ f ↔ FullSupport A f := by
  unfold FullSupport
  simp only [mem_compl,not_not]
  constructor <;> intro h p <;> exact (h p).symm

theorem pairOK_compl (c : ℕ) (A B : Finset V) : PairOK c Aᶜ B ↔ PairOK c A B := by
  rw [cells_card_iff,cells_card_iff]
  have h : ∀ a b, cell Aᶜ B a b = cell A B (!a) b := by
    intro a b
    cases a <;> ext v <;> simp [cell,bit,mem_compl]
  constructor
  · intro h' a b
    have hh := h' (!a) b
    rw [h] at hh
    simpa using hh
  · intro h' a b
    rw [h]
    exact h' (!a) b

/-- A map on oriented columns preserving full support of every length l+2 tuple. -/
def PreservesSupport (l : ℕ) (F : Finset V → Finset V) : Prop :=
  ∀ (A : Finset V) (f : V → Pattern (l+1)),
    FullSupport A f → FullSupport (F A) (fun v j => bit (F (col f j)) v)

theorem preserves_pair {l : ℕ} (F : Finset V → Finset V) (hF : PreservesSupport l F)
    (A B : Finset V) (h : PairOK (2^l) A B) : PairOK (2^l) (F A) (F B) := by
  obtain ⟨g,hg⟩ := (pairExtension_iff l A B).mp h
  let f := prepend B g
  have hf : FullSupport A f := (jointFullSupport A B g).mp hg
  let f' := fun v j => bit (F (col f j)) v
  have hf' : FullSupport (F A) f' := hF A f hf
  let g' : V → Pattern l := fun v j => f' v j.succ
  have he : prepend (F B) g' = f' := by
    funext v j
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [prepend,f',f,prepend_col_zero]
    · rfl
  apply (pairExtension_iff l (F A) (F B)).mpr
  exact ⟨g',(jointFullSupport (F A) (F B) g').mpr (he.symm ▸ hf')⟩

def Balanced (n : ℕ) (A : Finset V) : Prop := n ≤ A.card ∧ n ≤ Aᶜ.card

def Valid (c : ℕ) (A : Finset V) : Prop := 2*c ≤ A.card ∧ 2*c ≤ Aᶜ.card

/-- Main no-retraction theorem in oriented finite column semantics. -/
theorem noBalancedRetraction (l n : ℕ) (hl : 1 ≤ l) (hn : 2^(l+1)+1 ≤ n)
    (hN : 2*n ≤ Fintype.card V) (hN' : Fintype.card V < 2*n+2)
    (F : Finset V → Finset V) (hvalid : ∀ A, Valid (2^l) A → Balanced n (F A))
    (hfix : ∀ A, Balanced n A → F A = A) (hpres : PreservesSupport l F) : False := by
  let c := 2^l
  have hc : 2 ≤ c := by
    unfold c
    exact Nat.le_trans (by decide : 2 ≤ 2^1) (Nat.pow_le_pow_right (by decide : 0 < 2) hl)
  have hnc : 2*c+1 ≤ n := by dsimp [c]; rw [pow_succ] at hn; omega
  obtain ⟨A,_,hA⟩ := exists_subset_card_eq (s:=(univ : Finset V)) (n:=n-1) (by simp; omega)
  have hAc := card_compl_add_card A
  have hAv : Valid c A := by unfold Valid; omega
  have hFA : Balanced n (F A) := hvalid A hAv
  have hsplit := card_inter_add_card_sdiff A (F A)
  have horient : ∃ Y : Finset V, (Y=F A ∨ Y=(F A)ᶜ) ∧ Balanced n Y ∧ c ≤ (A∩Y).card := by
    by_cases h : c ≤ (A∩F A).card
    · exact ⟨F A,Or.inl rfl,hFA,h⟩
    · have he : A∩(F A)ᶜ = A \ F A := by ext v; simp
      refine ⟨(F A)ᶜ,Or.inr rfl,⟨hFA.2,by simpa using hFA.1⟩,?_⟩
      rw [he]
      omega
  obtain ⟨Y,hYeq,hY,hr⟩ := horient
  have hAY : A ⊆ Y := by
    by_contra h
    obtain ⟨B,hBY,hAB,hBad⟩ := separatingSwap c n A Y hc hnc hA hY.1 hY.2 hr h
    have hB : Balanced n B := by
      unfold Balanced
      rw [hBY,card_compl,hBY]
      exact ⟨hY.1,by simpa [card_compl] using hY.2⟩
    have hFB := preserves_pair F hpres A B hAB
    rw [hfix B hB] at hFB
    rcases hYeq with hYeq|hYeq
    · exact hBad (hYeq.symm ▸ hFB)
    · exact hBad (hYeq.symm ▸ (pairOK_compl c (F A) B).mpr hFB)
  have hXY : (Y \ A).Nonempty := by
    apply sdiff_nonempty.mpr
    intro he
    have hle := card_le_card he
    have hh := hY.1
    omega
  obtain ⟨x,hx⟩ := hXY
  have hx' := mem_sdiff.mp hx
  let r := n-1-2^(l+1)
  let e := Fintype.card V-2*n+1
  have hrA : A.card = 2^(l+1)+r := by dsimp [r]; omega
  have hrAc : Fintype.card V-A.card = 2^(l+1)+(r+1)+e := by dsimp [r,e]; omega
  obtain ⟨f,hf,hfc,hmiss⟩ := arbitraryGroundConstruction (l+1) r e A Y x (by omega) hrA hrAc hAY hx'.1 hx'.2
  have hfc' : ∀ j, Balanced n (col f j) := by
    intro j
    have h := hfc j
    have hh : (col f j).card = n := by dsimp [r] at h; omega
    unfold Balanced
    rw [card_compl,hh]
    omega
  have hff := hpres A f hf
  have hEq : (fun v j => bit (F (col f j)) v) = f := by
    funext v j
    rw [hfix (col f j) (hfc' j),bit_col]
  rw [hEq] at hff
  rcases hYeq with hYeq|hYeq
  · exact hmiss (hYeq.symm ▸ hff)
  · exact hmiss (hYeq.symm ▸ (fullSupport_compl (F A) f).mpr hff)

theorem bit_compl (A : Finset V) (v : V) : bit Aᶜ v = !bit A v := by
  by_cases h : v ∈ A <;> simp [bit,h]

theorem col_orientation_invariance {l : ℕ} (A : Finset V) (f g : V → Pattern l)
    (h : ∀ j, col g j = col f j ∨ col g j = (col f j)ᶜ)
    (hf : FullSupport A f) : FullSupport A g := by
  classical
  intro p
  let q : Pattern l := fun j => if col g j = col f j then p j else !p j
  have hq : ∀ v, f v=q → g v=p := by
    intro v hv
    funext j
    by_cases he : col g j = col f j
    · have hb := congrArg (fun S : Finset V => bit S v) he
      simp only [bit_col] at hb
      rw [hb,hv]
      simp [q,he]
    · have he' := (h j).resolve_left he
      have hb := congrArg (fun S : Finset V => bit S v) he'
      simp only [bit_col,bit_compl] at hb
      rw [hb,hv]
      simp [q,he]
  obtain ⟨⟨v,hv,hvq⟩,⟨w,hw,hwq⟩⟩ := hf q
  exact ⟨⟨v,hv,hq v hvq⟩,⟨w,hw,hq w hwq⟩⟩

def partitionSetoid : Setoid (Finset V) where
  r A B := A=B ∨ A=Bᶜ
  iseqv := by
    constructor
    · intro A; exact Or.inl rfl
    · intro A B h
      rcases h with h|h
      · exact Or.inl h.symm
      · exact Or.inr (by simp [h])
    · intro A B C h1 h2
      rcases h1 with h1|h1 <;> rcases h2 with h2|h2
      · exact Or.inl (h1.trans h2)
      · exact Or.inr (h1.trans h2)
      · exact Or.inr (by rw [h1,h2])
      · exact Or.inl (by rw [h1,h2,compl_compl])

abbrev Part (V : Type*) [Fintype V] [DecidableEq V] := Quotient (partitionSetoid (V:=V))

def part (A : Finset V) : Part V := Quotient.mk _ A

theorem part_eq_iff (A B : Finset V) : part A = part B ↔ A=B ∨ A=Bᶜ := Quotient.eq

/-- The actual unordered partitions admit a full-support oriented tuple. -/
def Edge (l : ℕ) (q0 : Part V) (q : Fin (l+1) → Part V) : Prop :=
  ∃ (A : Finset V) (f : V → Pattern (l+1)),
    part A=q0 ∧ (∀ j, part (col f j)=q j) ∧ FullSupport A f

theorem edge_any_orientation (l : ℕ) (A : Finset V) (f : V → Pattern (l+1))
    (H : Edge l (part A) (fun j => part (col f j))) : FullSupport A f := by
  obtain ⟨B,g,hB,hg,hfs⟩ := H
  have hA := (part_eq_iff A B).mp hB.symm
  have hf : FullSupport B f := col_orientation_invariance B g f
    (fun j => (part_eq_iff _ _).mp (hg j).symm) hfs
  rcases hA with hA|hA
  · exact hA.symm ▸ hf
  · exact hA.symm ▸ (fullSupport_compl B f).mpr hf

theorem col_bitset {l : ℕ} (S : Fin l → Finset V) (j : Fin l) :
    col (fun v j => bit (S j) v) j = S j := by ext v; simp [col,bit]

/-- No map of the actual unordered complement-quotient partitions is a retraction
    onto the balanced induced subhypergraph with the full-support edge relation. -/
theorem noQuotientRetraction (l n : ℕ) (hl : 1 ≤ l) (hn : 2^(l+1)+1 ≤ n)
    (hN : 2*n ≤ Fintype.card V) (hN' : Fintype.card V < 2*n+2)
    (R : Part V → Part V)
    (hvalid : ∀ A : Finset V, Valid (2^l) A → ∃ Y, part Y=R (part A) ∧ Balanced n Y)
    (hfix : ∀ A : Finset V, Balanced n A → R (part A)=part A)
    (hpres : ∀ q0 q, Edge l q0 q → Edge l (R q0) (fun j => R (q j))) : False := by
  classical
  let F : Finset V → Finset V := fun A =>
    if h : Balanced n A then A
    else if h' : Valid (2^l) A then Classical.choose (hvalid A h')
    else Quotient.out (R (part A))
  have hFfix : ∀ A, Balanced n A → F A=A := by
    intro A h
    simp [F,h]
  have hFvalid : ∀ A, Valid (2^l) A → Balanced n (F A) := by
    intro A hv
    by_cases hb : Balanced n A
    · simpa [hFfix A hb] using hb
    · have hh := (Classical.choose_spec (hvalid A hv)).2
      simpa [F,hb,hv] using hh
  have hFpart : ∀ A, part (F A)=R (part A) := by
    intro A
    by_cases hb : Balanced n A
    · simpa [hFfix A hb] using (hfix A hb).symm
    · by_cases hv : Valid (2^l) A
      · have hh := (Classical.choose_spec (hvalid A hv)).1
        simpa [F,hb,hv] using hh
      · simp [F,hb,hv,part,Quotient.out_eq]
  have hFpres : PreservesSupport l F := by
    intro A f hf
    have h0 : Edge l (part A) (fun j => part (col f j)) := ⟨A,f,rfl,fun _ => rfl,hf⟩
    have h1 := hpres _ _ h0
    apply edge_any_orientation l
    simp only [col_bitset,hFpart]
    exact h1
  exact noBalancedRetraction l n hl hn hN hN' F hFvalid hFfix hFpres

theorem fixedBit_double (l : ℕ) (j : Fin l) (b : Bool) :
    2 * Fintype.card {p : Pattern l // p j=b} = 2^l := by
  cases b
  · rw [Fintype.card_subtype,card_filter]
    have h : (∑ p : Pattern l, if p j = false then (1:ℕ) else 0) = patternOnes l j := by
      rw [← (flipPattern l).sum_comp (fun p : Pattern l => if p j = false then (1:ℕ) else 0)]
      unfold patternOnes
      apply sum_congr rfl
      intro p _
      cases h : p j <;> simp [flipPattern,h]
    rw [h]
    have := patternOnes_double l j
    omega
  · rw [Fintype.card_subtype,card_filter]
    change 2 * patternOnes l j = 2^l
    have := patternOnes_double l j
    omega

theorem supportValid (l : ℕ) (A : Finset V) (f : V → Pattern (l+1)) (h : FullSupport A f) :
    Valid (2^l) A ∧ ∀ j, Valid (2^l) (col f j) := by
  classical
  choose vp hvp hp using fun p => (h p).1
  choose vm hvm hm using fun p => (h p).2
  have hpInj : Function.Injective (fun p : Pattern (l+1) => (⟨vp p,hvp p⟩ : ↥A)) := by
    intro p q he
    have hq : vp p=vp q := congrArg Subtype.val he
    rw [← hp p,← hp q,hq]
  have hmInj : Function.Injective (fun p : Pattern (l+1) => (⟨vm p,mem_compl.mpr (hvm p)⟩ : ↥Aᶜ)) := by
    intro p q he
    have hq : vm p=vm q := congrArg Subtype.val he
    rw [← hm p,← hm q,hq]
  have hc1 := Fintype.card_le_of_injective _ hpInj
  have hc2 := Fintype.card_le_of_injective _ hmInj
  simp [pow_succ] at hc1 hc2
  constructor
  · unfold Valid
    rw [card_compl]
    omega
  · intro j
    have hall : ∀ b : Bool, 2^ (l+1) ≤ (univ.filter (fun v => f v j=b)).card := by
      intro b
      let W : Bool × {p : Pattern (l+1) // p j=b} → V :=
        fun z => if z.1 then vp z.2.val else vm z.2.val
      have hW : ∀ z, f (W z)=z.2.val := by
        rintro ⟨a,p⟩
        cases a <;> simp [W,hp,hm]
      have hWa : ∀ z, bit A (W z)=z.1 := by
        rintro ⟨a,p⟩
        cases a <;> simp [W,bit,hvp,hvm]
      have hi : Function.Injective (fun z => (⟨W z,mem_filter.mpr ⟨mem_univ _,by rw [hW]; exact z.2.property⟩⟩ :
          ↥(univ.filter (fun v => f v j=b)))) := by
        intro z z' he
        have hEq : W z=W z' := congrArg Subtype.val he
        apply Prod.ext
        · rw [← hWa z,← hWa z',hEq]
        · apply Subtype.ext
          rw [← hW z,← hW z',hEq]
      have hh := Fintype.card_le_of_injective _ hi
      rw [Fintype.card_prod,Fintype.card_bool,Fintype.card_coe, fixedBit_double] at hh
      exact hh
    have h1 := hall true
    change 2^(l+1) ≤ (col f j).card at h1
    have h0 := hall false
    have he : (univ.filter (fun v => f v j=false)) = (col f j)ᶜ := by ext v; cases h : f v j <;> simp [col,h]
    rw [he] at h0
    change (2*2^l ≤ (col f j).card) ∧ (2*2^l ≤ (col f j)ᶜ.card)
    rw [pow_succ] at h0 h1
    omega

theorem supportDistinctAnchor {l : ℕ} (A : Finset V) (f : V → Pattern l)
    (h : FullSupport A f) (j : Fin l) : part A ≠ part (col f j) := by
  intro he
  rcases (part_eq_iff _ _).mp he with he|he
  · obtain ⟨v,hv,hp⟩ := (h (fun _ => false)).1
    rw [he] at hv
    have hh := (mem_filter.mp hv).2
    rw [hp] at hh
    contradiction
  · obtain ⟨v,hv,hp⟩ := (h (fun _ => true)).1
    rw [he] at hv
    have hh := mem_compl.mp hv
    exact hh (mem_filter.mpr ⟨mem_univ _,by rw [hp]⟩)

theorem supportDistinctCols {l : ℕ} (A : Finset V) (f : V → Pattern l)
    (h : FullSupport A f) (j k : Fin l) (hj : j ≠ k) : part (col f j) ≠ part (col f k) := by
  intro he
  rcases (part_eq_iff _ _).mp he with he|he
  · let p : Pattern l := fun i => decide (i=j)
    obtain ⟨v,_,hp⟩ := (h p).1
    have hv : v ∈ col f j := mem_filter.mpr ⟨mem_univ _,by simp [hp,p]⟩
    rw [he] at hv
    have hv' := (mem_filter.mp hv).2
    simp [hp,p,hj.symm] at hv'
  · obtain ⟨v,_,hp⟩ := (h (fun _ => true)).1
    have hv : v ∈ col f j := mem_filter.mpr ⟨mem_univ _,by rw [hp]⟩
    rw [he] at hv
    exact (mem_compl.mp hv) (mem_filter.mpr ⟨mem_univ _,by rw [hp]⟩)

theorem edgeActualVertices (l : ℕ) (q0 : Part V) (q : Fin (l+1) → Part V)
    (h : Edge l q0 q) :
    (∃ A : Finset V, Valid (2^l) A ∧ part A=q0) ∧
    (∀ j, ∃ B : Finset V, Valid (2^l) B ∧ part B=q j) ∧
    (∀ j, q0 ≠ q j) ∧ Function.Injective q := by
  obtain ⟨A,f,hA,hq,hf⟩ := h
  have hv := supportValid l A f hf
  refine ⟨⟨A,hv.1,hA⟩,fun j => ⟨col f j,hv.2 j,hq j⟩,?_,?_⟩
  · intro j
    rw [← hA,← hq j]
    exact supportDistinctAnchor A f hf j
  · intro j k he
    by_contra hne
    exact supportDistinctCols A f hf j k hne ((hq j).trans (he.trans (hq k).symm))

theorem boundaryEquality (l : ℕ) (A : Finset V) :
    Valid (2^l) A ↔ Balanced (2^(l+1)) A := by
  simp [Valid,Balanced,pow_succ,mul_comm]

def QValid (c : ℕ) (q : Part V) : Prop := ∃ A : Finset V, Valid c A ∧ part A=q
def QBalanced (n : ℕ) (q : Part V) : Prop := ∃ A : Finset V, Balanced n A ∧ part A=q

/-- Retractions with actual valid vertex domain and balanced codomain, on unordered partitions. -/
def Retracts (l n : ℕ) (V : Type*) [Fintype V] [DecidableEq V] : Prop :=
  ∃ R : {q : Part V // QValid (2^l) q} → {q : Part V // QBalanced n q},
    (∀ q, QBalanced n q.val → (R q).val=q.val) ∧
    (∀ (q0 : {q : Part V // QValid (2^l) q}) (q : Fin (l+1) → {q : Part V // QValid (2^l) q}),
      Edge l q0.val (fun j => (q j).val) →
      Edge l (R q0).val (fun j => (R (q j)).val))

theorem noActualRetraction (l n : ℕ) (hl : 1 ≤ l) (hn : 2^(l+1)+1 ≤ n)
    (hN : 2*n ≤ Fintype.card V) (hN' : Fintype.card V < 2*n+2) :
    ¬ Retracts l n V := by
  classical
  rintro ⟨R,hfix,hpres⟩
  let R' : Part V → Part V := fun q =>
    if hv : QValid (2^l) q then (R ⟨q,hv⟩).val else q
  have hvBal : ∀ A : Finset V, Balanced n A → Valid (2^l) A := by
    intro A ha
    unfold Balanced at ha
    unfold Valid
    rw [pow_succ] at hn
    omega
  apply noQuotientRetraction l n hl hn hN hN' R'
  · intro A hv
    have hq : QValid (2^l) (part A) := ⟨A,hv,rfl⟩
    obtain ⟨Y,hY,hYeq⟩ := (R ⟨part A,hq⟩).property
    exact ⟨Y,by simpa [R',hq] using hYeq,hY⟩
  · intro A ha
    have hq : QValid (2^l) (part A) := ⟨A,hvBal A ha,rfl⟩
    have hB : QBalanced n (part A) := ⟨A,ha,rfl⟩
    simpa [R',hq] using hfix ⟨part A,hq⟩ hB
  · intro q0 q he
    have hv := edgeActualVertices l q0 q he
    let q0' : {q : Part V // QValid (2^l) q} := ⟨q0,hv.1⟩
    let q' : Fin (l+1) → {q : Part V // QValid (2^l) q} := fun j => ⟨q j,hv.2.1 j⟩
    have hh := hpres q0' q' he
    have eq0 : R' q0 = (R q0').val := by
      unfold R'
      rw [dif_pos (show QValid (2^l) q0 from hv.1)]
    have eq1 : ∀ j, R' (q j) = (R (q' j)).val := by
      intro j
      unfold R'
      rw [dif_pos (show QValid (2^l) (q j) from hv.2.1 j)]
    have eqf : (fun j => R' (q j))=(fun j => (R (q' j)).val) := funext eq1
    rw [eq0,eqf]
    exact hh

theorem actualRetractionBoundary (l n : ℕ) (hl : 1 ≤ l)
    (hFeasible : 2^(l+2) ≤ Fintype.card V)
    (hN : 2*n ≤ Fintype.card V) (hN' : Fintype.card V < 2*n+2) :
    Retracts l n V ↔ n=2^(l+1) := by
  constructor
  · intro H
    have hnle : 2^(l+1) ≤ n := by
      have he : 2^(l+2)=2^(l+1)*2 := by rw [pow_succ]
      rw [he] at hFeasible
      omega
    by_contra h
    exact noActualRetraction l n hl (by omega) hN hN' H
  · intro hn
    subst n
    have h : ∀ q : Part V, QValid (2^l) q → QBalanced (2^(l+1)) q := by
      rintro q ⟨A,hA,he⟩
      exact ⟨A,(boundaryEquality l A).mp hA,he⟩
    refine ⟨fun q => ⟨q.val,h q.val q.property⟩,fun _ _ => rfl,?_⟩
    intro q0 q he
    exact he

theorem balancedLiteral (n : ℕ) (A : Finset V)
    (hN : 2*n ≤ Fintype.card V) (hN' : Fintype.card V < 2*n+2) :
    Balanced n A ↔ A.card=n ∨ A.card=Fintype.card V-n := by
  have hc := card_compl_add_card A
  unfold Balanced
  omega

/-- Exact source threshold for every feasible binary strength t≥3,
    with n=floor(N/2) and the actual unordered-partition hypergraph. -/
theorem exactStrengthBoundary (t : ℕ) (ht : 3 ≤ t)
    (hFeasible : 2^t ≤ Fintype.card V) :
    Retracts (t-2) (Fintype.card V/2) V ↔
      Fintype.card V=2^t ∨ Fintype.card V=2^t+1 := by
  have ht' : t-2+2=t := by omega
  have hp : 2^t=2^(t-2+1)*2 := by rw [← pow_succ]; congr 1; omega
  rw [actualRetractionBoundary (t-2) (Fintype.card V/2) (by omega)
    (by simpa [ht'] using hFeasible) (by omega) (by omega)]
  omega

end BinaryStrength

#print axioms BinaryStrength.patternOnes_double
#print axioms BinaryStrength.allPatterns
#print axioms BinaryStrength.balancedCanonical
#print axioms BinaryStrength.mixed_uniqueOutside
#print axioms BinaryStrength.mixedExists
#print axioms BinaryStrength.arbitraryGroundConstruction
#print axioms BinaryStrength.pairOK_cells
#print axioms BinaryStrength.swapSizes
#print axioms BinaryStrength.separatingSwap
#print axioms BinaryStrength.cell_mem
#print axioms BinaryStrength.cells_card_iff
#print axioms BinaryStrength.pairExtension_iff
#print axioms BinaryStrength.jointFullSupport
#print axioms BinaryStrength.prepend_col_zero
#print axioms BinaryStrength.bit_col
#print axioms BinaryStrength.fullSupport_compl
#print axioms BinaryStrength.pairOK_compl
#print axioms BinaryStrength.preserves_pair
#print axioms BinaryStrength.noBalancedRetraction
#print axioms BinaryStrength.bit_compl
#print axioms BinaryStrength.col_orientation_invariance
#print axioms BinaryStrength.part_eq_iff
#print axioms BinaryStrength.edge_any_orientation
#print axioms BinaryStrength.col_bitset
#print axioms BinaryStrength.noQuotientRetraction
#print axioms BinaryStrength.fixedBit_double
#print axioms BinaryStrength.supportValid
#print axioms BinaryStrength.supportDistinctAnchor
#print axioms BinaryStrength.supportDistinctCols
#print axioms BinaryStrength.edgeActualVertices
#print axioms BinaryStrength.boundaryEquality
#print axioms BinaryStrength.noActualRetraction
#print axioms BinaryStrength.actualRetractionBoundary
#print axioms BinaryStrength.balancedLiteral
#print axioms BinaryStrength.exactStrengthBoundary
