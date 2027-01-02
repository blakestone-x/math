import TripleFour

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G : SimpleGraph V)

theorem module_union (A B : Set V) (ha : IsModule G A) (hb : IsModule G B)
    (hi : (A∩B).Nonempty) : IsModule G (A∪B) := by
  obtain ⟨i,hiA,hiB⟩ := hi
  intro z hz a ha' b hb'
  have hzA : z∉A := fun h=>hz (Or.inl h)
  have hzB : z∉B := fun h=>hz (Or.inr h)
  have h1 : G.Adj z a ↔ G.Adj z i := by
    rcases ha' with h|h
    · exact ha z hzA a h i hiA
    · exact hb z hzB a h i hiB
  have h2 : G.Adj z b ↔ G.Adj z i := by
    rcases hb' with h|h
    · exact ha z hzA b h i hiA
    · exact hb z hzB b h i hiB
  exact h1.trans h2.symm

theorem overlap_cross_left (A B : Set V) (ha : IsModule G A) (hb : IsModule G B)
    {u w : V} (hu : u∈A\B) (hw : w∈B\A)
    {x y : V} (hx : x∈A\B) (hy : y∈B) :
    G.Adj x y ↔ G.Adj u w := by
  exact (hb x hx.2 y hy w hw.1).trans
    ((G.adj_comm x w).trans ((ha w hw.2 x hx.1 u hu.1).trans (G.adj_comm w u)))

theorem overlap_cross_right (A B : Set V) (ha : IsModule G A) (hb : IsModule G B)
    {u w : V} (hu : u∈A\B) (hw : w∈B\A)
    {x y : V} (hx : x∈B\A) (hy : y∈A) :
    G.Adj x y ↔ G.Adj u w :=
  (overlap_cross_left G B A hb ha hw hu hx hy).trans (G.adj_comm w u)

theorem matching_hereditary {A B : Set V} (h : MatchingOn G B) (hsub : A⊆B) :
    MatchingOn G A := fun x hx y hy z hz=>h x (hsub hx) y (hsub hy) z (hsub hz)

theorem anti_hereditary {A B : Set V} (h : AntiMatchingOn G B) (hsub : A⊆B) :
    AntiMatchingOn G A := fun x hx y hy z hz=>h x (hsub hx) y (hsub hy) z (hsub hz)

theorem path_not_matching {A : Set V} (hp : PathFourOn G A) : ¬MatchingOn G A := by
  rintro hm
  obtain ⟨a,b,c,d,hab,hac,had,hbc,hbd,hcd,rfl,habG,hbcG,hcdG,hacG,hadG,hbdG⟩ := hp
  exact hac (hm b (by simp) a (by simp) c (by simp) habG.symm hbcG)

theorem path_not_anti {A : Set V} (hp : PathFourOn G A) : ¬AntiMatchingOn G A := by
  rintro hm
  obtain ⟨a,b,c,d,hab,hac,had,hbc,hbd,hcd,rfl,habG,hbcG,hcdG,hacG,hadG,hbdG⟩ := hp
  exact hcd (hm a (by simp) c (by simp) d (by simp) hac had hacG hadG)

theorem connected_path_membership (S T : Set V) (hp : PathFourOn G S)
    (hn : ∀ x∈S, x∉T → ∀ y∈S,y∈T → ¬G.Adj x y) :
    (S⊆T) ∨ Disjoint S T := by
  classical
  obtain ⟨a,b,c,d,hab,hac,had,hbc,hbd,hcd,rfl,habG,hbcG,hcdG,hacG,hadG,hbdG⟩ := hp
  have he (x y : V) (hx : x∈({a,b,c,d}:Set V)) (hy : y∈({a,b,c,d}:Set V)) (hG : G.Adj x y) :
      x∈T ↔ y∈T := by
    constructor
    · intro hxt
      by_contra hyt
      exact hn y hy hyt x hx hxt hG.symm
    · intro hyt
      by_contra hxt
      exact hn x hx hxt y hy hyt hG
  have h1 := he a b (by simp) (by simp) habG
  have h2 := he b c (by simp) (by simp) hbcG
  have h3 := he c d (by simp) (by simp) hcdG
  by_cases ha : a∈T
  · left
    intro x hx
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx
    rcases hx with rfl|rfl|rfl|rfl
    · exact ha
    · exact h1.mp ha
    · exact h2.mp (h1.mp ha)
    · exact h3.mp (h2.mp (h1.mp ha))
  · right
    apply Set.disjoint_left.mpr
    intro x hx hxt
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx
    rcases hx with rfl|rfl|rfl|rfl
    · exact ha hxt
    · exact ha (h1.mpr hxt)
    · exact ha (h1.mpr (h2.mpr hxt))
    · exact ha (h1.mpr (h2.mpr (h3.mpr hxt)))

