import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Choose.Sum
open scoped BigOperators
namespace MycielskiPaths
structure Graph (V:Type*) where
  adj : V→V→Prop
  symm : ∀ ⦃u v⦄,adj u v→adj v u
  loopless : ∀ v,¬adj v v
structure InducedEmbedding {U V:Type*} (H:Graph U) (G:Graph V) where
  vertex : U↪V
  adj_iff : ∀ u v,H.adj u v↔G.adj (vertex u) (vertex v)
def InducedEmbedding.comp {U V W:Type*} {H:Graph U} {G:Graph V} {J:Graph W}
    (f:InducedEmbedding H G) (g:InducedEmbedding G J) : InducedEmbedding H J :=
  ⟨f.vertex.trans g.vertex,fun u v=>(f.adj_iff u v).trans (g.adj_iff (f.vertex u) (f.vertex v))⟩
section Markers
variable {n b:ℕ}
def CoverFree (M:ZMod n→Finset (Fin b)) : Prop :=
  ∀ a d c,a≠d→c≠a→c≠d→¬ M c⊆M a∪M d
def color (A:Finset (Fin n)) : ZMod n := ∑ x∈A,(x.val:ZMod n)
theorem face_erase (S A:Finset (Fin n)) (h:A⊆S) (hc:S.card=A.card+1) :
    ∃ x∈S,A=S.erase x := by
  have hlt:A.card<S.card:=by omega
  have hex:∃ x∈S,x∉A:=by
    by_contra hn
    push Not at hn
    exact (not_le_of_gt hlt) (Finset.card_le_card hn)
  obtain ⟨x,hx,hn⟩:=hex
  refine ⟨x,hx,Finset.eq_of_subset_of_card_le ?_ ?_⟩
  · intro y hy
    exact Finset.mem_erase.2 ⟨fun he=>hn (he ▸ hy),h hy⟩
  · rw [Finset.card_erase_of_mem hx];omega
theorem cast_fin_inj [NeZero n] (x y:Fin n) (h:(x.val:ZMod n)=(y.val:ZMod n)) : x=y := by
  apply Fin.ext
  have hh:=congrArg ZMod.val h
  simpa [ZMod.val_natCast,Nat.mod_eq_of_lt x.isLt,Nat.mod_eq_of_lt y.isLt] using hh
theorem face_color_injective [NeZero n] (S A B:Finset (Fin n))
    (ha:A⊆S) (hb:B⊆S) (hca:S.card=A.card+1) (hcb:S.card=B.card+1) :
    color A=color B→A=B := by
  intro he
  obtain ⟨a,ha',rfl⟩:=face_erase S A ha hca
  obtain ⟨b,hb',rfl⟩:=face_erase S B hb hcb
  have h1:=Finset.sum_erase_add S (fun x:Fin n=>(x.val:ZMod n)) ha'
  have h2:=Finset.sum_erase_add S (fun x:Fin n=>(x.val:ZMod n)) hb'
  change color (S.erase a)+(a.val:ZMod n)=color S at h1
  change color (S.erase b)+(b.val:ZMod n)=color S at h2
  have hcast:(a.val:ZMod n)=(b.val:ZMod n):=by apply add_left_cancel (a:=color (S.erase b));rw [←he,h1,he,h2]
  rw [cast_fin_inj a b hcast]
def augment (M:ZMod n→Finset (Fin b)) (A:Finset (Fin n)) : Finset (Fin n⊕Fin b) :=
    A.map Function.Embedding.inl ∪ (M (color A)).map Function.Embedding.inr
theorem augment_left (M:ZMod n→Finset (Fin b)) (A:Finset (Fin n)) (i:Fin n) :
    Sum.inl i∈augment M A↔i∈A := by simp [augment]
theorem augment_right (M:ZMod n→Finset (Fin b)) (A:Finset (Fin n)) (i:Fin b) :
    Sum.inr i∈augment M A↔i∈M (color A) := by simp [augment]
theorem augment_injective (M:ZMod n→Finset (Fin b)) :
    Function.Injective (augment M) := by
  intro A B h
  ext i
  rw [←augment_left M A i,h,augment_left]
theorem augment_subset_union [NeZero n] (M:ZMod n→Finset (Fin b)) (hM:CoverFree M)
    (A B C:Finset (Fin n)) (hA:A.card=C.card) (hB:B.card=C.card)
    (hAB:A≠B) (hUnion:(A∪B).card=C.card+1) :
    augment M C⊆augment M A∪augment M B↔C=A∨C=B := by
  constructor
  · intro h
    have hsub:C⊆A∪B:=by
      intro x hx
      have hh:=h ((augment_left M C x).2 hx)
      simpa only [Finset.mem_union,augment_left] using hh
    have ha:A⊆A∪B:=Finset.subset_union_left
    have hb:B⊆A∪B:=Finset.subset_union_right
    have hca:(A∪B).card=A.card+1:=by omega
    have hcb:(A∪B).card=B.card+1:=by omega
    by_contra hn
    push Not at hn
    have hcolAB:color A≠color B:=fun he=>hAB (face_color_injective _ _ _ ha hb hca hcb he)
    have hcolCA:color C≠color A:=fun he=>hn.1 (face_color_injective _ _ _ hsub ha hUnion hca he)
    have hcolCB:color C≠color B:=fun he=>hn.2 (face_color_injective _ _ _ hsub hb hUnion hcb he)
    apply hM _ _ _ hcolAB hcolCA hcolCB
    intro x hx
    have hh:=h ((augment_right M C x).2 hx)
    simpa only [Finset.mem_union,augment_right] using hh
  · rintro (rfl|rfl)
    · exact Finset.subset_union_left
    · exact Finset.subset_union_right
end Markers
section Incidence
variable {C V E:Type*} [DecidableEq C]
def disjointGraph : Graph (Finset C⊕Finset C) where
  adj u v:=match u,v with
    | Sum.inl A,Sum.inr B=>Disjoint A B
    | Sum.inr B,Sum.inl A=>Disjoint A B
    | _,_=>False
  symm:=by intro u v h;cases u <;> cases v <;> exact h
  loopless:=by intro v;cases v <;> exact id
