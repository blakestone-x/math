import Witness
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {d : V → Int} {K : Int}
variable {z x y : V} {n : Nat} {A B U L R S T C W I J : List V}

theorem split_cut (sym : ∀ x y, E x y → E y x) (amb : Ambient E d U 0)
    (whole : U.Perm (L++R)) (join : Cross E L R)
    (li : L.Perm (I++S)) (rj : R.Perm (J++T)) :
    boundary E d (I++J) = arcs E I S + arcs E J T +
      (I.length:Int)*T.length + (J.length:Int)*S.length := by
  have eq := whole.trans ((li.append rj).trans (mix I S J T))
  have a : Cross E I T := fun _ m _ h => join _
    (li.symm.subset (List.mem_append_left _ m)) _ (rj.symm.subset (List.mem_append_right _ h))
  have b : Cross E J S := fun _ m _ h => sym _ _ (join _
    (li.symm.subset (List.mem_append_right _ h)) _ (rj.symm.subset (List.mem_append_left _ m)))
  rw [cross_eq amb eq,arcs_left,arcs_right,arcs_right E J,arcs_all a,arcs_all b]
  omega

theorem bilinear {i j s t : Int} (hi : 1 ≤ i) (hj : 1 ≤ j) (hs : 1 ≤ s) (ht : 1 ≤ t) :
    i+s+j+t-2 ≤ i*t+j*s := by
  have x := Int.mul_nonneg (show 0 ≤ i-1 by omega) (show 0 ≤ t-1 by omega)
  have y := Int.mul_nonneg (show 0 ≤ j-1 by omega) (show 0 ≤ s-1 by omega)
  simp only [Int.sub_mul,Int.mul_sub,Int.one_mul,Int.mul_one] at *
  omega

/-- Description of the root co-component R of the chosen centroid z.
C is its connected component inside R. y is in another component. -/
structure SplitAt (E : V → V → Prop) (U : List V) (z : V)
    (L R C : List V) (y : V) : Prop where
  perm : U.Perm (L++R)
  across : Cross E L R
  large : 2 ≤ L.length
  zc : z ∈ C
  cr : C ⊆ R
  yr : y ∈ R
  missed : y ∉ C
  closed : ∀ a ∈ C, ∀ b ∈ R, E a b → b ∈ C

theorem mixed (irr : ∀ x, ¬ E x x) (split : SplitAt E U z L R C y)
    (fan : Fan E d K U.length z W) (nd : U.Nodup) (all : U.Perm (z::W)) :
    ∃ I J S T, L.Perm (I++S) ∧ R.Perm (J++T) ∧ I ≠ [] ∧ J ≠ [] ∧ T ≠ [] ∧
      2*(I.length+J.length) ≤ U.length ∧ boundary E d (I++J) ≤ K := by
  obtain ⟨eq,join,_,zc,cr,yr,no,closed⟩ := split
  have yz : y ≠ z := fun h => no (h.symm ▸ zc)
  have yw : y ∈ W := by simpa [yz] using all.subset (eq.symm.subset (List.mem_append_right _ yr))
  have ndw := List.nodup_cons.mp (all.nodup_iff.mp nd)
  have pick : ∀ {t : List V}, Fan E d K U.length z t → t.Nodup →
      ∀ v ∈ t, ∃ a, a ⊆ t ∧ a.Nodup ∧ v ∈ a ∧ Attached E z a ∧
        2*a.length ≤ U.length ∧ boundary E d a ≤ K := by
    intro t f dt v mv
    induction f with
    | nil => simp at mv
    | @add a b reach size cost _ ih =>
      rcases List.mem_append.mp mv with m | m
      · exact ⟨a,List.subset_append_left _ _,(peel dt).1,m,reach,size,cost⟩
      · obtain ⟨s,h,g⟩ := ih (peel dt).2 m
        exact ⟨s,fun _ k => List.mem_append_right _ (h k),g⟩
  obtain ⟨b,sub,ns,yb,touch,sz,cap⟩ := pick fan ndw.2 y yw
  have incl : b ⊆ U := fun _ m => all.symm.subset (List.mem_cons_of_mem _ (sub m))
  obtain ⟨i,j,pb,il,jr⟩ := split_list (L:=L) (R:=R) (S:=b) (fun _ m => eq.subset (incl m))
  have nn := peel (pb.nodup_iff.mp ns)
  obtain ⟨s,li⟩ := complete_list il nn.1
  obtain ⟨t,rj⟩ := complete_list jr nn.2
  have ni : i ≠ [] := by
    intro h
    rw [h,List.nil_append] at pb
    exact no (touch (fun x => x ∈ C) zc
      (fun _ _ hx _ hy => closed _ hx _ (jr (pb.subset hy))) y yb)
  have nj : j ≠ [] := by
    intro h
    rw [h,List.append_nil] at pb
    exact irr y (join _ (il (pb.subset yb)) y yr)
  have nt : t ≠ [] := by
    intro h
    rw [h,List.append_nil] at rj
    exact ndw.1 (sub (pb.symm.subset (List.mem_append_right _ (rj.subset (cr zc)))))
  rw [boundary_perm E d pb] at cap
  rw [pb.length_eq,List.length_append] at sz
  exact ⟨i,j,s,t,li,rj,ni,nj,nt,sz,cap⟩

