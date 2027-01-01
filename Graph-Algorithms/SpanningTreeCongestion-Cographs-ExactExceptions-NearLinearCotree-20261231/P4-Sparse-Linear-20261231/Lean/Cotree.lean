import Centroid
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {d : V → Int} {K p : Int}
variable {z : V} {n : Nat} {A B U I J L R S T C W : List V}

inductive Cotree (E : V → V → Prop) : List V → Prop
| leaf (x : V) : Cotree E [x]
| union {L R} : Cross (fun x y => ¬ E x y) L R →
    Cotree E L → Cotree E R → Cotree E (L++R)
| join {L R} : Cross E L R → Cotree E L → Cotree E R → Cotree E (L++R)

def Ambient (E : V → V → Prop) (d : V → Int) (U : List V) (p : Int) :=
  ∀ x ∈ U, d x = p + hits E x U

def Part (E : V → V → Prop) (d : V → Int) (n : Nat) (z : V) (U : List V) :=
  ∃ C, z ∈ C ∧ C ⊆ U ∧ (∀ x ∈ C, ∀ y ∈ U, E x y → y ∈ C) ∧ Layout E d n z C

theorem flip_cross (sym : ∀ x y, E x y → E y x) (e : Cross E L R) : Cross E R L :=
  fun x hx y hy => sym y x (e y hy x hx)

theorem full_part (hz : z ∈ U) (h : Layout E d n z U) : Part E d n z U :=
  ⟨U,hz,fun _ m => m,fun _ _ _ m _ => m,h⟩

theorem allhits {x : V} (h : ∀ y ∈ R, E x y) : hits E x R = R.length := by
  unfold hits
  rw [List.filter_eq_self.mpr (fun y hy => by simp [h y hy])]

theorem nohits {x : V} (h : ∀ y ∈ R, ¬ E x y) : hits E x R = 0 := by
  unfold hits
  rw [List.filter_eq_nil_iff.mpr (fun y hy => by simp [h y hy])]
  rfl

theorem Ambient.perm (h : Ambient E d L p) (e : L.Perm R) : Ambient E d R p := by
  intro x hx
  rw [←hits_perm E x e]
  exact h x (e.symm.subset hx)

theorem joined (h : Ambient E d (L++R) p) (e : Cross E L R) :
    Ambient E d L (p+R.length) := by
  intro x hx
  have a := h x (List.mem_append_left R hx)
  rw [hits_add,allhits (e x hx)] at a
  omega

theorem disjoined (h : Ambient E d (L++R) p) (e : Cross (fun x y => ¬ E x y) L R) :
    Ambient E d L p := by
  intro x hx
  have a := h x (List.mem_append_left R hx)
  rw [hits_add,nohits (e x hx)] at a
  omega

theorem embed_part (e : Cross (fun x y => ¬ E x y) L R)
    (h : Part E d n z L) : Part E d n z (L++R) := by
  obtain ⟨c,hz,sub,cl,ly⟩ := h
  refine ⟨c,hz,fun _ m => List.mem_append_left _ (sub m),?_,ly⟩
  intro x hx y hy xy
  rcases List.mem_append.mp hy with l|r
  · exact cl x hx y l xy
  · exact (e _ (sub hx) _ r xy).elim

theorem Part.perm (h : Part E d n z L) (e : L.Perm R) : Part E d n z R := by
  obtain ⟨c,hz,sub,cl,ly⟩ := h
  exact ⟨c,hz,fun _ m => e.subset (sub m),fun x hx y hy => cl x hx y (e.symm.subset hy),ly⟩