def incidenceGraph (l r:E→V) : Graph (V⊕E) where
  adj u v:=match u,v with
    | Sum.inl i,Sum.inr j=>i=l j∨i=r j
    | Sum.inr j,Sum.inl i=>i=l j∨i=r j
    | _,_=>False
  symm:=by intro u v h;cases u <;> cases v <;> exact h
  loopless:=by intro v;cases v <;> exact id
theorem disjoint_complement [Fintype C] (A S:Finset C) : Disjoint A Sᶜ↔A⊆S := by
  rw [Finset.disjoint_left]
  simp [Finset.subset_iff]
def rightVertex [Fintype C] (T:V→Finset C) (l r:E→V) (j:E) : Finset C := (T (l j)∪T (r j))ᶜ
theorem rightVertex_neighbors [Fintype C] (T:V→Finset C) (l r:E→V)
    (h:∀ i j,T i⊆T (l j)∪T (r j)↔i=l j∨i=r j) (i:V) (j:E) :
    Disjoint (T i) (rightVertex T l r j)↔i=l j∨i=r j := by
  rw [rightVertex,disjoint_complement,h]
def PairDistinct (l r:E→V) : Prop :=
    ∀ j j',(l j=l j'∨l j=r j')→(r j=l j'∨r j=r j')→j=j'
theorem rightVertex_injective [Fintype C] (T:V→Finset C) (l r:E→V)
    (h:∀ i j,T i⊆T (l j)∪T (r j)↔i=l j∨i=r j) (hp:PairDistinct l r) :
    Function.Injective (rightVertex T l r) := by
  intro j j' he
  apply hp j j'
  · rw [←rightVertex_neighbors T l r h,←he,rightVertex_neighbors T l r h]
    exact Or.inl rfl
  · rw [←rightVertex_neighbors T l r h,←he,rightVertex_neighbors T l r h]
    exact Or.inr rfl
def incidence_embedding [Fintype C] (T:V→Finset C) (l r:E→V)
    (hT:Function.Injective T)
    (h:∀ i j,T i⊆T (l j)∪T (r j)↔i=l j∨i=r j) (hp:PairDistinct l r) :
    InducedEmbedding (incidenceGraph l r) (disjointGraph (C:=C)) where
  vertex:=⟨Sum.map T (rightVertex T l r),by
    intro a b he
    cases a <;> cases b
    · exact congrArg Sum.inl (hT (Sum.inl.inj he))
    · contradiction
    · contradiction
    · exact congrArg Sum.inr (rightVertex_injective T l r h hp (Sum.inr.inj he))⟩
  adj_iff:=by
    intro a b
    cases a <;> cases b
    · rfl
    · exact (rightVertex_neighbors T l r h _ _).symm
    · exact (rightVertex_neighbors T l r h _ _).symm
    · rfl
end Incidence
section PathCycle
variable {n b N r:ℕ} [NeZero n]
def pathLeft (j:Fin (N-1)) : Fin N := ⟨j.val,by have hh:=j.isLt;omega⟩
def pathRight (j:Fin (N-1)) : Fin N := ⟨j.val+1,by have hh:=j.isLt;omega⟩
theorem pathLeft_ne_right (j:Fin (N-1)) : pathLeft j≠pathRight j := by
  intro h;have hh:=congrArg Fin.val h
  simp [pathLeft,pathRight] at hh
theorem path_pairs_distinct (N:ℕ) : PairDistinct (@pathLeft N) (@pathRight N) := by
  intro i j hl hr
  apply Fin.ext
  rcases hl with hl|hl <;> rcases hr with hr|hr <;>
    have h1:=congrArg Fin.val hl <;> have h2:=congrArg Fin.val hr <;>
    simp [pathLeft,pathRight] at h1 h2 <;> omega
def alternatingPath (N:ℕ) : Graph (Fin N⊕Fin (N-1)) := incidenceGraph pathLeft pathRight
def pathIndex (N:ℕ) : Fin N⊕Fin (N-1)→ℕ
  | Sum.inl i=>2*i.val
  | Sum.inr j=>2*j.val+1
theorem pathIndex_inj (N:ℕ) : Function.Injective (pathIndex N) := by
  intro i j h
  cases i <;> cases j
  · congr 1;apply Fin.ext;change 2*_ = 2*_ at h;omega
  · simp [pathIndex] at h;omega
  · simp [pathIndex] at h;omega
  · congr 1;apply Fin.ext;change 2*_+1=2*_+1 at h;omega
theorem alternatingPath_adj (N:ℕ) (i j:Fin N⊕Fin (N-1)) :
    (alternatingPath N).adj i j↔pathIndex N i+1=pathIndex N j∨pathIndex N j+1=pathIndex N i := by
  cases i <;> cases j <;> simp [alternatingPath,incidenceGraph,pathIndex,pathLeft,pathRight,Fin.ext_iff] <;> omega
theorem path_card (N:ℕ) (h:0<N) : Fintype.card (Fin N⊕Fin (N-1))=2*N-1 := by simp;omega
def augmentedIncidence {E:Type*} (M:ZMod n→Finset (Fin b)) (A:Fin N→Finset (Fin n))
    (l rr:E→Fin N) (hM:CoverFree M) (hA:Function.Injective A)
    (hcard:∀ i,(A i).card=r) (hneq:∀ j,l j≠rr j)
    (hunion:∀ j,(A (l j)∪A (rr j)).card=r+1) (hp:PairDistinct l rr) :
    InducedEmbedding (incidenceGraph l rr) (disjointGraph (C:=Fin n⊕Fin b)) :=
  incidence_embedding (fun i=>augment M (A i)) l rr ((augment_injective M).comp hA)
    (fun i j=>by
      have h:=augment_subset_union M hM (A (l j)) (A (rr j)) (A i)
        (by rw [hcard,hcard]) (by rw [hcard,hcard]) (fun he=>hneq j (hA he)) (by rw [hunion,hcard])
      simpa only [hA.eq_iff] using h) hp
