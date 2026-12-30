import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.Free

namespace HongZhao
open scoped BigOperators
abbrev Bit := ZMod 2
abbrev Vec (d : ℕ) := Fin d→Bit

def dot {d : ℕ} (x v : Vec d) : Bit := ∑ i,x i*v i

def sign (b : Bit) : ℤ := if b=0 then 1 else -1

def walsh {d : ℕ} (v x : Vec d) : ℤ := sign (dot x v)

theorem sign_zero : sign 0=1 := by simp [sign]
theorem sign_one : sign 1=-1 := by decide

theorem sign_add (a b : Bit) : sign (a+b)=sign a*sign b := by
  fin_cases a <;> fin_cases b <;> decide

theorem dot_add_left {d : ℕ} (x y v : Vec d) :
    dot (x+y) v=dot x v+dot y v := by simp [dot,add_mul,Finset.sum_add_distrib]

theorem dot_add_right {d : ℕ} (x u v : Vec d) :
    dot x (u+v)=dot x u+dot x v := by simp [dot,mul_add,Finset.sum_add_distrib]

theorem dot_zero_left {d : ℕ} (v : Vec d) : dot 0 v=0 := by simp [dot]
theorem dot_zero_right {d : ℕ} (x : Vec d) : dot x 0=0 := by simp [dot]

theorem walsh_add_left {d : ℕ} (v x y : Vec d) :
    walsh v (x+y)=walsh v x*walsh v y := by rw [walsh,dot_add_left,sign_add]; rfl

theorem walsh_mul {d : ℕ} (u v x : Vec d) :
    walsh u x*walsh v x=walsh (u+v) x := by unfold walsh; rw [dot_add_right,sign_add]

theorem walsh_zero_left {d : ℕ} (x : Vec d) : walsh 0 x=1 := by rw [walsh,dot_zero_right,sign_zero]
theorem walsh_zero_right {d : ℕ} (v : Vec d) : walsh v 0=1 := by rw [walsh,dot_zero_left,sign_zero]

theorem bit_ne_zero {b : Bit} (h : b≠0) : b=1 := by fin_cases b; exact (h rfl).elim; rfl

theorem witness_dot {d : ℕ} (v : Vec d) (hv : v≠0) : ∃ e : Vec d,dot e v=1 := by
  classical
  obtain ⟨i,hi⟩ : ∃ i,v i≠0 := by
    by_contra h
    push Not at h
    exact hv (funext h)
  refine ⟨Pi.single i 1,?_⟩
  unfold dot
  rw [Finset.sum_eq_single i]
  · simp [bit_ne_zero hi]
  · intro j hj hji
    simp [Pi.single_eq_of_ne hji]
  · simp

theorem vec_card (d : ℕ) : Fintype.card (Vec d)=2^d := by simp [Vec,Bit,ZMod.card]

theorem walsh_sum {d : ℕ} (v : Vec d) : ∑ x : Vec d,walsh v x=if v=0 then (2:ℤ)^d else 0 := by
  classical
  by_cases hv : v=0
  · subst v
    simp [walsh_zero_left]
  · obtain ⟨e,he⟩ := witness_dot v hv
    have hh := Equiv.sum_comp (Equiv.addRight e) (walsh v)
    have hsign : walsh v e=-1 := by rw [walsh,he,sign_one]
    change (∑ x : Vec d,walsh v (x+e))=∑ x : Vec d,walsh v x at hh
    simp only [walsh_add_left,hsign,mul_neg_one,Finset.sum_neg_distrib] at hh
    rw [if_neg hv]
    omega

theorem zero_iff_add_zero {d : ℕ} (u v : Vec d) : u+v=0 ↔ u=v := by
  constructor
  · intro h
    funext i
    have hi := congrFun h i
    change u i+v i=0 at hi
    exact (show ∀ a b : Bit,a+b=0→a=b by decide) _ _ hi
  · rintro rfl
    funext i
    change u i+u i=0
    exact (show ∀ a : Bit,a+a=0 by decide) _

def weight {d : ℕ} (m : Vec d→ℕ) (x : Vec d) : ℕ :=
  ∑ v : Vec d,if dot x v=0 then 0 else m v

theorem weight_zero {d : ℕ} (m : Vec d→ℕ) : weight m 0=0 := by simp [weight,dot_zero_left]

theorem two_weight {d : ℕ} (m : Vec d→ℕ) (x : Vec d) :
    2*(weight m x:ℤ)=∑ v : Vec d,(m v:ℤ)*(1-walsh v x) := by
  unfold weight
  push_cast
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro v hv
  by_cases h : dot x v=0
  · simp [h,walsh,sign]
  · simp [h,walsh,sign]
    ring

