import GriesmerLower
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace BinaryLattice
open HongZhao
open scoped BigOperators
noncomputable section

abbrev Space (N : ℕ) := Fin N→ℝ

def halfBit (b : Bit) : ℝ := if b=0 then 0 else 1/2
def carry (a b : Bit) : ℤ := if a=1 ∧ b=1 then 1 else 0
def borrow (b : Bit) : ℤ := if b=1 then -1 else 0

theorem halfBit_add (a b : Bit) :
    halfBit a+halfBit b=(carry a b : ℝ)+halfBit (a+b) := by
  rcases eq_or_ne a 0 with rfl|ha
  · rcases eq_or_ne b 0 with rfl|hb
    · simp [halfBit,carry]
    · rw [bit_ne_zero hb]
      simp [halfBit,carry]
  · rw [bit_ne_zero ha]
    rcases eq_or_ne b 0 with rfl|hb
    · simp [halfBit,carry]
    · rw [bit_ne_zero hb]
      simp [halfBit,carry,show (1:Bit)+1=0 by decide]
      norm_num

theorem halfBit_neg (b : Bit) :
    -halfBit b=(borrow b : ℝ)+halfBit (-b) := by
  rcases eq_or_ne b 0 with rfl|hb
  · simp [halfBit,borrow]
  · rw [bit_ne_zero hb]
    norm_num [halfBit,borrow,show -(1:Bit)=1 by decide]

def halfVec {N : ℕ} (x : Vec N) : Space N := fun i=>halfBit (x i)
def intVec {N : ℕ} (z : Fin N→ℤ) : Space N := fun i=>z i

def Rep {N : ℕ} (x : Space N) (c : Vec N) : Prop :=
  ∃ z : Fin N→ℤ,∀ i, x i=(z i : ℝ)+halfBit (c i)

theorem rep_half {N : ℕ} (c : Vec N) : Rep (halfVec c) c :=
  ⟨0,fun i=>by simp [halfVec]⟩

theorem rep_zero (N : ℕ) : Rep (0 : Space N) (0 : Vec N) := ⟨0,by simp [halfBit]⟩

theorem rep_add {N : ℕ} {x y : Space N} {a b : Vec N}
    (hx : Rep x a) (hy : Rep y b) : Rep (x+y) (a+b) := by
  obtain ⟨z,hz⟩ := hx
  obtain ⟨w,hw⟩ := hy
  refine ⟨fun i=>z i+w i+carry (a i) (b i),?_⟩
  intro i
  change x i+y i=((z i+w i+carry (a i) (b i):ℤ):ℝ)+halfBit (a i+b i)
  rw [hz,hw,Int.cast_add,Int.cast_add]
  linarith [halfBit_add (a i) (b i)]

theorem rep_neg {N : ℕ} {x : Space N} {a : Vec N} (hx : Rep x a) : Rep (-x) (-a) := by
  obtain ⟨z,hz⟩ := hx
  refine ⟨fun i=>-z i+borrow (a i),?_⟩
  intro i
  change -x i=(((-z i+borrow (a i)):ℤ):ℝ)+halfBit (-a i)
  rw [hz,Int.cast_add,Int.cast_neg]
  linarith [halfBit_neg (a i)]

theorem halfBit_representative_unique (a b : Bit) (z w : ℤ)
    (h : (z:ℝ)+halfBit a=(w:ℝ)+halfBit b) : a=b := by
  rcases eq_or_ne a 0 with rfl|ha
  · rcases eq_or_ne b 0 with rfl|hb
    · rfl
    · rw [bit_ne_zero hb] at h ⊢
      exfalso
      simp [halfBit] at h
      have hh : 2*(z:ℝ)-2*(w:ℝ)=1 := by linarith
      have hh' : 2*z-2*w=1 := by exact_mod_cast hh
      omega
  · rw [bit_ne_zero ha] at h ⊢
    rcases eq_or_ne b 0 with rfl|hb
    · exfalso
      simp [halfBit] at h
      have hh : 2*(w:ℝ)-2*(z:ℝ)=1 := by linarith
      have hh' : 2*w-2*z=1 := by exact_mod_cast hh
      omega
    · rw [bit_ne_zero hb]

