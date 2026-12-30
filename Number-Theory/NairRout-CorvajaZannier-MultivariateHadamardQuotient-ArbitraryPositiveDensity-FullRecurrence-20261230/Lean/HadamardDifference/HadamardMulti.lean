import HadamardDifference
open scoped BigOperators
open Polynomial
namespace HadamardMulti
noncomputable section
universe u
variable {K:Type u} {r:Nat} [Field K]
def Tensor (K:Type u) (r d:Nat) : Nat→Type u
  | 0=>K
  | t+1=>Fin r→Fin d→Tensor K r d t
def active {d:Nat} : (t:Nat)→Tensor K r d t→Prop
  | 0,c=>(show K from c)≠0
  | t+1,c=>∃ i j,active t (c i j)
def evaluate (root:Fin r→K) {d:Nat} : (t:Nat)→Tensor K r d t→(Fin t→Nat)→K
  | 0,c,_=>c
  | t+1,c,n=>∑i, (∑ j:Fin d,evaluate root t (c i j) (Fin.tail n)*(n 0:K)^j.val)*root i^(n 0)
def slicePoly (root:Fin r→K) {d t:Nat} (c:Tensor K r d (t+1)) (y:Fin t→Nat) (i:Fin r) : Polynomial K :=
  ∑ j:Fin d, monomial j.val (evaluate root t (c i j) y)
theorem slice_coeff (root:Fin r→K) {d t:Nat} (c:Tensor K r d (t+1)) (y:Fin t→Nat) (i:Fin r) (j:Fin d) :
    (slicePoly root c y i).coeff j.val=evaluate root t (c i j) y := by
  classical
  unfold slicePoly
  rw [finset_sum_coeff]
  simp only [coeff_monomial]
  rw [Finset.sum_eq_single j]
  · simp
  · intro k hk hne
    exact if_neg (fun h=>hne (Fin.ext h))
  · simp
theorem slice_degree (root:Fin r→K) {d t:Nat} (c:Tensor K r d (t+1)) (y:Fin t→Nat) (i:Fin r) :
    (slicePoly root c y i).natDegree≤d-1 := by
  classical
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro n hn
  unfold slicePoly
  rw [finset_sum_coeff]
  apply Finset.sum_eq_zero
  intro j hj
  rw [coeff_monomial,if_neg]
  have h:=j.isLt
  omega
theorem slice_order (root:Fin r→K) {d t:Nat} (c:Tensor K r d (t+1)) (y:Fin t→Nat) :
    HadamardDifference.order Finset.univ (slicePoly root c y)≤r*d := by
  classical
  unfold HadamardDifference.order
  calc (∑i,HadamardDifference.weight (slicePoly root c y i))≤∑_i:Fin r,d := by
        apply Finset.sum_le_sum
        intro i hi
        by_cases h:slicePoly root c y i=0
        · simp [HadamardDifference.weight,h]
        · simp [HadamardDifference.weight,h]
          have hdeg:=slice_degree root c y i
          by_cases hd:d=0
          · subst d; simp [slicePoly] at h
          · omega
       _=r*d := by simp
theorem slice_eval (root:Fin r→K) {d t:Nat} (c:Tensor K r d (t+1)) (y:Fin t→Nat) (x:Nat) :
    evaluate root (t+1) c (Fin.cons x y)=HadamardDifference.series Finset.univ root (slicePoly root c y) x := by
  unfold evaluate HadamardDifference.series slicePoly
  simp only [Fin.cons_zero,show Fin.tail (Fin.cons (α:=fun _ : Fin (t+1)=>Nat) x y)=y by funext j; rfl,eval_finset_sum,eval_monomial]
theorem slice_nonzero (root:Fin r→K) {d t:Nat} (c:Tensor K r d (t+1)) (y:Fin t→Nat) {i:Fin r} {j:Fin d}
    (h:evaluate root t (c i j) y≠0) : slicePoly root c y i≠0 := by
  intro he
  apply h
  rw [←slice_coeff root c y i j,he,coeff_zero]
