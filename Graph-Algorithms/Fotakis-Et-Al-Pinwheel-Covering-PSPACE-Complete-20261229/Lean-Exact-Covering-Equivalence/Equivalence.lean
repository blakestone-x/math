import Forward
open scoped BigOperators
namespace PinwheelDaily
open PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

-- End-to-end mathematical equivalence for the explicit transformed instance, not a machine complexity statement.
theorem exact_covering_equivalence (hw : 0<w) (b δ : I→ℕ) (Δ bmax L : ℕ)
    (hb : ∀ i,1≤b i) (hbmax : ∀ i,b i≤bmax) (hδΔ : ∀ i,δ i≤Δ) (hL : 0<L) (hbL : bmax≤L) (hdiv : ∀ i,b i∣L)
    (hΔ : 2*Δ<PinwheelDyadic.frame w k) (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ))
    (hlarge : 2*(Fintype.card I:ℤ)*Δ*bmax<PinwheelDyadic.frame w k)
    (hTlarge : 16*(2*Δ*(Fintype.card I*bmax+w)+1)<(PinwheelDyadic.frame w k).toNat)
    (hcut : Fintype.card I*(2*(4*(L*w^(Fintype.card I)+10*L+20)*(2*Δ*(Fintype.card I*bmax+w)+1))+1)<(PinwheelDyadic.frame w k).toNat) :
    (∃ p : I→ℤ,∃ R : ℤ→I→Fin w→Prop,PerpetualProfile b δ p R) ↔
      ∃ word : ℕ→Labels I w k, ∀ n m : ℕ,n<m→word n=word m→PinwheelDyadic.minGap (w:=w) k (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) (word n)≤(m:ℤ)-n := by
  classical
  letI : NeZero w := ⟨hw.ne'⟩
  have hb0 : ∀ i,0<b i := fun i=>by have hh:=hb i; omega
  constructor
  · rintro ⟨p,R,hR⟩
    obtain ⟨sched,hsched⟩ := perpetual_to_schedule b δ p R hR L hL hb0 hdiv hsat
    refine ⟨fun n=>PinwheelDyadic.placement k sched (n:ℤ),?_⟩
    intro n m hnm he
    exact PinwheelDyadic.placement_valid k sched _ _ hsched n m (by exact_mod_cast hnm) he
  · rintro ⟨word,hword⟩
    obtain ⟨lo,hi,p,R,hLen,hR⟩ := reverse_arbitrary_daily word hw b δ Δ bmax L hword hb hbmax hδΔ hL hbL hdiv hΔ hsat hlarge hTlarge hcut
    obtain ⟨S,hS,_,_,_⟩ := finite_to_perpetual b δ lo hi p R hR bmax L hb0 hbmax hL hdiv hLen
    exact ⟨p,S,hS⟩
end PinwheelDaily

#print axioms PinwheelDaily.exact_covering_equivalence
