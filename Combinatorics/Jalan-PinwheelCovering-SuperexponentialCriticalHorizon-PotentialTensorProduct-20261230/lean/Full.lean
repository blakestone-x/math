import Mathlib.Data.Int.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Order.SuccPred.LinearLocallyFinite
import Mathlib.Tactic

namespace PinwheelTensor

universe u

def Upper (L : ℤ) (h p : ℤ→ℤ) : Prop :=
  ∀ i : ℤ, h (i+1)-h i          ≤          L+p (i+1)-p i

def Exact (L : ℤ) (h p : ℤ→ℤ) : Prop :=
  ∀ i : ℤ, h (i+1)-h i = L+p (i+1)-p i

def Bounded (R : ℤ) (p : ℤ→ℤ) : Prop := ∀ i, 0         ≤         p i ∧ p i         ≤         R

theorem upper_telescoping (L : ℤ) (h p : ℤ→ℤ) (hu : Upper L h p) (i : ℤ) (d : ℕ) :
    h (i+d)-h i          ≤          L*d+p (i+d)-p i := by
  induction d with
  | zero => simp
  | succ d ih =>
    push_cast
    have hh := hu (i+d)
    rw [show i+((d:ℤ)+1)=i+d+1 by ring]
    linarith

theorem exact_telescoping (L : ℤ) (h p : ℤ→ℤ) (he : Exact L h p) (i : ℤ) (d : ℕ) :
    h (i+d)-h i = L*d+p (i+d)-p i := by
  induction d with
  | zero => simp
  | succ d ih =>
    push_cast
    have hh := he (i+d)
    rw [show i+((d:ℤ)+1)=i+d+1 by ring]
    linarith

theorem upper_between (L : ℤ) (h p : ℤ→ℤ) (hu : Upper L h p)
    (i j : ℤ) (hij : i          ≤          j) :
    h j-h i          ≤          L*(j-i)+p j-p i := by
  let d := (j-i).toNat
  have hd : (d:ℤ)=j-i := Int.toNat_of_nonneg (by omega)
  have hh := upper_telescoping L h p hu i d
  rw [hd,show i+(j-i)=j by ring] at hh
  exact hh

theorem exact_between (L : ℤ) (h p : ℤ→ℤ) (he : Exact L h p)
    (i j : ℤ) (hij : i          ≤          j) :
    h j-h i = L*(j-i)+p j-p i := by
  let d := (j-i).toNat
  have hd : (d:ℤ)=j-i := Int.toNat_of_nonneg (by omega)
  have hh := exact_telescoping L h p he i d
  rw [hd,show i+(j-i)=j by ring] at hh
  exact hh

theorem upper_tensor (L K : ℤ) (h p u q : ℤ→ℤ)
    (hL : 0         ≤         L) (hu : Upper L h p) (hv : Upper K u q) (hm : Monotone u) :
    Upper (L*K) (h∘u) (fun i => p (u i)+L*q i) := by
  intro i
  have hh := upper_between L h p hu (u i) (u (i+1)) (hm (by omega))
  have hq := hv i
  have hmul := mul_le_mul_of_nonneg_left hq hL
  dsimp
  nlinarith

theorem exact_tensor (L K : ℤ) (h p u q : ℤ→ℤ)
    (he : Exact L h p) (hv : Exact K u q) (hm : Monotone u) :
    Exact (L*K) (h∘u) (fun i => p (u i)+L*q i) := by
  intro i
  have hh := exact_between L h p he (u i) (u (i+1)) (hm (by omega))
  have hq := hv i
  dsimp
  rw [hh,hq]
  ring

theorem tensor_range (L R S : ℤ) (p u q : ℤ→ℤ) (hL : 0         ≤         L)
    (hp : Bounded R p) (hq : Bounded S q) :
    Bounded (R+L*S) (fun i => p (u i)+L*q i) := by
  intro i
  exact ⟨add_nonneg (hp (u i)).1 (mul_nonneg hL (hq i).1),
    add_le_add (hp (u i)).2 (mul_le_mul_of_nonneg_left (hq i).2 hL)⟩

theorem tensor_range_lt (L R K S : ℤ) (hL : 0 < L) (hR : R < L) (hK : S < K) :
    R+L*S < L*K := by
  have h : S+1         ≤         K := by omega
  have hh := mul_le_mul_of_nonneg_left h hL.le
  nlinarith

theorem lifted_upper_spacing (L R b : ℤ) (h p : ℤ→ℤ)
    (hL : 0         ≤         L) (hu : Upper L h p) (hp : Bounded R p)
    {i j : ℤ} (hij : i < j)
    (hlift : L*(b-1)+R+1         ≤         h j-h i) :
    b         ≤         j-i := by
  have hh := upper_between L h p hu i j hij.le
  by_contra! hn
  have hmul := mul_le_mul_of_nonneg_left (show j-i         ≤         b-1 by omega) hL
  have hpi := (hp i).1
  have hpj := (hp j).2
  linarith

theorem lifted_exact_spacing (L R b : ℤ) (h p : ℤ→ℤ)
    (hL : 2*R+1         ≤         L) (hR : 0         ≤         R) (he : Exact L h p) (hp : Bounded R p)
    {i j : ℤ} (hij : i         ≤         j) (hb : b         ≤         j-i) :
    L*(b-1)+R+1         ≤         h j-h i := by
  have hh := exact_between L h p he i j hij
  have hmul := mul_le_mul_of_nonneg_left hb (by omega : 0         ≤         L)
  have hpi := (hp i).2
  have hpj := (hp j).1
  linarith

def Legal {A : Type*} (period : A→ℤ) (use : A→Set ℤ) : Prop :=
  (∀ a b, a         ≠         b → Disjoint (use a) (use b)) ∧
  ∀ (a : A) (i j : ℤ), i∈use a → j∈use a → i < j → period a         ≤         j-i

def Hole {A : Type*} (use : A→Set ℤ) (t : ℤ) : Prop := ∀ a, t∉use a

def liftPeriod {B : Type*} (L R : ℤ) (periodB : B→ℤ) : B→ℤ :=
  fun b => L*(periodB b-1)+R+1

def compressedUse {B : Type*} (h : ℤ→ℤ) (useB : B→Set ℤ) : B→Set ℤ :=
  fun b => h ⁻¹' useB b

theorem compressed_legal {B : Type*} (L R : ℤ) (periodB : B→ℤ) (h p : ℤ→ℤ)
    (useB : B→Set ℤ) (hL : 0         ≤         L) (hu : Upper L h p) (hp : Bounded R p)
    (hm : StrictMono h) (hlegal : Legal (liftPeriod L R periodB) useB) :
    Legal periodB (compressedUse h useB) := by
  constructor
  · intro a b hn
    rw [Set.disjoint_left]
    intro t ha hb
    exact Set.disjoint_left.mp (hlegal.1 a b hn) ha hb
  · intro a i j hi hj hij
    exact lifted_upper_spacing L R (periodB a) h p hL hu hp hij
      (hlegal.2 a (h i) (h j) hi hj (hm hij))

def liftedUse {B : Type*} (h : ℤ→ℤ) (useB : B→Set ℤ) : B→Set ℤ :=
  fun b => h '' useB b

