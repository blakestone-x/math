import Cuts
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {d : V → Int} {K p : Int}
variable {z : V} {n : Nat} {A B U I J L R S T C W : List V}

/-- Induction principle for reachability from z in the branch plus z. -/
def Attached (E : V → V → Prop) (z : V) (S : List V) :=
  ∀ P : V → Prop, P z →
    (∀ x ∈ z::S, P x → ∀ y ∈ S, E x y → P y) → ∀ x ∈ S, P x

/-- Concatenation of branch vertex lists, without the center. Each
branch carries the two original centroid and boundary conditions. -/
inductive Fan (E : V → V → Prop) (d : V → Int) (K : Int) (n : Nat) (z : V) :
    List V → Prop
| nil : Fan E d K n z []
| add {S T : List V} : Attached E z S → 2*S.length ≤ n → boundary E d S ≤ K →
    Fan E d K n z T → Fan E d K n z (S++T)

/-- General join case of the cotree spine. In each join the center lies
in a component C of the right child R, with no edges from C to R minus C.
All lists L and R denote full sides, independent of any branch choices. -/
inductive Layout (E : V → V → Prop) (d : V → Int) (n : Nat) (z : V) : List V → Prop
| leaf : Layout E d n z [z]
| join {L R C : List V} {p : Int} : JoinData E d L R p → (p=0 → n=L.length+R.length) →
    z ∈ C → C ⊆ R → (∀ x ∈ C, ∀ y ∈ R, E x y → y ∈ C) →
    Layout E d n z C → Layout E d n z (L++R)
| reorder {S T : List V} : S.Perm T → Layout E d n z S → Layout E d n z T


theorem prefix_left {a b : Int} (h : Pieces d K a b p A B) (s : List V) :
    Pieces d K a b p (s++A) B := by
  induction s with
  | nil => exact h
  | cons x xs ih => exact .pure ih

theorem permstep (s : S.Perm (I++J)) (t : T.Perm (A++(B++W))) :
    (S++T).Perm ((I++A)++((J++B)++W)) := by
  have g := (s.append t).trans (mix I J A (B++W))
  simp only [List.append_assoc] at g ⊢
  exact g

