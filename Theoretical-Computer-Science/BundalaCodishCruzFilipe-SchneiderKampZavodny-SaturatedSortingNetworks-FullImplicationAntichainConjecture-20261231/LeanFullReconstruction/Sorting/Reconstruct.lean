import Sorting.Remove
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]

def NetworkEquiv (F S G T : Layer I) : Prop :=
  ∃ e : I≃I,(∀ i,e (F.mate i)=G.mate (e i)) ∧
    (∀ i,e (S.mate i)=T.mate (e i)) ∧
    (∀ i,F.mate i≠i→F.low i=G.low (e i))

def projected (S : Layer I) (p : I×I) : I×I :=
  (S.lowOut p.1,S.highOut p.2)

def signature (F S : Layer I) (x : I) : I × Option ((I×I)×Bool) :=
  (S.lowOut x,if F.mate x=x then none else some (projected S (F.edgeAt x),F.low x))

omit [Fintype I] in
theorem signature_block (F S : Layer I) (x y : I) (h : signature F S x = signature F S y) :
    y∈S.block x := S.lowOut_eq (congrArg Prod.fst h)

theorem signature_injective (F S : Layer I) (ha : noAligned F S) (hf : F.free.card≤1) :
    Function.Injective (signature F S) := by
  intro x y hh
  have he := congrArg Prod.snd hh
  unfold signature at he
  by_cases hx : F.mate x=x <;> by_cases hy : F.mate y=y
  · have h₁ := (F.mem_free x).2 hx
    have h₂ := (F.mem_free y).2 hy
    exact (Finset.card_le_one.mp hf) x h₁ y h₂
  · simp [hx,hy] at he
  · simp [hx,hy] at he
  · have he' : projected S (F.edgeAt x)=projected S (F.edgeAt y) ∧ F.low x=F.low y := by simpa [hx,hy] using he
    have hp := F.edgeAt_edge x hx
    have hq := F.edgeAt_edge y hy
    have hEq := first_projection_injective F S ha hp hq (congrArg Prod.fst he'.1) (congrArg Prod.snd he'.1)
    by_cases hl : F.low x=true
    · have hl' : F.low y=true := he'.2.symm.trans hl
      simpa [Layer.edgeAt,hl,hl'] using hEq.1
    · have hl' : F.low y≠true := fun h => hl (he'.2.trans h)
      simpa [Layer.edgeAt,hl,hl'] using hEq.2

omit [Fintype I] in
theorem matched_signature_correspond (F S G : Layer I) (hnF : noRepeat F S) (hnG : noRepeat G S)
    (haG : noAligned G S) (h : ∀ i j,strict F S i j↔strict G S i j)
    (x : I) (hx : F.mate x≠x) :
    ∃ y,G.mate y≠y ∧ signature F S x=signature G S y := by
  have he := F.edgeAt_edge x hx
  have hproj := first_projection_imp F S hnF he
  have hdis := first_projection_distinct F S hnF he
  have hG := (strict_ordinary_iff G S hnG haG _ _).1 ((h _ _).1 hproj)
  rcases hG with hs|⟨a,b,hg,ha,hb⟩
  · exact (hdis ((S.mem_block _ _).2 (Or.inr hs.1.symm))).elim
  · by_cases hl : F.low x=true
    · have hx' : (F.edgeAt x).1=x := by simp [Layer.edgeAt,hl]
      have hlow : G.low a=true := hg.2.2
      have hmate : G.mate a≠a := by rw [hg.1];exact hg.2.1.symm
      refine ⟨a,hmate,?_⟩
      have he' : G.edgeAt a=(a,b) := by simp [Layer.edgeAt,hlow,hg.1]
      simp [signature,hx,hmate,projected,he',hl,hlow,ha,hb,hx']
    · have hlow : F.low x=false := Bool.eq_false_of_not_eq_true hl
      have hx' : (F.edgeAt x).2=x := by simp [Layer.edgeAt,hl]
      have hh : G.low b=false := G.edge_high a b hg
      have hmate : G.mate b≠b := by rw [G.edge_mate a b hg];exact hg.2.1
      have he' : G.edgeAt b=(a,b) := by simp [Layer.edgeAt,hh,G.edge_mate a b hg]
      have hlowEq : S.lowOut x=S.lowOut b := by
        have hblock := S.highOut_eq (hb.trans (congrArg S.highOut hx'))
        exact (S.lowOut_block hblock)
      refine ⟨b,hmate,?_⟩
      simp [signature,hx,hmate,projected,he',hlow,hh,ha,hb,hx',hlowEq]

theorem signature_free_correspond (F S G : Layer I) (hnF : noRepeat F S) (hnG : noRepeat G S)
    (haF : noAligned F S) (haG : noAligned G S) (hfG : G.free.card≤1)
    (h : ∀ i j,strict F S i j↔strict G S i j)
    (x : I) (hx : F.mate x=x) :
    ∃ y,G.mate y=y ∧ signature F S x=signature G S y := by
  classical
  by_cases he : ∃ y∈S.block x,G.mate y=y
  · obtain ⟨y,hy,hfree⟩ := he
    exact ⟨y,hfree,by simp [signature,hx,hfree,S.lowOut_block hy]⟩
  · push Not at he
    have hxg := he x ((S.mem_block x x).2 (Or.inl rfl))
    have hmg := he (S.mate x) ((S.mem_block x _).2 (Or.inr rfl))
    have h' : ∀ i j,strict G S i j↔strict F S i j := fun i j => (h i j).symm
    obtain ⟨u,hu,hSig⟩ := matched_signature_correspond G S F hnG hnF haF h' x hxg
    obtain ⟨v,hv,hSig'⟩ := matched_signature_correspond G S F hnG hnF haF h' (S.mate x) hmg
    have hub : u∈S.block x := S.lowOut_eq (congrArg Prod.fst hSig)
    have hvb' : v∈S.block (S.mate x) := S.lowOut_eq (congrArg Prod.fst hSig')
    rw [S.block_mate] at hvb'
    have hue : u=S.mate x := ((S.mem_block x u).1 hub).resolve_left (fun h => hu (h.symm ▸ hx))
    have hve : v=S.mate x := ((S.mem_block x v).1 hvb').resolve_left (fun h => hv (h.symm ▸ hx))
    have hEq : u=v := hue.trans hve.symm
    have hSigEq : signature G S x=signature G S (S.mate x) := by rw [hSig,hSig',hEq]
    have hf := signature_injective G S haG hfG hSigEq
    have hu' : F.mate (S.mate x)≠S.mate x := by rwa [hue] at hu
    exact (hu' (hf ▸ hx)).elim

theorem signature_range (F S G : Layer I) (hnF : noRepeat F S) (hnG : noRepeat G S)
    (haF : noAligned F S) (haG : noAligned G S) (hfF : F.free.card≤1) (hfG : G.free.card≤1)
    (h : ∀ i j,strict F S i j↔strict G S i j) :
    Set.range (signature F S)=Set.range (signature G S) := by
  ext t
  constructor
  · rintro ⟨x,rfl⟩
    by_cases hx : F.mate x=x
    · obtain ⟨y,_,he⟩ := signature_free_correspond F S G hnF hnG haF haG hfG h x hx
      exact ⟨y,he.symm⟩
    · obtain ⟨y,_,he⟩ := matched_signature_correspond F S G hnF hnG haG h x hx
      exact ⟨y,he.symm⟩
  · rintro ⟨y,rfl⟩
    by_cases hy : G.mate y=y
    · obtain ⟨x,_,he⟩ := signature_free_correspond G S F hnG hnF haG haF hfF (fun i j => (h i j).symm) y hy
      exact ⟨x,he.symm⟩
    · obtain ⟨x,_,he⟩ := matched_signature_correspond G S F hnG hnF haF (fun i j => (h i j).symm) y hy
      exact ⟨x,he.symm⟩

noncomputable def signatureEquiv (F S G : Layer I) (hf : Function.Injective (signature F S))
    (hg : Function.Injective (signature G S)) (hr : Set.range (signature F S)=Set.range (signature G S)) : I≃I :=
  (Equiv.ofInjective _ hf).trans ((Equiv.setCongr hr).trans (Equiv.ofInjective _ hg).symm)

omit [Fintype I] in
theorem signatureEquiv_spec (F S G : Layer I) (hf : Function.Injective (signature F S))
    (hg : Function.Injective (signature G S)) (hr : Set.range (signature F S)=Set.range (signature G S)) (i : I) :
    signature G S (signatureEquiv F S G hf hg hr i)=signature F S i := by
  let t := Equiv.setCongr hr ((Equiv.ofInjective (signature F S) hf) i)
  have h := (Equiv.ofInjective (signature G S) hg).apply_symm_apply t
  exact congrArg Subtype.val h



omit [Fintype I] in
theorem signature_free_iff (F S G : Layer I) (x y : I) (h : signature F S x=signature G S y) :
    F.mate x=x ↔ G.mate y=y := by
  have he := congrArg Prod.snd h
  by_cases hx : F.mate x=x <;> by_cases hy : G.mate y=y <;> simp_all [signature]

omit [Fintype I] in
theorem signature_matched (F S G : Layer I) {x y : I} (h : signature F S x=signature G S y)
    (hx : F.mate x≠x) : G.mate y≠y ∧ projected S (F.edgeAt x)=projected S (G.edgeAt y) ∧ F.low x=G.low y := by
  have hy : G.mate y≠y := fun he => hx ((signature_free_iff F S G x y h).2 he)
  have hproj := congrArg Prod.snd h
  exact ⟨hy,by simpa [signature,hx,hy] using hproj⟩

omit [Fintype I] in
omit [Fintype I] in
theorem signature_preserves_edge (F S G : Layer I) (e : I≃I)
    (hs : ∀ i,signature G S (e i)=signature F S i) (haG : noAligned G S)
    {a b : I} (he : F.edge a b) : G.edge (e a) (e b) := by
  have hfa : F.mate a≠a := by rw [he.1];exact he.2.1.symm
  have hfb : F.mate b≠b := by rw [F.edge_mate a b he];exact he.2.1
  have hh := signature_matched F S G (hs a).symm hfa
  have hh' := signature_matched F S G (hs b).symm hfb
  have hla := he.2.2
  have hlb := F.edge_high a b he
  have heA : F.edgeAt a=(a,b) := by simp [Layer.edgeAt,hla,he.1]
  have heB : F.edgeAt b=(a,b) := by simp [Layer.edgeAt,hlb,F.edge_mate a b he]
  have geA := G.edgeAt_edge (e a) hh.1
  have geB := G.edgeAt_edge (e b) hh'.1
  have hEq : projected S (G.edgeAt (e a))=projected S (G.edgeAt (e b)) := by
    rw [←hh.2.1,←hh'.2.1,heA,heB]
  have hpair := first_projection_injective G S haG geA geB (congrArg Prod.fst hEq) (congrArg Prod.snd hEq)
  have hlowA : G.low (e a)=true := hh.2.2.symm.trans hla
  have hlowB : G.low (e b)=false := hh'.2.2.symm.trans hlb
  have hm : G.mate (e a)=e b := by simpa [Layer.edgeAt,hlowA,hlowB] using hpair.2
  exact ⟨hm,fun h => he.2.1 (e.injective h),hlowA⟩

omit [Fintype I] in
theorem signature_preserves_second (F S G : Layer I) (e : I≃I) (hs : ∀ i,signature G S (e i)=signature F S i) :
    ∀ i,e (S.mate i)=S.mate (e i) := by
  intro i
  have hi : e i∈S.block i := S.lowOut_eq ((congrArg Prod.fst (hs i)).symm)
  have hm : e (S.mate i)∈S.block i := by
    have hmem := S.lowOut_eq ((congrArg Prod.fst (hs (S.mate i))).symm)
    rwa [S.block_mate i] at hmem
  by_cases hf : S.mate i=i
  · have hh : e i=i := by simpa [Layer.mem_block,hf] using hi
    rw [hf,hh,hf]
  · have hb : e (S.mate i)≠e i := fun h => hf (e.injective h)
    have hh := S.block_same hi
    rw [←hh] at hm
    exact ((S.mem_block _ _).1 hm).resolve_left hb

theorem reconstruct_fixed_second (F S G : Layer I) (hnF : noRepeat F S) (hnG : noRepeat G S)
    (haF : noAligned F S) (haG : noAligned G S) (hfF : F.free.card≤1) (hfG : G.free.card≤1)
    (h : ∀ i j,strict F S i j↔strict G S i j) : NetworkEquiv F S G S := by
  classical
  let e := signatureEquiv F S G (signature_injective F S haF hfF) (signature_injective G S haG hfG)
    (signature_range F S G hnF hnG haF haG hfF hfG h)
  have hs (i : I) : signature G S (e i)=signature F S i := signatureEquiv_spec F S G _ _ _ i
  refine ⟨e,?_,signature_preserves_second F S G e hs,?_⟩
  · intro i
    by_cases hi : F.mate i=i
    · have h' := (signature_free_iff F S G i (e i) (hs i).symm).1 hi
      rw [hi,h']
    · by_cases hl : F.low i=true
      · have he : F.edge i (F.mate i) := ⟨rfl,Ne.symm hi,hl⟩
        exact (signature_preserves_edge F S G e hs haG he).1.symm
      · have hl' := Bool.eq_false_of_not_eq_true hl
        have he : F.edge (F.mate i) i := ⟨F.inv i,hi,by rw [F.opposite i hi,hl'];rfl⟩
        exact (G.edge_mate _ _ (signature_preserves_edge F S G e hs haG he)).symm
  · intro i hi
    exact (signature_matched F S G (hs i).symm hi).2.2
end Sorting

#print axioms Sorting.NetworkEquiv
#print axioms Sorting.projected
#print axioms Sorting.signature
#print axioms Sorting.signature_block
#print axioms Sorting.signature_injective
#print axioms Sorting.matched_signature_correspond
#print axioms Sorting.signature_free_correspond
#print axioms Sorting.signature_range
#print axioms Sorting.signatureEquiv
#print axioms Sorting.signatureEquiv_spec
#print axioms Sorting.signature_free_iff
#print axioms Sorting.signature_matched
#print axioms Sorting.signature_preserves_edge
#print axioms Sorting.signature_preserves_second
#print axioms Sorting.reconstruct_fixed_second
