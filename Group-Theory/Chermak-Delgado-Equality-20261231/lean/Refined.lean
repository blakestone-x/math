import P2Q
open Subgroup
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {p a : ℕ}

/-- Choose a cyclic maximizer largest among the cyclic maximizers and
    enlarge it to a maximal cyclic subgroup of the ambient group. -/
def Largest (X : Subgroup G) := IsCyclic X ∧ Maximal X ∧
  ∀ U : Subgroup G, IsCyclic U → Maximal U → Nat.card U ≤ Nat.card X

def Obstruction (G : Type) [Group G] (p : ℕ) : Prop :=
  ∃ X A J H : Subgroup G, Largest X ∧ X ≤ A ∧ IsCyclic A ∧
    (∀ D : Subgroup G, A < D → ¬IsCyclic D) ∧
    A ≤ J ∧ J < H ∧ Nat.card H = Nat.card J * p ∧
    ¬IsCyclic H ∧ Thin J H ∧ Maximal H ∧ Maximal (⊤ : Subgroup H) ∧
    (∀ D : Subgroup G, D ≤ H → ¬D ≤ J → ¬IsCyclic D → Maximal D) ∧
    (∀ x ∈ H, x ∉ J → center G ≤ zpowers x) ∧
    (∃ y ∈ H, y ∉ J ∧ Maximal (zpowers y) ∧ Nat.card (zpowers y) ≤ Nat.card X)

theorem select_largest (ns : ¬Scarce G) : ∃ X : Subgroup G, Largest X := by
  letI := Fintype.ofFinite (Subgroup G)
  let S := Finset.univ.filter (fun U : Subgroup G => IsCyclic U ∧ Maximal U)
  unfold Scarce at ns
  push_neg at ns
  obtain ⟨U,V,cy,_,mx,_,_⟩ := ns
  have ne : S.Nonempty := ⟨U,Finset.mem_filter.mpr ⟨Finset.mem_univ _,cy,mx⟩⟩
  obtain ⟨X,hx,hi⟩ := S.exists_max_image (fun Y => Nat.card Y) ne
  obtain ⟨cx,gx⟩ := (Finset.mem_filter.mp hx).2
  exact ⟨X,cx,gx,fun Y cc my => hi Y (Finset.mem_filter.mpr ⟨Finset.mem_univ _,cc,my⟩)⟩

theorem obstruction_of_failure (hp : p.Prime) (size : Nat.card G = p^a)
    (bad : ¬Bound G) : Obstruction G p := by
  letI := Fintype.ofFinite (Subgroup G)
  have nc : ¬IsCyclic G := fun _ => bad (cyclic_count G).ge
  have ns : ¬Scarce G := fun hs => bad ((scarce_prime_gap hp size nc hs).trans (Nat.le_succ _))
  obtain ⟨X,hx⟩ := select_largest ns
  let S := Finset.univ.filter (fun U : Subgroup G => IsCyclic U ∧ X ≤ U)
  have ne : S.Nonempty := ⟨X,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hx.1,le_rfl⟩⟩
  obtain ⟨A,ha,hi⟩ := S.exists_max_image (fun U => Nat.card U) ne
  obtain ⟨ca,xa⟩ := (Finset.mem_filter.mp ha).2
  have ma (D : Subgroup G) (lt : A < D) (cy : IsCyclic D) : False :=
    lt.ne (eq_of_le_of_card_ge lt.le (hi D (Finset.mem_filter.mpr
      ⟨Finset.mem_univ _,cy,xa.trans lt.le⟩)))
  have thin := mt (bound_from_steps hp size A) bad
  push_neg at thin
  obtain ⟨J,H,aj,jh,sz,th⟩ := thin
  have hh := ma H (aj.trans_lt jh)
  have mh := thin_noncyclic th le_rfl jh.2 hh
  obtain ⟨y,yh,yj,my⟩ := good_crossing th jh hh
  exact ⟨X,A,J,H,hx,xa,ca,ma,aj,jh,sz,hh,th,mh,max_self mh,
    fun _ le h n => thin_noncyclic th le h n,
    fun _ h j => thin_center hp (IsPGroup.of_card size) jh.le
      (((contains_center hx.2.1).trans xa).trans aj) th h j,
    y,yh,yj,my,hx.2.2 _ ((zpowers y).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨y,rfl⟩) my⟩

/-- A strictly local reformulation for minimal counterexamples. -/
def Narrow (G : Type) [Group G] [Finite G] : Prop :=
  Remaining G ∧
  (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → Nat.card G ≠ p^2*q) ∧
  (Group.IsNilpotent G → ¬CubeFreeOrder G) ∧
  (∀ S : Finset ℕ, (∀ p ∈ S, Nat.Prime p) →
    (∑ p ∈ S, (outside G p).card) + 1 < target G) ∧
  (¬Group.IsNilpotent G ∨
    ∃ p a : ℕ, p.Prime ∧ Nat.card G = p^a ∧ Obstruction G p)

theorem refined_reduction :
    (∀ (X : Type) [Group X] [Finite X], ¬Quaternion X → Bound X) ↔
    (∀ (X : Type) [Group X] [Finite X], Narrow X → Bound X) := by
  rw [question_one_reduction]
  constructor
  · exact fun h X _ _ hx => h X hx.1
  intro h X _ _ hx
  by_contra bad
  apply bad
  apply h
  refine ⟨hx,fun _ _ hp hq ne size => bad (square_times_prime hp hq ne size),
    fun _ free => bad (cubefree_classification free).1,
    fun S pr => lt_of_not_ge (fun le => bad (bound_from_outside X S pr le)),?_⟩
  rcases hx.2.2.2.2 with nn|⟨⟨p,a,hp,hc⟩,_⟩
  · exact Or.inl nn
  exact Or.inr ⟨p,a,hp,hc,obstruction_of_failure hp hc bad⟩
end
end CD
