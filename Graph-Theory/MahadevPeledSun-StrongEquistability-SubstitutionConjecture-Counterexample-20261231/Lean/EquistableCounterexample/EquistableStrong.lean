import EquistableBase
namespace Equistable
open Finset
open scoped BigOperators
section Dual
open LinearMap
noncomputable def incidence : (HEdge → ℝ) →ₗ[ℝ] (HVertex → ℝ) where
  toFun w v := ∑ e ∈ star v, w e
  map_add' x y := by funext v; simp [sum_add_distrib]
  map_smul' r x := by funext v; simp [Finset.mul_sum,smul_eq_mul]

noncomputable def edgeFunctional (T : Finset HEdge) : Module.Dual ℝ (HEdge → ℝ) where
  toFun w := ∑ e ∈ T, w e
  map_add' x y := by simp [sum_add_distrib]
  map_smul' r x := by simp [Finset.mul_sum,smul_eq_mul]

theorem incidence_apply (w : HEdge → ℝ) (v : HVertex) :
    incidence w v = ∑ e ∈ star v, w e := rfl
theorem edgeFunctional_apply (T : Finset HEdge) (w : HEdge → ℝ) :
    edgeFunctional T w = ∑ e ∈ T, w e := rfl

theorem numerator_lower : ∀ e : HEdge, 4 ≤ numerator e := by decide
theorem weight_lower (e : HEdge) : (1:ℝ)/100 ≤ weight e := by
  have h := numerator_lower e
  unfold weight
  have hh : (4:ℝ) ≤ numerator e := by exact_mod_cast h
  linarith

theorem constant_annihilates (T : Finset HEdge) (gamma : ℝ)
    (h : ∀ w : HEdge → ℝ, (∀ e, 0 < w e) → Normal Gadj w → edgeFunctional T w = gamma) :
    edgeFunctional T ∈ (LinearMap.ker incidence).dualAnnihilator := by
  rw [Submodule.mem_dualAnnihilator]
  intro z hz
  let A : ℝ := ∑ e, |z e|
  have hA : 0 ≤ A := sum_nonneg (fun e _ => abs_nonneg _)
  let eps : ℝ := 1/(1000*(1+A))
  have heps : 0 < eps := by unfold eps; positivity
  have hbound (e : HEdge) : |z e| ≤ A :=
    single_le_sum (fun e _ => abs_nonneg (z e)) (mem_univ e)
  have hepsA : eps*A < (1:ℝ)/1000 := by
    dsimp [eps]
    rw [div_mul_eq_mul_div, div_lt_div_iff₀ (by positivity : 0 < 1000*(1+A)) (by norm_num : (0:ℝ)<1000)]
    nlinarith
  have hpos : ∀ e, 0 < (weight + eps • z) e := by
    intro e
    have hb := mul_le_mul_of_nonneg_left (neg_abs_le (z e)) heps.le
    have hc := mul_le_mul_of_nonneg_left (hbound e) heps.le
    have hd := weight_lower e
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    linarith
  have hn : Normal Gadj (weight + eps • z) := by
    rw [normal_iff_stars]
    intro v
    have hh : incidence z = 0 := LinearMap.mem_ker.mp hz
    have hc := congrFun hh v
    simp only [incidence_apply,Pi.zero_apply] at hc
    simp [Pi.add_apply,Pi.smul_apply,smul_eq_mul,sum_add_distrib,← mul_sum,weight_star,hc]
  have h1 := h weight weight_pos explicit_positive_normal.2
  have h2 := h (weight + eps • z) hpos hn
  rw [map_add,map_smul,smul_eq_mul,h1] at h2
  have hzero : eps * edgeFunctional T z = 0 := by linarith
  exact (mul_eq_zero.mp hzero).resolve_left heps.ne'