def marker_path (M:ZMod n→Finset (Fin b)) (A:Fin N→Finset (Fin n))
    (hM:CoverFree M) (hA:Function.Injective A) (hcard:∀ i,(A i).card=r)
    (hunion:∀ j:Fin (N-1),(A (pathLeft j)∪A (pathRight j)).card=r+1) :
    InducedEmbedding (alternatingPath N) (disjointGraph (C:=Fin n⊕Fin b)) :=
  augmentedIncidence M A pathLeft pathRight hM hA hcard pathLeft_ne_right hunion (path_pairs_distinct N)
def cycleNext (j:Fin N) : Fin N :=
    if h:j.val+1<N then ⟨j.val+1,h⟩ else ⟨0,by have hh:=j.isLt;omega⟩
theorem cycleNext_val (j:Fin N) :
    (cycleNext j).val=if j.val+1<N then j.val+1 else 0 := by unfold cycleNext;split <;> simp
theorem cycleNext_ne_self (hN:2≤N) (i:Fin N) : i≠cycleNext i := by
  intro he
  have hh:=congrArg Fin.val he
  rw [cycleNext_val] at hh
  split at hh <;> have hi:=i.isLt <;> omega
theorem cycle_pairs_distinct (hN:3≤N) : PairDistinct (id:Fin N→Fin N) cycleNext := by
  intro i j hl hr
  rcases hl with h|h
  · exact h
  · rcases hr with h'|h'
    · exfalso
      have hh:=congrArg Fin.val h
      have hh':=congrArg Fin.val h'
      simp only [id_eq,cycleNext_val] at hh hh'
      split at hh <;> split at hh' <;> have hi:=i.isLt <;> have hj:=j.isLt <;> omega
    · have he:cycleNext j=cycleNext i:=h'.symm
      have hh:=congrArg Fin.val he
      rw [cycleNext_val,cycleNext_val] at hh
      apply Fin.ext
      split at hh <;> split at hh <;> have hi:=i.isLt <;> have hj:=j.isLt <;> omega
def alternatingCycle (N:ℕ) : Graph (Fin N⊕Fin N) := incidenceGraph id cycleNext
def marker_cycle (M:ZMod n→Finset (Fin b)) (A:Fin N→Finset (Fin n))
    (hN:3≤N) (hM:CoverFree M) (hA:Function.Injective A) (hcard:∀ i,(A i).card=r)
    (hunion:∀ j,(A j∪A (cycleNext j)).card=r+1) :
    InducedEmbedding (alternatingCycle N) (disjointGraph (C:=Fin n⊕Fin b)) :=
  augmentedIncidence M A id cycleNext hM hA hcard (cycleNext_ne_self (by omega)) hunion (cycle_pairs_distinct hN)
theorem cycle_card (N:ℕ) : Fintype.card (Fin N⊕Fin N)=2*N:=by simp;omega
end PathCycle
section Descendants
variable {V:Type*}
def Myciel (G:Graph V) : Graph (Option (V×Bool)) where
  adj u v:=match u,v with
    | some (x,a),some (y,b)=>G.adj x y∧¬(a=true∧b=true)
    | none,some (_,b)=>b=true
    | some (_,a),none=>a=true
    | none,none=>False
  symm:=by
    intro u v h
    cases u with
    | none=>cases v <;> exact h
    | some u=>
      cases v with
      | none=>exact h
      | some v=>exact ⟨G.symm h.1,fun hh=>h.2 ⟨hh.2,hh.1⟩⟩
  loopless:=by
    intro u
    cases u with
    | none=>exact id
    | some u=>exact fun h=>G.loopless u.1 h.1
universe u
def IterVertex (V:Type u) : ℕ→Type u
  | 0=>V
  | k+1=>Option (IterVertex V k×Bool)
def iterGraph (G:Graph V) : (k:ℕ)→Graph (IterVertex V k)
  | 0=>G
  | k+1=>Myciel (iterGraph G k)
def descendant : (k:ℕ)→V→(Fin k→Bool)→IterVertex V k
  | 0,v,_=>v
  | k+1,v,bits=>some (descendant k v (bits ∘ Fin.castSucc),bits (Fin.last k))
theorem descendant_eq (k:ℕ) (u v:V) (a b:Fin k→Bool) :
    descendant k u a=descendant k v b→u=v∧a=b := by
  induction k with
  | zero =>
    intro h
    exact ⟨h,funext (fun i=>Fin.elim0 i)⟩
  | succ k ih =>
    intro h
    have hp:=Option.some.inj h
    have hfst:=congrArg Prod.fst hp
    have hsnd:=congrArg Prod.snd hp
    obtain ⟨hu,hb⟩:=ih _ _ hfst
    refine ⟨hu,funext ?_⟩
    intro i
    refine Fin.lastCases hsnd (fun j=>congrFun hb j) i
theorem descendant_adj (G:Graph V) (k:ℕ) (u v:V) (a b:Fin k→Bool) :
    (iterGraph G k).adj (descendant k u a) (descendant k v b)↔
      G.adj u v∧∀ i,¬(a i=true∧b i=true) := by
  induction k with
  | zero => simp [iterGraph,descendant]
  | succ k ih =>
    change ((iterGraph G k).adj (descendant k u (a∘Fin.castSucc)) (descendant k v (b∘Fin.castSucc))∧
      ¬(a (Fin.last k)=true∧b (Fin.last k)=true))↔_
    rw [ih]
    constructor
    · rintro ⟨⟨hu,hpre⟩,hlast⟩
      refine ⟨hu,fun i=>?_⟩
      exact Fin.lastCases hlast hpre i
    · rintro ⟨hu,hall⟩
      exact ⟨⟨hu,fun i=>hall (Fin.castSucc i)⟩,hall (Fin.last k)⟩
def bits {k:ℕ} (A:Finset (Fin k)) : Fin k→Bool := fun i=>decide (i∈A)
theorem bits_injective (k:ℕ) : Function.Injective (@bits k) := by
  intro A B h
  ext i
  have hh:=congrFun h i
  exact decide_eq_decide.mp hh
theorem bits_disjoint {k:ℕ} (A B:Finset (Fin k)) :
    (∀ i,¬(bits A i=true∧bits B i=true))↔Disjoint A B := by
  simp [bits,Finset.disjoint_left]
