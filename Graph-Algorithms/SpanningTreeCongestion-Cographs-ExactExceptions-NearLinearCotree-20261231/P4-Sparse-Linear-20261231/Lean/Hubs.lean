import Lower
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {d : V → Int} {K : Int}
variable {u v z x : V} {A B U L R S T C D H : List V}

theorem forced (h : Arms E d K z S) (m : x ∈ S) (no : ¬ E z x) :
    ∃ y, E z y ∧ Link E d K y x := by
  induction h with
  | nil => simp at m
  | single e _ _ ih =>
    rcases List.mem_cons.mp m with eq|k
    · subst x; exact (no e).elim
    · exact ih k
  | double e g _ _ ih =>
    rcases List.mem_cons.mp m with eq|k
    · subst x; exact (no e).elim
    rcases List.mem_cons.mp k with eq|w
    · subst x; exact ⟨_,e,g⟩
    · exact ih w
  | perm _ eq ih => exact ih (eq.symm.subset m)

theorem any_arm {n : Nat} (fan : Fan E d K n z S) (m : x ∈ S) (nd : S.Nodup) :
    ∃ W, W ⊆ S ∧ W.Nodup ∧ x ∈ W ∧ 2*W.length ≤ n ∧ boundary E d W ≤ K := by
  induction fan with
  | nil => simp at m
  | @add a b _ sz cost _ ih =>
    rcases List.mem_append.mp m with ma | mb
    · exact ⟨a,List.subset_append_left _ _,(peel nd).1,ma,sz,cost⟩
    · obtain ⟨w,s,h⟩ := ih mb (peel nd).2
      exact ⟨w,fun _ g => List.mem_append_right _ (s g),h⟩

theorem hubs_lower (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) (nd : U.Nodup)
    (eq : U.Perm ([u,v]++H)) (edge : Cross E [u,v] H)
    (tree : Feasible E d K U) : (H.length:Int) ≤ K := by
  obtain ⟨r,w,perm,fan⟩ := centroid sym tree
  have uv : u ≠ v := by
    have a := eq.nodup_iff.mp nd
    simp at a
    exact a.1.1
  have ex : ∃ x ∈ [u,v], x ≠ r := by
    by_cases e : u=r
    · exact ⟨v,by simp,by rw [←e]; exact Ne.symm uv⟩
    · exact ⟨u,by simp,e⟩
  obtain ⟨a,m,ne⟩ := ex
  have mw : a ∈ w := by simpa [ne] using perm.subset (eq.symm.subset (List.mem_append_left H m))
  obtain ⟨b,sub,ns,ab,sz,cost⟩ := any_arm fan mw (List.nodup_cons.mp (perm.nodup_iff.mp nd)).2
  obtain ⟨i,j,pb,il,jr⟩ := split_list (L:=[u,v]) (R:=H) (S:=b)
    (fun _ g => eq.subset (perm.symm.subset (List.mem_cons_of_mem _ (sub g))))
  have nn := peel (pb.nodup_iff.mp ns)
  obtain ⟨s,li⟩ := complete_list il nn.1
  obtain ⟨t,rj⟩ := complete_list jr nn.2
  have ni : i ≠ [] := by
    intro h
    rw [h,List.nil_append] at pb
    exact irr _ (edge _ m _ (jr (pb.subset ab)))
  rw [boundary_perm E d pb,split_cut sym amb eq edge li rj] at cost
  have ls := li.length_eq
  have lr := rj.length_eq
  have ll := eq.length_eq
  rw [pb.length_eq] at sz
  simp only [List.length_append,List.length_cons,List.length_nil] at ls lr ll sz
  have f := arcs_nonneg E i s
  have g := arcs_nonneg E j t
  have xi := List.length_pos_iff.mpr ni
  by_cases one : i.length=1
  · have k : s.length=1 := by omega
    rw [one,k,Int.natCast_one,Int.one_mul,Int.mul_one] at cost
    omega
  · have two : i.length=2 := by omega
    have k : s.length=0 := by omega
    rw [two,k,Int.natCast_zero,Int.mul_zero] at cost
    rw [show ((2:Nat):Int)=2 from rfl] at cost
    omega