theorem lower (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) (split : SplitAt E U z L R C y)
    (fan : Fan E d K U.length z W) (nd : U.Nodup) (all : U.Perm (z::W)) :
    (U.length:Int)-2 ≤ K := by
  obtain ⟨i,j,s,t,li,rj,ni,nj,nt,sz,cap⟩ := mixed irr split fan nd all
  rw [split_cut sym amb split.perm split.across li rj] at cap
  have hp := split.perm.length_eq
  have hl := li.length_eq
  have hr := rj.length_eq
  simp only [List.length_append] at hp hl hr
  have f := arcs_nonneg E i s
  have g := arcs_nonneg E j t
  have xi := List.length_pos_iff.mpr ni
  have xj := List.length_pos_iff.mpr nj
  have xt := List.length_pos_iff.mpr nt
  by_cases se : s=[]
  · subst s
    have big := split.large
    simp at hl cap
    have prod := Int.mul_nonneg (show 0 ≤ (i.length:Int)-2 by omega)
      (show 0 ≤ (t.length:Int) by omega)
    rw [Int.sub_mul] at prod
    omega
  · have xs := List.length_pos_iff.mpr se
    have h := bilinear (i:=i.length) (j:=j.length) (s:=s.length) (t:=t.length)
      (by omega) (by omega) (by omega) (by omega)
    omega

theorem pure_cut (amb : Ambient E d L 0) (irr : ∀ x, ¬ E x x)
    (e : Cross E A B) (ll : L.Perm (A++B)) (nb : B ≠ [])
    (ij : L.Perm (I++J)) (inside : I ⊆ A) (ni : I ≠ []) (nd : L.Nodup) :
    ∃ x ∈ L, d x ≤ arcs E I J := by
  obtain ⟨x,hx⟩ := List.exists_mem_of_ne_nil _ ni
  obtain ⟨s,asplit⟩ := complete_list inside (peel (ij.nodup_iff.mp nd)).1
  have eq : J.Perm (s++B) := by
    apply (List.perm_append_left_iff I).mp
    have h := ij.symm.trans (ll.trans (asplit.append_right B))
    rw [List.append_assoc] at h
    exact h
  have ax := inside hx
  have m := ll.symm.subset (List.mem_append_left B ax)
  have h := amb _ m
  rw [hits_perm E x ll,hits_add,hits_perm E x asplit,hits_add,allhits (e x ax)] at h
  have lt := hits_self irr hx
  have pos := List.length_pos_iff.mpr nb
  have ip := List.length_pos_iff.mpr ni
  have bound := Int.mul_nonneg (show 0 ≤ (I.length:Int)-1 by omega)
    (show 0 ≤ (B.length:Int)-1 by omega)
  simp only [Int.sub_mul,Int.mul_sub,Int.one_mul,Int.mul_one] at bound
  have ed : Cross E I B := fun _ hi => e _ (inside hi)
  rw [arcs_perm E (.refl _) eq,arcs_right,arcs_all ed]
  have := arcs_ge hx E s
  exact ⟨x,m,by omega⟩

