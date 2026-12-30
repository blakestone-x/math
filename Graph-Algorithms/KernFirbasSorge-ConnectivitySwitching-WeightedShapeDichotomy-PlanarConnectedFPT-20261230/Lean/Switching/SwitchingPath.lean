import SwitchingGlobal
import Mathlib.Data.List.Chain
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
namespace Switching
set_option maxHeartbeats 0
set_option maxRecDepth 10000
section Parity
variable {J : Type*} [DecidableEq J]
theorem pair_even (r : J→J) (hr : Function.Involutive r) (hne : ∀ i,r i≠i)
    (F : Finset J) (hc : ∀ i∈F,r i∈F) : F.card%2=0 := by
  suffices h : ∀ n,∀ F:Finset J,F.card=n → (∀ i∈F,r i∈F) → F.card%2=0 by exact h F.card F rfl hc
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro F hF hc
    by_cases he : F=∅
    · simp [he]
    · obtain ⟨i,hi⟩ := Finset.nonempty_iff_ne_empty.mpr he
      have hri : r i∈F := hc i hi
      let B := (F.erase i).erase (r i)
      have hrB : r i∈F.erase i := Finset.mem_erase.mpr ⟨hne i,hri⟩
      have hcard : B.card+2=F.card := by
        have h1 := Finset.card_erase_add_one hi
        have h2 := Finset.card_erase_add_one hrB
        dsimp [B]; omega
      have hclosed (j : J) (hj : j∈B) : r j∈B := by
        rcases Finset.mem_erase.mp hj with ⟨hjr,hj'⟩
        rcases Finset.mem_erase.mp hj' with ⟨hji,hjF⟩
        have h1 : r j≠r i := fun h=>hji (hr.injective h)
        have h2 : r j≠i := fun h=>hjr (show j=r i by rw [←h,hr])
        exact Finset.mem_erase.mpr ⟨h1,Finset.mem_erase.mpr ⟨h2,hc j hjF⟩⟩
      have hB := ih B.card (by omega) B rfl hclosed
      omega
theorem sum_even {V : Type*} [DecidableEq V] (C : Finset V) (d : V→Nat)
    (h : ∀ v∈C,d v%2=0) : (∑ v∈C,d v)%2=0 := by
  induction C using Finset.induction_on with
  | empty => simp
  | insert a C ha ih =>
    rw [Finset.sum_insert ha]
    have ha' := h a (Finset.mem_insert_self _ _)
    have hC := ih (fun v hv=>h v (Finset.mem_insert_of_mem hv))
    omega
end Parity
section Chains
variable {A : Type*} (R : A→A→Prop)
theorem nodup_suffix_from (u : A) (l : List A) (hm : u∈l)
    (hn : l.Nodup) (hc : l.IsChain R) :
    ∃ t : List A,(u::t).Nodup ∧ (u::t).IsChain R ∧ (u::t).getLast?=l.getLast? := by
  induction l with
  | nil => simp at hm
  | cons v l ih =>
    rcases List.mem_cons.mp hm with h|h
    · subst v
      exact ⟨l,hn,hc,rfl⟩
    · obtain ⟨t,ht,hc',he⟩ := ih h (List.nodup_cons.mp hn).2 hc.tail
      refine ⟨t,ht,hc',?_⟩
      cases l with
      | nil => simp at h
      | cons w l => simpa only [List.getLast?_cons_cons] using he
