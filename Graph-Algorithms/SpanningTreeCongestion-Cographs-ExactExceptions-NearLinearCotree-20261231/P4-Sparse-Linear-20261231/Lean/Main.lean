import Classify
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {d : V → Int} {K : Int}
variable {z x y : V} {A B U L R S T C D H : List V}

def Separates (E : V → V → Prop) (d : V → Int) (K : Int) (U : List V) (x y : V) :=
  ∃ W, W ⊆ U ∧ W.Nodup ∧ Safe E d K U W ∧
    ((x ∈ W ∧ y ∉ W) ∨ (y ∈ W ∧ x ∉ W))

theorem separate (tr : Tree E d K U z S) (sub : z::S ⊆ U)
    (nd : (z::S).Nodup) (mx : x ∈ z::S) (my : y ∈ z::S) (ne : x ≠ y) :
    Separates E d K U x y := by
  induction tr with
  | nil => simp at mx my; exact (ne (mx.trans my.symm)).elim
  | @graft r a c t _ sf _ _ ih it =>
    have f : a::c ⊆ U := fun _ m => sub (List.mem_cons_of_mem _ (List.mem_append_left _ m))
    have nn := List.nodup_cons.mp nd
    have g := (peel nn.2).1
    by_cases hx : x ∈ a::c
    · by_cases hy : y ∈ a::c
      · exact ih f g hx hy
      · exact ⟨a::c,f,g,sf,.inl ⟨hx,hy⟩⟩
    by_cases hy : y ∈ a::c
    · exact ⟨a::c,f,g,sf,.inr ⟨hy,hx⟩⟩
    have right : ∀ w ∈ r::((a::c)++t), w ∉ a::c → w ∈ r::t := by
      intro w mw nw
      rcases List.mem_cons.mp mw with eq|m
      · exact List.mem_cons.mpr (.inl eq)
      · exact List.mem_cons_of_mem _ ((List.mem_append.mp m).resolve_left nw)
    refine it ?_ (List.nodup_cons.mpr ⟨fun h => nn.1 (List.mem_append_right _ h),
      (peel nn.2).2⟩) (right _ mx hx) (right _ my hy)
    intro w hw
    rcases List.mem_cons.mp hw with eq|m
    · exact sub (by simp [eq])
    · exact sub (List.mem_cons_of_mem _ (List.mem_append_right _ m))

theorem directed_cut (tr : Tree E d K U z S) (all : U.Perm (z::S))
    (nd : U.Nodup) (mx : x ∈ U) (my : y ∈ U) (ne : x ≠ y) :
    ∃ I J, U.Perm (I++J) ∧ x ∈ I ∧ y ∈ J ∧ boundary E d I ≤ K := by
  obtain ⟨w,sub,nn,sf,split⟩ := separate tr all.symm.subset
    (all.nodup_iff.mp nd) (all.subset mx) (all.subset my) ne
  obtain ⟨t,eq⟩ := complete_list sub nn
  rcases split with ⟨a,b⟩|⟨a,b⟩
  · exact ⟨w,t,eq,a,(List.mem_append.mp (eq.subset my)).resolve_left b,(sf _ eq).1⟩
  · exact ⟨t,w,eq.trans List.perm_append_comm,(List.mem_append.mp (eq.subset mx)).resolve_left b,
      a,(sf _ eq).2⟩

