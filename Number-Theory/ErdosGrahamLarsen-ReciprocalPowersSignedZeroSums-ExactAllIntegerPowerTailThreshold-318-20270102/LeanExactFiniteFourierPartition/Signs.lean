import Necessary
open scoped BigOperators
namespace Erdos318
def SignedZeroProperty (A : Set ℕ) (w : ℕ→ℝ) : Prop :=
  ∀ f : ℕ→Bool,(∃ n∈A,f n=true)→(∃ n∈A,f n=false)→
    ∃ V : Finset ℕ,(↑V : Set ℕ)⊆A ∧ V.Nonempty ∧
      (∑ n∈V,(if f n then w n else -w n))=0
theorem signed_partition_iff_signed_zero {A : Set ℕ} {w : ℕ→ℝ} (hpos : ∀ n∈A,0<w n) :
    SignedPartitionProperty A w ↔ SignedZeroProperty A w := by
  classical
  constructor
  · intro hp f htrue hfalse
    let X : Set ℕ := {n∈A|f n=true}
    obtain ⟨n,hn,hfn⟩ := htrue
    obtain ⟨m,hm,hfm⟩ := hfalse
    obtain ⟨U,V,hU,hV,hUn,hVn,heq⟩ := hp X (fun x hx=>hx.1)
      ⟨n,hn,hfn⟩ ⟨m,hm,by simp [X,hfm]⟩
    have hdis : Disjoint U V := Finset.disjoint_left.mpr (fun n hu hv=>(hV hv).2 (hU hu))
    refine ⟨U∪V,?_,hUn.mono Finset.subset_union_left,?_⟩
    · intro i hi
      rcases Finset.mem_union.mp hi with hu|hv
      · exact (hU hu).1
      · exact (hV hv).1
    · rw [Finset.sum_union hdis]
      have hsumU : (∑ n∈U,(if f n then w n else -w n))=weightSum w U := by
        apply Finset.sum_congr rfl
        intro i hi
        simp [(hU hi).2]
      have hsumV : (∑ n∈V,(if f n then w n else -w n))= -weightSum w V := by
        unfold weightSum
        rw [←Finset.sum_neg_distrib]
        apply Finset.sum_congr rfl
        intro i hi
        have hfi : f i=false := by
          cases h : f i
          · rfl
          · exact False.elim ((hV hi).2 ⟨(hV hi).1,h⟩)
        simp [hfi]
      rw [hsumU,hsumV,heq]; ring
  · intro hp X hX hXne hXcomp
    let f : ℕ→Bool := fun n=>decide (n∈X)
    obtain ⟨n,hn⟩ := hXne
    obtain ⟨m,hm⟩ := hXcomp
    obtain ⟨V,hV,hVne,hzero⟩ := hp f ⟨n,hX hn,by simp [f,hn]⟩
      ⟨m,hm.1,by simp [f,hm.2]⟩
    let U := V.filter (fun n=>n∈X)
    let T := V.filter (fun n=>n∉X)
    have hU : (↑U : Set ℕ)⊆X := fun n hn=>(Finset.mem_filter.mp hn).2
    have hT : (↑T : Set ℕ)⊆A\X := fun n hn=>⟨hV (Finset.mem_filter.mp hn).1,(Finset.mem_filter.mp hn).2⟩
    have heq : weightSum w U=weightSum w T := by
      unfold U T weightSum
      simp only [Finset.sum_filter]
      have hz : (∑ i∈V,((if i∈X then w i else 0)-(if i∉X then w i else 0)))=0 := by
        calc
          _ = ∑ i∈V,(if f i then w i else -w i) := by
            apply Finset.sum_congr rfl
            intro i hi
            by_cases h : i∈X <;> simp [f,h]
          _ = _ := hzero
      rw [Finset.sum_sub_distrib] at hz
      linarith
    have hne : U.Nonempty ∨ T.Nonempty := by
      obtain ⟨i,hi⟩ := hVne
      by_cases hx : i∈X
      · exact Or.inl ⟨i,Finset.mem_filter.mpr ⟨hi,hx⟩⟩
      · exact Or.inr ⟨i,Finset.mem_filter.mpr ⟨hi,hx⟩⟩
    have hsumpos : 0<weightSum w U := by
      rcases hne with hU|hT
      · exact weightSum_pos _ (fun i hi=>hpos i (hX ((Finset.mem_filter.mp hi).2))) hU
      · rw [heq]
        exact weightSum_pos _ (fun i hi=>hpos i (hV ((Finset.mem_filter.mp hi).1))) hT
    refine ⟨U,T,hU,hT,?_,?_,heq⟩
    · by_contra hh
      simp [weightSum,Finset.not_nonempty_iff_eq_empty.mp hh] at hsumpos
    · by_contra hh
      rw [heq] at hsumpos
      simp [weightSum,Finset.not_nonempty_iff_eq_empty.mp hh] at hsumpos
theorem full_integer_signed_zero_necessary {r M : ℕ} (hr : 1<r) (hM : 0<M)
    (hp : SignedZeroProperty (Set.Ici M) (reciprocalPower r)) :
    reciprocalPower r M<∑' n,tailWeight (Set.Ici M) (reciprocalPower r) M n := by
  apply full_integer_tail_necessary hr hM
  apply (signed_partition_iff_signed_zero (fun n hn=>reciprocalPower_pos (lt_of_lt_of_le hM hn))).mpr hp
end Erdos318

#print axioms Erdos318.SignedZeroProperty
#print axioms Erdos318.signed_partition_iff_signed_zero
#print axioms Erdos318.full_integer_signed_zero_necessary