theorem build_join (sym : ∀ x y, E x y → E y x) (e : Cross E L R)
    (h : Ambient E d (L++R) p)
    (bnd : p=0 → ∀ x ∈ L, d x ≤ (R.length:Int)+L.length-2)
    (size : (p=0 ∧ 3 ≤ L.length ∧ 3 ≤ R.length) ∨ 2 ≤ p)
    (top : p=0 → n=L.length+R.length)
    (child : Part E d n z R) : Layout E d n z (L++R) := by
  obtain ⟨c,hz,sub,cl,ly⟩ := child
  have j : JoinData E d L R p :=
    ⟨e,joined h e,joined (h.perm List.perm_append_comm) (flip_cross sym e),bnd,size⟩
  exact .join j top hz sub cl ly

theorem component (sym : ∀ x y, E x y → E y x) (tree : Cotree E U)
    (amb : Ambient E d U p) (hp : 2 ≤ p) (hz : z ∈ U) : Part E d n z U := by
  induction tree generalizing p with
  | leaf x =>
    simp at hz
    subst x
    exact full_part (by simp) .leaf
  | @union L R e _ _ il ir =>
    rcases List.mem_append.mp hz with l|r
    · exact embed_part e (il (disjoined amb e) hp l)
    · have rev := flip_cross (E:=fun x y => ¬ E x y) (fun x y h t => h (sym y x t)) e
      exact (embed_part rev (ir (disjoined (amb.perm List.perm_append_comm) rev) hp r)).perm
        List.perm_append_comm
  | @join L R e _ _ il ir =>
    apply full_part hz
    have rev := flip_cross sym e
    have am := amb.perm List.perm_append_comm
    rcases List.mem_append.mp hz with l|r
    · have child := il (joined amb e) (by omega) l
      exact .reorder List.perm_append_comm
        (build_join sym rev am (by omega) (.inr hp) (by omega) child)
    · have child := ir (joined am rev) (by omega) r
      exact build_join sym e amb (by omega) (.inr hp) (by omega) child

theorem layout_large (sym : ∀ x y, E x y → E y x)
    (e : Cross E L R) (tl : Cotree E L) (tr : Cotree E R)
    (la : 3 ≤ L.length) (lb : 3 ≤ R.length)
    (amb : Ambient E d (L++R) 0)
    (bnd : ∀ x ∈ L++R, d x ≤ ((L++R).length:Int)-2)
    (hz : z ∈ L++R) : Layout E d (L++R).length z (L++R) := by
  have rev := flip_cross sym e
  have am := amb.perm List.perm_append_comm
  rcases List.mem_append.mp hz with l|r
  · refine .reorder List.perm_append_comm (build_join sym rev am ?_ (.inl ⟨rfl,lb,la⟩)
      (by simp [Nat.add_comm]) (component sym tl (joined amb e) (by omega) l))
    intro _ x hx
    have h := bnd x (List.mem_append_right _ hx)
    simp at h
    omega
  · refine build_join sym e amb ?_ (.inl ⟨rfl,la,lb⟩) (by simp)
      (component sym tr (joined am rev) (by omega) r)
    intro _ x hx
    have h := bnd x (List.mem_append_left _ hx)
    simp at h
    omega

/-- A binary root join with both sides of order at least three. All
ambient degrees are defined by edge counts in the conclusion and input. -/
theorem cograph_large_join (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (e : Cross E L R) (tl : Cotree E L) (tr : Cotree E R)
    (la : 3 ≤ L.length) (lb : 3 ≤ R.length)
    (nd : (L++R).Nodup)
    (bnd : ∀ x ∈ L++R, hits E x (L++R) ≤ ((L++R).length:Int)-2)
    (deg : ∀ x, hits E x (L++R) ≤ K)
    (fan : Fan E (fun x => hits E x (L++R)) K (L++R).length z S)
    (all : (L++R).Perm (z::S)) :
    Quasi E (fun x => hits E x (L++R)) K (L++R) := by
  have hz : z ∈ L++R := all.symm.subset (by simp)
  have amb : Ambient E (fun x => hits E x (L++R)) (L++R) 0 := by
    intro x _; simp
  exact centroid_to_quasi sym irr deg (layout_large sym e tl tr la lb amb bnd hz) fan nd all
end Congestion
#print axioms Congestion.cograph_large_join
