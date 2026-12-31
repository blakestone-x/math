import JacobiProjective
open scoped BigOperators
open ProjectiveTiling ProjectiveGlue JacobiProjective GaussBounds
namespace HamiltonLarge
noncomputable section
variable {F K : Type*} [Field F] [Field K] [Algebra K F] [Fintype F] [Fintype K]

def hyperplaneFiber (χ:MulChar F ℂ) (c:F) (π:F→ₗ[K] K) : Finset F := by
  classical exact Finset.univ.filter (fun x:F=>π x=0 ∧ x≠0 ∧ χ x=χ c)

theorem hyperplane_count {p:ℕ} [Fact p.Prime] [Module (ZMod p) K] [Module (ZMod p) F]
    [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F] (χ:MulChar F ℂ) (k:ℕ) (hk:0<k) (hpow:χ^k=1)
    (hex:∀ j:Fin k,(j:ℕ)≠0→χ^(j:ℕ)≠1) (c:F) (hc:c≠0)
    (π:F→ₗ[K] K) (hsurj:Function.Surjective π) :
    ((hyperplaneFiber χ c π).card:ℝ)
      ≤ ((Fintype.card K:ℝ)^(Module.finrank K F-1))/(k:ℝ)+Real.sqrt (Fintype.card F) := by
  classical
  let W := π.ker
  let Wp := W.restrictScalars (ZMod p)
  letI : Module.Finite (ZMod p) (F ⧸ Wp) := Module.Finite.of_finite
  let eQ := (Module.finBasis (ZMod p) (F ⧸ Wp)).equivFun
  let ρ := (eQ.toLinearMap.comp Wp.mkQ).toAddMonoidHom
  have hρsurj : Function.Surjective ρ := eQ.surjective.comp Wp.mkQ_surjective
  have hρker : ∀ x:F,ρ x=0 ↔ π x=0 := by
    intro x
    change eQ (Wp.mkQ x)=0 ↔ x∈Wp
    rw [←eQ.map_zero,eQ.injective.eq_iff,←LinearMap.mem_ker,Wp.ker_mkQ]
  have hcardW : Fintype.card ρ.ker = (Fintype.card K)^(Module.finrank K F-1) := by
    let e : ρ.ker ≃ W :=
      {toFun:=fun x=>⟨x,(hρker x).mp x.property⟩
       invFun:=fun x=>⟨x,(hρker x).mpr x.property⟩
       left_inv:=fun x=>Subtype.ext rfl
       right_inv:=fun x=>Subtype.ext rfl}
    rw [Fintype.card_congr e,Module.card_eq_pow_finrank (K:=K) (V:=W)]
    congr 1
    have hrank := π.finrank_range_add_finrank_ker
    rw [LinearMap.range_eq_top.mpr hsurj,finrank_top,Module.finrank_self] at hrank
    change Module.finrank K π.ker = _
    omega
  have he : hyperplaneFiber χ c π=cosetFiber χ c ρ 0 := by
    ext x
    simp [hyperplaneFiber,cosetFiber,fiber,hρker]
  rw [he,←Nat.cast_pow,←hcardW]
  have hb := (abs_le.mp (coset_density_bound_zero (FourierTriple.primeDual p _) χ k hk hpow hex c hc ρ)).2
  have hh := Finset.card_le_card (Finset.erase_subset 0 (fiber ρ 0))
  rw [fiber_card_eq_kernel ρ hρsurj 0] at hh
  have hkle : ((k-1:ℕ):ℝ)≤k := by exact_mod_cast Nat.sub_le k 1
  have hkR : (0:ℝ)<k := by exact_mod_cast hk
  have hb' : (k:ℝ)*(cosetFiber χ c ρ 0).card≤Fintype.card ρ.ker+(k:ℝ)*Real.sqrt (Fintype.card F) := by
    nlinarith [show (((fiber ρ 0).erase 0).card:ℝ)≤Fintype.card ρ.ker by exact_mod_cast hh,
       mul_le_mul_of_nonneg_right hkle (Real.sqrt_nonneg (Fintype.card F:ℝ))]
  have hX : ((cosetFiber χ c ρ 0).card:ℝ)-Real.sqrt (Fintype.card F) ≤ (Fintype.card ρ.ker:ℝ)/(k:ℝ) := by
    rw [le_div_iff₀ hkR]
    nlinarith
  linarith
