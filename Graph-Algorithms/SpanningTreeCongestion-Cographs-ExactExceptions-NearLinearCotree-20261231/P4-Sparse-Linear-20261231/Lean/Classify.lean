import Hubs
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {d : V → Int} {K : Int}
variable {z x y : V} {A B U L R S T C D H : List V}

def Joined (E : V → V → Prop) (U : List V) :=
  ∃ L R, U.Perm (L++R) ∧ Cross E L R ∧ Cotree E L ∧ Cotree E R

def Universal (E : V → V → Prop) (U : List V) :=
  ∃ z S, U.Perm (z::S) ∧ ∀ x ∈ S, E z x

def ExceptionalForm (E : V → V → Prop) (U : List V) :=
  ∃ u v C D, Hubs E U u v C D

theorem positive (h : Cotree E U) : 0 < U.length := by
  induction h with
  | leaf => simp
  | union _ _ _ a b | join _ _ _ a b => rw [List.length_append]; omega

theorem neg_reverse (sym : ∀ x y, E x y → E y x)
    (n : Cross (fun x y => ¬ E x y) A B) : Cross (fun x y => ¬ E x y) B A :=
  fun _ hx _ hy e => n _ hy _ hx (sym _ _ e)

theorem join_form (sym : ∀ x y, E x y → E y x) (h : Cross E L R)
    (a : Cotree E L) (b : Cotree E R) : ComponentForm E (L++R) := by
  right
  by_cases le : L.length ≤ R.length
  · exact ⟨L,R,.refl _,h,List.length_pos_iff.mp (positive a),le⟩
  · exact ⟨R,L,List.perm_append_comm,flip_cross sym h,List.length_pos_iff.mp (positive b),by omega⟩

/-- Split a nonempty cotree into a singleton or connected join and a
possibly empty remainder, with no edges between the two. -/
theorem first_component (sym : ∀ x y, E x y → E y x) (tree : Cotree E U) :
    ∃ C D, U.Perm (C++D) ∧ ComponentForm E C ∧ Cross (fun x y => ¬ E x y) C D := by
  induction tree with
  | leaf x => exact ⟨[x],[],.refl _,.inl ⟨x,rfl⟩,by simp [Cross]⟩
  | @join l r h a b _ _ =>
    exact ⟨l++r,[],by simp,join_form sym h a b,by simp [Cross]⟩
  | @union l r e _ _ ih _ =>
    obtain ⟨c,d,p,f,none⟩ := ih
    refine ⟨c,d++r,?_,f,?_⟩
    · rw [←List.append_assoc]; exact p.append_right _
    · intro x hx y hy
      rcases List.mem_append.mp hy with m|m
      · exact none _ hx _ m
      · exact e _ (p.symm.subset (List.mem_append_left _ hx)) _ m

theorem choose_small (sym : ∀ x y, E x y → E y x) (tree : Cotree E L)
    (e : Cross (fun x y => ¬ E x y) L R) (le : L.length ≤ R.length) :
    ∃ C D, (L++R).Perm (C++D) ∧ ComponentForm E C ∧
      Cross (fun x y => ¬ E x y) C D ∧ C.length ≤ D.length := by
  obtain ⟨c,d,p,f,none⟩ := first_component sym tree
  refine ⟨c,d++R,?_,f,?_,?_⟩
  · rw [←List.append_assoc]; exact p.append_right _
  · intro x hx y hy
    rcases List.mem_append.mp hy with m|m
    · exact none _ hx _ m
    · exact e _ (p.symm.subset (List.mem_append_left _ hx)) _ m
  · have h := p.length_eq
    rw [List.length_append] at h ⊢
    omega