theorem join_mincut (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (e : Cross E A B) (ll : L.Perm (A++B)) (na : A ≠ []) (nb : B ≠ [])
    (ij : L.Perm (I++J)) (ni : I ≠ []) (nj : J ≠ []) (nd : L.Nodup)
    (cap : ∀ x ∈ L, hits E x L ≤ (L.length:Int)-2) :
    ∃ x ∈ L, hits E x L ≤ arcs E I J := by
  have amb : Ambient E (fun x => hits E x L) L 0 := by intro x _; simp
  obtain ⟨p,q,h,pa,qb⟩ := split_list (L:=A) (R:=B) (S:=I)
    (fun _ m => ll.subset (ij.symm.subset (List.mem_append_left _ m)))
  by_cases ep : p=[]
  · rw [ep,List.nil_append] at h
    exact pure_cut amb irr (flip_cross sym e) (ll.trans List.perm_append_comm) na ij
      (fun _ m => qb (h.subset m)) ni nd
  by_cases eq : q=[]
  · rw [eq,List.append_nil] at h
    exact pure_cut amb irr e ll nb ij (fun _ m => pa (h.subset m)) ni nd
  have nn := peel (h.nodup_iff.mp (peel (ij.nodup_iff.mp nd)).1)
  obtain ⟨s,ps⟩ := complete_list pa nn.1
  obtain ⟨t,qt⟩ := complete_list qb nn.2
  have jt : J.Perm (s++t) := (List.perm_append_left_iff (p++q)).mp
    ((ij.trans (h.append_right J)).symm.trans (ll.trans ((ps.append qt).trans (mix p s q t))))
  rw [arcs_flip sym I J]
  by_cases es : s=[]
  · rw [es,List.nil_append] at jt
    exact pure_cut amb irr (flip_cross sym e) (ll.trans List.perm_append_comm) na
      (ij.trans List.perm_append_comm)
      (fun _ m => qt.symm.subset (List.mem_append_right _ (jt.subset m))) nj nd
  by_cases et : t=[]
  · rw [et,List.append_nil] at jt
    exact pure_cut amb irr e ll nb (ij.trans List.perm_append_comm)
      (fun _ m => ps.symm.subset (List.mem_append_right _ (jt.subset m))) nj nd
  obtain ⟨x,hx⟩ := List.exists_mem_of_ne_nil _ ni
  have m := ij.symm.subset (List.mem_append_left J hx)
  refine ⟨x,m,?_⟩
  rw [arcs_flip sym J I,←cross_eq amb ij,boundary_perm _ _ h,split_cut sym amb ll e ps qt]
  have a := arcs_nonneg E p s
  have b := arcs_nonneg E q t
  have c := cap _ m
  have l := ll.length_eq
  have pl := ps.length_eq
  have ql := qt.length_eq
  simp only [List.length_append] at l pl ql
  have hp := List.length_pos_iff.mpr ep
  have hq := List.length_pos_iff.mpr eq
  have hs := List.length_pos_iff.mpr es
  have ht := List.length_pos_iff.mpr et
  have f := bilinear (i:=p.length) (j:=q.length) (s:=s.length) (t:=t.length)
    (by omega) (by omega) (by omega) (by omega)
  omega

theorem small_join (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (amb : Ambient E d U 0) (split : SplitAt E U z L R C y)
    (fan : Fan E d K U.length z W) (nd : U.Nodup) (all : U.Perm (z::W))
    (pair : R = [z,y]) (ab : L.Perm (A++B)) (join : Cross E A B) (na : A ≠ []) (nb : B ≠ [])
    (bnd : ∀ x ∈ U, d x ≤ (U.length:Int)-2) (deg : ∀ x, d x ≤ K) :
    Quasi E d K U := by
  obtain ⟨i,j,s,t,li,rj,ni,nj,nt,sz,cap⟩ := mixed irr split fan nd all
  rw [split_cut sym amb split.perm split.across li rj] at cap
  have hp := split.perm.length_eq
  have hl := li.length_eq
  have hr := rj.length_eq
  have h2 : R.length=2 := by simp [pair]
  simp only [List.length_append] at hp hl hr
  have xj := List.length_pos_iff.mpr nj
  have xt := List.length_pos_iff.mpr nt
  have hj : j.length=1 := by omega
  have ht : t.length=1 := by omega
  have lbig := split.large
  have ns : s ≠ [] := by intro es; rw [es,List.length_nil] at hl; omega
  have nn := (peel (split.perm.nodup_iff.mp nd)).1
  have dx := joined (amb.perm split.perm) split.across
  have dl : ∀ x ∈ L, hits E x L ≤ (L.length:Int)-2 := by
    intro x hx
    have q := bnd _ (split.perm.symm.subset (List.mem_append_left _ hx))
    rw [dx _ hx] at q
    omega
  obtain ⟨x,hx,kx⟩ := join_mincut sym irr join ab na nb li ni ns nn dl
  have cost : (L.length:Int)+hits E x L ≤ K := by
    rw [ht,hj,Int.natCast_one,Int.mul_one,Int.one_mul] at cap
    have := arcs_nonneg E j t
    omega
  have nope : ¬ E y z := fun e => split.missed (split.closed z split.zc y split.yr (sym _ _ e))
  have dy := joined ((amb.perm split.perm).perm List.perm_append_comm) (flip_cross sym split.across)
  have dy' : d y = L.length := by
    rw [dy _ split.yr,pair,miss nope,miss (irr y)]
    simp [hits]
  have star := two_vertex_side (z:=z) (y:=y) (L:=L) deg
    (fun _ h => sym _ _ (split.across _ h z (split.cr split.zc))) hx
    (split.across _ hx y split.yr) (by rw [dx _ hx]; omega : d x = hits E x L + 2) dy' cost
  obtain ⟨r,a,eq,ar⟩ := star
  have order := split.perm.trans List.perm_append_comm
  rw [pair] at order
  exact ⟨r,a,order.trans eq,ar⟩

/-- Input by the co-component of each possible centroid. For a two-vertex
co-component the other side must be connected, hence given as a join. -/
def Regular (E : V → V → Prop) (U : List V) :=
  ∀ z ∈ U, ∃ L R C y, SplitAt E U z L R C y ∧ Cotree E L ∧ Cotree E R ∧
    ((3 ≤ L.length ∧ 3 ≤ R.length) ∨
     (R = [z,y] ∧ ∃ A B, L.Perm (A++B) ∧ Cross E A B ∧ A ≠ [] ∧ B ≠ []))

theorem missing (irr : ∀ x, ¬ E x x) (reg : Regular E U) :
    ∀ z ∈ U, hits E z U ≤ (U.length:Int)-2 := by
  intro z hz
  obtain ⟨l,r,c,y,sp,_⟩ := reg z hz
  have ne : y ≠ z := fun h => sp.missed (h.symm ▸ sp.zc)
  have ny : ¬ E z y := fun e => sp.missed (sp.closed z sp.zc y sp.yr e)
  have m := sp.perm.symm.subset (List.mem_append_right _ sp.yr)
  obtain ⟨s,h⟩ := extract hz
  obtain ⟨t,i⟩ := extract (show y ∈ s by simpa [ne] using h.subset m)
  have eq := h.trans (i.cons z)
  rw [hits_perm E z eq,miss (irr z),miss ny,eq.length_eq]
  simp only [List.length_cons]
  have := hits_upper E z t
  omega

theorem regular_iff (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (nd : U.Nodup) (univ : ∀ x, x ∈ U) (reg : Regular E U) :
    Feasible E (fun x => hits E x U) K U ↔ Quasi E (fun x => hits E x U) K U := by
  have amb : Ambient E (fun x => hits E x U) U 0 := by intro _ _; simp
  refine ⟨?_,realise sym irr amb⟩
  intro tree
  obtain ⟨r,w,eq,fan⟩ := centroid sym tree
  obtain ⟨l,b,c,y,sp,tl,tr,big|small⟩ := reg r (univ r)
  · have hi := lower sym irr amb sp fan nd eq
    have deg := fun x => Int.le_trans (missing irr reg x (univ x)) hi
    have bound : ∀ x ∈ l++b, hits E x U ≤ ((l++b).length:Int)-2 := by
      rw [←sp.perm.length_eq]
      exact fun x _ => missing irr reg x (univ x)
    have ly := layout_large sym sp.across tl tr big.1 big.2 (amb.perm sp.perm)
      bound (List.mem_append_right _ (sp.cr sp.zc))
    rw [←sp.perm.length_eq] at ly
    exact centroid_to_quasi sym irr deg (.reorder sp.perm.symm ly) fan nd eq
  · obtain ⟨pair,a,t,h,j,na,nt⟩ := small
    have hi := lower sym irr amb sp fan nd eq
    have deg := fun x => Int.le_trans (missing irr reg x (univ x)) hi
    exact small_join sym irr amb sp fan nd eq pair h j na nt (missing irr reg) deg
end Congestion
#print axioms Congestion.regular_iff