#print axioms hyperplaneFiber
#print axioms hyperplane_count
theorem hamilton_partition {p r:ℕ} [Fact p.Prime] [Module (ZMod p) K] [Module (ZMod p) F]
    [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F]
    (hn : Module.finrank K F=r+2)
    (hd:(r+3)∣Nat.card (ProjectivePoint K F))
    (hbig : (Fintype.card F-1)^2 > Fintype.card F*(r+3)^2)
    (hthreshold : (Fintype.card F:ℝ)-1>
      ((r+2:ℕ):ℝ)*(Fintype.card K:ℝ)^(r+1)+
      ((r+2:ℕ):ℝ)*((r+3:ℕ):ℝ)*Real.sqrt (Fintype.card F)) :
    hasProjectiveCircuitPartition K F (r+3) := by
  classical
  let k := r+3
  let n := r+2
  have hk:0<k := by omega
  obtain ⟨χ,c,hpow,hex,htriv,hbij⟩ := quotient_character (scalarSubgroup K F) k hk hd
  let H := characterKernel χ
  letI : Fintype H := Fintype.ofFinite _
  have hcard : Fintype.card H*k=Fintype.card F-1 := by
    rw [←Nat.card_eq_fintype_card]
    exact characterKernel_card χ k hk hpow hex
  have hHbig : Fintype.card F < Fintype.card H ^ 2 := by
    change (Fintype.card F-1)^2 > Fintype.card F*k^2 at hbig
    rw [←hcard,mul_pow] at hbig
    nlinarith [pow_pos hk 2]
  have hHone : (1:F)∈H := ⟨one_ne_zero,χ.map_one⟩
  have hHmul : ∀ a∈H,∀ b∈H,a*b∈H := by
    rintro a ⟨ha,ha'⟩ b ⟨hb,hb'⟩
    exact ⟨mul_ne_zero ha hb,by rw [map_mul,ha',hb',mul_one]⟩
  let c' : Fin n→F := fun i=>c i.succ
  have hc' : ∀ i,c' i≠0 := fun i => (c i.succ).ne_zero
  obtain ⟨b,hb,hbc⟩ := Rainbow.coset_rainbow (K:=K) H hHone hHmul hHbig n c' hc' (by omega)
  have hbc' : ∀ i,b i≠0 ∧ χ (b i)=χ (c' i) := by
    intro i
    obtain ⟨v,⟨hv,hv'⟩,he⟩ := hbc i
    rw [he]
    exact ⟨mul_ne_zero (hc' i) hv,by rw [map_mul,hv',mul_one]⟩
  let B : Module.Basis (Fin n) K F := Module.Basis.mk hb
    (hb.span_eq_top_of_card_eq_finrank (by simpa [n] using hn.symm)).ge
  have hB : ∀ i,B i=b i := fun i=>Module.Basis.mk_apply _ _ i
  let U := Finset.univ.filter (fun z:F=>z≠0 ∧ χ z=χ (c 0:F))
  have hUcard : U.card=Fintype.card H := by
    let e : H ≃ U :=
      {toFun:=fun x=>⟨(c 0:F)*x,by
        have hx:x.val≠0 ∧ χ x.val=1 := x.property
        simp only [U,Finset.mem_filter,Finset.mem_univ,true_and,map_mul,hx.2,mul_one]
        exact ⟨mul_ne_zero (c 0).ne_zero hx.1,trivial⟩⟩
       invFun:=fun z=>⟨(c 0:F)⁻¹*z,by
        have hz:z.val≠0 ∧ χ z.val=χ (c 0:F) := (Finset.mem_filter.mp z.property).2
        refine ⟨mul_ne_zero (inv_ne_zero (c 0).ne_zero) hz.1,?_⟩
        rw [map_mul,hz.2,←map_mul,inv_mul_cancel₀ (c 0).ne_zero,χ.map_one]⟩
       left_inv:=fun x=>Subtype.ext (by change (c 0:F)⁻¹*((c 0:F)*x.val)=x.val; field_simp)
       right_inv:=fun z=>Subtype.ext (by change (c 0:F)*((c 0:F)⁻¹*z.val)=z.val; field_simp)}
    rw [←Fintype.card_coe U,←Fintype.card_congr e]
  let V : Finset F := Finset.univ.biUnion (fun i:Fin n=>hyperplaneFiber χ (c 0:F) (B.coord i))
  have hcoord : ∀ i:Fin n,Function.Surjective (B.coord i) := by
    intro i x
    refine ⟨x • B i,?_⟩
    rw [map_smul,Module.Basis.coord_apply,Module.Basis.repr_self]
    simp
  have hVcard : (V.card:ℝ) ≤ (n:ℝ)*((Fintype.card K:ℝ)^(r+1)/(k:ℝ)+Real.sqrt (Fintype.card F)) := by
    have hnat := Finset.card_biUnion_le (s:=(Finset.univ:Finset (Fin n))) (t:=fun i=>hyperplaneFiber χ (c 0:F) (B.coord i))
    calc
      _ ≤ ∑ i:Fin n,((hyperplaneFiber χ (c 0:F) (B.coord i)).card:ℝ) := by
        exact_mod_cast hnat
      _ ≤ ∑ i:Fin n,((Fintype.card K:ℝ)^(r+1)/(k:ℝ)+Real.sqrt (Fintype.card F)) := by
        apply Finset.sum_le_sum
        intro i hi
        have hh := hyperplane_count (p:=p) χ k hk hpow hex (c 0:F) (c 0).ne_zero (B.coord i) (hcoord i)
        rwa [hn,show r+2-1=r+1 by omega] at hh
      _ = _ := by simp [nsmul_eq_mul]; ring
  have hkR : (0:ℝ)<k := by exact_mod_cast hk
  have hUreal : (k:ℝ)*U.card=(Fintype.card F:ℝ)-1 := by
    rw [hUcard,mul_comm]
    have h1 : 1≤Fintype.card F := by have := Fintype.one_lt_card (α:=F); omega
    have h := congrArg (fun t:ℕ=>(t:ℝ)) hcard
    simpa [Nat.cast_mul,Nat.cast_sub h1] using h
  have hlt : V.card<U.card := by
    have hp := mul_le_mul_of_nonneg_left hVcard hkR.le
    rw [←mul_assoc, mul_add] at hp
    have he : (k:ℝ)*n*((Fintype.card K:ℝ)^(r+1)/k)=(n:ℝ)*(Fintype.card K:ℝ)^(r+1) := by field_simp
    rw [he] at hp
    have hth : (Fintype.card F:ℝ)-1>(n:ℝ)*(Fintype.card K:ℝ)^(r+1)+(k:ℝ)*n*Real.sqrt (Fintype.card F) := by
      convert hthreshold using 1; ring
    by_contra! hh
    have hhR : (U.card:ℝ)≤V.card := by exact_mod_cast hh
    nlinarith [mul_le_mul_of_nonneg_left hhR hkR.le]
  obtain ⟨z,hz,hzV⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  have hz' : z≠0 ∧ χ z=χ (c 0:F) := (Finset.mem_filter.mp hz).2
  have hzcoord : ∀ i,(B.coord i) z≠0 := by
    intro i hi
    apply hzV
    refine Finset.mem_biUnion.mpr ⟨i,Finset.mem_univ i,?_⟩
    simp [hyperplaneFiber,hz'.1,hz'.2]
    exact hi
  let v : Fin n→F := fun i=>-((B.coord i) z) • b i
  have hv : LinearIndependent K v := by
    let w : Fin n→Kˣ := fun i=>Units.mk0 (-((B.coord i) z)) (neg_ne_zero.mpr (hzcoord i))
    exact hb.units_smul w
  have hvval : ∀ i,v i≠0 ∧ χ (v i)=χ (c' i) := by
    intro i
    let a : Kˣ := Units.mk0 (-((B.coord i) z)) (neg_ne_zero.mpr (hzcoord i))
    have ha : Units.map (algebraMap K F).toMonoidHom a ∈ (MulChar.equivToUnitHom χ).ker := htriv ⟨a,rfl⟩
    have haχ : χ (algebraMap K F (-((B.coord i) z)))=1 := congrArg Units.val ha
    rw [show v i=algebraMap K F (-((B.coord i) z))*b i by simp [v,Algebra.smul_def],map_mul,haχ,one_mul]
    exact ⟨mul_ne_zero (by simpa using (algebraMap K F).injective.ne (neg_ne_zero.mpr (hzcoord i))) (hbc' i).1,(hbc' i).2⟩
  have hzsum : z=-(∑ i,v i) := by
    simp only [v,neg_smul,Finset.sum_neg_distrib,neg_neg]
    simp_rw [Module.Basis.coord_apply,←hB]
    exact (B.sum_repr z).symm
  let d : Fin k→Fˣ := Fin.cons (Units.mk0 z hz'.1) (fun i=>Units.mk0 (v i) (hvval i).1)
  have hdval : ∀ i,χ (d i:F)=χ (c i:F) := by
    intro i
    refine Fin.cases ?_ (fun j=> ?_) i
    · exact hz'.2
    · exact (hvval j).2
  apply partition_of_character_circuit k χ c d htriv hbij hdval
  intro a
  have hsplit : (∑ i:Fin k,a i • (d i:F)) = a 0 • z+(∑ i:Fin n,a i.succ • v i) := by
    rw [Fin.sum_univ_succ]
    rfl
  rw [hsplit,hzsum,smul_neg,Finset.smul_sum]
  rw [add_comm,←sub_eq_add_neg,←Finset.sum_sub_distrib]
  simp_rw [←sub_smul]
  rw [Fintype.linearIndependent_iff] at hv
  constructor
  · intro hzero i l
    have H : ∀ i:Fin k,a i=a 0 := by
      intro i
      refine Fin.cases rfl (fun j=> ?_) i
      exact sub_eq_zero.mp (hv _ hzero j)
    exact (H i).trans (H l).symm
  · intro h
    have hh : ∀ i:Fin n,a i.succ=a 0 := fun i=>h i.succ 0
    simp [hh]
#print axioms hamilton_partition
theorem hamilton_large_q_iff {p r:ℕ} [Fact p.Prime] [Module (ZMod p) K] [Module (ZMod p) F]
    [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F]
    (hn : Module.finrank K F=r+2) (hr:2≤r)
    (hq : 2*Module.finrank K F≤Fintype.card K) :
    hasProjectiveCircuitPartition K F (r+3) ↔
      (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)) := by
  classical
  rw [←point_card (K:=K) (F:=F)]
  refine ⟨fun h=>(partition_necessary h).1,?_⟩
  intro hd
  let n:=r+2
  let k:=r+3
  let q:=Fintype.card K
  let Q:=Fintype.card F
  have hQeq : Q=q^n := by
    change Fintype.card F = Fintype.card K^(r+2)
    rw [←hn]
    exact Module.card_eq_pow_finrank (K:=K)
  have hq2 : 2*n≤q := by omega
  have hqR : (2:ℝ)*n≤q := by exact_mod_cast hq2
  have hn4 : (4:ℝ)≤n := by exact_mod_cast (show 4≤n by omega)
  have hnR : (0:ℝ)<n := by linarith
  have hkR : (k:ℝ)=(n:ℝ)+1 := by dsimp [k,n]; push_cast; ring
  have hq1 : (1:ℝ)≤q := by linarith
  have hQR : (Q:ℝ)=(q:ℝ)^n := by exact_mod_cast hQeq
  have hQpos : (0:ℝ)<Q := by positivity
  have hs : (Real.sqrt (Q:ℝ))^2=(Q:ℝ) := Real.sq_sqrt hQpos.le
  have hspos : 0<Real.sqrt (Q:ℝ) := Real.sqrt_pos.2 hQpos
  have hsq : (4:ℝ)*(n:ℝ)^2≤(q:ℝ)^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hqR) (show 0≤(q:ℝ)+2*n by linarith)]
  have hqQ : (q:ℝ)^4≤Q := by
    rw [hQR]
    exact pow_le_pow_right₀ hq1 (by omega)
  have hqS : (q:ℝ)^2 ≤ Real.sqrt (Q:ℝ) := by
    have hh := Real.sqrt_le_sqrt hqQ
    rw [show (q:ℝ)^4=((q:ℝ)^2)^2 by ring,Real.sqrt_sq_eq_abs,abs_of_nonneg (sq_nonneg _)] at hh
    exact hh
  have hS : 4*(n:ℝ)^2≤Real.sqrt (Q:ℝ) := hsq.trans hqS
  have hW : (q:ℝ)^(r+1)*(q:ℝ)=Q := by
    rw [hQR]
    rw [←pow_succ]
  have hW0 : (0:ℝ)≤(q:ℝ)^(r+1) := by positivity
  have hWn : (n:ℝ)*(q:ℝ)^(r+1)≤(Q:ℝ)/2 := by
    nlinarith [mul_le_mul_of_nonneg_right hqR hW0]
  have hnsmall : (n:ℝ)*(n+1)≤(n:ℝ)^2*2-(n:ℝ)^2/2 := by
    nlinarith [mul_nonneg (show (0:ℝ)≤n-4 by linarith) hnR.le]
  have hgap : (n:ℝ)*(k:ℝ)+(n:ℝ)^2/2 ≤ Real.sqrt (Q:ℝ)/2 := by
    rw [hkR]
    linarith
  have hmargin : (1:ℝ)<Real.sqrt (Q:ℝ)*((n:ℝ)^2/2) := by
    have h3 : (2:ℝ)≤(n:ℝ)^2/2 := by nlinarith
    have h4 : (2:ℝ)≤Real.sqrt (Q:ℝ) := by nlinarith
    nlinarith [mul_le_mul h4 h3 (by norm_num : (0:ℝ)≤2) hspos.le]
  have ht : (Q:ℝ)-1>(n:ℝ)*(q:ℝ)^(r+1)+(n:ℝ)*(k:ℝ)*Real.sqrt (Q:ℝ) := by
    nlinarith [mul_le_mul_of_nonneg_right hgap hspos.le]
  have hS2k : 2*(k:ℝ)≤Real.sqrt (Q:ℝ) := by
    rw [hkR]
    nlinarith
  have hQ2 : (2:ℝ)<Q := by nlinarith
  have hprod : Real.sqrt (Q:ℝ)*(k:ℝ)<(Q:ℝ)-1 := by
    nlinarith [mul_le_mul_of_nonneg_left hS2k hspos.le]
  have hbb : (Q:ℝ)*(k:ℝ)^2<((Q:ℝ)-1)^2 := by
    rw [show (Q:ℝ)*(k:ℝ)^2=(Real.sqrt (Q:ℝ)*(k:ℝ))^2 by rw [mul_pow,hs]]
    have h0 : 0≤Real.sqrt (Q:ℝ)*(k:ℝ) := by positivity
    nlinarith [mul_pos (sub_pos.mpr hprod) (show 0<(Q:ℝ)-1+Real.sqrt (Q:ℝ)*(k:ℝ) by linarith)]
  have hcast : ((Q-1:ℕ):ℝ)=(Q:ℝ)-1 := by
    rw [Nat.cast_sub (by have := Fintype.one_lt_card (α:=F); omega)]
    norm_num
  rw [←hcast] at hbb
  exact hamilton_partition (p:=p) hn hd (by exact_mod_cast hbb) ht
#print axioms hamilton_large_q_iff
end
end HamiltonLarge
