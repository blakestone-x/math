import BC.Cuts
namespace BC
noncomputable section
open Classical

/-- Exact maximum induced-edge count at every feasible order, actual recursive
equality characterization, and both connectedness conclusions, for every
arbitrary binary matching graph. Source Theorem 1. -/
theorem source_extremizers (n : ℕ) (G : Graph n) :
    (∀ X : Finset (Vertex n), ed G X≤E X.card) ∧
    (∀ r≤2^n, ∃ X : Finset (Vertex n), X.card=r ∧ ed G X=E r) ∧
    (∀ X, Extremal G X ↔ ed G X=E X.card) ∧
    (∀ X, Extremal G X → Connected G X ∧ Extremal G (outside X) ∧ Connected G (outside X)) :=
  ⟨ed_le G,attain G,extremal_iff G,fun X hX =>
    ⟨extremal_connected G X hX,extremal_complement G X hX,complement_connected G X hX⟩⟩

def cutFamily {n : ℕ} (G : Graph n) (m : ℕ) : Finset (Finset (Edge n)) :=
  (edgeSet G).powerset.filter (ValidCut G m)

theorem mem_cutFamily {n : ℕ} (G : Graph n) (m : ℕ) (F : Finset (Edge n)) :
    F∈cutFamily G m ↔ ValidCut G m F := by
  simp only [cutFamily,Finset.mem_filter,Finset.mem_powerset]
  exact ⟨And.right,fun h => ⟨h.1,h⟩⟩

def cutSizes {n : ℕ} (G : Graph n) (m : ℕ) : Finset ℕ := (cutFamily G m).image Finset.card

theorem cutSizes_nonempty {n : ℕ} (G : Graph n) (m : ℕ) (hm : 0<m) (hN : m≤2^n/2) :
    (cutSizes G m).Nonempty := by
  obtain ⟨X,hX,heX⟩ := attain G m (by omega)
  have hx : Extremal G X := (extremal_iff _ _).mpr (by rwa [hX])
  have hv := extremal_boundary_valid G m X hm (by omega) (by omega) hx
  exact ⟨(boundary G X).card,Finset.mem_image.mpr ⟨_,(mem_cutFamily _ _ _).mpr hv,rfl⟩⟩

def lambda {n : ℕ} (G : Graph n) (m : ℕ) (hm : 0<m) (hN : m≤2^n/2) : ℕ :=
  (cutSizes G m).min' (cutSizes_nonempty G m hm hN)

theorem minimum_exists {n : ℕ} (G : Graph n) (m : ℕ) (hm : 0<m) (hN : m≤2^n/2) :
    ∃ F, MinimumCut G m F ∧ F.card=lambda G m hm hN := by
  have hmem : lambda G m hm hN ∈ cutSizes G m :=
    Finset.min'_mem _ _
  obtain ⟨F,hF,hcard⟩ := Finset.mem_image.mp hmem
  refine ⟨F,⟨(mem_cutFamily _ _ _).mp hF,?_⟩,hcard⟩
  intro D hD
  rw [hcard]
  exact Finset.min'_le _ _ (Finset.mem_image.mpr ⟨D,(mem_cutFamily _ _ _).mpr hD,rfl⟩)

def profileOrders (n m : ℕ) : Finset ℕ := Finset.Icc m (2^n/2)
def profileValues (n m : ℕ) : Finset ℕ := (profileOrders n m).image (xi n)

theorem profile_nonempty (n m : ℕ) (hN : m≤2^n/2) :
    (profileValues n m).Nonempty :=
  ⟨xi n m,Finset.mem_image.mpr ⟨m,Finset.mem_Icc.mpr ⟨le_rfl,hN⟩,rfl⟩⟩