theorem simple_chain (l : List A) (hc : l.IsChain R) :
    ∃ p : List A,p.Nodup ∧ p.IsChain R ∧ p.head?=l.head? ∧ p.getLast?=l.getLast? := by
  induction l with
  | nil => exact ⟨[],by simp,by simp,rfl,rfl⟩
  | cons u l ih =>
    cases l with
    | nil => exact ⟨[u],by simp,hc,rfl,rfl⟩
    | cons v t =>
      obtain ⟨p,hn,hp,hh,hl⟩ := ih hc.tail
      cases p with
      | nil => simp at hh
      | cons w ws =>
        have h : w=v := Option.some.inj hh
        subst w
        classical
        by_cases he : u∈v::ws
        · obtain ⟨q,hqn,hqc,hql⟩ := nodup_suffix_from R u (v::ws) he hn hp
          exact ⟨u::q,hqn,hqc,rfl,hql.trans (hl.trans List.getLast?_cons_cons.symm)⟩
        · refine ⟨u::v::ws,List.nodup_cons.mpr ⟨he,hn⟩,
            List.IsChain.cons_cons (List.isChain_cons_cons.mp hc).1 hp,rfl,?_⟩
          rw [List.getLast?_cons_cons,List.getLast?_cons_cons,hl]
theorem simple_chain_of_reachable {a b : A} (h : Relation.ReflTransGen R a b) :
    ∃ t,(a::t).Nodup ∧ (a::t).IsChain R ∧ (a::t).getLast?=some b := by
  obtain ⟨l,hl,he⟩ := List.exists_isChain_cons_of_relationReflTransGen h
  obtain ⟨p,hn,hc,hh,hlast⟩ := simple_chain R (a::l) hl
  cases p with
  | nil => simp at hh
  | cons v t =>
    have hv : v=a := Option.some.inj hh
    subst v
    refine ⟨t,hn,hc,?_⟩
    rw [hlast,List.getLast?_eq_some_getLast (List.cons_ne_nil _ _),he]
theorem chain_suffix (l t : List A) (h : (l++t).IsChain R) : t.IsChain R := by
  induction l with
  | nil => exact h
  | cons a l ih => exact ih h.tail
