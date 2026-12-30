import HongZhao
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Data.Complex.Basic

namespace HongZhaoZero

open HongZhao
open scoped BigOperators

def DivCode (k d N : ℕ) : Prop :=
  ∃ B : Fin N→Vec d,GenGood B k 0 ∧ Function.Injective (generatorMap B)

def MassDiv {d : ℕ} (k : ℕ) (m : Vec d→ℕ) : Prop :=
  Good m k 0 ∧ ∀ x : Vec d,x≠0→0<weight m x

theorem hamming_eq_zero_iff {N : ℕ} (x : Vec N) : hamming x=0 ↔ x=0 := by
  constructor
  · intro h
    have hh : support x=∅ := Finset.card_eq_zero.mp h
    rw [←incidence_support x,hh]
    funext i
    simp [incidence]
  · rintro rfl
    exact hamming_zero _

theorem gen_injective_iff {d N : ℕ} (B : Fin N→Vec d) :
    Function.Injective (generatorMap B) ↔ ∀ x : Vec d,x≠0→0<hamming (codeword B x) := by
  constructor
  · intro hi x hx
    by_contra! hz
    have h0 := (hamming_eq_zero_iff _).mp (Nat.eq_zero_of_le_zero hz)
    exact hx (hi (h0.trans (map_zero (generatorMap B)).symm))
  · intro h
    apply LinearMap.ker_eq_bot.mp
    apply le_antisymm _ bot_le
    intro x hx
    rw [Submodule.mem_bot]
    by_contra hn
    exact (Nat.ne_of_gt (h x hn)) ((hamming_eq_zero_iff _).mpr (LinearMap.mem_ker.mp hx))

theorem divCode_iff_mass (k d N : ℕ) :
    DivCode k d N ↔ ∃ m : Vec d→ℕ,MassDiv k m ∧ (∑ v,m v)=N := by
  constructor
  · rintro ⟨B,hg,hi⟩
    refine ⟨columnMult B,⟨(GenGood_iff _ _ _).mp hg,?_⟩,columnMult_total B⟩
    intro x hx
    rw [←codeword_weight]
    exact (gen_injective_iff B).mp hi x hx
  · rintro ⟨m,⟨hg,hi⟩,hlen⟩
    refine ⟨expand m hlen,?_,?_⟩
    · rw [GenGood_iff,expand_columnMult]
      exact hg
    · apply (gen_injective_iff _).mpr
      intro x hx
      rw [codeword_weight,expand_columnMult]
      exact hi x hx

def padMass {d : ℕ} (m : Vec d→ℕ) (p : ℕ) (v : Vec d) : ℕ :=
  m v+(if v=0 then p else 0)

theorem padMass_weight {d : ℕ} (m : Vec d→ℕ) (p : ℕ) (x : Vec d) :
    weight (padMass m p) x=weight m x := by
  classical
  unfold weight
  apply Finset.sum_congr rfl
  intro v hv
  by_cases h : v=0
  · subst v
    simp [dot_zero_right]
  · simp [padMass,h]

theorem padMass_length {d : ℕ} (m : Vec d→ℕ) (p : ℕ) :
    ∑ v,padMass m p v=(∑ v,m v)+p := by
  classical
  unfold padMass
  rw [Finset.sum_add_distrib]
  simp

theorem divCode_pad {k d N M : ℕ} (h : DivCode k d N) (hNM : N≤M) : DivCode k d M := by
  obtain ⟨m,⟨hg,hi⟩,hlen⟩ := (divCode_iff_mass k d N).mp h
  refine (divCode_iff_mass k d M).mpr ⟨padMass m (M-N),⟨?_,?_⟩,?_⟩
  · intro x hx
    rw [padMass_weight]
    exact hg x hx
  · intro x hx
    rw [padMass_weight]
    exact hi x hx
  · rw [padMass_length,hlen]
    omega

theorem divCode_exists (k d : ℕ) (hk : 0<k) : ∃ N,DivCode k d N := by
  classical
  by_cases hd : d=0
  · subst d
    refine ⟨0,?_,?_,?_⟩
    · exact fun i=>Fin.elim0 i
    · intro x hx
      exact (hx (Subsingleton.elim x 0)).elim
    · intro x y _
      exact Subsingleton.elim _ _
  · have hd0 := Nat.pos_of_ne_zero hd
    refine ⟨k*(2^d-1),(divCode_iff_mass k d _).mpr ⟨simplex k 0,⟨?_,?_⟩,?_⟩⟩
    · apply simplex_good hd0
      exact Nat.modEq_zero_iff_dvd.mpr (dvd_mul_left _ _)
    · intro x hx
      rw [simplex_weight hd0 k 0 x hx]
      positivity
    · simpa using simplex_length d k 0

noncomputable def minLength (k d : ℕ) : ℕ := by
  classical
  exact if h : ∃ N,DivCode k d N then Nat.find h else 0

theorem minLength_spec (k d : ℕ) (hk : 0<k) : DivCode k d (minLength k d) := by
  classical
  unfold minLength
  rw [dif_pos (divCode_exists k d hk)]
  exact Nat.find_spec _

theorem minLength_le {k d N : ℕ} (h : DivCode k d N) : minLength k d≤N := by
  classical
  unfold minLength
  rw [dif_pos ⟨N,h⟩]
  exact Nat.find_min' _ h

theorem divCode_iff_minLength (k d N : ℕ) (hk : 0<k) :
    DivCode k d N ↔ minLength k d≤N :=
  ⟨minLength_le,divCode_pad (minLength_spec k d hk)⟩

theorem minLength_zero_dim (k : ℕ) : minLength k 0=0 := by
  have h : DivCode k 0 0 := by
    refine ⟨fun i=>Fin.elim0 i,?_,?_⟩
    · intro x hx
      exact (hx (Subsingleton.elim x 0)).elim
    · intro x y _
      exact Subsingleton.elim _ _
  exact Nat.eq_zero_of_le_zero (minLength_le h)

def scaleMass {d : ℕ} (u : ℕ) (m : Vec d→ℕ) : Vec d→ℕ := fun v=>u*m v

theorem scaleMass_weight {d : ℕ} (u : ℕ) (m : Vec d→ℕ) (x : Vec d) :
    weight (scaleMass u m) x=u*weight m x := by
  unfold weight scaleMass
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro v hv
  by_cases h : dot x v=0 <;> simp [h]

theorem scaleMass_length {d : ℕ} (u : ℕ) (m : Vec d→ℕ) :
    ∑ v,scaleMass u m v=u*(∑ v,m v) := by simp [scaleMass,Finset.mul_sum]

theorem scaleMass_div {d k u : ℕ} (hu : 0<u) (m : Vec d→ℕ) (h : MassDiv k m) :
    MassDiv (u*k) (scaleMass u m) := by
  refine ⟨?_,?_⟩
  · intro x hx
    rw [scaleMass_weight]
    simpa using (h.1 x hx).mul_left' u
  · intro x hx
    rw [scaleMass_weight]
    exact Nat.mul_pos hu (h.2 x hx)

def reduceMass {d : ℕ} (u : ℕ) (m : Vec d→ℕ) (v : Vec d) : ℕ :=
  if v=0 then 0 else m v/u

theorem odd_divides_multiplicity {d k u : ℕ} (hd : 0<d) (hc : Nat.Coprime 2 u)
    (m : Vec d→ℕ) (h : Good m (u*k) 0) (v : Vec d) (hv : v≠0) :
    u∣m v := by
  have hm := Nat.modEq_zero_iff_dvd.mp (multiplicity_congruence hd m (u*k) 0 h v hv)
  have hh : u∣2^(d-1)*m v := dvd_trans (dvd_mul_right _ _) hm
  exact ((hc.pow_left (d-1)).symm.dvd_mul_left).mp hh

