import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Sort
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Prod.Lex
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Tactic

open scoped BigOperators
open Finset
namespace MSVC
variable {V : Type*} [Fintype V] [DecidableEq V]

def hist (a:V→ℕ) (j:ℕ):ℤ := ((univ.filter fun v=>j≤a v).card:ℤ)

def transfer (a:V→ℕ) (u v:V):V→ℕ := Function.update (Function.update a v (a v-1)) u (a u+1)

def twiceCost (M:ℕ) (a:V→ℕ):ℤ := ∑ j∈range M, hist a (j+1)*(hist a (j+1)+1)

omit [DecidableEq V] in
theorem hist_sum (a:V→ℕ) (j:ℕ):hist a j=∑ v:V,if j≤a v then (1:ℤ) else 0 := by
  unfold hist
  rw [sum_boole]

theorem hist_update (a:V→ℕ) (u:V) (b j:ℕ):
    hist (Function.update a u b) j=hist a j+(if j≤b then 1 else 0)-(if j≤a u then 1 else 0):=by
  classical
  rw [hist_sum,hist_sum,←sum_erase_add _ _ (mem_univ u),←sum_erase_add _ _ (mem_univ u)]
  have hh:(∑ v∈univ.erase u,if j≤Function.update a u b v then (1:ℤ) else 0)=
      ∑ v∈univ.erase u,if j≤a v then (1:ℤ) else 0:=by
    apply sum_congr rfl
    intro v hv
    rw [Function.update_of_ne (mem_erase.mp hv).1]
  rw [hh,Function.update_self]
  ring

theorem hist_transfer (a:V→ℕ) (u v:V) (huv:u≠v) (hv:0<a v) (j:ℕ) :
    hist (transfer a u v) j=hist a j+(if j=a u+1 then 1 else 0)-(if j=a v then 1 else 0):=by
  unfold transfer
  rw [hist_update,hist_update,Function.update_of_ne huv]
  split_ifs <;> omega

theorem hist_lower_gap (a:V→ℕ) (u v:V) (huv:u≠v) (h: a v≤a u):
    hist a (a u+1)+2≤hist a (a v):=by
  classical
  unfold hist
  have hs: insert u (insert v (univ.filter fun w=>a u+1≤a w)) ⊆ univ.filter (fun w=>a v≤a w):=by
    intro w hw
    simp only [mem_insert,mem_filter,mem_univ,true_and] at *
    rcases hw with rfl|rfl|hw
    · exact h
    · exact le_rfl
    · omega
  have hc:=card_le_card hs
  have hv:v∉univ.filter (fun w=>a u+1≤a w):=by simp; omega
  have hu:u∉insert v (univ.filter (fun w=>a u+1≤a w)):=by simp [huv]
  rw [card_insert_of_notMem hu,card_insert_of_notMem hv] at hc
  exact_mod_cast hc

