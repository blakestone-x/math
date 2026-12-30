import BFSLast
namespace BFSCopies
open BFSLast
set_option maxHeartbeats 0
abbrev Vertex (h : Nat) (A B : Type*) := Hub (Fin h×A) (Fin h×B)
def copyE {h : Nat} {A B : Type*} (E : A→B→Prop) (a : Fin h×A) (b : Fin h×B) : Prop :=
  a.1=b.1∧E a.2 b.2
def Adj {h : Nat} {A B : Type*} (E : A→B→Prop) : Vertex h A B→Vertex h A B→Prop :=
  hubAdj (copyE E)
def copy {h : Nat} {A B : Type*} : Vertex h A B→Option (Fin h)
| .root=>none
| .row a=>some a.1
| .col b=>some b.1
def side {h : Nat} {A B : Type*} : Vertex h A B→Bool
| .row _=>true
| _=>false
theorem adjacent_same_copy {h : Nat} {A B : Type*} (E : A→B→Prop) {u v : Vertex h A B}
    (he : Adj E u v) (hu : u≠.root) (hv : v≠.root) : copy u=copy v := by
  cases u <;> cases v <;> simp_all [Adj,hubAdj,copy,copyE]
theorem adjacent_opposite {h : Nat} {A B : Type*} (E : A→B→Prop) {u v : Vertex h A B}
    (he : Adj E u v) : side u = !side v := by
  cases u <;> cases v <;> simp_all [Adj,hubAdj,side]
structure BFSData {h : Nat} {A B : Type*} (E : A→B→Prop) where
  start : Vertex h A B
  dist : Vertex h A B→Nat
  order : Vertex h A B→Nat
  parent : Vertex h A B→Vertex h A B
  start_zero : dist start=0
  edge_dist : ∀ u v,Adj E u v→ dist v≤dist u+1
  parent_adj : ∀ v,v≠start→Adj E (parent v) v
  parent_dist : ∀ v,v≠start→ dist (parent v)+1=dist v
  order_inj : Function.Injective order
  order_layer : ∀ u v,dist u<dist v→ order u<order v
  last : ∀ v,v≠start→∀ u,Adj E u v→ order u<order v→ order u≤order (parent v)
theorem root_dist_le_two {h : Nat} {A B : Type*} (E : A→B→Prop) (D : BFSData (h:=h) E)
    (hB : ∀ b,∃ a,E a b) : D.dist Hub.root≤2 := by
  cases hs:D.start with
  | root => rw [←hs,D.start_zero]; omega
  | row a =>
    have hd := D.edge_dist D.start Hub.root (by rw [hs]; trivial)
    rw [D.start_zero] at hd
    omega
  | col b =>
    obtain ⟨a,ha⟩ := hB b.2
    have hd := D.edge_dist D.start (Hub.row (b.1,a)) (by rw [hs]; exact ⟨rfl,ha⟩)
    have hd' := D.edge_dist (Hub.row (b.1,a)) Hub.root trivial
    rw [D.start_zero] at hd
    omega
theorem all_dist_le_four {h : Nat} {A B : Type*} (E : A→B→Prop) (D : BFSData (h:=h) E)
    (hB : ∀ b,∃ a,E a b) (v : Vertex h A B) : D.dist v≤4 := by
  have hroot := root_dist_le_two E D hB
  cases v with
  | root=>omega
  | row a=>
    have h := D.edge_dist Hub.root (Hub.row a) trivial
    omega
  | col b=>
    obtain ⟨a,ha⟩ := hB b.2
    have h1 := D.edge_dist Hub.root (Hub.row (b.1,a)) trivial
    have h2 := D.edge_dist (Hub.row (b.1,a)) (Hub.col b) (show copyE E (b.1,a) b from ⟨rfl,ha⟩)
    omega
theorem normal_above_root {h : Nat} {A B : Type*} (E : A→B→Prop) (D : BFSData (h:=h) E)
    (i : Fin h) (hi : copy D.start≠some i) (v : Vertex h A B) (hv : copy v=some i) :
    D.dist Hub.root<D.dist v := by
  have H (n : Nat) : ∀ v : Vertex h A B,D.dist v=n→copy v=some i→D.dist Hub.root<n := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro v hn hv
      have hnstart : v≠D.start := fun he=>hi (he ▸ hv)
      have hpd := D.parent_dist v hnstart
      by_cases hroot:D.parent v=Hub.root
      · rw [hroot,hn] at hpd
        omega
      · have hvroot : v≠Hub.root := fun he=>by rw [he] at hv; contradiction
        have hcopy := adjacent_same_copy E (D.parent_adj v hnstart) hroot hvroot
        have hlt : D.dist (D.parent v)<n := by omega
        exact (ih _ hlt _ rfl (hcopy.trans hv)).trans hlt
  exact H (D.dist v) v rfl hv