theorem partition (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (jn : JoinData E d L R p) (top : p=0 → n=L.length+R.length)
    (zc : z ∈ C) (cr : C ⊆ R) (closed : ∀ x ∈ C, ∀ y ∈ R, E x y → y ∈ C)
    (fan : Fan E d K n z S) (nd : (z::S).Nodup) (sub : S ⊆ L++R) :
    ∃ A B W, S.Perm (A++(B++W)) ∧ A ⊆ L ∧ B ⊆ R ∧ W ⊆ C ∧
      Pieces d K L.length R.length p A B ∧ Fan E d K n z W := by
  induction fan with
  | nil => exact ⟨[],[],[],.refl _,by simp,by simp,by simp,.nil,.nil⟩
  | @add S T touch half cap _ ih =>
    rw [List.nodup_cons] at nd
    have ns := (peel nd.2).1
    have nt := (peel nd.2).2
    have nzs : z ∉ S := fun m => nd.1 (List.mem_append_left _ m)
    have nzt : z ∉ T := fun m => nd.1 (List.mem_append_right _ m)
    obtain ⟨a,b,w,ht,al,br,wc,pieces,fw⟩ := ih (List.nodup_cons.mpr ⟨nzt,nt⟩)
      (fun _ h => sub (List.mem_append_right _ h))
    obtain ⟨i,j,hs,il,jr⟩ := split_list (S:=S) (L:=L) (R:=R)
      (fun _ h => sub (List.mem_append_left _ h))
    by_cases hi : i=[]
    · have sr : S ⊆ R := by
        rw [hi,List.nil_append] at hs
        exact fun _ m => jr (hs.subset m)
      have sc : S ⊆ C := touch (fun x => x ∈ C) zc (fun x _ hx y hy e => closed x hx y (sr hy) e)
      refine ⟨a,b,S++w,?_,al,br,?_,pieces,.add touch half cap fw⟩
      · apply (ht.append_left S).trans
        apply (List.perm_append_comm_assoc S a _).trans
        exact (List.perm_append_comm_assoc S b w).append_left a
      · intro x hx
        exact (List.mem_append.mp hx).elim (fun m => sc m) (fun m => wc m)
    have incl : i++a ⊆ L := by
      intro x hx
      exact (List.mem_append.mp hx).elim (fun m => il m) (fun m => al m)
    by_cases hj : j=[]
    · subst j
      exact ⟨i++a,b,w,permstep hs ht,incl,br,wc,prefix_left pieces i,fw⟩
    have nn := peel (hs.nodup_iff.mp ns)
    obtain ⟨l,ll⟩ := complete_list il nn.1
    obtain ⟨r,rr⟩ := complete_list jr nn.2
    have rn : r ≠ [] := by
      intro eq
      have m := rr.subset (cr zc)
      simp [eq] at m
      exact nzs (hs.symm.subset (List.mem_append_right _ m))
    have cut := cap
    rw [boundary_perm E d hs,cut_identity sym jn ll rr] at cut
    have lim : p=0 → 2*(i.length+j.length) ≤ L.length+R.length := by
      intro hp
      rw [hs.length_eq,List.length_append,top hp] at half
      exact half
    have sl := from_cut sym irr jn ll rr hi hj rn lim cut
    refine ⟨i++a,j++b,w,permstep hs ht,incl,?_,wc,.mixed sl pieces,fw⟩
    intro x hx
    exact (List.mem_append.mp hx).elim (fun m => jr m) (fun m => br m)

theorem to_spine (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (layout : Layout E d n z U) (fan : Fan E d K n z S)
    (nd : (z::S).Nodup) (sub : z::S ⊆ U) : Spine E d K (z::S) := by
  induction layout generalizing S with
  | leaf =>
    cases S with
    | nil => exact .leaf _
    | cons x xs =>
      have h := sub (by simp : x ∈ z::x::xs)
      simp at h
      subst x
      simp at nd
  | reorder eq _ ih => exact ih fan nd (fun _ h => eq.symm.subset (sub h))
  | @join L R C p jn top zc cr closed _ ih =>
    obtain ⟨a,b,w,perm,al,br,wc,pcs,fw⟩ := partition sym irr jn top zc cr closed fan nd
      (fun _ h => sub (List.mem_cons_of_mem _ h))
    have eq : (z::S).Perm (a++(b++(z::w))) :=
      ((perm.cons z).trans List.perm_middle.symm).trans
        ((List.perm_middle (a:=z) (l₁:=b) (l₂:=w)).symm.append_left a)
    have nn := eq.nodup_iff.mp nd
    have subc : z::w ⊆ C := by
      intro x hx
      rcases List.mem_cons.mp hx with e | m
      · exact e.symm ▸ zc
      · exact wc m
    have child := ih fw (peel (peel nn).2).2 subc
    have sb : b++(z::w) ⊆ R := by
      intro x hx
      exact (List.mem_append.mp hx).elim (fun h => br h) (fun h => cr (subc h))
    have frame := makeFrame sym irr jn al sb nn
    have cross : Cross E a (z::w) := fun _ m _ h => jn.cross _ (al m) _ (cr (subc h))
    exact .reorder eq.symm (.join frame cross pcs child)

/-- General centroid-to-quasi-star theorem. The input contains no matching,
no assignment of branches to a join, and no hypothesis about smaller stars. -/
theorem centroid_to_quasi (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (deg : ∀ w, d w ≤ K) (layout : Layout E d n z U)
    (fan : Fan E d K n z S) (nd : U.Nodup) (all : U.Perm (z::S)) :
    Quasi E d K U := by
  have cert := to_spine sym irr layout fan (all.nodup_iff.mp nd) all.symm.subset
  exact replacement deg sym irr (.reorder all.symm cert)

end Congestion
#print axioms Congestion.centroid_to_quasi
