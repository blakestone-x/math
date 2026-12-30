import BFSUR
namespace BFSLast
set_option maxHeartbeats 0
def Latest {A B : Type*} (E : A→B→Prop) (rank : A→Nat) (p : B→A) : Prop :=
  ∀ b,E (p b) b∧∀ a,E a b→ rank a≤rank (p b)
theorem latest_exists {A B : Type*} [Fintype A] (E : A→B→Prop) (rank : A→Nat)
    (hB : ∀ b,∃ a,E a b) : ∃ p,Latest E rank p := by
  classical
  have h (b : B) : (Finset.univ.filter (fun a=>E a b)).Nonempty := by
    obtain ⟨a,ha⟩ := hB b
    exact ⟨a,Finset.mem_filter.mpr ⟨Finset.mem_univ _,ha⟩⟩
  have hh (b : B) : ∃ x,E x b∧∀ a,E a b→ rank a≤rank x := by
    obtain ⟨x,hx,hmax⟩ := Finset.exists_max_image (Finset.univ.filter (fun a=>E a b)) rank (h b)
    exact ⟨x,(Finset.mem_filter.mp hx).2,fun a ha=>hmax a (Finset.mem_filter.mpr ⟨Finset.mem_univ _,ha⟩)⟩
  choose p hp hm using hh
  exact ⟨p,fun b=>⟨hp b,hm b⟩⟩
theorem latest_unique {A B : Type*} {E : A→B→Prop} {rank : A→Nat} (hr : Function.Injective rank)
    {p q : B→A} (hp : Latest E rank p) (hq : Latest E rank q) : p=q := by
  funext b
  exact hr (le_antisymm ((hq b).2 _ (hp b).1) ((hp b).2 _ (hq b).1))
open Classical in
noncomputable def parentSet {A B : Type*} [Fintype B] (p : B→A) : Finset A := Finset.univ.image p
theorem parent_triangular {A B : Type*} [Fintype B] {E : A→B→Prop} {rank : A→Nat}
    (hr : Function.Injective rank) {p : B→A} (hp : Latest E rank p) :
    ∃ a : Fin (parentSet p).card→A,∃ b : Fin (parentSet p).card→B,BFSMatch.Triangular E a b := by
  classical
  let S := parentSet p
  letI : LinearOrder A := LinearOrder.lift' rank hr
  letI : DecidableEq A := fun a b=>Classical.propDecidable (a=b)
  let e := S.orderEmbOfFin rfl
  have hex (i : Fin S.card) : ∃ b,p b=e i := by
    obtain ⟨b,hb,he⟩ := Finset.mem_image.mp (Finset.orderEmbOfFin_mem S rfl i)
    exact ⟨b,he⟩
  choose b hb using hex
  refine ⟨e,b,?_,?_⟩
  · intro i
    rw [←hb i]
    exact (hp (b i)).1
  · intro i j hij hE
    have hlt : rank (e i)<rank (e j) := e.strictMono hij
    have hle := (hp (b i)).2 (e j) hE
    rw [hb i] at hle
    omega
