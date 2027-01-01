import TiePartition
namespace CSR.Tie
open scoped BigOperators

theorem dominant_exists {s : ℕ} (T : Table s) (l : List (Edge s)) (a : ℕ) (b : Bool)
    (ha : 12791≤a) (hA : dictionary T≤23*a) (hp : l.length≤23*a)
    (hs : monotoneWord (l.flatMap (label T)))
    (hc : 2*a*a≤(l.flatMap (label T)).count b) :
    ∃ e : Edge s, pure b (label T e) ∧
      (∀ f : Edge s,pure b (label T f) → (label T f).length≤(label T e).length) ∧
      a≤23*(label T e).length := by
  classical
  let S : Finset (Edge s) := Finset.univ.filter (fun e=>pure b (label T e))
  have he : (l.map (fun e=>mixedBits b (label T e))).sum≤dictionary T := by
    have h := mixed_bits_sum_bound (label T) l (dictionary T) hs
      (fun e _ _=>edge_length_le T e)
    cases b <;> omega
  have hpart:=count_partition_sum (label T) l b
  have hS : S.Nonempty := by
    by_contra H
    have hn : ∀e : Edge s,¬pure b (label T e) := by
      intro e he
      exact H ⟨e,Finset.mem_filter.mpr ⟨Finset.mem_univ _,he⟩⟩
    have hz : (l.map (fun e=>pureLen b (label T e))).sum=0 := by
      apply List.sum_eq_zero
      intro x hx
      obtain ⟨e,_,rfl⟩:=List.mem_map.mp hx
      simp [pureLen,hn]
    rw [hz] at hpart
    have hpure : 2*a*a≤23*a := by omega
    nlinarith
  obtain ⟨e,heS,hem⟩:=Finset.exists_max_image S (fun e=>(label T e).length) hS
  have hep : pure b (label T e) := (Finset.mem_filter.mp heS).2
  have hmax : ∀f : Edge s,pure b (label T f) → (label T f).length≤(label T e).length :=
    fun f hf=>hem f (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hf⟩)
  refine ⟨e,hep,hmax,?_⟩
  have hplen := pure_length_bound (label T) l b (label T e).length (fun f _ hf=>hmax f hf)
  have hpn : (l.map (fun e=>pureStep b (label T e))).sum≤l.length := by
    have H:=pure_steps_sum (label T) l
    cases b <;> omega
  have hm:=Nat.mul_le_mul_left (label T e).length (hpn.trans hp)
  have hbound : 2*a*a ≤ (label T e).length*(23*a)+23*a := by omega
  by_contra! H
  have hprod:=Nat.mul_lt_mul_of_pos_right H (show 0<a by omega)
  nlinarith

end CSR.Tie
#print axioms CSR.Tie.dominant_exists