theorem two_hubs (sym : ∀ x y, E x y → E y x) (nu : ¬ Universal E U)
    (h : U.Perm ([x,y]++(L++R))) (j : Cross E [x,y] (L++R))
    (e : Cross (fun x y => ¬ E x y) L R) (l : Cotree E L) (r : Cotree E R) :
    ExceptionalForm E U := by
  have sep : ¬ E x y := by
    intro edge
    apply nu
    refine ⟨x,y::(L++R),h,?_⟩
    intro w hw
    rcases List.mem_cons.mp hw with eq|m
    · exact eq.symm ▸ edge
    · exact j _ (by simp) w m
  have pick : ∃ C D, (L++R).Perm (C++D) ∧ ComponentForm E C ∧
      Cross (fun x y => ¬ E x y) C D ∧ C.length ≤ D.length := by
    by_cases le : L.length ≤ R.length
    · exact choose_small sym l e le
    obtain ⟨a,b,p,h'⟩ := choose_small sym r (neg_reverse sym e) (by omega)
    exact ⟨a,b,List.perm_append_comm.trans p,h'⟩
  obtain ⟨c,d,p,f,none,sz⟩ := pick
  exact ⟨x,y,c,d,h.trans (p.append_left _),fun a ha b hb => j a ha b (p.symm.subset hb),
    sep,none,sz,f⟩

def Top (E : V → V → Prop) (U : List V) (z : V) :=
  ∃ L R, U.Perm (L++R) ∧ Cross E L R ∧ Cotree E L ∧
    (R=[z] ∨ ∃ C D, R=C++D ∧ z ∈ C ∧ Cross (fun x y => ¬ E x y) C D ∧
      Cotree E C ∧ Cotree E D)

theorem Top.perm (top : Top E A z) (h : A.Perm B) : Top E B z := by
  obtain ⟨l,r,eq,rest⟩ := top
  exact ⟨l,r,h.symm.trans eq,rest⟩

theorem Top.extend (top : Top E R z) (a : Cotree E L) (e : Cross E L R) :
    Top E (L++R) z := by
  obtain ⟨l,r,eq,f,b,rest⟩ := top
  have g : Cross E L l := fun x hx y hy => e _ hx _ (eq.symm.subset (List.mem_append_left _ hy))
  refine ⟨L++l,r,?_,?_,.join g a b,rest⟩
  · rw [List.append_assoc]; exact eq.append_left _
  · intro x hx y hy
    rcases List.mem_append.mp hx with m|m
    · exact e _ m _ (eq.symm.subset (List.mem_append_right _ hy))
    · exact f _ m _ hy

theorem decompose (sym : ∀ x y, E x y → E y x) (tr : Cotree E U) (m : z ∈ U) :
    Top E U z ∨ ∃ R, U.Perm R ∧ (R=[z] ∨ ∃ C D, R=C++D ∧ z ∈ C ∧
      Cross (fun x y => ¬ E x y) C D ∧ Cotree E C ∧ Cotree E D) := by
  induction tr with
  | leaf x =>
    simp at m; subst x; exact .inr ⟨[z],.refl _,.inl rfl⟩
  | @union l r e a b _ _ =>
    right
    rcases List.mem_append.mp m with ml|mr
    · exact ⟨l++r,.refl _,.inr ⟨l,r,rfl,ml,e,a,b⟩⟩
    · exact ⟨r++l,List.perm_append_comm,.inr ⟨r,l,rfl,mr,neg_reverse sym e,b,a⟩⟩
  | @join l r e a b il ir =>
    left
    rcases List.mem_append.mp m with ml|mr
    · have rev := flip_cross sym e
      rcases il ml with top|⟨s,p,t⟩
      · exact (top.extend b rev).perm List.perm_append_comm
      · exact ⟨r,s,List.perm_append_comm.trans (p.append_left _),
          fun _ hx _ hy => rev _ hx _ (p.symm.subset hy),b,t⟩
    · rcases ir mr with top|⟨s,p,t⟩
      · exact top.extend a e
      · exact ⟨l,s,p.append_left _,fun _ hx _ hy => e _ hx _ (p.symm.subset hy),a,t⟩