theorem rep_unique {N : ℕ} {x : Space N} {a b : Vec N} (ha : Rep x a) (hb : Rep x b) : a=b := by
  obtain ⟨z,hz⟩ := ha
  obtain ⟨w,hw⟩ := hb
  funext i
  exact halfBit_representative_unique _ _ _ _ ((hz i).symm.trans (hw i))

def lattice {N : ℕ} (C : Submodule Bit (Vec N)) : AddSubgroup (Space N) where
  carrier := {x | ∃ c : C, Rep x c.val}
  zero_mem' := ⟨0,rep_zero N⟩
  add_mem' := by
    rintro x y ⟨a,ha⟩ ⟨b,hb⟩
    exact ⟨a+b,rep_add ha hb⟩
  neg_mem' := by
    rintro x ⟨a,ha⟩
    exact ⟨-a,rep_neg ha⟩

def integerLattice (N : ℕ) : AddSubgroup (Space N) where
  carrier := {x | Rep x 0}
  zero_mem' := rep_zero N
  add_mem' := by
    intro x y hx hy
    simpa using rep_add hx hy
  neg_mem' := by
    intro x hx
    simpa using rep_neg hx

theorem integer_subset_lattice {N : ℕ} (C : Submodule Bit (Vec N)) :
    integerLattice N≤lattice C := by
  intro x hx
  exact ⟨0,hx⟩

theorem mem_integer_iff {N : ℕ} (x : Space N) :
    x∈integerLattice N ↔ ∃ z : Fin N→ℤ,x=intVec z := by
  change Rep x 0 ↔ _
  constructor
  · rintro ⟨z,hz⟩
    refine ⟨z,funext (fun i=>?_)⟩
    simpa [intVec,halfBit] using hz i
  · rintro ⟨z,rfl⟩
    exact ⟨z,by simp [intVec,halfBit]⟩

def repr {N : ℕ} {C : Submodule Bit (Vec N)} (x : lattice C) : C :=
  Classical.choose x.property

theorem repr_spec {N : ℕ} {C : Submodule Bit (Vec N)} (x : lattice C) :
    Rep x.val (repr x).val := Classical.choose_spec x.property

theorem repr_unique {N : ℕ} {C : Submodule Bit (Vec N)} (x : lattice C) (c : C)
    (hc : Rep x.val c.val) : repr x=c :=
  Subtype.ext (rep_unique (repr_spec x) hc)

def residue {N : ℕ} (C : Submodule Bit (Vec N)) : lattice C→+C where
  toFun := repr
  map_zero' := repr_unique 0 0 (rep_zero N)
  map_add' x y := repr_unique (x+y) (repr x+repr y) (rep_add (repr_spec x) (repr_spec y))

theorem residue_surjective {N : ℕ} (C : Submodule Bit (Vec N)) :
    Function.Surjective (residue C) := by
  intro c
  refine ⟨⟨halfVec c.val,⟨c,rep_half c.val⟩⟩,?_⟩
  exact repr_unique _ c (rep_half c.val)

def integerInside {N : ℕ} (C : Submodule Bit (Vec N)) : AddSubgroup (lattice C) :=
  (integerLattice N).comap (lattice C).subtype

theorem residue_ker {N : ℕ} (C : Submodule Bit (Vec N)) :
    (residue C).ker=integerInside C := by
  ext x
  rw [AddMonoidHom.mem_ker,integerInside,AddSubgroup.mem_comap]
  change repr x=0 ↔ Rep x.val 0
  constructor
  · intro h
    have hh := repr_spec x
    rw [h] at hh
    exact hh
  · exact repr_unique x 0

def quotientEquiv {N : ℕ} (C : Submodule Bit (Vec N)) : (lattice C ⧸ integerInside C) ≃+ C := by
  rw [← residue_ker]
  exact QuotientAddGroup.quotientKerEquivOfSurjective (residue C) (residue_surjective C)

theorem quotient_card {N : ℕ} (C : Submodule Bit (Vec N)) :
    Nat.card (lattice C ⧸ integerInside C)=2^Module.finrank Bit C := by
  rw [Nat.card_congr (quotientEquiv C).toEquiv,Module.natCard_eq_pow_finrank (K:=Bit) (V:=C)]
  norm_num [Bit,Nat.card_eq_fintype_card,ZMod.card]

