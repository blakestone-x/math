import Chain
open Subgroup
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {p a : ℕ} {J H : Subgroup G}
local instance subFT2 : Fintype (Subgroup G) := Fintype.ofFinite _

omit [Finite G] in
theorem complement_generates {D K : Subgroup G} (out : ¬D ≤ J)
    (all : ∀ x ∈ D, x ∉ J → x ∈ K) : D ≤ K := by
  change ¬∀ x ∈ D, x ∈ J at out
  push_neg at out
  obtain ⟨x,xd,xj⟩ := out
  intro y yd
  by_cases yj : y ∈ J
  · have xy : x*y ∉ J := fun he => xj ((J.mul_mem_cancel_right yj).mp he)
    exact (K.mul_mem_cancel_left (all x xd xj)).mp (all _ (D.mul_mem xd yd) xy)
  exact all y yd yj

/-- At a thin step even the smaller crossing noncyclic subgroups maximize. -/
theorem thin_noncyclic (th : Thin J H) {D : Subgroup G} (dh : D ≤ H)
    (out : ¬D ≤ J) (nc : ¬ IsCyclic D) : Maximal D := by
  by_contra bad
  have all (x : G) (xd : x ∈ D) (xj : x ∉ J) : Maximal (zpowers x) := by
    by_contra om
    have eq := th _ _ dh (zpowers_le.mpr (dh xd)) out (by simpa using xj) bad om
    exact nc (D.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,eq.symm⟩)
  let S := (Finset.univ : Finset (Subgroup G)).filter fun K => K ≤ D ∧ Maximal K
  have ne : S.Nonempty := by
    have hx : ¬∀ x ∈ D, x ∈ J := out
    push_neg at hx
    obtain ⟨x,xd,xj⟩ := hx
    exact ⟨zpowers x,Finset.mem_filter.mpr ⟨Finset.mem_univ _,zpowers_le.mpr xd,all x xd xj⟩⟩
  obtain ⟨K,hk,hi⟩ := S.exists_max_image (fun U => Nat.card U) ne
  obtain ⟨kd,mk⟩ := (Finset.mem_filter.mp hk).2
  have dk : D ≤ K := by
    apply complement_generates out
    intro x xd xj
    have hs : K ⊔ zpowers x ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      sup_le kd (zpowers_le.mpr xd),(max_lattice mk (all x xd xj)).2⟩
    have eq : K = K ⊔ zpowers x := eq_of_le_of_card_ge le_sup_left (hi _ hs)
    exact zpowers_le.mp (show zpowers x ≤ K from eq.symm ▸ (show zpowers x ≤ K ⊔ zpowers x from le_sup_right))
  exact bad ((le_antisymm kd dk) ▸ mk)

/-- The cyclic p-group chain property, stated for ambient subgroups. -/
theorem nested (hp : p.Prime) (pg : IsPGroup p G)
    {K U V : Subgroup G} [IsCyclic K] (uk : U ≤ K) (vk : V ≤ K) :
    U ≤ V ∨ V ≤ U := by
  haveI := Fact.mk hp
  suffices cmp : ∀ B D : Subgroup G, B ≤ K → D ≤ K → Nat.card B ≤ Nat.card D → B ≤ D by
    exact (le_total (Nat.card U) (Nat.card V)).imp (cmp U V uk vk) (cmp V U vk uk)
  intro B D bk dk le
  obtain ⟨n,hn⟩ := (pg.to_subgroup B).exists_card_eq
  have pn : p^n ≤ Nat.card D := hn ▸ le
  obtain ⟨E,ed,he⟩ := Sylow.exists_subgroup_le_card_pow_prime_of_le_card hp pg pn
  have ek := ed.trans dk
  have heq : B.subgroupOf K = E.subgroupOf K := by
    apply sizes_inj
    apply Subtype.ext
    change Nat.card (B.subgroupOf K) = Nat.card (E.subgroupOf K)
    rw [Nat.card_congr (subgroupOfEquivOfLe bk).toEquiv,
      Nat.card_congr (subgroupOfEquivOfLe ek).toEquiv,hn,he]
  have eq := congrArg (Subgroup.map K.subtype) heq
  rw [map_subgroupOf_eq_of_le bk,map_subgroupOf_eq_of_le ek] at eq
  exact eq.symm ▸ ed

/-- Even the possible omitted crossing cyclic subgroup contains the whole center. -/
theorem thin_center (hp : p.Prime) (pg : IsPGroup p G)
    (jh : J ≤ H) (cj : center G ≤ J) (th : Thin J H)
    {x : G} (xh : x ∈ H) (xj : x ∉ J) : center G ≤ zpowers x := by
  by_cases mx : Maximal (zpowers x)
  · exact contains_center mx
  intro z hz
  have zj := cj hz
  have yj : x*z ∉ J := fun h => xj ((J.mul_mem_cancel_right zj).mp h)
  have zh := jh zj
  have zy : z ∈ zpowers (x*z) := by
    by_cases my : Maximal (zpowers (x*z))
    · exact contains_center my hz
    have eq := th _ _ (zpowers_le.mpr xh) (zpowers_le.mpr (H.mul_mem xh zh))
      (by simpa using xj) (by simpa using yj) mx my
    exact ((zpowers (x*z)).mul_mem_cancel_left (eq ▸ mem_zpowers x)).mp (mem_zpowers _)
  have xy := ((zpowers (x*z)).mul_mem_cancel_right zy).mp (mem_zpowers _)
  haveI := (zpowers (x*z)).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x*z,rfl⟩
  rcases nested hp pg (zpowers_le.mpr zy) (zpowers_le.mpr xy) with h|h
  · exact zpowers_le.mp h
  exact (xj (zpowers_le.mp (h.trans (zpowers_le.mpr zj)))).elim

omit [Finite G] in
/-- A noncyclic upper term at a thin step has a maximizing cyclic crossing. -/
theorem good_crossing (th : Thin J H) (lt : J < H) (nc : ¬ IsCyclic H) :
    ∃ x ∈ H, x ∉ J ∧ Maximal (zpowers x) := by
  by_contra! all
  have h : ¬∀ x ∈ H, x ∈ J := lt.2
  push_neg at h
  obtain ⟨x,xh,xj⟩ := h
  apply nc
  apply H.isCyclic_iff_exists_zpowers_eq_top.mpr
  refine ⟨x, le_antisymm (zpowers_le.mpr xh) (complement_generates lt.2 ?_)⟩
  intro y yh yj
  have eq := th _ _ (zpowers_le.mpr yh) (zpowers_le.mpr xh)
    (by simpa using yj) (by simpa using xj) (all y yh yj) (all x xh xj)
  exact eq ▸ mem_zpowers y
end
end CD