theorem matching_latest_order {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (hB : ∀ b,∃ a,E a b) {s : Nat} {a : Fin s→A} {b : Fin s→B}
    (ht : BFSMatch.Triangular E a b) :
    ∃ rank : A→Nat,Function.Injective rank∧∃ p,Latest E rank p∧∀ i,p (b i)=a i := by
  classical
  let S := Finset.univ.image a
  have ha := BFSMatch.row_inj ht
  let e : A≃Fin (Fintype.card A) := Fintype.equivFin A
  have hex (u : A) (hu : u∈S) : ∃ i,a i=u := by
    obtain ⟨i,hi,he⟩ := Finset.mem_image.mp hu
    exact ⟨i,he⟩
  let inv (u : A) (hu : u∈S) : Fin s := Classical.choose (hex u hu)
  have hinv (u : A) (hu : u∈S) : a (inv u hu)=u := Classical.choose_spec (hex u hu)
  let rank (u : A) : Nat := if h:u∈S then Fintype.card A+(inv u h).val else (e u).val
  have hit (i : Fin s) : a i∈S := Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩
  have hrank (i : Fin s) : rank (a i)=Fintype.card A+i.val := by
    unfold rank
    rw [dif_pos (hit i),show inv (a i) (hit i)=i from ha (hinv (a i) (hit i))]
  have hr : Function.Injective rank := by
    intro u v he
    by_cases hu:u∈S <;> by_cases hv:v∈S
    · rw [show rank u=Fintype.card A+(inv u hu).val from dif_pos hu,
          show rank v=Fintype.card A+(inv v hv).val from dif_pos hv] at he
      have hh : inv u hu=inv v hv := Fin.ext (by omega)
      exact (hinv u hu).symm.trans (hh ▸ hinv v hv)
    · rw [show rank u=Fintype.card A+(inv u hu).val from dif_pos hu,
          show rank v=(e v).val from dif_neg hv] at he
      omega
    · rw [show rank u=(e u).val from dif_neg hu,
          show rank v=Fintype.card A+(inv v hv).val from dif_pos hv] at he
      omega
    · rw [show rank u=(e u).val from dif_neg hu,
          show rank v=(e v).val from dif_neg hv] at he
      exact e.injective (Fin.ext he)
  obtain ⟨p,hp⟩ := latest_exists E rank hB
  refine ⟨rank,hr,p,hp,?_⟩
  intro i
  have hle : rank (a i)≤rank (p (b i)) := (hp (b i)).2 (a i) (ht.1 i)
  have hmem : p (b i)∈S := by
    by_contra h
    rw [hrank i,show rank (p (b i))=(e (p (b i))).val from dif_neg h] at hle
    have hh := (e (p (b i))).isLt
    omega
  obtain ⟨j,hj⟩ := hex _ hmem
  have hji : i≤j := by rw [←hj,hrank,hrank] at hle; omega
  have hnot : ¬i<j := fun he=>ht.2 i j he (hj.symm ▸ (hp (b i)).1)
  have he : i=j := le_antisymm hji (le_of_not_gt hnot)
  subst j
  exact hj.symm
theorem matching_parent_count {A B : Type*} [Fintype A] [Fintype B]
    (E : A→B→Prop) (hB : ∀ b,∃ a,E a b) {s : Nat} {a : Fin s→A} {b : Fin s→B}
    (ht : BFSMatch.Triangular E a b) :
    ∃ rank : A→Nat,Function.Injective rank∧∃ p,Latest E rank p∧s≤(parentSet p).card := by
  classical
  obtain ⟨rank,hr,p,hp,hm⟩ := matching_latest_order E hB ht
  refine ⟨rank,hr,p,hp,?_⟩
  have hsub : Finset.univ.image a⊆parentSet p := by
    intro x hx
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hx
    exact Finset.mem_image.mpr ⟨b i,Finset.mem_univ _,hm i⟩
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_image_of_injective _ (BFSMatch.row_inj ht)] at hcard
  simpa using hcard
theorem latest_UR_threshold {A B : Type*} [Fintype A] [Fintype B] (E : A→B→Prop) (hB : ∀ b,∃ a,E a b) (k : Nat) :
    (∃ rank : A→Nat,Function.Injective rank∧∃ p,Latest E rank p∧k≤(parentSet p).card) ↔
    ∃ s:Nat,k≤s∧∃ a : Fin s→A,∃ b : Fin s→B,BFSUR.UniqueMatching E a b := by
  constructor
  · rintro ⟨rank,hr,p,hp,hk⟩
    obtain ⟨a,b,ht⟩ := parent_triangular hr hp
    exact ⟨_,hk,a,b,BFSMatch.triangular_is_UR ht⟩
  · rintro ⟨s,hs,a,b,h⟩
    obtain ⟨e,he⟩ := BFSMatch.UR_has_triangular_order h
    obtain ⟨rank,hr,p,hp,hk⟩ := matching_parent_count E hB he
    exact ⟨rank,hr,p,hp,hs.trans hk⟩
