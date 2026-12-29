import Periodize
open scoped BigOperators
namespace PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

-- No periodicity hypothesis: any feasible one-sided word on the transformed explicit labels entails a finite Daily schedule.
theorem reverse_arbitrary_daily (word : ℕ→Labels I w k) (hw : 0<w)
    (b δ : I→ℕ) (Δ bmax L : ℕ)
    (hcov : ∀ n m : ℕ,n<m→word n=word m→PinwheelDyadic.minGap (w:=w) k (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) (word n)≤(m:ℤ)-n)
    (hb : ∀ i,1≤b i) (hbmax : ∀ i,b i≤bmax) (hδΔ : ∀ i,δ i≤Δ) (hL : 0<L) (hbL : bmax≤L) (hdiv : ∀ i,b i∣L)
    (hΔ : 2*Δ<PinwheelDyadic.frame w k) (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ))
    (hlarge : 2*(Fintype.card I:ℤ)*Δ*bmax<PinwheelDyadic.frame w k)
    (hTlarge : 16*(2*Δ*(Fintype.card I*bmax+w)+1)<(PinwheelDyadic.frame w k).toNat)
    (hcut : Fintype.card I*(2*(4*(L*w^(Fintype.card I)+10*L+20)*(2*Δ*(Fintype.card I*bmax+w)+1))+1)<(PinwheelDyadic.frame w k).toNat) :
    ∃ lo hi : ℤ,∃ p : I→ℤ,∃ R : ℤ→I→Fin w→Prop,
      hi+1-lo>(bmax:ℤ)+(L:ℤ)*w^(Fintype.card I) ∧ FiniteDailyProfile b δ lo hi p R := by
  classical
  letI : NeZero w := ⟨hw.ne'⟩
  let d : Labels I w k→ℕ := fun j=>(PinwheelDyadic.minGap (w:=w) k (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) j).toNat
  have hd : ∀ j,0<PinwheelDyadic.minGap (w:=w) k (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) j := by
    apply PinwheelDyadic.minGap_positive k _ _ (fun i=>by exact_mod_cast hb i)
    intro i
    change 2*(δ i:ℤ)<PinwheelDyadic.frame w k
    have hh : (δ i:ℤ)≤Δ := by exact_mod_cast hδΔ i
    omega
  have hdc : ∀ j,(d j:ℤ)=PinwheelDyadic.minGap (w:=w) k (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) j := fun j=>Int.toNat_of_nonneg (le_of_lt (hd j))
  let M:=∑ j,d j
  have hM : ∀ j,d j≤M := fun j=>Finset.single_le_sum (fun _ _=>Nat.zero_le _) (Finset.mem_univ j)
  have hcov' : ∀ n m : ℕ,n<m→word n=word m→d (word n)≤m-n := by
    intro n m hnm he
    have hh := hcov n m hnm he
    rw [←hdc] at hh
    omega
  obtain ⟨P,v,hP,hp,hv⟩ := periodic_cover_exists word d M hM hcov'
  letI : NeZero P := ⟨hP.ne'⟩
  have hv' : covering v (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) := by
    intro n m hnm he
    rw [←hdc]
    exact hv n m hnm he
  exact reverse_finite_daily v P hP hp hw b δ Δ bmax L hv' hb hbmax hδΔ hL hbL hdiv hΔ hsat hlarge hTlarge hcut
end PinwheelGap

#print axioms PinwheelGap.reverse_arbitrary_daily
