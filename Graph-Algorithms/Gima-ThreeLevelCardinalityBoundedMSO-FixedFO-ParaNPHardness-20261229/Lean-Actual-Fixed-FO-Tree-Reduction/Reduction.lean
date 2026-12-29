import Query
namespace Gima
variable {q c:ℕ} (idx : Occ c→Fin q) (sign : Occ c→Bool)
abbrev VV := Vert idx sign

def dataEmbed (a:Occ c) (b:Bool) : Fin (dataCount q c idx a b) ↪ VV idx sign :=
  ⟨V.data a b,by intro _ _ h; cases h; rfl⟩

def dataLeaves (a:Occ c) (b:Bool) : Finset (VV idx sign) :=
  Finset.univ.map (dataEmbed idx sign a b)

theorem data_card (a:Occ c) (b:Bool) : (dataLeaves idx sign a b).card=dataCount q c idx a b := by
  simp [dataLeaves]

theorem data_mem (a:Occ c) (b:Bool) (v:VV idx sign) :
    v∈dataLeaves idx sign a b ↔ ∃ i,v=V.data a b i := by
  simp only [dataLeaves,Finset.mem_map,Finset.mem_univ,true_and,dataEmbed,Function.Embedding.coeFn_mk]
  constructor <;> rintro ⟨i,h⟩ <;> exact ⟨i,h.symm⟩

theorem data_degree_adj (a:Occ c) (b:Bool) (v:VV idx sign) :
    deg idx sign v=1 ∧ adj idx sign (V.core (.bundle a b)) v ↔ v∈dataLeaves idx sign a b := by
  rw [data_mem]
  cases v with
  | core x => have h:=deg_core idx sign x; simp; omega
  | middle x i => simp [deg_middle]
  | leaf x i => simp [adj,parent]
  | data a' b' i =>
      simp only [deg_data,true_and,adj,parent,V.core.injEq,Core.bundle.injEq,Option.some.injEq]
      constructor
      · rintro (h|⟨h1,h2⟩)
        · contradiction
        · subst a'; subst b'; exact ⟨i,rfl⟩
      · rintro ⟨j,h⟩
        cases h
        exact Or.inr ⟨rfl,rfl⟩

def testSet (a b:Occ c):Finset (VV idx sign):=
  dataLeaves idx sign a true ∪ dataLeaves idx sign b false

theorem test_set_card (a b:Occ c) : (testSet idx sign a b).card=(idx a).val+1+(q-(idx b).val) := by
  have hd:Disjoint (dataLeaves idx sign a true) (dataLeaves idx sign b false) := by
    apply Finset.disjoint_left.mpr
    intro v h1 h2
    obtain ⟨i,rfl⟩:=(data_mem idx sign a true v).1 h1
    obtain ⟨j,hj⟩:=(data_mem idx sign b false _).1 h2
    cases hj
  rw [testSet,Finset.card_union_of_disjoint hd,data_card,data_card]
  simp [dataCount]

theorem test_makes (a b:Occ c) (h:a≠b) :
    Test idx sign (V.core (.occ a)) (V.core (.occ b))
      (V.core (.bundle a true)) (V.core (.bundle b false)) (testSet idx sign a b) := by
  refine ⟨(occ_exact idx sign _).2 ⟨a,rfl⟩,(occ_exact idx sign _).2 ⟨b,rfl⟩,?_,
    (tag_bundle idx sign _ true).2 ⟨a,rfl⟩,(tag_bundle idx sign _ false).2 ⟨b,rfl⟩,
    (occ_bundle_adj idx sign a a true).2 rfl,(occ_bundle_adj idx sign b b false).2 rfl,?_⟩
  · simpa
  · intro v
    simp only [testSet,Finset.mem_union,←data_degree_adj]
    tauto

theorem test_recovers (a b p r:VV idx sign) (Y:Finset (VV idx sign))
    (h:Test idx sign a b p r Y):
    ∃ x y:Occ c,a=V.core (.occ x) ∧ b=V.core (.occ y) ∧ x≠y ∧ Y=testSet idx sign x y := by
  obtain ⟨ha,hb,hab,hp,hr,hap,hbr,hY⟩:=h
  obtain ⟨x,rfl⟩:=(occ_exact idx sign a).1 ha
  obtain ⟨y,rfl⟩:=(occ_exact idx sign b).1 hb
  obtain ⟨px,rfl⟩:=(tag_bundle idx sign p true).1 hp
  obtain ⟨ry,rfl⟩:=(tag_bundle idx sign r false).1 hr
  have hpx: px=x := (occ_bundle_adj idx sign x px true).1 hap
  have hry: ry=y := (occ_bundle_adj idx sign y ry false).1 hbr
  subst px; subst ry
  refine ⟨x,y,rfl,rfl,by simpa using hab,?_⟩
  ext v
  rw [hY]
  simp only [testSet,Finset.mem_union,←data_degree_adj]
  tauto

