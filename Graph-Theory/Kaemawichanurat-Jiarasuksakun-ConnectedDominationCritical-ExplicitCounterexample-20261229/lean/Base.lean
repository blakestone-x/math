import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Tactic.DeriveFintype
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
namespace DomCrit
open Finset SimpleGraph

inductive Kind where
| c | d | a | b | x
deriving DecidableEq, Fintype
open Kind
abbrev V (r:ℕ):=Fin r × Kind

def IsC : Kind→Prop | c=>True | d=>True | _=>False
def IsI : Kind→Prop | a=>True | b=>True | _=>False
def Local : Kind→Kind→Prop
| c,a=>True | a,c=>True
| a,x=>True | x,a=>True
| x,b=>True | b,x=>True
| b,d=>True | d,b=>True
| _,_=>False

def base (r:ℕ):SimpleGraph (V r) where
  Adj u v:=u≠v ∧ ((IsC u.2 ∧ IsC v.2)∨(u.1=v.1∧Local u.2 v.2))
  symm:=by
    rintro ⟨i,k⟩ ⟨j,l⟩ h
    refine ⟨h.1.symm,?_⟩
    rcases h.2 with ⟨hu,hv⟩|⟨he,hL⟩
    · exact Or.inl ⟨hv,hu⟩
    · exact Or.inr ⟨he.symm,by cases k <;> cases l <;> simp_all [Local]⟩
  loopless:=⟨fun u h=>h.1 rfl⟩

def CD {W:Type*} [DecidableEq W] (G:SimpleGraph W) (D:Finset W):Prop :=
  (G.induce (D:Set W)).Connected ∧ ∀ u:W,u∈D∨∃ v∈D,G.Adj u v

theorem induced_adj_reach {W:Type*} [DecidableEq W] {G:SimpleGraph W} {D:Finset W}
    {u v:W} (hu:u∈D) (hv:v∈D) (he:G.Adj u v):
    (G.induce (D:Set W)).Reachable ⟨u,hu⟩ ⟨v,hv⟩ := (show (G.induce (D:Set W)).Adj ⟨u,hu⟩ ⟨v,hv⟩ from he).reachable

theorem conn_from_root {W:Type*} [DecidableEq W] {G:SimpleGraph W} {D:Finset W}
    (u:W) (hu:u∈D)
    (h:∀ v:W,∀ hv:v∈D,(G.induce (D:Set W)).Reachable ⟨u,hu⟩ ⟨v,hv⟩):
    (G.induce (D:Set W)).Connected := by
  rw [connected_iff_exists_forall_reachable]
  exact ⟨⟨u,hu⟩,fun v=>h v v.2⟩

theorem walk_preserve {W:Type*} {G:SimpleGraph W} {u v:W}
    (p:G.Walk u v) (P:W→Prop) (h:∀ u v,G.Adj u v→P u→P v) (hu:P u):P v:=by
  induction p with
  | nil=>exact hu
  | cons hAdj p ih=>exact ih (h _ _ hAdj hu)

theorem conn_cross {W:Type*} [DecidableEq W] {G:SimpleGraph W} {D:Finset W}
    (h:(G.induce (D:Set W)).Connected) (P:W→Prop) {u v:W}
    (hu:u∈D) (hv:v∈D) (hPu:P u) (hPv:¬ P v):
    ∃ i∈D,∃ j∈D,P i∧¬P j∧G.Adj i j:=by
  classical
  by_contra hn
  obtain ⟨p⟩:=h ⟨u,hu⟩ ⟨v,hv⟩
  apply hPv
  apply walk_preserve p (fun w=>P w.1) _ hPu
  intro i j hij hi
  by_contra hj
  exact hn ⟨i.1,i.2,j.1,j.2,hi,hj,hij⟩

theorem conn_neighbor {W:Type*} [DecidableEq W] {G:SimpleGraph W} {D:Finset W}
    (h:(G.induce (D:Set W)).Connected) {u v:W}
    (hu:u∈D) (hv:v∈D) (hne:u≠v):
    ∃ j∈D,G.Adj u j := by
  obtain ⟨i,hi,j,hj,hui,_,he⟩:=conn_cross h (fun w=>w=u) hu hv rfl hne.symm
  subst i
  exact ⟨j,hj,he⟩

theorem base_clique {r:ℕ} {u v:V r} (hu:IsC u.2) (hv:IsC v.2) (hne:u≠v):
    (base r).Adj u v:=⟨hne,Or.inl ⟨hu,hv⟩⟩

theorem base_I_indep {r:ℕ} {u v:V r} (hu:IsI u.2) (hv:IsI v.2):¬(base r).Adj u v:=by
  rcases u with ⟨i,k⟩; rcases v with ⟨j,l⟩
  cases k <;> cases l <;> simp_all [IsI,IsC,Local,base]

theorem base_between {r:ℕ} {u v:V r} (he:(base r).Adj u v) (hne:u.1≠v.1):IsC u.2:=by
  rcases he.2 with ⟨hu,_⟩|⟨he,_⟩
  · exact hu
  · exact False.elim (hne he)

theorem base_x_neighbors {r:ℕ} {i:Fin r} {v:V r} (h:(base r).Adj (i,x) v):
    v=(i,a)∨v=(i,b):=by
  rcases v with ⟨j,k⟩
  cases k <;> simp_all [base,IsC,Local,Prod.ext_iff]

theorem base_a_neighbors {r:ℕ} {i:Fin r} {v:V r} (h:(base r).Adj (i,a) v):
    v=(i,c)∨v=(i,x):=by
  rcases v with ⟨j,k⟩
  cases k <;> simp_all [base,IsC,Local,Prod.ext_iff]

theorem base_b_neighbors {r:ℕ} {i:Fin r} {v:V r} (h:(base r).Adj (i,b) v):
    v=(i,d)∨v=(i,x):=by
  rcases v with ⟨j,k⟩
  cases k <;> simp_all [base,IsC,Local,Prod.ext_iff]

theorem CD_mono {W:Type*} [DecidableEq W] {G H:SimpleGraph W} {D:Finset W}
    (hle:G≤H) (h:CD G D):CD H D:=by
  refine ⟨h.1.mono (fun _ _ h=>hle h),?_⟩
  intro u
  rcases h.2 u with hu|⟨v,hv,he⟩
  · exact Or.inl hu
  · exact Or.inr ⟨v,hv,hle he⟩
end DomCrit

#print axioms DomCrit.induced_adj_reach
#print axioms DomCrit.conn_from_root
#print axioms DomCrit.walk_preserve
#print axioms DomCrit.conn_cross
#print axioms DomCrit.conn_neighbor
#print axioms DomCrit.base_clique
#print axioms DomCrit.base_I_indep
#print axioms DomCrit.base_between
#print axioms DomCrit.base_x_neighbors
#print axioms DomCrit.base_a_neighbors
#print axioms DomCrit.base_b_neighbors
#print axioms DomCrit.CD_mono