theorem lambda_profile {n : ℕ} (G : Graph n) (m : ℕ) (hm : 0<m) (hN : m≤2^n/2) :
    lambda G m hm hN = (profileValues n m).min' (profile_nonempty n m hN) := by
  obtain ⟨F,hF,hCard⟩ := minimum_exists G m hm hN
  obtain ⟨X,hEq,hX,hr,hs,hopt⟩ := (minimum_cut_iff G m hm F).mp hF
  rw [hEq,boundary_extremal G X hX] at hCard
  rw [← hCard]
  apply le_antisymm
  · have hm' := Finset.min'_mem (profileValues n m) (profile_nonempty n m hN)
    obtain ⟨s,hs,he⟩ := Finset.mem_image.mp hm'
    rw [← he]
    exact hopt s (Finset.mem_Icc.mp hs).1 (Finset.mem_Icc.mp hs).2
  · exact Finset.min'_le _ _ (Finset.mem_image.mpr ⟨X.card,Finset.mem_Icc.mpr ⟨hr,hs⟩,rfl⟩)

def allComponents {n : ℕ} (G : Graph n) (F : Finset (Edge n)) : Finset (Finset (Vertex n)) :=
  Finset.univ.image (Component G F)

theorem minimum_cut_components_card {n : ℕ} (G : Graph n) (m : ℕ) (hm : 0<m)
    (F : Finset (Edge n)) (hF : MinimumCut G m F) :
    (allComponents G F).card=2 := by
  obtain ⟨X,⟨hX,hY⟩,hall,⟨u,hu⟩,⟨v,hv⟩⟩ :=
    minimum_cut_two_components G m hm F hF
  have hEq : allComponents G F = {X,outside X} := by
    ext A
    simp only [allComponents,Finset.mem_image,Finset.mem_univ,true_and,
      Finset.mem_insert,Finset.mem_singleton]
    constructor
    · rintro ⟨w,rfl⟩; exact hall w
    · rintro (rfl | rfl)
      · exact ⟨u,hu⟩
      · exact ⟨v,hv⟩
  have hne : X≠outside X := by
    intro h
    obtain ⟨a,ha⟩ := hX
    have ha' : a∈outside X := h ▸ ha
    exact (outside_mem X a).mp ha' ha
  rw [hEq,Finset.card_insert_of_notMem,Finset.card_singleton]
  simp [hne]

theorem half_pow (n : ℕ) (hn : 0<n) : 2^n/2=2^(n-1) := by
  have he : n=(n-1)+1 := by omega
  nth_rewrite 1 [he]
  rw [pow_succ]
  omega

/-- Source Theorem 2: numerical min value, all minimum extra cuts, and actual
two-component structure. The source uses order bound 2^(n−1), here written
as 2^n/2; half_pow gives literal equality for n≥1. -/
theorem source_extra_cuts {n : ℕ} (G : Graph n) (m : ℕ) (hm : 0<m) (hn : 0<n)
    (hN : m≤2^(n-1)) :
    (∃ F, MinimumCut G m F) ∧
    lambda G m hm (by rwa [half_pow n hn]) =
      (profileValues n m).min' (profile_nonempty n m (by rwa [half_pow n hn])) ∧
    (∀ F, MinimumCut G m F ↔ ∃ X : Finset (Vertex n), F=boundary G X ∧
      Extremal G X ∧ m≤X.card ∧ X.card≤2^(n-1) ∧
      ∀ s, m≤s → s≤2^(n-1) → xi n X.card≤xi n s) ∧
    (∀ F, MinimumCut G m F → (allComponents G F).card=2) := by
  have hN' : m≤2^n/2 := by rwa [half_pow n hn]
  refine ⟨?_,lambda_profile G m hm hN',?_,fun F h => minimum_cut_components_card G m hm F h⟩
  · obtain ⟨F,hF,_⟩ := minimum_exists G m hm hN'
    exact ⟨F,hF⟩
  · intro F
    rw [minimum_cut_iff G m hm F]
    simp only [OptimalOrder,half_pow n hn]

end
#print axioms BC.source_extremizers
#print axioms BC.mem_cutFamily
#print axioms BC.cutSizes_nonempty
#print axioms BC.minimum_exists
#print axioms BC.profile_nonempty
#print axioms BC.lambda_profile
#print axioms BC.minimum_cut_components_card
#print axioms BC.half_pow
#print axioms BC.source_extra_cuts

end BC