theorem conflict_exact (X:Finset (Occ c)) (Y:Finset (VV idx sign)) :
    Conflict idx sign (liftOcc idx sign X) Y ↔
    ∃ a b:Occ c,a≠b ∧ ¬(a∈X↔b∈X) ∧ Y=testSet idx sign a b := by
  constructor
  · rintro ⟨a,b,p,r,h,hd⟩
    obtain ⟨x,y,rfl,rfl,hn,hy⟩:=test_recovers idx sign a b p r Y h
    exact ⟨x,y,hn,by simpa [lift_mem idx sign] using hd,hy⟩
  · rintro ⟨a,b,h,hn,rfl⟩
    exact ⟨_,_,_,_,test_makes idx sign a b h,by simpa [lift_mem idx sign] using hn⟩

theorem consistent_iff_budget (X:Finset (Occ c)) :
    Consistent idx X ↔ ∀ Y:Finset (VV idx sign),Y.card≤q+1→Conflict idx sign (liftOcc idx sign X) Y→Y.card≤q := by
  constructor
  · intro h Y hy hc
    obtain ⟨a,b,_,hd,rfl⟩:=(conflict_exact idx sign X Y).1 hc
    rw [test_set_card] at hy ⊢
    by_contra! hn
    have he:idx a=idx b := (equality_budget (idx a) (idx b)).1 ⟨hy,by omega⟩
    exact hd (h a b he)
  · intro h a b he
    by_contra hd
    have hab:a≠b := by intro h; subst b; exact hd Iff.rfl
    have hc:Conflict idx sign (liftOcc idx sign X) (testSet idx sign a b) :=
      (conflict_exact idx sign X _).2 ⟨a,b,hab,hd,rfl⟩
    have hh := (equality_budget (idx a) (idx b)).2 he
    rw [←test_set_card idx sign a b] at hh
    exact hh.2 (h _ hh.1 hc)

theorem good_lift (X:Finset (VV idx sign)) (h:Good idx sign X) :
    ∃ S:Finset (Occ c), X=liftOcc idx sign S := by
  let S:=Finset.univ.filter (fun a:Occ c=>V.core (.occ a) ∈ X)
  refine ⟨S,?_⟩
  ext v
  constructor
  · intro hv
    obtain ⟨a,rfl⟩:=(occ_exact idx sign v).1 (h.1 v hv)
    apply (lift_mem idx sign S a).2
    simp [S,hv]
  · intro hv
    obtain ⟨a,ha,rfl⟩:=Finset.mem_map.mp hv
    simpa [S,occEmbed] using ha

theorem actual_fixed_budget_sat :
    (∃ assign,SAT idx sign assign) ↔
      BudgetQuery (Good idx sign) (Conflict idx sign) (Fintype.card (Occ c)) (q+1) q := by
  rw [sat_iff_local_consistent idx sign,budget_iff]
  constructor
  · rintro ⟨S,hS,hC⟩
    refine ⟨liftOcc idx sign S,?_,(lift_good idx sign S).2 hS,(consistent_iff_budget idx sign S).1 hC⟩
    rw [liftOcc,Finset.card_map]
    exact Finset.card_le_univ S
  · rintro ⟨X,_,hG,hQ⟩
    obtain ⟨S,rfl⟩:=good_lift idx sign X hG
    exact ⟨S,(lift_good idx sign S).1 hG,(consistent_iff_budget idx sign S).2 hQ⟩

end Gima

#print axioms Gima.VV
#print axioms Gima.dataEmbed
#print axioms Gima.dataLeaves
#print axioms Gima.data_card
#print axioms Gima.data_mem
#print axioms Gima.data_degree_adj
#print axioms Gima.testSet
#print axioms Gima.test_set_card
#print axioms Gima.test_makes
#print axioms Gima.test_recovers
#print axioms Gima.conflict_exact
#print axioms Gima.consistent_iff_budget
#print axioms Gima.good_lift
#print axioms Gima.actual_fixed_budget_sat
