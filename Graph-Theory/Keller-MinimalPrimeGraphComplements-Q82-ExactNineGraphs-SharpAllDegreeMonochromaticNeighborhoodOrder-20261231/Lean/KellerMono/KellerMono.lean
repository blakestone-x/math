import Mathlib.Tactic
import Mathlib.Data.Finset.Powerset
open scoped BigOperators
namespace KellerMono
def Label (d : ℕ) := {S : Finset (Fin d) // S.Nonempty ∧ S≠Finset.univ}
instance (d : ℕ) : DecidableEq (Label d) := inferInstanceAs (DecidableEq {S : Finset (Fin d) // S.Nonempty ∧ S≠Finset.univ})
instance (d : ℕ) : Fintype (Label d) := inferInstanceAs (Fintype {S : Finset (Fin d) // S.Nonempty ∧ S≠Finset.univ})
inductive Vertex (d : ℕ)
  | hub
  | neigh (i : Fin d)
  | priv (b : Bool) (S : Label d)
  deriving DecidableEq
def vertexEquiv (d : ℕ) : Vertex d ≃ Unit ⊕ (Fin d ⊕ (Bool×Label d)) where
  toFun
    | .hub=>.inl ()
    | .neigh i=>.inr (.inl i)
    | .priv b S=>.inr (.inr (b,S))
  invFun
    | .inl _=>.hub
    | .inr (.inl i)=>.neigh i
    | .inr (.inr (b,S))=>.priv b S
  left_inv := by intro v; cases v <;> rfl
  right_inv := by rintro (_|(_|⟨_,_⟩)) <;> rfl
instance (d : ℕ) : Fintype (Vertex d) := Fintype.ofEquiv _ (vertexEquiv d).symm
def Adj {d : ℕ} : Vertex d→Vertex d→Prop
  | .hub,.neigh _=>True
  | .neigh _,.hub=>True
  | .neigh i,.priv _ S=>i∈S.val
  | .priv _ S,.neigh i=>i∈S.val
  | .priv b S,.priv c T=>b≠c ∧ Disjoint S.val T.val
  | _,_=>False
instance (d:ℕ) : DecidableRel (@Adj d) := fun x y=>by cases x <;> cases y <;> simp [Adj] <;> infer_instance
def Proper {V : Type*} (A : V→V→Prop) (f : V→Fin 3) : Prop := ∀ u v,A u v→f u≠f v
def TriangleFree {V : Type*} (A : V→V→Prop) : Prop := ∀ u v w,A u v→A v w→¬A w u
def TwinFree {V : Type*} (A : V→V→Prop) : Prop := ∀ u v,(∀ w,A u w↔A v w)→u=v
def Maximal {V : Type*} (A : V→V→Prop) : Prop :=
  ∀ u v,u≠v→¬A u v→ (∃ w,A u w∧A v w) ∨ ∀ f,Proper A f→f u=f v
theorem adj_symm {d : ℕ} (u v : Vertex d) : Adj u v↔Adj v u := by
  cases u <;> cases v <;> simp [Adj,ne_comm,disjoint_comm]
theorem adj_irrefl {d : ℕ} (u : Vertex d) : ¬Adj u u := by cases u <;> simp [Adj]
theorem adj_triangle_free (d : ℕ) : TriangleFree (@Adj d) := by
  intro u v w
  cases u <;> cases v <;> cases w <;> simp [Adj]
  · intro ha hn hd hb
    exact Finset.disjoint_left.1 hd ha hb
  · intro ha hb hn hd
    exact Finset.disjoint_left.1 hd hb ha
  · intro hn hd hb ha
    exact Finset.disjoint_left.1 hd ha hb
  · rename_i b S c T e U
    cases b <;> cases c <;> cases e <;> simp
def standardColor {d : ℕ} : Vertex d→Fin 3
  | .hub=>0
  | .neigh _=>2
  | .priv b _=>if b then 1 else 0
theorem standard_proper (d : ℕ) : Proper (@Adj d) standardColor := by
  intro u v
  cases u <;> cases v <;> simp [Adj,standardColor]
  · rename_i i b S
    cases b <;> simp
  · rename_i b S i
    cases b <;> simp
  · rename_i b S c T
    cases b <;> cases c <;> simp
def singletonLabel {d : ℕ} (hd : 2≤d) (i : Fin d) : Label d :=
  ⟨{i},Finset.singleton_nonempty i,fun h=>by have hh := congrArg Finset.card h; simp at hh; omega⟩
def pairLabel {d : ℕ} (hd : 3≤d) (i j : Fin d) (hij : i≠j) : Label d :=
  ⟨{i,j},⟨i,by simp⟩,fun h=>by have hh := congrArg Finset.card h; rw [Finset.card_pair hij,Finset.card_univ,Fintype.card_fin] at hh; omega⟩
theorem third_vertex {d : ℕ} (hd : 3≤d) (i j : Fin d) : ∃ k : Fin d,k≠i∧k≠j := by
  have hlt : ({i,j}:Finset (Fin d)).card < (Finset.univ:Finset (Fin d)).card := by
    rw [Finset.card_univ,Fintype.card_fin]
    have h := Finset.card_insert_le (s:={j}) i
    simp at h
    omega
  obtain ⟨k,hku,hk⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  exact ⟨k,by simpa using hk⟩
theorem fin3_third {a b c d : Fin 3} (hab : a≠b) (hc : c≠a) (hc' : c≠b) (hd : d≠a) (hd' : d≠b) : c=d := by
  omega
theorem repeated_neighbor {d : ℕ} (hd : 3≤d) (f : Vertex d→Fin 3)
    (hf : Proper Adj f) (hn : ¬∀ i j,f (.neigh i)=f (.neigh j)) :
    ∃ a b c : Fin d,a≠b ∧ a≠c ∧ b≠c ∧
      f (.neigh a)=f (.neigh b) ∧ f (.neigh a)≠f (.neigh c) := by
  classical
  push Not at hn
  obtain ⟨i,j,hij⟩ := hn
  obtain ⟨k,hki,hkj⟩ := third_vertex hd i j
  have hne : ∀ v : Fin d,f (.neigh v)≠f .hub := fun v=>hf _ _ (by simp [Adj])
  have hh : f (.neigh k)=f (.neigh i) ∨ f (.neigh k)=f (.neigh j) := by
    by_contra! h
    have hi := hne i
    have hj := hne j
    have hk := hne k
    omega
  rcases hh with he|he
  · exact ⟨i,k,j,hki.symm,fun h=>hij (congrArg (fun x=>f (.neigh x)) h),hkj,he.symm,hij⟩
  · exact ⟨j,k,i,hkj.symm,(fun h=>hij (congrArg (fun x=>f (.neigh x)) h.symm)),hki,he.symm,hij.symm⟩
theorem forced_mono {d : ℕ} (hd : 3≤d) (f : Vertex d→Fin 3)
    (hf : Proper Adj f) : ∀ i j,f (.neigh i)=f (.neigh j) := by
  by_contra hn
  obtain ⟨a,b,c,hab,hac,hbc,he,hne⟩ := repeated_neighbor hd f hf hn
  let P := pairLabel hd a c hac
  let Q := pairLabel hd b c hbc
  let A := singletonLabel (by omega : 2≤d) a
  let B := singletonLabel (by omega : 2≤d) b
  have hxa : f .hub≠f (.neigh a) := hf _ _ (by simp [Adj])
  have hxc : f .hub≠f (.neigh c) := hf _ _ (by simp [Adj])
  have hPa : f (.priv false P)≠f (.neigh a) := hf _ _ (by simp [Adj,P,pairLabel])
  have hPc : f (.priv false P)≠f (.neigh c) := hf _ _ (by simp [Adj,P,pairLabel])
  have hQb : f (.priv true Q)≠f (.neigh b) := hf _ _ (by simp [Adj,Q,pairLabel])
  have hQc : f (.priv true Q)≠f (.neigh c) := hf _ _ (by simp [Adj,Q,pairLabel])
  have hP : f (.priv false P)=f .hub := fin3_third hne hPa hPc hxa hxc
  have hQ : f (.priv true Q)=f .hub := fin3_third hne (by rwa [←he] at hQb) hQc hxa hxc
  have hPB : Adj (.priv false P) (.priv true B) := by
    simp [Adj,P,B,pairLabel,singletonLabel,Finset.disjoint_singleton_right,hab.symm,hbc]
  have hQA : Adj (.priv true Q) (.priv false A) := by
    simp [Adj,Q,A,pairLabel,singletonLabel,Finset.disjoint_singleton_right,hab,hac]
  have hA1 : f (.priv false A)≠f .hub := by rw [←hQ]; exact hf _ _ ((adj_symm _ _).1 hQA)
  have hB1 : f (.priv true B)≠f .hub := by rw [←hP]; exact hf _ _ ((adj_symm _ _).1 hPB)
  have hA2 : f (.priv false A)≠f (.neigh a) := hf _ _ (by simp [Adj,A,singletonLabel])
  have hB2 : f (.priv true B)≠f (.neigh a) := by rw [he]; exact hf _ _ (by simp [Adj,B,singletonLabel])
  have hAB : Adj (.priv false A) (.priv true B) := by
    simp [Adj,A,B,singletonLabel,hab]
  exact hf _ _ hAB (fin3_third hxa hA1 hA2 hB1 hB2)
theorem singleton_same_part {d : ℕ} (hd : 3≤d) (f : Vertex d→Fin 3)
    (hf : Proper Adj f) (b : Bool) (i j : Fin d) :
    f (.priv b (singletonLabel (by omega : 2≤d) i))=f (.priv b (singletonLabel (by omega : 2≤d) j)) := by
  obtain ⟨k,hki,hkj⟩ := third_vertex hd i j
  let A := singletonLabel (by omega : 2≤d) i
  let B := singletonLabel (by omega : 2≤d) j
  let K := singletonLabel (by omega : 2≤d) k
  have h1 : Adj (.priv b A) (.priv (!b) K) := by cases b <;> simp [Adj,A,K,singletonLabel,hki.symm]
  have h2 : Adj (.priv b B) (.priv (!b) K) := by cases b <;> simp [Adj,B,K,singletonLabel,hkj.symm]
  have h3 : f (.priv (!b) K)≠f (.neigh i) := by rw [forced_mono hd f hf i k]; exact hf _ _ (by simp [Adj,K,singletonLabel])
  have h4 : f (.priv b A)≠f (.neigh i) := hf _ _ (by simp [Adj,A,singletonLabel])
  have h5 : f (.priv b B)≠f (.neigh i) := by rw [forced_mono hd f hf i j]; exact hf _ _ (by simp [Adj,B,singletonLabel])
  exact fin3_third h3 (hf _ _ h1) h4 (hf _ _ h2) h5
theorem label_neighbor {d : ℕ} (S : Label d) : ∃ i : Fin d,i∈S.val := S.property.1
theorem label_missing {d : ℕ} (S : Label d) : ∃ i : Fin d,i∉S.val := by
  by_contra! h
  exact S.property.2 (Finset.eq_univ_of_forall h)
theorem private_same_part {d : ℕ} (hd : 3≤d) (f : Vertex d→Fin 3)
    (hf : Proper Adj f) (b : Bool) (S T : Label d) :
    f (.priv b S)=f (.priv b T) := by
  obtain ⟨i,hi⟩ := label_missing S
  obtain ⟨j,hj⟩ := label_missing T
  obtain ⟨s,hs⟩ := label_neighbor S
  obtain ⟨t,ht⟩ := label_neighbor T
  let I := singletonLabel (by omega : 2≤d) i
  let J := singletonLabel (by omega : 2≤d) j
  have he := singleton_same_part hd f hf (!b) i j
  have hSi : Adj (.priv b S) (.priv (!b) I) := by cases b <;> simp [Adj,I,singletonLabel,Finset.disjoint_singleton_right,hi]
  have hTj : Adj (.priv b T) (.priv (!b) J) := by cases b <;> simp [Adj,J,singletonLabel,Finset.disjoint_singleton_right,hj]
  have hI : f (.priv (!b) I)≠f (.neigh s) := by rw [forced_mono hd f hf s i]; exact hf _ _ (by simp [Adj,I,singletonLabel])
  have hSs : f (.priv b S)≠f (.neigh s) := hf _ _ hs
  have hTs : f (.priv b T)≠f (.neigh s) := by rw [forced_mono hd f hf s t]; exact hf _ _ ht
  have hTi : f (.priv b T)≠f (.priv (!b) I) := by rw [he]; exact hf _ _ hTj
  exact fin3_third hI (hf _ _ hSi) hSs hTi hTs
theorem full_maximal {d : ℕ} (hd : 3≤d) : Maximal (@Adj d) := by
  intro u v hne hn
  cases u <;> cases v
  · exact False.elim (hne rfl)
  · exact False.elim (hn trivial)
  · rename_i b S
    obtain ⟨i,hi⟩ := label_neighbor S
    exact Or.inl ⟨.neigh i,trivial,hi⟩
  · exact False.elim (hn trivial)
  · exact Or.inl ⟨.hub,trivial,trivial⟩
  · rename_i i b S
    have hi : i∉S.val := hn
    let I := singletonLabel (by omega : 2≤d) i
    exact Or.inl ⟨.priv (!b) I,by simp [Adj,I,singletonLabel],by cases b <;> simp [Adj,I,singletonLabel,Finset.disjoint_singleton_right,hi]⟩
  · rename_i b S
    obtain ⟨i,hi⟩ := label_neighbor S
    exact Or.inl ⟨.neigh i,hi,trivial⟩
  · rename_i b S i
    have hi : i∉S.val := hn
    let I := singletonLabel (by omega : 2≤d) i
    exact Or.inl ⟨.priv (!b) I,by cases b <;> simp [Adj,I,singletonLabel,Finset.disjoint_singleton_right,hi],by simp [Adj,I,singletonLabel]⟩
  · rename_i b S c T
    by_cases he:b=c
    · subst c
      exact Or.inr (fun f hf=>private_same_part hd f hf b S T)
    · have hh : ¬Disjoint S.val T.val := fun h=>hn ⟨he,h⟩
      obtain ⟨i,hi,hj⟩ : ∃ i,i∈S.val∧i∈T.val := by
        by_contra! h
        exact hh (Finset.disjoint_left.2 h)
      exact Or.inl ⟨.neigh i,hi,hj⟩
theorem full_twinfree {d : ℕ} (hd : 3≤d) : TwinFree (@Adj d) := by
  intro u v h
  cases u <;> cases v
  · rfl
  · exact False.elim (by have hh := h .hub; simp [Adj] at hh)
  · rename_i b S
    obtain ⟨i,hi⟩ := label_missing S
    exact False.elim (hi ((h (.neigh i)).1 trivial))
  · exact False.elim (by have hh := h .hub; simp [Adj] at hh)
  · rename_i i j
    have hh := h (.priv false (singletonLabel (by omega : 2≤d) i))
    simp [Adj,singletonLabel] at hh
    rw [hh]
  · exact False.elim (by have hh := h .hub; simp [Adj] at hh)
  · rename_i b S
    obtain ⟨i,hi⟩ := label_missing S
    exact False.elim (hi ((h (.neigh i)).2 trivial))
  · exact False.elim (by have hh := h .hub; simp [Adj] at hh)
  · rename_i b S c T
    have hST : S=T := by
      apply Subtype.ext
      ext i
      exact h (.neigh i)
    subst T
    have hbc : b=c := by
      by_contra hn
      obtain ⟨i,hi⟩ := label_missing S
      let I := singletonLabel (by omega : 2≤d) i
      have hh := h (.priv b I)
      have hd' : Disjoint S.val I.val := by simp [I,singletonLabel,Finset.disjoint_singleton_right,hi]
      exact (hh.2 ⟨fun he=>hn he.symm,hd'⟩).1 rfl
    subst c
    rfl
def degree {d : ℕ} (v : Vertex d) : ℕ := (Finset.univ.filter (fun w=>Adj v w)).card
theorem hub_degree (d : ℕ) : degree (.hub : Vertex d)=d := by
  have he : (Finset.univ.filter (fun w : Vertex d=>Adj .hub w))=Finset.univ.image (Vertex.neigh : Fin d→Vertex d) := by
    ext w
    cases w <;> simp [Adj]
  rw [degree,he,Finset.card_image_of_injective _ (fun i j h=>Vertex.neigh.inj h),Finset.card_univ,Fintype.card_fin]
theorem lower_degree {d : ℕ} (hd : 3≤d) (v : Vertex d) : d≤degree v := by
  classical
  cases v with
  | hub => rw [hub_degree]
  | neigh i =>
    let g : Fin d→Vertex d := fun j=>if h:j=i then .hub else .priv false (pairLabel hd i j (fun he=>h he.symm))
    have hg : Function.Injective g := by
      intro j k he
      by_cases hj:j=i <;> by_cases hk:k=i
      · exact hj.trans hk.symm
      · simp [g,hj,hk] at he
      · simp [g,hj,hk] at he
      · simp [g,hj,hk] at he
        have h := congrArg Subtype.val he
        change ({i,j}:Finset (Fin d))={i,k} at h
        have hmem : j∈({i,k}:Finset (Fin d)) := by rw [←h]; simp
        exact (Finset.mem_insert.1 hmem).resolve_left hj |> Finset.mem_singleton.1
    have hsub : Finset.univ.image g⊆Finset.univ.filter (fun w=>Adj (.neigh i) w) := by
      intro w hw
      obtain ⟨j,_,rfl⟩ := Finset.mem_image.1 hw
      by_cases hj:j=i <;> simp [g,hj,Adj,pairLabel]
    have hh := Finset.card_le_card hsub
    rwa [Finset.card_image_of_injective _ hg,Finset.card_univ,Fintype.card_fin] at hh
  | priv b S =>
    let g : Fin d→Vertex d := fun i=>if i∈S.val then .neigh i else .priv (!b) (singletonLabel (by omega) i)
    have hg : Function.Injective g := by
      intro i j he
      by_cases hi:i∈S.val <;> by_cases hj:j∈S.val
      · simpa [g,hi,hj] using he
      · simp [g,hi,hj] at he
      · simp [g,hi,hj] at he
      · simp [g,hi,hj] at he
        have hh := congrArg Subtype.val he
        simpa [singletonLabel] using hh
    have hsub : Finset.univ.image g⊆Finset.univ.filter (fun w=>Adj (.priv b S) w) := by
      intro w hw
      obtain ⟨i,_,rfl⟩ := Finset.mem_image.1 hw
      by_cases hi:i∈S.val
      · simp [g,hi,Adj]
      · cases b <;> simp [g,hi,Adj,singletonLabel,Finset.disjoint_singleton_right]
    have hh := Finset.card_le_card hsub
    rwa [Finset.card_image_of_injective _ hg,Finset.card_univ,Fintype.card_fin] at hh
theorem label_card {d : ℕ} (hd : 1≤d) : Fintype.card (Label d)=2^d-2 := by
  classical
  have he : (Finset.univ.filter (fun S : Finset (Fin d)=>S.Nonempty∧S≠Finset.univ)) =
      ((Finset.univ : Finset (Fin d)).powerset.erase ∅).erase Finset.univ := by
    ext S
    simp [Finset.nonempty_iff_ne_empty,and_comm]
  have hn : (Finset.univ : Finset (Fin d))≠∅ := Finset.nonempty_iff_ne_empty.1 ⟨⟨0,by omega⟩,Finset.mem_univ _⟩
  have hm : (Finset.univ : Finset (Fin d))∈((Finset.univ : Finset (Fin d)).powerset.erase ∅) := by simp [hn]
  have h0 : (∅ : Finset (Fin d))∈(Finset.univ : Finset (Fin d)).powerset := by simp
  rw [show Fintype.card (Label d)=(Finset.univ.filter (fun S : Finset (Fin d)=>S.Nonempty∧S≠Finset.univ)).card from Fintype.card_subtype _,
    he,Finset.card_erase_of_mem hm,Finset.card_erase_of_mem h0,Finset.card_powerset,Finset.card_univ,Fintype.card_fin]
  omega
theorem full_card {d : ℕ} (hd : 3≤d) : Fintype.card (Vertex d)=2^(d+1)+d-3 := by
  rw [Fintype.card_congr (vertexEquiv d),Fintype.card_sum,Fintype.card_sum,Fintype.card_prod,Fintype.card_unit,Fintype.card_bool,Fintype.card_fin,label_card (by omega),pow_succ]
  have h : 4≤2^d := by
    have hh := Nat.pow_le_pow_right (show 0<2 by decide) (show 2≤d by omega)
    exact hh
  omega
theorem full_not_bipartite {d : ℕ} (hd : 3≤d) :
    ¬ ∃ f : Vertex d→Fin 2,∀ u v,Adj u v→f u≠f v := by
  rintro ⟨f,hf⟩
  let a : Fin d := ⟨0,by omega⟩
  let b : Fin d := ⟨1,by omega⟩
  have hab : a≠b := by intro h; have := congrArg Fin.val h; simp [a,b] at this
  let A := singletonLabel (by omega : 2≤d) a
  let B := singletonLabel (by omega : 2≤d) b
  have h1 := hf .hub (.neigh a) trivial
  have h2 := hf (.neigh a) (.priv false A) (by simp [Adj,A,singletonLabel])
  have h3 := hf (.priv false A) (.priv true B) (by simp [Adj,A,B,singletonLabel,hab])
  have h4 := hf (.priv true B) (.neigh b) (by simp [Adj,B,singletonLabel])
  have h5 := hf (.neigh b) .hub trivial
  omega
theorem complement_star_paths {d : ℕ} (hd : 3≤d) (v : Vertex d) :
    v=.hub ∨ (v≠.hub∧¬Adj .hub v) ∨
      ∃ w,w≠.hub∧w≠v∧¬Adj .hub w∧¬Adj w v := by
  cases v with
  | hub => exact Or.inl rfl
  | priv b S => exact Or.inr (Or.inl (by simp [Adj]))
  | neigh i =>
    obtain ⟨j,hji,_⟩ := third_vertex hd i i
    let J := singletonLabel (by omega : 2≤d) j
    exact Or.inr (Or.inr ⟨.priv false J,by simp,by simp,by simp [Adj],by simp [Adj,J,singletonLabel,hji.symm]⟩)
theorem full_example (d : ℕ) (hd : 3≤d) :
    TriangleFree (@Adj d) ∧ TwinFree (@Adj d) ∧ Maximal (@Adj d) ∧
      (∃ f:Vertex d→Fin 3,Proper Adj f ∧ ∀ i j,f (.neigh i)=f (.neigh j)) ∧
      (∀ v:Vertex d,d≤degree v) ∧ degree (.hub:Vertex d)=d ∧
      Fintype.card (Vertex d)=2^(d+1)+d-3 := by
  exact ⟨adj_triangle_free d,full_twinfree hd,full_maximal hd,⟨standardColor,standard_proper d,by simp [standardColor]⟩,
    lower_degree hd,hub_degree d,full_card hd⟩
section Arbitrary
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (A : V→V→Prop) [DecidableRel A]
def Neighborhood (x : V) : Finset V := Finset.univ.filter (A x)
omit [DecidableEq V] in
theorem neighbor_mem (x v : V) : v∈Neighborhood A x↔A x v := by simp [Neighborhood]
def Symmetric : Prop := ∀ u v,A u v↔A v u
def Irreflexive : Prop := ∀ u,¬A u u
theorem no_far (x : V) (f : V→Fin 3) (hS : Symmetric A) (hI : Irreflexive A) (hM : Maximal A) (hf : Proper A f)
    (hmono : ∀ v w,A x v→A x w→f v=f w) (hN : ∃ v,A x v) :
    ∀ z,z≠x→¬A x z→∃ w,A x w∧A z w := by
  classical
  intro z hzx hxz
  by_contra hn
  have hsame : ∀ g,Proper A g→g x=g z := ((hM x z hzx.symm hxz).resolve_left hn)
  have hfxz := hsame f hf
  obtain ⟨v0,hv0⟩ := hN
  have hx0 := hf x v0 hv0
  have hny : ∀ y,A z y→f y≠f v0 := by
    intro y hzy
    have hyx : y≠x := by intro h; subst y; exact hxz ((hS _ _).1 hzy)
    have hxy : ¬A x y := fun h=>hn ⟨y,h,hzy⟩
    have hynear : ∃ w,A x w∧A y w := by
      rcases hM x y hyx.symm hxy with h|h
      · exact h
      · exact False.elim (hf z y hzy (hfxz.symm.trans (h f hf)))
    obtain ⟨w,hw,hyw⟩ := hynear
    rw [←hmono w v0 hw hv0]
    exact hf y w hyw
  let g : V→Fin 3 := fun y=>if y=z then f v0 else f y
  have hg : Proper A g := by
    intro y w hyw
    by_cases hy:y=z <;> by_cases hw:w=z
    · subst y; subst w; exact False.elim (hI z hyw)
    · subst y
      simpa [g,hw] using (hny w hyw).symm
    · subst w
      simpa [g,hy] using hny y ((hS _ _).1 hyw)
    · simpa [g,hy,hw] using hf y w hyw
  have hh := hsame g hg
  apply hx0
  simpa [g,hzx.symm] using hh
def Outside (x v : V) : Prop := v≠x∧¬A x v
noncomputable def indexEquiv (x : V) {d : ℕ} (h : (Neighborhood A x).card=d) :
    Neighborhood A x ≃ Fin d := (Neighborhood A x).equivFin.trans (finCongr h)
noncomputable def nMap (x : V) {d : ℕ} (h : (Neighborhood A x).card=d) : Fin d→V :=
  fun i=>((indexEquiv A x h).symm i).val
omit [DecidableEq V] in
theorem nMap_adj (x : V) {d : ℕ} (h : (Neighborhood A x).card=d) (i : Fin d) :
    A x (nMap A x h i) := (neighbor_mem A x _).1 ((indexEquiv A x h).symm i).property
omit [DecidableEq V] in
theorem nMap_inj (x : V) {d : ℕ} (h : (Neighborhood A x).card=d) :
    Function.Injective (nMap A x h) := fun _ _ he=>(indexEquiv A x h).symm.injective (Subtype.ext he)
omit [DecidableEq V] in
theorem nMap_surj (x v : V) {d : ℕ} (h : (Neighborhood A x).card=d) (hv : A x v) :
    ∃ i,nMap A x h i=v := by
  let i := indexEquiv A x h ⟨v,(neighbor_mem A x v).2 hv⟩
  exact ⟨i,by simp [nMap,i]⟩
noncomputable def labelSet (x v : V) {d : ℕ} (h : (Neighborhood A x).card=d) : Finset (Fin d) :=
    Finset.univ.filter (fun i=>A v (nMap A x h i))
omit [DecidableEq V] in
theorem labelSet_mem (x v : V) {d : ℕ} (h : (Neighborhood A x).card=d) (i : Fin d) :
    i∈labelSet A x v h↔A v (nMap A x h i) := by simp [labelSet]
omit [DecidableEq V] in
theorem label_nonempty (x v : V) {d : ℕ} (h : (Neighborhood A x).card=d)
    (hnofar : ∀ z,Outside A x z→∃ w,A x w∧A z w) (hv : Outside A x v) :
    (labelSet A x v h).Nonempty := by
  obtain ⟨w,hw1,hw2⟩ := hnofar v hv
  obtain ⟨i,rfl⟩ := nMap_surj A x w h hw1
  exact ⟨i,(labelSet_mem A x v h i).2 hw2⟩
theorem label_proper (x v : V) {d : ℕ} (h : (Neighborhood A x).card=d)
    (hS : Symmetric A) (hT : TriangleFree A) (hTwin : TwinFree A)
    (hnofar : ∀ z,Outside A x z→∃ w,A x w∧A z w) (hv : Outside A x v) :
    labelSet A x v h≠Finset.univ := by
  intro hfull
  apply hv.1
  apply hTwin v x
  intro w
  constructor
  · intro hvw
    by_contra hxw
    by_cases hw:w=x
    · subst w
      exact hv.2 ((hS _ _).1 hvw)
    · obtain ⟨i,hi⟩ := label_nonempty A x w h hnofar ⟨hw,hxw⟩
      have hvn : A v (nMap A x h i) := (labelSet_mem A x v h i).1 (hfull.symm ▸ Finset.mem_univ _)
      have hwn := (labelSet_mem A x w h i).1 hi
      exact hT v w (nMap A x h i) hvw hwn ((hS _ _).1 hvn)
  · intro hxw
    obtain ⟨i,rfl⟩ := nMap_surj A x w h hxw
    exact (labelSet_mem A x v h i).1 (hfull.symm ▸ Finset.mem_univ _)
omit [DecidableEq V] in
theorem outside_color {d : ℕ} (x v : V) (h : (Neighborhood A x).card=d) (i0 : Fin d)
    (f : V→Fin 3) (hf : Proper A f) (hmono : ∀ u w,A x u→A x w→f u=f w)
    (hnofar : ∀ z,Outside A x z→∃ w,A x w∧A z w) (hv : Outside A x v) :
    f v≠f (nMap A x h i0) := by
  obtain ⟨w,hw1,hw2⟩ := hnofar v hv
  have hh := hmono w (nMap A x h i0) hw1 (nMap_adj A x h i0)
  rw [←hh]
  exact hf v w hw2
def side (f : V→Fin 3) (x v : V) : Bool := decide (f v≠f x)
omit [DecidableEq V] in
theorem side_eq_iff {d : ℕ} (x u v : V) (h : (Neighborhood A x).card=d) (i0 : Fin d)
    (f : V→Fin 3) (hf : Proper A f) (hmono : ∀ y w,A x y→A x w→f y=f w)
    (hnofar : ∀ z,Outside A x z→∃ w,A x w∧A z w)
    (hu : Outside A x u) (hv : Outside A x v) :
    side f x u=side f x v ↔ f u=f v := by
  constructor
  · intro hs
    have hcu := outside_color A x u h i0 f hf hmono hnofar hu
    have hcv := outside_color A x v h i0 f hf hmono hnofar hv
    have hx := hf x (nMap A x h i0) (nMap_adj A x h i0)
    by_cases he : f u=f x
    · have hvx : f v=f x := by
        by_contra! hvx
        simp [side,he,hvx] at hs
      exact he.trans hvx.symm
    · have hvx : f v≠f x := by
        by_contra! hvx
        simp [side,he,hvx] at hs
      exact fin3_third hx he hcu hvx hcv
  · intro he
    simp [side,he]
omit [DecidableEq V] in
theorem private_edge_iff {d : ℕ} (x u v : V) (h : (Neighborhood A x).card=d) (i0 : Fin d)
    (f : V→Fin 3) (hf : Proper A f) (hmono : ∀ y w,A x y→A x w→f y=f w)
    (hS : Symmetric A) (hT : TriangleFree A) (hM : Maximal A)
    (hnofar : ∀ z,Outside A x z→∃ w,A x w∧A z w)
    (hu : Outside A x u) (hv : Outside A x v) :
    A u v ↔ side f x u≠side f x v ∧ Disjoint (labelSet A x u h) (labelSet A x v h) := by
  constructor
  · intro huv
    have hn := hf u v huv
    refine ⟨fun he=>hn ((side_eq_iff A x u v h i0 f hf hmono hnofar hu hv).1 he),?_⟩
    apply Finset.disjoint_left.2
    intro i hi hj
    exact hT u v (nMap A x h i) huv ((labelSet_mem A x v h i).1 hj) ((hS _ _).1 ((labelSet_mem A x u h i).1 hi))
  · rintro ⟨hside,hdis⟩
    by_contra hn
    have hcolor : f u≠f v := fun he=>hside ((side_eq_iff A x u v h i0 f hf hmono hnofar hu hv).2 he)
    have hne : u≠v := fun h=>hside (congrArg (side f x) h)
    obtain ⟨w,huw,hvw⟩ := (hM u v hne hn).resolve_right (fun he=>hcolor (he f hf))
    have hcu := outside_color A x u h i0 f hf hmono hnofar hu
    have hcv := outside_color A x v h i0 f hf hmono hnofar hv
    have hwcol : f w=f (nMap A x h i0) := fin3_third hcolor (hf _ _ ((hS _ _).1 huw))
      (hf _ _ ((hS _ _).1 hvw)) hcu.symm hcv.symm
    have hwx : w≠x := by
      intro he
      subst w
      exact hf _ _ (nMap_adj A x h i0) hwcol
    have hwxN : A x w := by
      by_contra hnot
      exact outside_color A x w h i0 f hf hmono hnofar ⟨hwx,hnot⟩ hwcol
    obtain ⟨i,rfl⟩ := nMap_surj A x w h hwxN
    exact Finset.disjoint_left.1 hdis ((labelSet_mem A x u h i).2 huw) ((labelSet_mem A x v h i).2 hvw)
theorem full_type_embedding {d : ℕ} (x : V) (h : (Neighborhood A x).card=d) (hd : 3≤d)
    (f : V→Fin 3) (hf : Proper A f) (hmono : ∀ y w,A x y→A x w→f y=f w)
    (hS : Symmetric A) (hI : Irreflexive A) (hT : TriangleFree A) (hM : Maximal A) (hTwin : TwinFree A) :
    ∃ φ : V→Vertex d,Function.Injective φ ∧ φ x=.hub ∧ ∀ u v,A u v↔Adj (φ u) (φ v) := by
  classical
  let i0 : Fin d := ⟨0,by omega⟩
  have hnofar : ∀ z,Outside A x z→∃ w,A x w∧A z w := fun z hz=>
    no_far A x f hS hI hM hf hmono ⟨nMap A x h i0,nMap_adj A x h i0⟩ z hz.1 hz.2
  let L (v : V) (hv : Outside A x v) : Label d :=
    ⟨labelSet A x v h,label_nonempty A x v h hnofar hv,label_proper A x v h hS hT hTwin hnofar hv⟩
  let φ : V→Vertex d := fun v=>if hx:v=x then .hub else if hn:A x v then
    .neigh (indexEquiv A x h ⟨v,(neighbor_mem A x v).2 hn⟩) else .priv (side f x v) (L v ⟨hx,hn⟩)
  have hφx : φ x=.hub := by simp [φ]
  have hφn : ∀ v (hv:A x v),φ v=.neigh (indexEquiv A x h ⟨v,(neighbor_mem A x v).2 hv⟩) := by
    intro v hv
    have hn : v≠x := fun he=>hI x (he ▸ hv)
    simp [φ,hn,hv]
  have hφp : ∀ v (hv:Outside A x v),φ v=.priv (side f x v) (L v hv) := by
    intro v hv
    simp [φ,hv.1,hv.2]
  have hφ : ∀ u v,A u v↔Adj (φ u) (φ v) := by
    intro u v
    by_cases hu:u=x
    · subst u
      rw [hφx]
      by_cases hv:v=x
      · subst v; rw [hφx]; simp [Adj,hI x]
      · by_cases hvN:A x v
        · simp [hφn v hvN,Adj,hvN]
        · simp [hφp v ⟨hv,hvN⟩,Adj,hvN]
    · by_cases hv:v=x
      · subst v; rw [hS u x,hφx]
        by_cases huN:A x u
        · simp [hφn u huN,Adj,huN]
        · simp [hφp u ⟨hu,huN⟩,Adj,huN]
      · by_cases huN:A x u <;> by_cases hvN:A x v
        · rw [hφn u huN,hφn v hvN]
          simp only [Adj,iff_false]
          intro huv
          exact hT x u v huN huv ((hS _ _).1 hvN)
        · rw [hφn u huN,hφp v ⟨hv,hvN⟩]
          change A u v↔_∈labelSet A x v h
          rw [labelSet_mem A x v h,(hS u v)]
          have he : nMap A x h (indexEquiv A x h ⟨u,(neighbor_mem A x u).2 huN⟩)=u := by simp [nMap]
          rw [he]
        · rw [hφp u ⟨hu,huN⟩,hφn v hvN]
          change A u v↔_∈labelSet A x u h
          rw [labelSet_mem A x u h]
          have he : nMap A x h (indexEquiv A x h ⟨v,(neighbor_mem A x v).2 hvN⟩)=v := by simp [nMap]
          rw [he]
        · rw [hφp u ⟨hu,huN⟩,hφp v ⟨hv,hvN⟩]
          exact private_edge_iff A x u v h i0 f hf hmono hS hT hM hnofar ⟨hu,huN⟩ ⟨hv,hvN⟩
  have hi : Function.Injective φ := by
    intro u v he
    apply hTwin u v
    intro w
    rw [hφ u w,hφ v w,he]
  exact ⟨φ,hi,hφx,hφ⟩
theorem all_degree_upper {d : ℕ} (x : V) (h : (Neighborhood A x).card=d) (hd : 3≤d)
    (f : V→Fin 3) (hf : Proper A f) (hmono : ∀ y w,A x y→A x w→f y=f w)
    (hS : Symmetric A) (hI : Irreflexive A) (hT : TriangleFree A) (hM : Maximal A) (hTwin : TwinFree A) :
    Fintype.card V≤2^(d+1)+d-3 := by
  obtain ⟨φ,hi,_,_⟩ := full_type_embedding A x h hd f hf hmono hS hI hT hM hTwin
  exact (Fintype.card_le_of_injective φ hi).trans_eq (full_card hd)
theorem maximum_unique {d : ℕ} (x : V) (h : (Neighborhood A x).card=d) (hd : 3≤d)
    (f : V→Fin 3) (hf : Proper A f) (hmono : ∀ y w,A x y→A x w→f y=f w)
    (hS : Symmetric A) (hI : Irreflexive A) (hT : TriangleFree A) (hM : Maximal A) (hTwin : TwinFree A)
    (hc : Fintype.card V=2^(d+1)+d-3) :
    ∃ e : V≃Vertex d,e x=.hub ∧ ∀ u v,A u v↔Adj (e u) (e v) := by
  obtain ⟨φ,hi,hφx,hφ⟩ := full_type_embedding A x h hd f hf hmono hS hI hT hM hTwin
  have he : Fintype.card V=Fintype.card (Vertex d) := hc.trans (full_card hd).symm
  have hs : Function.Surjective φ := (Fintype.bijective_iff_injective_and_card φ).2 ⟨hi,he⟩ |>.2
  exact ⟨Equiv.ofBijective φ ⟨hi,hs⟩,hφx,hφ⟩
omit [DecidableEq V] in
theorem embedding_neigh_complete {d : ℕ} (x : V) (h : (Neighborhood A x).card=d)
    (φ : V→Vertex d) (hφ : Function.Injective φ) (hx : φ x=.hub)
    (he : ∀ u v,A u v↔Adj (φ u) (φ v)) :
    ∀ i : Fin d,∃ v,φ v=.neigh i := by
  classical
  let T := (Neighborhood A x).image φ
  let N := (Finset.univ : Finset (Fin d)).image Vertex.neigh
  have hsub : T⊆N := by
    intro u hu
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.1 hu
    have hh := (he x v).1 ((neighbor_mem A x v).1 hv)
    rw [hx] at hh
    cases hg:φ v with
    | hub => simp [hg,Adj] at hh
    | priv b S => simp [hg,Adj] at hh
    | neigh i => exact Finset.mem_image.2 ⟨i,Finset.mem_univ _,rfl⟩
  have hc : T.card=N.card := by
    rw [Finset.card_image_of_injective _ hφ,Finset.card_image_of_injective _ (fun _ _ h=>Vertex.neigh.inj h),h,Finset.card_univ,Fintype.card_fin]
  have hTN := Finset.eq_of_subset_of_card_le hsub hc.ge
  intro i
  have hi : Vertex.neigh i∈N := Finset.mem_image.2 ⟨i,Finset.mem_univ _,rfl⟩
  rw [←hTN] at hi
  obtain ⟨v,hv,he⟩ := Finset.mem_image.1 hi
  exact ⟨v,he⟩
end Arbitrary
end KellerMono

#print axioms KellerMono.adj_symm
#print axioms KellerMono.adj_irrefl
#print axioms KellerMono.adj_triangle_free
#print axioms KellerMono.standard_proper
#print axioms KellerMono.third_vertex
#print axioms KellerMono.fin3_third
#print axioms KellerMono.repeated_neighbor
#print axioms KellerMono.forced_mono
#print axioms KellerMono.singleton_same_part
#print axioms KellerMono.label_neighbor
#print axioms KellerMono.label_missing
#print axioms KellerMono.private_same_part
#print axioms KellerMono.full_maximal
#print axioms KellerMono.full_twinfree
#print axioms KellerMono.hub_degree
#print axioms KellerMono.lower_degree
#print axioms KellerMono.label_card
#print axioms KellerMono.full_card
#print axioms KellerMono.full_not_bipartite
#print axioms KellerMono.complement_star_paths
#print axioms KellerMono.full_example
#print axioms KellerMono.neighbor_mem
#print axioms KellerMono.no_far
#print axioms KellerMono.nMap_adj
#print axioms KellerMono.nMap_inj
#print axioms KellerMono.nMap_surj
#print axioms KellerMono.labelSet_mem
#print axioms KellerMono.label_nonempty
#print axioms KellerMono.label_proper
#print axioms KellerMono.outside_color
#print axioms KellerMono.side_eq_iff
#print axioms KellerMono.private_edge_iff
#print axioms KellerMono.full_type_embedding
#print axioms KellerMono.all_degree_upper
#print axioms KellerMono.maximum_unique
#print axioms KellerMono.embedding_neigh_complete