def edgeDescendant (G:Graph V) (k:ℕ) (u v:V) (huv:G.adj u v) :
    InducedEmbedding (disjointGraph (C:=Fin k)) (iterGraph G k) where
  vertex:=⟨Sum.elim (fun A=>descendant k u (bits A)) (fun B=>descendant k v (bits B)),by
    have hne:u≠v:=fun h=>G.loopless v (h ▸ huv)
    intro a b h
    cases a <;> cases b
    · exact congrArg Sum.inl (bits_injective k (descendant_eq k u u _ _ h).2)
    · exact (hne (descendant_eq k u v _ _ h).1).elim
    · exact (hne (descendant_eq k v u _ _ h).1.symm).elim
    · exact congrArg Sum.inr (bits_injective k (descendant_eq k v v _ _ h).2)⟩
  adj_iff:=by
    intro a b
    cases a <;> cases b
    · simp [disjointGraph,descendant_adj,G.loopless]
    · rename_i A B
      change Disjoint A B↔(iterGraph G k).adj (descendant k u (bits A)) (descendant k v (bits B))
      rw [descendant_adj]
      simp only [huv,true_and]
      exact (bits_disjoint A B).symm
    · rename_i B A
      change Disjoint A B↔(iterGraph G k).adj (descendant k v (bits B)) (descendant k u (bits A))
      rw [descendant_adj,disjoint_comm]
      simp only [G.symm huv,true_and]
      exact (bits_disjoint B A).symm
    · simp [disjointGraph,descendant_adj,G.loopless]
end Descendants
section Padding
variable {C D:Type*} [DecidableEq C] [DecidableEq D]
omit [DecidableEq C] [DecidableEq D] in
theorem map_disjoint_iff (f:C↪D) (A B:Finset C) :
    Disjoint (A.map f) (B.map f)↔Disjoint A B := by
  rw [Finset.disjoint_left,Finset.disjoint_left]
  constructor
  · intro h a ha hb
    exact h (Finset.mem_map.2 ⟨a,ha,rfl⟩) (Finset.mem_map.2 ⟨a,hb,rfl⟩)
  · intro h d hd hdb
    obtain ⟨a,ha,rfl⟩:=Finset.mem_map.1 hd
    obtain ⟨b,hb,he⟩:=Finset.mem_map.1 hdb
    exact h ha ((f.injective he) ▸ hb)
def disjointEmbedding (f:C↪D) : InducedEmbedding (disjointGraph (C:=C)) (disjointGraph (C:=D)) where
  vertex:=⟨Sum.map (Finset.map f) (Finset.map f),by
    intro a b he
    cases a <;> cases b
    · exact congrArg Sum.inl (Finset.map_injective f (Sum.inl.inj he))
    · contradiction
    · contradiction
    · exact congrArg Sum.inr (Finset.map_injective f (Sum.inr.inj he))⟩
  adj_iff:=by intro a b;cases a <;> cases b <;> first | rfl | exact (map_disjoint_iff f _ _).symm
def coordEmbedding (n b k:ℕ) (h:n+b≤k) : Fin n⊕Fin b↪Fin k :=
    finSumFinEquiv.toEmbedding.trans ⟨Fin.castLE h,fun _ _ he=>Fin.ext (congrArg (fun i:Fin k=>i.val) he)⟩
def marker_path_iter {V:Type*} (G:Graph V) (u v:V) (huv:G.adj u v)
    {n b N r k:ℕ} [NeZero n] (hk:n+b≤k) (M:ZMod n→Finset (Fin b))
    (A:Fin N→Finset (Fin n)) (hM:CoverFree M) (hA:Function.Injective A) (hcard:∀ i,(A i).card=r)
    (hunion:∀ j:Fin (N-1),(A (pathLeft j)∪A (pathRight j)).card=r+1) :
    InducedEmbedding (alternatingPath N) (iterGraph G k) :=
    ((marker_path M A hM hA hcard hunion).comp (disjointEmbedding (coordEmbedding n b k hk))).comp
      (edgeDescendant G k u v huv)
def marker_cycle_iter {V:Type*} (G:Graph V) (u v:V) (huv:G.adj u v)
    {n b N r k:ℕ} [NeZero n] (hk:n+b≤k) (hN:3≤N) (M:ZMod n→Finset (Fin b))
    (A:Fin N→Finset (Fin n)) (hM:CoverFree M) (hA:Function.Injective A) (hcard:∀ i,(A i).card=r)
    (hunion:∀ j,(A j∪A (cycleNext j)).card=r+1) :
    InducedEmbedding (alternatingCycle N) (iterGraph G k) :=
    ((marker_cycle M A hN hM hA hcard hunion).comp (disjointEmbedding (coordEmbedding n b k hk))).comp
      (edgeDescendant G k u v huv)
end Padding
section ExplicitMarkers
variable {K:Type*} {l n:ℕ}
abbrev MarkerCoord (l:ℕ) := Fin l×Fin l×Bool×Bool
def pairMarker (code:K→Fin l→Bool) (c:K) : Finset (MarkerCoord l) :=
    Finset.univ.filter (fun x=>x.2.2.1=code c x.1∧x.2.2.2=code c x.2.1)
theorem pairMarker_coverfree (code:K→Fin l→Bool) (hi:Function.Injective code)
    (a d c:K) (hca:c≠a) (hcd:c≠d) :
    ¬pairMarker code c⊆pairMarker code a∪pairMarker code d := by
  classical
  have h1:∃ i,code c i≠code a i:=by
    by_contra hn;push Not at hn;exact hca (hi (funext hn))
  have h2:∃ j,code c j≠code d j:=by
    by_contra hn;push Not at hn;exact hcd (hi (funext hn))
  obtain ⟨i,hi'⟩:=h1
  obtain ⟨j,hj'⟩:=h2
  let x:MarkerCoord l:=(i,j,code c i,code c j)
  have hx:x∈pairMarker code c:=by simp [x,pairMarker]
  intro hs
  rcases Finset.mem_union.1 (hs hx) with ha|hd
  · exact hi' ((Finset.mem_filter.1 ha).2.1)
  · exact hj' ((Finset.mem_filter.1 hd).2.2)
