import Mathlib.Combinatorics.SimpleGraph.Bipartite
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
namespace FarrHost
variable {V E:Type*}

abbrev Vert (V E:Type*) (t:E→ℕ) := V⊕(Σ e:E,Fin (t e-1))

def vertex (src dst:E→V) (t:E→ℕ) (e:E) (i:ℕ) : Vert V E t :=
  if h0:i=0 then Sum.inl (src e)
  else if h:i<t e then Sum.inr ⟨e,⟨i-1,by omega⟩⟩ else Sum.inl (dst e)

def parity (t:E→ℕ) : Vert V E t→ZMod 2
  | Sum.inl _=>0
  | Sum.inr x=>((x.2.val+1:ℕ):ZMod 2)

theorem vertex_parity (src dst:E→V) (t:E→ℕ) (heven:∀e,(t e:ZMod 2)=0)
    (e:E) (i:ℕ) (hi:i≤t e) :
    parity t (vertex src dst t e i)=(i:ZMod 2) := by
  unfold vertex
  split_ifs with h0 h
  · subst i; simp [parity]
  · change (((i-1+1:ℕ):ZMod 2))=(i:ZMod 2)
    rw [show i-1+1=i by omega]
  · have H:i=t e:=by omega
    rw [H,heven]
    rfl

def pathAdj (src dst:E→V) (t:E→ℕ) (x y:Vert V E t) : Prop :=
  ∃e:E,∃i<t e,(x=vertex src dst t e i ∧ y=vertex src dst t e (i+1)) ∨
    (y=vertex src dst t e i ∧ x=vertex src dst t e (i+1))

theorem path_adj_parity (src dst:E→V) (t:E→ℕ) (heven:∀e,(t e:ZMod 2)=0)
    (x y:Vert V E t) (ha:pathAdj src dst t x y) : parity t x≠parity t y := by
  obtain ⟨e,i,hi,H⟩:=ha
  have H1:=vertex_parity src dst t heven e i hi.le
  have H2:=vertex_parity src dst t heven e (i+1) (by omega)
  have H3:(i:ZMod 2)≠((i+1:ℕ):ZMod 2) := by
    rw [Nat.cast_add,Nat.cast_one]
    intro he
    simp at he
  rcases H with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · rwa [H1,H2]
  · rw [H2,H1]; exact H3.symm

def expandedGraph (src dst:E→V) (t:E→ℕ) (heven:∀e,(t e:ZMod 2)=0) : SimpleGraph (Vert V E t) where
  Adj:=pathAdj src dst t
  symm:=by
    intro x y ha
    obtain ⟨e,i,hi,H⟩:=ha
    exact ⟨e,i,hi,H.symm⟩
  loopless:=⟨fun x hx=>path_adj_parity src dst t heven x x hx rfl⟩

theorem even_subdivision_bipartite (src dst:E→V) (t:E→ℕ) (heven:∀e,(t e:ZMod 2)=0) :
    (expandedGraph src dst t heven).IsBipartite := by
  let C:(expandedGraph src dst t heven).Coloring (ZMod 2) :=
    SimpleGraph.Coloring.mk (parity t) (fun h=>path_adj_parity src dst t heven _ _ h)
  have H:=C.colorable
  simpa using H


theorem host_vertex_count [Fintype V] [Fintype E] (t:E→ℕ) :
    Fintype.card (Vert V E t)=Fintype.card V+∑e:E,(t e-1) := by
  rw [Fintype.card_sum,Fintype.card_sigma]
  simp

theorem vertex_injective (src dst:E→V) (t:E→ℕ) (e:E) (hnd:src e≠dst e)
    (i j:ℕ) (hi:i≤t e) (hj:j≤t e) (he:vertex src dst t e i=vertex src dst t e j) : i=j := by
  unfold vertex at he
  split_ifs at he with hi0 hit hj0 hjt hj0 hjt
  all_goals try simp_all
  all_goals omega