theorem normal_row_dist {h : Nat} {A B : Type*} (E : A→B→Prop) (D : BFSData (h:=h) E)
    (i : Fin h) (hi : copy D.start≠some i) (a : A) :
    D.dist (Hub.row (i,a))=D.dist Hub.root+1 := by
  have hlow := normal_above_root E D i hi (Hub.row (i,a)) rfl
  have hup := D.edge_dist Hub.root (Hub.row (i,a)) trivial
  omega
theorem normal_col_dist {h : Nat} {A B : Type*} (E : A→B→Prop) (D : BFSData (h:=h) E)
    (hB : ∀ b,∃ a,E a b) (i : Fin h) (hi : copy D.start≠some i) (b : B) :
    D.dist (Hub.col (i,b))=D.dist Hub.root+2 := by
  obtain ⟨a,ha⟩ := hB b
  have hup := D.edge_dist (Hub.row (i,a)) (Hub.col (i,b)) (show copyE E (i,a) (i,b) from ⟨rfl,ha⟩)
  rw [normal_row_dist E D i hi a] at hup
  have hn : Hub.col (i,b)≠D.start := fun he=>hi (by rw [←he];rfl)
  have hp := D.parent_dist (Hub.col (i,b)) hn
  have ha' := D.parent_adj (Hub.col (i,b)) hn
  cases hpar:D.parent (Hub.col (i,b)) with
  | root=>rw [hpar] at ha'; contradiction
  | col a=>rw [hpar] at ha'; contradiction
  | row a'=>
    rw [hpar] at hp ha'
    obtain ⟨he,hE⟩ : a'.1=i ∧ E a'.2 b := ha'
    have hd : D.dist (Hub.row a')=D.dist Hub.root+1 := by
      rw [show a'=(i,a'.2) from Prod.ext he rfl]
      exact normal_row_dist E D i hi a'.2
    omega
theorem normal_parent_row {h : Nat} {A B : Type*} (E : A→B→Prop) (D : BFSData (h:=h) E)
    (i : Fin h) (hi : copy D.start≠some i) (a : A) : D.parent (.row (i,a))=.root := by
  have hn : Hub.row (i,a)≠D.start := fun he=>hi (by rw [←he];rfl)
  have hp := D.parent_dist (Hub.row (i,a)) hn
  have ha := D.parent_adj (Hub.row (i,a)) hn
  cases hpar:D.parent (Hub.row (i,a)) with
  | root=>rfl
  | row a'=>rw [hpar] at ha; contradiction
  | col b=>
    rw [hpar] at hp ha
    obtain ⟨he,hE⟩ : i=b.1 ∧ E a b.2 := ha
    have hlow : D.dist Hub.root<D.dist (Hub.col b) := normal_above_root E D i hi _ (by simp [copy,←he])
    rw [normal_row_dist E D i hi a] at hp
    omega
def internal {h : Nat} {A B : Type*} (E : A→B→Prop) (D : BFSData (h:=h) E) (v : Vertex h A B) : Prop :=
  ∃ u,u≠D.start∧D.parent u=v
theorem normal_col_nochild {h : Nat} {A B : Type*} (E : A→B→Prop) (D : BFSData (h:=h) E)
    (_hB : ∀ b,∃ a,E a b) (i : Fin h) (hi : copy D.start≠some i) (b : B) :
    ¬internal E D (Hub.col (i,b)) := by
  rintro ⟨u,hu,he⟩
  have ha := D.parent_adj u hu
  rw [he] at ha
  cases u with
  | root=>contradiction
  | col b'=>contradiction
  | row a=>
    obtain ⟨hh,hE⟩ : a.1=i ∧ E a.2 b := ha
    have hp : D.parent (Hub.row a)=Hub.root := by
      rw [show a=(i,a.2) from Prod.ext hh rfl]
      exact normal_parent_row E D i hi a.2
    rw [hp] at he
    contradiction