end Chains
namespace Net
universe u
variable {V J : Type u} (D : Net V J) {F : Finset J}
variable [Fintype V] [Fintype J] [DecidableEq V] [DecidableEq J]
def degree (F : Finset J) (v : V) := (F.filter (fun i=>D.loc i=v)).card
omit [Fintype V] [DecidableEq J] in
theorem localX_card (v : V) :
    (GlobalMatching.localX (D:=D) (F:=F) v).card=D.degree F v := by
  classical
  let e : {i : D.Inc v // i∈GlobalMatching.localX (D:=D) (F:=F) v} ≃
      {i : J // i∈F.filter (fun i=>D.loc i=v)} := {
    toFun := fun i => ⟨i.val.val,Finset.mem_filter.mpr ⟨(GlobalMatching.mem_localX _ _).1 i.property,i.val.property⟩⟩
    invFun := fun i => ⟨⟨i.val,(Finset.mem_filter.mp i.property).2⟩,
      (GlobalMatching.mem_localX _ _).2 (Finset.mem_filter.mp i.property).1⟩
    left_inv := by intro i; rfl
    right_inv := by intro i; rfl }
  change (GlobalMatching.localX (D:=D) (F:=F) v).card=(F.filter (fun i=>D.loc i=v)).card
  rw [←Fintype.card_coe,←Fintype.card_coe]
  exact Fintype.card_congr e
def chosenAdj (F : Finset J) (v w : V) : Prop :=
  ∃ i∈F,D.loc i=v ∧ D.loc (D.rev i)=w
omit [Fintype V] [Fintype J] [DecidableEq V] [DecidableEq J] in
theorem chosenAdj_symm (hs : D.Symmetric F) {v w : V} (h : D.chosenAdj F v w) :
    D.chosenAdj F w v := by
  obtain ⟨i,hi,hv,hw⟩ := h
  exact ⟨D.rev i,hs _ hi,hw,by rw [D.rev_inv,hv]⟩
omit [Fintype V] [Fintype J] [DecidableEq V] [DecidableEq J] in
theorem chosenAdj_ne {v w : V} (h : D.chosenAdj F v w) : v≠w := by
  obtain ⟨i,hi,hv,hw⟩ := h
  intro he
  exact D.rev_sep i (hw.trans (he.symm.trans hv.symm))
omit [Fintype J] in
theorem terminal_reachable (a b : V)
    (hs : D.Symmetric F)
    (ha : D.degree F a=1)
    (hother : ∀ v,v≠a→v≠b→ D.degree F v=0 ∨ D.degree F v=2) :
    Relation.ReflTransGen (D.chosenAdj F) a b := by
  classical
  by_contra hn
  let C := Finset.univ.filter (fun v=>Relation.ReflTransGen (D.chosenAdj F) a v)
  have hmem (v : V) : v∈C ↔ Relation.ReflTransGen (D.chosenAdj F) a v := by simp [C]
  have hCa : a∈C := (hmem a).2 .refl
  have hCb : b∉C := fun h=>hn ((hmem b).1 h)
  let T := F.filter (fun i=>D.loc i∈C)
  have hT : ∀ i∈T,D.rev i∈T := by
    intro i hi
    obtain ⟨hiF,hiC⟩ := Finset.mem_filter.mp hi
    have hr := (hmem _).1 hiC
    exact Finset.mem_filter.mpr ⟨hs i hiF,(hmem _).2 (hr.tail ⟨i,hiF,rfl,rfl⟩)⟩
  have hE : T.card%2=0 := pair_even D.rev D.rev_inv (fun i h=>D.rev_sep i (congrArg D.loc h)) T hT
  have heq : (∑ v∈C,D.degree F v)=T.card := Finset.sum_card_fiberwise_eq_card_filter F C D.loc
  have hother' : ∀ v∈C.erase a,D.degree F v%2=0 := by
    intro v hv
    obtain ⟨hva,hvC⟩ := Finset.mem_erase.mp hv
    have hvb : v≠b := by intro he; exact hCb (he ▸ hvC)
    rcases hother v hva hvb with h|h <;> rw [h]
  have hsum := sum_even (C.erase a) (D.degree F) hother'
  have hsplit := Finset.sum_erase_add C (D.degree F) hCa
  rw [ha,heq] at hsplit
  omega
theorem matching_reachable (a b : V)
    (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2) (M : D.GlobalMatching F) :
    Relation.ReflTransGen (D.chosenAdj F) a b := by
  have hh := (global_pattern_iff a b hn).1 ⟨M⟩
  have ha := hh.2 a
  rw [if_pos (Or.inl rfl)] at ha
  apply D.terminal_reachable a b hh.1 ((D.localX_card a).symm.trans ha)
  intro v hva hvb
  have hv := hh.2 v
  rw [if_neg (by exact not_or.mpr ⟨hva,hvb⟩)] at hv
  rw [D.localX_card v] at hv
  exact hv.imp id And.left
def CompatibleTriple (F : Finset J) (u v w : V) : Prop :=
  ∃ i j : D.Inc v,i.val∈F ∧ j.val∈F ∧ D.loc (D.rev i.val)=u ∧
    D.loc (D.rev j.val)=w ∧ D.cls v i≠D.cls v j
omit [Fintype V] [DecidableEq J] in
theorem matching_triple (M : D.GlobalMatching F) {u v w : V} (huw : u≠w)
    (huv : D.chosenAdj F u v) (hvw : D.chosenAdj F v w) :
    D.CompatibleTriple F u v w := by
  obtain ⟨i,hi,hiu,hiv⟩ := huv
  obtain ⟨j,hj,hjv,hjw⟩ := hvw
  let ii : D.Inc v := ⟨D.rev i,hiv⟩
  let jj : D.Inc v := ⟨j,hjv⟩
  have hi' : (ii.val)∈F := M.selected_symmetric i hi
  have hj' : jj.val∈F := hj
  have hrev : D.loc (D.rev ii.val)=u := by dsimp [ii]; rw [D.rev_inv,hiu]
  refine ⟨ii,jj,hi',hj',hrev,hjw,?_⟩
  intro he
  have hinc := (M.localMatching v).class_inj ((GlobalMatching.mem_localX v ii).2 hi')
    ((GlobalMatching.mem_localX v jj).2 hj') he
  exact huw (hrev.symm.trans ((congrArg (fun z:D.Inc v=>D.loc (D.rev z.val)) hinc).trans hjw))
theorem matching_simple_compatible_path (a b : V)
    (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2) (M : D.GlobalMatching F) :
    ∃ t,(a::t).Nodup ∧ (a::t).IsChain (D.chosenAdj F) ∧ (a::t).getLast?=some b ∧
      ∀ (L R : List V) u v w,a::t=L++u::v::w::R→D.CompatibleTriple F u v w := by
  obtain ⟨t,hnd,hch,hlast⟩ := simple_chain_of_reachable (D.chosenAdj F) (D.matching_reachable a b hn M)
  refine ⟨t,hnd,hch,hlast,?_⟩
  intro L R u v w he
  rw [he] at hnd hch
  have hchain := chain_suffix _ L _ hch
  have h1 := List.isChain_cons_cons.mp hchain
  have h2 := List.isChain_cons_cons.mp h1.2
  have hnd' : (u::v::w::R).Nodup := (List.nodup_append.mp hnd).2.1
  have hne : u≠w := by
    intro h
    apply (List.nodup_cons.mp hnd').1
    simp [h]
  exact D.matching_triple M hne h1.1 h2.1
omit [Fintype V] [DecidableEq J] in
theorem matching_degree (a b : V) (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2)
    (M : D.GlobalMatching F) :
    D.degree F a=1 ∧ D.degree F b=1 ∧ ∀ v,D.degree F v≤2 := by
  have hh := (global_pattern_iff a b hn).1 ⟨M⟩
  have ha := hh.2 a
  rw [if_pos (Or.inl rfl),D.localX_card] at ha
  have hb := hh.2 b
  rw [if_pos (Or.inr rfl),D.localX_card] at hb
  refine ⟨ha,hb,?_⟩
  intro v
  have hv := hh.2 v
  by_cases h:v=a∨v=b
  · rw [if_pos h,D.localX_card] at hv
    omega
  · rw [if_neg h,D.localX_card] at hv
    rcases hv with h|⟨h,_⟩ <;> omega
omit [Fintype V] [Fintype J] [DecidableEq J] in
theorem degree_one_unique (v : V) (hd : D.degree F v=1) {i j : J}
    (hi : i∈F) (hj : j∈F) (hiv : D.loc i=v) (hjv : D.loc j=v) : i=j :=
  (Finset.card_le_one.mp (show (F.filter (fun k=>D.loc k=v)).card≤1 by rw [←degree,hd])) i
    (Finset.mem_filter.mpr ⟨hi,hiv⟩) j (Finset.mem_filter.mpr ⟨hj,hjv⟩)
omit [Fintype V] [Fintype J] in
theorem degree_two_exhaust (v : V) (hd : D.degree F v≤2) {i j k : J} (hne : i≠j)
    (hi : i∈F) (hj : j∈F) (hk : k∈F) (hiv : D.loc i=v) (hjv : D.loc j=v) (hkv : D.loc k=v) :
    k=i∨k=j := by
  have hs : ({i,j} : Finset J) ⊆ F.filter (fun z=>D.loc z=v) := by
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl|hz
    · exact Finset.mem_filter.mpr ⟨hi,hiv⟩
    · have he := Finset.mem_singleton.mp hz
      subst z
      exact Finset.mem_filter.mpr ⟨hj,hjv⟩
  have hEq := Finset.eq_of_subset_of_card_le hs (by rw [Finset.card_pair hne]; exact hd)
  have hm : k∈({i,j}:Finset J) := hEq ▸ Finset.mem_filter.mpr ⟨hk,hkv⟩
  simpa using hm
def Consecutive (p : List V) (v w : V) : Prop :=
  ∃ L R : List V, p=L++v::w::R ∨ p=L++w::v::R
omit [Fintype V] [Fintype J] in
theorem path_incidence_is_consecutive (a b : V) (hab : a≠b)
    (hs : D.Symmetric F) (ha : D.degree F a=1) (hb : D.degree F b=1)
    (hd : ∀ v,D.degree F v≤2) (p : List V) (hp : p.Nodup) (hc : p.IsChain (D.chosenAdj F))
    (hhead : p.head?=some a) (hlast : p.getLast?=some b) (i : J) (hi : i∈F)
    (hmem : D.loc i∈p) : Consecutive p (D.loc i) (D.loc (D.rev i)) := by
  obtain ⟨L,R,hpEq⟩ := List.mem_iff_append.mp hmem
  cases L with
  | nil =>
    cases R with
    | nil =>
      have h1 : D.loc i=a := by simpa [hpEq] using hhead
      have h2 : D.loc i=b := by simpa [hpEq] using hlast
      exact False.elim (hab (h1.symm.trans h2))
    | cons w R =>
      have hv : D.loc i=a := by simpa [hpEq] using hhead
      rw [hpEq] at hc
      obtain ⟨j,hj,hjv,hjw⟩ := (List.isChain_cons_cons.mp hc).1
      have he := D.degree_one_unique a ha hi hj hv (hjv.trans hv)
      have hw : D.loc (D.rev i)=w := he ▸ hjw
      exact ⟨[],R,Or.inl (by rw [hw]; exact hpEq)⟩
  | cons u L =>
    let q := u::L
    let w := q.getLast (List.cons_ne_nil _ _)
    let L' := q.dropLast
    have hq : q=L'++[w] := (List.dropLast_append_getLast _).symm
    have heq : p=L'++w::D.loc i::R := by
      calc
        p=q++D.loc i::R := hpEq
        _ = _ := by rw [hq,List.append_assoc]; rfl
    rw [heq] at hp hc
    have hh := chain_suffix _ L' _ hc
    rcases R with _|⟨z,R⟩
    · have hv : D.loc i=b := by
        rw [heq,List.getLast?_append] at hlast
        simpa using hlast
      obtain ⟨j,hj,hjw,hjv⟩ := (List.isChain_cons_cons.mp hh).1
      have hrj := hs j hj
      have he := D.degree_one_unique b hb hi hrj hv (hjv.trans hv)
      have hw : D.loc (D.rev i)=w := by rw [he,D.rev_inv,hjw]
      exact ⟨L',[],Or.inr (by rw [hw]; exact heq)⟩
    · have h1 := List.isChain_cons_cons.mp hh
      have h2 := List.isChain_cons_cons.mp h1.2
      obtain ⟨j,hj,hjw,hjv⟩ := h1.1
      obtain ⟨k,hk,hkv,hkz⟩ := h2.1
      have hnd' : (w::D.loc i::z::R).Nodup := (List.nodup_append.mp hp).2.1
      have hwz : w≠z := by
        intro h
        apply (List.nodup_cons.mp hnd').1
        simp [h]
      have hne : D.rev j≠k := by
        intro h
        apply hwz
        rw [←hkz,←h,D.rev_inv,hjw]
      rcases D.degree_two_exhaust (D.loc i) (hd _) hne (hs j hj) hk hi hjv hkv rfl with he|he
      · have hw : D.loc (D.rev i)=w := by rw [he,D.rev_inv,hjw]
        exact ⟨L',z::R,Or.inr (by rw [hw]; exact heq)⟩
      · have hz : D.loc (D.rev i)=z := he ▸ hkz
        exact ⟨L'++[w],R,Or.inl (by rw [hz,List.append_assoc]; exact heq)⟩
omit [Fintype V] [DecidableEq V] in
theorem consecutive_mem {p : List V} {v w : V} (h : Consecutive p v w) : v∈p ∧ w∈p := by
  rcases h with ⟨L,R,h|h⟩ <;> rw [h] <;> simp
omit [Fintype V] in
theorem path_closed (a b : V) (hab : a≠b)
    (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2) (M : D.GlobalMatching F)
    (p : List V) (hp : p.Nodup) (hc : p.IsChain (D.chosenAdj F))
    (hhead : p.head?=some a) (hlast : p.getLast?=some b) :
    ∀ i∈F,D.loc i∈p→D.loc (D.rev i)∈p := by
  obtain ⟨ha,hb,hd⟩ := D.matching_degree a b hn M
  intro i hi hmem
  exact (consecutive_mem (D.path_incidence_is_consecutive a b hab M.selected_symmetric ha hb hd p hp hc hhead hlast i hi hmem)).2
def pathF (D : Net V J) (F : Finset J) (p : List V) : Finset J :=
  F.filter (fun i=>D.loc i∈p)
omit [Fintype V] in
theorem pathF_symmetric (a b : V) (hab : a≠b)
    (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2) (M : D.GlobalMatching F)
    (p : List V) (hp : p.Nodup) (hc : p.IsChain (D.chosenAdj F))
    (hhead : p.head?=some a) (hlast : p.getLast?=some b) :
    D.Symmetric (D.pathF F p) := by
  intro i hi
  obtain ⟨hiF,hiP⟩ := Finset.mem_filter.mp hi
  exact Finset.mem_filter.mpr ⟨M.selected_symmetric _ hiF,D.path_closed a b hab hn M p hp hc hhead hlast i hiF hiP⟩
omit [Fintype V] in
theorem pathF_adj_iff (a b : V) (hab : a≠b)
    (hn : ∀ v,D.n v=if v=a∨v=b then 1 else 2) (M : D.GlobalMatching F)
    (p : List V) (hp : p.Nodup) (hc : p.IsChain (D.chosenAdj F))
    (hhead : p.head?=some a) (hlast : p.getLast?=some b) (v w : V) :
    D.chosenAdj (D.pathF F p) v w ↔ Consecutive p v w := by
  constructor
  · rintro ⟨i,hi,hv,hw⟩
    obtain ⟨hiF,hiP⟩ := Finset.mem_filter.mp hi
    obtain ⟨ha,hb,hd⟩ := D.matching_degree a b hn M
    have h := D.path_incidence_is_consecutive a b hab M.selected_symmetric ha hb hd p hp hc hhead hlast i hiF hiP
    rwa [hv,hw] at h
  · intro h
    have hm := consecutive_mem h
    have hh : D.chosenAdj F v w := by
      rcases h with ⟨L,R,he|he⟩
      · have hch := chain_suffix _ L (v::w::R) (he ▸ hc)
        exact (List.isChain_cons_cons.mp hch).1
      · have hch := chain_suffix _ L (w::v::R) (he ▸ hc)
        exact D.chosenAdj_symm M.selected_symmetric (List.isChain_cons_cons.mp hch).1
    obtain ⟨i,hi,hv,hw⟩ := hh
    exact ⟨i,Finset.mem_filter.mpr ⟨hi,hv ▸ hm.1⟩,hv,hw⟩
end Net
end Switching
#print axioms Switching.pair_even
#print axioms Switching.sum_even
#print axioms Switching.nodup_suffix_from
#print axioms Switching.simple_chain
#print axioms Switching.simple_chain_of_reachable
#print axioms Switching.chain_suffix
#print axioms Switching.Net.localX_card
#print axioms Switching.Net.chosenAdj_symm
#print axioms Switching.Net.chosenAdj_ne
#print axioms Switching.Net.terminal_reachable
#print axioms Switching.Net.matching_reachable
#print axioms Switching.Net.matching_triple
#print axioms Switching.Net.matching_simple_compatible_path
#print axioms Switching.Net.matching_degree
#print axioms Switching.Net.degree_one_unique
#print axioms Switching.Net.degree_two_exhaust
#print axioms Switching.Net.path_incidence_is_consecutive
#print axioms Switching.Net.consecutive_mem
#print axioms Switching.Net.path_closed
#print axioms Switching.Net.pathF_symmetric
#print axioms Switching.Net.pathF_adj_iff