theorem markerCoord_card (l:ℕ) : Fintype.card (MarkerCoord l)=4*l^2 := by simp [MarkerCoord];ring
noncomputable def pairMarkerFin (code:ZMod n→Fin l→Bool) (c:ZMod n) : Finset (Fin (4*l^2)) :=
    (pairMarker code c).map ((Fintype.equivFin (MarkerCoord l)).trans (finCongr (markerCoord_card l))).toEmbedding
theorem pairMarkerFin_coverfree (code:ZMod n→Fin l→Bool) (hi:Function.Injective code) :
    CoverFree (pairMarkerFin code) := by
  intro a d c _ hca hcd hsub
  apply pairMarker_coverfree code hi a d c hca hcd
  intro x hx
  let f:MarkerCoord l↪Fin (4*l^2):=((Fintype.equivFin (MarkerCoord l)).trans (finCongr (markerCoord_card l))).toEmbedding
  have hmem:f x∈pairMarkerFin code c:=Finset.mem_map.2 ⟨x,hx,rfl⟩
  rcases Finset.mem_union.1 (hsub hmem) with ha|hd
  · obtain ⟨y,hy,he⟩:=Finset.mem_map.1 ha
    exact Finset.mem_union.2 (Or.inl ((f.injective he) ▸ hy))
  · obtain ⟨y,hy,he⟩:=Finset.mem_map.1 hd
    exact Finset.mem_union.2 (Or.inr ((f.injective he) ▸ hy))
noncomputable def binaryCode (n l:ℕ) [NeZero n] (h:n≤2^l) : ZMod n↪(Fin l→Bool) :=
    (Fintype.equivFin (ZMod n)).toEmbedding.trans
      ((⟨Fin.castLE (by simpa [ZMod.card,Fintype.card_fun] using h),
        fun _ _ he=>Fin.ext (congrArg (fun i:Fin (Fintype.card (Fin l→Bool))=>i.val) he)⟩:
          Fin (Fintype.card (ZMod n))↪Fin (Fintype.card (Fin l→Bool))).trans
      (Fintype.equivFin (Fin l→Bool)).symm.toEmbedding)
theorem explicit_markers (n l:ℕ) [NeZero n] (h:n≤2^l) :
    ∃ M:ZMod n→Finset (Fin (4*l^2)),CoverFree M :=
  ⟨pairMarkerFin (binaryCode n l h),pairMarkerFin_coverfree _ (binaryCode n l h).injective⟩
end ExplicitMarkers
section Count
variable {V:Type*} [Fintype V]
@[reducible] def iterFintype (V:Type*) [Fintype V] : (k:ℕ)→Fintype (IterVertex V k)
  | 0=>inferInstanceAs (Fintype V)
  | k+1=>letI:=iterFintype V k;inferInstanceAs (Fintype (Option (IterVertex V k×Bool)))
theorem iter_card_plus_one (k:ℕ) :
    @Fintype.card (IterVertex V k) (iterFintype V k)+1=(Fintype.card V+1)*2^k := by
  induction k with
  | zero=>change Fintype.card V+1=(Fintype.card V+1)*2^0; simp
  | succ k ih=>
    letI:=iterFintype V k
    change Fintype.card (Option (IterVertex V k×Bool))+1=_
    rw [Fintype.card_option,Fintype.card_prod,Fintype.card_bool,pow_succ]
    change Fintype.card (IterVertex V k)+1=_ at ih
    rw [←Nat.mul_assoc,←ih]
    omega
theorem iter_card (k:ℕ) :
    @Fintype.card (IterVertex V k) (iterFintype V k)=(Fintype.card V+1)*2^k-1 := by
  have hh:=iter_card_plus_one (V:=V) k
  omega
end Count
section Gray
def gray : ℕ→ℕ→List (Finset ℕ)
  | 0,_=>[∅]
  | n+1,r=>if r=0 then [∅] else if r=n+1 then [Finset.range (n+1)] else
      gray n r ++ ((gray n (r-1)).reverse.map (insert n))
def lastSet (n r:ℕ) : Finset ℕ := if r=0 then ∅ else insert (n-1) (Finset.range (r-1))
theorem lastSet_mono (n r s:ℕ) (h:r≤s) : lastSet n r⊆lastSet n s := by
  unfold lastSet
  split
  · exact Finset.empty_subset _
  · split
    · omega
    · intro x hx
      rcases Finset.mem_insert.1 hx with he|he
      · exact Finset.mem_insert.2 (Or.inl he)
      · exact Finset.mem_insert.2 (Or.inr ((Finset.range_subset_range.2 (by omega)) he))
theorem lastSet_full (n:ℕ) : lastSet n n=Finset.range n := by
  cases n with
  | zero=>simp [lastSet]
  | succ n=>
    ext x
    simp [lastSet]
    omega
theorem lastSet_subset (n r:ℕ) (hr:r≤n) : lastSet n r⊆Finset.range n := by
  rw [←lastSet_full n]
  exact lastSet_mono n r n hr
theorem lastSet_card (n r:ℕ) (hr:r≤n) : (lastSet n r).card=r := by
  by_cases h:r=0
  · subst r;simp [lastSet]
  · unfold lastSet
    rw [if_neg h,Finset.card_insert_of_notMem,Finset.card_range]
    · omega
    · simp;omega