def First {A B : Type*} (E : A→B→Prop) (rank : A→Nat) (p : B→A) : Prop :=
  ∀ b,E (p b) b∧∀ a,E a b→ rank (p b)≤rank a
theorem first_exists {A B : Type*} [Fintype A] (E : A→B→Prop) (rank : A→Nat)
    (hB : ∀ b,∃ a,E a b) : ∃ p,First E rank p := by
  classical
  have h (b : B) : (Finset.univ.filter (fun a=>E a b)).Nonempty := by
    obtain ⟨a,ha⟩ := hB b
    exact ⟨a,Finset.mem_filter.mpr ⟨Finset.mem_univ _,ha⟩⟩
  have hh (b : B) : ∃ x,E x b∧∀ a,E a b→ rank x≤rank a := by
    obtain ⟨x,hx,hmin⟩ := Finset.exists_min_image (Finset.univ.filter (fun a=>E a b)) rank (h b)
    exact ⟨x,(Finset.mem_filter.mp hx).2,fun a ha=>hmin a (Finset.mem_filter.mpr ⟨Finset.mem_univ _,ha⟩)⟩
  choose p hp hm using hh
  exact ⟨p,fun b=>⟨hp b,hm b⟩⟩
inductive Hub (A B : Type*)
| root : Hub A B
| row : A→Hub A B
| col : B→Hub A B
deriving Fintype
def hubAdj {A B : Type*} (E : A→B→Prop) : Hub A B→Hub A B→Prop
| .root,.row _=>True
| .row _,.root=>True
| .row a,.col b=>E a b
| .col b,.row a=>E a b
| _,_=>False
theorem hub_symm {A B : Type*} (E : A→B→Prop) : Symmetric (hubAdj E) := by
  intro u v h
  cases u <;> cases v <;> exact h
theorem hub_irrefl {A B : Type*} (E : A→B→Prop) : ∀ u,¬hubAdj E u u := by intro u; cases u <;> simp [hubAdj]
def layer {A B : Type*} : Hub A B→Nat
| .root=>0
| .row _=>1
| .col _=>2
theorem hub_consecutive {A B : Type*} (E : A→B→Prop) {u v : Hub A B} (he : hubAdj E u v) :
    layer u+1=layer v∨layer v+1=layer u := by
  cases u <;> cases v <;> simp_all [hubAdj,layer]
theorem hub_root_reaches {A B : Type*} (E : A→B→Prop) (hB : ∀ b,∃ a,E a b) (u : Hub A B) :
    u=Hub.root ∨ hubAdj E Hub.root u ∨ ∃ v,hubAdj E Hub.root v∧hubAdj E v u := by
  cases u with
  | root=>exact Or.inl rfl
  | row a=>exact Or.inr (Or.inl trivial)
  | col b=>
    obtain ⟨a,ha⟩ := hB b
    exact Or.inr (Or.inr ⟨Hub.row a,trivial,ha⟩)
