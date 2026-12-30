import BarthGamma
import Mathlib.Data.Fintype.CardEmbedding
open scoped BigOperators
namespace Barth

abbrev ActualClass (n:ℕ) (ty:Multiset ℕ) := {g:Equiv.Perm (Fin n) // g.cycleType=ty}

theorem actual_class_card (n:ℕ) (ty:Multiset ℕ) :
    Fintype.card (ActualClass n ty)=classCount n ty := by
  rw [Fintype.card_subtype]
  rfl

def conjClass {n:ℕ} {ty:Multiset ℕ} (s:Equiv.Perm (Fin n)) :
    ActualClass n ty ≃ ActualClass n ty where
  toFun g:=⟨s*g.val*s⁻¹,Equiv.Perm.cycleType_conj.trans g.prop⟩
  invFun g:=⟨s⁻¹*g.val*s,by
    have hh:=Equiv.Perm.cycleType_conj (σ:=g.val) (τ:=s⁻¹)
    simpa using hh.trans g.prop⟩
  left_inv g:=by apply Subtype.ext; simp [mul_assoc]
  right_inv g:=by apply Subtype.ext; simp [mul_assoc]

theorem conjClass_arrow {n:ℕ} {ty:Multiset ℕ} (s:Equiv.Perm (Fin n))
    (g:ActualClass n ty) (a b:Fin n) :
    (conjClass s g).val (s a)=s b ↔ g.val a=b := by
  change (s*g.val*s⁻¹) (s a)=s b ↔ _
  simp [Equiv.Perm.mul_apply,Equiv.Perm.inv_def]

def firstMap {n:ℕ} {ty:Multiset ℕ} (h:DerangementType n ty)
    (a:Fin n) (g:ActualClass n ty) : {b:Fin n // b≠a} :=
  ⟨g.val a,class_nonfixed h g.prop a⟩

def firstFiberEquiv {n:ℕ} {ty:Multiset ℕ} (h:DerangementType n ty)
    (a:Fin n) (b c:{b:Fin n // b≠a}) :
    {g // firstMap h a g=b} ≃ {g // firstMap h a g=c} := by
  let s:=Equiv.swap b.val c.val
  have hsa:s a=a:=Equiv.swap_apply_of_ne_of_ne b.prop.symm c.prop.symm
  have hsb:s b.val=c.val:=Equiv.swap_apply_left _ _
  refine ⟨fun g=>⟨conjClass s g.val,?_⟩,fun g=>⟨(conjClass s).symm g.val,?_⟩,?_,?_⟩
  · apply Subtype.ext
    change (conjClass s g.val).val a=c.val
    have hh:=(conjClass_arrow s g.val a b.val).2 (congrArg Subtype.val g.prop)
    simpa only [hsa,hsb] using hh
  · apply Subtype.ext
    change ((conjClass s).symm g.val).val a=b.val
    apply (conjClass_arrow s ((conjClass s).symm g.val) a b.val).1
    rw [hsa,hsb,Equiv.apply_symm_apply]
    exact congrArg Subtype.val g.prop
  · intro g
    apply Subtype.ext
    exact Equiv.symm_apply_apply _ _
  · intro g
    apply Subtype.ext
    exact Equiv.apply_symm_apply _ _

theorem class_first_count {n:ℕ} {ty:Multiset ℕ} (h:DerangementType n ty)
    (hn:2≤n) : ∃ N:ℕ,classCount n ty=(n-1)*N := by
  let a:Fin n:=⟨0,by omega⟩
  let b:{b:Fin n // b≠a}:=⟨⟨1,by omega⟩,by intro he; have hh:=congrArg Fin.val he; contradiction⟩
  let N:=Fintype.card {g // firstMap h a g=b}
  refine ⟨N,?_⟩
  have hcard:Fintype.card {b:Fin n // b≠a}=n-1:=by
    rw [Fintype.card_subtype_compl (·=a),Fintype.card_fin,Fintype.card_subtype_eq]
  calc
    classCount n ty = Fintype.card (ActualClass n ty):=(actual_class_card _ _).symm
    _ = Fintype.card ((b:{b:Fin n // b≠a}) × {g // firstMap h a g=b}):=
      (Fintype.card_congr (Equiv.sigmaFiberEquiv (firstMap h a))).symm
    _ = ∑ c:{b:Fin n // b≠a},N := by
      rw [Fintype.card_sigma]
      apply Finset.sum_congr rfl
      intro c hc
      exact Fintype.card_congr (firstFiberEquiv h a c b)
    _ = (n-1)*N:=by simp [hcard]

section TwoCycles
variable {n:ℕ}

abbrev TwoFactor (g:Equiv.Perm (Fin n)) :=
  {c:g.cycleFactorsFinset // (c.val:Equiv.Perm (Fin n)).support.card=2}

abbrev TwoVertices (g:Equiv.Perm (Fin n)) := {x:Fin n // g (g x)=x}

theorem cycleOf_card_two (g:Equiv.Perm (Fin n)) (x:Fin n)
    (hx:g x≠x) (h:g (g x)=x) : (g.cycleOf x).support.card=2 := by
  have hmem:x∈(g.cycleOf x).support:=by
    rw [Equiv.Perm.mem_support,Equiv.Perm.cycleOf_apply_self]
    exact hx
  have hp:(g^2) x=x:=by rwa [pow_two,Equiv.Perm.mul_apply]
  have hd: (g.cycleOf x).support.card∣2:=
    ((g.isCycleOn_support_cycleOf x).pow_apply_eq hmem).1 hp
  have hl:= (Equiv.Perm.isCycle_cycleOf g hx).two_le_card_support
  have hu:=Nat.le_of_dvd (by decide : 0<2) hd
  omega

def twoVertexFactorMap (g:Equiv.Perm (Fin n)) (hg:∀ x,g x≠x) :
    TwoVertices g → (c:TwoFactor g) × {x:Fin n // x∈c.val.val.support} :=
  fun x=> ⟨⟨⟨g.cycleOf x.val,Equiv.Perm.cycleOf_mem_cycleFactorsFinset_iff.2
      (Equiv.Perm.mem_support.2 (hg _))⟩,cycleOf_card_two g _ (hg _) x.prop⟩,
    ⟨x.val,by rw [Equiv.Perm.mem_support,Equiv.Perm.cycleOf_apply_self]; exact hg _⟩⟩

def factorTwoVertexMap (g:Equiv.Perm (Fin n)) :
    ((c:TwoFactor g) × {x:Fin n // x∈c.val.val.support}) → TwoVertices g :=
  fun z=>⟨z.2.val,by
    have he: (g^2) z.2.val=z.2.val :=
      ((Equiv.Perm.isCycleOn_support_of_mem_cycleFactorsFinset z.1.val.prop).pow_apply_eq z.2.prop).2
        (by rw [z.1.prop])
    rwa [pow_two,Equiv.Perm.mul_apply] at he⟩

theorem sigma_subtype_ext {A B:Type*} {P:A→B→Prop}
    {u v:(a:A) × {b:B // P a b}} (h:u.1=v.1) (hv:u.2.val=v.2.val) : u=v := by
  cases u
  cases v
  cases h
  congr 1
  exact Subtype.ext hv

def twoVertexFactors (g:Equiv.Perm (Fin n)) (hg:∀ x,g x≠x) :
    TwoVertices g ≃ ((c:TwoFactor g) × {x:Fin n // x∈c.val.val.support}) where
  toFun:=twoVertexFactorMap g hg
  invFun:=factorTwoVertexMap g
  left_inv x:=Subtype.ext rfl
  right_inv z:=by
    obtain ⟨c,x⟩:=z
    have he:g.cycleOf x.val=c.val.val:=
      (Equiv.Perm.cycle_is_cycleOf x.prop c.val.prop).symm
    apply sigma_subtype_ext
    · apply Subtype.ext
      apply Subtype.ext
      exact he
    · rfl

theorem actual_two_vertices_count (g:Equiv.Perm (Fin n)) (hg:∀ x,g x≠x) :
    Fintype.card (TwoVertices g)=2*g.cycleType.count 2 := by
  rw [Fintype.card_congr (twoVertexFactors g hg),Fintype.card_sigma,Equiv.Perm.CycleType.count_def]
  have hsum:(∑ c:TwoFactor g,Fintype.card {x:Fin n // x∈c.val.val.support})=
      ∑ _c:TwoFactor g,2 := by
    apply Finset.sum_congr rfl
    intro c hc
    rw [Fintype.card_coe]
    exact c.prop
  rw [hsum]
  simp [Nat.mul_comm]

end TwoCycles
section Quad
variable {n:ℕ}

abbrev Quad (g:Equiv.Perm (Fin n)) :=
  {f:Fin 4 ↪ Fin n // g (f 0)=f 1 ∧ g (f 2)=f 3}

def quadToPair (g:Equiv.Perm (Fin n)) (f:Quad g) :
    (a:Fin n) × ↥(disjointSecond g a) := by
  refine ⟨f.val 0,⟨f.val 2,?_⟩⟩
  apply (disjointSecond_iff g _ _).2
  have h0:f.val 2≠f.val 0 := fun h=>by have := f.val.injective h; contradiction
  have h1:f.val 2≠f.val 1 := fun h=>by have := f.val.injective h; contradiction
  have h2:f.val 3≠f.val 0 := fun h=>by have := f.val.injective h; contradiction
  have h3:f.val 3≠f.val 1 := fun h=>by have := f.val.injective h; contradiction
  rw [f.prop.1,f.prop.2]
  exact ⟨h0,h1,h2,h3⟩

def pairToQuad (g:Equiv.Perm (Fin n)) (hg:∀ x,g x≠x)
    (x:(a:Fin n) × ↥(disjointSecond g a)) : Quad g := by
  have h:=(disjointSecond_iff g _ _).1 x.2.prop
  have h0:=h.1
  have h1:=h.2.1
  have h2:=h.2.2.1
  let f:Fin 4→Fin n:=![x.1,g x.1,x.2.val,g x.2.val]
  have hf:Function.Injective f:=by
    intro i j he
    fin_cases i <;> fin_cases j <;> simp [f] at he ⊢ <;>
      first | exact (hg _ he).elim | exact (hg _ he.symm).elim |
        exact (h0 he).elim | exact (h0 he.symm).elim |
        exact (h1 he).elim | exact (h1 he.symm).elim |
        exact (h2 he).elim | exact (h2 he.symm).elim
  exact ⟨⟨f,hf⟩,by simp [f]⟩

def quadEquivPair (g:Equiv.Perm (Fin n)) (hg:∀ x,g x≠x) :
    Quad g ≃ ((a:Fin n) × ↥(disjointSecond g a)) where
  toFun:=quadToPair g
  invFun:=pairToQuad g hg
  left_inv f:=by
    apply Subtype.ext
    ext i
    fin_cases i <;> simp [pairToQuad,quadToPair,f.prop.1,f.prop.2]
  right_inv x:=by
    apply sigma_subtype_ext <;> rfl

theorem actual_quad_card (g:Equiv.Perm (Fin n)) (hg:∀ x,g x≠x) (hn:4≤n) :
    Fintype.card (Quad g)=n*(n-3)+2*g.cycleType.count 2 := by
  rw [Fintype.card_congr (quadEquivPair g hg),Fintype.card_sigma]
  simp only [Fintype.card_coe]
  rw [disjoint_edge_pairs_count g hg (by simpa using (show 3≤n by omega)),Fintype.card_fin]
  rw [←actual_two_vertices_count g hg,Fintype.card_subtype]

abbrev QuadFiber (n:ℕ) (ty:Multiset ℕ) (f:Fin 4 ↪ Fin n) :=
  {g:ActualClass n ty // g.val (f 0)=f 1 ∧ g.val (f 2)=f 3}

theorem quadFiber_card_const (ty:Multiset ℕ) (f h:Fin 4 ↪ Fin n) :
    Fintype.card (QuadFiber n ty f)=Fintype.card (QuadFiber n ty h) := by
  obtain ⟨s,hs⟩:=Equiv.Perm.exists_extending_pair f h f.injective h.injective
  apply Fintype.card_congr
  refine ⟨fun g=>⟨conjClass s g.val,?_⟩,fun g=>⟨(conjClass s).symm g.val,?_⟩,?_,?_⟩
  · constructor
    · have hh:=(conjClass_arrow s g.val (f 0) (f 1)).2 g.prop.1
      simpa only [hs] using hh
    · have hh:=(conjClass_arrow s g.val (f 2) (f 3)).2 g.prop.2
      simpa only [hs] using hh
  · constructor
    · apply (conjClass_arrow s ((conjClass s).symm g.val) (f 0) (f 1)).1
      simpa only [hs,Equiv.apply_symm_apply] using g.prop.1
    · apply (conjClass_arrow s ((conjClass s).symm g.val) (f 2) (f 3)).1
      simpa only [hs,Equiv.apply_symm_apply] using g.prop.2
  · intro g
    apply Subtype.ext
    exact Equiv.symm_apply_apply _ _
  · intro g
    apply Subtype.ext
    exact Equiv.apply_symm_apply _ _

def quadIncidenceEquiv (n:ℕ) (ty:Multiset ℕ) :
    ((g:ActualClass n ty) × Quad g.val) ≃
    ((f:Fin 4 ↪ Fin n) × QuadFiber n ty f) where
  toFun x:=⟨x.2.val,⟨x.1,x.2.prop⟩⟩
  invFun x:=⟨x.2.val,⟨x.1,x.2.prop⟩⟩
  left_inv _:=rfl
  right_inv _:=rfl

theorem class_four_count {ty:Multiset ℕ} (h:DerangementType n ty)
    (hn:4≤n) (f:Fin 4 ↪ Fin n) :
    classCount n ty*(n*(n-3)+2*ty.count 2)=
      n*(n-1)*(n-2)*(n-3)*Fintype.card (QuadFiber n ty f) := by
  have h1:Fintype.card ((g:ActualClass n ty) × Quad g.val)=
      classCount n ty*(n*(n-3)+2*ty.count 2):=by
    rw [Fintype.card_sigma,←actual_class_card]
    have hs:(∑ g:ActualClass n ty,Fintype.card (Quad g.val)) =
      ∑ _g:ActualClass n ty,(n*(n-3)+2*ty.count 2):=by
      apply Finset.sum_congr rfl
      intro g _
      rw [actual_quad_card g.val (class_nonfixed h g.prop) hn,g.prop]
    rw [hs]
    simp
  have h2:Fintype.card ((f:Fin 4 ↪ Fin n) × QuadFiber n ty f)=
      n*(n-1)*(n-2)*(n-3)*Fintype.card (QuadFiber n ty f):=by
    rw [Fintype.card_sigma]
    have hs:(∑ v:Fin 4 ↪ Fin n,Fintype.card (QuadFiber n ty v)) =
      ∑ _v:Fin 4 ↪ Fin n,Fintype.card (QuadFiber n ty f):=by
      apply Finset.sum_congr rfl
      intro v _
      exact quadFiber_card_const ty v f
    rw [hs]
    simp [Fintype.card_embedding_eq,Nat.descFactorial_succ,Nat.descFactorial_zero]
    exact Or.inl (by ac_rfl)
  rw [←h1,←h2]
  exact Fintype.card_congr (quadIncidenceEquiv n ty)

end Quad

theorem class_count_upper_basis {n:ℕ} (hn:4≤n) {ty:Multiset ℕ}
    (h:DerangementType n ty)
    (hodd:(n:ℤ)%2≠0→Even (Fintype.card (QuadFiber n ty (Fin.castLEEmb hn)))) :
    col (classCount n ty) (ty.count 2)∈basisLattice (vStar n) (axis (indexD n)) := by
  obtain ⟨a,ha⟩:=class_first_count h (by omega)
  let N:=Fintype.card (QuadFiber n ty (Fin.castLEEmb hn))
  have hc:=class_four_count h hn (Fin.castLEEmb hn)
  have ha':(classCount n ty:ℤ)=((n:ℤ)-1)*a:=by
    have hh:=congrArg (fun z:ℕ=>(z:ℤ)) ha
    push_cast [Nat.cast_sub (by omega:1≤n)] at hh
    exact hh
  have hc': (classCount n ty:ℤ)*((n:ℤ)*((n:ℤ)-3)+2*(ty.count 2:ℤ))=
      2*halfD n*N := by
    rw [halfD_twice]
    have hh:=congrArg (fun z:ℕ=>(z:ℤ)) hc
    push_cast [Nat.cast_sub (by omega:1≤n),Nat.cast_sub (by omega:2≤n),Nat.cast_sub (by omega:3≤n)] at hh
    exact hh
  apply class_column_mem_basis_of_counts _ _ _ _ _ ha' hc'
  intro hpar
  obtain ⟨t,ht⟩:=hodd hpar
  refine ⟨t,?_⟩
  exact_mod_cast (show N=2*t by omega)

theorem actual_moment_lattice_even (n:ℕ) (hn:4≤n) (heven:(n:ℤ)%2=0) :
    momentLattice n=basisLattice (vStar n) (axis (indexD n)) := by
  apply le_antisymm _ (actual_moment_lattice_contains n hn)
  apply (AddSubgroup.closure_le _).2
  rintro z ⟨ty,h,rfl⟩
  exact class_count_upper_basis hn h (fun h=>False.elim (h heven))

section OddParity

theorem free_involution_card_even {T:Type*} [Fintype T] (f:T→T)
    (hf:Function.Involutive f) (hfree:∀ x,f x≠x) : Even (Fintype.card T) := by
  classical
  let e:=Fintype.equivFin T
  let g:Equiv.Perm (Fin (Fintype.card T)):=
    e.permCongr ⟨f,f,hf,hf⟩
  have hg:∀ x,g x≠x:=by
    intro x hx
    have he:e (f (e.symm x))=x:=hx
    have hh:e (f (e.symm x))=e (e.symm x):=he.trans (e.apply_symm_apply x).symm
    exact hfree _ (e.injective hh)
  have hg2:∀ x,g (g x)=x:=by
    intro x
    change e (f (e.symm (e (f (e.symm x)))))=x
    rw [e.symm_apply_apply,hf,e.apply_symm_apply]
  have hh:=two_cycle_vertices_count g hg
  have he: (Finset.univ.filter (fun x=>g (g x)=x))=Finset.univ :=
    Finset.filter_true_of_mem fun x _=>hg2 x
  rw [he,Finset.card_univ,Fintype.card_fin] at hh
  exact ⟨(twoCycleStarts g).card,by omega⟩

def oddSwapNat (n i:ℕ) : ℕ :=
  if i<4 then (if i<2 then i+2 else i-2)
  else if i=n-1 then i else if i%2=0 then i+1 else i-1

theorem oddSwapNat_lt (n i:ℕ) (hn:4≤n) (hodd:n%2=1) (hi:i<n) :
    oddSwapNat n i<n := by
  unfold oddSwapNat
  split <;> (try split) <;> (try split) <;> omega

theorem oddSwapNat_involutive (n i:ℕ) (hn:4≤n) (hodd:n%2=1) (hi:i<n) :
    oddSwapNat n (oddSwapNat n i)=i := by
  unfold oddSwapNat
  repeat' first | omega | split

theorem oddSwapNat_fixed_iff (n i:ℕ) (hn:4≤n) (hodd:n%2=1) (_hi:i<n) :
    oddSwapNat n i=i ↔ i=n-1 := by
  unfold oddSwapNat
  split <;> (try split) <;> (try split) <;> omega

def oddSwap (n:ℕ) (hn:4≤n) (hodd:n%2=1) : Equiv.Perm (Fin n) where
  toFun i:=⟨oddSwapNat n i.val,oddSwapNat_lt n i.val hn hodd i.isLt⟩
  invFun i:=⟨oddSwapNat n i.val,oddSwapNat_lt n i.val hn hodd i.isLt⟩
  left_inv i:=Fin.ext (oddSwapNat_involutive n i.val hn hodd i.isLt)
  right_inv i:=Fin.ext (oddSwapNat_involutive n i.val hn hodd i.isLt)

theorem oddSwap_square (n:ℕ) (hn:4≤n) (ho:n%2=1) :
    oddSwap n hn ho * oddSwap n hn ho=1 := by
  apply Equiv.ext
  intro x
  change (oddSwap n hn ho) ((oddSwap n hn ho) x)=x
  exact (oddSwap n hn ho).left_inv x

theorem oddSwap_fixed (n:ℕ) (hn:4≤n) (ho:n%2=1) (x:Fin n) :
    oddSwap n hn ho x=x ↔ x.val=n-1 := by
  constructor
  · intro hx
    exact (oddSwapNat_fixed_iff n x.val hn ho x.isLt).1 (congrArg Fin.val hx)
  · intro hx
    exact Fin.ext ((oddSwapNat_fixed_iff n x.val hn ho x.isLt).2 hx)

theorem oddSwap_quad (n:ℕ) (hn:4≤n) (ho:n%2=1) :
    let f:=Fin.castLEEmb hn
    let s:=oddSwap n hn ho
    s (f 0)=f 2 ∧ s (f 1)=f 3 ∧ s (f 2)=f 0 ∧ s (f 3)=f 1 := by
  dsimp
  refine ⟨Fin.ext ?_,Fin.ext ?_,Fin.ext ?_,Fin.ext ?_⟩ <;> rfl

def oddFiberFlip {n:ℕ} (hn:4≤n) (ho:n%2=1) (ty:Multiset ℕ) :
    QuadFiber n ty (Fin.castLEEmb hn) → QuadFiber n ty (Fin.castLEEmb hn) := by
  let s:=oddSwap n hn ho
  have hs:=oddSwap_quad n hn ho
  intro g
  refine ⟨conjClass s g.val,?_⟩
  constructor
  · have hh:=(conjClass_arrow s g.val ((Fin.castLEEmb hn) 2) ((Fin.castLEEmb hn) 3)).2 g.prop.2
    simpa only [hs.2.2.1,hs.2.2.2] using hh
  · have hh:=(conjClass_arrow s g.val ((Fin.castLEEmb hn) 0) ((Fin.castLEEmb hn) 1)).2 g.prop.1
    simpa only [hs.1,hs.2.1] using hh

theorem oddFiberFlip_involutive {n:ℕ} (hn:4≤n) (ho:n%2=1) (ty:Multiset ℕ) :
    Function.Involutive (oddFiberFlip hn ho ty) := by
  intro g
  apply Subtype.ext
  apply Subtype.ext
  let s:=oddSwap n hn ho
  change s*(s*g.val.val*s⁻¹)*s⁻¹=g.val.val
  have hs:s*s=1:=oddSwap_square n hn ho
  calc
    s*(s*g.val.val*s⁻¹)*s⁻¹=(s*s)*g.val.val*(s*s)⁻¹:=by rw [mul_inv_rev]; simp [mul_assoc]
    _ = g.val.val:=by rw [hs]; simp

theorem oddFiberFlip_free {n:ℕ} (hn:4≤n) (ho:n%2=1) {ty:Multiset ℕ}
    (h:DerangementType n ty) (g:QuadFiber n ty (Fin.castLEEmb hn)) :
    oddFiberFlip hn ho ty g≠g := by
  intro he
  let s:=oddSwap n hn ho
  let x:Fin n:=⟨n-1,by omega⟩
  have hx:s x=x:=(oddSwap_fixed n hn ho x).2 rfl
  have hsame:conjClass s g.val=g.val:=congrArg Subtype.val he
  have hcomm: (conjClass s g.val).val (s x)=s (g.val.val x) :=
    (conjClass_arrow s g.val x (g.val.val x)).2 rfl
  rw [hsame,hx] at hcomm
  have hz:(g.val.val x).val=n-1:=(oddSwap_fixed n hn ho _).1 hcomm.symm
  exact class_nonfixed h g.val.prop x (Fin.ext hz)

theorem class_four_count_even_odd_n {n:ℕ} (hn:4≤n) {ty:Multiset ℕ}
    (h:DerangementType n ty) (ho:(n:ℤ)%2≠0) :
    Even (Fintype.card (QuadFiber n ty (Fin.castLEEmb hn))) := by
  have ho':n%2=1:=by omega
  exact free_involution_card_even (oddFiberFlip hn ho' ty)
    (oddFiberFlip_involutive hn ho' ty) (oddFiberFlip_free hn ho' h)

/-- All dimension exact lattice upper inclusion using actual conjugacy-class
    incidences and a free involution when n is odd. -/
theorem actual_moment_lattice_exact (n:ℕ) (hn:4≤n) :
    momentLattice n=basisLattice (vStar n) (axis (indexD n)) := by
  apply le_antisymm _ (actual_moment_lattice_contains n hn)
  apply (AddSubgroup.closure_le _).2
  rintro z ⟨ty,h,rfl⟩
  exact class_count_upper_basis hn h (class_four_count_even_odd_n hn h)

end OddParity

theorem gamma_lattice_exact (n:ℕ) (hn:4≤n) :
    gammaLattice n=basisLattice (vStar n) (axis (indexD n)) := by
  rw [←momentLattice_eq_gamma,actual_moment_lattice_exact n hn]

end Barth

#print axioms Barth.actual_class_card
#print axioms Barth.conjClass_arrow
#print axioms Barth.class_first_count
#print axioms Barth.cycleOf_card_two
#print axioms Barth.sigma_subtype_ext
#print axioms Barth.actual_two_vertices_count
#print axioms Barth.actual_quad_card
#print axioms Barth.quadFiber_card_const
#print axioms Barth.class_four_count
#print axioms Barth.class_count_upper_basis
#print axioms Barth.actual_moment_lattice_even
#print axioms Barth.free_involution_card_even
#print axioms Barth.oddSwapNat_lt
#print axioms Barth.oddSwapNat_involutive
#print axioms Barth.oddSwapNat_fixed_iff
#print axioms Barth.oddSwap_square
#print axioms Barth.oddSwap_fixed
#print axioms Barth.oddSwap_quad
#print axioms Barth.oddFiberFlip_involutive
#print axioms Barth.oddFiberFlip_free
#print axioms Barth.class_four_count_even_odd_n
#print axioms Barth.actual_moment_lattice_exact
#print axioms Barth.gamma_lattice_exact