/-- The smaller join side provides the center and the vertices to be paired. -/
theorem paired_small {h : Int} (sym : ∀ x y, E x y → E y x)
    (j : C.Perm (A++B)) (ab : Cross E A B)
    (m : A.length ≤ B.length) (n : A ≠ [])
    (big : 2*(C.length:Int) ≤ h)
    (gl : ∀ x, d x ≤ h) (deg : ∀ x ∈ C, d x ≤ (C.length:Int)+1) :
    Quasi E d h C := by
  cases A with
  | nil => simp at n
  | cons x xs =>
    have cap : Cross (Link E d h) B xs := by
      intro y hy z hz
      have dy := deg _ (j.symm.subset (List.mem_append_right _ hy))
      have dz := deg _ (j.symm.subset (List.mem_append_left _ (List.mem_cons_of_mem _ hz)))
      exact ⟨sym _ _ (ab z (List.mem_cons_of_mem _ hz) y hy),by omega⟩
    obtain ⟨p,q,l,r,eb,ex,mat,tail⟩ := exhaust cap
    have empty : r=[] := by
      rcases tail with a|a
      · have same := mat.size
        rw [eb,ex,List.length_cons,List.length_append,List.length_append,a,List.length_nil] at m
        omega
      · exact a
    rw [empty,List.append_nil] at ex
    subst q
    have ey := ab x (by simp)
    have py : ∀ y ∈ p, E x y := fun _ hy => ey _ (by rw [eb]; exact List.mem_append_left _ hy)
    have ly : ∀ y ∈ l, E x y := fun _ hy => ey _ (by rw [eb]; exact List.mem_append_right _ hy)
    refine ⟨x,p++(xs++l),?_,pairs gl mat py (singles gl ly)⟩
    rw [eb] at j
    exact j.trans ((List.perm_append_comm_assoc xs p l).cons x)

def ComponentForm (E : V → V → Prop) (C : List V) : Prop :=
  (∃ z, C=[z]) ∨ (∃ A B, C.Perm (A++B) ∧ Cross E A B ∧ A ≠ [] ∧ A.length ≤ B.length)

/-- The smaller component C and the disconnected remainder D. -/
structure Hubs (E : V → V → Prop) (U : List V) (u v : V) (C D : List V) : Prop where
  perm : U.Perm ([u,v]++(C++D))
  across : Cross E [u,v] (C++D)
  sep : ¬E u v
  none : Cross (fun x y => ¬E x y) C D
  small : C.length ≤ D.length
  form : ComponentForm E C

theorem Hubs.nonempty (g : Hubs E U u v C D) : C ≠ [] ∧ D ≠ [] := by
  have m := g.small
  have hc : 0 < C.length := by
    rcases g.form with ⟨z,rfl⟩ | ⟨a,b,h,_,na,_⟩
    · simp
    · have := List.length_pos_iff.mpr na
      rw [h.length_eq,List.length_append]
      omega
  exact ⟨List.length_pos_iff.mp hc,List.length_pos_iff.mp (by omega)⟩

