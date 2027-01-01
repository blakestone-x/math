import Cotree
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {d : V → Int} {K : Int}
variable {z x : V} {n : Nat} {A B U I J L R S T C W : List V}

def Safe (E : V → V → Prop) (d : V → Int) (K : Int) (U S : List V) :=
  ∀ T, U.Perm (S++T) → boundary E d S ≤ K ∧ boundary E d T ≤ K

/-- Rooted trees, built by grafting one child at a time. S excludes the
root. A permutation of U at the outermost call enforces exact coverage. -/
inductive Tree (E : V → V → Prop) (d : V → Int) (K : Int) (U : List V) :
    V → List V → Prop
| nil (r) : Tree E d K U r []
| graft {r x C T} : E r x → Safe E d K U (x::C) →
    Tree E d K U x C → Tree E d K U r T → Tree E d K U r ((x::C)++T)

def Feasible (E : V → V → Prop) (d : V → Int) (K : Int) (U : List V) :=
  ∃ z S, U.Perm (z::S) ∧ Tree E d K U z S

theorem flip_safe (sf : Safe E d K U S) (eq : U.Perm (S++T)) :
    Safe E d K U T := by
  intro w hw
  have tw := (eq.trans List.perm_append_comm).symm.trans hw
  have sw := (List.perm_append_left_iff _).mp tw
  rw [←boundary_perm E d sw]
  exact ⟨(sf T eq).2,(sf T eq).1⟩

theorem Tree.propagate (tr : Tree E d K U z S) (P : V → Prop) (h : P z)
    (cl : ∀ i ∈ z::S, P i → ∀ j ∈ S, E i j → P j) : ∀ j ∈ S, P j := by
  induction tr with
  | nil => simp
  | @graft r x c t edge _ _ _ ic it =>
    have px := cl r (by simp) h x (by simp) edge
    intro j hj
    rcases List.mem_append.mp hj with m | m
    · rcases List.mem_cons.mp m with e | m
      · exact e.symm ▸ px
      · exact ic px (fun i hi pi a ha => cl i (List.mem_cons_of_mem _ (List.mem_append_left _ hi))
          pi a (List.mem_append_left _ (List.mem_cons_of_mem _ ha))) j m
    · apply it h _ j m
      intro i hi pi a ha
      apply cl i _ pi a (List.mem_append_right _ ha)
      simp at hi ⊢
      rcases hi with e|e
      · exact .inl e
      · exact .inr (.inr (.inr e))

theorem child_attached (e : E z x) (tr : Tree E d K U x C) : Attached E z (x::C) := by
  intro P h cl
  have px := cl z (by simp) h x (by simp) e
  intro j hj
  rcases List.mem_cons.mp hj with eq | m
  · exact eq.symm ▸ px
  · exact tr.propagate P px (fun i hi pi a ha =>
      cl i (List.mem_cons_of_mem _ hi) pi a (List.mem_cons_of_mem _ ha)) j m

theorem Fan.append (f : Fan E d K n z S) (g : Fan E d K n z T) :
    Fan E d K n z (S++T) := by
  induction f with
  | nil => exact g
  | add a b c _ ih =>
    rw [List.append_assoc]
    exact .add a b c ih

theorem big_or_fan (tr : Tree E d K U z S) (cover : U.Perm (S++W)) :
    Fan E d K U.length z S ∨
    ∃ x C T, U.length < 2*(x::C).length ∧ S.Perm ((x::C)++T) ∧
      E z x ∧ Safe E d K U (x::C) ∧ Tree E d K U x C ∧ Tree E d K U z T := by
  induction tr generalizing W with
  | nil => exact .inl .nil
  | @graft r x c t edge sf tc tt _ ih =>
    by_cases big : U.length < 2*(x::c).length
    · exact .inr ⟨x,c,t,big,.refl _,edge,sf,tc,tt⟩
    rw [List.append_assoc] at cover
    have rest := cover.trans (List.perm_append_comm_assoc _ _ _)
    rcases ih rest with ok | ⟨y,b,l,large,hp,ey,sy,ty,tl⟩
    · exact .inl (.add (child_attached edge tc) (by omega) (sf _ cover).1 ok)
    · refine .inr ⟨y,b,(x::c)++l,large,?_,ey,sy,ty,.graft edge sf tc tl⟩
      exact (hp.append_left _).trans (List.perm_append_comm_assoc _ _ _)

theorem descend {z : V} {S W : List V} (sym : ∀ x y, E x y → E y x) (tr : Tree E d K U z S)
    (cover : U.Perm (z::(W++S))) (out : Fan E d K U.length z W)
    (graft : ∀ T, Tree E d K U z T → Tree E d K U z (W++T)) :
    ∃ r s, U.Perm (r::s) ∧ Fan E d K U.length r s := by
  have eq : U.Perm (S++(z::W)) := cover.trans
    (List.perm_append_comm (l₁:=z::W) (l₂:=S))
  rcases big_or_fan tr eq with f | ⟨x,c,t,large,hp,e,sf,tc,tt⟩
  · exact ⟨z,W++S,cover,out.append f⟩
  have whole : U.Perm ((x::c)++(z::(W++t))) := by
    have a := cover.trans ((hp.append_left W).cons z)
    exact a.trans (List.perm_append_comm_assoc (z::W) (x::c) t)
  have len := whole.length_eq
  have sh : 2*(z::(W++t)).length ≤ U.length := by
    simp only [List.length_append,List.length_cons] at len large ⊢
    omega
  have back := graft t tt
  have ex := sym _ _ e
  have rev := flip_safe sf whole
  have fan : Fan E d K U.length x (z::(W++t)) := by
    simpa using (Fan.add (child_attached ex back) sh (sf _ whole).2
      (Fan.nil (E:=E) (d:=d) (K:=K) (n:=U.length) (z:=x)))
  have next := whole.trans ((List.perm_append_comm (l₁:=c) (l₂:=z::(W++t))).cons x)
  exact descend sym tc next fan (fun _ t' => .graft ex rev back t')
termination_by S.length
decreasing_by
  have l := hp.length_eq
  simp only [List.length_append,List.length_cons] at l
  omega

theorem centroid (sym : ∀ x y, E x y → E y x) (tr : Feasible E d K U) :
    ∃ z s, U.Perm (z::s) ∧ Fan E d K U.length z s := by
  obtain ⟨z,s,h,t⟩ := tr
  exact descend (W:=[]) sym t h .nil (fun _ a => a)

theorem large_join_tree (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (e : Cross E L R) (tl : Cotree E L) (tr : Cotree E R)
    (la : 3 ≤ L.length) (lb : 3 ≤ R.length)
    (nd : (L++R).Nodup)
    (bnd : ∀ x ∈ L++R, hits E x (L++R) ≤ ((L++R).length:Int)-2)
    (deg : ∀ x, hits E x (L++R) ≤ K)
    (tree : Feasible E (fun x => hits E x (L++R)) K (L++R)) :
    Quasi E (fun x => hits E x (L++R)) K (L++R) := by
  obtain ⟨_,_,hp,fan⟩ := centroid sym tree
  exact cograph_large_join sym irr e tl tr la lb nd bnd deg fan hp
end Congestion
#print axioms Congestion.large_join_tree