def countBox (t N:Nat) (p:(Fin t→Fin N)→Prop) : Nat := by
  classical exact (Finset.univ.filter p).card
def sliceCount {t N:Nat} (p:(Fin (t+1)→Fin N)→Prop) (y:Fin t→Fin N) : Nat := by
  classical exact (Finset.univ.filter (fun x:Fin N=>p (Fin.cons x y))).card
theorem countBox_slices {t N:Nat} (p:(Fin (t+1)→Fin N)→Prop) :
    countBox (t+1) N p=∑y:Fin t→Fin N,sliceCount p y := by
  classical
  unfold countBox sliceCount
  have hmaps:Set.MapsTo (Fin.tail (α:=fun _ : Fin (t+1)=>Fin N))
      (Finset.univ.filter p : Set (Fin (t+1)→Fin N))
      (↑(Finset.univ:Finset (Fin t→Fin N))) := by intro x hx; simp
  rw [Finset.card_eq_sum_card_fiberwise hmaps]
  apply Finset.sum_congr rfl
  intro y hy
  let Z := (Finset.univ.filter p).filter (fun n:Fin (t+1)→Fin N=>Fin.tail n=y)
  change Z.card = _
  have himg:Z.image (fun n=>n 0)=Finset.univ.filter (fun x:Fin N=>p (Fin.cons x y)) := by
    ext x
    constructor
    · intro hx
      obtain ⟨n,hn,hx'⟩:=Finset.mem_image.mp hx
      simp [Z] at hn
      simp only [Finset.mem_filter,Finset.mem_univ,true_and]
      rw [←hx',←hn.2,Fin.cons_self_tail]
      exact hn.1
    · intro hx
      refine Finset.mem_image.mpr ⟨Fin.cons x y,?_,Fin.cons_zero _ _⟩
      simp [Z] at hx ⊢
      exact hx
  rw [←himg,Finset.card_image_iff.mpr]
  intro x hx y' hy' he
  have h1:Fin.tail x=y := by simpa [Z] using (Finset.mem_filter.mp hx).2
  have h2:Fin.tail y'=y := by simpa [Z] using (Finset.mem_filter.mp hy').2
  change x 0=y' 0 at he
  rw [←Fin.cons_self_tail x,←Fin.cons_self_tail y',h1,h2,he]
theorem countBox_le (t N:Nat) (p:(Fin t→Fin N)→Prop) :
    countBox t N p≤N^t := by
  classical
  unfold countBox
  calc (Finset.univ.filter p).card≤(Finset.univ : Finset (Fin t→Fin N)).card :=
        Finset.card_le_card (Finset.filter_subset _ _)
      _=N^t := by simp
theorem sliceCount_le {t N:Nat} (p:(Fin (t+1)→Fin N)→Prop) (y:Fin t→Fin N) :
    sliceCount p y≤N := by
  classical
  unfold sliceCount
  exact (Finset.card_le_card (Finset.filter_subset _ _)).trans (by simp)
theorem slicing_budget {t N:Nat} (p:(Fin (t+1)→Fin N)→Prop) (bad:(Fin t→Fin N)→Prop)
    (B C:Nat) (hb:countBox t N bad≤B) (hg:∀y,¬bad y→sliceCount p y≤C) :
    countBox (t+1) N p≤N*B+N^t*C := by
  classical
  rw [countBox_slices]
  calc (∑y:Fin t→Fin N,sliceCount p y)≤∑y:Fin t→Fin N,((if bad y then N else 0)+C) := by
        apply Finset.sum_le_sum
        intro y hy
        split
        · exact (sliceCount_le p y).trans (Nat.le_add_right _ _)
        · simpa using hg y (by assumption)
       _=N*countBox t N bad+N^t*C := by
         rw [Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fun]
         congr 1
         · unfold countBox
           rw [Finset.card_filter,Finset.mul_sum]
           apply Finset.sum_congr rfl
           intro y hy
           split <;> simp
         · simp
       _≤N*B+N^t*C := Nat.add_le_add_right (Nat.mul_le_mul_left _ hb) _
theorem slicing_budget_weighted {t N:Nat} (p:(Fin (t+1)→Fin N)→Prop) (bad:(Fin t→Fin N)→Prop)
    (B C M:Nat) (hb:countBox t N bad*M≤B) (hg:∀y,¬bad y→sliceCount p y*M≤C) :
    countBox (t+1) N p*M≤N*B+N^t*C := by
  classical
  rw [countBox_slices,Finset.sum_mul]
  calc (∑y:Fin t→Fin N,sliceCount p y*M)≤∑y:Fin t→Fin N,((if bad y then N*M else 0)+C) := by
        apply Finset.sum_le_sum
        intro y hy
        split
        · exact (Nat.mul_le_mul_right M (sliceCount_le p y)).trans (Nat.le_add_right _ _)
        · simpa using hg y (by assumption)
      _=N*(countBox t N bad*M)+N^t*C := by
        rw [Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fun]
        congr 1
        · unfold countBox
          rw [Finset.card_filter,mul_comm (∑i:Fin t→Fin N,if bad i then 1 else 0) M,←mul_assoc,Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro y hy
          split <;> simp
        · simp
      _≤N*B+N^t*C := Nat.add_le_add_right (Nat.mul_le_mul_left _ hb) _
def zeros (root:Fin r→K) {d t:Nat} (c:Tensor K r d t) (N:Nat) : Nat :=
  countBox t N (fun n=>evaluate root t c (fun j=>(n j).val)=0)
theorem zero_slice_bound [CharZero K] (root:Fin r→K)
    (hr:∀i,root i≠0) (hnd:∀i j,i≠j → ∀ k:Nat,0<k → root i^k≠root j^k)
    {d t:Nat} (c:Tensor K r d (t+1)) {N M:Nat} (hM:1≤M) (hN:M^(2^(r*d))≤N)
    (y:Fin t→Fin N) (i:Fin r) (j:Fin d)
    (h:evaluate root t (c i j) (fun k=>(y k).val)≠0) :
    sliceCount (fun n=>evaluate root (t+1) c (fun k=>(n k).val)=0) y*M≤4*(r*d)*N := by
  classical
  let p:Fin N→Prop:=fun x=>evaluate root (t+1) c (fun k=>(Fin.cons (α:=fun _ : Fin (t+1)=>Fin N) x y k).val)=0
  let Z:Finset Nat := (Finset.univ.filter p).image Fin.val
  have hcard:Z.card=sliceCount (fun n=>evaluate root (t+1) c (fun k=>(n k).val)=0) y := by
    unfold Z sliceCount p
    exact Finset.card_image_of_injective _ Fin.val_injective
  have hz:∀ n∈Z,0≤n∧n<0+N := by
    intro n hn
    obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp hn
    simp [x.isLt]
  have hz0:∀n∈Z,HadamardDifference.series Finset.univ root (slicePoly root c (fun k=>(y k).val)) n=0 := by
    intro n hn
    obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp hn
    have hh:= (Finset.mem_filter.mp hx).2
    unfold p at hh
    rw [←slice_eval]
    convert hh using 2
    funext k
    refine Fin.cases ?_ (fun j=>?_) k <;> rfl
  have hactive:∃i∈(Finset.univ:Finset (Fin r)),slicePoly root c (fun k=>(y k).val) i≠0 :=
    ⟨i,Finset.mem_univ _,slice_nonzero root c _ h⟩
  have hB:=HadamardDifference.uniform_zero_bound Finset.univ root (slicePoly root c (fun k=>(y k).val)) (r*d)
    (fun i _=>hr i) (fun i _ j _ h=>hnd i j h) (slice_order root c _) hactive Z 0 N M hM hN hz hz0
  rwa [hcard] at hB
theorem multivariate_zero_bound [CharZero K] (root:Fin r→K)
    (hr:∀i,root i≠0) (hnd:∀i j,i≠j → ∀ k:Nat,0<k → root i^k≠root j^k)
    {d:Nat} (t:Nat) (c:Tensor K r d t) (hc:active t c)
    (N M:Nat) (hM:1≤M) (hN:M^(2^(r*d))≤N) :
    zeros root c N*M≤4*(r*d)*t*N^t := by
  classical
  induction t with
  | zero=>
    have h0:zeros root c N=0 := by
      unfold zeros countBox
      have hc':(show K from c)≠0 := hc
      simp [evaluate,hc']
    rw [h0]; simp
  | succ t ih=>
    obtain ⟨i,j,hact⟩:=hc
    let p: (Fin (t+1)→Fin N)→Prop:=fun n=>evaluate root (t+1) c (fun k=>(n k).val)=0
    let bad:(Fin t→Fin N)→Prop:=fun n=>evaluate root t (c i j) (fun k=>(n k).val)=0
    have hb:countBox t N bad*M≤4*(r*d)*t*N^t := ih (c i j) hact
    have hg:∀y,¬bad y→sliceCount p y*M≤4*(r*d)*N := by
      intro y hy
      exact zero_slice_bound root hr hnd c hM hN y i j hy
    have hh:=slicing_budget_weighted p bad (4*(r*d)*t*N^t) (4*(r*d)*N) M hb hg
    change countBox (t+1) N p*M≤_
    calc countBox (t+1) N p*M≤N*(4*(r*d)*t*N^t)+N^t*(4*(r*d)*N) := hh
      _=4*(r*d)*(t+1)*N^(t+1) := by rw [pow_succ]; ring
theorem multivariate_zero_density [CharZero K] (root:Fin r→K)
    (hr:∀i,root i≠0) (hnd:∀i j,i≠j → ∀ k:Nat,0<k → root i^k≠root j^k)
    {d:Nat} (t:Nat) (ε:ℝ) (he:0<ε) :
    ∃N₀:Nat,∀c:Tensor K r d t,active t c→∀N≥N₀,(zeros root c N:ℝ)≤ε*(N:ℝ)^t := by
  let M:Nat:=⌈4*(r:ℝ)*d*t/ε⌉₊+1
  have hm:1≤M := by dsimp [M]; omega
  have hm':4*(r:ℝ)*d*t≤ε*M := by
    have h:=Nat.le_ceil (4*(r:ℝ)*d*t/ε)
    have hM:4*(r:ℝ)*d*t/ε≤M := by dsimp [M]; push_cast; linarith
    simpa [mul_comm] using (div_le_iff₀ he).mp hM
  refine ⟨M^(2^(r*d)),?_⟩
  intro c hc N hN
  have h:=multivariate_zero_bound root hr hnd t c hc N M hm hN
  have h1:(zeros root c N:ℝ)*M≤4*(r:ℝ)*d*t*(N:ℝ)^t := by
    exact_mod_cast (show zeros root c N*M≤4*r*d*t*N^t by simpa only [Nat.mul_assoc] using h)
  have h2:=mul_le_mul_of_nonneg_right hm' (by positivity : (0:ℝ)≤(N:ℝ)^t)
  have hMpos:(0:ℝ)<M := by exact_mod_cast hm
  exact le_of_mul_le_mul_right (by nlinarith : (zeros root c N:ℝ)*M≤(ε*(N:ℝ)^t)*M) hMpos
end
end HadamardMulti

#print axioms HadamardMulti.slice_coeff
#print axioms HadamardMulti.slice_degree
#print axioms HadamardMulti.slice_order
#print axioms HadamardMulti.slice_eval
#print axioms HadamardMulti.slice_nonzero
#print axioms HadamardMulti.countBox_slices
#print axioms HadamardMulti.countBox_le
#print axioms HadamardMulti.sliceCount_le
#print axioms HadamardMulti.slicing_budget
#print axioms HadamardMulti.slicing_budget_weighted
#print axioms HadamardMulti.zero_slice_bound
#print axioms HadamardMulti.multivariate_zero_bound
#print axioms HadamardMulti.multivariate_zero_density
