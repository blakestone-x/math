import HongZhao

namespace GriesmerAttain
open HongZhao
open scoped BigOperators
noncomputable section
open Finset

theorem dot_pad {k r : ℕ} (h : k≤r) (x : Vec r) (y : Vec k) :
    dot x (padMap h y)=dot (fun i=>x (Fin.castLE h i)) y := by
  classical
  unfold dot
  calc
    _ = ∑ i∈(univ : Finset (Fin k)).image (Fin.castLE h), x i*(padMap h y) i := by
      symm
      apply Finset.sum_subset (Finset.subset_univ _)
      intro i hi hnot
      have hn : ¬i.val<k := by
        intro hk
        apply hnot
        exact Finset.mem_image.mpr ⟨⟨i.val,hk⟩,Finset.mem_univ _,Fin.ext rfl⟩
      simp [padMap,hn]
    _ = ∑ i : Fin k, x (Fin.castLE h i)*(padMap h y) (Fin.castLE h i) := by
      rw [Finset.sum_image (fun a ha b hb hab=>Fin.castLE_injective h hab)]
    _ = _ := by
      apply Finset.sum_congr rfl
      intro i hi
      simp [padMap,i.isLt]

def deletion (r j : ℕ) : Finset (Vec r) :=
  if h : j+1≤r then ((univ : Finset (Vec (j+1))).erase 0).image (padMap h) else ∅