theorem universal_iff (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (nd : U.Nodup) (uni : Universal E U) (amb : Ambient E d U 0) :
    Feasible E d K U ↔ Quasi E d K U := by
  refine ⟨?_,realise sym irr amb⟩
  rintro ⟨r,s,eq,tree⟩
  obtain ⟨v,l,vl,star⟩ := uni
  have nv := (List.nodup_cons.mp (vl.nodup_iff.mp nd)).1
  have mv : v ∈ U := vl.symm.subset (by simp)
  have gl : ∀ a ∈ l, d a ≤ K := by
    intro a ma
    have av : a ≠ v := fun h => nv (h ▸ ma)
    have m := vl.symm.subset (List.mem_cons_of_mem v ma)
    obtain ⟨i,j,ij,ai,vj,cost⟩ := directed_cut tree eq nd m mv av
    obtain ⟨rest,pr⟩ := extract ai
    have q := ij.trans (pr.append_right j)
    have ni := (q.nodup_iff.mp nd)
    have inside : a::rest ⊆ l := by
      intro y hy
      have h := vl.subset (q.symm.subset (List.mem_append_left j hy))
      apply (List.mem_cons.mp h).resolve_left
      intro yv
      subst y
      obtain ⟨b,hb⟩ := extract hy
      exact (List.nodup_cons.mp ((hb.append_right j).nodup_iff.mp ni)).1 (List.mem_append_right _ vj)
    have gr : Cross E rest [v] := by
      intro x hx w hw
      simp at hw
      subst w
      exact sym _ _ (star _ (inside (List.mem_cons_of_mem _ hx)))
    obtain ⟨t,jt⟩ := extract vj
    have cnt : arcs E rest [v] ≤ arcs E rest j := by
      rw [arcs_perm E (.refl _) jt,show v::t=[v]++t from rfl,arcs_right]
      have := arcs_nonneg E rest t
      omega
    rw [arcs_all gr,List.length_cons,List.length_nil] at cnt
    have lim := hits_self irr ai
    have deg := amb _ m
    rw [hits_perm E a ij,hits_add] at deg
    rw [cross_eq amb ij,arcs_perm E pr (.refl _),arcs] at cost
    have leng := pr.length_eq
    rw [List.length_cons] at leng
    simp at cnt
    omega
  have base : ∀ t : List V, t ⊆ l → Arms E d K v t := by
    intro t
    induction t with
    | nil => exact fun _ => .nil
    | cons x xs ih =>
      intro sub
      have inL := sub (by simp : x ∈ x::xs)
      exact .single (star _ inL) (gl _ inL) (ih (fun _ a => sub (List.mem_cons_of_mem _ a)))
  exact ⟨v,l,vl,base l (fun _ a => a)⟩

theorem nonexceptional (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (nd : U.Nodup) (univ : ∀ x, x ∈ U) (root : Joined E U) (ne : ¬ ExceptionalForm E U) :
    Feasible E (fun x => hits E x U) K U ↔ Quasi E (fun x => hits E x U) K U := by
  by_cases yes : Universal E U
  · exact universal_iff sym irr nd yes (by intro x _; simp)
  exact regular_join_iff sym irr nd univ root yes ne

def Optimum (P : Int → Prop) (n : Int) :=
  P n ∧ ∀ k, P k → n ≤ k

noncomputable def degree (E : V → V → Prop) (U : List V) (x : V) := hits E x U

theorem min_list (f : V → Int) (h : S ≠ []) :
    ∃ x ∈ S, ∀ y ∈ S, f x ≤ f y := by
  induction S with
  | nil => exact (h rfl).elim
  | cons x xs ih =>
    by_cases e : xs=[]
    · subst xs; exact ⟨x,by simp,by simp⟩
    obtain ⟨y,hy,least⟩ := ih e
    by_cases b : f x ≤ f y
    · refine ⟨x,by simp,?_⟩
      intro z m
      rcases List.mem_cons.mp m with d|d
      · rw [d]; omega
      · exact Int.le_trans b (least _ d)
    · refine ⟨y,List.mem_cons_of_mem _ hy,?_⟩
      intro z m
      rcases List.mem_cons.mp m with d|d
      · rw [d]; omega
      · exact least _ d

theorem exceptional (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (nd : U.Nodup) (univ : ∀ x, x ∈ U) {u v : V} {D : List V}
    (g : Hubs E U u v C D) :
    Optimum (fun k => Feasible E (degree E U) k U) (C++D).length ∧
    ∃ x ∈ C++D, (∀ w ∈ C++D, degree E (C++D) x ≤ degree E (C++D) w) ∧
      Optimum (fun k => Quasi E (degree E U) k U)
        ((C++D).length+degree E (C++D) x) := by
  obtain ⟨x,hx,least⟩ := min_list (degree E (C++D))
    (S:=C++D) (by have := g.nonempty.1; simp [this])
  exact ⟨hubs_exact sym irr nd univ g,x,hx,least,
    hubs_quasi sym irr (by intro a _; simp [degree]) nd univ g hx least⟩

/-- A connected cograph is a singleton or a root join of nonempty
binary cotrees. The singleton has optimum zero for nonnegative thresholds. -/
def ConnectedCotree (E : V → V → Prop) (U : List V) :=
  (∃ z, U=[z]) ∨ Joined E U

theorem structural (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (nd : U.Nodup) (univ : ∀ x, x ∈ U) (root : ConnectedCotree E U) :
    (¬ ExceptionalForm E U →
      ∀ k, Feasible E (degree E U) k U ↔ Quasi E (degree E U) k U) ∧
    (∀ u v C D, Hubs E U u v C D →
      Optimum (fun k => Feasible E (degree E U) k U) (C++D).length ∧
      ∃ x ∈ C++D, (∀ w ∈ C++D, degree E (C++D) x ≤ degree E (C++D) w) ∧
        Optimum (fun k => Quasi E (degree E U) k U)
          ((C++D).length+degree E (C++D) x)) := by
  constructor
  · intro ne k
    rcases root with ⟨z,eq⟩ | j
    · subst U
      have uni : Universal E [z] := ⟨z,[],.refl _,by simp⟩
      exact universal_iff sym irr nd uni (by intro a _; simp [degree])
    · exact nonexceptional sym irr nd univ j ne
  · intro u v c d g
    exact exceptional sym irr nd univ g
end Congestion
#print axioms Congestion.structural
#check Congestion.structural