def normPow {N : ℕ} (p : ℝ) (x : Space N) : ℝ :=
  ∑ i : Fin N, |x i|^p

theorem integer_half_abs (z : ℤ) : (1/2:ℝ)≤|(z:ℝ)+1/2| := by
  by_cases h : 0≤z
  · have h' : 0≤(z:ℝ) := by exact_mod_cast h
    rw [abs_of_nonneg (by linarith)]
    linarith
  · have hz : z≤-1 := by omega
    have hz' : (z:ℝ)≤-1 := by exact_mod_cast hz
    rw [abs_of_nonpos (by linarith)]
    linarith

theorem rep_norm_lower {N : ℕ} (p : ℝ) (hp : 0<p) {x : Space N} {c : Vec N}
    (h : Rep x c) : (hamming c : ℝ)*(1/2:ℝ)^p≤normPow p x := by
  classical
  obtain ⟨z,hz⟩ := h
  unfold normPow hamming
  rw [Finset.card_filter]
  push_cast
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i hi
  by_cases hc : c i=0
  · simp [hc,Real.rpow_nonneg (abs_nonneg _)]
  · simp only [hc,ne_eq,not_false_eq_true,if_true,one_mul]
    apply Real.rpow_le_rpow (by norm_num) ?_ hp.le
    rw [hz,halfBit,if_neg hc]
    exact integer_half_abs (z i)