theorem side_parity {h : Nat} {A B : Type*} (E : A→B→Prop) (D : BFSData (h:=h) E) (v : Vertex h A B) :
    side v=if D.dist v%2=0 then side D.start else !side D.start := by
  have H (n : Nat) : ∀ v : Vertex h A B,D.dist v=n→ side v=if n%2=0 then side D.start else !side D.start := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro v hn
      by_cases h:v=D.start
      · subst v; rw [D.start_zero] at hn; subst n; simp
      · have hpd := D.parent_dist v h
        have hlt : D.dist (D.parent v)<n := by omega
        have hh := ih _ hlt _ rfl
        have he := adjacent_opposite E (D.parent_adj v h)
        have he' : side v= !side (D.parent v) := by
          cases h1:side v <;> cases h2:side (D.parent v) <;> simp_all
        rw [he',hh]
        by_cases hp:D.dist (D.parent v)%2=0
        · have hn' : ¬n%2=0 := by omega
          rw [if_pos hp,if_neg hn']
        · have hn' : n%2=0 := by omega
          rw [if_neg hp,if_pos hn',Bool.not_not]
  exact H _ _ rfl
theorem same_layer_side {h : Nat} {A B : Type*} (E : A→B→Prop) (D : BFSData (h:=h) E) {u v : Vertex h A B}
    (he : D.dist u=D.dist v) : side u=side v := by rw [side_parity E D u,side_parity E D v,he]
def MatchCap {A B : Type*} (E : A→B→Prop) (k : Nat) : Prop :=
  ∀ (s : Nat) (a : Fin s→A) (b : Fin s→B),BFSUR.UniqueMatching E a b→s≤k
theorem cap_triangle {A B : Type*} {E : A→B→Prop} {k : Nat} (h : MatchCap E k)
    {s : Nat} {a : Fin s→A} {b : Fin s→B} (ht : BFSMatch.Triangular E a b) : s≤k :=
  h _ _ _ (BFSMatch.triangular_is_UR ht)
theorem cap_transpose {A B : Type*} {E : A→B→Prop} {k : Nat} (h : MatchCap E k)
    {s : Nat} {a : Fin s→B} {b : Fin s→A} (ht : BFSMatch.Triangular (fun b a=>E a b) a b) : s≤k := by
  apply cap_triangle h (a:=fun i=>b i.rev) (b:=fun i=>a i.rev)
  refine ⟨fun i=>ht.1 i.rev,?_⟩
  intro i j hij
  exact ht.2 j.rev i.rev (Fin.rev_lt_rev.mpr hij)
open Classical in
noncomputable def layerInternal {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (D : BFSData (h:=h) E) (i : Fin h) (l : Nat) : Finset (Vertex h A B) :=
  Finset.univ.filter (fun v=>copy v=some i∧D.dist v=l∧internal E D v)
open Classical in
noncomputable def goodLayer {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (D : BFSData (h:=h) E) (i : Fin h) (l : Nat) : Finset (Vertex h A B) :=
  (layerInternal E D i l).filter (fun v=>∃ u,u≠D.start∧u≠Hub.root∧D.parent u=v)
theorem goodLayer_bound {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (D : BFSData (h:=h) E) (i : Fin h) (l k : Nat) (hcap : MatchCap E k) :
    (goodLayer E D i l).card≤k := by
  classical
  let S := goodLayer E D i l
  by_cases hS:S.Nonempty
  · letI : LinearOrder (Vertex h A B) := LinearOrder.lift' D.order D.order_inj
    letI : DecidableEq (Vertex h A B) := fun a b=>Classical.propDecidable (a=b)
    let e := S.orderEmbOfFin rfl
    let s := S.card
    have hm (j : Fin s) : e j∈S := Finset.orderEmbOfFin_mem S rfl j
    have hcopy (j : Fin s) : copy (e j)=some i := ((Finset.mem_filter.mp (Finset.mem_filter.mp (hm j)).1).2).1
    have hd (j : Fin s) : D.dist (e j)=l := ((Finset.mem_filter.mp (Finset.mem_filter.mp (hm j)).1).2).2.1
    have hex (j : Fin s) : ∃ u,u≠D.start∧u≠Hub.root∧D.parent u=e j := (Finset.mem_filter.mp (hm j)).2
    choose child hstart hroot hpar using hex
    have he (j : Fin s) : Adj E (e j) (child j) := by rw [←hpar j]; exact D.parent_adj _ (hstart j)
    have hdc (j : Fin s) : D.dist (child j)=l+1 := by rw [←hd j,←hpar j,D.parent_dist _ (hstart j)]
    have hcopyc (j : Fin s) : copy (child j)=some i := by
      have hn : e j≠Hub.root := fun h=>by have hh:=hcopy j; rw [h] at hh; contradiction
      exact (adjacent_same_copy E (he j) hn (hroot j)).symm.trans (hcopy j)
    have hno (j j' : Fin s) (hlt : j<j') : ¬Adj E (e j') (child j) := by
      intro hb
      have hbefore : D.order (e j')<D.order (child j) := D.order_layer _ _ (by rw [hd,hdc]; omega)
      have hlast := D.last (child j) (hstart j) (e j') hb hbefore
      rw [hpar j] at hlast
      have hlt' : D.order (e j)<D.order (e j') := e.strictMono hlt
      omega
    let j0 : Fin s := ⟨0,Finset.card_pos.mpr hS⟩
    have hside (j : Fin s) : side (e j)=side (e j0) := same_layer_side E D (by rw [hd,hd])
    have hchildside (j : Fin s) : side (e j)= !side (child j) := adjacent_opposite E (he j)
    cases hs : side (e j0)
    · have hr (j : Fin s) : ∃ b : B,e j=Hub.col (i,b) := by
        have hh:=hside j
        rw [hs] at hh
        have hc:=hcopy j
        cases hj:e j with
        | root=>rw [hj] at hc; contradiction
        | row a=>rw [hj] at hh; contradiction
        | col b=>
          have hbi : b.1=i := Option.some.inj (by simpa [hj,copy] using hc)
          exact ⟨b.2,congrArg Hub.col (Prod.ext hbi rfl)⟩
      have hc (j : Fin s) : ∃ a : A,child j=Hub.row (i,a) := by
        have hh:=hchildside j
        rw [hside j,hs] at hh
        have hcopy':=hcopyc j
        cases hj:child j with
        | root=>exact False.elim (hroot j hj)
        | col b=>rw [hj] at hh; contradiction
        | row a=>
          have hai : a.1=i := Option.some.inj (by simpa [hj,copy] using hcopy')
          exact ⟨a.2,congrArg Hub.row (Prod.ext hai rfl)⟩
      choose b hb using hr
      choose a ha using hc
      have ht : BFSMatch.Triangular (fun b a=>E a b) b a := by
        refine ⟨?_,?_⟩
        · intro j
          have hh:=he j
          rw [hb j,ha j] at hh
          exact hh.2
        · intro j j' hlt hAdj
          apply hno j j' hlt
          rw [hb j',ha j]
          exact ⟨rfl,hAdj⟩
      exact cap_transpose hcap ht
    · have hr (j : Fin s) : ∃ a : A,e j=Hub.row (i,a) := by
        have hh:=hside j
        rw [hs] at hh
        have hc:=hcopy j
        cases hj:e j with
        | root=>rw [hj] at hh; contradiction
        | col b=>rw [hj] at hh; contradiction
        | row a=>
          have hai : a.1=i := Option.some.inj (by simpa [hj,copy] using hc)
          exact ⟨a.2,congrArg Hub.row (Prod.ext hai rfl)⟩
      have hc (j : Fin s) : ∃ b : B,child j=Hub.col (i,b) := by
        have hh:=hchildside j
        rw [hside j,hs] at hh
        have hcopy':=hcopyc j
        cases hj:child j with
        | root=>exact False.elim (hroot j hj)
        | row a=>rw [hj] at hh; contradiction
        | col b=>
          have hbi : b.1=i := Option.some.inj (by simpa [hj,copy] using hcopy')
          exact ⟨b.2,congrArg Hub.col (Prod.ext hbi rfl)⟩
      choose a ha using hr
      choose b hb using hc
      have ht : BFSMatch.Triangular E a b := by
        refine ⟨?_,?_⟩
        · intro j
          have hh:=he j
          rw [ha j,hb j] at hh
          exact hh.2
        · intro j j' hlt hAdj
          apply hno j j' hlt
          rw [ha j',hb j]
          exact ⟨rfl,hAdj⟩
      exact cap_triangle hcap ht
  · change S.card≤k
    rw [Finset.not_nonempty_iff_eq_empty.mp hS,Finset.card_empty]
    exact Nat.zero_le _
theorem layerInternal_bound {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (D : BFSData (h:=h) E) (i : Fin h) (l k : Nat) (hcap : MatchCap E k) :
    (layerInternal E D i l).card≤k+1 := by
  classical
  have hsub : layerInternal E D i l⊆insert (D.parent Hub.root) (goodLayer E D i l) := by
    intro v hv
    obtain ⟨u,hu,he⟩ := ((Finset.mem_filter.mp hv).2).2.2
    by_cases hr:u=Hub.root
    · subst u
      exact Finset.mem_insert.mpr (Or.inl he.symm)
    · exact Finset.mem_insert.mpr (Or.inr (Finset.mem_filter.mpr ⟨hv,u,hu,hr,he⟩))
  exact (Finset.card_le_card hsub).trans
    ((Finset.card_insert_le _ _).trans (by have hh:=goodLayer_bound E D i l k hcap; omega))
open Classical in
noncomputable def copyInternal {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (D : BFSData (h:=h) E) (i : Fin h) : Finset (Vertex h A B) :=
  Finset.univ.filter (fun v=>copy v=some i∧internal E D v)
theorem normal_copy_bound {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (D : BFSData (h:=h) E) (i : Fin h) (k : Nat) (hcap : MatchCap E k)
    (hi : copy D.start≠some i) (hB : ∀ b,∃ a,E a b) :
    (copyInternal E D i).card≤k := by
  classical
  have hsub : copyInternal E D i⊆goodLayer E D i (D.dist Hub.root+1) := by
    intro v hv
    obtain ⟨hc,hI⟩ := (Finset.mem_filter.mp hv).2
    obtain ⟨u,hu,he⟩ := hI
    have hI : internal E D v := ⟨u,hu,he⟩
    have hnot : u≠Hub.root := by
      intro hr
      subst u
      have hh := D.parent_dist Hub.root hu
      rw [he] at hh
      have hlow := normal_above_root E D i hi v hc
      omega
    have hdist : D.dist v=D.dist Hub.root+1 := by
      cases v with
      | root=>contradiction
      | row a=>
        have ha : a.1=i := Option.some.inj hc
        rw [show a=(i,a.2) from Prod.ext ha rfl]
        exact normal_row_dist E D i hi a.2
      | col b=>
        have hb : b.1=i := Option.some.inj hc
        rw [show b=(i,b.2) from Prod.ext hb rfl] at hI
        exact False.elim (normal_col_nochild E D hB i hi b.2 hI)
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _,hc,hdist,hI⟩,u,hu,hnot,he⟩
  exact (Finset.card_le_card hsub).trans (goodLayer_bound E D i _ k hcap)
theorem any_copy_bound {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (D : BFSData (h:=h) E) (i : Fin h) (k : Nat) (hcap : MatchCap E k)
    (hB : ∀ b,∃ a,E a b) : (copyInternal E D i).card≤4*(k+1) := by
  classical
  let S := copyInternal E D i
  have hm : Set.MapsTo D.dist ↑S ↑(Finset.range 4) := by
    intro v hv
    obtain ⟨u,hu,he⟩ := (Finset.mem_filter.mp hv).2.2
    have hh := D.parent_dist u hu
    rw [he] at hh
    have hU := all_dist_le_four E D hB u
    apply Finset.mem_range.mpr
    omega
  have hsum : S.card=∑ l∈Finset.range 4,(layerInternal E D i l).card := by
    rw [Finset.card_eq_sum_card_fiberwise hm]
    apply Finset.sum_congr rfl
    intro l hl
    congr 1
    ext v
    simp [S,copyInternal,layerInternal]
    tauto
  rw [show copyInternal E D i=S from rfl,hsum]
  calc
    ∑ l∈Finset.range 4,(layerInternal E D i l).card≤∑ l∈Finset.range 4,(k+1) :=
      Finset.sum_le_sum (fun l _=>layerInternal_bound E D i l k hcap)
    _=4*(k+1) := by simp
open Classical in
noncomputable def totalInternal {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (D : BFSData (h:=h) E) : Finset (Vertex h A B) :=
  Finset.univ.filter (internal E D)
theorem total_internal_le_copies {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (D : BFSData (h:=h) E) :
    (totalInternal E D).card≤1+∑ i:Fin h,(copyInternal E D i).card := by
  classical
  let S := (Finset.univ : Finset (Fin h)).biUnion (copyInternal E D)
  have hs : totalInternal E D⊆insert Hub.root S := by
    intro v hv
    have hi := (Finset.mem_filter.mp hv).2
    cases v with
    | root=>exact Finset.mem_insert_self _ _
    | row a=>exact Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr ⟨a.1,Finset.mem_univ _,Finset.mem_filter.mpr ⟨Finset.mem_univ _,rfl,hi⟩⟩)
    | col b=>exact Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr ⟨b.1,Finset.mem_univ _,Finset.mem_filter.mpr ⟨Finset.mem_univ _,rfl,hi⟩⟩)
  have h1 := Finset.card_le_card hs
  have h2 : (insert Hub.root S).card≤S.card+1 := Finset.card_insert_le _ _
  have h3 : S.card≤∑ i:Fin h,(copyInternal E D i).card := Finset.card_biUnion_le
  omega
theorem amplified_upper {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (D : BFSData (h:=h) E) (k : Nat) (hcap : MatchCap E k)
    (hB : ∀ b,∃ a,E a b) :
    (totalInternal E D).card≤max (1+h*k) (1+(h-1)*k+4*(k+1)) := by
  classical
  have ht := total_internal_le_copies E D
  cases hs:copy D.start with
  | none =>
    have hn (i : Fin h) : copy D.start≠some i := by rw [hs]; simp
    have hsum : (∑ i:Fin h,(copyInternal E D i).card)≤h*k := by
      calc
        _≤∑ i:Fin h,k := Finset.sum_le_sum (fun i _=>normal_copy_bound E D i k hcap (hn i) hB)
        _=h*k := by simp
    exact (by omega : (totalInternal E D).card≤1+h*k).trans (le_max_left _ _)
  | some i =>
    let S := (Finset.univ : Finset (Fin h)).erase i
    have hsum : ∑ j∈S,(copyInternal E D j).card≤(h-1)*k := by
      calc
        _≤∑ j∈S,k := Finset.sum_le_sum (fun j hj=>normal_copy_bound E D j k hcap (by
          rw [hs]
          intro he
          exact (Finset.mem_erase.mp hj).1 (Option.some.inj he).symm) hB)
        _=(h-1)*k := by simp [S,Finset.card_erase_of_mem]
    have h0 := Finset.sum_erase_add (Finset.univ : Finset (Fin h)) (fun j=>(copyInternal E D j).card) (Finset.mem_univ i)
    change (∑ j∈S,(copyInternal E D j).card)+(copyInternal E D i).card=∑ j:Fin h,(copyInternal E D j).card at h0
    have hi := any_copy_bound E D i k hcap hB
    exact (by omega : (totalInternal E D).card≤1+(h-1)*k+4*(k+1)).trans (le_max_right _ _)
theorem amplified_no_instance {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (k : Nat) (hcap : MatchCap E k) (hB : ∀ b,∃ a,E a b)
    (D : BFSData (h:=4*(k+1)+1) E) :
    (totalInternal E D).card<1+(4*(k+1)+1)*(k+1) := by
  have h := amplified_upper E D k hcap hB
  have h1 : 1+(4*(k+1)+1)*k<1+(4*(k+1)+1)*(k+1) := by nlinarith
  have h2 : 1+(4*(k+1)+1-1)*k+4*(k+1)<1+(4*(k+1)+1)*(k+1) := by
    rw [show 4*(k+1)+1-1=4*(k+1) by omega]
    nlinarith
  exact h.trans_lt (max_lt h1 h2)
theorem copy_latest_choice {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (rank : A→Nat) (hr : Function.Injective rank) (p : B→A) (hp : Latest E rank p) :
    ∃ rank' : Fin h×A→Nat,Function.Injective rank'∧
      Latest (copyE E) rank' (fun b=> (b.1,p b.2)) := by
  let K := h+1
  let f (u : Fin h×A) := rank u.2*K+u.1.val
  have hlt (u v : Fin h×A) (he : rank u.2<rank v.2) : f u<f v := by
    have hs : (rank u.2+1)*K≤rank v.2*K := Nat.mul_le_mul_right _ (by omega)
    have hu : u.1.val<K := by dsimp [K]; have hh:=u.1.isLt; omega
    dsimp [f]
    rw [Nat.add_mul] at hs
    omega
  refine ⟨f,?_,?_⟩
  · intro u v he
    have hEq : rank u.2=rank v.2 := by
      rcases lt_trichotomy (rank u.2) (rank v.2) with h|h|h
      · exact False.elim ((ne_of_lt (hlt u v h)) he)
      · exact h
      · exact False.elim ((ne_of_lt (hlt v u h)) he.symm)
    have hEq' : u.2=v.2 := hr hEq
    dsimp [f] at he
    rw [hEq] at he
    exact Prod.ext (Fin.ext (by omega)) hEq'
  · intro b
    refine ⟨⟨rfl,(hp b.2).1⟩,?_⟩
    intro a ha
    have he := (hp b.2).2 a.2 ha.2
    rcases lt_or_eq_of_le he with hl|hl
    · exact (hlt a (b.1,p b.2) hl).le
    · simp [f,ha.1,hl]
theorem root_data_exists {h : Nat} {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (hB : ∀ b,∃ a,E a b) (rank : Fin h×A→Nat) (hr : Function.Injective rank)
    (p : Fin h×B→Fin h×A) (hp : Latest (copyE E) rank p) :
    ∃ D:BFSData (h:=h) E,D.start=Hub.root ∧ D.parent=hubParent p ∧ HubFIFO (copyE E) D.order := by
  have hB' (b : Fin h×B) : ∃ a,copyE E a b := by
    obtain ⟨a,ha⟩ := hB b.2
    exact ⟨(b.1,a),rfl,ha⟩
  obtain ⟨order,hf,he⟩ := hub_fifo_exists (copyE E) hB' rank hr
  have hp' : Latest (copyE E) (fun a=>order (.row a)) p := by
    intro b
    refine ⟨(hp b).1,?_⟩
    intro a ha
    change order (.row a)≤order (.row (p b))
    rw [he,he]
    exact Nat.succ_le_succ ((hp b).2 a ha)
  have hl := hub_lastIn hf hp'
  let D : BFSData (h:=h) E :=
    { start := Hub.root
      dist := layer
      order := order
      parent := hubParent p
      start_zero := rfl
      edge_dist := by
        intro u v huv
        rcases hub_consecutive (copyE E) huv with h|h <;> omega
      parent_adj := fun v hv=>(hl v hv).1
      parent_dist := by
        intro v hv
        cases v
        · contradiction
        · rfl
        · rfl
      order_inj := hf.1
      order_layer := by
        intro u v huv
        cases u <;> cases v <;> simp [layer] at huv
        · exact hf.2.1 _
        · rename_i b
          obtain ⟨a,ha⟩ := hB' b
          exact (hf.2.1 a).trans (hf.2.2.1 a b)
        · exact hf.2.2.1 _ _
      last := fun v hv u hu he=>(hl v hv).2.2 u hu he }
  exact ⟨D,rfl,rfl,hf⟩
theorem copy_parent_count {h : Nat} {A B : Type*} [Fintype B] (p : B→A) :
    (parentSet (fun b:Fin h×B=>(b.1,p b.2))).card=h*(parentSet p).card := by
  classical
  letI : DecidableEq (Fin h×A) := fun a b=>Classical.propDecidable (a=b)
  have he : parentSet (fun b:Fin h×B=>(b.1,p b.2))=(Finset.univ : Finset (Fin h))×ˢparentSet p := by
    ext u
    rcases u with ⟨i,a⟩
    constructor
    · intro hu
      obtain ⟨⟨j,b⟩,hb,he⟩ := Finset.mem_image.mp hu
      exact Finset.mem_product.mpr ⟨Finset.mem_univ _,Finset.mem_image.mpr ⟨b,Finset.mem_univ _,congrArg Prod.snd he⟩⟩
    · intro hu
      obtain ⟨b,hb,he⟩ := Finset.mem_image.mp (Finset.mem_product.mp hu).2
      exact Finset.mem_image.mpr ⟨(i,b),Finset.mem_univ _,Prod.ext rfl he⟩
  rw [he,Finset.card_product]
  simp
theorem amplified_yes {h : Nat} {A B : Type*} [Fintype A] [Fintype B] [Nonempty A]
    (hh : 0<h) (E : A→B→Prop) (hB : ∀ b,∃ a,E a b) (k : Nat)
    (hm : ∃ s:Nat,k≤s∧∃ a : Fin s→A,∃ b : Fin s→B,BFSUR.UniqueMatching E a b) :
    ∃ D : BFSData (h:=h) E,D.start=Hub.root ∧ HubFIFO (copyE E) D.order ∧
      1+h*k≤(totalInternal E D).card := by
  classical
  obtain ⟨rank,hr,p,hp,hk⟩ := (latest_UR_threshold E hB k).mpr hm
  obtain ⟨rank',hr',hp'⟩ := copy_latest_choice (h:=h) E rank hr p hp
  let p' (b : Fin h×B) : Fin h×A := (b.1,p b.2)
  obtain ⟨D,hstart,hpar,hf⟩ := root_data_exists E hB rank' hr' p' hp'
  have he : totalInternal E D=internalSet p' := by
    ext u
    simp only [totalInternal,internalSet,Finset.mem_filter,Finset.mem_univ,true_and,internal,hstart,hpar]
  letI : Nonempty (Fin h×A) := ⟨(⟨0,hh⟩,Classical.choice inferInstance)⟩
  refine ⟨D,hstart,hf,?_⟩
  rw [he,internal_count,copy_parent_count]
  exact Nat.add_le_add_left (Nat.mul_le_mul_left h hk) _
theorem free_root_UR_equiv {A B : Type*} [Fintype A] [Fintype B] [Nonempty A]
    (E : A→B→Prop) (hB : ∀ b,∃ a,E a b) (k : Nat) (hk : 0<k) :
    (∃ s:Nat,k≤s∧∃ a : Fin s→A,∃ b : Fin s→B,BFSUR.UniqueMatching E a b) ↔
    ∃ D : BFSData (h:=4*k+1) E,1+(4*k+1)*k≤(totalInternal E D).card := by
  constructor
  · intro h
    obtain ⟨D,_,_,he⟩ := amplified_yes (h:=4*k+1) (by omega) E hB k h
    exact ⟨D,he⟩
  · rintro ⟨D,hD⟩
    by_contra hn
    have hcap : MatchCap E (k-1) := by
      intro s a b h
      by_contra hbad
      exact hn ⟨s,by omega,a,b,h⟩
    have he : k-1+1=k := by omega
    have hu := amplified_upper E D (k-1) hcap hB
    have h1 : 1+(4*k+1)*(k-1)<1+(4*k+1)*k := by
      have hlt : k-1<k := by omega
      exact Nat.add_lt_add_left (Nat.mul_lt_mul_of_pos_left hlt (by omega)) _
    have h2 : 1+(4*k+1-1)*(k-1)+4*(k-1+1)<1+(4*k+1)*k := by
      rw [he,show 4*k+1-1=4*k by omega]
      have hh : 4*k*(k-1)+4*k=4*k*k := by
        calc
          _=4*k*(k-1+1) := by ring
          _=_ := by rw [he]
      nlinarith
    have hlt := hu.trans_lt (max_lt h1 h2)
    omega
theorem mc_row_nonempty {q n M : Nat} (D : BFSMatch.MCData q n M)
    (hV : ∀ i,∃ v,D.allowed i v) (i : Fin (q+n)) : Nonempty ((BFSMatch.mcPattern D).Row i) := by
  classical
  change Nonempty (BFSMatch.rowType D i)
  apply Fin.addCases (motive:=fun i=>Nonempty (BFSMatch.rowType D i)) _ _ i
  · intro k
    obtain ⟨v,hv⟩ := hV k
    refine ⟨⟨v,?_,?_⟩⟩
    · intro i hi
      have he:=Fin.castAdd_inj.mp hi
      subst i
      exact hv
    · intro p hp
      exact False.elim (BFSMatch.vertex_ne_pair k p hp)
  · intro p
    refine ⟨⟨⟨0,D.positive⟩,?_,?_⟩⟩
    · intro k hk
      exact False.elim (BFSMatch.vertex_ne_pair k p hk.symm)
    · intro j hj
      rfl
theorem mc_B_neighbors {q n M R : Nat} (D : BFSMatch.MCData q n M) (hV : ∀ i,∃ v,D.allowed i v)
    (b : BFSMatch.ColVertex (BFSMatch.mcPattern D) R) :
    ∃ a : BFSMatch.RowVertex (BFSMatch.mcPattern D) R,BFSMatch.adj (BFSMatch.mcPattern D) a b := by
  classical
  let label := Classical.choice (mc_row_nonempty D hV b.group)
  exact ⟨⟨b.group,b.level,label⟩,by simp [BFSMatch.adj]⟩
open Classical in
theorem mc_free_root_reduction {q n M : Nat} (D : BFSMatch.MCData q n M) (hq : 0<q) (hV : ∀ i,∃ v,D.allowed i v) :
    let g := q+n
    let R := BFSMatch.levelCount g
    let k := R*g
    let A := BFSMatch.RowVertex (BFSMatch.mcPattern D) R
    let B := BFSMatch.ColVertex (BFSMatch.mcPattern D) R
    letI : Fintype A := Fintype.ofFinite A
    letI : Fintype B := Fintype.ofFinite B
    BFSMatch.MCValue D ↔ ∃ data : BFSData (h:=4*k+1) (BFSMatch.adj (R:=R) (BFSMatch.mcPattern D)),1+(4*k+1)*k≤(totalInternal (BFSMatch.adj (R:=R) (BFSMatch.mcPattern D)) data).card := by
  dsimp only
  let R := BFSMatch.levelCount (q+n)
  let A := BFSMatch.RowVertex (BFSMatch.mcPattern D) R
  let B := BFSMatch.ColVertex (BFSMatch.mcPattern D) R
  letI : Fintype A := Fintype.ofFinite A
  letI : Fintype B := Fintype.ofFinite B
  have hg : 0<q+n := by omega
  have hR : 0<R := by dsimp [R,BFSMatch.levelCount]; omega
  letI : Nonempty A := ⟨⟨⟨0,hg⟩,⟨0,hR⟩,Classical.choice (mc_row_nonempty D hV ⟨0,hg⟩)⟩⟩
  exact (BFSMatch.mc_UR_iff D).trans (free_root_UR_equiv _ (mc_B_neighbors D hV) _ (Nat.mul_pos hR hg))
end BFSCopies

#print axioms BFSCopies.adjacent_same_copy
#print axioms BFSCopies.adjacent_opposite
#print axioms BFSCopies.root_dist_le_two
#print axioms BFSCopies.all_dist_le_four
#print axioms BFSCopies.normal_above_root
#print axioms BFSCopies.normal_row_dist
#print axioms BFSCopies.normal_col_dist
#print axioms BFSCopies.normal_parent_row
#print axioms BFSCopies.normal_col_nochild
#print axioms BFSCopies.side_parity
#print axioms BFSCopies.same_layer_side
#print axioms BFSCopies.cap_triangle
#print axioms BFSCopies.cap_transpose
#print axioms BFSCopies.goodLayer_bound
#print axioms BFSCopies.layerInternal_bound
#print axioms BFSCopies.normal_copy_bound
#print axioms BFSCopies.any_copy_bound
#print axioms BFSCopies.total_internal_le_copies
#print axioms BFSCopies.amplified_upper
#print axioms BFSCopies.amplified_no_instance
#print axioms BFSCopies.copy_latest_choice
#print axioms BFSCopies.root_data_exists
#print axioms BFSCopies.copy_parent_count
#print axioms BFSCopies.amplified_yes
#print axioms BFSCopies.free_root_UR_equiv
#print axioms BFSCopies.mc_row_nonempty
#print axioms BFSCopies.mc_B_neighbors
#print axioms BFSCopies.mc_free_root_reduction
