import Mathlib
import RiisAllBiasFixedCountFormal
open Finset Classical
open scoped BigOperators
noncomputable section
namespace RiisAllBiasFixedCount
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisRenewalMean RiisKernelIdentity
open RiisP16Normalization (posSet zeroSet posSet_properties zeroSet_properties)
set_option maxHeartbeats 3000000

theorem all_true_of_ones (w : Bits) (n : Nat) (H : ones w n=n) : ∀ i<n,w i=true := by
  have Hsub : oneSet w n⊆range n:=by intro i hi;exact (mem_filter.mp hi).1
  have Hcard : (range n).card≤(oneSet w n).card := by rw [←ones_card,H,card_range]
  have EQ:=eq_of_subset_of_card_le Hsub Hcard
  intro i hi
  have Hmem:i∈oneSet w n:=by rw [EQ];exact mem_range.mpr hi
  exact (mem_filter.mp Hmem).2

theorem ones_prefix_all_true (w : Bits) (n : Nat) (H : ∀ i<n,w i=true) : ones w n=n := by
  unfold ones
  calc
    _ = ∑ i∈range n, (1:Nat) := by apply sum_congr rfl;intro i hi;simp [H i (mem_range.mp hi)]
    _ = _ := by simp

theorem normalized_pure_power (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n : Nat)
    (H : ones w n=n) : coin p w n*mean (lawOf hp hq w n)=∑ k∈range n,p^k := by
  unfold mean
  rw [mul_sum]
  apply sum_congr rfl
  intro d hd
  have hdn := mem_range.mp hd
  have HA:=all_true_of_ones w n H
  have HB:ones w (n-d)=n-d:=ones_prefix_all_true w _ (fun i hi=> HA i (by omega))
  have HO : overlap w n d := by
    intro i hi
    rw [HA i (by omega),HA (d+i) (by omega)]
  change coin p w n*(ret p w n d/coin p w n)=p^d
  rw [suffix_formula p hp hq w n d hdn.le,if_pos HO,H,HB,Nat.sub_self,Nat.sub_self,Nat.sub_zero,pow_zero,mul_one,show n-(n-d)=d by omega]
  field_simp [(RiisRenewalMean.coin_pos hp hq w n).ne']

theorem fixed_count_equality_iff (p : Real) (hp : 0<p) (hq : p<1) (w : Bits) (n : Nat)
    (ho : 2≤ones w n) : coin p w n*mean (lawOf hp hq w n)=∑ k∈range (ones w n),p^k ↔ ones w n=n := by
  constructor
  · intro H
    by_contra! h
    have E:=ones_le w n
    exact (ne_of_lt (normalized_fixed_count_strict p hp hq w n ho (by omega))) H
  · intro H
    rw [H]
    exact normalized_pure_power p hp hq w n H

def centered (b : Nat) : Bits := fun i=>decide (i=b)

theorem centered_ones (b k : Nat) : ones (centered b) k=if b<k then 1 else 0 := by
  rw [ones_card]
  by_cases H:b<k
  · have E : oneSet (centered b) k={b} := by
      ext i
      change (i∈(range k).filter (fun j=>centered b j=true)) ↔ i∈({b}:Finset Nat)
      rw [mem_filter,mem_singleton]
      simp only [mem_range,centered,decide_eq_true_eq]
      constructor
      · exact And.right
      · intro T;subst i;exact ⟨H,rfl⟩
    simp [E,H]
  · have E : oneSet (centered b) k=∅ := by
      apply eq_empty_iff_forall_not_mem.mpr
      intro i hi
      have E:=mem_filter.mp hi
      have T:i=b:=by simpa [centered] using E.2
      have U:=mem_range.mp E.1
      omega
    simp [E,H]

theorem centered_overlap (b d : Nat) (hd : d≤2*b+1) : overlap (centered b) (2*b+1) d ↔ d=0 ∨ b<d := by
  constructor
  · intro H
    by_contra! hh
    have E:=H (b-d) (by omega)
    simp [centered,show d+(b-d)=b by omega,show b-d≠b by omega] at E
  · intro H
    rcases H with rfl|H
    · simp [overlap]
    · intro i hi
      simp [centered,show d+i≠b by omega,show i≠b by omega]

/-- Every scalar candidate for the singleton upper envelope is attained
    by the centered word of that radius. -/
theorem centered_normalized_exact (p : Real) (hp : 0<p) (hq : p<1) (b : Nat) :
    coin p (centered b) (2*b+1)*mean (lawOf hp hq (centered b) (2*b+1))=1+(1-p)^b-(1-p)^(2*b) := by
  let q:=1-p
  let w:=centered b
  let n:=2*b+1
  have Hn:0<n:=by omega
  have Hw:ones w n=1:=by simp [w,n,centered_ones,show b<2*b+1 by omega]
  have Hzero : ∀ d∈zeroSet w n,b<d ∧ d<n := by
    intro d hd
    have E:=zeroSet_properties w n d hd
    exact ⟨by rcases (centered_overlap b d E.2.1.le).1 E.2.2.1 with h|h <;> omega,E.2.1⟩
  have Hset:zeroSet w n=(range b).image (fun i=>b+1+i) := by
    ext d
    constructor
    · intro H
      have T:=Hzero d H
      exact mem_image.mpr ⟨d-(b+1),mem_range.mpr (by omega),by omega⟩
    · intro H
      obtain ⟨i,hi,rfl⟩:=mem_image.mp H
      have Hi:=mem_range.mp hi
      apply mem_filter.mpr
      refine ⟨mem_erase.mpr ⟨by omega,mem_range.mpr (by omega)⟩,?_,?_⟩
      · exact (centered_overlap b (b+1+i) (by omega)).2 (Or.inr (by omega))
      · simp [w,centered_ones,show ¬b<n-(b+1+i) by omega]
  have Hpos : posSet w n=∅ := by
    apply eq_empty_iff_forall_not_mem.mpr
    intro d hd
    have E:=posSet_properties w n d hd
    have Hbb : border w n (n-d):=⟨by omega,by rw [show n-(n-d)=d by omega];exact E.2.2.1⟩
    have T:=proper_border_positive_strict w (show n-d<n by omega) Hbb E.2.2.2
    omega
  rw [split_normalized p hp hq w n Hn,Hpos,sum_empty,add_zero,Hset,sum_image]
  · have E : (∑ i∈range b,ret p w n (b+1+i))=p*q^b*(∑ i∈range b,q^i) := by
      rw [mul_sum]
      apply sum_congr rfl
      intro i hi
      have Hi:=mem_range.mp hi
      have Hov:overlap w n (b+1+i):=(centered_overlap b _ (by omega)).2 (Or.inr (by omega))
      have Ho:ones w (n-(b+1+i))=0:=by simp [w,centered_ones,show ¬b<n-(b+1+i) by omega]
      rw [suffix_formula p hp hq w n _ (by omega),if_pos Hov,Hw,Ho,Nat.sub_zero,pow_one,Nat.sub_zero,show n-1-(n-(b+1+i))=b+i by omega]
      change p*q^(b+i)=p*q^b*q^i
      rw [pow_add,mul_assoc]
    rw [E]
    have HG:=geom_sum_mul_neg q b
    have HH : p*(∑ i∈range b,q^i)=1-q^b:=by dsimp [q] at HG ⊢;linarith
    change 1+p*q^b*(∑ i∈range b,q^i)=1+q^b-q^(2*b)
    rw [show p*q^b*(∑ i∈range b,q^i)=q^b*(p*(∑ i∈range b,q^i)) by ring,HH,show 2*b=b+b by omega,pow_add]
    ring
  · intro a ha c hc eq;omega

end RiisAllBiasFixedCount
#print axioms RiisAllBiasFixedCount.fixed_count_equality_iff
#print axioms RiisAllBiasFixedCount.centered_normalized_exact