theorem anticonnected_path_membership (S T : Set V) (hp : PathFourOn G S)
    (hy : ∀ x∈S, x∉T → ∀ y∈S,y∈T → G.Adj x y) :
    (S⊆T) ∨ Disjoint S T := by
  classical
  obtain ⟨a,b,c,d,hab,hac,had,hbc,hbd,hcd,rfl,habG,hbcG,hcdG,hacG,hadG,hbdG⟩ := hp
  have he (x y : V) (hx : x∈({a,b,c,d}:Set V)) (hy' : y∈({a,b,c,d}:Set V)) (hG : ¬G.Adj x y) :
      x∈T ↔ y∈T := by
    constructor
    · intro hxt
      by_contra hyt
      exact hG (hy y hy' hyt x hx hxt).symm
    · intro hyt
      by_contra hxt
      exact hG (hy x hx hxt y hy' hyt)
  have h1 := he c a (by simp) (by simp) (fun hh=>hacG hh.symm)
  have h2 := he a d (by simp) (by simp) hadG
  have h3 := he d b (by simp) (by simp) (fun hh=>hbdG hh.symm)
  by_cases ha : a∈T
  · left
    intro x hx
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx
    rcases hx with rfl|rfl|rfl|rfl
    · exact ha
    · exact h3.mp (h2.mp ha)
    · exact h1.mpr ha
    · exact h2.mp ha
  · right
    apply Set.disjoint_left.mpr
    intro x hx hxt
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx
    rcases hx with rfl|rfl|rfl|rfl
    · exact ha hxt
    · exact ha (h2.mpr (h3.mpr hxt))
    · exact ha (h1.mp hxt)
    · exact ha (h2.mpr hxt)

theorem path_overlap_impossible {A B : Set V} (ha : IsModule G A) (hb : IsModule G B)
    (hp : PathFourOn G A) (hi : (A∩B).Nonempty) (hu : (A\B).Nonempty)
    (hw : (B\A).Nonempty) : False := by
  classical
  obtain ⟨u,hu⟩ := hu
  obtain ⟨w,hw⟩ := hw
  by_cases he : G.Adj u w
  · have h := anticonnected_path_membership G A B hp
      (fun x hx hxn y hy hyn=>(overlap_cross_left G A B ha hb hu hw ⟨hx,hxn⟩ hyn).mpr he)
    rcases h with h|h
    · exact hu.2 (h hu.1)
    · obtain ⟨i,hiA,hiB⟩ := hi
      exact Set.disjoint_left.mp h hiA hiB
  · have h := connected_path_membership G A B hp
      (fun x hx hxn y hy hyn hG=>he ((overlap_cross_left G A B ha hb hu hw ⟨hx,hxn⟩ hyn).mp hG))
    rcases h with h|h
    · exact hu.2 (h hu.1)
    · obtain ⟨i,hiA,hiB⟩ := hi
      exact Set.disjoint_left.mp h hiA hiB

end ConnectedTriple

#print axioms ConnectedTriple.module_union
#print axioms ConnectedTriple.overlap_cross_left
#print axioms ConnectedTriple.overlap_cross_right
#print axioms ConnectedTriple.matching_hereditary
#print axioms ConnectedTriple.anti_hereditary
#print axioms ConnectedTriple.path_not_matching
#print axioms ConnectedTriple.path_not_anti
#print axioms ConnectedTriple.connected_path_membership
#print axioms ConnectedTriple.anticonnected_path_membership
#print axioms ConnectedTriple.path_overlap_impossible