theorem walsh_weight_inversion {d : ℕ} (hd : 0<d) (m : Vec d→ℕ) (v : Vec d) (hv : v≠0) :
    ∑ x : Vec d,(weight m x:ℤ)*walsh v x=-(2:ℤ)^(d-1)*(m v:ℤ) := by
  classical
  have he : 2*(∑ x : Vec d,(weight m x:ℤ)*walsh v x)=-(2:ℤ)^d*(m v:ℤ) := calc
    _ = ∑ x : Vec d,(2*(weight m x:ℤ))*walsh v x := by simp only [Finset.mul_sum,mul_assoc]
    _ = ∑ x : Vec d,∑ u : Vec d,(m u:ℤ)*(1-walsh u x)*walsh v x := by
      simp_rw [two_weight,Finset.sum_mul]
    _ = ∑ u : Vec d,∑ x : Vec d,(m u:ℤ)*(walsh v x-walsh (u+v) x) := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro u hu
      apply Finset.sum_congr rfl
      intro x hx
      rw [←walsh_mul]
      ring
    _ = ∑ u : Vec d,(m u:ℤ)*((∑ x : Vec d,walsh v x)-(∑ x : Vec d,walsh (u+v) x)) := by
      simp_rw [←Finset.mul_sum,Finset.sum_sub_distrib]
    _ = ∑ u : Vec d,if u=v then -(2:ℤ)^d*(m v:ℤ) else 0 := by
      apply Finset.sum_congr rfl
      intro u hu
      by_cases h : u=v
      · subst u
        rw [walsh_sum,walsh_sum,if_neg hv,if_pos ((zero_iff_add_zero v v).mpr rfl),if_pos rfl]
        ring
      · rw [walsh_sum,walsh_sum,if_neg hv,if_neg (fun hz=>h ((zero_iff_add_zero u v).mp hz)),if_neg h]
        ring
    _ = _ := by simp
  have hp : (2:ℤ)^d=2*(2:ℤ)^(d-1) := by rw [←pow_succ']; congr 1; omega
  rw [hp] at he
  nlinarith

def Good {d : ℕ} (m : Vec d→ℕ) (k a : ℕ) : Prop :=
  ∀ x : Vec d,x≠0→weight m x ≡ a [MOD k]

theorem multiplicity_congruence {d : ℕ} (hd : 0<d) (m : Vec d→ℕ) (k a : ℕ)
    (hgood : Good m k a) (v : Vec d) (hv : v≠0) :
    2^(d-1)*m v ≡ a [MOD k] := by
  classical
  have hi := congrArg (fun z : ℤ=>(z:ZMod k)) (walsh_weight_inversion hd m v hv)
  push_cast at hi
  have hzero : (∑ x : Vec d,(walsh v x:ZMod k))=0 := by
    have h := congrArg (fun z : ℤ=>(z:ZMod k)) (walsh_sum v)
    rw [if_neg hv] at h
    push_cast at h
    exact h
  have hs : (∑ x∈(Finset.univ : Finset (Vec d)).erase 0,(walsh v x:ZMod k))= -1 := by
    rw [Finset.sum_erase_eq_sub (Finset.mem_univ _),hzero,walsh_zero_right]
    simp
  have hw : (∑ x : Vec d,(weight m x:ZMod k)*(walsh v x:ZMod k))=-(a:ZMod k) := calc
    _ = ∑ x∈(Finset.univ : Finset (Vec d)).erase 0,(weight m x:ZMod k)*(walsh v x:ZMod k) :=
      (Finset.sum_erase _ (by rw [weight_zero,Nat.cast_zero,zero_mul])).symm
    _ = ∑ x∈(Finset.univ : Finset (Vec d)).erase 0,(a:ZMod k)*(walsh v x:ZMod k) := by
      apply Finset.sum_congr rfl
      intro x hx
      rw [(ZMod.natCast_eq_natCast_iff _ _ k).mpr (hgood x (Finset.ne_of_mem_erase hx))]
    _ = -(a:ZMod k) := by rw [←Finset.mul_sum,hs,mul_neg_one]
  rw [hw] at hi
  apply (ZMod.natCast_eq_natCast_iff _ _ k).mp
  push_cast
  linear_combination -hi.symm

theorem dot_comm {d : ℕ} (u v : Vec d) : dot u v=dot v u := by simp [dot,mul_comm]

theorem walsh_comm {d : ℕ} (u v : Vec d) : walsh u v=walsh v u := by simp [walsh,dot_comm]

def simplex {d : ℕ} (c pad : ℕ) (v : Vec d) : ℕ := if v=0 then pad else c

theorem simplex_weight {d : ℕ} (hd : 0<d) (c pad : ℕ) (x : Vec d) (hx : x≠0) :
    weight (simplex c pad) x=2^(d-1)*c := by
  classical
  have h := two_weight (simplex c pad) x
  have he : (∑ v : Vec d,(simplex c pad v:ℤ)*(1-walsh v x))=
      ∑ v : Vec d,(c:ℤ)*(1-walsh v x) := by
    apply Finset.sum_congr rfl
    intro v hv
    by_cases hv' : v=0
    · subst v
      simp [walsh_zero_left]
    · simp [simplex,hv']
  rw [he,←Finset.mul_sum,Finset.sum_sub_distrib] at h
  have hz : (∑ v : Vec d,walsh v x)=0 := by
    simpa only [walsh_comm] using (walsh_sum x).trans (if_neg hx)
  rw [hz,sub_zero] at h
  simp only [Finset.sum_const,Finset.card_univ,vec_card,nsmul_eq_mul,mul_one,Nat.cast_pow,Nat.cast_ofNat] at h
  have hp : (2:ℤ)^d=2*(2:ℤ)^(d-1) := by rw [←pow_succ']; congr 1; omega
  rw [hp] at h
  have hh : (weight (simplex c pad) x:ℤ)=(2:ℤ)^(d-1)*c := by nlinarith
  exact_mod_cast hh

theorem simplex_good {d : ℕ} (hd : 0<d) (k a c pad : ℕ)
    (hc : 2^(d-1)*c ≡ a [MOD k]) : Good (d:=d) (simplex c pad) k a := by
  intro x hx
  rwa [simplex_weight hd c pad x hx]

theorem simplex_length (d c pad : ℕ) :
    ∑ v : Vec d,simplex c pad v=pad+c*(2^d-1) := by
  classical
  rw [←Finset.sum_erase_add (Finset.univ : Finset (Vec d)) _ (Finset.mem_univ (0:Vec d))]
  have he : (∑ v∈(Finset.univ : Finset (Vec d)).erase 0,simplex c pad v)=
      ∑ v∈(Finset.univ : Finset (Vec d)).erase 0,c := by
    apply Finset.sum_congr rfl
    intro v hv
    exact if_neg (Finset.ne_of_mem_erase hv)
  rw [he,Finset.sum_const,Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,vec_card,nsmul_eq_mul]
  simp [simplex,mul_comm,add_comm]

theorem modular_linear_solvable (b k a : ℕ) (hk : 0<k) :
    (∃ c : ℕ,b*c ≡ a [MOD k]) ↔ b.gcd k∣a := by
  constructor
  · rintro ⟨c,hc⟩
    exact (hc.dvd_iff (Nat.gcd_dvd_right b k)).mp (dvd_mul_of_dvd_left (Nat.gcd_dvd_left b k) c)
  · intro hg
    letI : NeZero k := ⟨Nat.ne_of_gt hk⟩
    let z : ZMod k := (b.gcdA k:ZMod k)*(a/b.gcd k:ℕ)
    refine ⟨z.val,(ZMod.natCast_eq_natCast_iff _ _ k).mp ?_⟩
    push_cast
    rw [ZMod.natCast_zmod_val z]
    have hh := congrArg (fun t : ℤ=>(t:ZMod k)) (Nat.gcd_eq_gcd_ab b k)
    push_cast at hh
    simp only [ZMod.natCast_self,zero_mul,add_zero] at hh
    have ha : (b.gcd k:ZMod k)*(a/b.gcd k:ℕ)= (a:ZMod k) := by
      rw [←Nat.cast_mul,Nat.mul_div_cancel' hg]
    unfold z
    rw [←mul_assoc,←hh,ha]

theorem modular_nonzero_multiplier (b k a c : ℕ) (ha : 0<a) (hak : a<k)
    (hc : b*c ≡ a [MOD k]) : 0<c := by
  by_contra! h
  have hc0 : c=0 := by omega
  rw [hc0,mul_zero] at hc
  have he := hc.eq_of_lt_of_lt (by omega) hak
  omega

theorem nonzero_vector_exists (d : ℕ) (hd : 0<d) : ∃ v : Vec d,v≠0 := by
  refine ⟨fun _=>1,?_⟩
  intro h
  have hh := congrFun h (⟨0,hd⟩ : Fin d)
  exact one_ne_zero hh

theorem positive_multiplicities {d k a : ℕ} (hd : 0<d) (ha : 0<a) (hak : a<k)
    (m : Vec d→ℕ) (hgood : Good m k a) (v : Vec d) (hv : v≠0) :
    0<m v :=
  modular_nonzero_multiplier _ _ _ _ ha hak (multiplicity_congruence hd m k a hgood v hv)

theorem min_multiplier (b k a : ℕ) (hk : 0<k) (ha : 0<a) (hak : a<k)
    (hg : b.gcd k∣a) :
    ∃ c : ℕ,0<c ∧ c<k/b.gcd k ∧ b*c ≡ a [MOD k] ∧
      ∀ t,b*t ≡ a [MOD k]→c≤t := by
  classical
  have hex := (modular_linear_solvable b k a hk).mpr hg
  let c := Nat.find hex
  have hc : b*c ≡ a [MOD k] := Nat.find_spec hex
  have hmin : ∀ t,b*t ≡ a [MOD k]→c≤t := fun t h=>Nat.find_min' hex h
  have hgd : b.gcd k∣k := Nat.gcd_dvd_right b k
  have hpos : 0<b.gcd k := Nat.pos_of_dvd_of_pos hgd hk
  have hq : 0<k/b.gcd k := Nat.div_pos (Nat.le_of_dvd hk hgd) hpos
  have hkm : k∣b*(k/b.gcd k) := by
    obtain ⟨u,hu⟩ := Nat.gcd_dvd_left b k
    refine ⟨u,?_⟩
    calc
      _ = (b.gcd k)*(k/b.gcd k)*u := by
        calc
          _ = (b.gcd k*u)*(k/b.gcd k) := congrArg (fun t : ℕ=>t*(k/b.gcd k)) hu
          _ = _ := by ring
      _ = _ := by rw [Nat.mul_div_cancel' hgd]
  have hmod : b*(c%(k/b.gcd k)) ≡ b*c [MOD k] :=
    ((Nat.mod_modEq c (k/b.gcd k)).mul_left' b).of_dvd hkm
  exact ⟨c,modular_nonzero_multiplier _ _ _ _ ha hak hc,(hmin _ (hmod.trans hc)).trans_lt (Nat.mod_lt _ hq),hc,hmin⟩

theorem multiplicity_length_lower {d : ℕ} (m : Vec d→ℕ) (c : ℕ)
    (h : ∀ v : Vec d,v≠0→c≤m v) :
    c*(2^d-1)≤∑ v : Vec d,m v := by
  classical
  calc
    _ = ∑ v∈(Finset.univ : Finset (Vec d)).erase 0,c := by
      rw [Finset.sum_const,Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,vec_card,nsmul_eq_mul,mul_comm]
      rfl
    _ ≤ ∑ v∈(Finset.univ : Finset (Vec d)).erase 0,m v :=
      Finset.sum_le_sum (fun v hv=>h v (Finset.ne_of_mem_erase hv))
    _ ≤ _ := Finset.sum_le_sum_of_subset (Finset.erase_subset _ _)

theorem exact_multiplicity_length {d : ℕ} (hd : 0<d) (k a N : ℕ)
    (ha : 0<a) (hak : a<k) :
    (∃ m : Vec d→ℕ,Good m k a ∧ (∑ v,m v)=N) ↔
      ∃ c : ℕ,2^(d-1)*c ≡ a [MOD k] ∧ c*(2^d-1)≤N := by
  constructor
  · rintro ⟨m,hgood,hlen⟩
    obtain ⟨v,hv⟩ := nonzero_vector_exists d hd
    have hex := (modular_linear_solvable (2^(d-1)) k a (by omega)).mp ⟨m v,multiplicity_congruence hd m k a hgood v hv⟩
    obtain ⟨c,hpos,hlt,hc,hmin⟩ := min_multiplier _ k a (by omega) ha hak hex
    exact ⟨c,hc,hlen ▸ multiplicity_length_lower m c (fun u hu=>hmin _ (multiplicity_congruence hd m k a hgood u hu))⟩
  · rintro ⟨c,hc,hlen⟩
    refine ⟨simplex c (N-c*(2^d-1)),simplex_good hd k a c _ hc,?_⟩
    rw [simplex_length]
    omega

section Generator

def codeword {d N : ℕ} (B : Fin N→Vec d) (x : Vec d) : Vec N :=
  fun i=>dot x (B i)

def hamming {N : ℕ} (w : Vec N) : ℕ :=
  (Finset.univ.filter (fun i=>w i≠0)).card

def columnMult {d N : ℕ} (B : Fin N→Vec d) (v : Vec d) : ℕ :=
  (Finset.univ.filter (fun i=>B i=v)).card

theorem columnMult_total {d N : ℕ} (B : Fin N→Vec d) :
    ∑ v : Vec d,columnMult B v=N := by
  unfold columnMult
  simp_rw [Finset.card_eq_sum_ones]
  rw [Finset.sum_fiberwise]
  simp

theorem codeword_weight {d N : ℕ} (B : Fin N→Vec d) (x : Vec d) :
    hamming (codeword B x)=weight (columnMult B) x := by
  classical
  unfold hamming codeword weight columnMult
  rw [Finset.card_filter]
  symm
  calc
    _ = ∑ v : Vec d,∑ i∈Finset.univ with B i=v, (if dot x (B i)≠0 then 1 else 0) := by
      apply Finset.sum_congr rfl
      intro v hv
      by_cases h : dot x v=0
      · rw [if_pos h]
        symm
        apply Finset.sum_eq_zero
        intro i hi
        rw [(Finset.mem_filter.mp hi).2,if_neg (by simp [h])]
      · rw [if_neg (fun hh=>h hh)]
        rw [Finset.card_eq_sum_ones]
        apply Finset.sum_congr rfl
        intro i hi
        rw [(Finset.mem_filter.mp hi).2,if_pos h]
    _ = _ := Finset.sum_fiberwise Finset.univ B (fun i=>if dot x (B i)≠0 then 1 else 0)

noncomputable def expandEquiv {d N : ℕ} (m : Vec d→ℕ) (hN : (∑ v,m v)=N) :
    Fin N ≃ (Σ v : Vec d,Fin (m v)) :=
  Fintype.equivOfCardEq (by rw [Fintype.card_fin,Fintype.card_sigma]; simp [hN])

noncomputable def expand {d N : ℕ} (m : Vec d→ℕ) (hN : (∑ v,m v)=N) : Fin N→Vec d :=
  fun i=>(expandEquiv m hN i).1

noncomputable def expandFiberEquiv {d N : ℕ} (m : Vec d→ℕ) (hN : (∑ v,m v)=N) (v : Vec d) :
    {i : Fin N // expand m hN i=v} ≃ Fin (m v) where
  toFun i := Fin.cast (congrArg m i.property) (expandEquiv m hN i.val).2
  invFun j := ⟨(expandEquiv m hN).symm ⟨v,j⟩,by simp [expand]⟩
  left_inv i := by
    apply Subtype.ext
    apply (expandEquiv m hN).injective
    rw [Equiv.apply_symm_apply]
    have h : (expandEquiv m hN i.val).1=v := i.property
    generalize he : expandEquiv m hN i.val=z at *
    obtain ⟨w,j⟩ := z
    change w=v at h
    subst w
    have hval : (Fin.cast (congrArg m i.property) (expandEquiv m hN i.val).2).val=j.val :=
      congrArg (fun z : Σ v : Vec d,Fin (m v)=>z.2.val) he
    have hj : Fin.cast (congrArg m i.property) (expandEquiv m hN i.val).2=j := Fin.ext hval
    exact congrArg (fun t : Fin (m v)=>(⟨v,t⟩ : Σ w : Vec d,Fin (m w))) hj
  right_inv j := by
    apply Fin.ext
    change (Fin.cast _ ((expandEquiv m hN) ((expandEquiv m hN).symm ⟨v,j⟩)).2).val=j.val
    exact congrArg (fun z : Σ v : Vec d,Fin (m v)=>z.2.val) ((expandEquiv m hN).apply_symm_apply ⟨v,j⟩)

theorem expand_columnMult {d N : ℕ} (m : Vec d→ℕ) (hN : (∑ v,m v)=N) :
    columnMult (expand m hN)=m := by
  funext v
  unfold columnMult
  rw [←Fintype.card_subtype (fun i=>expand m hN i=v),Fintype.card_congr (expandFiberEquiv m hN v),Fintype.card_fin]

theorem hamming_zero (N : ℕ) : hamming (0:Vec N)=0 := by simp [hamming]

def generatorMap {d N : ℕ} (B : Fin N→Vec d) : Vec d→ₗ[Bit] Vec N where
  toFun := codeword B
  map_add' x y := by funext i; exact dot_add_left x y (B i)
  map_smul' a x := by
    funext i
    change dot (a•x) (B i)=a*dot x (B i)
    simp [dot,Finset.mul_sum,mul_assoc]

def GenGood {d N : ℕ} (B : Fin N→Vec d) (k a : ℕ) : Prop :=
  ∀ x : Vec d,x≠0→hamming (codeword B x) ≡ a [MOD k]

theorem GenGood_iff {d N : ℕ} (B : Fin N→Vec d) (k a : ℕ) :
    GenGood B k a ↔ Good (columnMult B) k a := by
  unfold GenGood Good
  simp_rw [codeword_weight]

theorem GenGood_injective {d N k a : ℕ} (ha : 0<a) (hak : a<k)
    (B : Fin N→Vec d) (h : GenGood B k a) : Function.Injective (generatorMap B) := by
  apply LinearMap.ker_eq_bot.mp
  apply le_antisymm _ bot_le
  intro x hx
  rw [Submodule.mem_bot]
  by_contra hn
  have hh := h x hn
  have he : codeword B x=0 := LinearMap.mem_ker.mp hx
  rw [he,hamming_zero] at hh
  exact (Nat.ne_of_gt ha) (hh.eq_of_lt_of_lt (by omega) hak).symm

theorem exact_generator_length {d : ℕ} (hd : 0<d) (k a N : ℕ)
    (ha : 0<a) (hak : a<k) :
    (∃ B : Fin N→Vec d,GenGood B k a ∧ Function.Injective (generatorMap B)) ↔
      ∃ c : ℕ,2^(d-1)*c ≡ a [MOD k] ∧ c*(2^d-1)≤N := by
  constructor
  · rintro ⟨B,hB,hi⟩
    exact (exact_multiplicity_length hd k a N ha hak).mp ⟨columnMult B,(GenGood_iff B k a).mp hB,columnMult_total B⟩
  · intro h
    obtain ⟨m,hgood,hlen⟩ := (exact_multiplicity_length hd k a N ha hak).mpr h
    have hB : GenGood (expand m hlen) k a := by
      rw [GenGood_iff,expand_columnMult]
      exact hgood
    exact ⟨expand m hlen,hB,GenGood_injective ha hak _ hB⟩

theorem vec_finrank (d : ℕ) : Module.finrank Bit (Vec d)=d := by simp [Vec]

theorem standard_basis_expand {d : ℕ} (x : Vec d) :
    x=∑ j : Fin d,x j • Pi.single j (1:Bit) := by
  classical
  funext i
  rw [Finset.sum_apply,Finset.sum_eq_single i]
  · simp
  · intro j hj hji
    simp [Pi.single_eq_of_ne (Ne.symm hji)]
  · simp

def columnsOfMap {d N : ℕ} (f : Vec d→ₗ[Bit] Vec N) : Fin N→Vec d :=
  fun i j=>f (Pi.single j 1) i

theorem generator_columns {d N : ℕ} (f : Vec d→ₗ[Bit] Vec N) :
    generatorMap (columnsOfMap f)=f := by
  apply LinearMap.ext
  intro x
  funext i
  change (∑ j,x j*(f (Pi.single j 1)) i)=(f x) i
  conv_rhs => rw [standard_basis_expand x,map_sum]
  simp [Finset.sum_apply,map_smul]

end Generator

section Parity

def parityMap {r N : ℕ} (A : Fin N→Vec r) : Vec N→ₗ[Bit] Vec r :=
  generatorMap (fun j i=>A i j)

def incidence {N : ℕ} (s : Finset (Fin N)) : Vec N := fun i=>if i∈s then 1 else 0

def support {N : ℕ} (x : Vec N) : Finset (Fin N) :=
  Finset.univ.filter (fun i=>x i≠0)

theorem incidence_support {N : ℕ} (x : Vec N) : incidence (support x)=x := by
  funext i
  unfold incidence support
  simp only [Finset.mem_filter,Finset.mem_univ,true_and]
  by_cases h : x i=0
  · simp [h]
  · simp [bit_ne_zero h]

theorem support_incidence {N : ℕ} (s : Finset (Fin N)) : support (incidence s)=s := by
  ext i
  simp [support,incidence]

theorem hamming_incidence {N : ℕ} (s : Finset (Fin N)) :
    hamming (incidence s)=s.card := congrArg Finset.card (support_incidence s)

theorem incidence_ne_zero {N : ℕ} (s : Finset (Fin N)) : incidence s≠0 ↔ s.Nonempty := by
  constructor
  · intro h
    by_contra hs
    have he : s=∅ := Finset.not_nonempty_iff_eq_empty.mp hs
    subst s
    exact h (by funext i; simp [incidence])
  · rintro ⟨i,hi⟩ h
    have he := congrFun h i
    change (if i∈s then (1:Bit) else 0)=0 at he
    simp [hi] at he

theorem parity_incidence {r N : ℕ} (A : Fin N→Vec r) (s : Finset (Fin N)) :
    parityMap A (incidence s)=∑ i∈s,A i := by
  funext j
  change (∑ i : Fin N,(if i∈s then 1 else 0)*A i j)=(∑ i∈s,A i) j
  rw [Finset.sum_apply]
  simp only [ite_mul,one_mul,zero_mul]
  rw [←Finset.sum_filter]
  congr 1
  simp

def BadSequence {r N : ℕ} (A : Fin N→Vec r) (k a : ℕ) : Prop :=
  ∀ s : Finset (Fin N),s.Nonempty→(∑ i∈s,A i)=0→s.card ≡ a [MOD k]

def BadKernel {N : ℕ} (C : Submodule Bit (Vec N)) (k a : ℕ) : Prop :=
  ∀ x : Vec N,x∈C→x≠0→hamming x ≡ a [MOD k]

theorem badSequence_iff_kernel {r N : ℕ} (A : Fin N→Vec r) (k a : ℕ) :
    BadSequence A k a ↔ BadKernel (parityMap A).ker k a := by
  constructor
  · intro h x hx hn
    let s := support x
    have he : incidence s=x := incidence_support x
    have hs : s.Nonempty := (incidence_ne_zero s).mp (he.symm ▸ hn)
    have hsum : (∑ i∈s,A i)=0 := by
      rw [←parity_incidence,he]
      exact LinearMap.mem_ker.mp hx
    have hh := h s hs hsum
    rw [←hamming_incidence,he] at hh
    exact hh
  · intro h s hs hz
    have hx : incidence s∈(parityMap A).ker := by
      apply LinearMap.mem_ker.mpr
      rw [parity_incidence,hz]
    have hh := h _ hx ((incidence_ne_zero s).mpr hs)
    rwa [hamming_incidence] at hh

theorem parity_kernel_dimension {r N : ℕ} (A : Fin N→Vec r) :
    N-r≤Module.finrank Bit (parityMap A).ker := by
  have h := LinearMap.finrank_range_add_finrank_ker (parityMap A)
  have hr := Submodule.finrank_le (parityMap A).range
  rw [vec_finrank] at h hr
  omega

def padMap {d D : ℕ} (_h : d≤D) : Vec d→ₗ[Bit] Vec D where
  toFun x j := if hj : j.val<d then x ⟨j.val,hj⟩ else 0
  map_add' x y := by
    funext j
    dsimp
    split <;> simp
  map_smul' a x := by
    funext j
    dsimp
    split <;> simp

theorem padMap_injective {d D : ℕ} (h : d≤D) : Function.Injective (padMap h) := by
  intro x y hx
  funext j
  have hh := congrFun hx (Fin.castLE h j)
  simpa [padMap,j.isLt] using hh

noncomputable def codeEquiv {N : ℕ} (C : Submodule Bit (Vec N)) :
    Vec (Module.finrank Bit C) ≃ₗ[Bit] C :=
  (Module.finBasis Bit C).equivFun.symm

noncomputable def subcodeMap {N d : ℕ} (C : Submodule Bit (Vec N))
    (h : d≤Module.finrank Bit C) : Vec d→ₗ[Bit] Vec N :=
  C.subtype.comp ((codeEquiv C).toLinearMap.comp (padMap h))

theorem subcodeMap_injective {N d : ℕ} (C : Submodule Bit (Vec N)) (h : d≤Module.finrank Bit C) :
    Function.Injective (subcodeMap C h) :=
  Subtype.val_injective.comp ((codeEquiv C).injective.comp (padMap_injective h))

theorem subcodeMap_mem {N d : ℕ} (C : Submodule Bit (Vec N)) (h : d≤Module.finrank Bit C) (x : Vec d) :
    subcodeMap C h x∈C := ((codeEquiv C) (padMap h x)).property

theorem badSequence_generator {r N d k a : ℕ} (A : Fin N→Vec r) (hbad : BadSequence A k a)
    (hd : d≤N-r) : ∃ B : Fin N→Vec d,GenGood B k a ∧ Function.Injective (generatorMap B) := by
  let C := (parityMap A).ker
  let f := subcodeMap C (hd.trans (parity_kernel_dimension A))
  have hi : Function.Injective f := subcodeMap_injective _ _
  refine ⟨columnsOfMap f,?_,by rw [generator_columns]; exact hi⟩
  intro x hx
  change hamming (generatorMap (columnsOfMap f) x) ≡ a [MOD k]
  rw [generator_columns]
  apply (badSequence_iff_kernel A k a).mp hbad _ (subcodeMap_mem _ _ _)
  intro hz
  exact hx (hi (hz.trans (map_zero f).symm))

def parityColumns {r N : ℕ} (f : Vec N→ₗ[Bit] Vec r) : Fin N→Vec r :=
  fun i j=>columnsOfMap f j i

theorem parity_columns {r N : ℕ} (f : Vec N→ₗ[Bit] Vec r) :
    parityMap (parityColumns f)=f := generator_columns f

noncomputable def kernelDetector {N r : ℕ} (C : Submodule Bit (Vec N))
    (h : Module.finrank Bit ((Vec N)⧸C)≤r) : Vec N→ₗ[Bit] Vec r :=
  (padMap h).comp (((Module.finBasis Bit ((Vec N)⧸C)).equivFun.toLinearMap).comp C.mkQ)

theorem kernelDetector_ker {N r : ℕ} (C : Submodule Bit (Vec N))
    (h : Module.finrank Bit ((Vec N)⧸C)≤r) : (kernelDetector C h).ker=C := by
  ext x
  rw [LinearMap.mem_ker]
  change padMap h ((Module.finBasis Bit ((Vec N)⧸C)).equivFun (C.mkQ x))=0 ↔ x∈C
  rw [←(padMap h).map_zero, (padMap_injective h).eq_iff,
    ←(Module.finBasis Bit ((Vec N)⧸C)).equivFun.map_zero,
    (Module.finBasis Bit ((Vec N)⧸C)).equivFun.injective.eq_iff,
    Submodule.mkQ_apply,Submodule.Quotient.mk_eq_zero]

theorem generator_badSequence {r N d k a : ℕ} (B : Fin N→Vec d)
    (hgood : GenGood B k a) (hi : Function.Injective (generatorMap B))
    (hd : N-d≤r) : ∃ A : Fin N→Vec r,BadSequence A k a := by
  let f := generatorMap B
  let C := f.range
  have hdim : Module.finrank Bit C=d := (LinearMap.finrank_range_of_inj hi).trans (vec_finrank d)
  have hQ := Submodule.finrank_quotient_add_finrank C
  rw [hdim,vec_finrank] at hQ
  have hq : Module.finrank Bit ((Vec N)⧸C)≤r := by omega
  refine ⟨parityColumns (kernelDetector C hq),?_⟩
  rw [badSequence_iff_kernel,parity_columns,kernelDetector_ker]
  intro x hx hn
  obtain ⟨y,rfl⟩ := LinearMap.mem_range.mp hx
  exact hgood y (fun h=>hn (by rw [h,map_zero]))

theorem exact_bad_length_above_rank {r N k a : ℕ} (hN : r<N) (ha : 0<a) (hak : a<k) :
    (∃ A : Fin N→Vec r,BadSequence A k a) ↔
      ∃ c : ℕ,2^(N-r-1)*c ≡ a [MOD k] ∧ c*(2^(N-r)-1)≤N := by
  constructor
  · rintro ⟨A,hA⟩
    exact (exact_generator_length (d:=N-r) (by omega) k a N ha hak).mp
      (badSequence_generator A hA le_rfl)
  · intro h
    obtain ⟨B,hB,hi⟩ := (exact_generator_length (d:=N-r) (by omega) k a N ha hak).mpr h
    exact generator_badSequence B hB hi (by omega)

end Parity

section Formula

def FeasibleRank (r k a d : ℕ) : Prop :=
  d=0 ∨ ∃ c : ℕ,2^(d-1)*c ≡ a [MOD k] ∧ c*(2^d-1)≤r+d

theorem pow_two_ge_double (d : ℕ) (hd : 0<d) : 2*d≤2^d := by
  induction d with
  | zero => omega
  | succ d ih =>
    by_cases h : d=0
    · subst d; decide
    · have hh := ih (Nat.pos_of_ne_zero h)
      rw [pow_succ]
      omega

theorem feasibleRank_bound {r k a d : ℕ} (ha : 0<a) (hak : a<k)
    (h : FeasibleRank r k a d) : d≤r+1 := by
  rcases h with rfl|⟨c,hc,hle⟩
  · omega
  · by_cases hd : d=0
    · omega
    · have hc0 := modular_nonzero_multiplier _ _ _ _ ha hak hc
      have hh : 2^d-1≤c*(2^d-1) := by
        have h := Nat.mul_le_mul_right (2^d-1) hc0
        simpa using h
      have hp := pow_two_ge_double d (Nat.pos_of_ne_zero hd)
      omega

theorem feasibleRank_exponential_bound {r k a d : ℕ} (hd : 0<d) (ha : 0<a) (hak : a<k)
    (h : FeasibleRank r k a d) : 2^(d-1)≤r+1 := by
  rcases h with h|⟨c,hc,hle⟩
  · omega
  · have hc0 := modular_nonzero_multiplier _ _ _ _ ha hak hc
    have hh : 2^d-1≤c*(2^d-1) := by
      have h := Nat.mul_le_mul_right (2^d-1) hc0
      simpa using h
    have hp := pow_two_ge_double d hd
    have he : 2^d=2^(d-1)*2 := by rw [←pow_succ]; congr 1; omega
    rw [he] at hp hh hle
    omega

noncomputable def candidates (r k a : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range (r+2)).filter (FeasibleRank r k a)

theorem candidates_nonempty (r k a : ℕ) : (candidates r k a).Nonempty := by
  classical
  refine ⟨0,?_⟩
  unfold candidates
  apply Finset.mem_filter.mpr
  exact ⟨Finset.mem_range.mpr (by omega),Or.inl rfl⟩

noncomputable def D (r k a : ℕ) : ℕ := (candidates r k a).max' (candidates_nonempty r k a)

theorem D_feasible (r k a : ℕ) : FeasibleRank r k a (D r k a) := by
  classical
  have hh := Finset.max'_mem (candidates r k a) (candidates_nonempty r k a)
  exact (Finset.mem_filter.mp hh).2

theorem feasible_le_D {r k a d : ℕ} (ha : 0<a) (hak : a<k)
    (h : FeasibleRank r k a d) : d≤D r k a := by
  classical
  apply Finset.le_max'
  exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by have hh := feasibleRank_bound ha hak h; omega),h⟩

theorem bad_length_rank_zero (r k a : ℕ) : ∃ A : Fin r→Vec r,BadSequence A k a := by
  refine ⟨parityColumns (LinearMap.id : Vec r→ₗ[Bit] Vec r),?_⟩
  rw [badSequence_iff_kernel,parity_columns]
  intro x hx hn
  have he : x=0 := LinearMap.mem_ker.mp hx
  exact (hn he).elim

theorem exact_bad_rank_length (r k a d : ℕ) (ha : 0<a) (hak : a<k) :
    (∃ A : Fin (r+d)→Vec r,BadSequence A k a) ↔ FeasibleRank r k a d := by
  by_cases hd : d=0
  · subst d
    constructor
    · intro _; exact Or.inl rfl
    · intro _; simpa using bad_length_rank_zero r k a
  · have he : r+(d:ℕ)-r=d := by omega
    rw [exact_bad_length_above_rank (by omega) ha hak,he]
    simp [FeasibleRank,hd]

theorem bad_restrict {r N M k a : ℕ} (A : Fin N→Vec r) (h : M≤N)
    (hbad : BadSequence A k a) : BadSequence (A ∘ Fin.castLE h) k a := by
  classical
  intro s hs hz
  let f : Fin M→Fin N := Fin.castLE h
  have hf : Function.Injective f := Fin.castLE_injective h
  have hh := hbad (s.image f) (hs.image _)
  have hsum : (∑ i∈s.image f,A i)=0 := by
    rw [Finset.sum_image (fun x hx y hy hxy=>hf hxy)]
    exact hz
  simpa [Finset.card_image_of_injective _ hf] using hh hsum

def Forces (r k a N : ℕ) : Prop :=
  ∀ A : Fin N→Vec r,∃ s : Finset (Fin N),s.Nonempty ∧ (∑ i∈s,A i)=0 ∧ ¬s.card ≡ a [MOD k]

theorem forces_iff_not_bad (r k a N : ℕ) :
    Forces r k a N ↔ ¬∃ A : Fin N→Vec r,BadSequence A k a := by
  classical
  unfold Forces BadSequence
  push Not
  tauto

theorem exact_modular_hole (r k a N : ℕ) (ha : 0<a) (hak : a<k) :
    Forces r k a N ↔ r+D r k a<N := by
  rw [forces_iff_not_bad]
  constructor
  · intro h
    by_contra! hn
    obtain ⟨A,hbad⟩ := (exact_bad_rank_length r k a (D r k a) ha hak).mpr (D_feasible r k a)
    exact h ⟨A ∘ Fin.castLE hn,bad_restrict A hn hbad⟩
  · intro h
    rintro ⟨A,hbad⟩
    have hN : r<N := by omega
    have hd : N-r≠0 := by omega
    have hf : FeasibleRank r k a (N-r) := by
      right
      obtain ⟨c,hc,hlen⟩ := (exact_bad_length_above_rank hN ha hak).mp ⟨A,hbad⟩
      exact ⟨c,hc,by omega⟩
    have hh := feasible_le_D ha hak hf
    omega

theorem least_forcing_length (r k a : ℕ) (ha : 0<a) (hak : a<k) :
    Forces r k a (r+1+D r k a) ∧ ∀ N<r+1+D r k a,¬Forces r k a N := by
  constructor
  · exact (exact_modular_hole r k a _ ha hak).mpr (by omega)
  · intro N hN h
    have hh := (exact_modular_hole r k a _ ha hak).mp h
    omega

end Formula

section Residual

def residualForm {d : ℕ} (c h pad : ℕ) (t : Vec d→ℕ) (v : Vec d) : ℕ :=
  if v=0 then pad else c+h*t v

theorem residual_weight {d : ℕ} (c h pad : ℕ) (t : Vec d→ℕ) (x : Vec d) :
    weight (residualForm c h pad t) x=weight (simplex c pad) x+h*weight t x := by
  unfold weight
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v hv
  by_cases hz : v=0
  · subst v
    simp [dot_zero_right]
  · by_cases hx : dot x v=0 <;> simp [hx,hz,residualForm,simplex]

theorem residual_good_iff {d k a c : ℕ} (hd : 0<d) (hk : 0<k)
    (hc : 2^(d-1)*c ≡ a [MOD k]) (pad : ℕ) (t : Vec d→ℕ) :
    let g := (2^(d-1)).gcd k
    let h := k/g
    Good (residualForm c h pad t) k a ↔ ∀ x : Vec d,g∣weight t x := by
  dsimp
  let g := (2^(d-1)).gcd k
  let h := k/g
  have hgd : g∣k := Nat.gcd_dvd_right _ _
  have hg0 : 0<g := Nat.pos_of_dvd_of_pos hgd hk
  have hh0 : 0<h := Nat.div_pos (Nat.le_of_dvd hk hgd) hg0
  have hk' : k=h*g := by rw [mul_comm]; exact (Nat.mul_div_cancel' hgd).symm
  constructor
  · intro H x
    by_cases hx : x=0
    · subst x; rw [weight_zero]; exact dvd_zero _
    · have ha := H x hx
      rw [residual_weight,simplex_weight hd c pad x hx] at ha
      have hm : (h*weight t x) ≡ 0 [MOD k] := hc.add_left_cancel (by simpa only [add_zero] using ha)
      exact (Nat.mul_dvd_mul_iff_left hh0).mp (hk' ▸ Nat.modEq_zero_iff_dvd.mp hm)
  · intro H x hx
    rw [residual_weight,simplex_weight hd c pad x hx]
    have hm : (h*weight t x) ≡ 0 [MOD k] :=
      Nat.modEq_zero_iff_dvd.mpr (hk'.symm ▸ (Nat.mul_dvd_mul_iff_left hh0).mpr (H x))
    simpa only [add_zero] using hc.add hm

theorem residual_decomposition {d k a c : ℕ} (hd : 0<d) (hk : 0<k)
    (hc : 2^(d-1)*c ≡ a [MOD k]) (hlt : c<k/(2^(d-1)).gcd k)
    (m : Vec d→ℕ) (hgood : Good m k a) :
    let g := (2^(d-1)).gcd k
    let h := k/g
    ∃ t : Vec d→ℕ,m=residualForm c h (m 0) t ∧ ∀ x : Vec d,g∣weight t x := by
  dsimp
  let g := (2^(d-1)).gcd k
  let h := k/g
  let t : Vec d→ℕ := fun v=>m v/h
  have he : m=residualForm c h (m 0) t := by
    funext v
    by_cases hv : v=0
    · subst v; simp [residualForm]
    · have hh := ((multiplicity_congruence hd m k a hgood v hv).trans hc.symm).cancel_left_div_gcd hk
      rw [Nat.gcd_comm k] at hh
      change m v ≡ c [MOD h] at hh
      unfold Nat.ModEq at hh
      rw [Nat.mod_eq_of_lt hlt] at hh
      simp only [residualForm,hv,if_false,t]
      have he := Nat.mod_add_div (m v) h
      rw [hh] at he
      exact he.symm
  refine ⟨t,he,?_⟩
  rw [he] at hgood
  exact (residual_good_iff hd hk hc (m 0) t).mp hgood

theorem feasibleRank_minimum {r k a d : ℕ} (hd : 0<d) (ha : 0<a) (hak : a<k) :
    FeasibleRank r k a d ↔
      ∃ c : ℕ,0<c ∧ c<k/(2^(d-1)).gcd k ∧ 2^(d-1)*c ≡ a [MOD k] ∧
        (∀ t,2^(d-1)*t ≡ a [MOD k]→c≤t) ∧ c*(2^d-1)≤r+d := by
  constructor
  · rintro (h|⟨t,ht,hlen⟩)
    · omega
    · have hg := (modular_linear_solvable (2^(d-1)) k a (by omega)).mp ⟨t,ht⟩
      obtain ⟨c,hc0,hclt,hc,hmin⟩ := min_multiplier _ k a (by omega) ha hak hg
      exact ⟨c,hc0,hclt,hc,hmin,(Nat.mul_le_mul_right _ (hmin t ht)).trans hlen⟩
  · rintro ⟨c,hc0,hclt,hc,hmin,hlen⟩
    exact Or.inr ⟨c,hc,hlen⟩

end Residual

end HongZhao

#print axioms HongZhao.sign_zero
#print axioms HongZhao.sign_one
#print axioms HongZhao.sign_add
#print axioms HongZhao.dot_add_left
#print axioms HongZhao.dot_add_right
#print axioms HongZhao.dot_zero_left
#print axioms HongZhao.dot_zero_right
#print axioms HongZhao.walsh_add_left
#print axioms HongZhao.walsh_mul
#print axioms HongZhao.walsh_zero_left
#print axioms HongZhao.walsh_zero_right
#print axioms HongZhao.bit_ne_zero
#print axioms HongZhao.witness_dot
#print axioms HongZhao.vec_card
#print axioms HongZhao.walsh_sum
#print axioms HongZhao.zero_iff_add_zero
#print axioms HongZhao.weight_zero
#print axioms HongZhao.two_weight
#print axioms HongZhao.walsh_weight_inversion
#print axioms HongZhao.multiplicity_congruence
#print axioms HongZhao.dot_comm
#print axioms HongZhao.walsh_comm
#print axioms HongZhao.simplex_weight
#print axioms HongZhao.simplex_good
#print axioms HongZhao.simplex_length
#print axioms HongZhao.modular_linear_solvable
#print axioms HongZhao.modular_nonzero_multiplier
#print axioms HongZhao.nonzero_vector_exists
#print axioms HongZhao.positive_multiplicities
#print axioms HongZhao.min_multiplier
#print axioms HongZhao.multiplicity_length_lower
#print axioms HongZhao.exact_multiplicity_length
#print axioms HongZhao.columnMult_total
#print axioms HongZhao.codeword_weight
#print axioms HongZhao.expand_columnMult
#print axioms HongZhao.hamming_zero
#print axioms HongZhao.GenGood_iff
#print axioms HongZhao.GenGood_injective
#print axioms HongZhao.exact_generator_length
#print axioms HongZhao.vec_finrank
#print axioms HongZhao.standard_basis_expand
#print axioms HongZhao.generator_columns
#print axioms HongZhao.incidence_support
#print axioms HongZhao.support_incidence
#print axioms HongZhao.hamming_incidence
#print axioms HongZhao.incidence_ne_zero
#print axioms HongZhao.parity_incidence
#print axioms HongZhao.badSequence_iff_kernel
#print axioms HongZhao.parity_kernel_dimension
#print axioms HongZhao.padMap_injective
#print axioms HongZhao.subcodeMap_injective
#print axioms HongZhao.subcodeMap_mem
#print axioms HongZhao.badSequence_generator
#print axioms HongZhao.parity_columns
#print axioms HongZhao.kernelDetector_ker
#print axioms HongZhao.generator_badSequence
#print axioms HongZhao.exact_bad_length_above_rank
#print axioms HongZhao.pow_two_ge_double
#print axioms HongZhao.feasibleRank_bound
#print axioms HongZhao.feasibleRank_exponential_bound
#print axioms HongZhao.candidates_nonempty
#print axioms HongZhao.D_feasible
#print axioms HongZhao.feasible_le_D
#print axioms HongZhao.bad_length_rank_zero
#print axioms HongZhao.exact_bad_rank_length
#print axioms HongZhao.bad_restrict
#print axioms HongZhao.forces_iff_not_bad
#print axioms HongZhao.exact_modular_hole
#print axioms HongZhao.least_forcing_length
#print axioms HongZhao.residual_weight
#print axioms HongZhao.residual_good_iff
#print axioms HongZhao.residual_decomposition
#print axioms HongZhao.feasibleRank_minimum