theorem joined_top (sym : ∀ x y, E x y → E y x) (root : Joined E U) (m : z ∈ U) :
    Top E U z := by
  obtain ⟨l,r,eq,e,a,b⟩ := root
  have rev := flip_cross sym e
  rcases List.mem_append.mp (eq.subset m) with ml|mr
  · rcases decompose sym a ml with top|⟨s,p,t⟩
    · exact (top.extend b rev).perm (eq.trans List.perm_append_comm).symm
    · exact ⟨r,s,(eq.trans List.perm_append_comm).trans (p.append_left _),
        fun _ hx _ hy => rev _ hx _ (p.symm.subset hy),b,t⟩
  · rcases decompose sym b mr with top|⟨s,p,t⟩
    · exact (top.extend a e).perm eq.symm
    · exact ⟨l,s,eq.trans (p.append_left _),fun _ hx _ hy => e _ hx _ (p.symm.subset hy),a,t⟩

theorem regular (sym : ∀ x y, E x y → E y x) (nd : U.Nodup)
    (root : Joined E U) (nu : ¬ Universal E U) (ne : ¬ ExceptionalForm E U) :
    Regular E U := by
  intro z hz
  obtain ⟨l,r,eq,j,a,t⟩ := joined_top sym root hz
  have big : 2 ≤ l.length := by
    apply Classical.byContradiction; intro h
    have p := positive a
    obtain ⟨x,hx⟩ := List.length_eq_one_iff.mp (show l.length=1 by omega)
    subst l
    exact nu ⟨x,r,eq,j x (by simp)⟩
  rcases t with e|⟨c,b,rfl,zc,sep,tc,tb⟩
  · subst r
    exact (nu ⟨z,l,eq.trans List.perm_append_comm,flip_cross sym j z (by simp)⟩).elim
  have lc := positive tc
  have lb := positive tb
  have hl : 3 ≤ l.length := by
    apply Classical.byContradiction
    intro h
    cases l with
    | nil => simp at big
    | cons x xs =>
      simp only [List.length_cons] at big h
      obtain ⟨y,e⟩ := List.length_eq_one_iff.mp (show xs.length=1 by omega)
      subst xs
      exact ne (two_hubs sym nu eq j sep tc tb)
  obtain ⟨y,my⟩ := List.exists_mem_of_ne_nil _ (List.length_pos_iff.mp lb)
  have nn := (peel (eq.nodup_iff.mp nd)).2
  have miss : y ∉ c := by
    intro m
    obtain ⟨s,ps⟩ := extract m
    exact (List.nodup_cons.mp ((ps.append_right b).nodup_iff.mp nn)).1
      (List.mem_append_right _ my)
  have sp : SplitAt E U z l (c++b) c y := by
    refine ⟨eq,j,big,zc,List.subset_append_left _ _,List.mem_append_right _ my,miss,?_⟩
    intro x hx w hw edge
    rcases List.mem_append.mp hw with m|m
    · exact m
    · exact (sep _ hx _ m edge).elim
  refine ⟨l,c++b,c,y,sp,a,.union sep tc tb,?_⟩
  by_cases large : 3 ≤ (c++b).length
  · exact .inl ⟨hl,large⟩
  rw [List.length_append] at large
  obtain ⟨x,ex⟩ := List.length_eq_one_iff.mp (show c.length=1 by omega)
  obtain ⟨w,ew⟩ := List.length_eq_one_iff.mp (show b.length=1 by omega)
  subst c b
  simp at zc my
  subst x w
  right
  refine ⟨rfl,?_⟩
  cases a with
  | leaf => simp at big
  | union g ta tb =>
    exact (ne (two_hubs sym nu (eq.trans List.perm_append_comm)
      (flip_cross sym j) g ta tb)).elim
  | @join A B g ta tb =>
    exact ⟨A,B,.refl _,g,List.length_pos_iff.mp (positive ta),List.length_pos_iff.mp (positive tb)⟩

theorem regular_join_iff (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (nd : U.Nodup) (univ : ∀ x, x ∈ U) (root : Joined E U)
    (nu : ¬ Universal E U) (ne : ¬ ExceptionalForm E U) :
    Feasible E (fun x => hits E x U) K U ↔ Quasi E (fun x => hits E x U) K U :=
  regular_iff sym irr nd univ (regular sym nd root nu ne)
end Congestion
#print axioms Congestion.regular_join_iff