theorem internal_identifies_edge (src dst:E→V) (t:E→ℕ) (e e':E) (i j:ℕ)
    (hi : 0 < i) (hit : i < t e) (he:vertex src dst t e i=vertex src dst t e' j) : e=e' := by
  unfold vertex at he
  rw [dif_neg hi.ne',dif_pos hit] at he
  split_ifs at he with h0 h
  exact congrArg Sigma.fst (Sum.inr.inj he)

theorem physical_edge_unique (src dst:E→V) (t:E→ℕ)
    (hnd:∀e,src e≠dst e) (hlen:∀e,2≤t e)
    (e e':E) (i j:ℕ) (hi:i<t e) (hj:j<t e')
    (he:(vertex src dst t e i=vertex src dst t e' j ∧
      vertex src dst t e (i+1)=vertex src dst t e' (j+1)) ∨
      (vertex src dst t e i=vertex src dst t e' (j+1) ∧
      vertex src dst t e (i+1)=vertex src dst t e' j)) : e=e' ∧ i=j := by
  have hEq:e=e' := by
    rcases he with ⟨h1,h2⟩|⟨h1,h2⟩
    · by_cases h0:i=0
      · exact internal_identifies_edge src dst t e e' (i+1) (j+1) (by omega)
          (by have H:=hlen e; omega) h2
      · exact internal_identifies_edge src dst t e e' i j (by omega) hi h1
    · by_cases h0:i=0
      · exact internal_identifies_edge src dst t e e' (i+1) j (by omega)
          (by have H:=hlen e; omega) h2
      · exact internal_identifies_edge src dst t e e' i (j+1) (by omega) hi h1
  subst e'
  refine ⟨rfl,?_⟩
  rcases he with ⟨h1,_⟩|⟨h1,h2⟩
  · exact vertex_injective src dst t e (hnd e) i j hi.le hj.le h1
  · have H1:=vertex_injective src dst t e (hnd e) i (j+1) hi.le (by omega) h1
    have H2:=vertex_injective src dst t e (hnd e) (i+1) j (by omega) hj.le h2
    omega


def edgeLabel (src dst:E→V) (t:E→ℕ) (heven:∀e,(t e:ZMod 2)=0) (p:Σe:E,Fin (t e)) :
    (expandedGraph src dst t heven).edgeSet :=
  ⟨s(vertex src dst t p.1 p.2.val,vertex src dst t p.1 (p.2.val+1)),
    (SimpleGraph.mem_edgeSet (G:=expandedGraph src dst t heven)).mpr ⟨p.1,p.2.val,p.2.isLt,Or.inl ⟨rfl,rfl⟩⟩⟩

theorem edge_label_bijective (src dst:E→V) (t:E→ℕ) (heven:∀e,(t e:ZMod 2)=0)
    (hnd:∀e,src e≠dst e) (hlen:∀e,2≤t e) :
    Function.Bijective (edgeLabel src dst t heven) := by
  constructor
  · rintro ⟨e,i⟩ ⟨e',j⟩ H
    have HH:=congrArg Subtype.val H
    change s(vertex src dst t e i.val,vertex src dst t e (i.val+1))=s(vertex src dst t e' j.val,vertex src dst t e' (j.val+1)) at HH
    have hsym:=(Sym2.mk_eq_mk_iff (p:=(vertex src dst t e i.val,vertex src dst t e (i.val+1)))
      (q:=(vertex src dst t e' j.val,vertex src dst t e' (j.val+1)))).mp HH
    have H':e=e' ∧ i.val=j.val := by
      apply physical_edge_unique src dst t hnd hlen e e' i.val j.val i.isLt j.isLt
      rcases hsym with h|h
      · exact Or.inl ⟨congrArg Prod.fst h,congrArg Prod.snd h⟩
      · exact Or.inr ⟨congrArg Prod.fst h,congrArg Prod.snd h⟩
    obtain ⟨rfl,Hv⟩:=H'
    have Hij:i=j:=Fin.ext Hv
    subst j
    rfl
  · rintro ⟨x,hx⟩
    induction x using Sym2.inductionOn with
    | hf a b =>
      obtain ⟨e,i,hi,he⟩:=(SimpleGraph.mem_edgeSet (G:=expandedGraph src dst t heven)).mp hx
      refine ⟨⟨e,⟨i,hi⟩⟩,?_⟩
      apply Subtype.ext
      change s(vertex src dst t e i,vertex src dst t e (i+1))=s(a,b)
      apply (Sym2.mk_eq_mk_iff (p:=(vertex src dst t e i,vertex src dst t e (i+1))) (q:=(a,b))).2
      rcases he with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
      · exact Or.inl rfl
      · exact Or.inr rfl

noncomputable def edgeLabelEquiv (src dst:E→V) (t:E→ℕ) (heven:∀e,(t e:ZMod 2)=0)
    (hnd:∀e,src e≠dst e) (hlen:∀e,2≤t e) :
    (Σe:E,Fin (t e)) ≃ (expandedGraph src dst t heven).edgeSet :=
  Equiv.ofBijective (edgeLabel src dst t heven) (edge_label_bijective src dst t heven hnd hlen)

theorem exact_host_edge_count [Fintype E] (src dst:E→V) (t:E→ℕ) (heven:∀e,(t e:ZMod 2)=0)
    (hnd:∀e,src e≠dst e) (hlen:∀e,2≤t e) :
    Nat.card (expandedGraph src dst t heven).edgeSet=∑e:E,t e := by
  rw [←Nat.card_congr (edgeLabelEquiv src dst t heven hnd hlen),Nat.card_eq_fintype_card,Fintype.card_sigma]
  simp

end FarrHost

#print axioms FarrHost.vertex_parity
#print axioms FarrHost.path_adj_parity
#print axioms FarrHost.even_subdivision_bipartite

#print axioms FarrHost.host_vertex_count
#print axioms FarrHost.vertex_injective
#print axioms FarrHost.internal_identifies_edge
#print axioms FarrHost.physical_edge_unique

#print axioms FarrHost.edge_label_bijective
#print axioms FarrHost.exact_host_edge_count
