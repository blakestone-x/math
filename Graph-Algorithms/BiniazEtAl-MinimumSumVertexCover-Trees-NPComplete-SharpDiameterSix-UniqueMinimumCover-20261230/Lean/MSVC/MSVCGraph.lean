import MSVC

namespace MSVCGraph
open MSVC Finset
open scoped BigOperators
variable {V E:Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

omit [Fintype V] [DecidableEq E] in
theorem load_count_sum (l r:E→V) (a:E→Bool) (v:V):
    loads l r a v=∑ e:E,if endpoint l r a e=v then 1 else 0:=by
  unfold loads
  rw [card_filter]

omit [Fintype V] in
theorem load_update (l r:E→V) (a:E→Bool) (e:E) (b:Bool) (v:V):
    (loads l r (Function.update a e b) v:ℤ)=
      (loads l r a v:ℤ)+(if (if b then l e else r e)=v then 1 else 0)-
      (if endpoint l r a e=v then 1 else 0):=by
  classical
  rw [load_count_sum,load_count_sum,←sum_erase_add _ _ (mem_univ e),←sum_erase_add _ _ (mem_univ e)]
  have hh:(∑ x∈univ.erase e,if endpoint l r (Function.update a e b) x=v then 1 else 0)=
      ∑ x∈univ.erase e,if endpoint l r a x=v then 1 else 0:=by
    apply sum_congr rfl
    intro x hx
    simp [endpoint,Function.update_of_ne (mem_erase.mp hx).1]
  rw [hh]
  simp only [endpoint,Function.update_self]
  split_ifs <;> push_cast <;> ring

omit [Fintype V] [DecidableEq E] in
theorem assigned_vertex_positive (l r:E→V) (a:E→Bool) (e:E):
    0<loads l r a (endpoint l r a e):=by
  unfold loads
  exact card_pos.mpr ⟨e,mem_filter.mpr ⟨mem_univ _,rfl⟩⟩

omit [Fintype V] in
theorem load_flip_to_left (l r:E→V) (a:E→Bool) (e:E) (ha:a e=false) (h:l e≠r e):
    loads l r (Function.update a e true) =
      transfer (loads l r a) (l e) (r e):=by
  classical
  have hp:=assigned_vertex_positive l r a e
  simp [endpoint,ha] at hp
  funext v
  have hh:=load_update l r a e true v
  simp only [if_true,endpoint,ha] at hh
  by_cases hv:v=l e
  · subst v
    simp [transfer,Ne.symm h] at hh ⊢
    omega
  · by_cases hv':v=r e
    · subst v
      simp [transfer,Ne.symm h,h] at hh ⊢
      omega
    · simp [transfer,Function.update_of_ne hv,Function.update_of_ne hv',Ne.symm hv,Ne.symm hv'] at *
      omega

def pendant (l r:E→V) (e:E):Prop :=
  l e≠r e ∧ ∀ f:E, f≠e→l f≠r e ∧ r f≠r e

omit [Fintype V] [DecidableEq E] in
theorem pendant_load (l r:E→V) (a:E→Bool) (e:E) (hp:pendant l r e) (ha:a e=false):
    loads l r a (r e)=1:=by
  rw [load_count_sum,sum_eq_single e]
  · simp [endpoint,ha]
  · intro f hf hfe
    have hh:=hp.2 f hfe
    simp [endpoint]
    split <;> simp [hh.1,hh.2]
  · simp

theorem pendant_flip_le (l r:E→V) (a:E→Bool) (e:E) (hp:pendant l r e):
    twiceCost (Fintype.card E) (loads l r (Function.update a e true))≤
      twiceCost (Fintype.card E) (loads l r a):=by
  classical
  cases he:a e with
  | true =>
    have hh:Function.update a e true=a:=by funext x; by_cases h:x=e <;> simp [Function.update,h,he]
    rw [hh]
  | false =>
    rw [load_flip_to_left l r a e he hp.1]
    have h1:=pendant_load l r a e hp he
    by_cases hz:loads l r a (l e)=0
    · exact le_of_eq (transfer_tie _ _ _ _ hp.1 (by omega) (by omega))
    · have hm:loads l r a (l e)+1≤Fintype.card E:=by
        have hcap:=loads_cap l r (Function.update a e true) (l e)
        rw [load_flip_to_left l r a e he hp.1] at hcap
        simpa [transfer] using hcap
      exact le_of_lt (transfer_strict _ _ _ _ hp.1 (by omega) hm (by omega))

def normalize (a:E→Bool) (P:Finset E):E→Bool := fun e=>if e∈P then true else a e

theorem normalize_pendants (l r:E→V) (a:E→Bool) (P:Finset E) (hP:∀ e∈P,pendant l r e):
    twiceCost (Fintype.card E) (loads l r (normalize a P))≤
      twiceCost (Fintype.card E) (loads l r a):=by
  classical
  induction P using Finset.induction_on with
  | empty=>
    have hh:normalize a (∅:Finset E)=a:=by funext x; simp [normalize]
    rw [hh]
  | insert e P he ih=>
    have hN:normalize a (insert e P)=Function.update (normalize a P) e true:=by
      funext x
      by_cases hx:x=e <;> simp [normalize,Function.update,hx]
    rw [hN]
    exact (pendant_flip_le l r _ e (hP e (mem_insert_self _ _))).trans
      (ih (fun f hf=>hP f (mem_insert_of_mem hf)))

section Literal
variable {t:ℕ} (a:ℕ) (b:Fin t→ℕ)

abbrev Leaves (a:ℕ) (b:Fin t→ℕ):=Sum (Fin a) (Σ i:Fin t,Fin (b i))
abbrev Edges (a:ℕ) (b:Fin t→ℕ):=Sum (Fin t) (Leaves a b)
abbrev Vertices (a:ℕ) (b:Fin t→ℕ):=GVertex t (Leaves a b)

def Gleft : Edges a b→Vertices a b
  | .inl _=>center
  | .inr (.inl _)=>center
  | .inr (.inr x)=>child x.1

def Gright : Edges a b→Vertices a b
  | .inl i=>child i
  | .inr x=>Sum.inr x

def Gassign (S:Finset (Fin t)):Edges a b→Bool
  | .inl i=>decide (i∈S)
  | .inr _=>true

theorem gadget_pendants (x:Leaves a b):pendant (Gleft a b) (Gright a b) (Sum.inr x):=by
  constructor
  · cases x with
    | inl i=>simp [Gleft,Gright,center]
    | inr i=>simp [Gleft,Gright,child]
  · intro f hf
    rcases f with (i|y)
    · simp [Gleft,Gright,center,child]
    · rcases y with (j|j) <;> simp [Gleft,Gright,center,child] at * <;> exact hf

theorem actual_gadget_loads (S:Finset (Fin t)):
    loads (Gleft a b) (Gright a b) (Gassign a b S)=gadgetLoads a b S (fun _=>0):=by
  classical
  funext v
  rw [load_count_sum,Fintype.sum_sum_type,Fintype.sum_sum_type]
  rcases v with (_|x)
  · rename_i v
    cases v with
    | none=>
      simp only [endpoint,Gleft,Gright,Gassign,center,child,gadgetLoads]
      have hh:(∑ i:Fin t,if (if decide (i∈S) then (Sum.inl none : Vertices a b)
          else Sum.inl (some i))=Sum.inl none then 1 else 0)=S.card:=by
        simp only [decide_eq_true_eq,ite_eq_left_iff,Sum.inl.injEq,Option.some_ne_none,imp_false]
        rw [←card_filter]
        have h:univ.filter (fun i:Fin t=>i∈S)=S:=by ext i; simp
        simp
      simp
      omega
    | some i=>
      simp only [endpoint,Gleft,Gright,Gassign,center,child,gadgetLoads]
      have hh:(∑ k:Fin t,if (if decide (k∈S) then (Sum.inl none : Vertices a b)
          else Sum.inl (some k))=Sum.inl (some i) then 1 else 0)=(if i∈S then 0 else 1):=by
        rw [sum_eq_single i]
        · by_cases hi:i∈S <;> simp [hi]
        · intro k hk hki
          by_cases h:k∈S <;> simp [h,hki]
        · simp
      rw [hh]
      simp
      have hcard:((univ:Finset (Σ k:Fin t,Fin (b k))).filter (fun x=>x.1=i)).card=b i:=by
        rw [←Fintype.card_subtype]
        let E : {x : (Σ k:Fin t,Fin (b k)) // x.1=i} ≃ Fin (b i) :=
          { toFun := fun x=>Fin.cast (congrArg b x.2) x.1.2
            invFun := fun x=>⟨⟨i,x⟩,rfl⟩
            left_inv := by rintro ⟨⟨k,x⟩,h⟩; cases h; rfl
            right_inv := by intro x; rfl }
        rw [Fintype.card_congr E,Fintype.card_fin]
      rw [hcard]
      omega
  · simp [endpoint,Gleft,Gright,Gassign,center,child,gadgetLoads]
    intro i
    split <;> simp

theorem actual_gadget_normalize (u:Edges a b→Bool):
    ∃ S:Finset (Fin t),
      twiceCost (Fintype.card (Edges a b)) (loads (Gleft a b) (Gright a b) (Gassign a b S))≤
      twiceCost (Fintype.card (Edges a b)) (loads (Gleft a b) (Gright a b) u):=by
  classical
  let P:Finset (Edges a b):=univ.filter fun e=>e.isRight
  let S:Finset (Fin t):=univ.filter fun i=>u (Sum.inl i)=true
  have hP:∀ e∈P,pendant (Gleft a b) (Gright a b) e:=by
    intro e he
    rcases e with i|x
    · simp [P] at he
    · exact gadget_pendants a b x
  have hh:normalize u P=Gassign a b S:=by
    funext e
    rcases e with i|x
    · cases h:u (Sum.inl i) <;> simp [normalize,P,Gassign,S,h]
    · simp [normalize,P,Gassign]
  exact ⟨S,hh ▸ normalize_pendants (Gleft a b) (Gright a b) u P hP⟩

theorem edge_count (a:ℕ) (b:Fin t→ℕ):
    Fintype.card (Edges a b)=t+a+∑ i:Fin t,b i:=by
  simp [Edges,Leaves,Fintype.card_sigma,add_assoc]

theorem actual_gadget_extremes (u:Edges a b→Bool)
    (hb:Monotone b) (hg:∀ j:ℕ,∀ h:j+1<t,b ⟨j+1,h⟩≤b ⟨j,by omega⟩+1):
    min (twiceCost (Fintype.card (Edges a b)) (loads (Gleft a b) (Gright a b) (Gassign a b ∅)))
      (twiceCost (Fintype.card (Edges a b)) (loads (Gleft a b) (Gright a b) (Gassign a b univ)))≤
      twiceCost (Fintype.card (Edges a b)) (loads (Gleft a b) (Gright a b) u):=by
  obtain ⟨S,hS⟩:=actual_gadget_normalize a b u
  rw [actual_gadget_loads] at hS
  rw [actual_gadget_loads,actual_gadget_loads]
  apply le_trans _ hS
  apply gadget_extremes _ _ _ _ _ hb hg
  · rw [edge_count]
    omega
  · intro i
    rw [edge_count]
    have hh:b i≤∑ i:Fin t,b i:=single_le_sum (fun _ _=>Nat.zero_le _) (mem_univ i)
    have ht:=i.isLt
    omega

/-- The endpoint-normalized star-of-stars graph has a cost-attaining choice
    among its two extremes, including literal pendant vertices and edges. -/
theorem actual_gadget_budget_iff (B:ℤ) (hb:Monotone b)
    (hg:∀ j:ℕ,∀ h:j+1<t,b ⟨j+1,h⟩≤b ⟨j,by omega⟩+1):
    (∃ σ:Vertices a b≃Fin (Fintype.card (Vertices a b)),twiceMSVC (Gleft a b) (Gright a b) σ≤B) ↔
    min (twiceCost (Fintype.card (Edges a b)) (loads (Gleft a b) (Gright a b) (Gassign a b ∅)))
      (twiceCost (Fintype.card (Edges a b)) (loads (Gleft a b) (Gright a b) (Gassign a b univ)))≤B:=by
  rw [msvc_histogram_equiv]
  constructor
  · rintro ⟨u,hu⟩
    exact (actual_gadget_extremes a b u hb hg).trans hu
  · intro h
    rcases min_le_iff.mp h with h0|h1
    · exact ⟨Gassign a b ∅,h0⟩
    · exact ⟨Gassign a b univ,h1⟩

end Literal
section Hub
variable {C:Type*} [Fintype C] [DecidableEq C] (R:ℕ)
abbrev HubV (V:Type*) (R:ℕ):=Sum (Option (Fin R)) V
abbrev HubE (E C:Type*) (R:ℕ):=Sum E (Sum C (Fin R))

def hub : HubV V R:=Sum.inl none
def hubLeaf (i:Fin R):HubV V R:=Sum.inl (some i)

def hubLeft (l:E→V):HubE E C R→HubV V R
  | .inl e=>Sum.inr (l e)
  | .inr _=>hub R

def hubRight (r:E→V) (root:C→V):HubE E C R→HubV V R
  | .inl e=>Sum.inr (r e)
  | .inr (.inl c)=>Sum.inr (root c)
  | .inr (.inr i)=>hubLeaf R i

def hubAssign (u:E→Bool):HubE E C R→Bool
  | .inl e=>u e
  | .inr _=>true

def incident (l r:E→V) (v:V):ℕ := (univ.filter fun e=>l e=v∨r e=v).card

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] [Fintype C] [DecidableEq C] in
theorem hub_leaf_pendant (l r:E→V) (root:C→V) (i:Fin R):
    pendant (hubLeft R l) (hubRight R r root) (Sum.inr (Sum.inr i)):=by
  constructor
  · simp [hubLeft,hubRight,hub,hubLeaf]
  · intro e he
    rcases e with e|x
    · simp [hubLeft,hubRight,hubLeaf]
    · rcases x with c|j
      · simp [hubLeft,hubRight,hub,hubLeaf]
      · simpa [hubLeft,hubRight,hub,hubLeaf] using he

omit [Fintype V] [DecidableEq E] [DecidableEq C] in
theorem hub_load_lower (l r:E→V) (root:C→V) (u:HubE E C R→Bool)
    (h:∀ i:Fin R,u (Sum.inr (Sum.inr i))=true):
    R≤loads (hubLeft R l) (hubRight R r root) u (hub R):=by
  rw [load_count_sum,Fintype.sum_sum_type,Fintype.sum_sum_type]
  simp only [endpoint,hubLeft,hubRight,h,if_true,hub]
  rw [sum_const,card_univ,Fintype.card_fin,nsmul_one]
  norm_cast
  omega

omit [Fintype V] [DecidableEq E] [DecidableEq C] in
theorem old_load_upper (l r:E→V) (root:C→V) (hroot:Function.Injective root)
    (u:HubE E C R→Bool) (v:V):
    loads (hubLeft R l) (hubRight R r root) u (Sum.inr v)≤ incident l r v+1:=by
  classical
  rw [load_count_sum,Fintype.sum_sum_type,Fintype.sum_sum_type]
  have h1:(∑ e:E,if endpoint (hubLeft R l) (hubRight R r root) u (Sum.inl e)=Sum.inr v then 1 else 0)
      ≤ incident l r v:=by
    unfold incident
    rw [card_filter]
    apply sum_le_sum
    intro e he
    by_cases hl:l e=v <;> by_cases hr:r e=v <;> by_cases hu:u (Sum.inl e)=true <;>
      simp [endpoint,hubLeft,hubRight,hl,hr,hu]
  have h2:(∑ c:C,if endpoint (hubLeft R l) (hubRight R r root) u (Sum.inr (Sum.inl c))=Sum.inr v then 1 else 0)≤1:=by
    by_cases hp:∃ c,root c=v
    · obtain ⟨c,hc⟩:=hp
      rw [sum_eq_single c]
      · split_ifs <;> omega
      · intro d hd hdc
        have hn:root d≠v:=fun h=>hdc (hroot (h.trans hc.symm))
        simp [endpoint,hubLeft,hubRight,hub]
        split <;> simp [hn]
      · simp
    · push Not at hp
      have hh:∀ c:C, (if endpoint (hubLeft R l) (hubRight R r root) u (Sum.inr (Sum.inl c))=Sum.inr v then 1 else 0)=0:=by
        intro c
        simp [endpoint,hubLeft,hubRight,hub]
        split <;> simp [hp]
      simp [hh]
  have h3:(∑ i:Fin R,if endpoint (hubLeft R l) (hubRight R r root) u (Sum.inr (Sum.inr i))=Sum.inr v then 1 else 0)=0:=by
    apply sum_eq_zero
    intro i hi
    simp [endpoint,hubLeft,hubRight,hub,hubLeaf]
    split <;> simp
  rw [h3]
  omega

theorem hub_connector_le (l r:E→V) (root:C→V) (hroot:Function.Injective root)
    (u:HubE E C R→Bool) (h:∀ i:Fin R,u (Sum.inr (Sum.inr i))=true)
    (hR:∀ v,incident l r v+2≤R) (c:C):
    twiceCost (Fintype.card (HubE E C R))
      (loads (hubLeft R l) (hubRight R r root) (Function.update u (Sum.inr (Sum.inl c)) true))≤
    twiceCost (Fintype.card (HubE E C R)) (loads (hubLeft R l) (hubRight R r root) u):=by
  classical
  let e:HubE E C R:=Sum.inr (Sum.inl c)
  cases heu:u e with
  | true =>
    have hh:Function.update u e true=u:=by funext x; by_cases h:x=e <;> simp [Function.update,h,heu]
    rw [hh]
  | false =>
    have hd:hubLeft R l e≠hubRight R r root e:=by simp [e,hubLeft,hubRight,hub]
    rw [load_flip_to_left _ _ u e heu hd]
    have hv:=assigned_vertex_positive (hubLeft R l) (hubRight R r root) u e
    simp [endpoint,heu] at hv
    have hL:loads (hubLeft R l) (hubRight R r root) u (hubLeft R l e)=
        loads (hubLeft R l) (hubRight R r root) u (hub R):=rfl
    have hR':loads (hubLeft R l) (hubRight R r root) u (hubRight R r root e)=
        loads (hubLeft R l) (hubRight R r root) u (Sum.inr (root c)):=rfl
    have hhub:=hub_load_lower R l r root u h
    have hold:=old_load_upper R l r root hroot u (root c)
    have hmax:=hR (root c)
    have hcap:=loads_cap (hubLeft R l) (hubRight R r root) (Function.update u e true) (hubLeft R l e)
    rw [load_flip_to_left _ _ u e heu hd] at hcap
    have hcap':loads (hubLeft R l) (hubRight R r root) u (hubLeft R l e)+1≤Fintype.card (HubE E C R):=by simpa [transfer] using hcap
    exact le_of_lt (transfer_strict _ _ _ _ hd hv hcap' (by omega))

theorem hub_normalize_connectors (l r:E→V) (root:C→V) (hroot:Function.Injective root)
    (u:HubE E C R→Bool) (h:∀ i:Fin R,u (Sum.inr (Sum.inr i))=true)
    (hR:∀ v,incident l r v+2≤R) (P:Finset C):
    twiceCost (Fintype.card (HubE E C R))
      (loads (hubLeft R l) (hubRight R r root)
        (normalize u (P.map (Function.Embedding.inl.trans Function.Embedding.inr))))≤
    twiceCost (Fintype.card (HubE E C R)) (loads (hubLeft R l) (hubRight R r root) u):=by
  classical
  induction P using Finset.induction_on with
  | empty=>
    have hh:normalize u ((∅:Finset C).map (Function.Embedding.inl.trans Function.Embedding.inr))=u:=by funext x; simp [normalize]
    rw [hh]
  | insert c P hc ih=>
    let u':=normalize u (P.map (Function.Embedding.inl.trans Function.Embedding.inr))
    have hh:normalize u ((insert c P).map (Function.Embedding.inl.trans Function.Embedding.inr))=
      Function.update u' (Sum.inr (Sum.inl c)) true:=by
      funext x
      by_cases hx:x=Sum.inr (Sum.inl c) <;> simp [u',normalize,Function.update,hx,map_insert]
    have hu':∀ i:Fin R,u' (Sum.inr (Sum.inr i))=true:=by intro i; simp [u',normalize,h]
    rw [hh]
    exact (hub_connector_le R l r root hroot u' hu' hR c).trans ih

theorem hub_all_normalize (l r:E→V) (root:C→V) (hroot:Function.Injective root)
    (u:HubE E C R→Bool) (hR:∀ v,incident l r v+2≤R):
    twiceCost (Fintype.card (HubE E C R))
      (loads (hubLeft R l) (hubRight R r root) (hubAssign R (fun e=>u (Sum.inl e))))≤
    twiceCost (Fintype.card (HubE E C R)) (loads (hubLeft R l) (hubRight R r root) u):=by
  classical
  let L:Finset (HubE E C R):=(univ:Finset (Fin R)).map (Function.Embedding.inr.trans Function.Embedding.inr)
  let u':=normalize u L
  have hpend:∀ e∈L,pendant (hubLeft R l) (hubRight R r root) e:=by
    intro e he
    obtain ⟨i,_,rfl⟩:=mem_map.mp he
    exact hub_leaf_pendant R l r root i
  have hl:∀ i:Fin R,u' (Sum.inr (Sum.inr i))=true:=by intro i; simp [u',normalize,L]
  have h1:=normalize_pendants (hubLeft R l) (hubRight R r root) u L hpend
  have h2:=hub_normalize_connectors R l r root hroot u' hl hR univ
  have hh:normalize u' ((univ:Finset C).map (Function.Embedding.inl.trans Function.Embedding.inr))=
      hubAssign R (C:=C) (fun e=>u (Sum.inl e)):=by
    funext e
    rcases e with e|x
    · simp [normalize,u',L,hubAssign]
    · rcases x with c|i
      · simp [normalize,u',hubAssign]
      · simp [normalize,u',L,hubAssign]
  rw [hh] at h2
  exact h2.trans h1

omit [Fintype V] [DecidableEq E] [DecidableEq C] in
theorem hub_normalized_load (l r:E→V) (root:C→V) (u:E→Bool):
    (loads (hubLeft R l) (hubRight R r root) (hubAssign R u) (hub R)=R+Fintype.card C) ∧
    (∀ i:Fin R,loads (hubLeft R l) (hubRight R r root) (hubAssign R u) (hubLeaf R i)=0) ∧
    (∀ v:V,loads (hubLeft R l) (hubRight R r root) (hubAssign R u) (Sum.inr v)=loads l r u v):=by
  classical
  constructor
  · rw [load_count_sum,Fintype.sum_sum_type,Fintype.sum_sum_type]
    have h0:(∑ e:E,if endpoint (hubLeft R l) (hubRight R r root) (hubAssign R u) (Sum.inl e)=hub R then 1 else 0)=0:=by
      apply sum_eq_zero
      intro e he
      simp [endpoint,hubLeft,hubRight,hub,hubAssign]
      split <;> simp
    rw [h0]
    simp [endpoint,hubLeft,hub,hubAssign,add_comm]
  · constructor
    · intro i
      rw [load_count_sum,Fintype.sum_sum_type,Fintype.sum_sum_type]
      simp [endpoint,hubLeft,hubRight,hubLeaf,hubAssign,hub]
      intro e
      split <;> simp
    · intro v
      rw [load_count_sum,load_count_sum,Fintype.sum_sum_type,Fintype.sum_sum_type]
      simp [endpoint,hubLeft,hubRight,hubAssign,hub]
      rw [card_filter]
      apply sum_congr rfl
      intro e he
      split <;> simp

omit [DecidableEq E] [DecidableEq C] in
theorem hub_hist (l r:E→V) (root:C→V) (u:E→Bool) (j:ℕ) (hj:0<j):
    hist (loads (hubLeft R l) (hubRight R r root) (hubAssign R u)) j=
      hist (loads l r u) j+if j≤R+Fintype.card C then 1 else 0:=by
  obtain ⟨hh,hl,hv⟩:=hub_normalized_load R l r root u
  rw [hist_sum,hist_sum,Fintype.sum_sum_type,Fintype.sum_option]
  simp only [hub,hubLeaf] at hh hl
  simp [hh,hl,hv,show ¬j≤0 by omega,add_comm]

omit [DecidableEq E] in
theorem load_sum_total (l r:E→V) (u:E→Bool):
    ∑ v:V,(loads l r u v:ℤ)=Fintype.card E:=by
  classical
  unfold loads
  simp_rw [←sum_boole]
  rw [sum_comm]
  have hh:∀ e:E,(∑ v:V,if endpoint l r u e=v then (1:ℤ) else 0)=1:=by
    intro e
    simp
  simp [hh]

omit [DecidableEq V] in
theorem layer_sum (M:ℕ) (a:V→ℕ) (hM:∀ v,a v≤M):
    ∑ j∈range M,hist a (j+1)=∑ v:V,(a v:ℤ):=by
  simp_rw [hist_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro v hv
  rw [sum_boole]
  have hh:(range M).filter (fun j=>j+1≤a v)=range (a v):=by
    ext j
    simp only [mem_filter,mem_range]
    have h:=hM v
    omega
  rw [hh,card_range]

omit [DecidableEq V] in
theorem cost_extend (M N:ℕ) (a:V→ℕ) (hM:∀ v,a v≤M) (hMN:M≤N):
    twiceCost N a=twiceCost M a:=by
  unfold twiceCost
  symm
  apply sum_subset (range_mono hMN)
  intro j hjN hjM
  have hj:M≤j:=by simpa using hjM
  have hh:hist a (j+1)=0:=by
    unfold hist
    have he:(univ.filter fun v=>j+1≤a v)=∅:=by
      ext v
      simp
      have h:=hM v
      omega
    rw [he,card_empty]
    rfl
  rw [hh,zero_mul]

omit [Fintype V] [DecidableEq E] in
theorem load_le_incident (l r:E→V) (u:E→Bool) (v:V):
    loads l r u v≤ incident l r v:=by
  unfold loads incident
  apply card_le_card
  intro e he
  simp only [mem_filter,mem_univ,true_and] at *
  unfold endpoint at he
  split at he
  · exact Or.inl he
  · exact Or.inr he

omit [DecidableEq E] [DecidableEq C] in
theorem hub_exact_cost_offset (l r:E→V) (root:C→V) (u:E→Bool)
    (hR:∀ v,incident l r v+2≤R):
    twiceCost (Fintype.card (HubE E C R))
      (loads (hubLeft R l) (hubRight R r root) (hubAssign R u))=
    twiceCost (Fintype.card E) (loads l r u)+2*((R+Fintype.card C:ℕ):ℤ)+2*(Fintype.card E:ℤ):=by
  let H:=R+Fintype.card C
  let M:=Fintype.card E
  let N:=Fintype.card (HubE E C R)
  have hN:N=M+H:=by simp [N,M,H,add_comm]
  have hcap:∀ v,loads l r u v≤H:=by
    intro v
    have h1:=load_le_incident l r u v
    have h2:=hR v
    omega
  have heq:twiceCost N (loads (hubLeft R l) (hubRight R r root) (hubAssign R u))=
      twiceCost N (loads l r u)+2*(∑ j∈range H,hist (loads l r u) (j+1))+2*(H:ℤ):=by
    unfold twiceCost
    have hh:∀ j:ℕ,hist (loads (hubLeft R l) (hubRight R r root) (hubAssign R u)) (j+1)=
      hist (loads l r u) (j+1)+if j<H then 1 else 0:=by
      intro j
      rw [hub_hist R l r root u (j+1) (by omega)]
      congr 1
    simp_rw [hh]
    have hpoint:∀ j:ℕ,(hist (loads l r u) (j+1)+if j<H then 1 else 0)*
        (hist (loads l r u) (j+1)+(if j<H then 1 else 0)+1)=
        hist (loads l r u) (j+1)*(hist (loads l r u) (j+1)+1)+
        (if j<H then 2*hist (loads l r u) (j+1)+2 else 0):=by
      intro j
      split_ifs <;> ring
    simp_rw [hpoint,sum_add_distrib]
    rw [←sum_filter]
    have hf:(range N).filter (fun j=>j<H)=range H:=by
      ext j
      simp only [mem_filter,mem_range]
      omega
    rw [hf,sum_add_distrib,←mul_sum,sum_const,card_range,nsmul_eq_mul]
    ring
  rw [heq,cost_extend M N (loads l r u) (loads_cap l r u) (by omega),layer_sum H (loads l r u) hcap,load_sum_total]
  unfold H
  ring

/-- Exact budget shift for attaching a dominating hub to distinct roots of
    arbitrary finite graphs. -/
theorem hub_budget_iff (l r:E→V) (root:C→V) (hroot:Function.Injective root)
    (hR:∀ v,incident l r v+2≤R) (B:ℤ):
    (∃ σ:HubV V R≃Fin (Fintype.card (HubV V R)),
      twiceMSVC (hubLeft R l) (hubRight R r root) σ≤
        B+2*((R+Fintype.card C:ℕ):ℤ)+2*(Fintype.card E:ℤ)) ↔
    ∃ σ:V≃Fin (Fintype.card V),twiceMSVC l r σ≤B:=by
  rw [msvc_histogram_equiv,msvc_histogram_equiv]
  constructor
  · rintro ⟨u,hu⟩
    have hh:=hub_all_normalize R l r root hroot u hR
    rw [hub_exact_cost_offset R l r root _ hR] at hh
    exact ⟨fun e=>u (Sum.inl e),by linarith only [hh,hu]⟩
  · rintro ⟨u,hu⟩
    refine ⟨hubAssign R u,?_⟩
    rw [hub_exact_cost_offset R l r root u hR]
    linarith only [hu]

end Hub

def vertexCover (l r:E→V) (K:Finset V):Prop:=∀ e:E,l e∈K∨r e∈K

omit [Fintype V] [Fintype E] [DecidableEq E] in
/-- A supplied cover with two distinct private leaves per center is the unique
    minimum vertex cover. Leaf sets across centers are disjoint. -/
theorem unique_cover_private_pairs (l r:E→V) (P K:Finset V)
    (_hP:vertexCover l r P) (hK:vertexCover l r K)
    (leaf:P×Fin 2→V)
    (hinj:Function.Injective leaf)
    (hout:∀ v:P,∀ i:Fin 2,leaf (v,i)∉P)
    (hadj:∀ v:P,∀ i:Fin 2,∃ e:E,(l e=v.1 ∧ r e=leaf (v,i))∨(r e=v.1 ∧ l e=leaf (v,i))):
    K.card≥P.card ∧ (K.card=P.card→K=P):=by
  classical
  let Q:Finset P:=univ.filter fun v:P=>v.1∉K
  have hQ:Q.card=(P\ K).card:=by
    have hh:Q.map (Function.Embedding.subtype (fun v=>v∈P))=P\ K:=by
      ext v
      simp only [Q,mem_map,mem_filter,mem_univ,true_and,mem_sdiff]
      constructor
      · rintro ⟨x,hx,rfl⟩
        exact ⟨x.2,hx⟩
      · rintro ⟨hv,hvk⟩
        exact ⟨⟨v,hv⟩,hvk,rfl⟩
    have hc:=congrArg Finset.card hh
    rwa [card_map] at hc
  have hs:(Q.product (univ:Finset (Fin 2))).image leaf⊆K\ P:=by
    intro x hx
    obtain ⟨⟨v,i⟩,hv,rfl⟩:=mem_image.mp hx
    have hvi:v.1∉K:=(mem_filter.mp (mem_product.mp hv).1).2
    have hh:leaf (v,i)∈K:=by
      obtain ⟨e,he⟩:=hadj v i
      rcases he with ⟨he1,he2⟩|⟨he1,he2⟩
      · have hh:=hK e
        rw [he1,he2] at hh
        exact hh.resolve_left hvi
      · have hh:=hK e
        rw [he1,he2] at hh
        exact hh.resolve_right hvi
    exact mem_sdiff.mpr ⟨hh,hout v i⟩
  have hc:=card_le_card hs
  rw [card_image_of_injective _ hinj] at hc
  change (Q ×ˢ (univ:Finset (Fin 2))).card ≤ (K\ P).card at hc
  rw [card_product,card_univ,Fintype.card_fin,hQ] at hc
  have hp:=card_sdiff_add_card_inter P K
  have hk:=card_sdiff_add_card_inter K P
  rw [inter_comm K P] at hk
  constructor
  · omega
  · intro h
    have hh:(P\ K).card=0:=by omega
    have hs:P⊆K:=by
      intro v hv
      by_contra hn
      have hmem:v∈P\ K:=mem_sdiff.mpr ⟨hv,hn⟩
      have hh':0<(P\ K).card:=card_pos.mpr ⟨v,hmem⟩
      omega
    exact (eq_of_subset_of_card_le hs (by omega)).symm

end MSVCGraph

#print axioms MSVCGraph.load_count_sum
#print axioms MSVCGraph.load_update
#print axioms MSVCGraph.assigned_vertex_positive
#print axioms MSVCGraph.load_flip_to_left
#print axioms MSVCGraph.pendant_load
#print axioms MSVCGraph.pendant_flip_le
#print axioms MSVCGraph.normalize_pendants
#print axioms MSVCGraph.gadget_pendants
#print axioms MSVCGraph.actual_gadget_loads
#print axioms MSVCGraph.actual_gadget_normalize
#print axioms MSVCGraph.edge_count
#print axioms MSVCGraph.actual_gadget_extremes
#print axioms MSVCGraph.actual_gadget_budget_iff
#print axioms MSVCGraph.hub_leaf_pendant
#print axioms MSVCGraph.hub_load_lower
#print axioms MSVCGraph.old_load_upper
#print axioms MSVCGraph.hub_connector_le
#print axioms MSVCGraph.hub_normalize_connectors
#print axioms MSVCGraph.hub_all_normalize
#print axioms MSVCGraph.hub_normalized_load
#print axioms MSVCGraph.hub_hist
#print axioms MSVCGraph.load_sum_total
#print axioms MSVCGraph.layer_sum
#print axioms MSVCGraph.cost_extend
#print axioms MSVCGraph.load_le_incident
#print axioms MSVCGraph.hub_exact_cost_offset
#print axioms MSVCGraph.hub_budget_iff
#print axioms MSVCGraph.unique_cover_private_pairs
