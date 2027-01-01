import Main
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop}
variable {u v : V} {U S A B L R H C D : List V}

/-- Closure under restriction, allowing a change of list order. -/
theorem inherit_step (rel : V → V → Prop)
    (ctor : ∀ {X Y}, Cross rel X Y → Cotree E X → Cotree E Y → Cotree E (X++Y))
    (e : Cross rel L R)
    (il : ∀ {X : List V}, X ⊆ L → X.Nodup → X ≠ [] → ∃ T, X.Perm T ∧ Cotree E T)
    (ir : ∀ {X : List V}, X ⊆ R → X.Nodup → X ≠ [] → ∃ T, X.Perm T ∧ Cotree E T)
    (sub : S ⊆ L++R) (nd : S.Nodup) (ne : S ≠ []) : ∃ T, S.Perm T ∧ Cotree E T := by
  obtain ⟨a,b,h,al,br⟩ := split_list sub
  have nn := peel (h.nodup_iff.mp nd)
  by_cases ea : a=[]
  · subst a
    rw [List.nil_append] at h
    exact ir (fun _ m => br (h.subset m)) nd ne
  by_cases eb : b=[]
  · subst b
    rw [List.append_nil] at h
    exact il (fun _ m => al (h.subset m)) nd ne
  obtain ⟨x,ax,tx⟩ := il al nn.1 ea
  obtain ⟨y,by',ty⟩ := ir br nn.2 eb
  exact ⟨x++y,h.trans (ax.append by'),ctor
    (fun _ mx _ my => e _ (al (ax.symm.subset mx)) _ (br (by'.symm.subset my))) tx ty⟩

theorem inherit_tree (tree : Cotree E U) (sub : S ⊆ U) (nd : S.Nodup) (ne : S ≠ []) :
    ∃ T, S.Perm T ∧ Cotree E T := by
  induction tree generalizing S with
  | leaf x =>
    cases S with
    | nil => simp at ne
    | cons a s =>
      have eq := sub (by simp : a ∈ a::s)
      simp at eq
      subst a
      have empty : s=[] := by
        apply Classical.byContradiction
        intro h
        obtain ⟨y,m⟩ := List.exists_mem_of_ne_nil _ h
        have e := sub (List.mem_cons_of_mem _ m)
        simp at e
        exact (List.nodup_cons.mp nd).1 (e ▸ m)
      subst s
      exact ⟨[x],.refl _,.leaf x⟩
  | union e _ _ il ir =>
    exact inherit_step (fun x y => ¬ E x y) Cotree.union e il ir sub nd ne
  | join e _ _ il ir =>
    exact inherit_step E Cotree.join e il ir sub nd ne

/-- Independent hubs joined to a side with a nontrivial anticomplete
partition. Neither block has to be connected or smaller. -/
structure TwoHubs (E : V → V → Prop) (U : List V) (u v : V) (H : List V) : Prop where
  full : U.Perm ([u,v]++H)
  miss : ¬ E u v
  cross : Cross E [u,v] H
  separated : ∃ A B, H.Perm (A++B) ∧ A ≠ [] ∧ B ≠ [] ∧ Cross (fun x y => ¬ E x y) A B

theorem select_component (sym : ∀ x y, E x y → E y x) (nd : U.Nodup)
    (root : ConnectedCotree E U) (hub : TwoHubs E U u v H) :
    ∃ C D, H.Perm (C++D) ∧ Hubs E U u v C D := by
  obtain ⟨a,b,ab,na,nb,e⟩ := hub.separated
  have full := hub.full.trans (ab.append_left [u,v])
  have nn := peel (peel (full.nodup_iff.mp nd)).2
  have tr : ∃ T, U.Perm T ∧ Cotree E T := by
    rcases root with ⟨z,eq⟩ | ⟨l,r,eq,j,tl,tr⟩
    · exact ⟨[z],by rw [eq],.leaf z⟩
    · exact ⟨l++r,eq,.join j tl tr⟩
  obtain ⟨w,pw,tw⟩ := tr
  have sub : a++b ⊆ w := fun _ m => pw.subset
    (full.symm.subset (List.mem_append_right _ m))
  have pick : ∃ C D, (a++b).Perm (C++D) ∧ ComponentForm E C ∧
      Cross (fun x y => ¬ E x y) C D ∧ C.length ≤ D.length := by
    by_cases le : a.length ≤ b.length
    · obtain ⟨p,h,t⟩ := inherit_tree tw (S:=a)
        (fun _ m => sub (List.mem_append_left _ m)) nn.1 na
      have nt : Cross (fun x y => ¬ E x y) p b := fun _ m => e _ (h.symm.subset m)
      obtain ⟨c,d,g,rest⟩ := choose_small sym t nt (by rw [←h.length_eq]; exact le)
      exact ⟨c,d,(h.append_right b).trans g,rest⟩
    · obtain ⟨p,h,t⟩ := inherit_tree tw (S:=b)
        (fun _ m => sub (List.mem_append_right _ m)) nn.2 nb
      have nt : Cross (fun x y => ¬ E x y) p a :=
        fun _ m => neg_reverse sym e _ (h.symm.subset m)
      obtain ⟨c,d,g,rest⟩ := choose_small sym t nt (by rw [←h.length_eq]; omega)
      exact ⟨c,d,List.perm_append_comm.trans ((h.append_right a).trans g),rest⟩
  obtain ⟨c,d,h,form,none,le⟩ := pick
  have hp := ab.trans h
  exact ⟨c,d,hp,hub.full.trans (hp.append_left _),
    fun _ m _ n => hub.cross _ m _ (hp.symm.subset n),hub.miss,none,le,form⟩

theorem raw_two_hubs (g : Hubs E U u v C D) : TwoHubs E U u v (C++D) :=
  ⟨g.perm,g.sep,g.across,C,D,.refl _,g.nonempty.1,g.nonempty.2,g.none⟩

/-- Cograph structural theorem in the direct two-hub formulation. -/
theorem classification (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (nd : U.Nodup) (univ : ∀ x, x ∈ U) (root : ConnectedCotree E U) :
    ((¬ ∃ u v H, TwoHubs E U u v H) →
      ∀ k, Feasible E (degree E U) k U ↔ Quasi E (degree E U) k U) ∧
    (∀ u v H, TwoHubs E U u v H →
      Optimum (fun k => Feasible E (degree E U) k U) H.length ∧
      ∃ x ∈ H, (∀ w ∈ H, degree E H x ≤ degree E H w) ∧
        Optimum (fun k => Quasi E (degree E U) k U)
          ((H.length:Int)+degree E H x)) := by
  obtain ⟨regular,hubs⟩ := structural sym irr nd univ root
  constructor
  · intro no
    apply regular
    rintro ⟨u,v,c,d,g⟩
    exact no ⟨u,v,c++d,raw_two_hubs g⟩
  · intro u v h t
    obtain ⟨c,d,hp,g⟩ := select_component sym nd root t
    obtain ⟨best,x,m,least,q⟩ := hubs u v c d g
    refine ⟨by rw [hp.length_eq]; exact best,x,hp.symm.subset m,?_,?_⟩
    · intro w mw
      unfold degree
      rw [hits_perm E x hp,hits_perm E w hp]
      exact least _ (hp.subset mw)
    · rw [hp.length_eq,show degree E h x = degree E (c++d) x from hits_perm E x hp]
      exact q
end Congestion
#print axioms Congestion.classification
#check Congestion.classification
