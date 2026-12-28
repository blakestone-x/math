import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

namespace OCTLower
open Finset
open scoped BigOperators

abbrev M (r : ℕ) := 2*r+1
abbrev Local (r : ℕ) := (Bool × Fin (M r)) ⊕ Bool
abbrev Vertex (r t : ℕ) := Fin t × Local r

def ring {r t : ℕ} (j : Fin t) (l : Bool) (i : Fin (M r)) : Vertex r t := (j,.inl (l,i))
def port {r t : ℕ} (j : Fin t) (b : Bool) : Vertex r t := (j,.inr b)

def cyc {r : ℕ} (i j : Fin (M r)) : Prop :=
  i.val+1=j.val ∨ j.val+1=i.val ∨ (i.val=0 ∧ j.val+1=M r) ∨ (j.val=0 ∧ i.val+1=M r)

def localAdj {r : ℕ} : Local r → Local r → Prop
| .inl (l,i),.inl (l',j) => (l=l' ∧ cyc i j) ∨ (l≠l' ∧ i=j ∧ i.val≠0)
| .inl (l,i),.inr p => i.val=0 ∧ l=p
| .inr p,.inl (l,i) => i.val=0 ∧ l=p
| .inr p,.inr q => p≠q

def bridge {r t : ℕ} (x y : Vertex r t) : Prop :=
  x.1.val+1=y.1.val ∧ x.2=.inr true ∧ y.2=.inr false

def Adj {r t : ℕ} (x y : Vertex r t) : Prop :=
  (x.1=y.1 ∧ localAdj x.2 y.2) ∨ bridge x y ∨ bridge y x

def IsOCT {r t : ℕ} (D : Finset (Vertex r t)) : Prop :=
  ∃ c : Vertex r t → Bool, ∀ x y, Adj x y → x∉D → y∉D → c x≠c y

theorem cyc_symm {r : ℕ} (i j : Fin (M r)) : cyc i j → cyc j i := by
  unfold cyc
  tauto

theorem cyc_irrefl {r : ℕ} (hr : 1≤r) (i : Fin (M r)) : ¬cyc i i := by
  unfold cyc M
  have := i.isLt
  omega

theorem adj_symm {r t : ℕ} (x y : Vertex r t) : Adj x y → Adj y x := by
  rintro (⟨h,he⟩|h|h)
  · left
    refine ⟨h.symm,?_⟩
    obtain ⟨j,x⟩ := x
    obtain ⟨k,y⟩ := y
    rcases x with ⟨l,i⟩|p <;> rcases y with ⟨l',i'⟩|p'
    · rcases he with ⟨hl,hc⟩|⟨hl,hi,hz⟩
      · exact Or.inl ⟨hl.symm,cyc_symm _ _ hc⟩
      · exact Or.inr ⟨hl.symm,hi.symm,hi ▸ hz⟩
    · exact he
    · exact he
    · exact Ne.symm he
  · exact Or.inr (Or.inr h)
  · exact Or.inr (Or.inl h)

theorem adj_irrefl {r t : ℕ} (hr : 1≤r) (x : Vertex r t) : ¬ Adj x x := by
  intro he
  rcases he with ⟨_,h⟩|h|h
  · obtain ⟨j,x⟩ := x
    rcases x with ⟨l,i⟩|p
    · rcases h with ⟨_,hc⟩|⟨hh,_,_⟩
      · exact cyc_irrefl hr i hc
      · exact hh rfl
    · exact h rfl
  · have := h.1; omega
  · have := h.1; omega

theorem ring_adj {r t : ℕ} (b : Fin t) (l : Bool) (i j : Fin (M r)) (h : cyc i j) :
    Adj (ring b l i) (ring b l j) := Or.inl ⟨rfl,Or.inl ⟨rfl,h⟩⟩

theorem rung_adj {r t : ℕ} (b : Fin t) (i : Fin (M r)) (hi : i.val≠0) :
    Adj (ring b false i) (ring b true i) := Or.inl ⟨rfl,Or.inr ⟨by decide,rfl,hi⟩⟩

def dist {r : ℕ} (i j : Fin (M r)) : ℕ :=
  if i.val≤j.val then j.val-i.val else M r+j.val-i.val

theorem dist_adj_parity {r : ℕ} (d i j : Fin (M r)) (hi : i≠d) (hj : j≠d)
    (h : cyc i j) : dist d i %2 ≠ dist d j %2 := by
  have hi' : i.val≠d.val := fun h => hi (Fin.ext h)
  have hj' : j.val≠d.val := fun h => hj (Fin.ext h)
  have hdi := d.isLt; have hii := i.isLt; have hjj := j.isLt
  unfold cyc at h
  unfold dist
  unfold M at *
  rcases h with h|h|h|h <;> split_ifs <;> omega

def targetCol {r : ℕ} (i : Fin r) : Fin (M r) := ⟨2*i.val,by unfold M; have := i.isLt; omega⟩

def target {r t : ℕ} (a : Fin t→Fin r) : Finset (Vertex r t) :=
  univ.image (fun q : Fin t × Bool => ring q.1 q.2 (targetCol (a q.1)))

theorem target_mem_iff {r t : ℕ} (a : Fin t→Fin r) (x : Vertex r t) :
    x∈target a ↔ ∃ j : Fin t, ∃ l : Bool, x=ring j l (targetCol (a j)) := by
  unfold target
  constructor
  · intro h
    obtain ⟨⟨j,l⟩,_,rfl⟩ := mem_image.mp h
    exact ⟨j,l,rfl⟩
  · rintro ⟨j,l,rfl⟩
    exact mem_image.mpr ⟨(j,l),mem_univ _,rfl⟩

theorem target_ring_mem {r t : ℕ} (a : Fin t→Fin r) (j : Fin t) (l : Bool) (i : Fin (M r)) :
    ring j l i ∈ target a ↔ i=targetCol (a j) := by
  rw [target_mem_iff]
  constructor
  · rintro ⟨j',l',h⟩
    simp [ring] at h
    obtain ⟨rfl,rfl,hi⟩ := h
    exact hi
  · intro h; subst i; exact ⟨j,l,rfl⟩

theorem target_port_notMem {r t : ℕ} (a : Fin t→Fin r) (j : Fin t) (l : Bool) :
    port j l ∉ target a := by simp [target_mem_iff,port,ring]

theorem target_card {r t : ℕ} (a : Fin t→Fin r) : (target a).card=2*t := by
  unfold target
  rw [card_image_of_injective]
  · simp [Fintype.card_prod,Nat.mul_comm]
  · intro x y h
    obtain ⟨j,l⟩ := x
    obtain ⟨j',l'⟩ := y
    simp [ring] at h
    exact Prod.ext h.1 h.2.1

def alignedColor {r t : ℕ} (a : Fin t→Fin r) (x : Vertex r t) : Bool :=
  match x.2 with
  | .inl (l,i) => xor (decide (dist (targetCol (a x.1)) i%2 = dist (targetCol (a x.1)) 0%2)) l
  | .inr p => p

theorem xor_cancel_neq (a b c : Bool) (h : a≠b) : xor a c≠xor b c := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem parity_eq_neq (u v w : ℕ) (h : u%2≠v%2) :
    decide (u%2=w%2) ≠ decide (v%2=w%2) := by
  by_cases ha : u%2=w%2 <;> by_cases hb : v%2=w%2 <;> simp_all; omega

theorem aligned_oct {r t : ℕ} (a : Fin t→Fin r) : IsOCT (target a) := by
  refine ⟨alignedColor a,?_⟩
  intro x y hxy hx hy
  rcases hxy with ⟨hblock,hlocal⟩|hbridge|hbridge
  · obtain ⟨j,x⟩ := x
    obtain ⟨k,y⟩ := y
    change j=k at hblock
    subst k
    rcases x with ⟨l,i⟩|p <;> rcases y with ⟨l',i'⟩|p'
    · rcases hlocal with ⟨hl,hcyc⟩|⟨hl,hi,hz⟩
      · subst l'
        have hi : i ≠ targetCol (a j) := by
          intro h
          exact hx ((target_ring_mem a j l i).mpr h)
        have hj : i' ≠ targetCol (a j) := by
          intro h
          exact hy ((target_ring_mem a j l i').mpr h)
        exact xor_cancel_neq _ _ _ (parity_eq_neq _ _ _ (dist_adj_parity _ _ _ hi hj hcyc))
      · subst i'
        change xor _ l ≠ xor _ l'
        cases l <;> cases l' <;> simp_all
    · obtain ⟨hi,hl⟩ := hlocal
      subst p'
      have hi' : i=0 := Fin.ext hi
      subst i
      cases l <;> simp [alignedColor]
    · obtain ⟨hi,hl⟩ := hlocal
      subst p
      have hi' : i'=0 := Fin.ext hi
      subst i'
      cases l' <;> simp [alignedColor]
    · exact hlocal
  · obtain ⟨_,hx',hy'⟩ := hbridge
    simp [alignedColor,hx',hy']
  · obtain ⟨_,hy',hx'⟩ := hbridge
    simp [alignedColor,hx',hy']

theorem vertex_card (r t : ℕ) : Fintype.card (Vertex r t)= (4*r+4)*t := by
  simp [Vertex,Local,M,Fintype.card_prod,Fintype.card_sum]
  ring

#print axioms M
#print axioms Local
#print axioms Vertex
#print axioms ring
#print axioms port
#print axioms cyc
#print axioms localAdj
#print axioms bridge
#print axioms Adj
#print axioms IsOCT
#print axioms cyc_symm
#print axioms cyc_irrefl
#print axioms adj_symm
#print axioms adj_irrefl
#print axioms ring_adj
#print axioms rung_adj
#print axioms dist
#print axioms dist_adj_parity
#print axioms targetCol
#print axioms target
#print axioms target_mem_iff
#print axioms target_ring_mem
#print axioms target_port_notMem
#print axioms target_card
#print axioms alignedColor
#print axioms xor_cancel_neq
#print axioms parity_eq_neq
#print axioms aligned_oct
#print axioms vertex_card

end OCTLower
