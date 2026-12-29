import Mathlib.Tactic
open scoped BigOperators
namespace LuckyGadgetFormal
inductive V (n : Nat)
 | core : Fin n → Bool → V n
 | var : Fin n → V n
 | common : Fin (2*n+3) → Bool → V n
 | priv : Fin n → Bool → V n
 | hub : V n
 deriving DecidableEq, Fintype
open V
def adj {n : Nat} (H : Fin n → Fin n → Bool) : V n → V n → Bool
 | .core v b,.core w c => if v=w then b != c else H v w
 | .core v _,.var w => H v w
 | .var v,.core w _ => H v w
 | .var _,.common _ _ => true
 | .common _ _,.var _ => true
 | .var v,.priv w _ => v == w
 | .priv v _,.var w => v == w
 | .common i b,.common j c => i == j && b != c
 | .priv i b,.priv j c => i == j && b != c
 | .hub,.hub => false
 | .hub,_ => true
 | _,.hub => true
 | _,_ => false
def term {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (v u : V n) : Nat :=
 if adj H v u then x u else 0
def z {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (v : V n) : Nat :=
 (∑ i : Fin n, (term H x v (.core i false)+term H x v (.core i true))) +
 (∑ i : Fin n, term H x v (.var i)) +
 (∑ i : Fin (2*n+3), (term H x v (.common i false)+term H x v (.common i true))) +
 (∑ i : Fin n, (term H x v (.priv i false)+term H x v (.priv i true))) +
 term H x v .hub
def coreSum {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (v : Fin n) : Nat :=
 ∑ i : Fin n, if H v i then x (.core i false)+x (.core i true) else 0
def varSum {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (v : Fin n) : Nat :=
 ∑ i : Fin n, if H v i then x (.var i) else 0
def deg {n} (H : Fin n → Fin n → Bool) (v : Fin n) : Nat :=
 ∑ i : Fin n, if H v i then 1 else 0
def baseSum {n} (x : V n → Nat) := ∑ i : Fin n, x (.var i)
def coreTotal {n} (x : V n → Nat) := ∑ i : Fin n, (x (.core i false)+x (.core i true))
def commonTotal {n} (x : V n → Nat) := ∑ i : Fin (2*n+3), (x (.common i false)+x (.common i true))
def privTotal {n} (x : V n → Nat) := ∑ i : Fin n, (x (.priv i false)+x (.priv i true))
theorem core_count {n} (H : Fin n → Fin n → Bool) (hi : ∀ i, H i i=false)
 (x : V n → Nat) (v : Fin n) (b : Bool) :
 z H x (.core v b) = x (.core v (!b)) + coreSum H x v + varSum H x v + x .hub := by
 have he (i : Fin n) :
   term H x (.core v b) (.core i false)+term H x (.core v b) (.core i true) =
    (if i=v then x (.core v (!b)) else 0)+(if H v i then x (.core i false)+x (.core i true) else 0) := by
   by_cases hv : i=v
   · subst i
     cases b <;> simp [term,adj,hi]
   · have hv' : v≠i := Ne.symm hv
     simp [term,adj,hv,hv']
     cases H v i <;> simp
 unfold z
 simp_rw [he]
 rw [Finset.sum_add_distrib]
 simp [term,adj,coreSum,varSum]
 rfl
theorem variable_count {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (v : Fin n) :
 z H x (.var v) = coreSum H x v+commonTotal x+x (.priv v false)+x (.priv v true)+x .hub := by
 have he : ∀ i : Fin n, term H x (.var v) (.core i false)+term H x (.var v) (.core i true) =
  (if H v i then x (.core i false)+x (.core i true) else 0) := by
   intro i
   cases hv : H v i <;> simp [term,adj,hv]
 unfold z
 simp_rw [he]
 simp [term,adj,coreSum,commonTotal,Finset.sum_add_distrib]
 omega
theorem common_count {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (i : Fin (2*n+3)) (b : Bool) :
 z H x (.common i b) = baseSum x+x (.common i (!b))+x .hub := by
 unfold z baseSum
 cases b <;> simp [term,adj]
theorem private_count {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (i : Fin n) (b : Bool) :
 z H x (.priv i b) = x (.var i)+x (.priv i (!b))+x .hub := by
 unfold z
 cases b <;> simp [term,adj]
theorem hub_count {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) :
 z H x .hub = coreTotal x+baseSum x+commonTotal x+privTotal x := by
 simp [z,term,adj,coreTotal,baseSum,commonTotal,privTotal]
def binary {n} (x : V n → Nat) : Prop := ∀ v, x v ≤ 1
def resolved {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) : Prop :=
 ∀ u v, adj H u v=true → x u≠x v ∨ z H x u≠z H x v
def pairs {n} (x : V n → Nat) : Prop :=
 (∀ i, x (.core i false)+x (.core i true)=1) ∧
 (∀ i, x (.common i false)+x (.common i true)=1) ∧
 (∀ i, x (.priv i false)+x (.priv i true)=1)
def lucky {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) : Prop :=
 ∀ v w, H v w=true → deg H v+varSum H x v≠deg H w+varSum H x w
theorem resolving_forces_pairs {n} (H : Fin n → Fin n → Bool) (hi : ∀ i,H i i=false)
 (x : V n → Nat) (hb : binary x) (hr : resolved H x) : pairs x := by
 refine ⟨?_,?_,?_⟩
 · intro i
   have he := hr (.core i false) (.core i true) (by simp [adj])
   rw [core_count H hi,core_count H hi] at he
   have h0:=hb (.core i false)
   have h1:=hb (.core i true)
   simp at he
   omega
 · intro i
   have he := hr (.common i false) (.common i true) (by simp [adj])
   rw [common_count,common_count] at he
   have h0:=hb (.common i false)
   have h1:=hb (.common i true)
   simp at he
   omega
 · intro i
   have he := hr (.priv i false) (.priv i true) (by simp [adj])
   rw [private_count,private_count] at he
   have h0:=hb (.priv i false)
   have h1:=hb (.priv i true)
   simp at he
   omega
theorem coreSum_eq_deg {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (hp : pairs x) (v : Fin n) :
 coreSum H x v=deg H v := by
 unfold coreSum deg
 simp_rw [hp.1]
theorem core_pair_mate {n} (x : V n → Nat) (hp : pairs x) (v : Fin n) (b : Bool) :
 x (.core v b)+x (.core v (!b))=1 := by
 cases b
 · exact hp.1 v
 · simpa [Nat.add_comm] using hp.1 v
theorem necessity_lucky {n} (H : Fin n → Fin n → Bool) (hi : ∀ i,H i i=false)
 (x : V n → Nat) (hb : binary x) (hr : resolved H x) : lucky H x := by
 have hp := resolving_forces_pairs H hi x hb hr
 intro v w hadj
 have hvw : v≠w := by intro he; subst w; simp [hi] at hadj
 have h1 : ∃ b, x (.core v b)=1 := by
   have h := hp.1 v
   by_cases he : x (.core v false)=1
   · exact ⟨false,he⟩
   · exact ⟨true,by omega⟩
 have h2 : ∃ b, x (.core w b)=1 := by
   have h := hp.1 w
   by_cases he : x (.core w false)=1
   · exact ⟨false,he⟩
   · exact ⟨true,by omega⟩
 obtain ⟨b,hb1⟩ := h1
 obtain ⟨c,hc1⟩ := h2
 have he := hr (.core v b) (.core w c) (by simp [adj,hvw,hadj])
 rw [core_count H hi,core_count H hi,coreSum_eq_deg H x hp,coreSum_eq_deg H x hp] at he
 have hm1 := core_pair_mate x hp v b
 have hm2 := core_pair_mate x hp w c
 omega
theorem deg_bound {n} (H : Fin n → Fin n → Bool) (hi : ∀ i,H i i=false) (v : Fin n) :
 deg H v ≤ n-1 := by
 unfold deg
 let f : Fin n → Nat := fun i => if H v i then 1 else 0
 have hh := Finset.sum_erase_add (s:=Finset.univ) f (Finset.mem_univ v)
 have hf : f v=0 := by simp [f,hi]
 rw [hf,add_zero] at hh
 change ∑ i : Fin n, f i ≤ n-1
 rw [← hh]
 calc
  ∑ i ∈ Finset.univ.erase v, f i ≤ ∑ _i ∈ Finset.univ.erase v, (1:Nat) := by
    apply Finset.sum_le_sum
    intro i _
    unfold f
    split <;> omega
  _ = n-1 := by simp
theorem varSum_bound {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (hb : binary x) (v : Fin n) :
 varSum H x v ≤ deg H v := by
 unfold varSum deg
 apply Finset.sum_le_sum
 intro i _
 cases H v i <;> simp
 exact hb (.var i)
theorem baseSum_bound {n} (x : V n → Nat) (hb : binary x) : baseSum x ≤ n := by
 unfold baseSum
 calc
  ∑ i : Fin n, x (.var i) ≤ ∑ _i : Fin n, (1:Nat) := Finset.sum_le_sum (fun i _=>hb (.var i))
  _ = n := by simp
theorem pair_totals {n} (x : V n → Nat) (hp : pairs x) :
 coreTotal x=n ∧ commonTotal x=2*n+3 ∧ privTotal x=n := by
 unfold coreTotal commonTotal privTotal
 simp_rw [hp.1,hp.2.1,hp.2.2]
 simp
theorem all_count_bounds {n} (H : Fin n → Fin n → Bool) (hi : ∀ i,H i i=false)
 (x : V n → Nat) (hb : binary x) (hp : pairs x) :
 (∀ v b, z H x (.core v b) ≤ 2*n) ∧
 (∀ i b, z H x (.common i b) ≤ n+2) ∧
 (∀ i b, z H x (.priv i b) ≤ 3) ∧
 (∀ v, 2*n+4 ≤ z H x (.var v) ∧ z H x (.var v) ≤ (2*n+3)+n+1) ∧
 (2*n+3+2*n ≤ z H x .hub) := by
 have ht := pair_totals x hp
 have hh := hb .hub
 refine ⟨?_,?_,?_,?_,?_⟩
 · intro v b
   rw [core_count H hi,coreSum_eq_deg H x hp]
   have h1 := deg_bound H hi v
   have h2 := varSum_bound H x hb v
   have h3 := hb (.core v (!b))
   have hn : 0 < n := Nat.pos_of_ne_zero (fun h => by subst n; exact Fin.elim0 v)
   omega
 · intro i b
   rw [common_count]
   have h1 := baseSum_bound x hb
   have h2 := hb (.common i (!b))
   omega
 · intro i b
   rw [private_count]
   have h1 := hb (.var i)
   have h2 := hb (.priv i (!b))
   omega
 · intro v
   rw [variable_count,coreSum_eq_deg H x hp,ht.2.1]
   have h1 := deg_bound H hi v
   have h2 := hp.2.2 v
   have hn : 0 < n := Nat.pos_of_ne_zero (fun h => by subst n; exact Fin.elim0 v)
   omega
 · rw [hub_count,ht.1,ht.2.1,ht.2.2]
   omega
theorem core_edge_resolved {n} (H : Fin n → Fin n → Bool) (hi : ∀ i,H i i=false)
 (x : V n → Nat) (hp : pairs x) (hl : lucky H x)
 (v w : Fin n) (b c : Bool) (he : adj H (.core v b) (.core w c)=true) :
 x (.core v b)≠x (.core w c) ∨ z H x (.core v b)≠z H x (.core w c) := by
 by_cases hvw : v=w
 · subst w
   have hb := hp.1 v
   simp [adj] at he
   left
   cases b <;> cases c <;> simp_all <;> omega
 · have hH : H v w=true := by simpa [adj,hvw] using he
   by_cases hx : x (.core v b)=x (.core w c)
   · right
     rw [core_count H hi,core_count H hi,coreSum_eq_deg H x hp,coreSum_eq_deg H x hp]
     have hm1 := core_pair_mate x hp v b
     have hm2 := core_pair_mate x hp w c
     have h := hl v w hH
     omega
   · exact Or.inl hx
theorem common_edge_resolved {n} (H : Fin n → Fin n → Bool)
 (x : V n → Nat) (hp : pairs x) (i j : Fin (2*n+3)) (b c : Bool)
 (he : adj H (.common i b) (.common j c)=true) :
 x (.common i b)≠x (.common j c) := by
 simp [adj] at he
 obtain ⟨hij,hbc⟩ := he
 subst j
 have hx := hp.2.1 i
 cases b <;> cases c <;> simp_all <;> omega
theorem priv_edge_resolved {n} (H : Fin n → Fin n → Bool)
 (x : V n → Nat) (hp : pairs x) (i j : Fin n) (b c : Bool)
 (he : adj H (.priv i b) (.priv j c)=true) :
 x (.priv i b)≠x (.priv j c) := by
 simp [adj] at he
 obtain ⟨hij,hbc⟩ := he
 subst j
 have hx := hp.2.2 i
 cases b <;> cases c <;> simp_all <;> omega
theorem sufficient_resolving {n} (hn : 2 ≤ n) (H : Fin n → Fin n → Bool)
 (hi : ∀ i,H i i=false) (x : V n → Nat) (hb : binary x) (hp : pairs x) (hl : lucky H x) :
 resolved H x := by
 obtain ⟨hc,hcmm,hpvt,hvar,hhub⟩ := all_count_bounds H hi x hb hp
 intro u w he
 cases u with
 | core v b =>
   cases w with
   | core w c => exact core_edge_resolved H hi x hp hl v w b c he
   | var w => right; have h1:=hc v b; have h2:=(hvar w).1; omega
   | common i c => simp [adj] at he
   | priv i c => simp [adj] at he
   | hub => right; have h1:=hc v b; omega
 | var v =>
   cases w with
   | core w c => right; have h1:=hc w c; have h2:=(hvar v).1; omega
   | var w => simp [adj] at he
   | common i c => right; have h1:=hcmm i c; have h2:=(hvar v).1; omega
   | priv i c => right; have h1:=hpvt i c; have h2:=(hvar v).1; omega
   | hub => right; have h1:=(hvar v).2; omega
 | common i b =>
   cases w with
   | core w c => simp [adj] at he
   | var w => right; have h1:=hcmm i b; have h2:=(hvar w).1; omega
   | common j c => exact Or.inl (common_edge_resolved H x hp i j b c he)
   | priv j c => simp [adj] at he
   | hub => right; have h1:=hcmm i b; omega
 | priv i b =>
   cases w with
   | core w c => simp [adj] at he
   | var w => right; have h1:=hpvt i b; have h2:=(hvar w).1; omega
   | common j c => simp [adj] at he
   | priv j c => exact Or.inl (priv_edge_resolved H x hp i j b c he)
   | hub => right; have h1:=hpvt i b; omega
 | hub =>
   cases w with
   | core w c => right; have h1:=hc w c; omega
   | var w => right; have h1:=(hvar w).2; omega
   | common i c => right; have h1:=hcmm i c; omega
   | priv i c => right; have h1:=hpvt i c; omega
   | hub => simp [adj] at he
theorem exact_resolving_iff {n} (hn : 2 ≤ n) (H : Fin n → Fin n → Bool)
 (hi : ∀ i,H i i=false) (x : V n → Nat) (hb : binary x) :
 resolved H x ↔ pairs x ∧ lucky H x := by
 constructor
 · intro hr
   exact ⟨resolving_forces_pairs H hi x hb hr,necessity_lucky H hi x hb hr⟩
 · rintro ⟨hp,hl⟩
   exact sufficient_resolving hn H hi x hb hp hl
def vertexBits {n} (b : Fin n → Nat) : V n → Nat
 | .core _ t | .common _ t | .priv _ t => if t then 1 else 0
 | .var v => b v
 | .hub => 0
def luckyBinary {n} (H : Fin n → Fin n → Bool) (b : Fin n → Nat) : Prop :=
 (∀ v,b v ≤ 1) ∧ ∀ v w,H v w=true →
   (∑ i : Fin n, if H v i then 1+b i else 0) ≠
   (∑ i : Fin n, if H w i then 1+b i else 0)
theorem exact_lucky_sum {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (v : Fin n) :
 deg H v+varSum H x v=∑ i : Fin n, if H v i then 1+x (.var i) else 0 := by
 unfold deg varSum
 rw [← Finset.sum_add_distrib]
 apply Finset.sum_congr rfl
 intro i _
 cases H v i <;> simp
theorem existence_equivalence {n} (hn : 2 ≤ n) (H : Fin n → Fin n → Bool)
 (hi : ∀ i,H i i=false) :
 (∃ x : V n → Nat,binary x ∧ resolved H x) ↔ (∃ b : Fin n → Nat,luckyBinary H b) := by
 constructor
 · rintro ⟨x,hb,hr⟩
   have hl := necessity_lucky H hi x hb hr
   refine ⟨fun v => x (.var v),fun v => hb (.var v),?_⟩
   intro v w h
   have h1 := hl v w h
   rwa [exact_lucky_sum,exact_lucky_sum] at h1
 · rintro ⟨b,hb,hl⟩
   refine ⟨vertexBits b,?_,?_⟩
   · intro v
     cases v <;> simp [vertexBits,hb] <;> split <;> omega
   · apply sufficient_resolving hn H hi
     · intro v
       cases v <;> simp [vertexBits,hb] <;> split <;> omega
     · exact ⟨fun _=>rfl,fun _=>rfl,fun _=>rfl⟩
     · intro v w h
       rw [exact_lucky_sum,exact_lucky_sum]
       exact hl v w h
def vEquiv (n : Nat) : V n ≃ (Fin n × Bool) ⊕ (Fin n ⊕ ((Fin (2*n+3) × Bool) ⊕ ((Fin n × Bool) ⊕ Unit))) where
 toFun
  | .core i b => .inl (i,b)
  | .var i => .inr (.inl i)
  | .common i b => .inr (.inr (.inl (i,b)))
  | .priv i b => .inr (.inr (.inr (.inl (i,b))))
  | .hub => .inr (.inr (.inr (.inr ())))
 invFun
  | .inl (i,b) => .core i b
  | .inr (.inl i) => .var i
  | .inr (.inr (.inl (i,b))) => .common i b
  | .inr (.inr (.inr (.inl (i,b)))) => .priv i b
  | .inr (.inr (.inr (.inr ()))) => .hub
 left_inv v := by cases v <;> rfl
 right_inv v := by
   rcases v with a | b
   · rcases a with ⟨i,t⟩; rfl
   · rcases b with a | b
     · rfl
     · rcases b with a | b
       · rcases a with ⟨i,t⟩; rfl
       · rcases b with a | b
         · rcases a with ⟨i,t⟩; rfl
         · cases b; rfl
theorem actual_vertex_count (n : Nat) : Fintype.card (V n) = 9*n+7 := by
 rw [Fintype.card_congr (vEquiv n)]
 simp
 omega
theorem actual_neighbor_sum {n} (H : Fin n → Fin n → Bool) (x : V n → Nat) (v : V n) :
 z H x v=∑ u : V n, term H x v u := by
 rw [← Equiv.sum_comp (vEquiv n).symm (term H x v)]
 unfold z
 simp only [Fintype.sum_sum_type,Fintype.sum_prod_type,Fintype.sum_bool,Fintype.sum_unique]
 simp [vEquiv,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc]
theorem adj_irreflexive {n} (H : Fin n → Fin n → Bool) (v : V n) :
 adj H v v=false := by cases v <;> simp [adj]
theorem adj_symmetric {n} (H : Fin n → Fin n → Bool) (hs : ∀ i j,H i j=H j i) (u v : V n) :
 adj H u v=adj H v u := by
 cases u <;> cases v <;> simp [adj,eq_comm,hs]
 all_goals rename_i i b j c; cases b <;> cases c <;> simp [eq_comm]
end LuckyGadgetFormal
#print axioms LuckyGadgetFormal.core_count
#print axioms LuckyGadgetFormal.variable_count
#print axioms LuckyGadgetFormal.common_count
#print axioms LuckyGadgetFormal.private_count
#print axioms LuckyGadgetFormal.hub_count
#print axioms LuckyGadgetFormal.resolving_forces_pairs
#print axioms LuckyGadgetFormal.coreSum_eq_deg
#print axioms LuckyGadgetFormal.core_pair_mate
#print axioms LuckyGadgetFormal.necessity_lucky
#print axioms LuckyGadgetFormal.deg_bound
#print axioms LuckyGadgetFormal.varSum_bound
#print axioms LuckyGadgetFormal.baseSum_bound
#print axioms LuckyGadgetFormal.pair_totals
#print axioms LuckyGadgetFormal.all_count_bounds
#print axioms LuckyGadgetFormal.core_edge_resolved
#print axioms LuckyGadgetFormal.common_edge_resolved
#print axioms LuckyGadgetFormal.priv_edge_resolved
#print axioms LuckyGadgetFormal.sufficient_resolving
#print axioms LuckyGadgetFormal.exact_resolving_iff
#print axioms LuckyGadgetFormal.exact_lucky_sum
#print axioms LuckyGadgetFormal.existence_equivalence
#print axioms LuckyGadgetFormal.actual_vertex_count
#print axioms LuckyGadgetFormal.actual_neighbor_sum
#print axioms LuckyGadgetFormal.adj_irreflexive
#print axioms LuckyGadgetFormal.adj_symmetric