def HubFIFO {A B : Type*} (E : A→B→Prop) (order : Hub A B→Nat) : Prop :=
  Function.Injective order ∧ (∀ a,order Hub.root<order (Hub.row a)) ∧
  (∀ a b,order (Hub.row a)<order (Hub.col b)) ∧
  ∃ f:B→A,First E (fun a=>order (.row a)) f ∧
    ∀ b b',order (.col b)<order (.col b')→ order (.row (f b))≤order (.row (f b'))
theorem hub_fifo_exists {A B : Type*} [Fintype A] [Fintype B] (E : A→B→Prop)
    (hB : ∀ b,∃ a,E a b) (rank : A→Nat) (hr : Function.Injective rank) :
    ∃ order : Hub A B→Nat,HubFIFO E order∧∀ a,order (.row a)=rank a+1 := by
  classical
  obtain ⟨f,hf⟩ := first_exists E rank hB
  let L := (Finset.univ : Finset A).sup rank+2
  let e : B≃Fin (Fintype.card B) := Fintype.equivFin B
  let K := Fintype.card B+1
  let order : Hub A B→Nat
    | .root=>0
    | .row a=>rank a+1
    | .col b=>L+rank (f b)*K+(e b).val
  have hrow (a : A) : order (.row a)<L := by
    have hle : rank a≤(Finset.univ : Finset A).sup rank := Finset.le_sup (f:=rank) (Finset.mem_univ a)
    dsimp [order,L]
    omega
  have hcol (b : B) : L≤order (.col b) := by dsimp [order]; omega
  have hc (b b' : B) (h : rank (f b)<rank (f b')) : order (.col b)<order (.col b') := by
    have hstep : (rank (f b)+1)*K≤rank (f b')*K := Nat.mul_le_mul_right _ (by omega)
    have hlt : (e b).val<K := by dsimp [K]; have he:=(e b).isLt; omega
    dsimp [order]
    rw [Nat.add_mul] at hstep
    omega
  have hOrd : Function.Injective order := by
    intro u v he
    cases u <;> cases v
    · rfl
    · simp [order] at he
    · rename_i b
      have hh := hcol b
      dsimp [order,L] at he hh
      omega
    · simp [order] at he
    · congr 1
      exact hr (by simpa [order] using he)
    · rename_i a b
      have ha:=hrow a
      have hb:=hcol b
      omega
    · rename_i b
      have hh:=hcol b
      dsimp [order,L] at he hh
      omega
    · rename_i b a
      have ha:=hrow a
      have hb:=hcol b
      omega
    · rename_i b b'
      have heq : rank (f b)=rank (f b') := by
        rcases lt_trichotomy (rank (f b)) (rank (f b')) with h|h|h
        · exact False.elim ((ne_of_lt (hc b b' h)) he)
        · exact h
        · exact False.elim ((ne_of_lt (hc b' b h)) he.symm)
      dsimp [order] at he
      rw [heq] at he
      congr 1
      apply e.injective
      apply Fin.ext
      omega
  refine ⟨order,⟨hOrd,fun a=>by simp [order],fun a b=>(hrow a).trans_le (hcol b),?_⟩,fun _=>rfl⟩
  refine ⟨f,?_,?_⟩
  · intro b
    refine ⟨(hf b).1,?_⟩
    intro a ha
    simpa [order] using (hf b).2 a ha
  · intro b b' h
    change rank (f b)+1≤rank (f b')+1
    by_contra hn
    have he : rank (f b')<rank (f b) := by omega
    exact (not_lt_of_ge (le_of_lt h)) (hc b' b he)
def hubParent {A B : Type*} (p : B→A) : Hub A B→Hub A B
| .root=>.root
| .row _=>.root
| .col b=>.row (p b)
def LastIn {A B : Type*} (E : A→B→Prop) (order : Hub A B→Nat) (parent : Hub A B→Hub A B) : Prop :=
  ∀ v,v≠.root→hubAdj E (parent v) v ∧ order (parent v)<order v ∧
    ∀ u,hubAdj E u v→ order u<order v→ order u≤order (parent v)
theorem hub_lastIn {A B : Type*} {E : A→B→Prop} {order : Hub A B→Nat}
    (hf : HubFIFO E order) {p : B→A} (hp : Latest E (fun a=>order (.row a)) p) :
    LastIn E order (hubParent p) := by
  intro v hv
  cases v with
  | root=>exact False.elim (hv rfl)
  | row a=>
    refine ⟨trivial,hf.2.1 a,?_⟩
    intro u hu hlt
    cases u with
    | root=>exact le_rfl
    | row a'=>exact False.elim hu
    | col b=>exact False.elim ((not_lt_of_ge (hf.2.2.1 a b).le) hlt)
  | col b=>
    refine ⟨(hp b).1,hf.2.2.1 (p b) b,?_⟩
    intro u hu hlt
    cases u with
    | root=>exact False.elim hu
    | col b'=>exact False.elim hu
    | row a=>exact (hp b).2 a hu
open Classical in
noncomputable def internalSet {A B : Type*} [Fintype A] [Fintype B] (p : B→A) : Finset (Hub A B) :=
  Finset.univ.filter (fun v=>∃ u,u≠Hub.root∧hubParent p u=v)
theorem internal_count {A B : Type*} [Fintype A] [Fintype B] [Nonempty A] (p : B→A) :
    (internalSet p).card=1+(parentSet p).card := by
  classical
  have he : internalSet p=insert Hub.root ((parentSet p).image Hub.row) := by
    ext v
    constructor
    · intro hv
      obtain ⟨u,hn,he⟩ := (Finset.mem_filter.mp hv).2
      cases u with
      | root=>exact False.elim (hn rfl)
      | row a=>exact Finset.mem_insert.mpr (Or.inl he.symm)
      | col b=>exact Finset.mem_insert.mpr (Or.inr (Finset.mem_image.mpr ⟨p b,Finset.mem_image.mpr ⟨b,Finset.mem_univ _,rfl⟩,he⟩))
    · intro hv
      rcases Finset.mem_insert.mp hv with rfl|hv
      · let a : A := Classical.choice inferInstance
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,Hub.row a,by simp,rfl⟩
      · obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hv
        obtain ⟨b,hb,he⟩ := Finset.mem_image.mp ha
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,Hub.col b,by simp,by rw [hubParent,he]⟩
  rw [he,Finset.card_insert_of_notMem (by simp),Finset.card_image_of_injective _ (by intro a b he; cases he; rfl)]
  omega
theorem hub_FIFO_UR_equiv {A B : Type*} [Fintype A] [Fintype B] [Nonempty A] (E : A→B→Prop)
    (hB : ∀ b,∃ a,E a b) (k : Nat) :
    (∃ order : Hub A B→Nat,HubFIFO E order∧
      ∃ p:B→A,Latest E (fun a=>order (.row a)) p∧LastIn E order (hubParent p)∧
        1+k≤(internalSet p).card) ↔
    ∃ s:Nat,k≤s∧∃ a : Fin s→A,∃ b : Fin s→B,BFSUR.UniqueMatching E a b := by
  constructor
  · rintro ⟨order,hf,p,hp,hl,hk⟩
    have hr : Function.Injective (fun a=>order (Hub.row a)) := by
      intro a b h
      have he := hf.1 h
      cases he
      rfl
    rw [internal_count] at hk
    exact (latest_UR_threshold E hB k).mp ⟨_,hr,p,hp,by omega⟩
  · intro h
    obtain ⟨rank,hr,p,hp,hk⟩ := (latest_UR_threshold E hB k).mpr h
    obtain ⟨order,hf,he⟩ := hub_fifo_exists E hB rank hr
    have hp' : Latest E (fun a=>order (.row a)) p := by
      intro b
      refine ⟨(hp b).1,?_⟩
      intro a ha
      change order (Hub.row a)≤order (Hub.row (p b))
      rw [he,he]
      exact Nat.succ_le_succ ((hp b).2 a ha)
    refine ⟨order,hf,p,hp',hub_lastIn hf hp',?_⟩
    rw [internal_count]
    omega
end BFSLast

#print axioms BFSLast.latest_exists
#print axioms BFSLast.latest_unique
#print axioms BFSLast.parent_triangular
#print axioms BFSLast.matching_latest_order
#print axioms BFSLast.matching_parent_count
#print axioms BFSLast.latest_UR_threshold
#print axioms BFSLast.first_exists
#print axioms BFSLast.hub_symm
#print axioms BFSLast.hub_irrefl
#print axioms BFSLast.hub_consecutive
#print axioms BFSLast.hub_root_reaches
#print axioms BFSLast.hub_fifo_exists
#print axioms BFSLast.hub_lastIn
#print axioms BFSLast.internal_count
#print axioms BFSLast.hub_FIFO_UR_equiv