theorem half_norm_exact {N : ℕ} (p : ℝ) (hp : 0<p) (c : Vec N) :
    normPow p (halfVec c)=(hamming c : ℝ)*(1/2:ℝ)^p := by
  classical
  unfold normPow hamming
  rw [Finset.card_filter]
  push_cast
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  by_cases hc : c i=0
  · simp [halfVec,halfBit,hc,Real.zero_rpow hp.ne']
  · simp [halfVec,halfBit,hc]

theorem norm_bound_iff_weight (p : ℝ) (w : ℕ) :
    1<(w:ℝ)*(1/2:ℝ)^p ↔ (2:ℝ)^p<w := by
  rw [Real.div_rpow (by norm_num : 0≤(1:ℝ)) (by norm_num : 0≤(2:ℝ)),Real.one_rpow,
    mul_one_div]
  rw [lt_div_iff₀ (Real.rpow_pos_of_pos (by norm_num) _),one_mul]

theorem rep_integer_iff_zero {N : ℕ} {x : Space N} {c : Vec N} (hc : Rep x c) :
    x∈integerLattice N ↔ c=0 := by
  constructor
  · intro hi
    exact rep_unique hc hi
  · intro h
    subst c
    exact hc

def nonintegerAdmissible {N : ℕ} (p : ℝ) (C : Submodule Bit (Vec N)) : Prop :=
  ∀ x∈lattice C,x∉integerLattice N→1<normPow p x

theorem noninteger_admissible_iff {N : ℕ} (p : ℝ) (hp : 0<p)
    (C : Submodule Bit (Vec N)) :
    nonintegerAdmissible p C ↔ ∀ c∈C,c≠0→(2:ℝ)^p<hamming c := by
  constructor
  · intro h c hc hn
    have hrep := rep_half c
    have hlat : halfVec c∈lattice C := ⟨⟨c,hc⟩,hrep⟩
    have hnot : halfVec c∉integerLattice N := fun hh=>hn ((rep_integer_iff_zero hrep).mp hh)
    have hw := h _ hlat hnot
    rw [half_norm_exact p hp c] at hw
    exact (norm_bound_iff_weight p _).mp hw
  · intro h x hx hnx
    obtain ⟨c,hrep⟩ := hx
    have hn : c.val≠0 := fun hz=>hnx ((rep_integer_iff_zero hrep).mpr hz)
    exact ((norm_bound_iff_weight p _).mpr (h _ c.property hn)).trans_le (rep_norm_lower p hp hrep)

def D (p : ℝ) : ℕ := ⌊(2:ℝ)^p⌋₊+1

theorem strict_weight_floor (p : ℝ) (w : ℕ) :
    (2:ℝ)^p<w ↔ D p≤w := by
  unfold D
  have hpos : 0≤(2:ℝ)^p := Real.rpow_nonneg (by norm_num) _
  rw [← Nat.floor_lt hpos]
  omega

theorem noninteger_admissible_code {N : ℕ} (p : ℝ) (hp : 0<p)
    (C : Submodule Bit (Vec N)) :
    nonintegerAdmissible p C ↔ ∀ c∈C,c≠0→D p≤hamming c := by
  rw [noninteger_admissible_iff p hp]
  simp only [strict_weight_floor]

theorem double_rep_integer {N : ℕ} {x : Space N} {c : Vec N} (hc : Rep x c) :
    (2:ℕ) • x∈integerLattice N := by
  change Rep ((2:ℕ) • x) 0
  rw [two_nsmul]
  have h := rep_add hc hc
  rwa [(zero_iff_add_zero c c).mpr rfl] at h

theorem lattice_double_integer {N : ℕ} (C : Submodule Bit (Vec N)) (x : Space N)
    (hx : x∈lattice C) : (2:ℕ) • x∈integerLattice N := by
  obtain ⟨c,hc⟩ := hx
  exact double_rep_integer hc

theorem half_integer_rep {N : ℕ} (x : Space N) (h : (2:ℕ) • x∈integerLattice N) :
    ∃ c : Vec N,Rep x c := by
  obtain ⟨z,hz⟩ := (mem_integer_iff _).mp h
  let c : Vec N := fun i=>if z i%2=0 then 0 else 1
  refine ⟨c,⟨fun i=>z i/2,?_⟩⟩
  intro i
  have hx := congrFun hz i
  change ((2:ℕ) • x) i=(z i:ℝ) at hx
  rw [two_nsmul] at hx
  change x i+x i=(z i:ℝ) at hx
  have hdiv := congrArg (fun u : ℤ=>(u:ℝ)) (Int.mul_ediv_add_emod (z i) 2)
  push_cast at hdiv
  rcases Int.emod_two_eq_zero_or_one (z i) with h0|h1
  · rw [h0] at hdiv
    simp [c,h0,halfBit]
    linarith
  · rw [h1] at hdiv
    simp [c,h1,halfBit]
    linarith

theorem intVec_mem {N : ℕ} (z : Fin N→ℤ) : intVec z∈integerLattice N :=
  (mem_integer_iff _).mpr ⟨z,rfl⟩

theorem rep_translate {N : ℕ} {G : AddSubgroup (Space N)} (hG : integerLattice N≤G)
    {x : Space N} {c : Vec N} (hc : Rep x c) : x∈G ↔ halfVec c∈G := by
  obtain ⟨z,hz⟩ := hc
  have hzG := hG (intVec_mem z)
  have he : x=intVec z+halfVec c := by funext i; exact hz i
  rw [he]
  constructor
  · intro h
    have hh := G.sub_mem h hzG
    simpa [add_sub_cancel_left] using hh
  · exact G.add_mem hzG

def codeOf {N : ℕ} (G : AddSubgroup (Space N)) (hG : integerLattice N≤G) :
    Submodule Bit (Vec N) where
  carrier := {c | halfVec c∈G}
  zero_mem' := by
    have he : halfVec (0:Vec N)=0 := by funext i; simp [halfVec,halfBit]
    rw [Set.mem_setOf_eq,he]
    exact G.zero_mem
  add_mem' := by
    intro a b ha hb
    change halfVec (a+b)∈G
    exact (rep_translate hG (rep_add (rep_half a) (rep_half b))).mp (G.add_mem ha hb)
  smul_mem' := by
    intro t a ha
    change halfVec (t • a)∈G
    rcases eq_or_ne t 0 with rfl|ht
    · rw [zero_smul]
      have he : halfVec (0:Vec N)=0 := by funext i; simp [halfVec,halfBit]
      rw [he]
      exact G.zero_mem
    · rw [bit_ne_zero ht,one_smul]
      exact ha

/-- Every subgroup containing the integer lattice and whose quotient
exponent divides two is exactly the Construction-A lattice of a binary
linear code. No assumption of finite generation is needed in the proof. -/
theorem exponent_two_classification {N : ℕ} (G : AddSubgroup (Space N))
    (hG : integerLattice N≤G)
    (h2 : ∀ x∈G,(2:ℕ) • x∈integerLattice N) :
    G=lattice (codeOf G hG) := by
  ext x
  constructor
  · intro hx
    obtain ⟨c,hc⟩ := half_integer_rep x (h2 x hx)
    exact ⟨⟨c,(rep_translate hG hc).mp hx⟩,hc⟩
  · rintro ⟨c,hc⟩
    exact (rep_translate hG hc).mpr c.property

theorem integer_abs_nonzero (z : ℤ) (hz : z≠0) : (1:ℝ)≤|(z:ℝ)| := by
  rw [← Int.cast_abs]
  exact_mod_cast Int.one_le_abs hz

/-- Every binary Construction-A lattice is uniformly separated in a
coordinate by 1/2, and contains the full integer lattice. -/
theorem lattice_separated {N : ℕ} (C : Submodule Bit (Vec N)) (x y : Space N)
    (hx : x∈lattice C) (hy : y∈lattice C) (hne : x≠y) :
    ∃ i : Fin N,(1/2:ℝ)≤|x i-y i| := by
  have hsub : x-y∈lattice C := (lattice C).sub_mem hx hy
  have h2 := lattice_double_integer C (x-y) hsub
  obtain ⟨z,hz⟩ := (mem_integer_iff _).mp h2
  have hn : ∃ i,x i≠y i := by
    by_contra! h
    exact hne (funext h)
  obtain ⟨i,hi⟩ := hn
  have he := congrFun hz i
  rw [two_nsmul] at he
  change x i-y i+(x i-y i)=(z i:ℝ) at he
  have hzi : z i≠0 := by
    intro h
    rw [h,Int.cast_zero] at he
    exact hi (by linarith)
  have ha := integer_abs_nonzero (z i) hzi
  rw [← he,← two_mul,abs_mul,abs_of_nonneg (by norm_num : 0≤(2:ℝ))] at ha
  exact ⟨i,by linarith⟩

def unitPoint {N : ℕ} (x : Space N) : Prop :=
  x=0 ∨ ∃ i : Fin N,x=Pi.single i 1 ∨ x=Pi.single i (-1)

theorem unitPoint_integer {N : ℕ} {x : Space N} (h : unitPoint x) :
    x∈integerLattice N := by
  rcases h with rfl|⟨i,rfl|rfl⟩
  · exact (integerLattice N).zero_mem
  · apply (mem_integer_iff _).mpr
    refine ⟨Pi.single i 1,funext (fun j=>?_)⟩
    by_cases hj : j=i <;> simp [intVec,Pi.single_apply,hj]
  · apply (mem_integer_iff _).mpr
    refine ⟨Pi.single i (-1),funext (fun j=>?_)⟩
    by_cases hj : j=i <;> simp [intVec,Pi.single_apply,hj]

theorem unitPoint_small {N : ℕ} (p : ℝ) (hp : 0<p) {x : Space N} (h : unitPoint x) :
    normPow p x≤1 := by
  rcases h with rfl|⟨i,rfl|rfl⟩
  · simp [normPow,Real.zero_rpow hp.ne']
  · simp [normPow,Pi.single_apply,apply_ite,Real.zero_rpow hp.ne']
  · simp [normPow,Pi.single_apply,apply_ite,Real.zero_rpow hp.ne']

theorem integer_closed_ball {N : ℕ} (p : ℝ) (hp : 0<p) {x : Space N}
    (hx : x∈integerLattice N) :
    normPow p x≤1 ↔ unitPoint x := by
  constructor
  · intro h
    obtain ⟨z,rfl⟩ := (mem_integer_iff _).mp hx
    change (∑ i : Fin N, |(z i:ℝ)|^p)≤1 at h
    have hnon (i : Fin N) : 0≤|(z i:ℝ)|^p := Real.rpow_nonneg (abs_nonneg _) _
    have hsingle (i : Fin N) : |(z i:ℝ)|^p≤1 :=
      (Finset.single_le_sum (fun j _=>hnon j) (Finset.mem_univ i)).trans h
    have hcoord (i : Fin N) (hi : z i≠0) : z i=1 ∨ z i=-1 := by
      have h1 := integer_abs_nonzero (z i) hi
      have h2 : |(z i:ℝ)|≤1 := by
        by_contra! hh
        have hgt := Real.rpow_lt_rpow (by norm_num : 0≤(1:ℝ)) hh hp
        rw [Real.one_rpow] at hgt
        exact (not_lt_of_ge (hsingle i)) hgt
      have he : |(z i:ℝ)|=1 := le_antisymm h2 h1
      rcases abs_choice (z i:ℝ) with h'|h'
      · left
        exact_mod_cast h'.symm.trans he
      · right
        have h'' : (z i:ℝ)=-1 := by linarith
        exact_mod_cast h''
    have hunique (i j : Fin N) (hi:z i≠0) (hj:z j≠0) : i=j := by
      by_contra hij
      have h1 : 1≤|(z i:ℝ)|^p := by
        simpa using Real.rpow_le_rpow (by norm_num : 0≤(1:ℝ)) (integer_abs_nonzero (z i) hi) hp.le
      have h2 : 1≤|(z j:ℝ)|^p := by
        simpa using Real.rpow_le_rpow (by norm_num : 0≤(1:ℝ)) (integer_abs_nonzero (z j) hj) hp.le
      have hsum := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ ({i,j}:Finset (Fin N)))
        (f:=fun k=>|(z k:ℝ)|^p) (fun k _ _=>hnon k)
      rw [Finset.sum_pair hij] at hsum
      linarith
    by_cases hzero : ∀ i,z i=0
    · left
      funext i
      simp [intVec,hzero]
    · push Not at hzero
      obtain ⟨i,hi⟩ := hzero
      right
      refine ⟨i,?_⟩
      rcases hcoord i hi with hp1|hm1
      · left
        funext j
        by_cases hj : j=i
        · subst j
          simp [intVec,hp1]
        · have hzj : z j=0 := by by_contra! hh; exact hj (hunique j i hh hi)
          simp [intVec,hj,hzj]
      · right
        funext j
        by_cases hj : j=i
        · subst j
          simp [intVec,hm1]
        · have hzj : z j=0 := by by_contra! hh; exact hj (hunique j i hh hi)
          simp [intVec,hj,hzj]
  · exact unitPoint_small p hp

def admissible {N : ℕ} (p : ℝ) (G : AddSubgroup (Space N)) : Prop :=
  ∀ x : Space N,(x∈G ∧ normPow p x≤1) ↔ unitPoint x

theorem admissible_lattice_iff {N : ℕ} (p : ℝ) (hp : 0<p)
    (C : Submodule Bit (Vec N)) : admissible p (lattice C) ↔ nonintegerAdmissible p C := by
  constructor
  · intro h x hx hnx
    by_contra! hn
    exact hnx (unitPoint_integer ((h x).mp ⟨hx,hn⟩))
  · intro h x
    constructor
    · rintro ⟨hx,hsmall⟩
      have hint : x∈integerLattice N := by
        by_contra hnot
        exact (not_lt_of_ge hsmall) (h x hx hnot)
      exact (integer_closed_ball p hp hint).mp hsmall
    · intro hu
      exact ⟨integer_subset_lattice C (unitPoint_integer hu),unitPoint_small p hp hu⟩

theorem actual_admissible_code {N : ℕ} (p : ℝ) (hp : 0<p) (C : Submodule Bit (Vec N)) :
    admissible p (lattice C) ↔ ∀ c∈C,c≠0→D p≤hamming c :=
  (admissible_lattice_iff p hp C).trans (noninteger_admissible_code p hp C)

def integersIn {N : ℕ} (G : AddSubgroup (Space N)) : AddSubgroup G :=
  (integerLattice N).comap G.subtype

def index {N : ℕ} (G : AddSubgroup (Space N)) : ℕ := Nat.card (G ⧸ integersIn G)

theorem lattice_index {N : ℕ} (C : Submodule Bit (Vec N)) :
    index (lattice C)=2^Module.finrank Bit C :=
  quotient_card C

/-- Exact existence and size correspondence for all elementary-two
quotient lattices, stated as an arbitrary real-coordinate additive
subgroup containing the entire integer lattice. -/
theorem exponent_two_index_iff_code (N r : ℕ) (p : ℝ) (hp : 0<p) :
    (∃ G : AddSubgroup (Space N),integerLattice N≤G ∧
      (∀ x∈G,(2:ℕ) • x∈integerLattice N) ∧ admissible p G ∧ index G=2^r) ↔
      ∃ C : Submodule Bit (Vec N), Module.finrank Bit C=r ∧
        ∀ c∈C,c≠0→D p≤hamming c := by
  constructor
  · rintro ⟨G,hG,h2,ha,hi⟩
    let C := codeOf G hG
    have he : G=lattice C := exponent_two_classification G hG h2
    rw [he,lattice_index] at hi
    have hr := Nat.pow_right_injective (by decide : 2≤2) hi
    exact ⟨C,hr,(actual_admissible_code p hp C).mp (he ▸ ha)⟩
  · rintro ⟨C,hC,hm⟩
    refine ⟨lattice C,integer_subset_lattice C,lattice_double_integer C,
      (actual_admissible_code p hp C).mpr hm,?_⟩
    rw [lattice_index,hC]

/-- Exact Griesmer length criterion for the exponent-two quotient class,
at every real p>0 in the repeated-simplex parameter range. -/
theorem exact_exponent_two_griesmer (N r : ℕ) (p : ℝ) (hp : 0<p) (hr : 0<r)
    (hL : r-1≤GriesmerAttain.ceilDiv (D p) (2^(r-1))) :
    (∃ G : AddSubgroup (Space N),integerLattice N≤G ∧
      (∀ x∈G,(2:ℕ) • x∈integerLattice N) ∧ admissible p G ∧ index G=2^r) ↔
      GriesmerAttain.griesmer r (D p)≤N := by
  rw [exponent_two_index_iff_code N r p hp]
  exact GriesmerAttain.exact_griesmer_feasibility r N (D p) hr (by unfold D; omega) hL

end
end BinaryLattice

#print axioms BinaryLattice.halfBit_add
#print axioms BinaryLattice.halfBit_neg
#print axioms BinaryLattice.rep_half
#print axioms BinaryLattice.rep_zero
#print axioms BinaryLattice.rep_add
#print axioms BinaryLattice.rep_neg
#print axioms BinaryLattice.halfBit_representative_unique
#print axioms BinaryLattice.rep_unique
#print axioms BinaryLattice.integer_subset_lattice
#print axioms BinaryLattice.mem_integer_iff
#print axioms BinaryLattice.repr_spec
#print axioms BinaryLattice.repr_unique
#print axioms BinaryLattice.residue_surjective
#print axioms BinaryLattice.residue_ker
#print axioms BinaryLattice.quotient_card
#print axioms BinaryLattice.integer_half_abs
#print axioms BinaryLattice.rep_norm_lower
#print axioms BinaryLattice.half_norm_exact
#print axioms BinaryLattice.norm_bound_iff_weight
#print axioms BinaryLattice.rep_integer_iff_zero
#print axioms BinaryLattice.noninteger_admissible_iff
#print axioms BinaryLattice.strict_weight_floor
#print axioms BinaryLattice.noninteger_admissible_code
#print axioms BinaryLattice.double_rep_integer
#print axioms BinaryLattice.lattice_double_integer
#print axioms BinaryLattice.half_integer_rep
#print axioms BinaryLattice.intVec_mem
#print axioms BinaryLattice.rep_translate
#print axioms BinaryLattice.exponent_two_classification
#print axioms BinaryLattice.integer_abs_nonzero
#print axioms BinaryLattice.lattice_separated
#print axioms BinaryLattice.unitPoint_integer
#print axioms BinaryLattice.unitPoint_small
#print axioms BinaryLattice.integer_closed_ball
#print axioms BinaryLattice.admissible_lattice_iff
#print axioms BinaryLattice.actual_admissible_code
#print axioms BinaryLattice.lattice_index
#print axioms BinaryLattice.exponent_two_index_iff_code
#print axioms BinaryLattice.exact_exponent_two_griesmer