theorem gray_mem (n r:ℕ) (hr:r≤n) (S:Finset ℕ) :
    S∈gray n r↔S⊆Finset.range n∧S.card=r := by
  induction n generalizing r S with
  | zero =>
    have he:r=0:=by omega
    subst r
    simp [gray,Finset.subset_empty]
  | succ n ih =>
    by_cases h0:r=0
    · subst r
      simp [gray]
      intro h;rw [h];exact Finset.empty_subset _
    · by_cases he:r=n+1
      · subst r
        simp [gray]
        exact ⟨fun h=>by subst S;simp,fun h=>Finset.eq_of_subset_of_card_le h.1 (by simp [h.2])⟩
      · have hle:r≤n:=by omega
        simp only [gray,if_neg h0,if_neg he,List.mem_append,List.mem_map,List.mem_reverse]
        constructor
        · rintro (h|⟨T,ht,rfl⟩)
          · obtain ⟨hsub,hcard⟩:=(ih r hle S).1 h
            exact ⟨hsub.trans (Finset.range_subset_range.2 (by omega)),hcard⟩
          · obtain ⟨hsub,hcard⟩:=(ih (r-1) (by omega) T).1 ht
            have hn:n∉T:=fun hm=>by have hh:=hsub hm;simp at hh
            refine ⟨?_,by rw [Finset.card_insert_of_notMem hn,hcard];omega⟩
            exact Finset.insert_subset (Finset.mem_range.2 (by omega)) (hsub.trans (Finset.range_subset_range.2 (by omega)))
        · rintro ⟨hsub,hcard⟩
          by_cases hn:n∈S
          · right
            refine ⟨S.erase n,?_,Finset.insert_erase hn⟩
            apply (ih (r-1) (by omega) _).2
            refine ⟨?_,?_⟩
            · intro x hx
              obtain ⟨hxn,hxs⟩:=Finset.mem_erase.1 hx
              have hh:=Finset.mem_range.1 (hsub hxs)
              exact Finset.mem_range.2 (by omega)
            · rw [Finset.card_erase_of_mem hn,hcard]
          · left
            apply (ih r hle S).2
            refine ⟨?_,hcard⟩
            intro x hx
            have hh:=Finset.mem_range.1 (hsub hx)
            exact Finset.mem_range.2 (by have hne:x≠n:=fun he=>hn (he ▸ hx);omega)
theorem gray_nodup (n r:ℕ) (hr:r≤n) : (gray n r).Nodup := by
  induction n generalizing r with
  | zero=>simp [gray]
  | succ n ih=>
    by_cases h0:r=0
    · simp [gray,h0]
    · by_cases he:r=n+1
      · simp [gray,he]
      · simp only [gray,if_neg h0,if_neg he,List.nodup_append]
        refine ⟨ih r (by omega),?_,?_⟩
        · apply List.Nodup.map_on _ (List.nodup_reverse.2 (ih (r-1) (by omega)))
          intro x hx y hy hh
          have hx':n∉x:=fun hm=>by have hh:=((gray_mem n (r-1) (by omega) x).1 (List.mem_reverse.1 hx)).1 hm;simp at hh
          have hy':n∉y:=fun hm=>by have hh:=((gray_mem n (r-1) (by omega) y).1 (List.mem_reverse.1 hy)).1 hm;simp at hh
          have h:=congrArg (fun s:Finset ℕ=>s.erase n) hh
          simpa [Finset.erase_insert,hx',hy'] using h
        · intro x hx y hy heq
          obtain ⟨z,hz,rfl⟩:=List.mem_map.1 hy
          have hmem:n∈x:=heq.symm ▸ Finset.mem_insert_self _ _
          have hh:=((gray_mem n r (by omega) x).1 hx).1 hmem
          simp at hh
theorem gray_head (n r:ℕ) (hr:r≤n) : (gray n r).head?=some (Finset.range r) := by
  induction n generalizing r with
  | zero=>
    have h:r=0:=by omega
    simp [h,gray]
  | succ n ih=>
    by_cases h0:r=0
    · simp [gray,h0]
    · by_cases h:r=n+1
      · simp [gray,h]
      · simp only [gray,if_neg h0,if_neg h,List.head?_append,ih r (by omega)]
        rfl
theorem gray_last (n r:ℕ) (hr:r≤n) : (gray n r).getLast?=some (lastSet n r) := by
  cases n with
  | zero=>
    have h:r=0:=by omega
    simp [gray,lastSet,h]
  | succ n=>
    by_cases h0:r=0
    · simp [gray,lastSet,h0]
    · by_cases he:r=n+1
      · simp [gray,he,lastSet_full]
      · simp [gray,h0,he,List.getLast?_append,List.getLast?_reverse,
          gray_head n (r-1) (by omega),lastSet]
theorem gray_chain (n r:ℕ) (hr:r≤n) : (gray n r).IsChain (fun A B=>(A∪B).card=r+1) := by
  induction n generalizing r with
  | zero=>simp [gray]
  | succ n ih=>
    by_cases h0:r=0
    · simp [gray,h0]
    · by_cases he:r=n+1
      · simp [gray,he]
      · rw [gray,if_neg h0,if_neg he,List.isChain_append]
        refine ⟨ih r (by omega),?_,?_⟩
        · rw [List.isChain_map,List.isChain_reverse]
          have hh:=ih (r-1) (by omega)
          rw [List.isChain_iff_getElem] at hh ⊢
          intro i hi
          have h:=hh i hi
          have hA:=((gray_mem n (r-1) (by omega) _).1 (List.getElem_mem (by omega: i<(gray n (r-1)).length))).1
          have hB:=((gray_mem n (r-1) (by omega) _).1 (List.getElem_mem hi)).1
          have hn:n∉(gray n (r-1))[i+1]∪(gray n (r-1))[i]:=by
            simp only [Finset.mem_union,not_or]
            exact ⟨fun hm=>by have hh:=hB hm;simp at hh,fun hm=>by have hh:=hA hm;simp at hh⟩
          rw [show insert n (gray n (r-1))[i+1]∪insert n (gray n (r-1))[i]=insert n ((gray n (r-1))[i+1]∪(gray n (r-1))[i]) by ext x;simp]
          rw [Finset.card_insert_of_notMem hn,Finset.union_comm,h]
          omega
        · intro x hx y hy
          rw [gray_last n r (by omega)] at hx
          rw [List.head?_map,List.head?_reverse,gray_last n (r-1) (by omega)] at hy
          simp only [Option.mem_some,Option.map_some] at hx hy
          subst x;subst y
          have hsub:=lastSet_mono n (r-1) r (by omega)
          have hn:n∉lastSet n r:=fun hm=>by have hh:=lastSet_subset n r (by omega) hm;simp at hh
          rw [show lastSet n r∪insert n (lastSet n (r-1))=insert n (lastSet n r) by
            ext x; simp only [Finset.mem_union,Finset.mem_insert]
            have hh: x∈lastSet n (r-1)→x∈lastSet n r:=fun h=>hsub h
            tauto]
          rw [Finset.card_insert_of_notMem hn,lastSet_card n r (by omega)]