theorem lifted_legal {B : Type*} (L R : ℤ) (periodB : B→ℤ) (h p : ℤ→ℤ)
    (useB : B→Set ℤ) (hL : 2*R+1         ≤         L) (hR : 0         ≤         R) (he : Exact L h p) (hp : Bounded R p)
    (hm : StrictMono h) (hlegal : Legal periodB useB) :
    Legal (liftPeriod L R periodB) (liftedUse h useB) := by
  constructor
  · intro a b hn
    rw [Set.disjoint_left]
    rintro t ⟨i,hi,rfl⟩ ⟨j,hj,heq⟩
    have hij := hm.injective heq
    subst j
    exact Set.disjoint_left.mp (hlegal.1 a b hn) hi hj
  · rintro b _ _ ⟨i,hi,rfl⟩ ⟨j,hj,rfl⟩ hij
    have hij' := hm.lt_iff_lt.mp hij
    exact lifted_exact_spacing L R (periodB b) h p hL hR he hp hij'.le
      (hlegal.2 b i j hi hj hij')

def combineUse {A B : Type*} (useA : A→Set ℤ) (useB : B→Set ℤ) (h : ℤ→ℤ) :
    A⊕B→Set ℤ := Sum.elim useA (liftedUse h useB)

theorem combine_legal {A B : Type*} (L R : ℤ) (periodA : A→ℤ) (periodB : B→ℤ)
    (useA : A→Set ℤ) (useB : B→Set ℤ) (h p : ℤ→ℤ)
    (hL : 2*R+1         ≤         L) (hR : 0         ≤         R) (he : Exact L h p) (hp : Bounded R p)
    (hm : StrictMono h) (hA : Legal periodA useA) (hB : Legal periodB useB)
    (hhole : ∀ i, Hole useA (h i)) :
    Legal (Sum.elim periodA (liftPeriod L R periodB)) (combineUse useA useB h) := by
  have hl := lifted_legal L R periodB h p useB hL hR he hp hm hB
  constructor
  · intro a b hn
    cases a with
    | inl a =>
      cases b with
      | inl b => exact hA.1 a b (fun he => hn (congrArg Sum.inl he))
      | inr b =>
        rw [Set.disjoint_left]
        intro t ht hb
        obtain ⟨i,hi,rfl⟩ := hb
        exact hhole i a ht
    | inr a =>
      cases b with
      | inl b =>
        rw [Set.disjoint_left]
        intro t ha ht
        obtain ⟨i,hi,rfl⟩ := ha
        exact hhole i b ht
      | inr b => exact hl.1 a b (fun he => hn (congrArg Sum.inr he))
  · intro a i j hi hj hn
    cases a with
    | inl a => exact hA.2 a i j hi hj hn
    | inr b => exact hl.2 b i j hi hj hn

theorem combined_hole_iff {A B : Type*} (useA : A→Set ℤ) (useB : B→Set ℤ)
    (h : ℤ→ℤ) (hhole : ∀ i, Hole useA (h i))
    (hm : StrictMono h) (i : ℤ) :
    Hole (combineUse useA useB h) (h i) ↔ Hole useB i := by
  constructor
  · intro hc b hb
    exact hc (Sum.inr b) ⟨i,hb,rfl⟩
  · intro hb a
    cases a with
    | inl a => exact hhole i a
    | inr b =>
      rintro ⟨j,hj,he⟩
      exact hb b ((hm.injective he) ▸ hj)

def tensorAlphabet (L : ℤ) (P Q : Finset ℤ) : Finset ℤ :=
  (P.product Q).image (fun pq => pq.1+L*pq.2)

theorem tensor_label_injective (L R : ℤ) (P Q : Finset ℤ)
    (hL : 0 < L) (hR : R < L) (hp : ∀ p∈P, 0        ≤        p ∧ p        ≤        R) :
    Set.InjOn (fun pq : ℤ×ℤ => pq.1+L*pq.2) (↑(P.product Q) : Set (ℤ×ℤ)) := by
  rintro ⟨a,b⟩ ha ⟨a',b'⟩ ha' he
  have hpa := hp a (Finset.mem_product.mp ha).1
  have hpa' := hp a' (Finset.mem_product.mp ha').1
  change a+L*b=a'+L*b' at he
  have hb : b=b' := by
    by_contra hn
    rcases lt_or_gt_of_ne hn with hlt | hgt
    · have hm := mul_le_mul_of_nonneg_left (show b+1        ≤        b' by omega) hL.le
      nlinarith
    · have hm := mul_le_mul_of_nonneg_left (show b'+1        ≤        b by omega) hL.le
      nlinarith
  subst b'
  exact Prod.ext (by linarith) rfl

theorem tensor_alphabet_card (L R : ℤ) (P Q : Finset ℤ)
    (hL : 0 < L) (hR : R < L) (hp : ∀ p∈P, 0        ≤        p ∧ p        ≤        R) :
    (tensorAlphabet L P Q).card=P.card*Q.card := by
  unfold tensorAlphabet
  rw [Finset.card_image_of_injOn (tensor_label_injective L R P Q hL hR hp)]
  exact Finset.card_product P Q

theorem tensor_alphabet_range (L R S : ℤ) (P Q : Finset ℤ)
    (hL : 0        ≤        L) (hp : ∀ p∈P, 0        ≤        p ∧ p        ≤        R) (hq : ∀ q∈Q, 0        ≤        q ∧ q        ≤        S)
    (hp0 : 0∈P) (hq0 : 0∈Q) (hpR : R∈P) (hqS : S∈Q) :
    (∀ z∈tensorAlphabet L P Q, 0        ≤        z ∧ z        ≤        R+L*S) ∧
      0∈tensorAlphabet L P Q ∧ R+L*S∈tensorAlphabet L P Q := by
  refine ⟨?_,?_,?_⟩
  · intro z hz
    obtain ⟨⟨p,q⟩,hpq,rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨h1,h2⟩ := Finset.mem_product.mp hpq
    exact ⟨add_nonneg (hp _ h1).1 (mul_nonneg hL (hq _ h2).1),
      add_le_add (hp _ h1).2 (mul_le_mul_of_nonneg_left (hq _ h2).2 hL)⟩
  · exact Finset.mem_image.mpr ⟨(0,0),Finset.mem_product.mpr ⟨hp0,hq0⟩,by simp⟩
  · exact Finset.mem_image.mpr ⟨(R,S),Finset.mem_product.mpr ⟨hpR,hqS⟩,rfl⟩

theorem increasing_filled (L : ℤ) (h p : ℤ→ℤ) (hu : Upper L h p)
    (i : ℤ) (hgap : L+1        ≤        h (i+1)-h i) : p i < p (i+1) := by
  have hh := hu i
  linarith

theorem interior_card_bound (L : ℤ) (P : Finset ℤ) (h p : ℤ→ℤ)
    (hp : ∀ i, p i∈P) (hu : Upper L h p) (i : ℤ) (n : ℕ)
    (hgap : ∀ k : Fin n, L+1        ≤        h (i+1+(k.val:ℤ)+1)-h (i+1+(k.val:ℤ))) :
    n+1        ≤        P.card := by
  let f : Fin (n+1)→P := fun k => ⟨p (i+1+(k.val:ℤ)),hp _⟩
  have hmono : StrictMono (fun k : Fin (n+1) => (f k:ℤ)) := by
    rw [Fin.strictMono_iff_lt_succ]
    intro k
    have hh := increasing_filled L h p hu (i+1+(k.val:ℤ)) (hgap k)
    simpa [f,Fin.val_succ,Nat.cast_succ,add_assoc] using hh
  have hI : Function.Injective f := fun a b he => hmono.injective (congrArg Subtype.val he)
  simpa using Fintype.card_le_of_injective f hI

theorem amplify_upper_interval (L : ℤ) (P : Finset ℤ) (h p : ℤ→ℤ)
    (hL : 0        ≤        L) (hp : ∀ i, p i∈P) (hu : Upper L h p)
    (i j : ℤ) (hij : i < j)
    (hinterior : ∀ k : ℤ, i < k → k+1 < j → L+1        ≤        h (k+1)-h k) :
    h j-h i         ≤         (P.card+1:ℤ)*L+p j-p i := by
  have hd : (j-i-1).toNat+1 = (j-i).toNat := by omega
  have hc : (j-i-1).toNat        ≤        P.card := by
    by_cases hzero : (j-i-1).toNat=0
    · simp [hzero]
    · obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero hzero
      rw [hn]
      apply interior_card_bound L P h p hp hu i n
      intro k
      apply hinterior
      · omega
      · have hk := k.isLt
        omega
  have hc' : j-i        ≤        (P.card+1:ℤ) := by omega
  have hh := upper_between L h p hu i j hij.le
  have hm := mul_le_mul_of_nonneg_right hc' hL
  nlinarith

theorem amplify_filled_spacing (L R : ℤ) (h p : ℤ→ℤ) (F : Set ℤ)
    (hL : R < L) (hR : 0        ≤        R) (he : Exact L h p) (hp : Bounded R p)
    (hinc : ∀ i, i∈F → i+1∈F → p i < p (i+1))
    (hm : StrictMono h) :
    ∀ a b, a∈h '' F → b∈h '' F → a < b → L+1        ≤        b-a := by
  rintro _ _ ⟨i,hi,rfl⟩ ⟨j,hj,rfl⟩ hgap
  have hij := hm.lt_iff_lt.mp hgap
  by_cases h1 : j=i+1
  · subst j
    have hh := he i
    have hinc' := hinc i hi hj
    omega
  · have h2 : 2        ≤        j-i := by omega
    have hmul := mul_le_mul_of_nonneg_left h2 (show 0        ≤        L by omega)
    have hh := exact_between L h p he i j hij.le
    have hpi := (hp i).2
    have hpj := (hp j).1
    linarith

def block (M : ℕ) : ℤ := (M:ℤ)+1

theorem block_pos (M : ℕ) : 0 < block M := by unfold block; positivity

def cycleFilled (M : ℕ) : Set ℤ := {i | i%block M       ≠       0}

def cyclePotential (M : ℕ) (sorted : Fin M→ℤ) (boundary : ℤ→ℤ) (i : ℤ) : ℤ :=
  if hi : i%block M=0 then boundary (i/block M)
  else sorted ⟨(i%block M-1).toNat,by
    have hn := Int.emod_nonneg i (ne_of_gt (block_pos M))
    have ht := Int.emod_lt_of_pos i (block_pos M)
    unfold block at hi hn ht ⊢
    apply (Int.toNat_lt (by omega)).2
    omega⟩

theorem cyclePotential_range (M : ℕ) (sorted : Fin M→ℤ) (boundary : ℤ→ℤ)
    (R : ℤ) (hs : ∀ i, 0       ≤       sorted i ∧ sorted i       ≤       R) (hb : Bounded R boundary) :
    Bounded R (cyclePotential M sorted boundary) := by
  intro i
  unfold cyclePotential
  split
  · exact hb _
  · exact hs _

theorem cyclePotential_increases (M : ℕ) (sorted : Fin M→ℤ) (boundary : ℤ→ℤ)
    (hs : StrictMono sorted) (i : ℤ) (hi : i∈cycleFilled M) (hj : i+1∈cycleFilled M) :
    cyclePotential M sorted boundary i < cyclePotential M sorted boundary (i+1) := by
  have hi' : i%block M       ≠       0 := hi
  have hj' : (i+1)%block M       ≠       0 := hj
  have hpos := block_pos M
  have hr := Int.emod_nonneg i (ne_of_gt hpos)
  have hrlt := Int.emod_lt_of_pos i hpos
  have hM : 1 < block M := by omega
  have hnext : (i+1)%block M = i%block M+1 := by
    rw [Int.add_emod,Int.emod_eq_of_lt (by norm_num : (0:ℤ)       ≤       1) hM]
    by_cases hh : i%block M+1=block M
    · rw [hh,Int.emod_self]
      have hzero : (i+1)%block M=0 := by
        rw [Int.add_emod,Int.emod_eq_of_lt (by norm_num : (0:ℤ)       ≤       1) hM,hh,Int.emod_self]
      contradiction
    · exact Int.emod_eq_of_lt (by omega) (by omega)
  unfold cyclePotential
  rw [dif_neg hi',dif_neg hj']
  apply hs
  change (i%block M-1).toNat < ((i+1)%block M-1).toNat
  rw [hnext]
  omega

theorem cycle_boundary (M : ℕ) (sorted : Fin M→ℤ) (boundary : ℤ→ℤ) (j : ℤ) :
    cyclePotential M sorted boundary (block M*j)=boundary j := by
  unfold cyclePotential
  rw [dif_pos (Int.mul_emod_right _ _),Int.mul_ediv_cancel_left _ (ne_of_gt (block_pos M))]

theorem cycle_boundary_length (M : ℕ) (L : ℤ) (h : ℤ→ℤ)
    (sorted : Fin M→ℤ) (boundary : ℤ→ℤ)
    (he : Exact L h (cyclePotential M sorted boundary)) (j : ℤ) :
    h (block M*(j+1))-h (block M*j)=block M*L+boundary (j+1)-boundary j := by
  have hh := exact_between L h (cyclePotential M sorted boundary) he
    (block M*j) (block M*(j+1)) (by nlinarith [block_pos M])
  rw [cycle_boundary,cycle_boundary] at hh
  nlinarith

def augmentUse {A : Type*} (useA : A→Set ℤ) (h : ℤ→ℤ) (F : Set ℤ) : A⊕Unit→Set ℤ :=
  Sum.elim useA (fun _ => h '' F)

theorem augment_legal {A : Type*} (L R : ℤ) (periodA : A→ℤ)
    (useA : A→Set ℤ) (h p : ℤ→ℤ) (F : Set ℤ)
    (hL : R < L) (hR : 0       ≤       R) (he : Exact L h p) (hp : Bounded R p)
    (hinc : ∀ i, i∈F → i+1∈F → p i < p (i+1))
    (hm : StrictMono h) (hA : Legal periodA useA) (hhole : ∀ i, Hole useA (h i)) :
    Legal (Sum.elim periodA (fun _ : Unit => L+1)) (augmentUse useA h F) := by
  constructor
  · intro a b hn
    cases a with
    | inl a =>
      cases b with
      | inl b => exact hA.1 a b (fun he => hn (congrArg Sum.inl he))
      | inr b =>
        rw [Set.disjoint_left]
        rintro z hz ⟨j,hj,rfl⟩
        exact hhole j a hz
    | inr a =>
      cases b with
      | inl b =>
        rw [Set.disjoint_left]
        rintro z ⟨j,hj,rfl⟩ hz
        exact hhole j b hz
      | inr b => exact False.elim (hn (congrArg Sum.inr (Subsingleton.elim a b)))
  · intro a i j hi hj hij
    cases a with
    | inl a => exact hA.2 a i j hi hj hij
    | inr a => exact amplify_filled_spacing L R h p F hL hR he hp hinc hm i j hi hj hij

theorem augment_hole_iff {A : Type*} (useA : A→Set ℤ) (h : ℤ→ℤ) (F : Set ℤ)
    (hm : StrictMono h) (hhole : ∀ i, Hole useA (h i)) (i : ℤ) :
    Hole (augmentUse useA h F) (h i) ↔ i∉F := by
  constructor
  · intro ht hi
    exact ht (Sum.inr ()) ⟨i,hi,rfl⟩
  · intro hn a
    cases a with
    | inl a => exact hhole i a
    | inr a =>
      rintro ⟨j,hj,he⟩
      exact hn ((hm.injective he) ▸ hj)

theorem cyclic_amplification_legal {A : Type*} (M : ℕ) (L R : ℤ)
    (periodA : A→ℤ) (useA : A→Set ℤ) (h : ℤ→ℤ)
    (sorted : Fin M→ℤ) (boundary : ℤ→ℤ)
    (hL : R < L) (hR : 0       ≤       R)
    (hs : StrictMono sorted) (hsR : ∀ i, 0       ≤       sorted i ∧ sorted i       ≤       R) (hb : Bounded R boundary)
    (he : Exact L h (cyclePotential M sorted boundary)) (hm : StrictMono h)
    (hA : Legal periodA useA) (hhole : ∀ i, Hole useA (h i)) :
    Legal (Sum.elim periodA (fun _ : Unit => L+1)) (augmentUse useA h (cycleFilled M)) ∧
    (∀ i, Hole (augmentUse useA h (cycleFilled M)) (h i) ↔ i%block M=0) ∧
    (∀ j, h (block M*(j+1))-h (block M*j)=block M*L+boundary (j+1)-boundary j) := by
  refine ⟨augment_legal L R periodA useA h (cyclePotential M sorted boundary) (cycleFilled M) hL hR he
      (cyclePotential_range M sorted boundary R hsR hb)
      (cyclePotential_increases M sorted boundary hs) hm hA hhole,?_,?_⟩
  · intro i
    rw [augment_hole_iff useA h (cycleFilled M) hm hhole]
    simp [cycleFilled]
  · exact cycle_boundary_length M L h sorted boundary he

def Enumerates (S : Set ℤ) (h : ℤ→ℤ) : Prop :=
  StrictMono h ∧ Set.range h=S

theorem enumerate_unbounded (S : Set ℤ)
    (hu : ∀ i : ℤ, ∃ j∈S, i < j) (hl : ∀ i : ℤ, ∃ j∈S, j < i) :
    ∃ h : ℤ→ℤ, Enumerates S h := by
  classical
  letI : LocallyFiniteOrder S := LocallyFiniteOrder.ofFiniteIcc (fun a b =>
    (Set.finite_Icc (a:ℤ) b).preimage (Subtype.val_injective.injOn))
  letI : SuccOrder S := LinearLocallyFiniteOrder.succOrder S
  letI : PredOrder S := LinearLocallyFiniteOrder.predOrder S
  letI : NoMaxOrder S := ⟨fun a => by obtain ⟨j,hj,h⟩ := hu a.val; exact ⟨⟨j,hj⟩,h⟩⟩
  letI : NoMinOrder S := ⟨fun a => by obtain ⟨j,hj,h⟩ := hl a.val; exact ⟨⟨j,hj⟩,h⟩⟩
  letI : Nonempty S := by obtain ⟨j,hj,h⟩ := hu 0; exact ⟨⟨j,hj⟩⟩
  let e : ℤ ≃o S := orderIsoIntOfLinearSuccPredArch.symm
  let h : ℤ→ℤ := fun i => (e i).val
  refine ⟨h,?_,?_⟩
  · exact fun i j hij => e.strictMono hij
  · ext z
    constructor
    · rintro ⟨i,rfl⟩
      exact (e i).prop
    · intro hz
      exact ⟨e.symm ⟨z,hz⟩,by simp [h]⟩

def HoleSet {A : Type*} (useA : A→Set ℤ) : Set ℤ := {t | Hole useA t}

theorem combine_enumerates {A B : Type*} (useA : A→Set ℤ) (useB : B→Set ℤ)
    (h u : ℤ→ℤ) (hA : Enumerates (HoleSet useA) h) (hB : Enumerates (HoleSet useB) u) :
    Enumerates (HoleSet (combineUse useA useB h)) (h∘u) := by
  have hh (i : ℤ) : Hole useA (h i) := by
    have hm : h i∈Set.range h := ⟨i,rfl⟩
    rwa [hA.2] at hm
  refine ⟨hA.1.comp hB.1,?_⟩
  ext t
  constructor
  · rintro ⟨j,rfl⟩
    change Hole (combineUse useA useB h) (h (u j))
    apply (combined_hole_iff useA useB h hh hA.1 _).2
    have hm : u j∈Set.range u := ⟨j,rfl⟩
    rwa [hB.2] at hm
  · intro ht
    have hOld : Hole useA t := fun a ha => ht (Sum.inl a) ha
    have hm : t∈Set.range h := by rw [hA.2]; exact hOld
    obtain ⟨i,rfl⟩ := hm
    have hNew := (combined_hole_iff useA useB h hh hA.1 i).mp ht
    have hi : i∈Set.range u := by rw [hB.2]; exact hNew
    obtain ⟨j,hj⟩ := hi
    exact ⟨j,congrArg h hj⟩

def UpperProperty {A : Type*} (periodA : A→ℤ) (L : ℤ) (P : Finset ℤ) : Prop :=
  ∀ useA : A→Set ℤ, Legal periodA useA →
    ∃ h p : ℤ→ℤ, Enumerates (HoleSet useA) h ∧ (∀ i, p i∈P) ∧ Upper L h p

def ExactProperty {A : Type*} (periodA : A→ℤ) (L : ℤ) (P : Finset ℤ) : Prop :=
  ∀ p : ℤ→ℤ, (∀ i, p i∈P) →
    ∃ (useA : A→Set ℤ) (h : ℤ→ℤ), Legal periodA useA ∧ Enumerates (HoleSet useA) h ∧ Exact L h p

theorem tensor_upper_property {A B : Type*} (periodA : A→ℤ) (periodB : B→ℤ)
    (L R K : ℤ) (P Q : Finset ℤ) (hL : 0      ≤      L) (hp : ∀ p∈P, 0      ≤      p ∧ p      ≤      R)
    (hA : UpperProperty periodA L P) (hB : UpperProperty periodB K Q) :
    UpperProperty (Sum.elim periodA (liftPeriod L R periodB)) (L*K) (tensorAlphabet L P Q) := by
  intro use hlegal
  let useA : A→Set ℤ := fun a => use (Sum.inl a)
  let useB : B→Set ℤ := fun b => use (Sum.inr b)
  have hLA : Legal periodA useA := ⟨fun a b hn => hlegal.1 _ _ (fun hh => hn (Sum.inl.inj hh)),
    fun a i j hi hj hij => hlegal.2 _ i j hi hj hij⟩
  have hLB : Legal (liftPeriod L R periodB) useB := ⟨fun a b hn => hlegal.1 _ _ (fun hh => hn (Sum.inr.inj hh)),
    fun a i j hi hj hij => hlegal.2 _ i j hi hj hij⟩
  obtain ⟨h,p,he,hpP,hu⟩ := hA useA hLA
  let useC := compressedUse h useB
  have hLC := compressed_legal L R periodB h p useB hL hu (fun i => hp _ (hpP i)) he.1 hLB
  obtain ⟨u,q,heu,hqQ,hv⟩ := hB useC hLC
  have hEq : combineUse useA useC h=use := by
    funext a
    cases a with
    | inl a => rfl
    | inr b =>
      ext t
      constructor
      · rintro ⟨i,hi,rfl⟩
        exact hi
      · intro ht
        have hOld : Hole useA t := fun a ha => Set.disjoint_left.mp
          (hlegal.1 (Sum.inl a) (Sum.inr b) (by simp)) ha ht
        have hm : t∈Set.range h := by rw [he.2]; exact hOld
        obtain ⟨i,rfl⟩ := hm
        exact ⟨i,ht,rfl⟩
  refine ⟨h∘u,fun i => p (u i)+L*q i,?_,?_,upper_tensor L K h p u q hL hu hv heu.1.monotone⟩
  · rw [← hEq]
    exact combine_enumerates useA useC h u he heu
  · intro i
    exact Finset.mem_image.mpr ⟨(p (u i),q i),Finset.mem_product.mpr ⟨hpP _,hqQ _⟩,rfl⟩

theorem tensor_exact_property {A B : Type*} (periodA : A→ℤ) (periodB : B→ℤ)
    (L R K : ℤ) (P Q : Finset ℤ) (hL : 2*R+1      ≤      L) (hR : 0      ≤      R)
    (hp : ∀ p∈P, 0      ≤      p ∧ p      ≤      R) (hP : 0∈P)
    (hA : ExactProperty periodA L P) (hB : ExactProperty periodB K Q) :
    ExactProperty (Sum.elim periodA (liftPeriod L R periodB)) (L*K) (tensorAlphabet L P Q) := by
  classical
  intro r hr
  have hpq : ∀ i, ∃ a b : ℤ, a∈P ∧ b∈Q ∧ a+L*b=r i := by
    intro i
    obtain ⟨⟨a,b⟩,hab,he⟩ := Finset.mem_image.mp (hr i)
    exact ⟨a,b,(Finset.mem_product.mp hab).1,(Finset.mem_product.mp hab).2,he⟩
  choose a b hap hbq hab using hpq
  obtain ⟨useB,u,hLB,heu,hBexact⟩ := hB b hbq
  let p : ℤ→ℤ := fun j => if h : ∃ i, u i=j then a h.choose else 0
  have hpP : ∀ j, p j∈P := by
    intro j
    unfold p
    split
    · exact hap _
    · exact hP
  have hpu (i : ℤ) : p (u i)=a i := by
    unfold p
    rw [dif_pos (show ∃ j,u j=u i from ⟨i,rfl⟩)]
    congr 1
    exact heu.1.injective (Exists.choose_spec (show ∃ j,u j=u i from ⟨i,rfl⟩))
  obtain ⟨useA,h,hLA,heh,hAexact⟩ := hA p hpP
  have hh (i : ℤ) : Hole useA (h i) := by
    have hm : h i∈Set.range h := ⟨i,rfl⟩
    rwa [heh.2] at hm
  have hlegal := combine_legal L R periodA periodB useA useB h p hL hR hAexact
    (fun i => hp _ (hpP i)) heh.1 hLA hLB hh
  refine ⟨combineUse useA useB h,h∘u,hlegal,combine_enumerates useA useB h u heh heu,?_⟩
  have he := exact_tensor L K h p u b hAexact hBexact heu.1.monotone
  have hrEq : (fun i => p (u i)+L*b i)=r := by funext i; rw [hpu,hab]
  rwa [hrEq] at he

theorem amplify_upper_property {A : Type*} (periodA : A→ℤ) (L : ℤ) (P : Finset ℤ)
    (hL : 0     ≤     L) (hA : UpperProperty periodA L P) :
    UpperProperty (Sum.elim periodA (fun _ : Unit => L+1)) ((P.card+1:ℤ)*L) P := by
  classical
  intro use hlegal
  let useA : A→Set ℤ := fun a => use (Sum.inl a)
  let useN : Set ℤ := use (Sum.inr ())
  have hLA : Legal periodA useA := ⟨fun a b hn => hlegal.1 _ _ (fun hh => hn (Sum.inl.inj hh)),
    fun a i j hi hj hij => hlegal.2 _ i j hi hj hij⟩
  obtain ⟨h,p,he,hpP,hu⟩ := hA useA hLA
  let S : Set ℤ := {i | h i∉useN}
  have hFill (i j : ℤ) (hi : h i∈useN) (hj : h j∈useN) (hij : i < j) :
      L+1     ≤     h j-h i := hlegal.2 (Sum.inr ()) _ _ hi hj (he.1 hij)
  have hunb : ∀ i : ℤ, ∃ j∈S, i < j := by
    intro i
    by_contra! hn
    have hcard := interior_card_bound L P h p hpP hu i P.card (by
      intro k
      have ha : h (i+1+(k.val:ℤ))∈useN := by
        by_contra! h
        exact (not_lt.mpr (hn _ h)) (by omega)
      have hb : h (i+1+(k.val:ℤ)+1)∈useN := by
        by_contra! h
        exact (not_lt.mpr (hn _ h)) (by omega)
      exact hFill _ _ ha hb (by omega))
    omega
  have hbelow : ∀ i : ℤ, ∃ j∈S, j < i := by
    intro i
    by_contra! hn
    let j := i-(P.card:ℤ)-3
    have hcard := interior_card_bound L P h p hpP hu j P.card (by
      intro k
      have hk := k.isLt
      have ha : h (j+1+(k.val:ℤ))∈useN := by
        by_contra! h
        exact (not_lt.mpr (hn _ h)) (by dsimp [j]; omega)
      have hb : h (j+1+(k.val:ℤ)+1)∈useN := by
        by_contra! h
        exact (not_lt.mpr (hn _ h)) (by dsimp [j]; omega)
      exact hFill _ _ ha hb (by omega))
    omega
  obtain ⟨u,heu⟩ := enumerate_unbounded S hunb hbelow
  have hh (i : ℤ) : Hole useA (h i) := by
    have hm : h i∈Set.range h := ⟨i,rfl⟩
    rwa [he.2] at hm
  have hE : Enumerates (HoleSet use) (h∘u) := by
    refine ⟨he.1.comp heu.1,?_⟩
    ext t
    constructor
    · rintro ⟨j,rfl⟩
      intro b
      cases b with
      | inl b => exact hh (u j) b
      | inr b =>
        cases b
        have hm : u j∈Set.range u := ⟨j,rfl⟩
        rwa [heu.2] at hm
    · intro ht
      have hOld : Hole useA t := fun a ha => ht (Sum.inl a) ha
      have hm : t∈Set.range h := by rw [he.2]; exact hOld
      obtain ⟨i,rfl⟩ := hm
      have hS : i∈S := ht (Sum.inr ())
      have hI : i∈Set.range u := by rw [heu.2]; exact hS
      obtain ⟨j,hj⟩ := hI
      exact ⟨j,congrArg h hj⟩
  refine ⟨h∘u,fun i => p (u i),hE,fun i => hpP _,?_⟩
  intro i
  have hlt : u i < u (i+1) := heu.1 (by omega)
  have hinterior (k : ℤ) (hk : u i < k) (hk' : k+1 < u (i+1)) :
      L+1     ≤     h (k+1)-h k := by
    have hno (t : ℤ) (ht : u i < t) (ht' : t < u (i+1)) : t∉S := by
      intro hn
      have hm : t∈Set.range u := by rw [heu.2]; exact hn
      obtain ⟨j,rfl⟩ := hm
      have h1 := heu.1.lt_iff_lt.mp ht
      have h2 := heu.1.lt_iff_lt.mp ht'
      omega
    have ha : h k∈useN := by
      by_contra! hn
      exact hno k hk (by omega) hn
    have hb : h (k+1)∈useN := by
      by_contra! hn
      exact hno (k+1) (by omega) hk' hn
    exact hFill k (k+1) ha hb (by omega)
  exact amplify_upper_interval L P h p hL hpP hu (u i) (u (i+1)) hlt hinterior

theorem amplify_exact_property {A : Type*} (periodA : A→ℤ) (L R : ℤ) (P : Finset ℤ)
    (hL : R < L) (hR : 0     ≤     R) (hp : ∀ p∈P, 0     ≤     p ∧ p     ≤     R)
    (hA : ExactProperty periodA L P) :
    ExactProperty (Sum.elim periodA (fun _ : Unit => L+1)) ((P.card+1:ℤ)*L) P := by
  classical
  intro q hq
  let M := P.card
  let e : Fin M ≃o P := P.orderIsoOfFin rfl
  let sorted : Fin M→ℤ := fun i => (e i).val
  have hmono : StrictMono sorted := fun i j hij => e.strictMono hij
  let p := cyclePotential M sorted q
  have hpP : ∀ i, p i∈P := by
    intro i
    unfold p cyclePotential
    split
    · exact hq _
    · exact (e _).prop
  obtain ⟨useA,h,hLA,he,hExact⟩ := hA p hpP
  have hh (i : ℤ) : Hole useA (h i) := by
    have hm : h i∈Set.range h := ⟨i,rfl⟩
    rwa [he.2] at hm
  obtain ⟨hlegal,hholes,hlength⟩ := cyclic_amplification_legal M L R periodA useA h sorted q
    hL hR hmono (fun i => hp _ (e i).prop) (fun i => hp _ (hq i))
      hExact he.1 hLA hh
  let v : ℤ→ℤ := fun j => h (block M*j)
  have hv : StrictMono v := by intro i j hij; exact he.1 (mul_lt_mul_of_pos_left hij (block_pos M))
  refine ⟨augmentUse useA h (cycleFilled M),v,hlegal,⟨hv,?_⟩,?_⟩
  · ext z
    constructor
    · rintro ⟨j,rfl⟩
      exact (hholes _).mpr (Int.mul_emod_right _ _)
    · intro hz
      have hOld : Hole useA z := fun a ha => hz (Sum.inl a) ha
      have hm : z∈Set.range h := by rw [he.2]; exact hOld
      obtain ⟨i,rfl⟩ := hm
      have hi := (hholes i).mp hz
      have hdvd : block M∣i := Int.dvd_of_emod_eq_zero hi
      obtain ⟨j,hj⟩ := hdvd
      exact ⟨j,congrArg h hj.symm⟩
  · intro j
    exact hlength j

def Consecutive (S : Set ℤ) (a b : ℤ) : Prop :=
  a∈S ∧ b∈S ∧ a < b ∧ ∀ t, a < t → t < b → t∉S

theorem enumerates_adjacent {S : Set ℤ} {h : ℤ→ℤ} (he : Enumerates S h) (i : ℤ) :
    Consecutive S (h i) (h (i+1)) := by
  refine ⟨?_,?_,he.1 (by omega),?_⟩
  · rw [← he.2]; exact ⟨i,rfl⟩
  · rw [← he.2]; exact ⟨i+1,rfl⟩
  · intro t ht ht' hS
    rw [← he.2] at hS
    obtain ⟨j,rfl⟩ := hS
    have h1 := he.1.lt_iff_lt.mp ht
    have h2 := he.1.lt_iff_lt.mp ht'
    omega

theorem consecutive_indices {S : Set ℤ} {h : ℤ→ℤ} (he : Enumerates S h) {a b : ℤ}
    (hc : Consecutive S a b) : ∃ i, a=h i ∧ b=h (i+1) := by
  have ha := hc.1
  have hb := hc.2.1
  rw [← he.2] at ha hb
  obtain ⟨i,rfl⟩ := ha
  obtain ⟨j,rfl⟩ := hb
  have hij := he.1.lt_iff_lt.mp hc.2.2.1
  have hje : j=i+1 := by
    by_contra hn
    have hmid : h (i+1)∈S := by rw [← he.2]; exact ⟨i+1,rfl⟩
    exact hc.2.2.2 _ (he.1 (by omega)) (he.1 (by omega)) hmid
  exact ⟨i,rfl,by rw [hje]⟩

def LocalUpperProperty {A : Type*} (periodA : A→ℤ) (L : ℤ) (P : Finset ℤ) : Prop :=
  ∀ useA : A→Set ℤ, Legal periodA useA →
    ∃ p : ℤ→ℤ, (∀ t∈HoleSet useA, p t∈P) ∧
      ∀ a b, Consecutive (HoleSet useA) a b → b-a     ≤     L+p b-p a

def restrictUse {A : Type*} (useA : A→Set ℤ) (a b : ℤ) : A→Set ℤ :=
  fun i => useA i ∩ Set.Ioo a b

theorem restrict_legal {A : Type*} (periodA : A→ℤ) (useA : A→Set ℤ) (a b : ℤ)
    (h : Legal periodA useA) : Legal periodA (restrictUse useA a b) := by
  constructor
  · intro i j hn
    rw [Set.disjoint_left]
    intro t ht ht'
    exact Set.disjoint_left.mp (h.1 i j hn) ht.1 ht'.1
  · intro i s t hs ht hn
    exact h.2 _ _ _ hs.1 ht.1 hn

theorem restriction_end_holes {A : Type*} (useA : A→Set ℤ) (a b : ℤ) :
    Hole (restrictUse useA a b) a ∧ Hole (restrictUse useA a b) b := by
  constructor
  · intro i hi; exact (lt_irrefl a) hi.2.1
  · intro i hi; exact (lt_irrefl b) hi.2.2

theorem restriction_consecutive {A : Type*} (useA : A→Set ℤ) (a b : ℤ)
    (hab : a < b) (hcov : ∀ t, a < t → t < b → ¬Hole useA t) :
    Consecutive (HoleSet (restrictUse useA a b)) a b := by
  obtain ⟨ha,hb⟩ := restriction_end_holes useA a b
  refine ⟨ha,hb,hab,?_⟩
  intro t ht ht' h
  exact hcov t ht ht' (fun i hi => h i ⟨hi,ht,ht'⟩)

theorem localUpper_implies_enumerated {A : Type*} (periodA : A→ℤ) (L R : ℤ) (P : Finset ℤ)
    (hL : 0 < L) (hR : 0    ≤    R) (hp : ∀ p∈P, 0    ≤    p ∧ p    ≤    R)
    (hU : LocalUpperProperty periodA L P) :
    UpperProperty periodA L P := by
  classical
  intro useA hlegal
  have hunb : ∀ i : ℤ, ∃ j∈HoleSet useA, i < j := by
    intro i
    by_contra! hn
    let b := i+(L+R+1)
    let u := restrictUse useA i b
    have hc : Consecutive (HoleSet u) i b := restriction_consecutive useA i b (by dsimp [b]; omega)
      (fun t ht ht' hh => (not_lt.mpr (hn t hh)) ht)
    obtain ⟨p,hP,hgap⟩ := hU u (restrict_legal periodA useA i b hlegal)
    have hg := hgap i b hc
    have hpi := (hp _ (hP i hc.1)).1
    have hpb := (hp _ (hP b hc.2.1)).2
    dsimp [b] at *
    omega
  have hbelow : ∀ i : ℤ, ∃ j∈HoleSet useA, j < i := by
    intro i
    by_contra! hn
    let a := i-(L+R+1)
    let u := restrictUse useA a i
    have hc : Consecutive (HoleSet u) a i := restriction_consecutive useA a i (by dsimp [a]; omega)
      (fun t ht ht' hh => (not_lt.mpr (hn t hh)) ht')
    obtain ⟨p,hP,hgap⟩ := hU u (restrict_legal periodA useA a i hlegal)
    have hg := hgap a i hc
    have hpa := (hp _ (hP a hc.1)).1
    have hpi := (hp _ (hP i hc.2.1)).2
    dsimp [a] at *
    omega
  obtain ⟨h,he⟩ := enumerate_unbounded (HoleSet useA) hunb hbelow
  obtain ⟨p,hpP,hgap⟩ := hU useA hlegal
  refine ⟨h,p∘h,he,?_,?_⟩
  · intro i
    apply hpP
    rw [← he.2]
    exact ⟨i,rfl⟩
  · intro i
    exact hgap _ _ (enumerates_adjacent he i)

def CoversWindow {A : Type*} (useA : A→Set ℤ) (a N : ℤ) : Prop :=
  ∀ t, a < t → t    ≤    a+N → ¬Hole useA t

theorem lifetime_upper {A : Type*} (periodA : A→ℤ) (L R : ℤ) (P : Finset ℤ)
    (hU : UpperProperty periodA L P) (hp : ∀ p∈P, 0    ≤    p ∧ p    ≤    R)
    (useA : A→Set ℤ) (hlegal : Legal periodA useA) (a N : ℤ)
    (hN : 0    ≤    N) (hcov : CoversWindow useA a N) :
    N    ≤    L+R-1 := by
  let b := a+N+1
  let u := restrictUse useA a b
  have hc : Consecutive (HoleSet u) a b := restriction_consecutive useA a b (by dsimp [b]; omega)
    (fun t ht ht' => hcov t ht (by dsimp [b] at ht'; omega))
  obtain ⟨h,p,he,hpP,hu⟩ := hU u (restrict_legal periodA useA a b hlegal)
  obtain ⟨i,ha,hb⟩ := consecutive_indices he hc
  have hh := hu i
  rw [← ha,← hb] at hh
  have hpi := (hp _ (hpP i)).1
  have hpj := (hp _ (hpP (i+1))).2
  dsimp [b] at hh
  omega

theorem lifetime_exact_window {A : Type*} (periodA : A→ℤ) (L R : ℤ) (P : Finset ℤ)
    (hT : ExactProperty periodA L P) (hP0 : 0∈P) (hPR : R∈P) :
    ∃ (useA : A→Set ℤ) (a : ℤ), Legal periodA useA ∧ CoversWindow useA a (L+R-1) := by
  let p : ℤ→ℤ := fun i => if i=1 then R else 0
  have hpP (i : ℤ) : p i∈P := by unfold p; split <;> assumption
  obtain ⟨useA,h,hlegal,he,hExact⟩ := hT p hpP
  refine ⟨useA,h 0,hlegal,?_⟩
  intro t ht ht'
  have hh := hExact 0
  have hlen : h 1-h 0=L+R := by simpa [p] using hh
  exact (enumerates_adjacent he 0).2.2.2 t ht (by simp; omega)

def templateTime {P : Finset ℤ} (L : ℤ) (p : ℤ→P) (i : ℤ) : ℤ :=
  L*i+(p i:ℤ)

def templateUse {A : Type*} {P : Finset ℤ} (W : P→P→A→Set ℤ)
    (L : ℤ) (p : ℤ→P) (a : A) : Set ℤ :=
  {t | ∃ i, t-templateTime L p i∈W (p i) (p (i+1)) a}

def finiteTemplateUse {A : Type*} {P : Finset ℤ} (W : P→P→A→Set ℤ)
    (L : ℤ) (p : ℤ→P) (l r : ℤ) (a : A) : Set ℤ :=
  {t | ∃ i, l    ≤    i ∧ i    ≤    r ∧ t-templateTime L p i∈W (p i) (p (i+1)) a}

def TemplateProperty {A : Type*} (periodA : A→ℤ) (L : ℤ) (P : Finset ℤ) : Prop :=
  ∃ W : P→P→A→Set ℤ,
    (∀ (s t : P) (a : A) (x : ℤ), x∈W s t a → 0 < x ∧ x < L+(t:ℤ)-s) ∧
    (∀ (s t : P) (x : ℤ), 0 < x → x < L+(t:ℤ)-s → ∃ a, x∈W s t a) ∧
    ∀ (p : ℤ→P) (l r : ℤ), l   ≤   r → Legal periodA (finiteTemplateUse W L p l r)

theorem templateTime_strict {P : Finset ℤ} (L R : ℤ) (p : ℤ→P)
    (hL : R < L) (hR : 0   ≤   R) (hp : ∀ x∈P, 0   ≤   x ∧ x   ≤   R) :
    StrictMono (templateTime L p) := by
  intro i j hij
  have hi := hp _ (p i).prop
  have hj := hp _ (p j).prop
  have hm := mul_le_mul_of_nonneg_left (show 1   ≤   j-i by omega) (show 0   ≤   L by omega)
  unfold templateTime
  nlinarith

theorem templateTime_between {P : Finset ℤ} (L R : ℤ) (p : ℤ→P)
    (hL : R < L) (hR : 0   ≤   R) (hp : ∀ x∈P, 0   ≤   x ∧ x   ≤   R)
    (t : ℤ) (hn : t∉Set.range (templateTime L p)) :
    ∃ i, templateTime L p i < t ∧ t < templateTime L p (i+1) := by
  let j := t/L
  have hpos : 0 < L := by omega
  have hmod := Int.emod_nonneg t (ne_of_gt hpos)
  have hmodlt := Int.emod_lt_of_pos t hpos
  have he := Int.emod_add_mul_ediv t L
  change t%L+L*j=t at he
  have hp0 := hp _ (p j).prop
  have hp1 := hp _ (p (j+1)).prop
  have hpm := hp _ (p (j-1)).prop
  have hne : templateTime L p j   ≠   t := fun hh => hn ⟨j,hh⟩
  by_cases hj : templateTime L p j < t
  · refine ⟨j,hj,?_⟩
    unfold templateTime
    nlinarith
  · refine ⟨j-1,?_,?_⟩
    · unfold templateTime
      nlinarith
    · rw [show j-1+1=j by omega]
      omega

theorem template_legal {A : Type*} {P : Finset ℤ} (periodA : A→ℤ) (L : ℤ)
    (W : P→P→A→Set ℤ) (p : ℤ→P)
    (hchain : ∀ l r : ℤ, l   ≤   r → Legal periodA (finiteTemplateUse W L p l r)) :
    Legal periodA (templateUse W L p) := by
  constructor
  · intro a b hn
    rw [Set.disjoint_left]
    rintro t ⟨i,hi⟩ ⟨j,hj⟩
    have hh := hchain (min i j) (max i j) (by omega)
    have ha : t∈finiteTemplateUse W L p (min i j) (max i j) a := ⟨i,min_le_left _ _,le_max_left _ _,hi⟩
    have hb : t∈finiteTemplateUse W L p (min i j) (max i j) b := ⟨j,min_le_right _ _,le_max_right _ _,hj⟩
    exact Set.disjoint_left.mp (hh.1 a b hn) ha hb
  · rintro a s t ⟨i,hi⟩ ⟨j,hj⟩ hst
    have hh := hchain (min i j) (max i j) (by omega)
    exact hh.2 a s t ⟨i,min_le_left _ _,le_max_left _ _,hi⟩
      ⟨j,min_le_right _ _,le_max_right _ _,hj⟩ hst

theorem template_enumerates {A : Type*} {P : Finset ℤ}
    (W : P→P→A→Set ℤ) (L R : ℤ) (p : ℤ→P)
    (hL : R < L) (hR : 0   ≤   R) (hp : ∀ x∈P, 0   ≤   x ∧ x   ≤   R)
    (hslots : ∀ (s t : P) (a : A) (x : ℤ), x∈W s t a → 0 < x ∧ x < L+(t:ℤ)-s)
    (hcov : ∀ (s t : P) (x : ℤ), 0 < x → x < L+(t:ℤ)-s → ∃ a, x∈W s t a) :
    Enumerates (HoleSet (templateUse W L p)) (templateTime L p) := by
  have hm := templateTime_strict L R p hL hR hp
  refine ⟨hm,?_⟩
  ext z
  constructor
  · rintro ⟨j,rfl⟩ a ⟨i,hi⟩
    have hh := hslots _ _ _ _ hi
    have hlt1 : templateTime L p i < templateTime L p j := by omega
    have hlt2 : templateTime L p j < templateTime L p (i+1) := by
      unfold templateTime at *
      nlinarith
    have hi1 := hm.lt_iff_lt.mp hlt1
    have hi2 := hm.lt_iff_lt.mp hlt2
    omega
  · intro hz
    by_contra hn
    obtain ⟨i,h1,h2⟩ := templateTime_between L R p hL hR hp z hn
    have hh : z-templateTime L p i < L+(p (i+1):ℤ)-p i := by
      unfold templateTime at *
      nlinarith
    obtain ⟨a,ha⟩ := hcov (p i) (p (i+1)) _ (by omega) hh
    exact hz a ⟨i,ha⟩

theorem template_to_exact_property {A : Type*} (periodA : A→ℤ) (L R : ℤ) (P : Finset ℤ)
    (hL : R < L) (hR : 0   ≤   R) (hp : ∀ p∈P, 0   ≤   p ∧ p   ≤   R)
    (hT : TemplateProperty periodA L P) : ExactProperty periodA L P := by
  obtain ⟨W,hslots,hcov,hchain⟩ := hT
  intro p hpP
  let q : ℤ→P := fun i => ⟨p i,hpP i⟩
  refine ⟨templateUse W L q,templateTime L q,template_legal periodA L W q (hchain q),
    template_enumerates W L R q hL hR hp hslots hcov,?_⟩
  intro i
  unfold templateTime q
  ring

def baseLength (t : ℕ) : ℤ := 34^t
def baseRange : ℕ→ℤ
  | 0 => 0
  | t+1 => baseRange t+baseLength t

def baseAlphabet : ℕ→Finset ℤ
  | 0 => {0}
  | t+1 => tensorAlphabet (baseLength t) (baseAlphabet t) {0,1}

theorem baseLength_pos (t : ℕ) : 0 < baseLength t := by unfold baseLength; positivity

theorem baseRange_nonneg (t : ℕ) : 0  ≤  baseRange t := by
  induction t with
  | zero => decide
  | succ t ih => exact add_nonneg ih (baseLength_pos t).le

theorem baseRange_identity (t : ℕ) : 33*baseRange t+1=baseLength t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    change 33*(baseRange t+baseLength t)+1=(34:ℤ)^(t+1)
    rw [pow_succ,← baseLength]
    linarith

theorem baseRange_small (t : ℕ) : 2*baseRange t+1  ≤  baseLength t := by
  linarith [baseRange_identity t,baseRange_nonneg t]

theorem baseAlphabet_props (t : ℕ) :
    (∀ x∈baseAlphabet t, 0  ≤  x ∧ x  ≤  baseRange t) ∧
    0∈baseAlphabet t ∧ baseRange t∈baseAlphabet t ∧ (baseAlphabet t).card=2^t := by
  induction t with
  | zero => simp [baseAlphabet,baseRange]
  | succ t ih =>
    obtain ⟨hbound,h0,hR,hcard⟩ := ih
    have hL := baseLength_pos t
    have hsmall : baseRange t < baseLength t := by linarith [baseRange_small t,baseRange_nonneg t]
    have hQ : ∀ q∈({0,1}:Finset ℤ), 0  ≤  q ∧ q  ≤  1 := by
      intro q hq
      simp at hq
      rcases hq with rfl | rfl <;> norm_num
    have ⟨hb,hz,hr⟩ := tensor_alphabet_range (baseLength t) (baseRange t) 1
      (baseAlphabet t) {0,1} hL.le hbound hQ h0 (by simp) hR (by simp)
    have he := tensor_alphabet_card (baseLength t) (baseRange t) (baseAlphabet t) {0,1}
      hL hsmall hbound
    refine ⟨?_,hz,?_,?_⟩
    · simpa [baseAlphabet,baseRange] using hb
    · simpa [baseAlphabet,baseRange] using hr
    · rw [baseAlphabet,he,hcard,pow_succ]
      norm_num

def BaseAgents (A : Type u) : ℕ→Type u
  | 0 => (PEmpty : Type u)
  | t+1 => BaseAgents A t ⊕ A

def basePeriods {A : Type*} (seed : A→ℤ) : (t : ℕ)→BaseAgents A t→ℤ
  | 0,x => PEmpty.elim x
  | t+1,x => Sum.elim (basePeriods seed t) (liftPeriod (baseLength t) (baseRange t) seed) x

instance baseAgentsFintype {A : Type*} [Fintype A] (t : ℕ) : Fintype (BaseAgents A t) := by
  induction t with
  | zero => exact inferInstanceAs (Fintype PEmpty)
  | succ t ih => letI := ih; exact inferInstanceAs (Fintype (BaseAgents A t ⊕ A))

theorem baseAgents_card {A : Type*} [Fintype A] (t : ℕ) :
    Fintype.card (BaseAgents A t)=t*Fintype.card A := by
  induction t with
  | zero => change Fintype.card (PEmpty : Type _) = _; simp
  | succ t ih =>
    change Fintype.card (BaseAgents A t ⊕ A)=(t+1)*Fintype.card A
    rw [Fintype.card_sum,ih,Nat.succ_mul]

theorem empty_upper : UpperProperty (fun x : PEmpty => PEmpty.elim x) 1 {0} := by
  intro use hlegal
  refine ⟨id,fun _ => 0,⟨strictMono_id,?_⟩,by simp,?_⟩
  · ext z
    simp [HoleSet,Hole]
  · intro i; simp

theorem empty_exact : ExactProperty (fun x : PEmpty => PEmpty.elim x) 1 {0} := by
  intro p hp
  have hz (i : ℤ) : p i=0 := by simpa using hp i
  refine ⟨fun x => PEmpty.elim x,id,?_ ,⟨strictMono_id,?_⟩,?_⟩
  · constructor <;> intro x <;> exact PEmpty.elim x
  · ext z
    simp [HoleSet,Hole]
  · intro i; simp [hz]

theorem base_family_properties {A : Type*} (seed : A→ℤ)
    (hU : UpperProperty seed 34 {0,1}) (hT : ExactProperty seed 34 {0,1}) (t : ℕ) :
    UpperProperty (basePeriods seed t) (baseLength t) (baseAlphabet t) ∧
      ExactProperty (basePeriods seed t) (baseLength t) (baseAlphabet t) := by
  induction t with
  | zero => exact ⟨empty_upper,empty_exact⟩
  | succ t ih =>
    obtain ⟨hU',hT'⟩ := ih
    obtain ⟨hb,h0,hR,hcard⟩ := baseAlphabet_props t
    have heL : baseLength (t+1)=baseLength t*34 := by simp [baseLength,pow_succ]
    rw [heL,baseAlphabet]
    change UpperProperty (Sum.elim (basePeriods seed t) (liftPeriod (baseLength t) (baseRange t) seed))
      (baseLength t*34) (tensorAlphabet (baseLength t) (baseAlphabet t) {0,1}) ∧
      ExactProperty (Sum.elim (basePeriods seed t) (liftPeriod (baseLength t) (baseRange t) seed))
      (baseLength t*34) (tensorAlphabet (baseLength t) (baseAlphabet t) {0,1})
    exact ⟨tensor_upper_property _ _ _ _ _ _ _ (baseLength_pos t).le hb hU' hU,
      tensor_exact_property _ _ _ _ _ _ _ (baseRange_small t) (baseRange_nonneg t) hb h0 hT' hT⟩

def finalLength (t m : ℕ) : ℤ := baseLength t*((2:ℤ)^t+1)^m

def FamilyAgents (A : Type u) (t : ℕ) : ℕ→Type u
  | 0 => BaseAgents A t
  | m+1 => FamilyAgents A t m ⊕ Unit

def familyPeriods {A : Type*} (seed : A→ℤ) (t : ℕ) : (m : ℕ)→FamilyAgents A t m→ℤ
  | 0 => basePeriods seed t
  | m+1 => Sum.elim (familyPeriods seed t m) (fun _ => finalLength t m+1)

instance familyAgentsFintype {A : Type*} [Fintype A] (t m : ℕ) : Fintype (FamilyAgents A t m) := by
  induction m with
  | zero => exact inferInstanceAs (Fintype (BaseAgents A t))
  | succ m ih => letI := ih; exact inferInstanceAs (Fintype (FamilyAgents A t m ⊕ Unit))

theorem familyAgents_card {A : Type*} [Fintype A] (t m : ℕ) :
    Fintype.card (FamilyAgents A t m)=t*Fintype.card A+m := by
  induction m with
  | zero => exact (baseAgents_card t).trans (by simp)
  | succ m ih =>
    change Fintype.card (FamilyAgents A t m ⊕ Unit)=t*Fintype.card A+(m+1)
    rw [Fintype.card_sum,ih,Fintype.card_unit,add_assoc]

theorem finalLength_ge (t m : ℕ) : baseLength t  ≤  finalLength t m := by
  unfold finalLength
  have hpow : 0 ≤ (2:ℤ)^t := by positivity
  have hbase : (1:ℤ)  ≤  (2:ℤ)^t+1 := by omega
  have h : (1:ℤ)  ≤  ((2:ℤ)^t+1)^m := one_le_pow₀ hbase
  simpa using mul_le_mul_of_nonneg_left h (baseLength_pos t).le

theorem family_properties {A : Type*} (seed : A→ℤ)
    (hU : UpperProperty seed 34 {0,1}) (hT : ExactProperty seed 34 {0,1}) (t m : ℕ) :
    UpperProperty (familyPeriods seed t m) (finalLength t m) (baseAlphabet t) ∧
      ExactProperty (familyPeriods seed t m) (finalLength t m) (baseAlphabet t) := by
  induction m with
  | zero => simpa [familyPeriods,finalLength] using base_family_properties seed hU hT t
  | succ m ih =>
    obtain ⟨hU',hT'⟩ := ih
    obtain ⟨hb,h0,hR,hcard⟩ := baseAlphabet_props t
    have hsmall : baseRange t < finalLength t m := by
      linarith [baseRange_small t,baseRange_nonneg t,finalLength_ge t m]
    have hL : 0  ≤  finalLength t m := (baseLength_pos t).le.trans (finalLength_ge t m)
    have hcard' : ((baseAlphabet t).card:ℤ)=(2:ℤ)^t := by exact_mod_cast hcard
    have heL : finalLength t (m+1)=((baseAlphabet t).card+1:ℤ)*finalLength t m := by
      rw [hcard']
      unfold finalLength
      rw [pow_succ]
      ring
    rw [heL]
    exact ⟨amplify_upper_property _ _ _ hL hU',
      amplify_exact_property _ _ _ _ hsmall (baseRange_nonneg t) hb hT'⟩

theorem exact_family_lifetime {A : Type*} (seed : A→ℤ)
    (hU : UpperProperty seed 34 {0,1}) (hT : ExactProperty seed 34 {0,1}) (t m : ℕ) :
    (∀ (use : FamilyAgents A t m→Set ℤ) (a N : ℤ),
      Legal (familyPeriods seed t m) use → 0  ≤  N → CoversWindow use a N →
      N  ≤  finalLength t m+baseRange t-1) ∧
    (∃ (use : FamilyAgents A t m→Set ℤ) (a : ℤ),
      Legal (familyPeriods seed t m) use ∧ CoversWindow use a (finalLength t m+baseRange t-1)) := by
  obtain ⟨hU',hT'⟩ := family_properties seed hU hT t m
  obtain ⟨hb,h0,hR,hcard⟩ := baseAlphabet_props t
  exact ⟨fun use a N hl hn hc => lifetime_upper _ _ _ _ hU' hb use hl a N hn hc,
    lifetime_exact_window _ _ _ _ hT' h0 hR⟩

theorem superexponential_exponent (k : ℕ) (hk : 10  ≤  k) :
    let t := (k+5)/10
    let m := k-5*t
    1  ≤  t ∧ 5*t  ≤  k ∧ 20*t*m+25≥k^2 := by
  dsimp
  let t := (k+5)/10
  have ht : 1  ≤  t := by dsimp [t]; omega
  have ht' : 5*t  ≤  k := by dsimp [t]; omega
  have hdist : -5  ≤  (k:ℤ)-10*(t:ℤ) ∧ (k:ℤ)-10*(t:ℤ)  ≤  5 := by dsimp [t]; omega
  have hsq : ((k:ℤ)-10*(t:ℤ))^2  ≤  25 := by
    nlinarith [mul_nonneg (show 0  ≤  5-((k:ℤ)-10*t) by omega) (show 0  ≤  5+((k:ℤ)-10*t) by omega)]
  have hcast : ((k-5*t:ℕ):ℤ)=k-5*(t:ℤ) := by omega
  have hh : (k:ℤ)^2  ≤  20*(t:ℤ)*((k-5*t:ℕ):ℤ)+25 := by rw [hcast]; nlinarith
  exact ⟨ht,ht',by exact_mod_cast hh⟩

theorem baseRange_closed (t : ℕ) : baseRange t=(baseLength t-1)/33 := by
  have hh := baseRange_identity t
  have he : baseLength t-1=baseRange t*33 := by linarith
  rw [he,Int.mul_ediv_cancel _ (by norm_num : (33:ℤ) ≠ 0)]

theorem basePeriods_bound {A : Type*} (seed : A→ℤ)
    (hs : ∀ a, 3 ≤ seed a ∧ seed a ≤ 7) (t : ℕ) (a : BaseAgents A t) :
    0 < basePeriods seed t a ∧ basePeriods seed t a ≤ baseLength t := by
  induction t with
  | zero => exact PEmpty.elim a
  | succ t ih =>
    change BaseAgents A t ⊕ A at a
    have hL := baseLength_pos t
    have hR := baseRange_nonneg t
    have hsmall := baseRange_small t
    have ht : baseLength (t+1)=34*baseLength t := by simp [baseLength,pow_succ]; ring
    cases a with
    | inl a =>
      have hh := ih a
      change 0 < basePeriods seed t a ∧ basePeriods seed t a ≤ baseLength (t+1)
      rw [ht]
      exact ⟨hh.1,by linarith [hh.2]⟩
    | inr a =>
      obtain ⟨hlo,hhi⟩ := hs a
      change 0 < baseLength t*(seed a-1)+baseRange t+1 ∧
        baseLength t*(seed a-1)+baseRange t+1 ≤ baseLength (t+1)
      rw [ht]
      constructor <;> nlinarith [mul_le_mul_of_nonneg_left (show 2 ≤ seed a-1 by omega) hL.le,
        mul_le_mul_of_nonneg_left (show seed a-1 ≤ 6 by omega) hL.le]

theorem basePeriods_injective {A : Type*} (seed : A→ℤ)
    (hs : ∀ a, 3 ≤ seed a ∧ seed a ≤ 7) (hi : Function.Injective seed) (t : ℕ) :
    Function.Injective (basePeriods seed t) := by
  induction t with
  | zero => intro a; exact PEmpty.elim a
  | succ t ih =>
    intro a b hab
    change BaseAgents A t ⊕ A at a b
    have hL := baseLength_pos t
    have hR := baseRange_nonneg t
    cases a with
    | inl a =>
      cases b with
      | inl b => exact congrArg Sum.inl (ih hab)
      | inr b =>
        have hu := (basePeriods_bound seed hs t a).2
        have hlo := (hs b).1
        change basePeriods seed t a=baseLength t*(seed b-1)+baseRange t+1 at hab
        exfalso
        nlinarith [mul_le_mul_of_nonneg_left (show 2 ≤ seed b-1 by omega) hL.le]
    | inr a =>
      cases b with
      | inl b =>
        have hu := (basePeriods_bound seed hs t b).2
        have hlo := (hs a).1
        change baseLength t*(seed a-1)+baseRange t+1=basePeriods seed t b at hab
        exfalso
        nlinarith [mul_le_mul_of_nonneg_left (show 2 ≤ seed a-1 by omega) hL.le]
      | inr b =>
        change baseLength t*(seed a-1)+baseRange t+1=baseLength t*(seed b-1)+baseRange t+1 at hab
        have hh : baseLength t*(seed a-seed b)=0 := by linarith
        have he := (mul_eq_zero.mp hh).resolve_left (ne_of_gt hL)
        exact congrArg Sum.inr (hi (by omega))

theorem familyPeriods_bound {A : Type*} (seed : A→ℤ)
    (hs : ∀ a, 3 ≤ seed a ∧ seed a ≤ 7) (t m : ℕ) (a : FamilyAgents A t m) :
    0 < familyPeriods seed t m a ∧ familyPeriods seed t m a ≤ finalLength t m := by
  induction m with
  | zero => simpa [familyPeriods,finalLength] using basePeriods_bound seed hs t a
  | succ m ih =>
    have hL : 0 < finalLength t m := (baseLength_pos t).trans_le (finalLength_ge t m)
    have hbase : (2:ℤ) ≤ (2:ℤ)^t+1 := by
      have h : (1:ℤ) ≤ (2:ℤ)^t := one_le_pow₀ (by norm_num)
      omega
    have hLNext : finalLength t (m+1)=finalLength t m*((2:ℤ)^t+1) := by
      unfold finalLength; rw [pow_succ]; ring
    have hmul := mul_le_mul_of_nonneg_left hbase hL.le
    change FamilyAgents A t m ⊕ Unit at a
    cases a with
    | inl a =>
      have hh := ih a
      change 0 < familyPeriods seed t m a ∧ familyPeriods seed t m a ≤ finalLength t (m+1)
      rw [hLNext]
      exact ⟨hh.1,by linarith [hh.2]⟩
    | inr u =>
      change 0 < finalLength t m+1 ∧ finalLength t m+1 ≤ finalLength t (m+1)
      rw [hLNext]
      omega

theorem familyPeriods_injective {A : Type*} (seed : A→ℤ)
    (hs : ∀ a, 3 ≤ seed a ∧ seed a ≤ 7) (hi : Function.Injective seed) (t m : ℕ) :
    Function.Injective (familyPeriods seed t m) := by
  induction m with
  | zero => exact basePeriods_injective seed hs hi t
  | succ m ih =>
    intro a b hab
    change FamilyAgents A t m ⊕ Unit at a b
    cases a with
    | inl a =>
      cases b with
      | inl b => exact congrArg Sum.inl (ih hab)
      | inr b =>
        have hh := (familyPeriods_bound seed hs t m a).2
        change familyPeriods seed t m a=finalLength t m+1 at hab
        omega
    | inr a =>
      cases b with
      | inl b =>
        have hh := (familyPeriods_bound seed hs t m b).2
        change finalLength t m+1=familyPeriods seed t m b at hab
        omega
      | inr b => exact congrArg Sum.inr (Subsingleton.elim _ _)

theorem finalLength_lower (t m : ℕ) : (2:ℤ)^(t*m) ≤ finalLength t m := by
  unfold finalLength
  rw [pow_mul]
  have h : ((2:ℤ)^t)^m ≤ ((2:ℤ)^t+1)^m := pow_le_pow_left₀ (by positivity) (by omega) m
  have hL : (1:ℤ) ≤ baseLength t := by have hh := baseLength_pos t; omega
  calc
    _  ≤  ((2:ℤ)^t+1)^m := h
    _ = 1*((2:ℤ)^t+1)^m := by simp
    _  ≤  _ := mul_le_mul_of_nonneg_right hL (by positivity)

theorem family_unschedulable {A : Type*} (seed : A→ℤ)
    (hU : UpperProperty seed 34 {0,1}) (hT : ExactProperty seed 34 {0,1}) (t m : ℕ) :
    ¬ ∃ use : FamilyAgents A t m→Set ℤ, Legal (familyPeriods seed t m) use ∧ ∀ i, ¬Hole use i := by
  rintro ⟨use,hlegal,hfull⟩
  obtain ⟨hU',hT'⟩ := family_properties seed hU hT t m
  obtain ⟨h,p,he,hp,hu⟩ := hU' use hlegal
  have hh : h 0∈Set.range h := ⟨0,rfl⟩
  rw [he.2] at hh
  exact hfull _ hh

theorem family_superexponential_witness {A : Type*} [Fintype A] (seed : A→ℤ) (hcard : Fintype.card A=5)
    (hU : UpperProperty seed 34 {0,1}) (hT : ExactProperty seed 34 {0,1}) (k : ℕ) (hk : 10 ≤ k) :
    ∃ t m : ℕ, Fintype.card (FamilyAgents A t m)=k ∧ 20*t*m+25≥k^2 ∧
      (¬ ∃ use : FamilyAgents A t m→Set ℤ, Legal (familyPeriods seed t m) use ∧ ∀ i, ¬Hole use i) ∧
      ∃ (use : FamilyAgents A t m→Set ℤ) (a : ℤ),
        Legal (familyPeriods seed t m) use ∧ CoversWindow use a ((2:ℤ)^(t*m)-1) := by
  let t := (k+5)/10
  let m := k-5*t
  obtain ⟨ht,ht',hm⟩ := superexponential_exponent k hk
  refine ⟨t,m,?_,hm,family_unschedulable seed hU hT t m,?_⟩
  · rw [familyAgents_card,hcard]
    dsimp [m]
    omega
  · obtain ⟨use,a,hl,hc⟩ := (exact_family_lifetime seed hU hT t m).2
    refine ⟨use,a,hl,?_⟩
    intro z hza hz
    exact hc z hza (by linarith [finalLength_lower t m,baseRange_nonneg t])

end PinwheelTensor

#print axioms PinwheelTensor.upper_telescoping
#print axioms PinwheelTensor.exact_telescoping
#print axioms PinwheelTensor.upper_between
#print axioms PinwheelTensor.exact_between
#print axioms PinwheelTensor.upper_tensor
#print axioms PinwheelTensor.exact_tensor
#print axioms PinwheelTensor.tensor_range
#print axioms PinwheelTensor.tensor_range_lt
#print axioms PinwheelTensor.lifted_upper_spacing
#print axioms PinwheelTensor.lifted_exact_spacing
#print axioms PinwheelTensor.compressed_legal
#print axioms PinwheelTensor.lifted_legal
#print axioms PinwheelTensor.combine_legal
#print axioms PinwheelTensor.combined_hole_iff
#print axioms PinwheelTensor.tensor_label_injective
#print axioms PinwheelTensor.tensor_alphabet_card
#print axioms PinwheelTensor.tensor_alphabet_range
#print axioms PinwheelTensor.increasing_filled
#print axioms PinwheelTensor.interior_card_bound
#print axioms PinwheelTensor.amplify_upper_interval
#print axioms PinwheelTensor.amplify_filled_spacing
#print axioms PinwheelTensor.block_pos
#print axioms PinwheelTensor.cyclePotential_range
#print axioms PinwheelTensor.cyclePotential_increases
#print axioms PinwheelTensor.cycle_boundary
#print axioms PinwheelTensor.cycle_boundary_length
#print axioms PinwheelTensor.augment_legal
#print axioms PinwheelTensor.augment_hole_iff
#print axioms PinwheelTensor.cyclic_amplification_legal
#print axioms PinwheelTensor.enumerate_unbounded
#print axioms PinwheelTensor.combine_enumerates
#print axioms PinwheelTensor.tensor_upper_property
#print axioms PinwheelTensor.tensor_exact_property
#print axioms PinwheelTensor.amplify_upper_property
#print axioms PinwheelTensor.amplify_exact_property
#print axioms PinwheelTensor.enumerates_adjacent
#print axioms PinwheelTensor.consecutive_indices
#print axioms PinwheelTensor.restrict_legal
#print axioms PinwheelTensor.restriction_end_holes
#print axioms PinwheelTensor.restriction_consecutive
#print axioms PinwheelTensor.localUpper_implies_enumerated
#print axioms PinwheelTensor.lifetime_upper
#print axioms PinwheelTensor.lifetime_exact_window
#print axioms PinwheelTensor.templateTime_strict
#print axioms PinwheelTensor.templateTime_between
#print axioms PinwheelTensor.template_legal
#print axioms PinwheelTensor.template_enumerates
#print axioms PinwheelTensor.template_to_exact_property
#print axioms PinwheelTensor.baseLength_pos
#print axioms PinwheelTensor.baseRange_nonneg
#print axioms PinwheelTensor.baseRange_identity
#print axioms PinwheelTensor.baseRange_small
#print axioms PinwheelTensor.baseAlphabet_props
#print axioms PinwheelTensor.baseAgents_card
#print axioms PinwheelTensor.empty_upper
#print axioms PinwheelTensor.empty_exact
#print axioms PinwheelTensor.base_family_properties
#print axioms PinwheelTensor.familyAgents_card
#print axioms PinwheelTensor.finalLength_ge
#print axioms PinwheelTensor.family_properties
#print axioms PinwheelTensor.exact_family_lifetime
#print axioms PinwheelTensor.superexponential_exponent
#print axioms PinwheelTensor.baseRange_closed
#print axioms PinwheelTensor.basePeriods_bound
#print axioms PinwheelTensor.basePeriods_injective
#print axioms PinwheelTensor.familyPeriods_bound
#print axioms PinwheelTensor.familyPeriods_injective
#print axioms PinwheelTensor.finalLength_lower
#print axioms PinwheelTensor.family_unschedulable
#print axioms PinwheelTensor.family_superexponential_witness
