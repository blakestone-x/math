import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Max
import Mathlib.Tactic
open scoped BigOperators
noncomputable section
namespace TernaryQuotient
abbrev Word (ι : Type*) := ι → Fin 3
def Positive {ι : Type*} (x : Word ι) : Prop := ∀ i, x i ≠ 0
abbrev Normal (ι : Type*) := {x : Word ι // ¬ Positive x}
noncomputable instance posFintype (ι : Type*) [Fintype ι] [DecidableEq ι] : Fintype {x : Word ι // Positive x} := Fintype.ofFinite _
noncomputable instance normFintype (ι : Type*) [Fintype ι] [DecidableEq ι] : Fintype (Normal ι) := Fintype.ofFinite _

def positiveEquiv (ι : Type*) :
    {x : Word ι // Positive x} ≃ (ι → Fin 2) where
  toFun x i := ⟨(x.val i).val-1, by omega⟩
  invFun y := ⟨fun i => ⟨(y i).val+1, by omega⟩, by
    intro i h
    have hh := congrArg Fin.val h
    simp at hh⟩
  left_inv x := by
    apply Subtype.ext
    funext i
    apply Fin.ext
    have hz : (x.val i).val ≠ 0 := fun h => x.property i (Fin.ext h)
    dsimp
    omega
  right_inv y := by
    funext i
    apply Fin.ext
    simp

theorem card_normal (ι : Type*) [Fintype ι] [DecidableEq ι] :
    Fintype.card (Normal ι) = 3^Fintype.card ι - 2^Fintype.card ι := by
  classical
  have h := @Fintype.card_subtype_compl (Word ι) inferInstance Positive (posFintype ι) (normFintype ι)
  rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_congr (positiveEquiv ι),Fintype.card_fun,Fintype.card_fin] at h
  exact h

def minimum {ι : Type*} [Fintype ι] [Nonempty ι] (x : Word ι) : Fin 3 :=
  (Finset.univ.image x).min' (Finset.univ_nonempty.image x)

theorem minimum_le {ι : Type*} [Fintype ι] [Nonempty ι] (x : Word ι) (i : ι) :
    minimum x ≤ x i :=
  Finset.min'_le _ _ (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩)

theorem minimum_attained {ι : Type*} [Fintype ι] [Nonempty ι] (x : Word ι) :
    ∃ i, x i = minimum x := by
  obtain ⟨i,_,hi⟩ := Finset.mem_image.mp (Finset.min'_mem (Finset.univ.image x) _)
  exact ⟨i,hi⟩

def canon {ι : Type*} [Fintype ι] [Nonempty ι] (x : Word ι) : Normal ι :=
  ⟨fun i => ⟨(x i).val-(minimum x).val, by omega⟩, by
    intro hp
    obtain ⟨i,hi⟩ := minimum_attained x
    exact hp i (Fin.ext (by simp [hi]))⟩

theorem canon_normal {ι : Type*} [Fintype ι] [Nonempty ι] (x : Normal ι) :
    canon x.val = x := by
  classical
  have hx : ∃ i, x.val i = 0 := by simpa [Positive] using x.property
  obtain ⟨i,hi⟩ := hx
  have h := minimum_le x.val i
  rw [hi] at h
  have hm : minimum x.val = 0 := Fin.ext (by simpa using h)
  apply Subtype.ext
  funext j
  apply Fin.ext
  simp [canon,hm]

def ShiftEq {ι : Type*} (x y : Word ι) : Prop :=
  ∃ c : ℤ, ∀ i, ((x i).val:ℤ) - ((y i).val:ℤ) = c

theorem canon_eq_iff {ι : Type*} [Fintype ι] [Nonempty ι] (x y : Word ι) :
    canon x = canon y ↔ ShiftEq x y := by
  constructor
  · intro h
    refine ⟨((minimum x).val:ℤ)-((minimum y).val:ℤ),?_⟩
    intro i
    have hxy := congrArg Fin.val (congrFun (congrArg Subtype.val h) i)
    change (x i).val-(minimum x).val = (y i).val-(minimum y).val at hxy
    have hx := minimum_le x i
    have hy := minimum_le y i
    omega
  · rintro ⟨c,h⟩
    obtain ⟨i,hi⟩ := minimum_attained x
    obtain ⟨j,hj⟩ := minimum_attained y
    have h1 := h i
    have h2 := h j
    have h3 := minimum_le y i
    have h4 := minimum_le x j
    rw [hi] at h1
    rw [hj] at h2
    have hmin : ((minimum x).val:ℤ)-((minimum y).val:ℤ) = c := by omega
    apply Subtype.ext
    funext k
    apply Fin.ext
    change (x k).val-(minimum x).val = (y k).val-(minimum y).val
    have hx := minimum_le x k
    have hy := minimum_le y k
    have hh := h k
    omega

theorem normal_eq_iff {ι : Type*} [Fintype ι] [Nonempty ι] (x y : Normal ι) :
    x=y ↔ ShiftEq x.val y.val := by
  rw [← canon_normal x,← canon_normal y,canon_eq_iff]
  simp [canon_normal]

def energy {ι R : Type*} [Fintype ι] [AddCommGroup R] (a : ι → R) (x : Word ι) : R :=
    ∑ i, (((x i).val:ℤ)-1) • a i

theorem energy_sub {ι R : Type*} [Fintype ι] [AddCommGroup R] (a : ι → R) (x y : Word ι) :
    energy a x - energy a y = ∑ i, (((x i).val:ℤ)-((y i).val:ℤ)) • a i := by
  unfold energy
  rw [← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [sub_eq_add_neg,← sub_zsmul]
  congr 1
  ring

theorem energy_eq_iff {ι R : Type*} [Fintype ι] [AddCommGroup R] (a : ι → R)
    (hker : ∀ c : ι → ℤ, (∑ i, c i • a i)=0 ↔ ∃ t : ℤ, ∀ i, c i=t)
    (x y : Word ι) :
    energy a x = energy a y ↔ ShiftEq x y := by
  rw [← sub_eq_zero,energy_sub,hker]
  rfl

theorem energy_card {ι R : Type*} [Fintype ι] [Nonempty ι] [DecidableEq ι]
    [AddCommGroup R] [DecidableEq R] (a : ι→R)
    (hker : ∀ c : ι → ℤ, (∑ i, c i • a i)=0 ↔ ∃ t : ℤ, ∀ i, c i=t) :
    (Finset.univ.image (energy a)).card = 3^Fintype.card ι - 2^Fintype.card ι := by
  classical
  have h : (Finset.univ : Finset (Normal ι)).card = (Finset.univ.image (energy a)).card := by
    apply Finset.card_bij (fun x _ => energy a x.val)
    · intro x _
      exact Finset.mem_image.mpr ⟨x.val,Finset.mem_univ _,rfl⟩
    · intro x _ y _ h
      exact (normal_eq_iff x y).mpr ((energy_eq_iff a hker x.val y.val).mp h)
    · intro b hb
      obtain ⟨y,_,rfl⟩ := Finset.mem_image.mp hb
      refine ⟨canon y,Finset.mem_univ _,?_⟩
      apply (energy_eq_iff a hker _ _).mpr
      apply (canon_eq_iff _ _).mp
      rw [canon_normal]
  rw [← h,Finset.card_univ]
  exact card_normal ι
abbrev BlockWord (α J ι : Type*) := Word α × (J → Word ι)
abbrev BlockNormal (α J ι : Type*) := Word α × (J → Normal ι)
def blockEnergy {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι] [AddCommGroup R]
    (a : α→R) (b : J→ι→R) (x : BlockWord α J ι) : R :=
  energy a x.1 + ∑ j, energy (b j) (x.2 j)

def BlockShiftEq {α J ι : Type*} (x y : BlockWord α J ι) : Prop :=
    x.1=y.1 ∧ ∀ j, ShiftEq (x.2 j) (y.2 j)

def BlockKernel {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι] [AddCommGroup R]
    (a : α→R) (b : J→ι→R) : Prop :=
  ∀ c : α→ℤ, ∀ d : J→ι→ℤ,
    (∑ i, c i • a i)+(∑ j, ∑ i, d j i • b j i)=0 ↔
      (∀ i, c i=0) ∧ (∀ j, ∃ t : ℤ, ∀ i, d j i=t)

theorem blockEnergy_sub {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι] [AddCommGroup R]
    (a : α→R) (b : J→ι→R) (x y : BlockWord α J ι) :
    blockEnergy a b x - blockEnergy a b y =
      (∑ i, (((x.1 i).val:ℤ)-((y.1 i).val:ℤ)) • a i) +
      ∑ j, ∑ i, (((x.2 j i).val:ℤ)-((y.2 j i).val:ℤ)) • b j i := by
  unfold blockEnergy
  rw [show energy a x.1 + (∑ j,energy (b j) (x.2 j)) -
      (energy a y.1 + (∑ j,energy (b j) (y.2 j))) =
      (energy a x.1 - energy a y.1) +
      ((∑ j,energy (b j) (x.2 j)) - (∑ j,energy (b j) (y.2 j))) by abel]
  rw [energy_sub,← Finset.sum_sub_distrib]
  simp_rw [energy_sub]

theorem block_energy_eq_iff {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι] [AddCommGroup R]
    (a : α→R) (b : J→ι→R) (hker : BlockKernel a b) (x y : BlockWord α J ι) :
    blockEnergy a b x = blockEnergy a b y ↔ BlockShiftEq x y := by
  rw [← sub_eq_zero,blockEnergy_sub,hker]
  unfold BlockShiftEq ShiftEq
  constructor
  · rintro ⟨h1,h2⟩
    refine ⟨?_,h2⟩
    funext i
    apply Fin.ext
    have hi := h1 i
    omega
  · rintro ⟨h1,h2⟩
    refine ⟨?_,h2⟩
    intro i
    rw [h1,sub_self]

def blockCanon {α J ι : Type*} [Fintype ι] [Nonempty ι]
    (x : BlockWord α J ι) : BlockNormal α J ι := (x.1,fun j => canon (x.2 j))

def unnormal {α J ι : Type*} (x : BlockNormal α J ι) : BlockWord α J ι :=
    (x.1,fun j => (x.2 j).val)

theorem block_canon_eq_iff {α J ι : Type*} [Fintype ι] [Nonempty ι] (x y : BlockWord α J ι) :
    blockCanon x = blockCanon y ↔ BlockShiftEq x y := by
  unfold blockCanon BlockShiftEq
  constructor
  · intro h
    exact ⟨congrArg (fun z : BlockNormal α J ι => z.1) h,fun j => (canon_eq_iff _ _).mp (congrFun (congrArg (fun z : BlockNormal α J ι => z.2) h) j)⟩
  · rintro ⟨ha,hb⟩
    exact Prod.ext ha (funext (fun j => (canon_eq_iff _ _).mpr (hb j)))

theorem block_canon_normal {α J ι : Type*} [Fintype ι] [Nonempty ι] (x : BlockNormal α J ι) :
    blockCanon (unnormal x) = x := by
  apply Prod.ext
  · rfl
  · funext j
    exact canon_normal (x.2 j)

theorem card_block_normal (α J ι : Type*) [Fintype α] [Fintype J] [Fintype ι]
    [DecidableEq α] [DecidableEq J] [DecidableEq ι] :
    Fintype.card (BlockNormal α J ι) =
      3^Fintype.card α * (3^Fintype.card ι-2^Fintype.card ι)^Fintype.card J := by
  unfold BlockNormal
  rw [Fintype.card_prod,Fintype.card_fun,Fintype.card_fin,Fintype.card_fun,card_normal]

theorem block_energy_card {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι] [Nonempty ι]
    [DecidableEq α] [DecidableEq J] [DecidableEq ι] [AddCommGroup R] [DecidableEq R]
    (a : α→R) (b : J→ι→R) (hker : BlockKernel a b) :
    (Finset.univ.image (blockEnergy a b)).card =
      3^Fintype.card α * (3^Fintype.card ι-2^Fintype.card ι)^Fintype.card J := by
  classical
  have h : (Finset.univ : Finset (BlockNormal α J ι)).card =
      (Finset.univ.image (blockEnergy a b)).card := by
    apply Finset.card_bij (fun x _ => blockEnergy a b (unnormal x))
    · intro x _
      exact Finset.mem_image.mpr ⟨unnormal x,Finset.mem_univ _,rfl⟩
    · intro x _ y _ h
      have hh := (block_canon_eq_iff _ _).mpr ((block_energy_eq_iff a b hker _ _).mp h)
      simpa [block_canon_normal] using hh
    · intro e he
      obtain ⟨y,_,rfl⟩ := Finset.mem_image.mp he
      refine ⟨blockCanon y,Finset.mem_univ _,?_⟩
      apply (block_energy_eq_iff a b hker _ _).mpr
      apply (block_canon_eq_iff _ _).mp
      rw [block_canon_normal]
  rw [← h,Finset.card_univ]
  exact card_block_normal α J ι

def signZ (s : Bool) : ℤ := if s then -1 else 1
def flipDigit (s : Bool) (x : Fin 3) : Fin 3 :=
  if s then ⟨2-x.val,by omega⟩ else x

theorem flipDigit_involutive (s : Bool) (x : Fin 3) : flipDigit s (flipDigit s x) = x := by
  cases s <;> simp [flipDigit]
  apply Fin.ext
  dsimp
  omega

theorem flipDigit_coeff (s : Bool) (x : Fin 3) :
    (((flipDigit s x).val:ℤ)-1) = signZ s * (((x).val:ℤ)-1) := by
  cases s <;> simp [flipDigit,signZ]
  omega

def SignedBlockKernel {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι] [AddCommGroup R]
    (a : α→R) (b : J→ι→R) (sgn : J→ι→Bool) : Prop :=
  ∀ c : α→ℤ, ∀ d : J→ι→ℤ,
    (∑ i, c i • a i)+(∑ j, ∑ i, d j i • b j i)=0 ↔
      (∀ i, c i=0) ∧ (∀ j, ∃ t : ℤ, ∀ i, d j i=t*signZ (sgn j i))

def signedWeights {R J ι : Type*} [AddCommGroup R] (b : J→ι→R) (sgn : J→ι→Bool) : J→ι→R :=
    fun j i => signZ (sgn j i) • b j i

theorem signed_kernel_equiv {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι] [AddCommGroup R]
    (a : α→R) (b : J→ι→R) (sgn : J→ι→Bool) (hker : SignedBlockKernel a b sgn) :
    BlockKernel a (signedWeights b sgn) := by
  intro c d
  unfold signedWeights
  simp_rw [smul_smul]
  rw [hker]
  constructor
  · rintro ⟨h1,h2⟩
    refine ⟨h1,fun j => ?_⟩
    obtain ⟨t,ht⟩ := h2 j
    refine ⟨t,fun i => ?_⟩
    have hi := ht i
    cases h : sgn j i <;> simp [h,signZ] at hi <;> exact hi
  · rintro ⟨h1,h2⟩
    refine ⟨h1,fun j => ?_⟩
    obtain ⟨t,ht⟩ := h2 j
    exact ⟨t,fun i => by rw [ht]⟩

def blockFlip {α J ι : Type*} (sgn : J→ι→Bool) (x : BlockWord α J ι) : BlockWord α J ι :=
    (x.1,fun j i => flipDigit (sgn j i) (x.2 j i))

theorem blockFlip_involutive {α J ι : Type*} (sgn : J→ι→Bool) (x : BlockWord α J ι) :
    blockFlip sgn (blockFlip sgn x) = x := by
  apply Prod.ext
  · rfl
  · funext j i
    exact flipDigit_involutive _ _

theorem energy_signed_flip {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι] [AddCommGroup R]
    (a : α→R) (b : J→ι→R) (sgn : J→ι→Bool) (x : BlockWord α J ι) :
    blockEnergy a (signedWeights b sgn) x = blockEnergy a b (blockFlip sgn x) := by
  unfold blockEnergy energy signedWeights blockFlip
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  rw [smul_smul,flipDigit_coeff,mul_comm]

theorem signed_block_energy_card {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι] [Nonempty ι]
    [DecidableEq α] [DecidableEq J] [DecidableEq ι] [AddCommGroup R] [DecidableEq R]
    (a : α→R) (b : J→ι→R) (sgn : J→ι→Bool) (hker : SignedBlockKernel a b sgn) :
    (Finset.univ.image (blockEnergy a b)).card =
      3^Fintype.card α * (3^Fintype.card ι-2^Fintype.card ι)^Fintype.card J := by
  have heq : Finset.univ.image (blockEnergy a b) =
      Finset.univ.image (blockEnergy a (signedWeights b sgn)) := by
    ext e
    simp only [Finset.mem_image,Finset.mem_univ,true_and]
    constructor
    · rintro ⟨x,rfl⟩
      refine ⟨blockFlip sgn x,?_⟩
      rw [energy_signed_flip,blockFlip_involutive]
    · rintro ⟨x,rfl⟩
      exact ⟨blockFlip sgn x,(energy_signed_flip _ _ _ _).symm⟩
  rw [heq]
  exact block_energy_card a _ (signed_kernel_equiv a b sgn hker)

theorem signed_block_energy_eq_iff {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι]
    [AddCommGroup R] (a : α→R) (b : J→ι→R) (sgn : J→ι→Bool)
    (hker : SignedBlockKernel a b sgn) (x y : BlockWord α J ι) :
    blockEnergy a b x = blockEnergy a b y ↔ x.1=y.1 ∧
      ∀ j, ∃ t : ℤ, ∀ i, ((x.2 j i).val:ℤ)-((y.2 j i).val:ℤ)=t*signZ (sgn j i) := by
  rw [← sub_eq_zero,blockEnergy_sub,hker]
  constructor
  · rintro ⟨h1,h2⟩
    refine ⟨?_,h2⟩
    funext i
    apply Fin.ext
    have hi := h1 i
    omega
  · rintro ⟨h1,h2⟩
    exact ⟨fun i => by rw [h1,sub_self],h2⟩

def RationalBlockKernel {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι]
    [AddCommGroup R] [Module ℚ R]
    (a : α→R) (b : J→ι→R) (sgn : J→ι→Bool) : Prop :=
  ∀ c : α→ℚ, ∀ d : J→ι→ℚ,
    (∑ i, c i • a i)+(∑ j, ∑ i, d j i • b j i)=0 ↔
      (∀ i, c i=0) ∧ (∀ j, ∃ t : ℚ, ∀ i, d j i=t*(signZ (sgn j i):ℚ))

theorem rational_to_integer_kernel {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι]
    [Nonempty ι] [AddCommGroup R] [Module ℚ R]
    (a : α→R) (b : J→ι→R) (sgn : J→ι→Bool)
    (h : RationalBlockKernel a b sgn) : SignedBlockKernel a b sgn := by
  classical
  intro c d
  have hh := h (fun i => (c i:ℚ)) (fun j i => (d j i:ℚ))
  simp only [Int.cast_smul_eq_zsmul] at hh
  rw [hh]
  constructor
  · rintro ⟨hc,hd⟩
    refine ⟨fun i => by exact_mod_cast hc i, fun j => ?_⟩
    obtain ⟨t,ht⟩ := hd j
    let i0 : ι := Classical.choice inferInstance
    let q : ℤ := d j i0 * signZ (sgn j i0)
    have hq : (q:ℚ)=t := by
      dsimp [q]
      push_cast
      rw [ht i0]
      cases hs : sgn j i0 <;> simp [hs,signZ]
    refine ⟨q,fun i => ?_⟩
    have hi := ht i
    rw [← hq,← Int.cast_mul] at hi
    exact_mod_cast hi
  · rintro ⟨hc,hd⟩
    refine ⟨fun i => by exact_mod_cast hc i, fun j => ?_⟩
    obtain ⟨t,ht⟩ := hd j
    exact ⟨(t:ℚ),fun i => by exact_mod_cast ht i⟩

theorem rational_signed_block_card {α J ι R : Type*} [Fintype α] [Fintype J] [Fintype ι] [Nonempty ι]
    [DecidableEq α] [DecidableEq J] [DecidableEq ι] [AddCommGroup R] [DecidableEq R] [Module ℚ R]
    (a : α→R) (b : J→ι→R) (sgn : J→ι→Bool) (h : RationalBlockKernel a b sgn) :
    (Finset.univ.image (blockEnergy a b)).card =
      3^Fintype.card α * (3^Fintype.card ι-2^Fintype.card ι)^Fintype.card J :=
  signed_block_energy_card _ _ _ (rational_to_integer_kernel _ _ _ h)

theorem odd_prime_family_card {R : Type*} [AddCommGroup R] [DecidableEq R] [Module ℚ R]
    (p q : ℕ) (hp : 0<p)
    (a : Fin ((p-1)/2)→R) (b : Fin ((q-1)/2)→Fin p→R)
    (sgn : Fin ((q-1)/2)→Fin p→Bool) (h : RationalBlockKernel a b sgn) :
    (Finset.univ.image (blockEnergy a b)).card =
      3^((p-1)/2)*(3^p-2^p)^((q-1)/2) := by
  haveI : Nonempty (Fin p) := ⟨⟨0,hp⟩⟩
  rw [rational_signed_block_card _ _ _ h]
  simp

theorem even_prime_family_degree {R : Type*} [AddCommGroup R] [DecidableEq R] [Module ℚ R]
    (p q : ℕ) (hp : 0<p)
    (a : Fin (p-1)→R) (b : Fin (q/2-1)→Fin p→R)
    (sgn : Fin (q/2-1)→Fin p→Bool) (h : RationalBlockKernel a b sgn) :
    2*(Finset.univ.image (blockEnergy a b)).card =
      2*3^(p-1)*(3^p-2^p)^(q/2-1) := by
  haveI : Nonempty (Fin p) := ⟨⟨0,hp⟩⟩
  rw [rational_signed_block_card _ _ _ h]
  simp [mul_assoc]

end TernaryQuotient
#print axioms TernaryQuotient.card_normal
#print axioms TernaryQuotient.minimum_le
#print axioms TernaryQuotient.minimum_attained
#print axioms TernaryQuotient.canon_normal
#print axioms TernaryQuotient.canon_eq_iff
#print axioms TernaryQuotient.normal_eq_iff
#print axioms TernaryQuotient.energy_sub
#print axioms TernaryQuotient.energy_eq_iff
#print axioms TernaryQuotient.energy_card
#print axioms TernaryQuotient.blockEnergy_sub
#print axioms TernaryQuotient.block_energy_eq_iff
#print axioms TernaryQuotient.block_canon_eq_iff
#print axioms TernaryQuotient.block_canon_normal
#print axioms TernaryQuotient.card_block_normal
#print axioms TernaryQuotient.block_energy_card
#print axioms TernaryQuotient.flipDigit_involutive
#print axioms TernaryQuotient.flipDigit_coeff
#print axioms TernaryQuotient.signed_kernel_equiv
#print axioms TernaryQuotient.blockFlip_involutive
#print axioms TernaryQuotient.energy_signed_flip
#print axioms TernaryQuotient.signed_block_energy_card
#print axioms TernaryQuotient.signed_block_energy_eq_iff
#print axioms TernaryQuotient.rational_to_integer_kernel
#print axioms TernaryQuotient.rational_signed_block_card
#print axioms TernaryQuotient.odd_prime_family_card
#print axioms TernaryQuotient.even_prime_family_degree