theorem gray_length (n r:ℕ) (hr:r≤n) :
    (gray n r).length=Nat.choose n r := by
  have he:(gray n r).toFinset=(Finset.range n).powersetCard r:=by
    ext A
    rw [List.mem_toFinset,gray_mem n r hr,Finset.mem_powersetCard]
  rw [←List.toFinset_card_of_nodup (gray_nodup n r hr),he,Finset.card_powersetCard,Finset.card_range]
def boundedFinset (n:ℕ) (S:Finset ℕ) (h:S⊆Finset.range n) : Finset (Fin n) :=
    S.attach.map ⟨fun x=>⟨x.val,Finset.mem_range.1 (h x.property)⟩,fun _ _ he=>Subtype.ext (congrArg Fin.val he)⟩
theorem boundedFinset_map (n:ℕ) (S:Finset ℕ) (h:S⊆Finset.range n) :
    (boundedFinset n S h).map Fin.valEmbedding=S := by
  ext x
  constructor
  · intro hx
    obtain ⟨y,hy,he⟩:=Finset.mem_map.1 hx
    obtain ⟨z,hz,he'⟩:=Finset.mem_map.1 hy
    have hh:z.val=x:=by rw [←he,←he'];rfl
    exact hh ▸ z.property
  · intro hx
    let z:↥S:=⟨x,hx⟩
    let y:Fin n:=⟨x,Finset.mem_range.1 (h hx)⟩
    exact Finset.mem_map.2 ⟨y,Finset.mem_map.2 ⟨z,Finset.mem_attach _ _,rfl⟩,rfl⟩
theorem boundedFinset_card (n:ℕ) (S:Finset ℕ) (h:S⊆Finset.range n) :
    (boundedFinset n S h).card=S.card := by rw [←Finset.card_map Fin.valEmbedding,boundedFinset_map]
theorem boundedFinset_union_card (n:ℕ) (S T:Finset ℕ) (hs:S⊆Finset.range n) (ht:T⊆Finset.range n) :
    (boundedFinset n S hs∪boundedFinset n T ht).card=(S∪T).card := by
  rw [←Finset.card_map Fin.valEmbedding,Finset.map_union,boundedFinset_map,boundedFinset_map]
def grayAt (n r:ℕ) (hr:r≤n) (i:Fin (gray n r).length) : Finset (Fin n) :=
    boundedFinset n (gray n r)[i.val] ((gray_mem n r hr _).1 (List.getElem_mem i.isLt)).1
theorem grayAt_card (n r:ℕ) (hr:r≤n) (i:Fin (gray n r).length) : (grayAt n r hr i).card=r := by
  rw [grayAt,boundedFinset_card]
  exact ((gray_mem n r hr _).1 (List.getElem_mem i.isLt)).2
theorem grayAt_injective (n r:ℕ) (hr:r≤n) : Function.Injective (grayAt n r hr) := by
  intro i j he
  apply Fin.ext
  apply (List.Nodup.getElem_inj_iff (gray_nodup n r hr)).1
  have hh:=congrArg (Finset.map (Fin.valEmbedding (n:=n))) he
  simpa only [grayAt,boundedFinset_map] using hh
theorem grayAt_adjacent (n r:ℕ) (hr:r≤n) (i:Fin ((gray n r).length-1)) :
    (grayAt n r hr (pathLeft i)∪grayAt n r hr (pathRight i)).card=r+1 := by
  rw [grayAt,grayAt,boundedFinset_union_card]
  exact (List.isChain_iff_getElem.1 (gray_chain n r hr)) i.val (by have hh:=i.isLt;omega)
theorem gray_wrap_union (n r:ℕ) (h0:0<r) (hr:r<n) :
    (lastSet n r∪Finset.range r).card=r+1 := by
  unfold lastSet
  rw [if_neg (by omega:r≠0)]
  have he:insert (n-1) (Finset.range (r-1))∪Finset.range r=insert (n-1) (Finset.range r):=by
    ext x
    simp only [Finset.mem_union,Finset.mem_insert,Finset.mem_range]
    omega
  rw [he,Finset.card_insert_of_notMem (by simp;omega),Finset.card_range]
theorem grayAt_cycle_adjacent (n r:ℕ) (h0:0<r) (hr:r<n) (i:Fin (gray n r).length) :
    (grayAt n r hr.le i∪grayAt n r hr.le (cycleNext i)).card=r+1 := by
  rw [grayAt,grayAt,boundedFinset_union_card]
  by_cases hi:i.val+1<(gray n r).length
  · have he:(cycleNext i).val=i.val+1:=by rw [cycleNext_val,if_pos hi]
    have hh:=List.isChain_iff_getElem.1 (gray_chain n r hr.le) i.val hi
    simpa only [he] using hh
  · have hi':i.val=(gray n r).length-1:=by have hh:=i.isLt;omega
    have hj:(cycleNext i).val=0:=by rw [cycleNext_val,if_neg hi]
    have hlast:=gray_last n r hr.le
    rw [List.getLast?_eq_getElem?,←hi',List.getElem?_eq_getElem i.isLt,Option.some_inj] at hlast
    have hhead:=gray_head n r hr.le
    have hpos:0<(gray n r).length:=by have hh:=i.isLt;omega
    rw [List.head?_eq_getElem?,List.getElem?_eq_getElem hpos,Option.some_inj] at hhead
    have hcyc:(gray n r)[(cycleNext i).val]=Finset.range r:=by simpa only [hj] using hhead
    rw [hlast,hcyc]
    exact gray_wrap_union n r h0 hr
def binomial_marker_path {V:Type*} (G:Graph V) (u v:V) (huv:G.adj u v)
    {n b r k:ℕ} [NeZero n] (hr:r≤n) (hk:n+b≤k) (M:ZMod n→Finset (Fin b))
    (hM:CoverFree M) : InducedEmbedding (alternatingPath ((gray n r).length)) (iterGraph G k) :=
  marker_path_iter G u v huv hk M (grayAt n r hr) hM (grayAt_injective n r hr)
    (grayAt_card n r hr) (grayAt_adjacent n r hr)
def binomial_marker_cycle {V:Type*} (G:Graph V) (u v:V) (huv:G.adj u v)
    {n b r k:ℕ} [NeZero n] (h0:0<r) (hr:r<n) (hk:n+b≤k) (hN:3≤Nat.choose n r)
    (M:ZMod n→Finset (Fin b)) (hM:CoverFree M) :
    InducedEmbedding (alternatingCycle ((gray n r).length)) (iterGraph G k) :=
  marker_cycle_iter G u v huv hk (by rwa [gray_length n r hr.le]) M (grayAt n r hr.le)
    hM (grayAt_injective n r hr.le) (grayAt_card n r hr.le) (grayAt_cycle_adjacent n r h0 hr)
theorem binomial_path {V:Type*} (G:Graph V) (u v:V) (huv:G.adj u v)
    {n b r k:ℕ} [NeZero n] (hr:r≤n) (hk:n+b≤k) (M:ZMod n→Finset (Fin b)) (hM:CoverFree M) :
    Nonempty (InducedEmbedding (alternatingPath (Nat.choose n r)) (iterGraph G k)) := by
  rw [←gray_length n r hr]
  exact ⟨binomial_marker_path G u v huv hr hk M hM⟩
theorem binomial_cycle {V:Type*} (G:Graph V) (u v:V) (huv:G.adj u v)
    {n b r k:ℕ} [NeZero n] (h0:0<r) (hr:r<n) (hk:n+b≤k)
    (hN:3≤Nat.choose n r) (M:ZMod n→Finset (Fin b)) (hM:CoverFree M) :
    Nonempty (InducedEmbedding (alternatingCycle (Nat.choose n r)) (iterGraph G k)) := by
  rw [←gray_length n r hr.le]
  exact ⟨binomial_marker_cycle G u v huv h0 hr hk hN M hM⟩
theorem explicit_binomial_path {V:Type*} (G:Graph V) (u v:V) (huv:G.adj u v)
    {n l r k:ℕ} [NeZero n] (hr:r≤n) (hc:n≤2^l) (hk:n+4*l^2≤k) :
    Nonempty (InducedEmbedding (alternatingPath (Nat.choose n r)) (iterGraph G k)) := by
  obtain ⟨M,hM⟩:=explicit_markers n l hc
  exact binomial_path G u v huv hr hk M hM
theorem explicit_binomial_cycle {V:Type*} (G:Graph V) (u v:V) (huv:G.adj u v)
    {n l r k:ℕ} [NeZero n] (h0:0<r) (hr:r<n) (hc:n≤2^l) (hk:n+4*l^2≤k)
    (hN:3≤Nat.choose n r) :
    Nonempty (InducedEmbedding (alternatingCycle (Nat.choose n r)) (iterGraph G k)) := by
  obtain ⟨M,hM⟩:=explicit_markers n l hc
  exact binomial_cycle G u v huv h0 hr hk hN M hM
end Gray
end MycielskiPaths
#print axioms MycielskiPaths.face_erase
#print axioms MycielskiPaths.cast_fin_inj
#print axioms MycielskiPaths.face_color_injective
#print axioms MycielskiPaths.augment_left
#print axioms MycielskiPaths.augment_right
#print axioms MycielskiPaths.augment_injective
#print axioms MycielskiPaths.augment_subset_union
#print axioms MycielskiPaths.disjoint_complement
#print axioms MycielskiPaths.rightVertex_neighbors
#print axioms MycielskiPaths.rightVertex_injective
#print axioms MycielskiPaths.pathLeft_ne_right
#print axioms MycielskiPaths.path_pairs_distinct
#print axioms MycielskiPaths.pathIndex_inj
#print axioms MycielskiPaths.alternatingPath_adj
#print axioms MycielskiPaths.path_card
#print axioms MycielskiPaths.cycleNext_val
#print axioms MycielskiPaths.cycleNext_ne_self
#print axioms MycielskiPaths.cycle_pairs_distinct
#print axioms MycielskiPaths.cycle_card
#print axioms MycielskiPaths.descendant_eq
#print axioms MycielskiPaths.descendant_adj
#print axioms MycielskiPaths.bits_injective
#print axioms MycielskiPaths.bits_disjoint
#print axioms MycielskiPaths.map_disjoint_iff
#print axioms MycielskiPaths.pairMarker_coverfree
#print axioms MycielskiPaths.markerCoord_card
#print axioms MycielskiPaths.pairMarkerFin_coverfree
#print axioms MycielskiPaths.explicit_markers
#print axioms MycielskiPaths.iter_card_plus_one
#print axioms MycielskiPaths.iter_card
#print axioms MycielskiPaths.lastSet_mono
#print axioms MycielskiPaths.lastSet_full
#print axioms MycielskiPaths.lastSet_subset
#print axioms MycielskiPaths.lastSet_card
#print axioms MycielskiPaths.gray_mem
#print axioms MycielskiPaths.gray_nodup
#print axioms MycielskiPaths.gray_head
#print axioms MycielskiPaths.gray_last
#print axioms MycielskiPaths.gray_chain
#print axioms MycielskiPaths.gray_length
#print axioms MycielskiPaths.boundedFinset_map
#print axioms MycielskiPaths.boundedFinset_card
#print axioms MycielskiPaths.boundedFinset_union_card
#print axioms MycielskiPaths.grayAt_card
#print axioms MycielskiPaths.grayAt_injective
#print axioms MycielskiPaths.grayAt_adjacent
#print axioms MycielskiPaths.gray_wrap_union
#print axioms MycielskiPaths.grayAt_cycle_adjacent
#print axioms MycielskiPaths.binomial_path
#print axioms MycielskiPaths.binomial_cycle
#print axioms MycielskiPaths.explicit_binomial_path
#print axioms MycielskiPaths.explicit_binomial_cycle