theorem reduceMass_weight {d : ℕ} (u : ℕ) (m : Vec d→ℕ)
    (h : ∀ v : Vec d,v≠0→u∣m v) (x : Vec d) :
    u*weight (reduceMass u m) x=weight m x := by
  unfold weight reduceMass
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro v hv
  by_cases h0 : v=0
  · subst v
    simp [dot_zero_right]
  · by_cases hx : dot x v=0
    · simp [hx]
    · simp [hx,h0,Nat.mul_div_cancel' (h v h0)]

theorem reduceMass_length {d : ℕ} (u : ℕ) (m : Vec d→ℕ)
    (h : ∀ v : Vec d,v≠0→u∣m v) :
    u*(∑ v,reduceMass u m v)≤∑ v,m v := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro v hv
  by_cases h0 : v=0
  · simp [reduceMass,h0]
  · simp [reduceMass,h0,Nat.mul_div_cancel' (h v h0)]

theorem reduceMass_div {d k u : ℕ} (hd : 0<d) (hu : 0<u) (hc : Nat.Coprime 2 u)
    (m : Vec d→ℕ) (h : MassDiv (u*k) m) :
    MassDiv k (reduceMass u m) := by
  have hdiv := fun v hv=>odd_divides_multiplicity hd hc m h.1 v hv
  refine ⟨?_,?_⟩
  · intro x hx
    apply Nat.modEq_zero_iff_dvd.mpr
    apply (Nat.mul_dvd_mul_iff_left hu).mp
    rw [reduceMass_weight u m hdiv]
    exact Nat.modEq_zero_iff_dvd.mp (h.1 x hx)
  · intro x hx
    have hp := h.2 x hx
    rw [←reduceMass_weight u m hdiv x] at hp
    by_contra! hn
    have he : weight (reduceMass u m) x=0 := by omega
    rw [he,mul_zero] at hp
    omega

theorem ward_minLength (k d u : ℕ) (hk : 0<k) (hu : 0<u) (hc : Nat.Coprime 2 u) :
    minLength (u*k) d=u*minLength k d := by
  by_cases hd : d=0
  · subst d
    simp [minLength_zero_dim]
  · have hd0 := Nat.pos_of_ne_zero hd
    apply le_antisymm
    · obtain ⟨m,hm,hlen⟩ := (divCode_iff_mass k d _).mp (minLength_spec k d hk)
      apply minLength_le
      refine (divCode_iff_mass (u*k) d _).mpr ⟨scaleMass u m,scaleMass_div hu m hm,?_⟩
      rw [scaleMass_length,hlen]
    · obtain ⟨m,hm,hlen⟩ := (divCode_iff_mass (u*k) d _).mp (minLength_spec (u*k) d (Nat.mul_pos hu hk))
      have hmass := reduceMass_div hd0 hu hc m hm
      have hmin : minLength k d≤∑ v,reduceMass u m v :=
        minLength_le ((divCode_iff_mass k d _).mpr ⟨_,hmass,rfl⟩)
      have hlen' := reduceMass_length u m (fun v hv=>odd_divides_multiplicity hd0 hc m hm.1 v hv)
      exact (Nat.mul_le_mul_left u hmin).trans (hlen ▸ hlen')

theorem divCode_dimension {k d N : ℕ} (h : DivCode k d N) : d≤N := by
  obtain ⟨B,hB,hi⟩ := h
  have hh := LinearMap.finrank_le_finrank_of_injective hi
  rwa [vec_finrank,vec_finrank] at hh

theorem minLength_ge_dim (k d : ℕ) (hk : 0<k) : d≤minLength k d :=
  divCode_dimension (minLength_spec k d hk)

theorem minLength_one (d : ℕ) : minLength 1 d=d := by
  apply le_antisymm
  · apply minLength_le
    let f : Vec d→ₗ[Bit] Vec d := LinearMap.id
    refine ⟨columnsOfMap f,?_,?_⟩
    · intro x hx
      exact Nat.modEq_zero_iff_dvd.mpr (one_dvd _)
    · rw [generator_columns]
      exact fun x y h=>h
  · exact minLength_ge_dim 1 d (by decide)

def sumBit {N : ℕ} (x : Vec N) : Bit := ∑ i,x i

theorem sumBit_hamming {N : ℕ} (x : Vec N) : sumBit x=(hamming x:Bit) := by
  unfold sumBit hamming
  rw [Finset.card_filter,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro i hi
  by_cases h : x i=0
  · simp [h]
  · simp [bit_ne_zero h]

theorem even_div_iff_sumBit {N : ℕ} (x : Vec N) :
    hamming x ≡ 0 [MOD 2] ↔ sumBit x=0 := by
  rw [sumBit_hamming]
  exact (ZMod.natCast_eq_natCast_iff (hamming x) 0 2).symm

def evenAppend (d : ℕ) : Vec d→ₗ[Bit] Vec (d+1) where
  toFun x := Fin.lastCases (sumBit x) x
  map_add' x y := by
    funext i
    refine Fin.lastCases ?_ (fun j=>?_) i
    · simp [sumBit,Finset.sum_add_distrib]
    · simp
  map_smul' a x := by
    funext i
    refine Fin.lastCases ?_ (fun j=>?_) i
    · simp [sumBit,Finset.mul_sum]
    · simp

theorem evenAppend_injective (d : ℕ) : Function.Injective (evenAppend d) := by
  intro x y h
  funext j
  have hh := congrFun h j.castSucc
  simpa [evenAppend] using hh

theorem evenAppend_even (d : ℕ) (x : Vec d) : hamming (evenAppend d x) ≡ 0 [MOD 2] := by
  apply (even_div_iff_sumBit _).mpr
  unfold sumBit
  rw [Fin.sum_univ_castSucc]
  simp [evenAppend,sumBit]
  exact (show ∀ a : Bit,a+a=0 by decide) _

def dropLast (d : ℕ) : Vec (d+1)→ₗ[Bit] Vec d where
  toFun x j := x j.castSucc
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem dropLast_even_injective (d : ℕ) (x y : Vec (d+1))
    (hx : sumBit x=0) (hy : sumBit y=0) (h : dropLast d x=dropLast d y) : x=y := by
  have he : (∑ j : Fin d,x j.castSucc)=∑ j : Fin d,y j.castSucc := by
    apply Finset.sum_congr rfl
    intro j hj
    exact congrFun h j
  unfold sumBit at hx hy
  rw [Fin.sum_univ_castSucc,he] at hx
  rw [Fin.sum_univ_castSucc] at hy
  funext i
  refine Fin.lastCases ?_ (fun j=>congrFun h j) i
  exact add_left_cancel (hx.trans hy.symm)

theorem even_code_length_lower {d N : ℕ} (hd : 0<d) (h : DivCode 2 d N) : d+1≤N := by
  have hN := divCode_dimension h
  obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show N≠0 by omega)
  obtain ⟨B,hB,hi⟩ := h
  let f := generatorMap B
  have hf : ∀ x : Vec d,sumBit (f x)=0 := by
    intro x
    by_cases hx : x=0
    · subst x
      simp [f,sumBit]
    · exact (even_div_iff_sumBit _).mp (hB x hx)
  have hinj : Function.Injective ((dropLast n).comp f) := by
    intro x y he
    exact hi (dropLast_even_injective n _ _ (hf x) (hf y) he)
  have hh := LinearMap.finrank_le_finrank_of_injective hinj
  rw [vec_finrank,vec_finrank] at hh
  omega

theorem minLength_two (d : ℕ) (hd : 0<d) : minLength 2 d=d+1 := by
  apply le_antisymm
  · apply minLength_le
    refine ⟨columnsOfMap (evenAppend d),?_,?_⟩
    · intro x hx
      change hamming (generatorMap (columnsOfMap (evenAppend d)) x) ≡ 0 [MOD 2]
      rw [generator_columns]
      exact evenAppend_even d x
    · rw [generator_columns]
      exact evenAppend_injective d
  · exact even_code_length_lower hd (minLength_spec 2 d (by decide))

section DoublyEven

def overlap {N : ℕ} (x y : Vec N) : ℕ :=
  (Finset.univ.filter (fun i=>x i≠0 ∧ y i≠0)).card

theorem hamming_add_overlap {N : ℕ} (x y : Vec N) :
    hamming (x+y)+2*overlap x y=hamming x+hamming y := by
  unfold hamming overlap
  simp only [Finset.card_filter,Finset.mul_sum,←Finset.sum_add_distrib,Pi.add_apply]
  apply Finset.sum_congr rfl
  intro i hi
  exact (show ∀ a b : Bit,(if a+b≠0 then 1 else 0)+2*(if a≠0∧b≠0 then 1 else 0)=
    (if a≠0 then 1 else 0)+(if b≠0 then 1 else 0) by decide) (x i) (y i)

theorem dot_overlap {N : ℕ} (x y : Vec N) : dot x y=(overlap x y:Bit) := by
  unfold dot overlap
  rw [Finset.card_filter,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro i hi
  exact (show ∀ a b : Bit,a*b=((if a≠0∧b≠0 then 1 else 0:ℕ):Bit) by decide) (x i) (y i)

theorem doubly_even_orthogonal {N : ℕ} (x y : Vec N) (hx : 4∣hamming x) (hy : 4∣hamming y)
    (hxy : 4∣hamming (x+y)) : dot x y=0 := by
  obtain ⟨a,ha⟩ := hx
  obtain ⟨b,hb⟩ := hy
  obtain ⟨c,hc⟩ := hxy
  have hh := hamming_add_overlap x y
  rw [ha,hb,hc] at hh
  have hd : 2∣overlap x y := by
    refine ⟨(overlap x y)/2,?_⟩
    omega
  rw [dot_overlap,ZMod.natCast_eq_zero_iff]
  exact hd

theorem generatorMap_matrix {d N : ℕ} (B : Fin N→Vec d) :
    generatorMap B=Matrix.mulVecLin (B : Matrix (Fin N) (Fin d) Bit) := by
  apply LinearMap.ext
  intro x
  funext i
  exact dot_comm x (B i)

theorem parityMap_matrix {d N : ℕ} (B : Fin N→Vec d) :
    parityMap B=Matrix.mulVecLin (Matrix.transpose (B : Matrix (Fin N) (Fin d) Bit)) := by
  apply LinearMap.ext
  intro x
  funext i
  exact dot_comm x (fun j=>B j i)

theorem parity_rank {d N : ℕ} (B : Fin N→Vec d) (hi : Function.Injective (generatorMap B)) :
    Module.finrank Bit (parityMap B).range=d := by
  rw [parityMap_matrix]
  change Matrix.rank (Matrix.transpose (B : Matrix (Fin N) (Fin d) Bit))=d
  rw [Matrix.rank_transpose]
  change Module.finrank Bit (Matrix.mulVecLin (B : Matrix (Fin N) (Fin d) Bit)).range=d
  rw [←generatorMap_matrix,LinearMap.finrank_range_of_inj hi,vec_finrank]

theorem dot_single_left {d : ℕ} (v : Vec d) (i : Fin d) :
    dot (Pi.single i 1) v=v i := by
  classical
  unfold dot
  rw [Finset.sum_eq_single i]
  · simp
  · intro j hj hj'
    simp [Pi.single_eq_of_ne hj']
  · simp

theorem generator_hamming_div {d N k : ℕ} (B : Fin N→Vec d) (h : GenGood B k 0) (x : Vec d) :
    k∣hamming (generatorMap B x) := by
  by_cases hx : x=0
  · subst x; simp [hamming_zero]
  · exact Nat.modEq_zero_iff_dvd.mp (h x hx)

theorem doubly_even_range_ker {d N : ℕ} (B : Fin N→Vec d) (h : GenGood B 4 0) :
    (generatorMap B).range≤(parityMap B).ker := by
  intro z hz
  obtain ⟨y,rfl⟩ := LinearMap.mem_range.mp hz
  apply LinearMap.mem_ker.mpr
  funext i
  let e : Vec d := Pi.single i 1
  have horth := doubly_even_orthogonal (generatorMap B y) (generatorMap B e)
    (generator_hamming_div B h y) (generator_hamming_div B h e)
    (by rw [←map_add]; exact generator_hamming_div B h (y+e))
  have he : (generatorMap B e)=fun j=>B j i := by
    funext j
    exact dot_single_left (B j) i
  rw [he] at horth
  exact horth

theorem doubly_even_length_lower {d N : ℕ} (h : DivCode 4 d N) : 2*d≤N := by
  obtain ⟨B,hB,hi⟩ := h
  have hr := LinearMap.finrank_range_add_finrank_ker (parityMap B)
  rw [parity_rank B hi,vec_finrank] at hr
  have hh := Submodule.finrank_mono (doubly_even_range_ker B hB)
  rw [LinearMap.finrank_range_of_inj hi,vec_finrank] at hh
  omega

theorem divCode_modulus_dvd {k l d N : ℕ} (h : DivCode k d N) (hl : l∣k) : DivCode l d N := by
  obtain ⟨B,hg,hi⟩ := h
  exact ⟨B,fun x hx=>(hg x hx).of_dvd hl,hi⟩

theorem minLength_four_dvd (k d : ℕ) (hk : 0<k) (h4 : 4∣k) :
    2*d≤minLength k d :=
  doubly_even_length_lower (divCode_modulus_dvd (minLength_spec k d hk) h4)

end DoublyEven

section ZeroFormula

theorem minLength_ge_double (k d : ℕ) (hk : 3≤k) :
    2*d≤minLength k d := by
  let e := k.factorization 2
  let u := k/2^e
  have hkd : 2^e∣k := Nat.ordProj_dvd k 2
  have heq : k=u*2^e := by rw [mul_comm]; exact (Nat.mul_div_cancel' hkd).symm
  have hu : 0<u := Nat.div_pos (Nat.le_of_dvd (by omega) hkd) (by positivity)
  have hc : Nat.Coprime 2 u := Nat.prime_two.coprime_iff_not_dvd.mpr (Nat.not_dvd_ordCompl Nat.prime_two (by omega))
  by_cases h : 2≤e
  · exact minLength_four_dvd k d (by omega) (dvd_trans (Nat.pow_dvd_pow 2 h) hkd)
  · have hp : 2^e≤2 := by
      have hh : e≤1 := by omega
      exact Nat.pow_le_pow_right (by decide) hh
    have hu2 : 2≤u := by
      by_contra! hn
      have hu1 : u=1 := by omega
      rw [hu1,one_mul] at heq
      omega
    have hh : minLength k d=u*minLength (2^e) d := heq.symm ▸ ward_minLength (2^e) d u (by positivity) hu hc
    rw [hh]
    exact (Nat.mul_le_mul_right d hu2).trans (Nat.mul_le_mul_left u (minLength_ge_dim _ _ (by positivity)))

theorem exact_bad_zero_above_rank {r N k : ℕ} (hN : r<N) (hk : 0<k) :
    (∃ A : Fin N→Vec r,BadSequence A k 0) ↔ minLength k (N-r)≤N := by
  rw [←divCode_iff_minLength k (N-r) N hk]
  constructor
  · rintro ⟨A,hA⟩
    exact badSequence_generator A hA le_rfl
  · rintro ⟨B,hB,hi⟩
    exact generator_badSequence B hB hi (by omega)

def ZeroFeasible (r k d : ℕ) : Prop := minLength k d≤r+d

theorem zeroFeasible_bound {r k d : ℕ} (hk : 3≤k) (h : ZeroFeasible r k d) : d≤r := by
  have hh := minLength_ge_double k d hk
  unfold ZeroFeasible at h
  omega

noncomputable def zeroCandidates (r k : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range (r+1)).filter (ZeroFeasible r k)

theorem zeroCandidates_nonempty (r k : ℕ) : (zeroCandidates r k).Nonempty := by
  classical
  refine ⟨0,?_⟩
  unfold zeroCandidates
  apply Finset.mem_filter.mpr
  exact ⟨Finset.mem_range.mpr (by omega),by simp [ZeroFeasible,minLength_zero_dim]⟩

noncomputable def D0 (r k : ℕ) : ℕ := (zeroCandidates r k).max' (zeroCandidates_nonempty r k)

theorem D0_feasible (r k : ℕ) : ZeroFeasible r k (D0 r k) := by
  classical
  exact (Finset.mem_filter.mp (Finset.max'_mem (zeroCandidates r k) (zeroCandidates_nonempty r k))).2

theorem zeroFeasible_le_D0 {r k d : ℕ} (hk : 3≤k) (h : ZeroFeasible r k d) : d≤D0 r k := by
  classical
  apply Finset.le_max'
  exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by have hh := zeroFeasible_bound hk h; omega),h⟩

theorem exact_bad_zero_rank_length (r k d : ℕ) (hk : 0<k) :
    (∃ A : Fin (r+d)→Vec r,BadSequence A k 0) ↔ ZeroFeasible r k d := by
  by_cases hd : d=0
  · subst d
    constructor
    · intro _; simp [ZeroFeasible,minLength_zero_dim]
    · intro _; simpa using bad_length_rank_zero r k 0
  · rw [exact_bad_zero_above_rank (by omega) hk]
    simp [ZeroFeasible]

theorem exact_zero_hole (r k N : ℕ) (hk : 3≤k) :
    Forces r k 0 N ↔ r+D0 r k<N := by
  rw [forces_iff_not_bad]
  constructor
  · intro h
    by_contra! hn
    obtain ⟨A,hbad⟩ := (exact_bad_zero_rank_length r k (D0 r k) (by omega)).mpr (D0_feasible r k)
    exact h ⟨A ∘ Fin.castLE hn,bad_restrict A hn hbad⟩
  · intro h
    rintro ⟨A,hbad⟩
    have hN : r<N := by omega
    have hh := (exact_bad_zero_above_rank hN (by omega)).mp ⟨A,hbad⟩
    have hf : ZeroFeasible r k (N-r) := by unfold ZeroFeasible; omega
    have hd := zeroFeasible_le_D0 hk hf
    omega

theorem least_zero_forcing_length (r k : ℕ) (hk : 3≤k) :
    Forces r k 0 (r+1+D0 r k) ∧ ∀ N<r+1+D0 r k,¬Forces r k 0 N := by
  constructor
  · exact (exact_zero_hole r k _ hk).mpr (by omega)
  · intro N hN h
    have hh := (exact_zero_hole r k _ hk).mp h
    omega

theorem zeroFeasible_ward (r k d u : ℕ) (hk : 0<k) (hu : 0<u) (hc : Nat.Coprime 2 u) :
    ZeroFeasible r (u*k) d ↔ u*minLength k d≤r+d := by
  unfold ZeroFeasible
  rw [ward_minLength k d u hk hu hc]

theorem zero_odd_D (r u : ℕ) (hu : 3≤u) (hc : Nat.Coprime 2 u) :
    D0 r u=r/(u-1) := by
  have hmin (d : ℕ) : minLength u d=u*d := by
    simpa [minLength_one] using ward_minLength 1 d u (by decide) (by omega) hc
  have hchar (d : ℕ) : ZeroFeasible r u d ↔ d≤r/(u-1) := by
    unfold ZeroFeasible
    rw [hmin,Nat.le_div_iff_mul_le (by omega)]
    have hh : u*d=(u-1)*d+d := by
      have hle := Nat.mul_le_mul_right d (show 1≤u by omega)
      simp only [one_mul] at hle
      rw [Nat.sub_mul,one_mul]
      omega
    rw [hh,mul_comm d (u-1)]
    omega
  apply le_antisymm
  · exact (hchar _).mp (D0_feasible r u)
  · exact zeroFeasible_le_D0 hu ((hchar _).mpr le_rfl)

theorem zero_twice_odd_D (r u : ℕ) (hu : 3≤u) (hc : Nat.Coprime 2 u) :
    D0 r (u*2)=(r-u)/(u-1) := by
  have hmin (d : ℕ) (hd : 0<d) : minLength (u*2) d=u*(d+1) := by
    rw [ward_minLength 2 d u (by decide) (by omega) hc,minLength_two d hd]
  have hchar (d : ℕ) : ZeroFeasible r (u*2) d ↔ d≤(r-u)/(u-1) := by
    by_cases hd : d=0
    · subst d; simp [ZeroFeasible,minLength_zero_dim]
    · unfold ZeroFeasible
      rw [hmin d (Nat.pos_of_ne_zero hd),Nat.le_div_iff_mul_le (by omega)]
      have hh : u*(d+1)=(u-1)*d+d+u := by
        have hle := Nat.mul_le_mul_right d (show 1≤u by omega)
        simp only [one_mul] at hle
        rw [Nat.mul_add,Nat.sub_mul,one_mul,mul_one]
        omega
      rw [hh,mul_comm d (u-1)]
      have hp : 0<(u-1)*d := Nat.mul_pos (by omega) (by omega)
      omega
  apply le_antisymm
  · exact (hchar _).mp (D0_feasible r (u*2))
  · exact zeroFeasible_le_D0 (by omega) ((hchar _).mpr le_rfl)

theorem zero_odd_closed (r u N : ℕ) (hu : 3≤u) (hc : Nat.Coprime 2 u) :
    Forces r u 0 N ↔ r+r/(u-1)<N := by rw [exact_zero_hole r u N hu,zero_odd_D r u hu hc]

theorem zero_twice_odd_closed (r u N : ℕ) (hu : 3≤u) (hc : Nat.Coprime 2 u) :
    Forces r (u*2) 0 N ↔ r+(r-u)/(u-1)<N := by
  rw [exact_zero_hole r (u*2) N (by omega),zero_twice_odd_D r u hu hc]

end ZeroFormula

section Gauss

open Complex

theorem sign_sum_prod {ι : Type*} (s : Finset ι) (f : ι→Bit) :
    sign (∑ i∈s,f i)=∏ i∈s,sign (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [sign_zero]
  | @insert i s hi ih => rw [Finset.sum_insert hi,Finset.prod_insert hi,sign_add,ih]

theorem bit_sum {M : Type*} [AddCommMonoid M] (f : Bit→M) :
    ∑ b : Bit,f b=f 0+f 1 := by
  have h : (Finset.univ : Finset Bit)={0,1} := by decide
  rw [h,Finset.sum_insert (by decide),Finset.sum_singleton]

theorem gauss_local (v : Bit) :
    (∑ y : Bit,Complex.I^(if y≠0 then 1 else 0:ℕ)*(sign (y*v):ℂ))=
      (1+Complex.I)*(-Complex.I)^(if v≠0 then 1 else 0:ℕ) := by
  rw [bit_sum]
  by_cases h : v=0
  · subst v
    simp [sign_zero]
  · have hv := bit_ne_zero h
    rw [hv]
    norm_num [sign_zero,sign_one]
    rw [add_mul,one_mul,Complex.I_mul_I]
    ring

theorem gauss_sum_walsh {N : ℕ} (v : Vec N) :
    ∑ y : Vec N,Complex.I^(hamming y)*(walsh v y:ℂ)=
      (1+Complex.I)^N*(-Complex.I)^(hamming v) := by
  classical
  calc
    _ = ∑ y : Vec N,∏ i : Fin N,
          Complex.I^(if y i≠0 then 1 else 0:ℕ)*(sign (y i*v i):ℂ) := by
      apply Finset.sum_congr rfl
      intro y hy
      rw [Finset.prod_mul_distrib,Finset.prod_pow_eq_pow_sum,←Finset.card_filter,←Int.cast_prod]
      rw [←sign_sum_prod]
      rfl
    _ = ∏ i : Fin N,∑ y : Bit,Complex.I^(if y≠0 then 1 else 0:ℕ)*(sign (y*v i):ℂ) :=
      (Fintype.prod_sum (fun i : Fin N=>fun y : Bit=>Complex.I^(if y≠0 then 1 else 0:ℕ)*(sign (y*v i):ℂ))).symm
    _ = _ := by
      simp_rw [gauss_local]
      rw [Finset.prod_mul_distrib,Finset.prod_const,Finset.card_univ,Fintype.card_fin,Finset.prod_pow_eq_pow_sum,←Finset.card_filter]
      rfl

theorem minus_I_pow_four : (-Complex.I)^4=1 := by rw [neg_pow,Complex.I_pow_four]; norm_num

theorem I_pow_div_four {n : ℕ} (h : 4∣n) : Complex.I^n=1 := by
  obtain ⟨j,rfl⟩ := h
  rw [pow_mul,Complex.I_pow_four,one_pow]

theorem minus_I_pow_div_four {n : ℕ} (h : 4∣n) : (-Complex.I)^n=1 := by
  obtain ⟨j,rfl⟩ := h
  rw [pow_mul,minus_I_pow_four,one_pow]

theorem dot_generator_parity {d N : ℕ} (B : Fin N→Vec d) (x : Vec d) (y : Vec N) :
    dot y (generatorMap B x)=dot x (parityMap B y) := by
  unfold dot
  change (∑ i,y i*(∑ j,x j*B i j))=∑ j,x j*(∑ i,y i*B i j)
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j hj
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem walsh_generator_parity {d N : ℕ} (B : Fin N→Vec d) (x : Vec d) (y : Vec N) :
    walsh (generatorMap B x) y=walsh (parityMap B y) x := by unfold walsh; rw [dot_generator_parity]

noncomputable def kernelGauss {d N : ℕ} (B : Fin N→Vec d) : ℂ :=
  ∑ y∈Finset.univ.filter (fun y : Vec N=>parityMap B y=0),Complex.I^(hamming y)

theorem kernel_gauss_identity {d N : ℕ} (B : Fin N→Vec d) (h : GenGood B 4 0) :
    kernelGauss B=(1+Complex.I)^N := by
  classical
  have he : (2:ℂ)^d*kernelGauss B=(2:ℂ)^d*(1+Complex.I)^N := calc
    _ = ∑ y : Vec N,∑ x : Vec d,Complex.I^(hamming y)*(walsh (generatorMap B x) y:ℂ) := by
      simp_rw [walsh_generator_parity,←Finset.mul_sum,←Int.cast_sum,walsh_sum]
      unfold kernelGauss
      rw [Finset.mul_sum,Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro y hy
      by_cases hh : parityMap B y=0 <;> simp [hh,mul_comm]
    _ = ∑ x : Vec d,∑ y : Vec N,Complex.I^(hamming y)*(walsh (generatorMap B x) y:ℂ) := Finset.sum_comm
    _ = ∑ x : Vec d,(1+Complex.I)^N := by
      apply Finset.sum_congr rfl
      intro x hx
      rw [gauss_sum_walsh,minus_I_pow_div_four (generator_hamming_div B h x),mul_one]
    _ = _ := by simp
  exact mul_left_cancel₀ (pow_ne_zero _ (by norm_num)) he

theorem submodule_card {N : ℕ} (C : Submodule Bit (Vec N)) [Fintype C] :
    Fintype.card C=2^Module.finrank Bit C := by
  rw [←Fintype.card_congr (codeEquiv C).toEquiv,vec_card]

theorem kernelGauss_as_subtype {d N : ℕ} (B : Fin N→Vec d) [Fintype (parityMap B).ker] :
    kernelGauss B=∑ y : (parityMap B).ker,Complex.I^(hamming y.val) := by
  classical
  unfold kernelGauss
  apply Finset.sum_subtype
  intro y
  simp [LinearMap.mem_ker]

theorem parity_ker_dim {d N : ℕ} (B : Fin N→Vec d) (hi : Function.Injective (generatorMap B)) :
    Module.finrank Bit (parityMap B).ker=N-d := by
  have h := LinearMap.finrank_range_add_finrank_ker (parityMap B)
  rw [parity_rank B hi,vec_finrank] at h
  omega

theorem selfdual_range_ker {d N : ℕ} (B : Fin N→Vec d) (h : GenGood B 4 0)
    (hi : Function.Injective (generatorMap B)) (he : N=2*d) :
    (generatorMap B).range=(parityMap B).ker := by
  apply Submodule.eq_of_le_of_finrank_le (doubly_even_range_ker B h)
  rw [parity_ker_dim B hi,LinearMap.finrank_range_of_inj hi,vec_finrank]
  omega

theorem kernelGauss_selfdual {d N : ℕ} (B : Fin N→Vec d) (h : GenGood B 4 0)
    (hi : Function.Injective (generatorMap B)) (he : N=2*d) :
    kernelGauss B=(2:ℂ)^d := by
  classical
  letI : Fintype (parityMap B).ker := Fintype.ofFinite _
  rw [kernelGauss_as_subtype]
  calc
    _ = ∑ y : (parityMap B).ker,(1:ℂ) := by
      apply Finset.sum_congr rfl
      intro y hy
      have hym : y.val∈(generatorMap B).range := (selfdual_range_ker B h hi he).symm ▸ y.property
      obtain ⟨x,hx⟩ := LinearMap.mem_range.mp hym
      rw [←hx,I_pow_div_four (generator_hamming_div B h x)]
    _ = _ := by
      simp only [Finset.sum_const,Finset.card_univ,submodule_card,parity_ker_dim B hi,nsmul_eq_mul,mul_one,Nat.cast_pow,Nat.cast_ofNat]
      congr 1
      omega

theorem I_pow_mod_four (n : ℕ) : Complex.I^n=Complex.I^(n%4) := by
  conv_lhs => rw [←Nat.mod_add_div n 4,pow_add,pow_mul,Complex.I_pow_four,one_pow,mul_one]

theorem I_pow_one_dvd (n : ℕ) (h : Complex.I^n=1) : 4∣n := by
  rw [I_pow_mod_four] at h
  have hh : n%4<4 := Nat.mod_lt _ (by decide)
  have hz : n%4=0 := by
    generalize he : n%4=m at h hh ⊢
    interval_cases m
    · rfl
    · have hh := congrArg Complex.im h
      norm_num at hh
    · rw [Complex.I_sq] at h
      norm_num at h
    · rw [show (3:ℕ)=2+1 by decide,pow_succ,Complex.I_sq] at h
      have hh := congrArg Complex.im h
      norm_num at hh
  exact Nat.dvd_of_mod_eq_zero hz

theorem one_add_I_sq : (1+Complex.I)^2=2*Complex.I := by
  rw [add_sq,Complex.I_sq]
  ring

theorem doubly_even_even_length_obstruction {d N : ℕ} (h : DivCode 4 d N)
    (he : N=2*d) : 4∣d := by
  obtain ⟨B,hB,hi⟩ := h
  have hg := (kernel_gauss_identity B hB).symm.trans (kernelGauss_selfdual B hB hi he)
  rw [he,pow_mul,one_add_I_sq,mul_pow] at hg
  apply I_pow_one_dvd
  apply mul_left_cancel₀ (pow_ne_zero d (by norm_num : (2:ℂ)≠0))
  simpa using hg

def allOnes (N : ℕ) : Vec N := fun _=>1

theorem hamming_ones (N : ℕ) : hamming (allOnes N)=N := by simp [hamming,allOnes]

theorem hamming_le {N : ℕ} (x : Vec N) : hamming x≤N := by
  unfold hamming
  exact (Finset.card_le_card (Finset.filter_subset _ _)).trans_eq (Finset.card_fin _)

theorem hamming_complement {N : ℕ} (x : Vec N) :
    hamming (x+allOnes N)=N-hamming x := by
  have hh := hamming_add_overlap x (allOnes N)
  have he : overlap x (allOnes N)=hamming x := by simp [overlap,hamming,allOnes]
  rw [he,hamming_ones] at hh
  omega

theorem parity_ones_ker {d N : ℕ} (B : Fin N→Vec d) (h : GenGood B 4 0) :
    allOnes N∈(parityMap B).ker := by
  apply LinearMap.mem_ker.mpr
  funext i
  let e : Vec d := Pi.single i 1
  have he : (generatorMap B e)=fun j=>B j i := by
    funext j
    exact dot_single_left (B j) i
  have hm := generator_hamming_div B h e
  have h2 : hamming (generatorMap B e) ≡ 0 [MOD 2] :=
    Nat.modEq_zero_iff_dvd.mpr (dvd_trans (by decide : 2∣4) hm)
  have hh := (even_div_iff_sumBit _).mp h2
  rw [he] at hh
  change (∑ j,(1:Bit)*B j i)=0
  simpa [sumBit] using hh

theorem odd_ones_not_range {d N : ℕ} (B : Fin N→Vec d) (h : GenGood B 4 0)
    (he : N=2*d+1) : allOnes N∉(generatorMap B).range := by
  intro hz
  obtain ⟨x,hx⟩ := LinearMap.mem_range.mp hz
  have hh := generator_hamming_div B h x
  rw [hx,hamming_ones,he] at hh
  obtain ⟨j,hj⟩ := hh
  omega

def oddKernelMap {d N : ℕ} (B : Fin N→Vec d) (h : GenGood B 4 0) (w : Bool×Vec d) :
    (parityMap B).ker :=
  ⟨if w.1 then generatorMap B w.2+allOnes N else generatorMap B w.2,by
    split
    · exact Submodule.add_mem _ (doubly_even_range_ker B h (LinearMap.mem_range.mpr ⟨_,rfl⟩)) (parity_ones_ker B h)
    · exact doubly_even_range_ker B h (LinearMap.mem_range.mpr ⟨_,rfl⟩)⟩

theorem oddKernelMap_injective {d N : ℕ} (B : Fin N→Vec d) (h : GenGood B 4 0)
    (hi : Function.Injective (generatorMap B)) (he : N=2*d+1) :
    Function.Injective (oddKernelMap B h) := by
  rintro ⟨a,x⟩ ⟨b,y⟩ hh
  have hh' := congrArg Subtype.val hh
  cases a <;> cases b
  · have hz : generatorMap B x=generatorMap B y := hh'
    exact congrArg (fun z=>((false,z):Bool×Vec d)) (hi hz)
  · have hz : generatorMap B x=generatorMap B y+allOnes N := hh'
    apply (odd_ones_not_range B h he).elim
    apply LinearMap.mem_range.mpr
    refine ⟨x-y,?_⟩
    rw [map_sub,hz]
    abel
  · have hz : generatorMap B x+allOnes N=generatorMap B y := hh'
    apply (odd_ones_not_range B h he).elim
    apply LinearMap.mem_range.mpr
    refine ⟨y-x,?_⟩
    rw [map_sub,←hz]
    abel
  · have hz : generatorMap B x+allOnes N=generatorMap B y+allOnes N := hh'
    exact congrArg (fun z=>((true,z):Bool×Vec d)) (hi (add_right_cancel hz))

noncomputable def oddKernelEquiv {d N : ℕ} (B : Fin N→Vec d) (h : GenGood B 4 0)
    (hi : Function.Injective (generatorMap B)) (he : N=2*d+1) :
    Bool×Vec d ≃ (parityMap B).ker := by
  classical
  letI : Fintype (parityMap B).ker := Fintype.ofFinite _
  apply Equiv.ofBijective (oddKernelMap B h)
  apply (Fintype.bijective_iff_injective_and_card _).mpr
  refine ⟨oddKernelMap_injective B h hi he,?_⟩
  rw [Fintype.card_prod,Fintype.card_bool,vec_card,submodule_card,parity_ker_dim B hi]
  have hn : N-d=d+1 := by omega
  rw [hn,pow_succ']
  
theorem I_pow_complement {N : ℕ} (x : Vec N) (h : 4∣hamming x) :
    Complex.I^(hamming (x+allOnes N))=Complex.I^N := by
  rw [hamming_complement]
  conv_rhs => rw [←Nat.sub_add_cancel (hamming_le x),pow_add,I_pow_div_four h,mul_one]

theorem kernelGauss_odd {d N : ℕ} (B : Fin N→Vec d) (h : GenGood B 4 0)
    (hi : Function.Injective (generatorMap B)) (he : N=2*d+1) :
    kernelGauss B=(2:ℂ)^d*(1+Complex.I^N) := by
  classical
  letI : Fintype (parityMap B).ker := Fintype.ofFinite _
  rw [kernelGauss_as_subtype]
  calc
    _ = ∑ w : Bool×Vec d,Complex.I^(hamming (oddKernelEquiv B h hi he w).val) :=
      (Equiv.sum_comp (oddKernelEquiv B h hi he) (fun y=>Complex.I^(hamming y.val))).symm
    _ = (∑ x : Vec d,Complex.I^(hamming (generatorMap B x+allOnes N)))+
        (∑ x : Vec d,Complex.I^(hamming (generatorMap B x))) := by
      rw [Fintype.sum_prod_type,Fintype.sum_bool]
      rfl
    _ = _ := by
      simp_rw [I_pow_complement _ (generator_hamming_div B h _),I_pow_div_four (generator_hamming_div B h _)]
      simp only [Finset.sum_const,Finset.card_univ,vec_card,nsmul_eq_mul,Nat.cast_pow,Nat.cast_ofNat]
      ring

theorem odd_phase_restriction (d : ℕ)
    (h : (1+Complex.I)^(2*d+1)=(2:ℂ)^d*(1+Complex.I^(2*d+1))) :
    d%4=0 ∨ d%4=3 := by
  rw [pow_succ,pow_mul,one_add_I_sq,mul_pow, mul_assoc] at h
  have hh := mul_left_cancel₀ (pow_ne_zero d (by norm_num : (2:ℂ)≠0)) h
  have hr : Complex.I^(2*d+1)=(Complex.I^d)^2*Complex.I := by rw [pow_succ,mul_comm 2 d,pow_mul]
  have hc : Complex.I^d*(1+Complex.I)=1+(Complex.I^d)^2*Complex.I := hh.trans (congrArg (fun z=>1+z) hr)
  rw [I_pow_mod_four] at hc
  have hm : d%4<4 := Nat.mod_lt _ (by decide)
  generalize he : d%4=m at hc hm ⊢
  interval_cases m
  · exact Or.inl rfl
  · norm_num [Complex.I_sq] at hc
    have hreal := congrArg Complex.re hc
    norm_num [Complex.mul_re,Complex.add_re] at hreal
  · rw [Complex.I_sq] at hc
    norm_num at hc
    have hreal := congrArg Complex.re hc
    norm_num [Complex.mul_re,Complex.add_re] at hreal
  · exact Or.inr rfl

theorem doubly_even_odd_length_obstruction {d N : ℕ} (h : DivCode 4 d N)
    (he : N=2*d+1) : d%4=0 ∨ d%4=3 := by
  obtain ⟨B,hB,hi⟩ := h
  have hg := (kernel_gauss_identity B hB).symm.trans (kernelGauss_odd B hB hi he)
  rw [he] at hg
  exact odd_phase_restriction d hg

end Gauss

section Constructions

def blockMap {d e N M : ℕ} (f : Vec d→ₗ[Bit] Vec N) (g : Vec e→ₗ[Bit] Vec M) :
    Vec (d+e)→ₗ[Bit] Vec (N+M) where
  toFun x := Fin.addCases (f (fun j=>x (j.castAdd e))) (g (fun j=>x (j.natAdd d)))
  map_add' x y := by
    funext i
    refine Fin.addCases (fun i=>?_) (fun i=>?_) i
    · simp only [Fin.addCases_left,Pi.add_apply]
      change f ((fun j=>x (j.castAdd e))+(fun j=>y (j.castAdd e))) i=_
      rw [map_add]
      rfl
    · simp only [Fin.addCases_right,Pi.add_apply]
      change g ((fun j=>x (j.natAdd d))+(fun j=>y (j.natAdd d))) i=_
      rw [map_add]
      rfl
  map_smul' a x := by
    funext i
    refine Fin.addCases (fun i=>?_) (fun i=>?_) i
    · simp only [Fin.addCases_left,Pi.smul_apply]
      change f (a•(fun j=>x (j.castAdd e))) i=_
      rw [map_smul]
      rfl
    · simp only [Fin.addCases_right,Pi.smul_apply]
      change g (a•(fun j=>x (j.natAdd d))) i=_
      rw [map_smul]
      rfl

theorem blockMap_injective {d e N M : ℕ} (f : Vec d→ₗ[Bit] Vec N) (g : Vec e→ₗ[Bit] Vec M)
    (hf : Function.Injective f) (hg : Function.Injective g) : Function.Injective (blockMap f g) := by
  intro x y h
  have hl : f (fun j=>x (j.castAdd e))=f (fun j=>y (j.castAdd e)) := by
    funext i
    have hh := congrFun h (i.castAdd M)
    simpa [blockMap] using hh
  have hr : g (fun j=>x (j.natAdd d))=g (fun j=>y (j.natAdd d)) := by
    funext i
    have hh := congrFun h (i.natAdd N)
    simpa [blockMap] using hh
  funext i
  exact Fin.addCases (fun j=>congrFun (hf hl) j) (fun j=>congrFun (hg hr) j) i

theorem blockMap_weight {d e N M : ℕ} (f : Vec d→ₗ[Bit] Vec N) (g : Vec e→ₗ[Bit] Vec M)
    (x : Vec (d+e)) :
    hamming (blockMap f g x)=hamming (f (fun j=>x (j.castAdd e)))+hamming (g (fun j=>x (j.natAdd d))) := by
  simp only [hamming,Finset.card_filter,Fin.sum_univ_add]
  simp [blockMap]

theorem divCode_direct_sum {k d e N M : ℕ} (h₁ : DivCode k d N) (h₂ : DivCode k e M) :
    DivCode k (d+e) (N+M) := by
  obtain ⟨B,hB,hi⟩ := h₁
  obtain ⟨C,hC,hj⟩ := h₂
  let f := blockMap (generatorMap B) (generatorMap C)
  refine ⟨columnsOfMap f,?_,?_⟩
  · intro x hx
    change hamming (generatorMap (columnsOfMap f) x) ≡ 0 [MOD k]
    rw [generator_columns]
    apply Nat.modEq_zero_iff_dvd.mpr
    rw [blockMap_weight]
    exact Nat.dvd_add (generator_hamming_div B hB _) (generator_hamming_div C hC _)
  · rw [generator_columns]
    exact blockMap_injective _ _ hi hj

def RM8 : Fin 8→Vec 4 := fun i j=>if j=0 then 1 else (i.val/2^(j.val-1):ℕ)

theorem RM8_good : GenGood RM8 4 0 := by
  unfold GenGood
  decide

theorem RM8_inj : Function.Injective (generatorMap RM8) := by
  change ∀ x y : Vec 4,codeword RM8 x=codeword RM8 y→x=y
  decide

theorem divCode_4_8 : DivCode 4 4 8 := ⟨RM8,RM8_good,RM8_inj⟩

def repeat4 : Fin 4→Vec 1 := fun _ _=>1

theorem divCode_1_4 : DivCode 4 1 4 := by
  refine ⟨repeat4,?_,?_⟩
  · unfold GenGood
    decide
  · change ∀ x y : Vec 1,codeword repeat4 x=codeword repeat4 y→x=y
    decide

def code6 : Fin 6→Vec 2 := fun i j=>if j=0 then (if i.val<4 then 1 else 0) else (if i.val < 2 ∨ 4 ≤ i.val then 1 else 0)

theorem divCode_2_6 : DivCode 4 2 6 := by
  refine ⟨code6,?_,?_⟩
  · unfold GenGood
    decide
  · change ∀ x y : Vec 2,codeword code6 x=codeword code6 y→x=y
    decide

theorem divCode_3_7 : DivCode 4 3 7 := by
  apply (divCode_iff_mass 4 3 7).mpr
  refine ⟨simplex 1 0,⟨?_,?_⟩,?_⟩
  · exact simplex_good (by decide) 4 0 1 0 (by decide)
  · intro x hx
    rw [simplex_weight (by decide) 1 0 x hx]
    decide
  · simpa using simplex_length 3 1 0

theorem divCode_four_blocks (t : ℕ) : DivCode 4 (4*t) (8*t) := by
  induction t with
  | zero =>
    have h := minLength_spec 4 0 (by decide)
    simpa [minLength_zero_dim] using h
  | succ t ih =>
    rw [Nat.mul_succ,Nat.mul_succ]
    exact divCode_direct_sum ih divCode_4_8

def eta (d : ℕ) : ℕ := if d%4=0 then 0 else if d%4=3 then 1 else 2

theorem divCode_four_optimal_upper (d : ℕ) : DivCode 4 d (2*d+eta d) := by
  have he : d%4+4*(d/4)=d := Nat.mod_add_div d 4
  have hm : d%4<4 := Nat.mod_lt _ (by decide)
  let t := d/4
  let m := d%4
  have hblock := divCode_four_blocks t
  have hm4 : m<4 := hm
  have he' : 4*t+m=d := by omega
  have hη : eta d= if m=0 then 0 else if m=3 then 1 else 2 := rfl
  rw [hη]
  interval_cases m
  · have he0 : d=4*t := by omega
    rw [he0]
    change DivCode 4 (4*t) (2*(4*t)+0)
    rw [show 2*(4*t)+0=8*t by omega]
    exact hblock
  · have he1 : d=4*t+1 := by omega
    rw [he1]
    change DivCode 4 (4*t+1) (2*(4*t+1)+2)
    rw [show 2*(4*t+1)+2=8*t+4 by omega]
    exact divCode_direct_sum hblock divCode_1_4
  · have he2 : d=4*t+2 := by omega
    rw [he2]
    change DivCode 4 (4*t+2) (2*(4*t+2)+2)
    rw [show 2*(4*t+2)+2=8*t+6 by omega]
    exact divCode_direct_sum hblock divCode_2_6
  · have he3 : d=4*t+3 := by omega
    rw [he3]
    change DivCode 4 (4*t+3) (2*(4*t+3)+1)
    rw [show 2*(4*t+3)+1=8*t+7 by omega]
    exact divCode_direct_sum hblock divCode_3_7

theorem minLength_four (d : ℕ) : minLength 4 d=2*d+eta d := by
  apply le_antisymm
  · exact minLength_le (divCode_four_optimal_upper d)
  · let N := minLength 4 d
    have h : DivCode 4 d N := minLength_spec 4 d (by decide)
    have hlo := doubly_even_length_lower h
    change 2*d+eta d≤N
    unfold eta
    by_cases h0 : d%4=0
    · simp [h0,hlo]
    · have hne : N≠2*d := by
        intro he
        have hh := doubly_even_even_length_obstruction h he
        exact h0 (Nat.mod_eq_zero_of_dvd hh)
      rw [if_neg h0]
      by_cases h3 : d%4=3
      · simp [h3]
        omega
      · rw [if_neg h3]
        have hne' : N≠2*d+1 := fun he=>(doubly_even_odd_length_obstruction h he).elim h0 h3
        omega

end Constructions

section FourFormula

theorem zero_four_odd_feasible (r u d : ℕ) (hu : 0<u) (hc : Nat.Coprime 2 u) :
    ZeroFeasible r (u*4) d ↔ (2*u-1)*d+u*eta d≤r := by
  rw [zeroFeasible_ward r 4 d u (by decide) hu hc,minLength_four]
  have hh : u*(2*d+eta d)=(2*u-1)*d+d+u*eta d := by
    have hle := Nat.mul_le_mul_right d (show 1≤2*u by omega)
    simp only [one_mul] at hle
    rw [Nat.mul_add,Nat.sub_mul,one_mul]
    have he : u*(2*d)=2*u*d := by ring
    omega
  rw [hh]
  omega

theorem zero_four_feasible (r d : ℕ) : ZeroFeasible r 4 d ↔ d+eta d≤r := by
  simpa using zero_four_odd_feasible r 1 d (by decide) (by decide)

def D4closed (r : ℕ) : ℕ :=
  if r%4=0 then r else if r%4=1 then r-1 else r-2

theorem D4closed_feasible (r : ℕ) : ZeroFeasible r 4 (D4closed r) := by
  rw [zero_four_feasible]
  unfold D4closed eta
  have hr : r%4<4 := Nat.mod_lt _ (by decide)
  by_cases h0 : r%4=0
  · simp [h0]
  · by_cases h1 : r%4=1
    · rw [if_neg h0,if_pos h1]
      have hh : (r-1)%4=0 := by omega
      simp [hh]
    · rw [if_neg h0,if_neg h1]
      by_cases h2 : r%4=2
      · have hh : (r-2)%4=0 := by omega
        simp [hh]
      · have h3 : r%4=3 := by omega
        have hh : (r-2)%4=1 := by omega
        simp [hh]
        omega

theorem D4closed_max {r d : ℕ} (h : ZeroFeasible r 4 d) : d≤D4closed r := by
  rw [zero_four_feasible] at h
  unfold D4closed eta at *
  have hr : r%4<4 := Nat.mod_lt _ (by decide)
  by_cases h0 : r%4=0
  · simp [h0]
    omega
  · by_cases h1 : r%4=1
    · rw [if_neg h0,if_pos h1]
      by_contra! hn
      have he : d=r := by omega
      subst d
      simp [h1] at h
    · rw [if_neg h0,if_neg h1]
      by_contra! hn
      have he : d=r ∨ d=r-1 := by omega
      rcases he with rfl|he
      · by_cases hm : d%4=3 <;> simp [h0,hm] at h
      · subst d
        have h2 : r%4=2 ∨ r%4=3 := by omega
        rcases h2 with h2|h3
        · have hm : (r-1)%4=1 := by omega
          simp [hm] at h
          omega
        · have hm : (r-1)%4=2 := by omega
          simp [hm] at h
          omega

theorem zero_four_D (r : ℕ) : D0 r 4=D4closed r := by
  exact le_antisymm (D4closed_max (D0_feasible r 4)) (zeroFeasible_le_D0 (by decide) (D4closed_feasible r))

theorem zero_four_closed (r N : ℕ) :
    Forces r 4 0 N ↔ r+D4closed r<N := by rw [exact_zero_hole r 4 N (by decide),zero_four_D]

end FourFormula

section Shorten

def evalAt {d : ℕ} (v : Vec d) : Vec d→ₗ[Bit] Bit where
  toFun x := dot x v
  map_add' x y := dot_add_left x y v
  map_smul' a x := by simp [dot,Finset.mul_sum,mul_assoc]

theorem evalAt_surj {d : ℕ} (v : Vec d) (hv : v≠0) :
    Function.Surjective (evalAt v) := by
  obtain ⟨x,hx⟩ := witness_dot v hv
  intro a
  refine ⟨a•x,?_⟩
  rw [map_smul]
  change a*dot x v=a
  rw [hx,mul_one]

theorem evalAt_ker_dim {d : ℕ} (v : Vec (d+1)) (hv : v≠0) :
    Module.finrank Bit (evalAt v).ker=d := by
  have hh := LinearMap.finrank_range_add_finrank_ker (evalAt v)
  rw [LinearMap.range_eq_top.mpr (evalAt_surj v hv),finrank_top,Module.finrank_self,vec_finrank] at hh
  omega

def deleteAt {N : ℕ} (i : Fin (N+1)) : Vec (N+1)→ₗ[Bit] Vec N where
  toFun x j:=x (i.succAbove j)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem deleteAt_weight {N : ℕ} (i : Fin (N+1)) (x : Vec (N+1)) (hx : x i=0) :
    hamming (deleteAt i x)=hamming x := by
  unfold hamming
  simp only [Finset.card_filter]
  rw [Fin.sum_univ_succAbove _ i]
  simp [hx,deleteAt]
  apply Finset.sum_congr rfl
  intro j hj
  by_cases he : x (i.succAbove j)=0 <;> simp [he]

theorem deleteAt_inj_zero {N : ℕ} (i : Fin (N+1)) (x y : Vec (N+1))
    (hx : x i=0) (hy : y i=0) (h : deleteAt i x=deleteAt i y) : x=y := by
  funext j
  exact Fin.succAboveCases i (hx.trans hy.symm) (fun k=>congrFun h k) j

theorem divCode_shortening {k d N : ℕ} (h : DivCode k (d+1) N) :
    DivCode k d (N-1) := by
  have hN := divCode_dimension h
  obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show N≠0 by omega)
  obtain ⟨B,hB,hi⟩ := h
  obtain ⟨i,hiB⟩ : ∃ i,B i≠0 := by
    by_contra hh
    push Not at hh
    obtain ⟨x,hx⟩ := nonzero_vector_exists (d+1) (by omega)
    have he : generatorMap B x=0 := by
      funext i
      change dot x (B i)=0
      rw [hh i,dot_zero_right]
    exact hx (hi (he.trans (map_zero _).symm))
  let C := (evalAt (B i)).ker
  have hdim : Module.finrank Bit C=d := evalAt_ker_dim (B i) hiB
  let jmap := subcodeMap C hdim.ge
  let f := (generatorMap B).comp jmap
  let g := (deleteAt i).comp f
  have hf0 (x : Vec d) : f x i=0 := LinearMap.mem_ker.mp (subcodeMap_mem C hdim.ge x)
  have hfi : Function.Injective f := hi.comp (subcodeMap_injective C hdim.ge)
  have hgi : Function.Injective g := by
    intro x y he
    exact hfi (deleteAt_inj_zero i _ _ (hf0 x) (hf0 y) he)
  change DivCode k d n
  refine ⟨columnsOfMap g,?_,?_⟩
  · intro x hx
    change hamming (generatorMap (columnsOfMap g) x) ≡ 0 [MOD k]
    rw [generator_columns]
    change hamming (deleteAt i (f x)) ≡ 0 [MOD k]
    rw [deleteAt_weight i _ (hf0 x)]
    exact Nat.modEq_zero_iff_dvd.mpr (generator_hamming_div B hB _)
  · rw [generator_columns]
    exact hgi

theorem minLength_shortening (k d : ℕ) (hk : 0<k) :
    minLength k d+1≤minLength k (d+1) := by
  have hh := minLength_le (divCode_shortening (minLength_spec k (d+1) hk))
  have hd := minLength_ge_dim k (d+1) hk
  omega

theorem threshold_monotone (k u : ℕ) (hk : 0<k) (hu : 0<u) :
    Monotone (fun d=>u*minLength k d-d) := by
  apply monotone_nat_of_le_succ
  intro d
  have h := Nat.mul_le_mul_left u (minLength_shortening k d hk)
  rw [Nat.mul_add,mul_one] at h
  omega

theorem zero_threshold_exact (r k u d : ℕ) (hk : 0<k) (hu : 0<u) (hku : 3≤u*k)
    (hc : Nat.Coprime 2 u) :
    d≤D0 r (u*k) ↔ u*minLength k d-d≤r := by
  constructor
  · intro h
    have hh := (threshold_monotone k u hk hu) h
    have hD := (zeroFeasible_ward r k (D0 r (u*k)) u hk hu hc).mp (D0_feasible r (u*k))
    exact hh.trans (Nat.sub_le_iff_le_add.mpr (by omega))
  · intro h
    apply zeroFeasible_le_D0 hku
    apply (zeroFeasible_ward r k d u hk hu hc).mpr
    exact Nat.sub_le_iff_le_add.mp h

end Shorten

theorem zero_two_no_forcing (r N : ℕ) (hr : 0<r) : ¬Forces r 2 0 N := by
  intro h
  apply (forces_iff_not_bad r 2 0 N).mp h
  refine ⟨fun _=>allOnes r,?_⟩
  intro s hs hz
  have hh := congrFun hz (⟨0,hr⟩ : Fin r)
  rw [Finset.sum_apply] at hh
  change (∑ _j∈s,(1:Bit))=0 at hh
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one] at hh
  exact Nat.modEq_zero_iff_dvd.mpr ((ZMod.natCast_eq_zero_iff _ _).mp hh)

theorem zero_six_rank_seven : Forces 7 6 0 10 ∧ ∀ N<10,¬Forces 7 6 0 N := by
  have h (N : ℕ) : Forces 7 6 0 N ↔ 9<N := zero_twice_odd_closed 7 3 N (by decide) (by decide)
  constructor
  · exact (h 10).mpr (by decide)
  · intro N hn hf
    have hh := (h N).mp hf
    omega

end HongZhaoZero

#print axioms HongZhaoZero.hamming_eq_zero_iff
#print axioms HongZhaoZero.gen_injective_iff
#print axioms HongZhaoZero.divCode_iff_mass
#print axioms HongZhaoZero.padMass_weight
#print axioms HongZhaoZero.padMass_length
#print axioms HongZhaoZero.divCode_pad
#print axioms HongZhaoZero.divCode_exists
#print axioms HongZhaoZero.minLength_spec
#print axioms HongZhaoZero.minLength_le
#print axioms HongZhaoZero.divCode_iff_minLength
#print axioms HongZhaoZero.minLength_zero_dim
#print axioms HongZhaoZero.scaleMass_weight
#print axioms HongZhaoZero.scaleMass_length
#print axioms HongZhaoZero.scaleMass_div
#print axioms HongZhaoZero.odd_divides_multiplicity
#print axioms HongZhaoZero.reduceMass_weight
#print axioms HongZhaoZero.reduceMass_length
#print axioms HongZhaoZero.reduceMass_div
#print axioms HongZhaoZero.ward_minLength
#print axioms HongZhaoZero.divCode_dimension
#print axioms HongZhaoZero.minLength_ge_dim
#print axioms HongZhaoZero.minLength_one
#print axioms HongZhaoZero.sumBit_hamming
#print axioms HongZhaoZero.even_div_iff_sumBit
#print axioms HongZhaoZero.evenAppend_injective
#print axioms HongZhaoZero.evenAppend_even
#print axioms HongZhaoZero.dropLast_even_injective
#print axioms HongZhaoZero.even_code_length_lower
#print axioms HongZhaoZero.minLength_two
#print axioms HongZhaoZero.hamming_add_overlap
#print axioms HongZhaoZero.dot_overlap
#print axioms HongZhaoZero.doubly_even_orthogonal
#print axioms HongZhaoZero.generatorMap_matrix
#print axioms HongZhaoZero.parityMap_matrix
#print axioms HongZhaoZero.parity_rank
#print axioms HongZhaoZero.dot_single_left
#print axioms HongZhaoZero.generator_hamming_div
#print axioms HongZhaoZero.doubly_even_range_ker
#print axioms HongZhaoZero.doubly_even_length_lower
#print axioms HongZhaoZero.divCode_modulus_dvd
#print axioms HongZhaoZero.minLength_four_dvd
#print axioms HongZhaoZero.minLength_ge_double
#print axioms HongZhaoZero.exact_bad_zero_above_rank
#print axioms HongZhaoZero.zeroFeasible_bound
#print axioms HongZhaoZero.zeroCandidates_nonempty
#print axioms HongZhaoZero.D0_feasible
#print axioms HongZhaoZero.zeroFeasible_le_D0
#print axioms HongZhaoZero.exact_bad_zero_rank_length
#print axioms HongZhaoZero.exact_zero_hole
#print axioms HongZhaoZero.least_zero_forcing_length
#print axioms HongZhaoZero.zeroFeasible_ward
#print axioms HongZhaoZero.zero_odd_D
#print axioms HongZhaoZero.zero_twice_odd_D
#print axioms HongZhaoZero.zero_odd_closed
#print axioms HongZhaoZero.zero_twice_odd_closed
#print axioms HongZhaoZero.sign_sum_prod
#print axioms HongZhaoZero.bit_sum
#print axioms HongZhaoZero.gauss_local
#print axioms HongZhaoZero.gauss_sum_walsh
#print axioms HongZhaoZero.minus_I_pow_four
#print axioms HongZhaoZero.I_pow_div_four
#print axioms HongZhaoZero.minus_I_pow_div_four
#print axioms HongZhaoZero.dot_generator_parity
#print axioms HongZhaoZero.walsh_generator_parity
#print axioms HongZhaoZero.kernel_gauss_identity
#print axioms HongZhaoZero.submodule_card
#print axioms HongZhaoZero.kernelGauss_as_subtype
#print axioms HongZhaoZero.parity_ker_dim
#print axioms HongZhaoZero.selfdual_range_ker
#print axioms HongZhaoZero.kernelGauss_selfdual
#print axioms HongZhaoZero.I_pow_mod_four
#print axioms HongZhaoZero.I_pow_one_dvd
#print axioms HongZhaoZero.one_add_I_sq
#print axioms HongZhaoZero.doubly_even_even_length_obstruction
#print axioms HongZhaoZero.hamming_ones
#print axioms HongZhaoZero.hamming_le
#print axioms HongZhaoZero.hamming_complement
#print axioms HongZhaoZero.parity_ones_ker
#print axioms HongZhaoZero.odd_ones_not_range
#print axioms HongZhaoZero.oddKernelMap_injective
#print axioms HongZhaoZero.I_pow_complement
#print axioms HongZhaoZero.kernelGauss_odd
#print axioms HongZhaoZero.odd_phase_restriction
#print axioms HongZhaoZero.doubly_even_odd_length_obstruction
#print axioms HongZhaoZero.blockMap_injective
#print axioms HongZhaoZero.blockMap_weight
#print axioms HongZhaoZero.divCode_direct_sum
#print axioms HongZhaoZero.RM8_good
#print axioms HongZhaoZero.RM8_inj
#print axioms HongZhaoZero.divCode_4_8
#print axioms HongZhaoZero.divCode_1_4
#print axioms HongZhaoZero.divCode_2_6
#print axioms HongZhaoZero.divCode_3_7
#print axioms HongZhaoZero.divCode_four_blocks
#print axioms HongZhaoZero.divCode_four_optimal_upper
#print axioms HongZhaoZero.minLength_four
#print axioms HongZhaoZero.zero_four_odd_feasible
#print axioms HongZhaoZero.zero_four_feasible
#print axioms HongZhaoZero.D4closed_feasible
#print axioms HongZhaoZero.D4closed_max
#print axioms HongZhaoZero.zero_four_D
#print axioms HongZhaoZero.zero_four_closed
#print axioms HongZhaoZero.evalAt_surj
#print axioms HongZhaoZero.evalAt_ker_dim
#print axioms HongZhaoZero.deleteAt_weight
#print axioms HongZhaoZero.deleteAt_inj_zero
#print axioms HongZhaoZero.divCode_shortening
#print axioms HongZhaoZero.minLength_shortening
#print axioms HongZhaoZero.threshold_monotone
#print axioms HongZhaoZero.zero_threshold_exact
#print axioms HongZhaoZero.zero_two_no_forcing
#print axioms HongZhaoZero.zero_six_rank_seven