theorem transfer_cost (M:ℕ) (a:V→ℕ) (u v:V) (huv:u≠v) (hv:0<a v)
    (hM1:a u+1≤M) (hM2:a v≤M) (hne:a u+1≠a v):
    twiceCost M (transfer a u v)-twiceCost M a=2*(hist a (a u+1)+1-hist a (a v)):=by
  classical
  unfold twiceCost
  rw [←sum_sub_distrib]
  have hh:∀ j∈range M,
    hist (transfer a u v) (j+1)*(hist (transfer a u v) (j+1)+1)-hist a (j+1)*(hist a (j+1)+1)=
    (if j=a u then 2*(hist a (a u+1)+1) else 0)-(if j=a v-1 then 2*hist a (a v) else 0):=by
    intro j hj
    rw [hist_transfer a u v huv hv]
    have h1:j+1=a u+1 ↔ j=a u:=by omega
    have h2:j+1=a v ↔ j=a v-1:=by omega
    rw [if_congr h1 rfl rfl,if_congr h2 rfl rfl]
    by_cases hu:j=a u
    · subst j
      have hn:a u≠a v-1:=by omega
      simp [hn]
      ring
    · by_cases hV:j=a v-1
      · subst j
        rw [show a v-1+1=a v by omega]
        simp [hu]
        ring
      · simp [hu,hV]
  rw [sum_congr rfl hh,sum_sub_distrib]
  have hu:a u∈range M:=mem_range.mpr (by omega)
  have hv':a v-1∈range M:=mem_range.mpr (by omega)
  simp [hu,hv']
  ring

theorem transfer_strict (M:ℕ) (a:V→ℕ) (u v:V) (huv:u≠v) (hv:0<a v)
    (hM:a u+1≤M) (ha:a v≤a u):
    twiceCost M (transfer a u v)<twiceCost M a:=by
  have h:=transfer_cost M a u v huv hv hM (by omega) (by omega)
  have hh:=hist_lower_gap a u v huv ha
  linarith

theorem transfer_tie (M:ℕ) (a:V→ℕ) (u v:V) (huv:u≠v) (hv:0<a v)
    (ha:a u+1=a v):
    twiceCost M (transfer a u v)=twiceCost M a:=by
  unfold twiceCost
  simp [hist_transfer a u v huv hv,ha]

theorem transfer_reverse (M:ℕ) (a:V→ℕ) (u v:V) (huv:u≠v) (hv:0<a v)
    (hM:a v≤M) (ha:a u+1<a v):
    twiceCost M a<twiceCost M (transfer a u v):=by
  let b:=transfer a u v
  have hbU:b u=a u+1:=by simp [b,transfer]
  have hbV:b v=a v-1:=by simp [b,transfer,Function.update_of_ne (Ne.symm huv)]
  have he:transfer b v u=a:=by
    funext x
    by_cases hx:x=u
    · subst x
      simp [transfer,hbU,Function.update_of_ne huv]
    · by_cases hy:x=v
      · subst x
        simp [transfer,hbV,show a v-1+1=a v by omega]
      · simp [transfer,b,Function.update_of_ne hx,Function.update_of_ne hy]
  have h:=transfer_strict M b v u (Ne.symm huv) (by omega) (by omega) (by omega)
  rw [he] at h
  exact h

theorem strictMono_nat_lower {k:ℕ} (f:Fin k→ℕ) (hf:StrictMono f) (i:Fin k): i.val≤f i:=by
  have h:∀ j:ℕ,∀ hj:j<k,j≤f ⟨j,hj⟩:=by
    intro j
    induction j with
    | zero=>intro; omega
    | succ j ih=>
      intro hj
      have hh:j<k:=by omega
      have hlt:f ⟨j,hh⟩<f ⟨j+1,hj⟩:=hf (by change j<j+1; omega)
      have hl:=ih hh
      omega
  exact h i.val i.isLt

theorem sum_positions_lower {n:ℕ} (S:Finset (Fin n)):
    (S.card:ℤ)*(S.card+1)≤2*∑ i∈S,(i.val+1:ℕ):=by
  classical
  let f:=S.orderIsoOfFin rfl
  have hf:StrictMono (fun i:Fin S.card=>(f i).1.val):=by
    intro i j hij
    exact f.strictMono hij
  have hh:(∑ i∈S,(i.val+1:ℕ))=∑ i:Fin S.card,((f i).1.val+1):=by
    rw [←sum_attach]
    exact (Equiv.sum_comp f.toEquiv (fun x:S=>x.1.val+1)).symm
  rw [hh]
  have hle:(∑ i:Fin S.card,(i.val+1))≤∑ i:Fin S.card,((f i).1.val+1):=
    sum_le_sum fun i _=>Nat.succ_le_succ (strictMono_nat_lower _ hf i)
  have htri:2*(∑ i:Fin S.card,(i.val+1))=S.card*(S.card+1):=by
    rw [Fin.sum_univ_eq_sum_range (fun j:ℕ=>j+1)]
    simp only [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,mul_one]
    have hs:=sum_range_id_mul_two S.card
    cases h:S.card with
    | zero=>simp
    | succ k=>rw [h] at hs; simp at hs; nlinarith only [hs]
  exact_mod_cast (show S.card*(S.card+1)≤2*∑ i:Fin S.card,((f i).1.val+1) from htri ▸ Nat.mul_le_mul_left 2 hle)

theorem sum_positions_prefix {n:ℕ} (S:Finset (Fin n)) (hp:∀ i j:Fin n,i≤j→j∈S→i∈S):
    (S.card:ℤ)*(S.card+1)=2*(∑ i∈S,(i.val+1):ℕ):=by
  classical
  have hs:S.map Fin.valEmbedding=range S.card:=by
    apply eq_of_subset_of_card_le
    · intro x hx
      obtain ⟨i,hi,rfl⟩:=mem_map.mp hx
      have hc: Iic i⊆S:=by
        intro j hj
        exact hp j i (mem_Iic.mp hj) hi
      have hh:=card_le_card hc
      rw [Fin.card_Iic] at hh
      exact mem_range.mpr (show i.val<S.card by omega)
    · simp
  have hsum:(∑ i∈S,(i.val+1):ℕ)=∑ j∈range S.card,(j+1:ℕ):=by
    have hh:=sum_map S Fin.valEmbedding (fun j:ℕ=>j+1)
    rw [hs] at hh
    simpa using hh.symm
  rw [hsum]
  have hN : S.card*(S.card+1)=2*(∑ j∈range S.card,(j+1:ℕ)):=by
    simp only [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,mul_one]
    have h:=sum_range_id_mul_two S.card
    cases hh:S.card with
    | zero=>simp
    | succ k=>rw [hh] at h; simp at h; nlinarith only [h]
  exact_mod_cast hN

def position (σ:V≃Fin (Fintype.card V)) (v:V):ℕ := (σ v).val+1

def twiceWeighted (a:V→ℕ) (σ:V≃Fin (Fintype.card V)):ℤ :=
  2*∑ v:V,(position σ v:ℤ)*(a v:ℤ)

omit [DecidableEq V] in
theorem sorted_order_exists (a:V→ℕ):
    ∃ σ:V≃Fin (Fintype.card V),∀ u v,σ u≤σ v→a v≤a u:=by
  classical
  let e:=Fintype.equivFin V
  let f:V→(OrderDual ℕ ×ₗ Fin (Fintype.card V)):=fun v=>toLex (a v,e v)
  have hi:Function.Injective f:=by
    intro x y h
    exact e.injective (congrArg (fun z=> (ofLex z).2) h)
  letI : LinearOrder V:=LinearOrder.lift' f hi
  let q:=Fintype.orderIsoFinOfCardEq V rfl
  refine ⟨q.symm.toEquiv,?_⟩
  intro u v huv
  have h:u≤v:=q.symm.le_iff_le.mp huv
  change f u≤f v at h
  have hh:=Prod.Lex.toLex_le_toLex.mp h
  rcases hh with hh|⟨hh,_⟩
  · exact le_of_lt hh
  · exact le_of_eq hh.symm

omit [DecidableEq V] in
theorem weight_layers (M:ℕ) (a:V→ℕ) (σ:V≃Fin (Fintype.card V)) (hM:∀ v,a v≤M):
    twiceWeighted a σ=∑ j∈range M,2*(∑ v∈univ.filter (fun v=>j+1≤a v),(position σ v:ℤ)):=by
  classical
  unfold twiceWeighted
  simp only [sum_filter,←mul_sum]
  congr 1
  rw [sum_comm]
  apply sum_congr rfl
  intro v hv
  rw [←sum_filter]
  have h:(range M).filter (fun j=>j+1≤a v)=range (a v):=by
    ext j
    simp only [mem_filter,mem_range]
    have hh:=hM v
    omega
  rw [h,sum_const,card_range,nsmul_eq_mul]
  ring

omit [DecidableEq V] in
theorem layer_pos_lower (a:V→ℕ) (σ:V≃Fin (Fintype.card V)) (j:ℕ):
    hist a j*(hist a j+1)≤2*∑ v∈univ.filter (fun v=>j≤a v),(position σ v:ℤ):=by
  classical
  let S:Finset (Fin (Fintype.card V)):=(univ.filter fun v=>j≤a v).map σ.toEmbedding
  have hc:(S.card:ℤ)=hist a j:=by simp [S,hist]
  have hs:(∑ i∈S,(i.val+1):ℕ)=(∑ v∈univ.filter (fun v=>j≤a v),position σ v):=by
    simp [S,sum_map,position]
  have hh:=sum_positions_lower S
  rw [hc,hs] at hh
  exact_mod_cast hh

omit [DecidableEq V] in
theorem layer_pos_eq (a:V→ℕ) (σ:V≃Fin (Fintype.card V)) (j:ℕ)
    (hsort:∀ u v,σ u≤σ v→a v≤a u):
    hist a j*(hist a j+1)=2*∑ v∈univ.filter (fun v=>j≤a v),(position σ v:ℤ):=by
  classical
  let S:Finset (Fin (Fintype.card V)):=(univ.filter fun v=>j≤a v).map σ.toEmbedding
  have hc:(S.card:ℤ)=hist a j:=by simp [S,hist]
  have hs:(∑ i∈S,(i.val+1):ℕ)=(∑ v∈univ.filter (fun v=>j≤a v),position σ v):=by
    simp [S,sum_map,position]
  have hp:∀ i k:Fin (Fintype.card V), i≤k→k∈S→i∈S:=by
    intro i k hik hk
    obtain ⟨v,hv,he⟩:=mem_map.mp hk
    have h:σ.symm i∈univ.filter (fun v=>j≤a v):=by
      apply mem_filter.mpr
      refine ⟨mem_univ _,?_⟩
      apply (mem_filter.mp hv).2.trans
      apply hsort
      rw [σ.apply_symm_apply,show σ v=k from he]
      exact hik
    exact mem_map.mpr ⟨σ.symm i,h,σ.apply_symm_apply i⟩
  have hh:=sum_positions_prefix S hp
  rw [hc,hs] at hh
  exact_mod_cast hh

omit [DecidableEq V] in
theorem twiceCost_le_weighted (M:ℕ) (a:V→ℕ) (σ:V≃Fin (Fintype.card V)) (hM:∀ v,a v≤M):
    twiceCost M a≤twiceWeighted a σ:=by
  rw [weight_layers M a σ hM]
  exact sum_le_sum fun j _=>layer_pos_lower a σ (j+1)

omit [DecidableEq V] in
theorem twiceCost_attained (M:ℕ) (a:V→ℕ) (hM:∀ v,a v≤M):
    ∃ σ,twiceCost M a=twiceWeighted a σ:=by
  obtain ⟨σ,hs⟩:=sorted_order_exists a
  refine ⟨σ,?_⟩
  rw [weight_layers M a σ hM]
  exact sum_congr rfl fun j _=>layer_pos_eq a σ (j+1) hs

section Graph
variable {E:Type*} [Fintype E]

def endpoint (left right:E→V) (s:E→Bool) (e:E):V := if s e then left e else right e

def loads (left right:E→V) (s:E→Bool) (v:V):ℕ := (univ.filter fun e=>endpoint left right s e=v).card

def twiceMSVC (left right:E→V) (σ:V≃Fin (Fintype.card V)):ℤ :=
  2*∑ e:E,(min (position σ (left e)) (position σ (right e)):ℕ)

def earlierAssign (left right:E→V) (σ:V≃Fin (Fintype.card V)):E→Bool :=
  fun e=>decide (position σ (left e)≤position σ (right e))

omit [Fintype V] in
theorem loads_cap (left right:E→V) (s:E→Bool) (v:V):loads left right s v≤Fintype.card E:=card_le_univ _

theorem weighted_assignment (left right:E→V) (s:E→Bool) (σ:V≃Fin (Fintype.card V)):
    twiceWeighted (loads left right s) σ=2*∑ e:E,(position σ (endpoint left right s e):ℤ):=by
  classical
  unfold twiceWeighted loads
  congr 1
  rw [←sum_fiberwise univ (endpoint left right s)]
  apply sum_congr rfl
  intro v hv
  rw [sum_congr rfl (fun e he=>show (position σ (endpoint left right s e):ℤ)=position σ v from by rw [(mem_filter.mp he).2])]
  rw [sum_const,nsmul_eq_mul]
  ring

theorem msvc_le_assignment (left right:E→V) (s:E→Bool) (σ:V≃Fin (Fintype.card V)):
    twiceMSVC left right σ≤twiceWeighted (loads left right s) σ:=by
  rw [weighted_assignment]
  unfold twiceMSVC
  push_cast
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  apply sum_le_sum
  intro e he
  unfold endpoint
  split <;> simp

theorem earlier_assignment_exact (left right:E→V) (σ:V≃Fin (Fintype.card V)):
    twiceWeighted (loads left right (earlierAssign left right σ)) σ=twiceMSVC left right σ:=by
  rw [weighted_assignment]
  unfold twiceMSVC
  push_cast
  congr 1
  apply sum_congr rfl
  intro e he
  unfold endpoint earlierAssign
  by_cases h:position σ (left e)≤position σ (right e)
  · simp [h]
  · simp [h]
    omega

/-- Exact finite MSVC endpoint-assignment histogram reformulation for all
    edge-indexed graphs, including simple graphs and multigraphs. -/
theorem msvc_histogram_equiv (left right:E→V) (B:ℤ):
    (∃ σ:V≃Fin (Fintype.card V),twiceMSVC left right σ≤B) ↔
      ∃ s:E→Bool,twiceCost (Fintype.card E) (loads left right s)≤B:=by
  constructor
  · rintro ⟨σ,hσ⟩
    let s:=earlierAssign left right σ
    refine ⟨s,?_⟩
    have h:=twiceCost_le_weighted (Fintype.card E) (loads left right s) σ (loads_cap left right s)
    rw [earlier_assignment_exact] at h
    exact h.trans hσ
  · rintro ⟨s,hs⟩
    obtain ⟨σ,hσ⟩:=twiceCost_attained (Fintype.card E) (loads left right s) (loads_cap left right s)
    exact ⟨σ,(msvc_le_assignment left right s σ).trans (hσ.symm ▸ hs)⟩

end Graph
section Gadget
variable {W:Type*} [Fintype W] [DecidableEq W] {t:ℕ}

abbrev GVertex (t:ℕ) (W:Type*) := Sum (Option (Fin t)) W

def center : GVertex t W := Sum.inl none
def child (i:Fin t):GVertex t W:=Sum.inl (some i)

def gadgetLoads (a:ℕ) (b:Fin t→ℕ) (s:Finset (Fin t)) (bg:W→ℕ):GVertex t W→ℕ
  | .inl none => a+s.card
  | .inl (some i) => b i + if i∈s then 0 else 1
  | .inr w => bg w

def smallest (t j:ℕ):Finset (Fin t):=univ.filter fun i=>i.val<j

theorem prefix_card (t j:ℕ) (hj:j≤t):(smallest t j).card=j:=by
  classical
  have hh:(smallest t j).map Fin.valEmbedding=range j:=by
    ext k
    simp only [smallest,mem_map,mem_filter,mem_univ,true_and,mem_range]
    constructor
    · rintro ⟨i,hi,rfl⟩
      exact hi
    · intro hk
      exact ⟨⟨k,lt_of_lt_of_le hk hj⟩,hk,rfl⟩
  have hc:=congrArg Finset.card hh
  simpa using hc

omit [Fintype W] [DecidableEq W] in
theorem gadget_load_cap (M a:ℕ) (b:Fin t→ℕ) (s:Finset (Fin t)) (bg:W→ℕ)
    (ha:a+t≤M) (hb:∀ i,b i+1≤M) (hbg:∀ w,bg w≤M):
    ∀ v,gadgetLoads a b s bg v≤M:=by
  intro v
  rcases v with (_|w)
  · rename_i v
    cases v with
    | none=>have h:s.card≤t:=by simpa using card_le_univ s
            simp [gadgetLoads]; omega
    | some i=>have h:=hb i
              simp only [gadgetLoads]
              split <;> omega
  · exact hbg w

omit [Fintype W] in
theorem gadget_swap_transfer (a:ℕ) (b:Fin t→ℕ) (s:Finset (Fin t)) (bg:W→ℕ)
    (i k:Fin t) (hi:i∉s) (hk:k∈s):
    gadgetLoads a b (insert i (s.erase k)) bg =
      transfer (gadgetLoads a b s bg) (child k) (child i):=by
  classical
  have hik:i≠k:=fun h=>hi (h ▸ hk)
  have hcard:(insert i (s.erase k)).card=s.card:=by
    rw [card_insert_of_notMem (fun h=>hi (mem_erase.mp h).2),card_erase_of_mem hk]
    have hh:=card_pos.mpr ⟨k,hk⟩
    omega
  funext v
  rcases v with (_|w)
  · rename_i v
    cases v with
    | none=>simp [gadgetLoads,hcard,transfer,child,Function.update_of_ne]
    | some j=>
      by_cases hji:j=i
      · subst j
        simp [gadgetLoads,transfer,child,hi,hik]
      · by_cases hjk:j=k
        · subst j
          simp [gadgetLoads,transfer,child,hk,Ne.symm hik]
        · simp [gadgetLoads,transfer,child,hji,hjk]
  · simp [gadgetLoads,transfer,child]

theorem gadget_swap_le (M a:ℕ) (b:Fin t→ℕ) (s:Finset (Fin t)) (bg:W→ℕ)
    (i k:Fin t) (hi:i∉s) (hk:k∈s) (hbase:b i≤b k) (hM:b k+1≤M):
    twiceCost M (gadgetLoads a b (insert i (s.erase k)) bg)≤
      twiceCost M (gadgetLoads a b s bg):=by
  rw [gadget_swap_transfer a b s bg i k hi hk]
  let l:=gadgetLoads a b s bg
  have hik:i≠k:=fun h=>hi (h ▸ hk)
  have hne:child (W:=W) k≠child i:=by simp [child,Ne.symm hik]
  have hI:l (child i)=b i+1:=by simp [l,gadgetLoads,child,hi]
  have hK:l (child k)=b k:=by simp [l,gadgetLoads,child,hk]
  by_cases hh:b i=b k
  · exact le_of_eq (transfer_tie M l (child k) (child i) hne (by omega) (by omega))
  · exact le_of_lt (transfer_strict M l (child k) (child i) hne (by omega) (by omega) (by omega))

theorem canonical_prefix_le (M a:ℕ) (b:Fin t→ℕ) (s:Finset (Fin t)) (bg:W→ℕ)
    (hb:Monotone b) (hM:∀ i,b i+1≤M):
    twiceCost M (gadgetLoads a b (smallest t s.card) bg)≤twiceCost M (gadgetLoads a b s bg):=by
  classical
  let j:=s.card
  let P:=smallest t j
  have hj:j≤t:=by simpa [j] using card_le_univ s
  have hP:P.card=j:=prefix_card t j hj
  have aux:∀ k:ℕ,∀ S:Finset (Fin t),S.card=j→(S\P).card=k→
      twiceCost M (gadgetLoads a b P bg)≤twiceCost M (gadgetLoads a b S bg):=by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih=>
      intro S hS hk
      by_cases hEq:S=P
      · subst S
        exact le_rfl
      · have h0:¬S⊆P:=by
          intro h
          exact hEq (eq_of_subset_of_card_le h (by omega))
        have h1:¬P⊆S:=by
          intro h
          exact hEq (eq_of_subset_of_card_le h (by omega)).symm
        obtain ⟨i,hiP,hiS⟩:∃ i∈P,i∉S:=by by_contra! h; exact h1 h
        obtain ⟨v,hvS,hvP⟩:∃ v∈S,v∉P:=by by_contra! h; exact h0 h
        have hiV:i.val<j:=by simpa [P,smallest] using hiP
        have hvV:j≤v.val:=by simpa [P,smallest] using hvP
        have hbase:b i≤b v:=hb (show i≤v from by omega)
        let S':=insert i (S.erase v)
        have hcard:S'.card=j:=by
          unfold S'
          rw [card_insert_of_notMem (fun h=>hiS (mem_erase.mp h).2),card_erase_of_mem hvS,hS]
          have hp:=card_pos.mpr ⟨v,hvS⟩
          omega
        have hsd:S'\P=(S\P).erase v:=by
          ext x
          simp only [S',mem_sdiff,mem_insert,mem_erase]
          by_cases hx:x=i
          · subst x
            simp [hiP]
          · simp [hx]
            tauto
        have hdec:(S'\P).card<k:=by
          rw [hsd,←hk]
          exact card_erase_lt_of_mem (mem_sdiff.mpr ⟨hvS,hvP⟩)
        exact (ih _ hdec S' hcard rfl).trans (gadget_swap_le M a b S bg i v hiS hvS hbase (hM v))
  exact aux _ s rfl rfl

theorem smallest_insert {j:ℕ} (hj:j<t):
    smallest t (j+1)=insert ⟨j,hj⟩ (smallest t j):=by
  ext i
  simp only [smallest,mem_filter,mem_univ,true_and,mem_insert]
  rw [Fin.ext_iff]
  change i.val<j+1 ↔ i.val=j ∨ i.val<j
  omega

omit [Fintype W] in
theorem gadget_step_transfer (a:ℕ) (b:Fin t→ℕ) (bg:W→ℕ) (j:ℕ) (hj:j<t):
    gadgetLoads a b (smallest t (j+1)) bg=
      transfer (gadgetLoads a b (smallest t j) bg) center (child ⟨j,hj⟩):=by
  classical
  rw [smallest_insert hj]
  have hn:(⟨j,hj⟩:Fin t)∉smallest t j:=by simp [smallest]
  have hc:(insert ⟨j,hj⟩ (smallest t j)).card=j+1:=by
    rw [card_insert_of_notMem hn,prefix_card t j (by omega)]
  funext v
  rcases v with (_|w)
  · rename_i v
    cases v with
    | none=>simp [gadgetLoads,transfer,center,child,hc,prefix_card t j (by omega : j≤t),Nat.add_assoc]
    | some i=>
      by_cases hi:i=⟨j,hj⟩
      · subst i
        simp [gadgetLoads,transfer,center,child,hn]
      · simp [gadgetLoads,transfer,center,child,hi]
  · simp [gadgetLoads,transfer,center,child]

theorem gadget_step_direction (M a:ℕ) (b:Fin t→ℕ) (bg:W→ℕ) (j:ℕ) (hj:j<t)
    (hM1:a+t≤M) (hM2:∀ i,b i+1≤M):
    (a+j≤b ⟨j,hj⟩ → twiceCost M (gadgetLoads a b (smallest t j) bg)≤
      twiceCost M (gadgetLoads a b (smallest t (j+1)) bg)) ∧
    (b ⟨j,hj⟩≤a+j → twiceCost M (gadgetLoads a b (smallest t (j+1)) bg)≤
      twiceCost M (gadgetLoads a b (smallest t j) bg)):=by
  rw [gadget_step_transfer a b bg j hj]
  let l:=gadgetLoads a b (smallest t j) bg
  let i:Fin t:=⟨j,hj⟩
  have hc:l center=a+j:=by simp [l,gadgetLoads,center,prefix_card t j (by omega : j≤t)]
  have hi:l (child i)=b i+1:=by simp [l,gadgetLoads,child,smallest,i]
  have hn:center (W:=W)≠child i:=by simp [center,child]
  have hv:0<l (child i):=by omega
  have hm:l center+1≤M:=by omega
  have hm':l (child i)≤M:=by rw [hi]; exact hM2 i
  constructor
  · intro h
    change a+j≤b i at h
    by_cases he:a+j=b i
    · exact le_of_eq (transfer_tie M l center (child i) hn hv (by omega)).symm
    · exact le_of_lt (transfer_reverse M l center (child i) hn hv hm' (by omega))
  · intro h
    change b i≤a+j at h
    by_cases he:a+j=b i
    · exact le_of_eq (transfer_tie M l center (child i) hn hv (by omega))
    · exact le_of_lt (transfer_strict M l center (child i) hn hv hm (by omega))

theorem gap_monotone (b:Fin t→ℕ)
    (hg:∀ j:ℕ,∀ h:j+1<t,b ⟨j+1,h⟩≤b ⟨j,by omega⟩+1) :
    Monotone (fun i:Fin t=>(i.val:ℤ)-(b i:ℤ)):=by
  intro i k hik
  have h:∀ n:ℕ,∀ hn:n<t,i.val≤n→(i.val:ℤ)-(b i:ℤ)≤(n:ℤ)-(b ⟨n,hn⟩:ℤ):=by
    intro n
    induction n with
    | zero=>
      intro hn hin
      have hi:i=⟨0,hn⟩:=Fin.ext (by change i.val=0; omega)
      rw [hi]
    | succ n ih=>
      intro hn hin
      by_cases he:i.val=n+1
      · have hi:i=⟨n+1,hn⟩:=Fin.ext he
        rw [hi]
      · have hprev:=ih (by omega : n<t) (by omega)
        have hgap:=hg n hn
        omega
  exact h k.val k.isLt hik

theorem extreme_chain (t:ℕ) (F:ℕ→ℤ) (d:Fin t→ℤ) (hd:Monotone d)
    (hs:∀ j:ℕ,∀ hj:j<t,
      (d ⟨j,hj⟩≤0→F j≤F (j+1)) ∧ (0≤d ⟨j,hj⟩→F (j+1)≤F j))
    (j:ℕ) (hj:j≤t): min (F 0) (F t)≤F j:=by
  by_cases h:j=t
  · subst j
    exact min_le_right _ _
  have hj':j<t:=by omega
  by_cases hsign:d ⟨j,hj'⟩≤0
  · have hpre:∀ k≤j,F 0≤F k:=by
      intro k
      induction k with
      | zero=>intro; exact le_rfl
      | succ k ih=>
        intro hk
        have hk':k<t:=by omega
        exact (ih (by omega)).trans ((hs k hk').1 ((hd (show (⟨k,hk'⟩:Fin t)≤⟨j,hj'⟩ from by change k≤j; omega)).trans hsign))
    exact (min_le_left _ _).trans (hpre j le_rfl)
  · have hpost:∀ k, j≤k→k≤t→F k≤F j:=by
      intro k
      induction k with
      | zero=>
        intro hk _
        have he:j=0:=by omega
        rw [he]
      | succ k ih=>
        intro hkj hkt
        by_cases he:j=k+1
        · rw [he]
        · have hk':k<t:=by omega
          have hsd:0≤d ⟨k,hk'⟩:=(le_of_lt (lt_of_not_ge hsign)).trans
            (hd (show (⟨j,hj'⟩:Fin t)≤⟨k,hk'⟩ from by change j≤k; omega))
          exact ((hs k hk').2 hsd).trans (ih (by omega) (by omega))
    exact (min_le_right _ _).trans (hpost t hj le_rfl)

/-- One star-of-stars can be normalized to an extreme state, regardless of
    all fixed loads in the rest of the graph. -/
theorem gadget_extremes (M a:ℕ) (b:Fin t→ℕ) (s:Finset (Fin t)) (bg:W→ℕ)
    (hb:Monotone b) (hg:∀ j:ℕ,∀ h:j+1<t,b ⟨j+1,h⟩≤b ⟨j,by omega⟩+1)
    (hM1:a+t≤M) (hM2:∀ i,b i+1≤M):
    min (twiceCost M (gadgetLoads a b ∅ bg)) (twiceCost M (gadgetLoads a b univ bg))≤
      twiceCost M (gadgetLoads a b s bg):=by
  let F:=fun j=>twiceCost M (gadgetLoads a b (smallest t j) bg)
  let d:Fin t→ℤ:=fun i=>(a:ℤ)+i.val-b i
  have hd:Monotone d:=by
    intro i k hik
    have hh:=gap_monotone b hg hik
    change (a:ℤ)+(i.val:ℤ)-(b i:ℤ)≤(a:ℤ)+(k.val:ℤ)-(b k:ℤ)
    linarith
  have h:=extreme_chain t F d hd (fun j hj=>by
    obtain ⟨h1,h2⟩:=gadget_step_direction M a b bg j hj hM1 hM2
    exact ⟨fun h=>h1 (by dsimp [d] at h; omega),fun h=>h2 (by dsimp [d] at h; omega)⟩)
    s.card (by simpa using card_le_univ s)
  have h0:smallest t 0=∅:=by ext i; simp [smallest]
  have ht:smallest t t=univ:=by ext i; simp [smallest]
  dsimp [F] at h
  rw [h0,ht] at h
  exact h.trans (canonical_prefix_le M a b s bg hb hM2)

end Gadget
section X3C
variable {s:ℕ}

def baseThreshold (s:ℕ) (e:Fin s) (high:Bool):ℕ := s+3+2*e.val+if high then 1 else 0

def gadgetThreshold (T:Finset (Fin s)) (x:Fin s × Bool × Bool):ℕ :=
  baseThreshold s x.1 (x.2.1 || (x.2.2 && decide (x.1∈T)))

def dVector (s:ℕ) (j:ℕ):ℤ :=
  if 3≤j ∧ j≤s+2 then 1 else if s+3≤j ∧ j≤3*s+2 then -1 else if 3*s+3≤j ∧ j≤4*s+2 then 1 else 0

def vVector (s:ℕ) (e:Fin s) (j:ℕ):ℤ :=
  if j=baseThreshold s e false then 1 else if j=baseThreshold s e true then -1 else 0

def childHist (T:Finset (Fin s)) (j:ℕ):ℤ :=
  ((univ.filter fun x:Fin s × Bool × Bool=>j≤gadgetThreshold T x).card:ℤ)

def childBaseHist (T:Finset (Fin s)) (j:ℕ):ℤ :=
  ((univ.filter fun x:Fin s × Bool × Bool=>j≤gadgetThreshold T x-1).card:ℤ)

def gadgetHist0 (T:Finset (Fin s)) (j:ℕ):ℤ:= (if j≤2 then 1 else 0)+childHist T j
def gadgetHist1 (T:Finset (Fin s)) (j:ℕ):ℤ:= (if j≤4*s+2 then 1 else 0)+childBaseHist T j

theorem childHist_diff (T:Finset (Fin s)) (j:ℕ):
    childBaseHist T j-childHist T j= -∑ x:Fin s × Bool × Bool,if j=gadgetThreshold T x then (1:ℤ) else 0:=by
  classical
  unfold childBaseHist childHist
  simp only [←sum_boole,←sum_sub_distrib,←sum_neg_distrib]
  apply sum_congr rfl
  intro x hx
  have hp:0<gadgetThreshold T x:=by unfold gadgetThreshold baseThreshold; omega
  split_ifs <;> omega

theorem threshold_pair_count (T:Finset (Fin s)) (j:ℕ) (e:Fin s):
    (∑ x:Bool×Bool,if j=gadgetThreshold T (e,x) then (1:ℤ) else 0)=
      (if j=baseThreshold s e false then 2 else 0)+(if j=baseThreshold s e true then 2 else 0)-
      (if e∈T then vVector s e j else 0):=by
  classical
  rw [Fintype.sum_prod_type]
  simp only [Fintype.sum_bool,gadgetThreshold,vVector]
  by_cases he:e∈T
  · simp [he,baseThreshold]
    split_ifs <;> omega
  · simp [he,baseThreshold]
    split_ifs <;> omega

theorem baseThreshold_bijection {j:ℕ} (hj:s+3≤j ∧ j≤3*s+2):
    ∃! x:Fin s×Bool,baseThreshold s x.1 x.2=j:=by
  let e:ℕ:=(j-(s+3))/2
  have he:e<s:=by unfold e; omega
  let h:Bool:=decide ((j-(s+3))%2=1)
  refine ⟨(⟨e,he⟩,h),?_,?_⟩
  · change baseThreshold s (⟨e,he⟩:Fin s) h=j
    unfold baseThreshold h e
    simp only [decide_eq_true_eq]
    split_ifs <;> omega
  · intro x hx
    rcases x with ⟨i,hb⟩
    change baseThreshold s i hb=j at hx
    apply Prod.ext
    · apply Fin.ext
      change i.val=e
      cases hb <;> simp [baseThreshold] at hx <;> unfold e <;> omega
    · change hb=h
      cases hb <;> simp [baseThreshold] at hx <;> simp [h] <;> omega

theorem template_count (j:ℕ):
    (∑ e:Fin s,((if j=baseThreshold s e false then (2:ℤ) else 0)+
      (if j=baseThreshold s e true then 2 else 0)))=
    if s+3≤j ∧ j≤3*s+2 then 2 else 0:=by
  classical
  have hsum:(∑ e:Fin s,((if j=baseThreshold s e false then (2:ℤ) else 0)+
      (if j=baseThreshold s e true then 2 else 0)))=
      ∑ x:Fin s×Bool,if j=baseThreshold s x.1 x.2 then (2:ℤ) else 0:=by
    rw [Fintype.sum_prod_type]
    simp [add_comm]
  rw [hsum]
  by_cases hj:s+3≤j ∧ j≤3*s+2
  · rw [if_pos hj]
    obtain ⟨x,hx,hu⟩:=baseThreshold_bijection hj
    rw [sum_eq_single x]
    · simp [hx]
    · intro y hy hyx
      exact if_neg (fun h=>hyx (hu y h.symm))
    · simp
  · rw [if_neg hj]
    apply sum_eq_zero
    intro x hx
    apply if_neg
    intro he
    apply hj
    have hi:=x.1.isLt
    unfold baseThreshold at he
    split_ifs at he <;> omega

theorem gadget_histogram_delta (T:Finset (Fin s)) (j:ℕ) (hj:1≤j):
    gadgetHist1 T j-gadgetHist0 T j=dVector s j+∑ e∈T,vVector s e j:=by
  unfold gadgetHist1 gadgetHist0
  have hh:=childHist_diff T j
  rw [Fintype.sum_prod_type] at hh
  simp_rw [threshold_pair_count T j] at hh
  rw [sum_sub_distrib,template_count,←sum_filter] at hh
  have hfilter:univ.filter (fun e:Fin s=>e∈T)=T:=by ext e; simp
  rw [hfilter] at hh
  unfold dVector
  split_ifs at hh ⊢ <;> omega

def coordSum (s:ℕ) (A:ℕ→ℤ):ℤ:=∑ j∈range (4*s+3),A j
def dot (s:ℕ) (A B:ℕ→ℤ):ℤ:=coordSum s (fun j=>A j*B j)
def arrayCost (s:ℕ) (A:ℕ→ℤ):ℤ:=dot s A A+coordSum s A

theorem dot_add_left (s:ℕ) (A B C:ℕ→ℤ):
    dot s (fun j=>A j+B j) C=dot s A C+dot s B C:=by
  simp [dot,coordSum,add_mul,sum_add_distrib]

theorem dot_add_right (s:ℕ) (A B C:ℕ→ℤ):
    dot s A (fun j=>B j+C j)=dot s A B+dot s A C:=by
  simp [dot,coordSum,mul_add,sum_add_distrib]

theorem dot_scale_left (s:ℕ) (a:ℤ) (A B:ℕ→ℤ):
    dot s (fun j=>a*A j) B=a*dot s A B:=by
  simp [dot,coordSum,mul_assoc,mul_sum]

theorem dot_scale_right (s:ℕ) (a:ℤ) (A B:ℕ→ℤ):
    dot s A (fun j=>a*B j)=a*dot s A B:=by
  rw [dot,coordSum,dot,coordSum,mul_sum]
  apply sum_congr rfl
  intro j hj
  ring

theorem dot_symm (s:ℕ) (A B:ℕ→ℤ):dot s A B=dot s B A:=by
  simp [dot,coordSum,mul_comm]

theorem dot_sum_right (s:ℕ) (A:ℕ→ℤ) (C:Fin s→ℤ):
    dot s A (fun j=>∑ e:Fin s,C e*vVector s e j)=∑ e:Fin s,C e*dot s A (vVector s e):=by
  unfold dot coordSum
  simp only [mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro e he
  apply sum_congr rfl
  intro j hj
  ring

theorem dot_v (A:ℕ→ℤ) (e:Fin s):
    dot s A (vVector s e)=A (baseThreshold s e false)-A (baseThreshold s e true):=by
  unfold dot coordSum vVector
  have hp:baseThreshold s e false∈range (4*s+3):=by
    simp [baseThreshold]; have he:=e.isLt; omega
  have hr:baseThreshold s e true∈range (4*s+3):=by
    simp [baseThreshold]; have he:=e.isLt; omega
  have hv:∀ j:ℕ,(if j=baseThreshold s e false then (1:ℤ) else if j=baseThreshold s e true then -1 else 0)=
      (if j=baseThreshold s e false then 1 else 0)-(if j=baseThreshold s e true then 1 else 0):=by
    intro j
    unfold baseThreshold
    simp only [Bool.false_eq_true,if_false,add_zero,if_true]
    split_ifs <;> omega
  simp_rw [hv,mul_sub,sum_sub_distrib,mul_ite,mul_one,mul_zero]
  simp [hp,hr]

theorem d_dot_v (e:Fin s):dot s (dVector s) (vVector s e)=0:=by
  rw [dot_v]
  have he:=e.isLt
  unfold dVector baseThreshold
  simp only [Bool.false_eq_true,if_false,add_zero,if_true]
  split_ifs <;> omega

theorem v_dot_v (e f:Fin s):
    dot s (vVector s e) (vVector s f)=if e=f then 2 else 0:=by
  rw [dot_v]
  unfold vVector baseThreshold
  simp only [Bool.false_eq_true,if_false,add_zero,if_true]
  by_cases hef:e=f
  · subst f
    simp
  · have hh:e.val≠f.val:=fun h=>hef (Fin.ext h)
    split_ifs <;> omega

theorem coordSum_v (e:Fin s):coordSum s (vVector s e)=0:=by
  have h:=dot_v (fun _=>1) e
  simpa [dot,coordSum] using h

theorem interval_count (s l u:ℕ) (hu:u<4*s+3) (_hl:l≤u+1):
    (∑ j∈range (4*s+3),if l≤j ∧ j≤u then (1:ℤ) else 0)=(u+1-l:ℕ):=by
  rw [sum_boole]
  have hh:((range (4*s+3)).filter fun j=>l≤j ∧ j≤u)=Icc l u:=by
    ext j
    simp
    omega
  rw [hh,Nat.card_Icc]

theorem d_sum_norm (s:ℕ):
    coordSum s (dVector s)=0 ∧ dot s (dVector s) (dVector s)=4*(s:ℤ):=by
  have h1:=interval_count s 3 (s+2) (by omega) (by omega)
  have h2:=interval_count s (s+3) (3*s+2) (by omega) (by omega)
  have h3:=interval_count s (3*s+3) (4*s+2) (by omega) (by omega)
  have e1:s+2+1-3=s:=by omega
  have e2:3*s+2+1-(s+3)=2*s:=by omega
  have e3:4*s+2+1-(3*s+3)=s:=by omega
  rw [e1] at h1
  rw [e2] at h2
  rw [e3] at h3
  push_cast at h2
  have hd:∀ j:ℕ,dVector s j=(if 3≤j ∧ j≤s+2 then 1 else 0)-
      (if s+3≤j ∧ j≤3*s+2 then 1 else 0)+(if 3*s+3≤j ∧ j≤4*s+2 then 1 else 0):=by
    intro j
    unfold dVector
    split_ifs <;> omega
  have hsq:∀ j:ℕ,dVector s j*dVector s j=(if 3≤j ∧ j≤s+2 then 1 else 0)+
      (if s+3≤j ∧ j≤3*s+2 then 1 else 0)+(if 3*s+3≤j ∧ j≤4*s+2 then 1 else 0):=by
    intro j
    unfold dVector
    split_ifs <;> norm_num <;> omega
  constructor
  · unfold coordSum
    simp_rw [hd,sum_add_distrib,sum_sub_distrib]
    linarith
  · unfold dot coordSum
    simp_rw [hsq,sum_add_distrib]
    linarith

def starPrefix (l j:ℕ):ℤ:=if 1≤j ∧ j≤l then 1 else 0

theorem star_equalization (e f:Fin s):
    dot s (starPrefix (baseThreshold s f false)) (vVector s e)=if e=f then 1 else 0:=by
  rw [dot_v]
  unfold starPrefix baseThreshold
  simp only [Bool.false_eq_true,if_false,add_zero,if_true]
  by_cases h:e=f
  · subst f
    simp
  · have hh:e.val≠f.val:=fun hh=>h (Fin.ext hh)
    split_ifs <;> omega

theorem tuning_v_zero (hs:3≤s) (e:Fin s):
    dot s (starPrefix 3) (vVector s e)=0 ∧ dot s (starPrefix (4*s+1)) (vVector s e)=0:=by
  constructor <;> rw [dot_v] <;> unfold starPrefix baseThreshold
  all_goals simp only [Bool.false_eq_true,if_false,add_zero,if_true]
  all_goals have he:=e.isLt
  all_goals split_ifs <;> omega

theorem tuning_d (s:ℕ) (hs:3≤s):
    dot s (starPrefix 3) (dVector s)=1 ∧ dot s (starPrefix (4*s+1)) (dVector s)= -1:=by
  have h1:∀ j:ℕ,starPrefix 3 j*dVector s j=if j=3 then 1 else 0:=by
    intro j
    unfold starPrefix dVector
    split_ifs <;> norm_num <;> omega
  have h2:∀ j:ℕ,starPrefix (4*s+1) j*dVector s j=
      dVector s j-(if j=4*s+2 then 1 else 0):=by
    intro j
    unfold starPrefix dVector
    split_ifs <;> norm_num <;> omega
  constructor
  · unfold dot coordSum
    simp_rw [h1]
    have hp:3∈range (4*s+3):=mem_range.mpr (by omega)
    simp [hp]
  · unfold dot coordSum
    simp_rw [h2,sum_sub_distrib]
    have hh:4*s+2∈range (4*s+3):=mem_range.mpr (by omega)
    have h0:∑ j∈range (4*s+3),dVector s j=0:=(d_sum_norm s).1
    simp [h0,hh]

def equalized (s:ℕ) (A:ℕ→ℤ) (L:ℤ) (j:ℕ):ℤ :=
  A j+∑ e:Fin s,(L-dot s A (vVector s e))*starPrefix (baseThreshold s e false) j

theorem dot_star_sum (s:ℕ) (C:Fin s→ℤ) (A:ℕ→ℤ):
    dot s (fun j=>∑ e:Fin s,C e*starPrefix (baseThreshold s e false) j) A=
      ∑ e:Fin s,C e*dot s (starPrefix (baseThreshold s e false)) A:=by
  unfold dot coordSum
  simp only [sum_mul,mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro e he
  apply sum_congr rfl
  intro j hj
  ring

theorem equalized_pair (A:ℕ→ℤ) (L:ℤ) (e:Fin s):
    dot s (equalized s A L) (vVector s e)=L:=by
  unfold equalized
  rw [dot_add_left,dot_star_sum]
  simp_rw [star_equalization,mul_ite,mul_one,mul_zero]
  simp

def correction (s q:ℕ) (A:ℕ→ℤ) (L:ℤ):ℤ:= -4*(s:ℤ)*q-(dot s (equalized s A L) (dVector s)+3*L)
def tuned (s q:ℕ) (A:ℕ→ℤ) (L:ℤ) (j:ℕ):ℤ :=
  equalized s A L j + max (correction s q A L) 0*starPrefix 3 j +
    max (-correction s q A L) 0*starPrefix (4*s+1) j

theorem tuned_pair (A:ℕ→ℤ) (L:ℤ) (q:ℕ) (hs:3≤s) (e:Fin s):
    dot s (tuned s q A L) (vVector s e)=L:=by
  unfold tuned
  rw [dot_add_left,dot_add_left,dot_scale_left,dot_scale_left,equalized_pair,
    (tuning_v_zero hs e).1,(tuning_v_zero hs e).2]
  ring

theorem tuned_d (A:ℕ→ℤ) (L:ℤ) (q:ℕ) (hs:3≤s):
    dot s (tuned s q A L) (dVector s)+3*L= -4*(s:ℤ)*q:=by
  unfold tuned
  rw [dot_add_left,dot_add_left,dot_scale_left,dot_scale_left,(tuning_d s hs).1,(tuning_d s hs).2]
  unfold correction
  simp only [max_def]
  split_ifs <;> omega

theorem multiplicities_nonneg (A:ℕ→ℤ) (L:ℤ) (q:ℕ)
    (hL:∀ e:Fin s,dot s A (vVector s e)≤L):
    (∀ e:Fin s,0≤L-dot s A (vVector s e)) ∧
      0≤max (correction s q A L) 0 ∧ 0≤max (-correction s q A L) 0:=by
  exact ⟨fun e=>sub_nonneg.mpr (hL e),le_max_right _ _,le_max_right _ _⟩

variable {J:Type*} [DecidableEq J]

def multiplicity (F:J→Finset (Fin s)) (S:Finset J) (e:Fin s):ℤ :=
  ((S.filter fun i=>e∈F i).card:ℤ)

omit [DecidableEq J] in
theorem multiplicity_nonneg (F:J→Finset (Fin s)) (S:Finset J) (e:Fin s):0≤multiplicity F S e:=by
  unfold multiplicity
  positivity

omit [DecidableEq J] in
theorem multiplicity_sum (F:J→Finset (Fin s)) (S:Finset J) (hF:∀ i∈S,(F i).card=3):
    ∑ e:Fin s,multiplicity F S e=3*(S.card:ℤ):=by
  classical
  unfold multiplicity
  simp_rw [←sum_boole]
  rw [sum_comm]
  have hh:∀ i∈S,(∑ e:Fin s,if e∈F i then (1:ℤ) else 0)=3:=by
    intro i hi
    rw [sum_boole]
    have hf:univ.filter (fun e:Fin s=>e∈F i)=F i:=by ext e; simp
    rw [hf,hF i hi]
    rfl
  rw [sum_congr rfl hh,sum_const,nsmul_eq_mul]
  ring

def switchHist (A:ℕ→ℤ) (F:J→Finset (Fin s)) (S:Finset J) (j:ℕ):ℤ :=
  A j+∑ i∈S,(gadgetHist1 (F i) j-gadgetHist0 (F i) j)

omit [DecidableEq J] in
theorem switch_histogram_formula (A:ℕ→ℤ) (F:J→Finset (Fin s)) (S:Finset J) (j:ℕ) (hj:1≤j):
    switchHist A F S j=A j+(S.card:ℤ)*dVector s j+∑ e:Fin s,multiplicity F S e*vVector s e j:=by
  classical
  unfold switchHist multiplicity
  simp_rw [gadget_histogram_delta _ j hj,sum_add_distrib,sum_const,nsmul_eq_mul]
  rw [←add_assoc]
  congr 1
  have hh:(∑ i∈S,∑ e∈F i,vVector s e j)=∑ i∈S,∑ e:Fin s,if e∈F i then vVector s e j else 0:=by
    apply sum_congr rfl
    intro i hi
    rw [←sum_filter]
    congr 1
    ext e
    simp
  rw [hh,sum_comm]
  apply sum_congr rfl
  intro e he
  rw [←sum_filter,sum_const,nsmul_eq_mul]

def vCombination (s:ℕ) (C:Fin s→ℤ) (j:ℕ):ℤ:=∑ e:Fin s,C e*vVector s e j

theorem combo_dot_self (C:Fin s→ℤ):
    dot s (vCombination s C) (vCombination s C)=2*∑ e:Fin s,(C e)^2:=by
  unfold vCombination
  rw [dot_sum_right,mul_sum]
  apply sum_congr rfl
  intro e he
  rw [dot_symm,dot_sum_right]
  simp_rw [v_dot_v,mul_ite,mul_zero]
  simp
  ring

theorem combo_sum_zero (C:Fin s→ℤ):coordSum s (vCombination s C)=0:=by
  unfold coordSum vCombination
  rw [sum_comm]
  simp_rw [←mul_sum]
  have hh:∀ e:Fin s,(∑ j∈range (4*s+3),vVector s e j)=0:=coordSum_v
  simp [hh]

theorem combo_d_zero (C:Fin s→ℤ):dot s (dVector s) (vCombination s C)=0:=by
  unfold vCombination
  rw [dot_sum_right]
  simp [d_dot_v]

theorem combo_A (A:ℕ→ℤ) (C:Fin s→ℤ) (L:ℤ) (hA:∀ e:Fin s,dot s A (vVector s e)=L):
    dot s A (vCombination s C)=L*∑ e:Fin s,C e:=by
  unfold vCombination
  rw [dot_sum_right]
  simp_rw [hA,mul_comm _ L,←mul_sum]

theorem coordSum_add (s:ℕ) (A B:ℕ→ℤ):coordSum s (fun j=>A j+B j)=coordSum s A+coordSum s B:=by
  simp [coordSum,sum_add_distrib]

theorem coordSum_mul (s:ℕ) (A:ℕ→ℤ) (z:ℤ):coordSum s (fun j=>z*A j)=z*coordSum s A:=by
  simp [coordSum,mul_sum]

theorem tuned_array_formula (A:ℕ→ℤ) (q:ℕ) (L z:ℤ) (C:Fin s→ℤ)
    (hA:∀ e:Fin s,dot s A (vVector s e)=L)
    (hD:dot s A (dVector s)+3*L= -4*(s:ℤ)*q)
    (hC:∑ e:Fin s,C e=3*z):
    arrayCost s (fun j=>A j+z*dVector s j+vCombination s C j)=
      arrayCost s A-4*(s:ℤ)*q^2+4*(s:ℤ)*(z-q)^2+2*∑ e:Fin s,(C e)^2:=by
  unfold arrayCost
  simp_rw [coordSum_add,coordSum_mul,combo_sum_zero,(d_sum_norm s).1,dot_add_left,dot_add_right,
    dot_scale_left,dot_scale_right,combo_dot_self,combo_d_zero,combo_A A C L hA,(d_sum_norm s).2]
  rw [dot_symm _ (dVector s) A,dot_symm _ (vCombination s C) A,
      combo_A A C L hA,dot_symm _ (vCombination s C) (dVector s),combo_d_zero,hC]
  nlinarith [congrArg (fun x:ℤ=>2*z*x) hD]

omit [DecidableEq J] in
theorem switch_cost_formula (A:ℕ→ℤ) (q:ℕ) (L:ℤ) (F:J→Finset (Fin s)) (S:Finset J)
    (hA:∀ e:Fin s,dot s A (vVector s e)=L)
    (hD:dot s A (dVector s)+3*L= -4*(s:ℤ)*q)
    (hF:∀ i∈S,(F i).card=3):
    arrayCost s (switchHist A F S)=
      arrayCost s A-4*(s:ℤ)*q^2+4*(s:ℤ)*((S.card:ℤ)-q)^2+2*∑ e:Fin s,(multiplicity F S e)^2:=by
  have he:switchHist A F S=(fun j=>A j+(S.card:ℤ)*dVector s j+vCombination s (multiplicity F S) j):=by
    funext j
    by_cases hj:1≤j
    · exact switch_histogram_formula A F S j hj
    · have h0:j=0:=by omega
      subst j
      unfold switchHist gadgetHist0 gadgetHist1 childHist childBaseHist dVector vCombination vVector baseThreshold
      simp
      exact sum_eq_zero (fun x _=>if_neg (by omega))
  rw [he]
  exact tuned_array_formula A q L _ _ hA hD (multiplicity_sum F S hF)

theorem int_sq_ge_self (x:ℤ) (hx:0≤x):x≤x^2:=by
  by_cases h:x=0
  · simp [h]
  · have h1:1≤x:=by omega
    nlinarith [mul_nonneg hx (show 0≤x-1 by omega)]

theorem int_sq_eq_bits (x:ℤ) (hx:0≤x) (he:x^2=x):x=0∨x=1:=by
  by_contra! hh
  have h2:2≤x:=by omega
  nlinarith [mul_pos (show 0<x by omega) (show 0<x-1 by omega)]

theorem square_budget_iff (q:ℕ) (hs:s=3*q) (hp:0<s) (z:ℤ) (C:Fin s→ℤ)
    (hC:∀ e,0≤C e) (hz:∑ e:Fin s,C e=3*z):
    4*(s:ℤ)*(z-q)^2+2*(∑ e:Fin s,(C e)^2)≤2*(s:ℤ) ↔ z=q ∧ ∀ e,C e=1:=by
  constructor
  · intro h
    have hzq:z=q:=by
      by_contra hn
      have hsq:1≤(z-q)^2:=by
        rcases lt_or_gt_of_ne hn with hh|hh
        · have hn':z-(q:ℤ)≤ -1:=by omega
          nlinarith [mul_nonneg (show 0≤ -(z-(q:ℤ))-1 by omega) (show 0≤ -(z-(q:ℤ))+1 by omega)]
        · have hn':1≤z-(q:ℤ):=by omega
          nlinarith [mul_nonneg (show 0≤z-(q:ℤ)-1 by omega) (show 0≤z-(q:ℤ)+1 by omega)]
      have hc:0≤∑ e:Fin s,(C e)^2:=sum_nonneg fun e _=>sq_nonneg _
      have hs':0<(s:ℤ):=by exact_mod_cast hp
      nlinarith [mul_nonneg (le_of_lt hs') (show 0≤(z-q)^2-1 by omega)]
    refine ⟨hzq,?_⟩
    rw [hzq] at h hz
    simp only [sub_self,zero_pow (by decide:2≠0),mul_zero,zero_add] at h
    have hsum:(∑ e:Fin s,C e)=(s:ℤ):=by rw [hz,hs]; push_cast; ring
    have hnon:∀ e:Fin s,0≤(C e)^2-C e:=fun e=>sub_nonneg.mpr (int_sq_ge_self _ (hC e))
    have hzero:(∑ e:Fin s,((C e)^2-C e))=0:=by
      rw [sum_sub_distrib,hsum]
      have hh:=sum_nonneg (fun e (_:e∈(univ:Finset (Fin s)))=>hnon e)
      rw [sum_sub_distrib,hsum] at hh
      omega
    have hb:∀ e:Fin s,C e=0∨C e=1:=by
      intro e
      have hh:((C e)^2-C e)≤∑ f:Fin s,((C f)^2-C f):=
        single_le_sum (fun f _=>hnon f) (mem_univ e)
      rw [hzero] at hh
      exact int_sq_eq_bits _ (hC e) (by have ht:=hnon e; omega)
    intro e
    by_contra hn
    have he:C e=0:=(hb e).resolve_right hn
    have hsingle:(∑ f:Fin s,C f)≤∑ f∈univ.erase e,(1:ℤ):=by
      rw [←sum_erase_add _ _ (mem_univ e),he,add_zero]
      exact sum_le_sum fun f _=>by rcases hb f with h|h <;> omega
    rw [hsum,sum_const,nsmul_one,card_erase_of_mem (mem_univ e),card_univ,Fintype.card_fin] at hsingle
    omega
  · rintro ⟨rfl,he⟩
    simp [he]

omit [DecidableEq J] in
/-- Actual translated gadget threshold equivalence, with explicitly tuned
    star multiplicities, for every finite family of triples. -/
theorem exact_cover_budget (A:ℕ→ℤ) (q:ℕ) (L:ℤ) (F:J→Finset (Fin s)) (S:Finset J)
    (hs:s=3*q) (hp:3≤s)
    (hF:∀ i∈S,(F i).card=3):
    arrayCost s (switchHist (tuned s q A L) F S)≤
      arrayCost s (tuned s q A L)-4*(s:ℤ)*q^2+2*(s:ℤ)
    ↔ S.card=q ∧ ∀ e:Fin s,multiplicity F S e=1:=by
  rw [switch_cost_formula (tuned s q A L) q L F S (tuned_pair A L q hp) (tuned_d A L q hp) hF]
  have h:=square_budget_iff q hs (by omega : 0<s) (S.card:ℤ) (multiplicity F S)
    (multiplicity_nonneg F S) (multiplicity_sum F S hF)
  constructor
  · intro hh
    obtain ⟨hz,hc⟩:=h.mp (by linarith only [hh])
    exact ⟨by exact_mod_cast hz,hc⟩
  · rintro ⟨hz,hc⟩
    have hh:=h.mpr ⟨by exact_mod_cast hz,hc⟩
    linarith only [hh]

end X3C
end MSVC

#print axioms MSVC.hist_sum
#print axioms MSVC.hist_update
#print axioms MSVC.hist_transfer
#print axioms MSVC.hist_lower_gap
#print axioms MSVC.transfer_cost
#print axioms MSVC.transfer_strict
#print axioms MSVC.transfer_tie
#print axioms MSVC.transfer_reverse
#print axioms MSVC.strictMono_nat_lower
#print axioms MSVC.sum_positions_lower
#print axioms MSVC.sum_positions_prefix
#print axioms MSVC.sorted_order_exists
#print axioms MSVC.weight_layers
#print axioms MSVC.layer_pos_lower
#print axioms MSVC.layer_pos_eq
#print axioms MSVC.twiceCost_le_weighted
#print axioms MSVC.twiceCost_attained
#print axioms MSVC.loads_cap
#print axioms MSVC.weighted_assignment
#print axioms MSVC.msvc_le_assignment
#print axioms MSVC.earlier_assignment_exact
#print axioms MSVC.msvc_histogram_equiv
#print axioms MSVC.prefix_card
#print axioms MSVC.gadget_load_cap
#print axioms MSVC.gadget_swap_transfer
#print axioms MSVC.gadget_swap_le
#print axioms MSVC.canonical_prefix_le
#print axioms MSVC.smallest_insert
#print axioms MSVC.gadget_step_transfer
#print axioms MSVC.gadget_step_direction
#print axioms MSVC.gap_monotone
#print axioms MSVC.extreme_chain
#print axioms MSVC.gadget_extremes
#print axioms MSVC.childHist_diff
#print axioms MSVC.threshold_pair_count
#print axioms MSVC.baseThreshold_bijection
#print axioms MSVC.template_count
#print axioms MSVC.gadget_histogram_delta
#print axioms MSVC.dot_add_left
#print axioms MSVC.dot_add_right
#print axioms MSVC.dot_scale_left
#print axioms MSVC.dot_scale_right
#print axioms MSVC.dot_symm
#print axioms MSVC.dot_sum_right
#print axioms MSVC.dot_v
#print axioms MSVC.d_dot_v
#print axioms MSVC.v_dot_v
#print axioms MSVC.coordSum_v
#print axioms MSVC.interval_count
#print axioms MSVC.d_sum_norm
#print axioms MSVC.star_equalization
#print axioms MSVC.tuning_v_zero
#print axioms MSVC.tuning_d
#print axioms MSVC.dot_star_sum
#print axioms MSVC.equalized_pair
#print axioms MSVC.tuned_pair
#print axioms MSVC.tuned_d
#print axioms MSVC.multiplicities_nonneg
#print axioms MSVC.multiplicity_nonneg
#print axioms MSVC.multiplicity_sum
#print axioms MSVC.switch_histogram_formula
#print axioms MSVC.combo_dot_self
#print axioms MSVC.combo_sum_zero
#print axioms MSVC.combo_d_zero
#print axioms MSVC.combo_A
#print axioms MSVC.coordSum_add
#print axioms MSVC.coordSum_mul
#print axioms MSVC.tuned_array_formula
#print axioms MSVC.switch_cost_formula
#print axioms MSVC.int_sq_ge_self
#print axioms MSVC.int_sq_eq_bits
#print axioms MSVC.square_budget_iff
#print axioms MSVC.exact_cover_budget
