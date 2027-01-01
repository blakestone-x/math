import Trees
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {d : V → Int} {K : Int}
variable {z x : V} {A B U L R S T C W : List V}

theorem arcs_flip (sym : ∀ x y, E x y → E y x) (s t : List V) :
    arcs E s t = arcs E t s := by
  have one (x : V) (a : List V) : arcs E a [x] = hits E x a := by
    induction a with
    | nil => simp [arcs,hits]
    | cons y ys ih =>
      rw [arcs,ih]
      by_cases ex : E x y
      · simp [hits,ex,sym _ _ ex,Int.add_comm]
      · have ey : ¬ E y x := fun h => ex (sym _ _ h)
        simp [hits,ex,ey]
  induction s with
  | nil => rw [arcs]; clear one; induction t with
           | nil => rfl
           | cons x xs ih => simp [arcs,hits,←ih]
  | cons x xs ih =>
    rw [arcs,ih,show x::xs=[x]++xs from rfl,arcs_right,one]

theorem cross_eq (amb : Ambient E d U 0) (eq : U.Perm (S++T)) :
    boundary E d S = arcs E S T := by
  have m := amb.perm eq
  have e : volume d S = 0*(S.length:Int)+arcs E S (S++T) :=
    volume_side 0 (fun _ h => m _ (List.mem_append_left _ h))
  rw [arcs_right] at e
  unfold boundary
  omega

theorem protect (sym : ∀ x y, E x y → E y x) (amb : Ambient E d U 0)
    (h : boundary E d S ≤ K) : Safe E d K U S := by
  intro t eq
  refine ⟨h,?_⟩
  rw [cross_eq amb (eq.trans List.perm_append_comm),arcs_flip sym]
  rwa [cross_eq amb eq] at h

theorem single_safe (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) (h : d x ≤ K) : Safe E d K U [x] := by
  apply protect sym amb
  simp [boundary,volume,arcs,hits,irr,h]

theorem pair_safe (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) {y : V} (link : Link E d K x y) :
    Safe E d K U [x,y] := by
  apply protect sym amb
  obtain ⟨xy,k⟩ := link
  have yx := sym _ _ xy
  simp [boundary,volume,arcs,hits,irr,xy,yx]
  omega

theorem arms_to_tree (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) (h : Arms E d K z S) :
    ∃ T, S.Perm T ∧ Tree E d K U z T := by
  induction h with
  | nil => exact ⟨[],.refl _,.nil _⟩
  | @single x l e k _ ih =>
    obtain ⟨t,p,m⟩ := ih
    exact ⟨x::t,p.cons x,.graft e (single_safe sym irr amb k) (.nil _) m⟩
  | @double x y l e a k _ ih =>
    obtain ⟨t,p,m⟩ := ih
    have child : Tree E d K U x [y] := .graft a.1 (single_safe sym irr amb k) (.nil _) (.nil _)
    exact ⟨x::y::t,(p.cons y).cons x,.graft e (pair_safe sym irr amb a) child m⟩
  | perm _ eq ih =>
    obtain ⟨t,p,m⟩ := ih
    exact ⟨t,eq.symm.trans p,m⟩

theorem realise (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) (q : Quasi E d K U) : Feasible E d K U := by
  obtain ⟨r,s,eq,a⟩ := q
  obtain ⟨t,st,tr⟩ := arms_to_tree sym irr amb a
  exact ⟨r,t,eq.trans (st.cons _),tr⟩

theorem large_join_iff (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (e : Cross E L R) (tl : Cotree E L) (tr : Cotree E R)
    (la : 3 ≤ L.length) (lb : 3 ≤ R.length)
    (nd : (L++R).Nodup)
    (bnd : ∀ x ∈ L++R, hits E x (L++R) ≤ ((L++R).length:Int)-2)
    (deg : ∀ x, hits E x (L++R) ≤ K) :
    Feasible E (fun x => hits E x (L++R)) K (L++R) ↔
    Quasi E (fun x => hits E x (L++R)) K (L++R) :=
  ⟨large_join_tree sym irr e tl tr la lb nd bnd deg,realise sym irr (by intro x _; simp)⟩

end Congestion
#print axioms Congestion.large_join_iff