theorem hub_degrees (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) (g : Hubs E U u v C D) :
    (∀ x ∈ [u,v], d x = (C++D).length) ∧
    (∀ x ∈ C, d x = 2 + hits E x C) ∧ (∀ x ∈ D, d x = 2 + hits E x D) := by
  have m := amb.perm g.perm
  have left := joined m g.across
  have right := joined (m.perm List.perm_append_comm) (flip_cross sym g.across)
  have rev := flip_cross (E:=fun x y => ¬ E x y) (fun x y h t => h (sym y x t)) g.none
  have ic := disjoined right g.none
  have id' := disjoined (right.perm List.perm_append_comm) rev
  refine ⟨?_,?_,?_⟩
  · intro x hx
    rw [left _ hx]
    have vu : ¬ E v u := fun e => g.sep (sym _ _ e)
    simp at hx
    rcases hx with rfl|rfl <;> simp [hits,irr,g.sep,vu]
  · intro x hx; rw [ic _ hx]; simp
  · intro x hx; rw [id' _ hx]; simp

theorem hub_bridge (sym : ∀ x y, E x y → E y x)
    (amb : Ambient E d U 0) (g : Hubs E U u v C D) :
    Safe E d (C++D).length U (u::D) := by
  apply protect sym amb
  have eq : U.Perm ((u::D)++(v::C)) := by
    apply g.perm.trans
    exact (((List.perm_append_comm (l₁:=v::C) (l₂:=D))).cons u)
  rw [cross_eq amb eq,arcs]
  have uv := g.across u (by simp)
  have vc := g.across v (by simp)
  rw [miss g.sep,allhits (fun _ h => uv _ (List.mem_append_left D h)),arcs_flip sym D,arcs]
  rw [allhits (fun _ h => vc _ (List.mem_append_right C h))]
  have none : arcs E C D=0 := by
    have f : ∀ a, Cross (fun x y => ¬ E x y) a D → arcs E a D=0 := by
      intro a
      induction a with
      | nil => intro; rfl
      | cons x xs ih =>
        intro h
        rw [arcs,nohits (h x (by simp)),ih (fun y hy => h y (by simp [hy]))]
        rfl
    exact f _ g.none
  rw [none,List.length_append]
  omega

theorem fan_tree (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) (gl : ∀ x, d x ≤ K) (adj : ∀ x ∈ D, E z x) :
    Tree E d K U z D := by
  induction D with
  | nil => exact .nil _
  | cons x xs ih =>
    exact .graft (adj x (by simp)) (single_safe sym irr amb (gl _))
      (.nil _) (ih (fun y hy => adj y (by simp [hy])))

theorem hubs_upper (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) (g : Hubs E U u v C D)
    (univ : ∀ x, x ∈ U) : Feasible E d (C++D).length U := by
  obtain ⟨hub,dc,dd⟩ := hub_degrees sym irr amb g
  have sm := g.small
  have nc := List.length_pos_iff.mpr g.nonempty.1
  have cc : ∀ x ∈ C, d x ≤ (C.length:Int)+1 := by
    intro x hx
    rw [dc x hx]
    have := hits_self irr hx
    omega
  have gl : ∀ x, d x ≤ (C++D).length := by
    intro x
    rcases List.mem_append.mp (g.perm.subset (univ x)) with m|m
    · rw [hub _ m]; omega
    rw [List.length_append]
    rcases List.mem_append.mp m with c|a
    · have := cc _ c; omega
    · rw [dd x a]
      have := hits_self irr a
      omega
  have center : Quasi E d (C++D).length C := by
    rcases g.form with ⟨z,h⟩|⟨a,b,h,ab,na,m⟩
    · exact ⟨z,[],by rw [h],.nil⟩
    · exact paired_small sym h ab m na (by rw [List.length_append]; omega) gl cc
  obtain ⟨r,s,eq,arms⟩ := center
  obtain ⟨t,st,tr⟩ := arms_to_tree sym irr amb arms
  have cr := eq.trans (st.cons r)
  have rc := cr.symm.subset (by simp : r ∈ r::t)
  have edge := flip_cross sym g.across r (List.mem_append_left D rc)
  have ud := fan_tree (z:=u) (D:=D) sym irr amb gl
    (fun x hx => g.across u (by simp) x (List.mem_append_right _ hx))
  have vt : Tree E d (C++D).length U r (v::t) :=
    .graft (edge v (by simp)) (single_safe sym irr amb (gl _)) (.nil _) tr
  refine ⟨r,(u::D)++(v::t),?_,.graft (edge u (by simp)) (hub_bridge sym amb g) ud vt⟩
  have q : U.Perm ((u::D)++(v::C)) :=
    g.perm.trans ((List.perm_append_comm (l₁:=v::C) (l₂:=D)).cons u)
  have w := q.trans ((cr.cons v).append_left (u::D))
  exact w.trans (((List.Perm.swap r v t).append_left (u::D)).trans List.perm_middle)

theorem hubs_exact (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (nd : U.Nodup) (univ : ∀ x, x ∈ U) (g : Hubs E U u v C D) :
    Feasible E (fun x => hits E x U) (C++D).length U ∧
    ∀ k, Feasible E (fun x => hits E x U) k U → (↑(C++D).length : Int) ≤ k := by
  have amb : Ambient E (fun x => hits E x U) U 0 := by intro x _; simp
  exact ⟨hubs_upper sym irr amb g univ, fun _ => hubs_lower sym irr amb nd g.perm g.across⟩

theorem behind_hub (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (g : Hubs E U u v C D) (univ : ∀ x, x ∈ U)
    (nd : U.Nodup) (arms : Arms E d K z S) (eq : U.Perm (z::S)) :
    ∃ a ∈ [u,v], ∃ b ∈ C++D, d a + d b - 2 ≤ K := by
  have forced' : ∀ x, x ≠ z → ¬ E z x → ∃ y, E z y ∧ Link E d K y x := by
    intro x xz e
    exact forced arms (by simpa [xz] using eq.subset (univ x)) e
  have sep := g.sep
  have vu : ¬ E v u := fun e => sep (sym _ _ e)
  have all : ∀ x, x ∈ [u,v] ∨ x ∈ C++D :=
    fun x => List.mem_append.mp (g.perm.subset (univ x))
  have good := g.perm.nodup_iff.mp nd
  have part := (peel good).2
  have disjoint : ∀ x ∈ C, x ∉ D := by
    intro x hx hd
    obtain ⟨l,hp⟩ := extract hx
    have q := (hp.append_right D).nodup_iff.mp part
    exact (List.nodup_cons.mp q).1 (List.mem_append_right _ hd)
  have distinct : u ≠ v := by
    intro e; subst v; simp at good
  rcases all z with h|h
  · have m : ∃ a ∈ [u,v], a ≠ z := by
      by_cases uz : u=z
      · exact ⟨v,by simp,by rw [←uz]; exact Ne.symm distinct⟩
      · exact ⟨u,by simp,uz⟩
    have no : ∀ a ∈ [u,v], ¬ E z a := by
      intro a ha
      simp at h ha
      rcases h with rfl|rfl <;> rcases ha with rfl|rfl <;> first | exact irr _ | exact sep | exact vu
    obtain ⟨a,ma,ne⟩ := m
    obtain ⟨b,eb,lk⟩ := forced' a ne (no _ ma)
    have mb := (all b).resolve_left (fun t => no _ t eb)
    exact ⟨a,ma,b,mb,by rw [Int.add_comm]; exact lk.2⟩
  · have opposite : ∃ a ∈ C++D, a ≠ z ∧ ¬ E z a ∧
        ∀ b ∈ C++D, E z b → ¬ E b a := by
      rcases List.mem_append.mp h with hc|hd
      · obtain ⟨a,m⟩ := List.exists_mem_of_ne_nil _ g.nonempty.2
        refine ⟨a,List.mem_append_right _ m,?_,g.none _ hc _ m,?_⟩
        · intro az; subst a; exact disjoint _ hc m
        · intro b mb eb
          rcases List.mem_append.mp mb with l|r
          · exact g.none _ l _ m
          · exact (g.none _ hc _ r eb).elim
      · obtain ⟨a,m⟩ := List.exists_mem_of_ne_nil _ g.nonempty.1
        refine ⟨a,List.mem_append_left _ m,?_,fun e => g.none _ m _ hd (sym _ _ e),?_⟩
        · intro az; subst a; exact disjoint _ m hd
        · intro b mb eb
          rcases List.mem_append.mp mb with l|r
          · exact (g.none _ l _ hd (sym _ _ eb)).elim
          · exact fun e => g.none _ m _ r (sym _ _ e)
    obtain ⟨a,ha,ne,na,n⟩ := opposite
    obtain ⟨b,eb,lk⟩ := forced' a ne na
    exact ⟨b,(all b).resolve_right (fun m => n _ m eb lk.1),a,ha,lk.2⟩

theorem hubs_quasi (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) (nd : U.Nodup) (univ : ∀ x, x ∈ U)
    (g : Hubs E U u v C D)
    (mx : x ∈ C++D) (least : ∀ w ∈ C++D, hits E x (C++D) ≤ hits E w (C++D)) :
    Quasi E d ((C++D).length+hits E x (C++D)) U ∧
    ∀ k, Quasi E d k U → (↑(C++D).length : Int)+hits E x (C++D) ≤ k := by
  obtain ⟨hub,dc,dd⟩ := hub_degrees sym irr amb g
  have rt := joined ((amb.perm g.perm).perm List.perm_append_comm)
    (flip_cross sym g.across)
  have heights : ∀ w ∈ C++D, d w = 2 + hits E w (C++D) := by
    intro w m; rw [rt w m]; simp
  constructor
  · obtain ⟨s,hs⟩ := extract mx
    have nc := List.length_pos_iff.mpr g.nonempty.1
    have nd' := List.length_pos_iff.mpr g.nonempty.2
    have b := hits_lower E x (C++D)
    have cap : ∀ w ∈ C++D, d w ≤ ((C++D).length:Int) := by
      intro w m
      rw [List.length_append]
      rcases List.mem_append.mp m with h|h
      · rw [dc w h]
        have := hits_self irr h
        omega
      · rw [dd w h]
        have := hits_self irr h
        omega
    have hv := hub v (by simp)
    have hx := heights _ mx
    have ex : E u x := g.across u (by simp) x mx
    have xv : E x v := sym _ _ (g.across v (by simp) x mx)
    refine ⟨u,x::v::s,?_,.double ex ⟨xv,by omega⟩ (by omega) ?_⟩
    · exact g.perm.trans (((hs.cons v).trans (List.Perm.swap x v s)).cons u)
    · have extend : ∀ l : List V, l ⊆ C++D →
          Arms E d ((C++D).length+hits E x (C++D)) u l := by
        intro l
        induction l with
        | nil => exact fun _ => .nil
        | cons y ys ih =>
          intro sub
          have m := sub (by simp : y ∈ y::ys)
          have := cap _ m
          exact .single (g.across u (by simp) _ m) (by omega)
            (ih (fun _ a => sub (List.mem_cons_of_mem _ a)))
      exact extend s (fun _ m => hs.symm.subset (List.mem_cons_of_mem _ m))
  · rintro k ⟨z,l,hz,arms⟩
    obtain ⟨a,ha,y,hy,h⟩ := behind_hub sym irr g univ nd arms hz
    rw [hub _ ha,heights _ hy] at h
    have := least _ hy
    omega
end Congestion
#print axioms Congestion.hubs_exact
#print axioms Congestion.hubs_quasi