theorem constant_potential (T : Finset HEdge) (gamma : ℝ)
    (h : ∀ w : HEdge → ℝ, (∀ e, 0 < w e) → Normal Gadj w → edgeFunctional T w = gamma) :
    ∃ p : HVertex → ℝ,
      (∀ e, p (ends e).1 + p (ends e).2 = if e ∈ T then 1 else 0) ∧
      ∑ v, p v = gamma := by
  have hh := constant_annihilates T gamma h
  rw [← LinearMap.range_dualMap_eq_dualAnnihilator_ker] at hh
  obtain ⟨f,hf⟩ := hh
  let p (v : HVertex) := f (Pi.single v 1)
  have hf' (x : HVertex → ℝ) : f x = ∑ v, p v * x v := by
    have hx : x = ∑ v, x v • (Pi.single v (1:ℝ) : HVertex → ℝ) := by
      funext v
      simp [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.single_apply]
    conv_lhs => rw [hx]
    simp [map_sum,map_smul,smul_eq_mul,p,mul_comm]
  have he (e : HEdge) : p (ends e).1 + p (ends e).2 = if e ∈ T then 1 else 0 := by
    have hh := congrArg (fun g : Module.Dual ℝ (HEdge → ℝ) => g (Pi.single e 1)) hf
    change f (incidence (Pi.single e 1)) = edgeFunctional T (Pi.single e 1) at hh
    rw [hf',edgeFunctional_apply] at hh
    have hinc (v : HVertex) : incidence (Pi.single e 1) v = if v ∈ endpointSet e then 1 else 0 := by
      simp [incidence_apply,Pi.single_apply,star]
    simp_rw [hinc,mul_ite,mul_one,mul_zero] at hh
    rw [← sum_filter] at hh
    have hfilter : univ.filter (fun v => v ∈ endpointSet e) = endpointSet e := by ext v; simp
    rw [hfilter] at hh
    simpa [endpointSet,endpoints_distinct,Pi.single_apply] using hh
  refine ⟨p,he, ?_⟩
  have hh := congrArg (fun g : Module.Dual ℝ (HEdge → ℝ) => g weight) hf
  change f (incidence weight) = edgeFunctional T weight at hh
  rw [hf',h weight weight_pos explicit_positive_normal.2] at hh
  simpa [incidence_apply,weight_star] using hh
end Dual

section PotentialCertificate

def bitZ (b : Bool) : ℤ := if b then 1 else 0

def zVertex (i : Fin 11) : HVertex := Fin.ofNat 20 (9+i.val)
def zEdge (i : Fin 11) : HEdge := Fin.ofNat 44 (17+i.val)
def zChord (i : Fin 11) : HEdge := Fin.ofNat 44 (28+i.val)

def zDouble (b : Fin 11 → Bool) (i : Fin 11) : ℤ :=
  bitZ (b i) - bitZ (b (i+1)) + bitZ (b (i+2)) - bitZ (b (i+3)) +
  bitZ (b (i+4)) - bitZ (b (i+5)) + bitZ (b (i+6)) - bitZ (b (i+7)) +
  bitZ (b (i+8)) - bitZ (b (i+9)) + bitZ (b (i+10))

theorem zEdge_ends (i : Fin 11) :
    ends (zEdge i) = (zVertex i,zVertex (i+1)) := by revert i; decide
theorem zChord_ends (i : Fin 11) :
    ends (zChord i) = (zVertex i,zVertex (i+3)) := by revert i; decide

theorem zDouble_rep (a : Fin 11 → ℝ) (b : Fin 11 → Bool)
    (h : ∀ i, a i + a (i+1) = (bitZ (b i) : ℝ)) :
    ∀ i, (zDouble b i : ℝ) = 2*a i := by
  intro i
  simp only [zDouble,Int.cast_add,Int.cast_sub]
  have h0 := h i
  have h1 := h (i+1)
  have h2 := h (i+2)
  have h3 := h (i+3)
  have h4 := h (i+4)
  have h5 := h (i+5)
  have h6 := h (i+6)
  have h7 := h (i+7)
  have h8 := h (i+8)
  have h9 := h (i+9)
  have h10 := h (i+10)
  rw [add_assoc, show (1:Fin 11)+1=2 by decide] at h1
  rw [add_assoc, show (2:Fin 11)+1=3 by decide] at h2
  rw [add_assoc, show (3:Fin 11)+1=4 by decide] at h3
  rw [add_assoc, show (4:Fin 11)+1=5 by decide] at h4
  rw [add_assoc, show (5:Fin 11)+1=6 by decide] at h5
  rw [add_assoc, show (6:Fin 11)+1=7 by decide] at h6
  rw [add_assoc, show (7:Fin 11)+1=8 by decide] at h7
  rw [add_assoc, show (8:Fin 11)+1=9 by decide] at h8
  rw [add_assoc, show (9:Fin 11)+1=10 by decide] at h9
  rw [add_assoc, show (10:Fin 11)+1=0 by decide, add_zero] at h10
  linarith

def isDoubleBit (z : ℤ) : Prop := z = 0 ∨ z = 2
instance (z : ℤ) : Decidable (isDoubleBit z) := by unfold isDoubleBit; infer_instance

def oneHotOrZero {n : ℕ} (a : Fin n → ℤ) : Prop :=
  (∀ i, a i = 0) ∨ ∃ j, ∀ i, a i = if i=j then 2 else 0
instance {n : ℕ} (a : Fin n → ℤ) : Decidable (oneHotOrZero a) := by
  unfold oneHotOrZero
  infer_instance


def bitsOf (B : Finset (Fin 11)) (i : Fin 11) : Bool := decide (i ∈ B)

theorem zEmpty : oneHotOrZero (zDouble (bitsOf ∅)) := by decide
theorem zSingle : ∀ j : Fin 11,
    (∀ i, isDoubleBit (zDouble (bitsOf {j}) i + zDouble (bitsOf {j}) (i+3))) →
    oneHotOrZero (zDouble (bitsOf {j})) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem zPair : ∀ j k : Fin 11,
    (∀ i, isDoubleBit (zDouble (bitsOf {j,k}) i + zDouble (bitsOf {j,k}) (i+3))) →
    oneHotOrZero (zDouble (bitsOf {j,k})) := by
  intro j
  fin_cases j <;> decide

theorem zDouble_certificate (b : Fin 11 → Bool)
    (hc : ∀ i, isDoubleBit (zDouble b i + zDouble b (i+3)))
    (h : ∑ i, bitZ (b i) ≤ 2) : oneHotOrZero (zDouble b) := by
  let B := univ.filter (fun i => b i = true)
  have hb : b = bitsOf B := by
    funext i
    cases h : b i <;> simp [bitsOf,B,h]
  have hcard : (B.card : ℤ) = ∑ i, bitZ (b i) := by
    calc
      (B.card : ℤ) = ∑ _i ∈ B, (1:ℤ) := by simp
      _ = ∑ i, bitZ (b i) := by simp only [B,sum_filter,bitZ]
  have hle : B.card ≤ 2 := by omega
  have hh : B.card = 0 ∨ B.card = 1 ∨ B.card = 2 := by omega
  rw [hb] at hc ⊢
  rcases hh with hh|hh|hh
  · rw [card_eq_zero.mp hh]; exact zEmpty
  · obtain ⟨j,hj⟩ := card_eq_one.mp hh
    rw [hj] at hc ⊢
    exact zSingle j hc
  · obtain ⟨j,k,_,hjk⟩ := card_eq_two.mp hh
    rw [hjk] at hc ⊢
    exact zPair j k hc

theorem z_potential_classify (p : HVertex → ℝ)
    (h : ∀ e, p (ends e).1 + p (ends e).2 = 0 ∨ p (ends e).1 + p (ends e).2 = 1)
    (hZ : ∑ i : Fin 11, p (zVertex i) ≤ 1) :
    (∀ i, p (zVertex i) = 0) ∨ ∃ j : Fin 11, ∀ i, p (zVertex i) = if i=j then 1 else 0 := by
  classical
  let a (i : Fin 11) := p (zVertex i)
  let b (i : Fin 11) := decide (a i + a (i+1) = 1)
  have hb (i : Fin 11) : a i + a (i+1) = (bitZ (b i) : ℝ) := by
    have hh := h (zEdge i)
    rw [zEdge_ends] at hh
    rcases hh with hh|hh
    · simp [a,b,bitZ,hh]
    · simp [a,b,bitZ,hh]
  have hrep := zDouble_rep a b hb
  have hc (i : Fin 11) : isDoubleBit (zDouble b i + zDouble b (i+3)) := by
    have hh := h (zChord i)
    rw [zChord_ends] at hh
    have he : ((zDouble b i + zDouble b (i+3):ℤ):ℝ) = 2*(a i + a (i+3)) := by
      push_cast
      rw [hrep,hrep]
      ring
    rcases hh with hh|hh
    · left
      exact_mod_cast (show ((zDouble b i + zDouble b (i+3):ℤ):ℝ) = 0 by rw [he]; simp [a,hh])
    · right
      exact_mod_cast (show ((zDouble b i + zDouble b (i+3):ℤ):ℝ) = 2 by rw [he]; simp [a,hh])
  have hs : ∑ i, (bitZ (b i) : ℝ) = 2*∑ i, a i := by
    simp_rw [← hb]
    rw [sum_add_distrib]
    rw [show (∑ i : Fin 11, a (i+1)) = ∑ i, a i from Equiv.sum_comp (Equiv.addRight 1) a]
    ring
  have hbits : (∑ i, bitZ (b i)) ≤ 2 := by
    have hh : (∑ i, (bitZ (b i) : ℝ)) ≤ 2 := by rw [hs]; linarith [hZ]
    exact_mod_cast hh
  rcases zDouble_certificate b hc hbits with hz|⟨j,hj⟩
  · left
    intro i
    have hh := hrep i
    rw [hz i] at hh
    norm_num at hh
    exact hh
  · right
    refine ⟨j, ?_⟩
    intro i
    have hh := hrep i
    rw [hj i] at hh
    split_ifs at hh ⊢ <;> norm_num at hh <;> linarith

theorem zVertex_inj : Function.Injective zVertex := by decide

def blockNumerator (left : Bool) (e : HEdge) : ℕ :=
  if left then (if e.val < 17 then if e.val = 0 then 200 else 100 else 0)
  else (if 17 ≤ e.val ∧ e.val < 39 then 100 else 0)
noncomputable def blockWeight (left : Bool) (e : HEdge) : ℝ :=
  (blockNumerator left e : ℝ)/400

theorem blockNumerator_sum : ∀ b : Bool, ∀ v : HVertex,
    ∑ e ∈ star v, blockNumerator b e = if (v.val < 9) = b then 400 else 0 := by decide

theorem blockWeight_sum (b : Bool) (v : HVertex) :
    ∑ e ∈ star v, blockWeight b e = if (v.val < 9) = b then 1 else 0 := by
  simp only [blockWeight, ← sum_div]
  have hh := blockNumerator_sum b v
  split_ifs at hh ⊢ <;> norm_num [← Nat.cast_sum,hh]

theorem blockWeight_nonneg (b : Bool) (e : HEdge) : 0 ≤ blockWeight b e := by
  unfold blockWeight
  positivity

def Hset : Finset HVertex := univ.filter (fun v => v.val < 9)
def Zset : Finset HVertex := univ.filter (fun v => 9 ≤ v.val)

theorem HZ_partition : Disjoint Hset Zset ∧ Hset ∪ Zset = univ := by decide
theorem Zset_eq : Zset = univ.map ⟨zVertex,zVertex_inj⟩ := by decide

theorem block_potential (p : HVertex → ℝ) (b : Bool) :
    (∑ v ∈ (if b then Hset else Zset), p v) =
      ∑ e, (p (ends e).1 + p (ends e).2) * blockWeight b e := by
  have hh := sum_star_potential p (blockWeight b)
  simp only [blockWeight_sum,mul_ite,mul_one,mul_zero] at hh
  rw [← sum_filter] at hh
  cases b
  · simpa [Zset,not_lt] using hh
  · simpa [Hset] using hh

theorem block_nonnegative (p : HVertex → ℝ)
    (h : ∀ e, p (ends e).1 + p (ends e).2 = 0 ∨ p (ends e).1 + p (ends e).2 = 1)
    (b : Bool) : 0 ≤ ∑ v ∈ (if b then Hset else Zset), p v := by
  rw [block_potential]
  apply sum_nonneg
  intro e he
  rcases h e with hh|hh <;> simp [hh,blockWeight_nonneg]

theorem block_zero_edges (p : HVertex → ℝ)
    (h : ∀ e, p (ends e).1 + p (ends e).2 = 0 ∨ p (ends e).1 + p (ends e).2 = 1)
    (b : Bool) (hz : ∑ v ∈ (if b then Hset else Zset), p v = 0)
    (e : HEdge) (he : 0 < blockWeight b e) : p (ends e).1 + p (ends e).2 = 0 := by
  rw [block_potential] at hz
  have hh : ∀ e, 0 ≤ (p (ends e).1 + p (ends e).2) * blockWeight b e := by
    intro e
    rcases h e with h|h <;> simp [h,blockWeight_nonneg]
  have hle := single_le_sum (fun e _ => hh e) (mem_univ e)
  rw [hz] at hle
  rcases h e with h|h
  · exact h
  · rw [h,one_mul] at hle
    linarith


theorem Hset_eq : Hset = {0,1,2,3,4,5,6,7,8} := by decide

theorem Hsum_explicit (p : HVertex → ℝ) :
    ∑ v ∈ Hset, p v = p 0+p 1+p 2+p 3+p 4+p 5+p 6+p 7+p 8 := by
  rw [Hset_eq]
  simp [Finset.sum_insert,add_assoc]

theorem H0_zero (p : HVertex → ℝ)
    (h : ∀ e, e.val < 17 → p (ends e).1 + p (ends e).2 = 0) :
    ∀ v ∈ Hset, p v = 0 := by
  have h0 := h 0 (by decide)
  change p 0 + p 1 = 0 at h0
  have h1 := h 13 (by decide)
  change p 0 + p 5 = 0 at h1
  have h2 := h 1 (by decide)
  change p 2 + p 5 = 0 at h2
  have h3 := h 3 (by decide)
  change p 2 + p 7 = 0 at h3
  have h4 := h 15 (by decide)
  change p 1 + p 7 = 0 at h4
  have h5 := h 2 (by decide)
  change p 2 + p 6 = 0 at h5
  have h6 := h 4 (by decide)
  change p 2 + p 8 = 0 at h6
  have h7 := h 5 (by decide)
  change p 3 + p 5 = 0 at h7
  have h8 := h 9 (by decide)
  change p 4 + p 5 = 0 at h8
  intro v hv
  rw [Hset_eq] at hv
  simp only [mem_insert,mem_singleton] at hv
  rcases hv with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> linarith

theorem H0_binary_if_Zzero (p : HVertex → ℝ)
    (h : ∀ e, p (ends e).1 + p (ends e).2 = 0 ∨ p (ends e).1 + p (ends e).2 = 1)
    (hz : ∀ i : Fin 11, p (zVertex i) = 0)
    (hs : ∑ v ∈ Hset, p v ≤ 1) :
    ∀ v ∈ Hset, p v = 0 ∨ p v = 1 := by
  rw [Hsum_explicit] at hs
  have hp0 := h 39
  change p 0+p (zVertex 0)=0 ∨ p 0+p (zVertex 0)=1 at hp0
  simp only [hz,add_zero] at hp0
  have hp1 := h 40
  change p 1+p (zVertex 1)=0 ∨ p 1+p (zVertex 1)=1 at hp1
  simp only [hz,add_zero] at hp1
  have hp2 := h 41
  change p 2+p (zVertex 2)=0 ∨ p 2+p (zVertex 2)=1 at hp2
  simp only [hz,add_zero] at hp2
  have hp3 := h 42
  change p 3+p (zVertex 3)=0 ∨ p 3+p (zVertex 3)=1 at hp3
  simp only [hz,add_zero] at hp3
  have hp4 := h 43
  change p 4+p (zVertex 4)=0 ∨ p 4+p (zVertex 4)=1 at hp4
  simp only [hz,add_zero] at hp4
  have he0 := h 0
  change p 0+p 1=0 ∨ p 0+p 1=1 at he0
  have he1 := h 1
  change p 2+p 5=0 ∨ p 2+p 5=1 at he1
  have he2 := h 2
  change p 2+p 6=0 ∨ p 2+p 6=1 at he2
  have he3 := h 3
  change p 2+p 7=0 ∨ p 2+p 7=1 at he3
  have he4 := h 4
  change p 2+p 8=0 ∨ p 2+p 8=1 at he4
  have he5 := h 5
  change p 3+p 5=0 ∨ p 3+p 5=1 at he5
  have he6 := h 6
  change p 3+p 6=0 ∨ p 3+p 6=1 at he6
  have he7 := h 7
  change p 3+p 7=0 ∨ p 3+p 7=1 at he7
  have he8 := h 8
  change p 3+p 8=0 ∨ p 3+p 8=1 at he8
  have he9 := h 9
  change p 4+p 5=0 ∨ p 4+p 5=1 at he9
  have he10 := h 10
  change p 4+p 6=0 ∨ p 4+p 6=1 at he10
  have he11 := h 11
  change p 4+p 7=0 ∨ p 4+p 7=1 at he11
  have he12 := h 12
  change p 4+p 8=0 ∨ p 4+p 8=1 at he12
  have he13 := h 13
  change p 0+p 5=0 ∨ p 0+p 5=1 at he13
  have he14 := h 14
  change p 0+p 6=0 ∨ p 0+p 6=1 at he14
  have he15 := h 15
  change p 1+p 7=0 ∨ p 1+p 7=1 at he15
  have he16 := h 16
  change p 1+p 8=0 ∨ p 1+p 8=1 at he16
  have hmin5 : -1 ≤ p 5 := by rcases hp2 with h2|h2 <;> rcases he1 with hh|hh <;> linarith
  have hmin6 : -1 ≤ p 6 := by rcases hp2 with h2|h2 <;> rcases he2 with hh|hh <;> linarith
  have hmin7 : -1 ≤ p 7 := by rcases hp2 with h2|h2 <;> rcases he3 with hh|hh <;> linarith
  have hmin8 : -1 ≤ p 8 := by rcases hp2 with h2|h2 <;> rcases he4 with hh|hh <;> linarith
  have hnon5 : 0 ≤ p 5 := by
    by_contra! hh
    have hP : p 0 = 1 := by rcases hp0 with hP|hP <;> rcases he13 with he|he <;> linarith
    have hQ : p 1 = 0 := by rcases hp1 with hQ|hQ <;> rcases he0 with he|he <;> linarith
    have h2' : p 2 = 1 := by rcases hp2 with hu|hu <;> rcases he1 with he|he <;> linarith
    have h3' : p 3 = 1 := by rcases hp3 with hu|hu <;> rcases he5 with he|he <;> linarith
    have h4' : p 4 = 1 := by rcases hp4 with hu|hu <;> rcases he9 with he|he <;> linarith
    have h7' : 0 ≤ p 7 := by rcases he15 with he|he <;> linarith
    have h8' : 0 ≤ p 8 := by rcases he16 with he|he <;> linarith
    linarith
  have hnon6 : 0 ≤ p 6 := by
    by_contra! hh
    have hP : p 0 = 1 := by rcases hp0 with hP|hP <;> rcases he14 with he|he <;> linarith
    have hQ : p 1 = 0 := by rcases hp1 with hQ|hQ <;> rcases he0 with he|he <;> linarith
    have h2' : p 2 = 1 := by rcases hp2 with hu|hu <;> rcases he2 with he|he <;> linarith
    have h3' : p 3 = 1 := by rcases hp3 with hu|hu <;> rcases he6 with he|he <;> linarith
    have h4' : p 4 = 1 := by rcases hp4 with hu|hu <;> rcases he10 with he|he <;> linarith
    have h7' : 0 ≤ p 7 := by rcases he15 with he|he <;> linarith
    have h8' : 0 ≤ p 8 := by rcases he16 with he|he <;> linarith
    linarith
  have hnon7 : 0 ≤ p 7 := by
    by_contra! hh
    have hP : p 1 = 1 := by rcases hp1 with hP|hP <;> rcases he15 with he|he <;> linarith
    have hQ : p 0 = 0 := by rcases hp0 with hQ|hQ <;> rcases he0 with he|he <;> linarith
    have h2' : p 2 = 1 := by rcases hp2 with hu|hu <;> rcases he3 with he|he <;> linarith
    have h3' : p 3 = 1 := by rcases hp3 with hu|hu <;> rcases he7 with he|he <;> linarith
    have h4' : p 4 = 1 := by rcases hp4 with hu|hu <;> rcases he11 with he|he <;> linarith
    have h5' : 0 ≤ p 5 := by rcases he13 with he|he <;> linarith
    have h6' : 0 ≤ p 6 := by rcases he14 with he|he <;> linarith
    linarith
  have hnon8 : 0 ≤ p 8 := by
    by_contra! hh
    have hP : p 1 = 1 := by rcases hp1 with hP|hP <;> rcases he16 with he|he <;> linarith
    have hQ : p 0 = 0 := by rcases hp0 with hQ|hQ <;> rcases he0 with he|he <;> linarith
    have h2' : p 2 = 1 := by rcases hp2 with hu|hu <;> rcases he4 with he|he <;> linarith
    have h3' : p 3 = 1 := by rcases hp3 with hu|hu <;> rcases he8 with he|he <;> linarith
    have h4' : p 4 = 1 := by rcases hp4 with hu|hu <;> rcases he12 with he|he <;> linarith
    have h5' : 0 ≤ p 5 := by rcases he13 with he|he <;> linarith
    have h6' : 0 ≤ p 6 := by rcases he14 with he|he <;> linarith
    linarith
  have hp5 : p 5 = 0 ∨ p 5 = 1 := by
    rcases hp2 with hh|hh <;> rcases he1 with he|he <;> (first | left; linarith | right; linarith)
  have hp6 : p 6 = 0 ∨ p 6 = 1 := by
    rcases hp2 with hh|hh <;> rcases he2 with he|he <;> (first | left; linarith | right; linarith)
  have hp7 : p 7 = 0 ∨ p 7 = 1 := by
    rcases hp2 with hh|hh <;> rcases he3 with he|he <;> (first | left; linarith | right; linarith)
  have hp8 : p 8 = 0 ∨ p 8 = 1 := by
    rcases hp2 with hh|hh <;> rcases he4 with he|he <;> (first | left; linarith | right; linarith)
  intro v hv
  rw [Hset_eq] at hv
  simp only [mem_insert,mem_singleton] at hv
  rcases hv with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> assumption

theorem zVertex_mem (i : Fin 11) : zVertex i ∈ Zset := by revert i; decide

theorem all_potential_classify (p : HVertex → ℝ) (T : Finset HEdge)
    (h : ∀ e, p (ends e).1 + p (ends e).2 = if e ∈ T then 1 else 0)
    (hs : ∑ v, p v ≤ 1) (hn : T.Nonempty) :
    ∃ v, T = star v := by
  classical
  have hb (e : HEdge) : p (ends e).1 + p (ends e).2 = 0 ∨ p (ends e).1 + p (ends e).2 = 1 := by
    rw [h e]
    split_ifs <;> simp
  have hsum : (∑ v ∈ Hset, p v) + (∑ v ∈ Zset,p v) = ∑ v,p v := by
    rw [← sum_union HZ_partition.1,HZ_partition.2]
  have h0 := block_nonnegative p hb true
  have hZ := block_nonnegative p hb false
  simp only [if_true,Bool.false_eq_true,if_false] at h0 hZ
  have hHle : ∑ v ∈ Hset, p v ≤ 1 := by linarith
  have hZle : ∑ v ∈ Zset, p v ≤ 1 := by linarith
  have hZeq : (∑ v ∈ Zset, p v) = ∑ i : Fin 11, p (zVertex i) := by
    rw [Zset_eq,sum_map]
    rfl
  rw [hZeq] at hZle
  rcases z_potential_classify p hb hZle with hz|⟨j,hj⟩
  · have hH := H0_binary_if_Zzero p hb hz hHle
    have hp : ∀ v : HVertex, p v = 0 ∨ p v = 1 := by
      intro v
      by_cases hv : v ∈ Hset
      · exact hH v hv
      · have hvZ : v ∈ Zset := by
          have hvU : v ∈ Hset ∪ Zset := by simp [HZ_partition.2]
          exact (mem_union.mp hvU).resolve_left hv
        rw [Zset_eq] at hvZ
        obtain ⟨i,hi,rfl⟩ := mem_map.mp hvZ
        exact Or.inl (hz i)
    obtain ⟨e,he⟩ := hn
    have he' := h e
    simp [he] at he'
    have hex : ∃ v, p v = 1 := by
      rcases hp (ends e).1 with h1|h1
      · refine ⟨(ends e).2, ?_⟩
        linarith
      · exact ⟨(ends e).1,h1⟩
    obtain ⟨v,hv⟩ := hex
    have hv0 (i : HVertex) (hi : i ≠ v) : p i = 0 := by
      rcases hp i with hpi|hpi
      · exact hpi
      · exfalso
        have hh : (∑ u ∈ ({v,i} : Finset HVertex), p u) ≤ ∑ u, p u :=
          sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun u _ _ => by rcases hp u with hu|hu <;> linarith)
        simp [hi.symm,hv,hpi] at hh
        linarith
    refine ⟨v, ?_⟩
    ext e
    have he := h e
    simp only [star,mem_filter,mem_univ,true_and,endpointSet,mem_insert,mem_singleton]
    by_cases h1 : (ends e).1 = v
    · have h2 : (ends e).2 ≠ v := by simpa [h1] using (endpoints_distinct e).symm
      rw [h1,hv,hv0 _ h2] at he
      simp [h1]
      split_ifs at he <;> simp_all
    · by_cases h2 : (ends e).2 = v
      · rw [h2,hv,hv0 _ h1] at he
        simp [h2]
        split_ifs at he <;> simp_all
      · rw [hv0 _ h1,hv0 _ h2] at he
        simp [Ne.symm h1,Ne.symm h2]
        split_ifs at he <;> simp_all
  · have hz1 : ∑ v ∈ Zset, p v = 1 := by
      rw [hZeq]
      simp [hj]
    have hh0 : ∑ v ∈ Hset, p v = 0 := by linarith
    have hH0 : ∀ v ∈ Hset, p v = 0 := by
      apply H0_zero
      intro e he
      have he' : 0 < blockWeight true e := by
        unfold blockWeight blockNumerator
        simp [he]
        split_ifs <;> positivity
      exact block_zero_edges p hb true hh0 e he'
    have hp (v : HVertex) : p v = if v = zVertex j then 1 else 0 := by
      by_cases hv : v ∈ Hset
      · have hne : v ≠ zVertex j := by
          intro he
          have hz := zVertex_mem j
          exact disjoint_left.mp HZ_partition.1 (he ▸ hv) hz
        simp [hH0 v hv,hne]
      · have hvZ : v ∈ Zset := by
          have hvU : v ∈ Hset ∪ Zset := by simp [HZ_partition.2]
          exact (mem_union.mp hvU).resolve_left hv
        rw [Zset_eq] at hvZ
        obtain ⟨i,hi,rfl⟩ := mem_map.mp hvZ
        simpa [zVertex_inj.eq_iff] using hj i
    refine ⟨zVertex j, ?_⟩
    ext e
    have he := h e
    rw [hp,hp] at he
    simp only [star,mem_filter,mem_univ,true_and,endpointSet,mem_insert,mem_singleton]
    by_cases h1 : (ends e).1 = zVertex j <;> by_cases h2 : (ends e).2 = zVertex j
    · exact False.elim (endpoints_distinct e (h1.trans h2.symm))
    · simp [h1,h2,Ne.symm h2] at he ⊢
      exact he
    · simp [h1,h2,Ne.symm h1] at he ⊢
      exact he
    · simp [h1,h2,Ne.symm h1,Ne.symm h2] at he ⊢
      exact he

theorem original_strong_equistable : StrongEquistable Gadj := by
  intro T hn hT gamma hg
  by_contra! h
  have hc : ∀ w : HEdge → ℝ, (∀ e, 0 < w e) → Normal Gadj w → edgeFunctional T w = gamma := by
    intro w hp hw
    exact h w hp hw
  obtain ⟨p,hp,hs⟩ := constant_potential T gamma hc
  obtain ⟨v,hv⟩ := all_potential_classify p T hp (hs ▸ hg) hn
  exact hT ((maxStable_iff T).mpr ⟨v,hv⟩)

theorem actual_counterexample : StrongEquistable Gadj ∧ ¬ EquistableGraph G2adj :=
  ⟨original_strong_equistable,substituted_not_equistable⟩

end PotentialCertificate
end Equistable

#print axioms Equistable.incidence_apply
#print axioms Equistable.edgeFunctional_apply
#print axioms Equistable.numerator_lower
#print axioms Equistable.weight_lower
#print axioms Equistable.constant_annihilates
#print axioms Equistable.constant_potential
#print axioms Equistable.zEdge_ends
#print axioms Equistable.zChord_ends
#print axioms Equistable.zDouble_rep
#print axioms Equistable.zEmpty
#print axioms Equistable.zSingle
#print axioms Equistable.zPair
#print axioms Equistable.zDouble_certificate
#print axioms Equistable.z_potential_classify
#print axioms Equistable.zVertex_inj
#print axioms Equistable.blockNumerator_sum
#print axioms Equistable.blockWeight_sum
#print axioms Equistable.blockWeight_nonneg
#print axioms Equistable.HZ_partition
#print axioms Equistable.Zset_eq
#print axioms Equistable.block_potential
#print axioms Equistable.block_nonnegative
#print axioms Equistable.block_zero_edges
#print axioms Equistable.Hset_eq
#print axioms Equistable.Hsum_explicit
#print axioms Equistable.H0_zero
#print axioms Equistable.H0_binary_if_Zzero
#print axioms Equistable.zVertex_mem
#print axioms Equistable.all_potential_classify
#print axioms Equistable.original_strong_equistable
#print axioms Equistable.actual_counterexample