theorem deletion_no_zero (r j : ℕ) : (0 : Vec r)∉deletion r j := by
  classical
  unfold deletion
  split
  · rename_i h
    intro hz
    obtain ⟨y,hy,hz'⟩ := Finset.mem_image.mp hz
    have he : y=0 := padMap_injective h (hz'.trans (map_zero _).symm)
    exact Finset.ne_of_mem_erase hy he
  · simp

theorem deletion_card (r j : ℕ) (h : j+1≤r) : (deletion r j).card=2^(j+1)-1 := by
  rw [deletion,dif_pos h,Finset.card_image_of_injective _ (padMap_injective h),
    Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,vec_card]

theorem deletion_weight (r j : ℕ) (h : j+1≤r) (x : Vec r) :
    (∑ v∈deletion r j, if dot x v=0 then 0 else 1) ≤ 2^j := by
  classical
  rw [deletion,dif_pos h,Finset.sum_image (fun a ha b hb hab=>padMap_injective h hab)]
  simp_rw [dot_pad h x]
  let z : Vec (j+1) := fun i=>x (Fin.castLE h i)
  change (∑ y∈(univ : Finset (Vec (j+1))).erase 0,if dot z y=0 then 0 else 1)≤2^j
  have he : (∑ y∈(univ : Finset (Vec (j+1))).erase 0, if dot z y=0 then 0 else 1) =
      weight (simplex 1 0) z := by
    unfold weight
    rw [← Finset.sum_erase_add _ _ (Finset.mem_univ (0:Vec (j+1)))]
    simp only [dot_zero_right]
    apply Finset.sum_congr rfl
    intro y hy
    simp [simplex,Finset.ne_of_mem_erase hy]
  rw [he]
  by_cases hz : z=0
  · simp [hz,weight_zero]
  · rw [simplex_weight (by omega : 0<j+1) 1 0 z hz]
    simp

def delMult (r : ℕ) (J : Finset ℕ) (v : Vec r) : ℕ :=
  (J.filter (fun j=>v∈deletion r j)).card

theorem delMult_bound (r : ℕ) (J : Finset ℕ) (v : Vec r) :
    delMult r J v≤J.card := Finset.card_filter_le _ _

theorem delMult_zero (r : ℕ) (J : Finset ℕ) : delMult r J 0=0 := by
  simp [delMult,deletion_no_zero]

def punctured (r L : ℕ) (J : Finset ℕ) (v : Vec r) : ℕ :=
  simplex L 0 v - delMult r J v

theorem delMult_le_simplex (r L : ℕ) (J : Finset ℕ) (h : J.card≤L) (v : Vec r) :
    delMult r J v≤simplex L 0 v := by
  by_cases hv : v=0
  · subst v
    simp [simplex,delMult_zero]
  · exact (delMult_bound r J v).trans (by simpa [simplex,hv] using h)

theorem delMult_sum (r : ℕ) (J : Finset ℕ) :
    (∑ v : Vec r, delMult r J v)=∑ j∈J,(deletion r j).card := by
  classical
  unfold delMult
  simp_rw [Finset.card_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j hj
  rw [← Finset.card_filter]
  congr 1
  simp

theorem punctured_length (r L : ℕ) (J : Finset ℕ) (h : J.card≤L)
    (hJ : ∀ j∈J,j+1≤r) :
    (∑ v : Vec r,punctured r L J v)=L*(2^r-1)-∑ j∈J,(2^(j+1)-1) := by
  unfold punctured
  rw [Finset.sum_tsub_distrib _ (fun v _=>delMult_le_simplex r L J h v),
    simplex_length,delMult_sum,zero_add]
  congr 1
  exact Finset.sum_congr rfl (fun j hj=>deletion_card r j (hJ j hj))

theorem delMult_weight_bound (r : ℕ) (J : Finset ℕ)
    (hJ : ∀ j∈J,j+1≤r) (x : Vec r) :
    weight (delMult r J) x≤∑ j∈J,2^j := by
  classical
  unfold weight delMult
  simp_rw [Finset.card_filter]
  have he : (∑ v : Vec r, if dot x v=0 then 0 else ∑ j∈J,if v∈deletion r j then 1 else 0) =
      ∑ j∈J,∑ v∈deletion r j,if dot x v=0 then 0 else 1 := by
    calc
      _ = ∑ v : Vec r,∑ j∈J,if dot x v=0 then 0 else if v∈deletion r j then 1 else 0 := by
        apply Finset.sum_congr rfl
        intro v hv
        split <;> simp
      _ = _ := by
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro j hj
        calc
          _ = ∑ v : Vec r, if v∈deletion r j then (if dot x v=0 then 0 else 1) else 0 := by
            apply Finset.sum_congr rfl
            intro v hv
            by_cases h : dot x v=0 <;> simp [h]
          _ = _ := by
            rw [← Finset.sum_filter]
            simp
  rw [he]
  exact Finset.sum_le_sum (fun j hj=>deletion_weight r j (hJ j hj) x)

theorem punctured_weight (r L : ℕ) (hr : 0<r) (J : Finset ℕ) (h : J.card≤L)
    (hJ : ∀ j∈J,j+1≤r) (x : Vec r) (hx : x≠0) :
    L*2^(r-1)-∑ j∈J,2^j ≤ weight (punctured r L J) x := by
  have he : weight (punctured r L J) x =
      weight (simplex L 0) x-weight (delMult r J) x := by
    unfold weight punctured
    have hterm (v : Vec r) : (if dot x v=0 then 0 else simplex L 0 v-delMult r J v) =
        (if dot x v=0 then 0 else simplex L 0 v)-(if dot x v=0 then 0 else delMult r J v) := by
      split <;> simp
    simp_rw [hterm]
    rw [Finset.sum_tsub_distrib]
    intro v hv
    split
    · simp
    · exact delMult_le_simplex r L J h v
  rw [he,simplex_weight hr L 0 x hx,mul_comm]
  exact Nat.sub_le_sub_left (delMult_weight_bound r J hJ x) _

/-- Bounded binary expansion, with all floor divisions by powers of two
simultaneously certified. No imported bit-index theorem is required. -/
theorem binary_floor_expansion (k t : ℕ) (ht : t<2^k) :
    ∃ J : Finset ℕ,J⊆Finset.range k ∧
      ∀ i : ℕ,t/2^i=∑ j∈J,if i≤j then 2^(j-i) else 0 := by
  induction k generalizing t with
  | zero =>
    have ht0 : t=0 := by simpa using ht
    subst t
    exact ⟨∅,by simp,by simp⟩
  | succ k ih =>
    by_cases h : t<2^k
    · obtain ⟨J,hJ,hdiv⟩ := ih t h
      exact ⟨J,hJ.trans (Finset.range_mono (by omega)),hdiv⟩
    · let u := t-2^k
      have htk : 2^k≤t := Nat.le_of_not_gt h
      have hu : u<2^k := by dsimp [u]; rw [pow_succ] at ht; omega
      have ht' : t=u+2^k := by dsimp [u]; omega
      obtain ⟨J,hJ,hdiv⟩ := ih u hu
      have hkJ : k∉J := fun h => (by simpa using Finset.mem_range.mp (hJ h) : False)
      refine ⟨insert k J,?_ ,?_⟩
      · intro j hj
        rcases Finset.mem_insert.mp hj with rfl|hj
        · exact Finset.mem_range.mpr (by omega)
        · exact Finset.mem_range.mpr (by have hh:=Finset.mem_range.mp (hJ hj); omega)
      · intro i
        rw [Finset.sum_insert hkJ,← hdiv]
        by_cases hi : i≤k
        · rw [if_pos hi,ht']
          have hp : 2^k = 2^(k-i)*2^i := (Nat.pow_sub_mul_pow 2 hi).symm
          rw [hp,Nat.add_mul_div_right u (2^(k-i)) (by positivity)]
          omega
        · rw [if_neg hi,zero_add]
          have hp : 2^(k+1)≤2^i := Nat.pow_le_pow_right (by decide) (by omega)
          have hpu : 2^k ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
          rw [Nat.div_eq_of_lt (lt_of_lt_of_le ht hp),Nat.div_eq_of_lt (lt_of_lt_of_le hu hpu)]

theorem binary_sum (k t : ℕ) (ht : t<2^k) :
    ∃ J : Finset ℕ,J⊆Finset.range k ∧ (∑ j∈J,2^j)=t ∧
      ∀ i : ℕ,t/2^i=∑ j∈J,if i≤j then 2^(j-i) else 0 := by
  obtain ⟨J,hJ,hdiv⟩ := binary_floor_expansion k t ht
  refine ⟨J,hJ,?_,hdiv⟩
  simpa using (hdiv 0).symm

theorem reverse_geom (j : ℕ) :
    (∑ i∈Finset.range (j+1),2^(j-i))=2^(j+1)-1 := by
  calc
    _ = ∑ i∈Finset.range (j+1),2^i := by
      apply Finset.sum_bij (fun i _=>j-i)
      · intro i hi
        exact Finset.mem_range.mpr (by have h:=Finset.mem_range.mp hi; omega)
      · intro i hi l hl h
        have h1:=Finset.mem_range.mp hi
        have h2:=Finset.mem_range.mp hl
        omega
      · intro i hi
        have h:=Finset.mem_range.mp hi
        exact ⟨j-i,Finset.mem_range.mpr (by omega),by omega⟩
      · simp
    _ = _ := by rw [Nat.geomSum_eq (by decide : 2≤2)]; norm_num

theorem floor_sum_deletion (r t : ℕ) (J : Finset ℕ)
    (hJ : ∀ j∈J,j<r) (hdiv : ∀ i : ℕ,t/2^i=∑ j∈J,if i≤j then 2^(j-i) else 0) :
    (∑ i∈Finset.range r,t/2^i)=∑ j∈J,(2^(j+1)-1) := by
  simp_rw [hdiv]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j hj
  have hjr := hJ j hj
  calc
    _ = ∑ i∈Finset.range (j+1),if i≤j then 2^(j-i) else 0 := by
      symm
      apply Finset.sum_subset (Finset.range_mono (by omega))
      intro i hi hnot
      have hni : ¬i≤j := by
        intro h
        exact hnot (Finset.mem_range.mpr (by omega))
      simp [hni]
    _ = ∑ i∈Finset.range (j+1),2^(j-i) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [if_pos (by have h:=Finset.mem_range.mp hi; omega)]
    _ = _ := reverse_geom j

def ceilDiv (n q : ℕ) := (n+q-1)/q

def griesmer (r D : ℕ) := ∑ i∈Finset.range r,ceilDiv D (2^i)

theorem ceil_sub_mul (m t q : ℕ) (hq : 0<q) (ht : t≤m*q) :
    ceilDiv (m*q-t) q=m-t/q := by
  unfold ceilDiv
  have hmod := Nat.mod_lt t hq
  have hdiv : t/q*q+t%q=t := by
    rw [mul_comm]
    exact Nat.div_add_mod t q
  have hmul := Nat.div_mul_le_self t q
  apply Nat.div_eq_of_lt_le
  · rw [Nat.sub_mul]
    omega
  · rw [Nat.add_mul,Nat.sub_mul,one_mul]
    omega

theorem ceil_positive (D q : ℕ) (hD : 0<D) (hq : 0<q) :
    0<ceilDiv D q := by
  unfold ceilDiv
  apply Nat.div_pos
  · omega
  · exact hq

theorem ceil_mul_ge (D q : ℕ) (hq : 0<q) : D≤ceilDiv D q*q := by
  unfold ceilDiv
  have hmod := Nat.mod_lt (D+q-1) hq
  have he := Nat.div_add_mod (D+q-1) q
  rw [mul_comm q] at he
  omega

theorem ceil_mul_slack (D q : ℕ) (hq : 0<q) :
    ceilDiv D q*q-D<q := by
  unfold ceilDiv
  have h := Nat.div_mul_le_self (D+q-1) q
  omega

theorem ceil_cutoff_identity (r L t : ℕ) (hr : 0<r) (ht : t≤L*2^(r-1)) :
    griesmer r (L*2^(r-1)-t) =
      L*(2^r-1)-∑ i∈Finset.range r,t/2^i := by
  unfold griesmer
  have hterm (i : ℕ) (hi : i∈Finset.range r) :
      ceilDiv (L*2^(r-1)-t) (2^i)=L*2^(r-1-i)-t/2^i := by
    have h : i≤r-1 := by have hh:=Finset.mem_range.mp hi; omega
    have hp : L*2^(r-1)=L*2^(r-1-i)*2^i := by
      rw [mul_assoc,Nat.pow_sub_mul_pow 2 h]
    rw [hp,ceil_sub_mul _ _ _ (by positivity) (hp ▸ ht)]
  calc
    _ = ∑ i∈Finset.range r,(L*2^(r-1-i)-t/2^i) := by
      exact Finset.sum_congr rfl hterm
    _ = (∑ i∈Finset.range r,L*2^(r-1-i)) - ∑ i∈Finset.range r,t/2^i := by
      apply Finset.sum_tsub_distrib
      intro i hi
      have h : i≤r-1 := by have hh:=Finset.mem_range.mp hi; omega
      have hp : L*2^(r-1)=L*2^(r-1-i)*2^i := by
        rw [mul_assoc,Nat.pow_sub_mul_pow 2 h]
      rw [Nat.div_le_iff_le_mul (by positivity)]
      rw [← hp]
      have hpos : 0<(2:ℕ)^i := by positivity
      omega
    _ = _ := by
      rw [← Finset.mul_sum]
      have h := reverse_geom (r-1)
      rw [show r-1+1=r by omega] at h
      rw [h]

theorem actual_weight_from_punctured (r L t D : ℕ) (hr : 0<r) (hD : 0<D)
    (hL : r-1≤L) (ht : t<2^(r-1)) (he : D=L*2^(r-1)-t)
    (htL : t≤L*2^(r-1)) :
    ∃ B : Fin (griesmer r D)→Vec r,
      Function.Injective (generatorMap B) ∧
      ∀ x : Vec r,x≠0→D≤hamming (codeword B x) := by
  obtain ⟨J,hJ,hsum,hdiv⟩ := binary_sum (r-1) t ht
  have hJr : ∀ j∈J,j+1≤r := fun j hj=>by have hh:=Finset.mem_range.mp (hJ hj); omega
  have hJL : J.card≤L := (Finset.card_le_card hJ).trans (by simpa using hL)
  let m := punctured r L J
  have hlen : (∑ v : Vec r,m v)=griesmer r D := by
    rw [show D=L*2^(r-1)-t from he,ceil_cutoff_identity r L t hr htL]
    rw [punctured_length r L J hJL hJr]
    rw [floor_sum_deletion r t J (fun j hj=>by have hh:=Finset.mem_range.mp (hJ hj); omega) hdiv]
  let B := expand m hlen
  have hw (x : Vec r) (hx : x≠0) : D≤hamming (codeword B x) := by
    rw [codeword_weight,expand_columnMult]
    rw [he,← hsum]
    exact punctured_weight r L hr J hJL hJr x hx
  refine ⟨B,?_,hw⟩
  apply LinearMap.ker_eq_bot.mp
  apply le_antisymm _ bot_le
  intro x hx
  rw [Submodule.mem_bot]
  by_contra hn
  have hh := hw x hn
  have hz : codeword B x=0 := LinearMap.mem_ker.mp hx
  rw [hz,hamming_zero] at hh
  omega

/-- Exact Griesmer-length binary linear code at every D whose number of
simplex copies is at least r−1. Minimum nonzero weight at least D. -/
theorem griesmer_attainment (r D : ℕ) (hr : 0<r) (hD : 0<D)
    (hL : r-1≤ceilDiv D (2^(r-1))) :
    ∃ C : Submodule Bit (Vec (griesmer r D)), Module.finrank Bit C=r ∧
      ∀ x∈C,x≠0→D≤hamming x := by
  let L := ceilDiv D (2^(r-1))
  let t := L*2^(r-1)-D
  have hge : D≤L*2^(r-1) := ceil_mul_ge D _ (by positivity)
  have ht : t<2^(r-1) := ceil_mul_slack D _ (by positivity)
  have he : D=L*2^(r-1)-t := by dsimp [t]; omega
  have htL : t≤L*2^(r-1) := Nat.sub_le _ _
  obtain ⟨B,hi,hw⟩ := actual_weight_from_punctured r L t D hr hD hL ht he htL
  refine ⟨(generatorMap B).range,?_,?_⟩
  · exact (LinearMap.finrank_range_of_inj hi).trans (vec_finrank r)
  · intro x hx hn
    obtain ⟨y,rfl⟩ := LinearMap.mem_range.mp hx
    apply hw
    intro hy
    exact hn (by rw [hy,map_zero])

end
end GriesmerAttain



#print axioms GriesmerAttain.dot_pad
#print axioms GriesmerAttain.deletion_no_zero
#print axioms GriesmerAttain.deletion_card
#print axioms GriesmerAttain.deletion_weight
#print axioms GriesmerAttain.delMult_bound
#print axioms GriesmerAttain.delMult_zero
#print axioms GriesmerAttain.delMult_le_simplex
#print axioms GriesmerAttain.delMult_sum
#print axioms GriesmerAttain.punctured_length
#print axioms GriesmerAttain.delMult_weight_bound
#print axioms GriesmerAttain.punctured_weight
#print axioms GriesmerAttain.binary_floor_expansion
#print axioms GriesmerAttain.binary_sum
#print axioms GriesmerAttain.reverse_geom
#print axioms GriesmerAttain.floor_sum_deletion
#print axioms GriesmerAttain.ceil_sub_mul
#print axioms GriesmerAttain.ceil_positive
#print axioms GriesmerAttain.ceil_mul_ge
#print axioms GriesmerAttain.ceil_mul_slack
#print axioms GriesmerAttain.ceil_cutoff_identity
#print axioms GriesmerAttain.actual_weight_from_punctured
#print axioms GriesmerAttain.griesmer_attainment
