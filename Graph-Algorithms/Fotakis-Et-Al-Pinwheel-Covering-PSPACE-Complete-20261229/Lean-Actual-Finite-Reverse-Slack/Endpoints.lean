import Mathlib.Tactic.Positivity
import Average
namespace Pinwheel

-- Not belonging to the explicit bad-gap union forces every covering gap to be short.
theorem endpoint_gap_short {P : ℕ} [NeZero P] {K : Type*} [Fintype K] [DecidableEq K]
    (start : K→Fin P) (g b : K→ℕ) (i : K) (r : ℕ) (hr : r<g i)
    (h : stepSlot (start i) r∉badGapSlots start g b) : g i≤2*b i := by
  by_contra! hh
  apply h
  apply Finset.mem_biUnion.mpr
  refine ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hh⟩,Finset.mem_image.mpr ⟨r,Finset.mem_range.mpr hr,rfl⟩⟩

-- Covering half-open gap intervals give actual near-endpoint occurrence witnesses.
theorem endpoint_brackets (s e B u v g h : ℤ) (_hB : 0<B) (hwindow : 4*B≤e-s)
    (hs : u≤s ∧ s<u+g) (he : v≤e ∧ e<v+h) (hg : g≤2*B) (hh : h≤2*B) :
    ∃ first last : ℤ, (first=u ∨ first=u+g) ∧ last=v ∧ s≤first ∧ first≤s+2*B ∧ e-2*B≤last ∧ last≤e ∧ first≤last := by
  by_cases h : u=s
  · exact ⟨u,v,Or.inl rfl,rfl,by omega,by omega,by omega,he.1,by omega⟩
  · exact ⟨u+g,v,Or.inr rfl,rfl,by omega,by omega,by omega,he.1,by omega⟩

theorem day_shift (T γ v k : ℤ) (hT : 0<T) : day T γ (v+k*T)=day T γ v+k := by
  unfold day
  rw [show v+k*T-γ=v-γ+k*T from by ring, Int.add_mul_ediv_right _ _ (ne_of_gt hT)]

theorem day_mono (T γ : ℤ) (hT : 0<T) : Monotone (day T γ) := by
  intro u v huv
  unfold day
  apply (Int.le_ediv_iff_mul_le hT).mpr
  exact (Int.ediv_mul_le _ (ne_of_gt hT)).trans (by omega)

theorem retained_day_bracket (T γ s e a z b L : ℤ) (hT : 0<T) (_hb : 0<b) (hbL : b≤L)
    (ha : s≤a ∧ a≤s+2*T*b) (hz : e-2*T*b≤z ∧ z≤e) (t : ℤ)
    (hlo : day T γ s+2*L+4≤t) (hhi : t≤day T γ e-2*L-4) : day T γ a<t ∧ t<day T γ z := by
  have hm := day_mono T γ hT
  have h1 := hm ha.2
  have h2 := hm hz.1
  rw [show s+2*T*b=s+(2*b)*T from by ring,day_shift T γ s (2*b) hT] at h1
  rw [show e-2*T*b=e+(-2*b)*T from by ring,day_shift T γ e (-2*b) hT] at h2
  omega

-- Exact window day-span lower bound and number of complete retained days.
theorem retained_length (T γ s Ω L : ℤ) (hT : 0<T) (_hΩ : 0<Ω) :
    let e := s+Ω*T-1
    let lo := day T γ s+2*L+4
    let hi := day T γ e-2*L-4
    hi+1-lo≥Ω-4*L-8 := by
  dsimp
  have he : s+(Ω-1)*T≤s+Ω*T-1 := by
    have hh : 1≤T := by omega
    nlinarith
  have hh := day_mono T γ hT he
  rw [day_shift T γ s (Ω-1) hT] at hh
  omega

-- Arithmetic parameter choice from the source yields the strictly long enough retained window.
theorem retained_source_bound (T γ s L w n bmax : ℤ) (hT : 0<T) (hL : 0<L) (hw : 0<w) (_hn : 0≤n) (hb : bmax≤L) :
    let Ω := L*w^n.toNat+10*L+20
    let e := s+Ω*T-1
    day T γ e-2*L-4+1-(day T γ s+2*L+4)>bmax+L*w^n.toNat := by
  have hpos : 0 < L*w^n.toNat+10*L+20 := by positivity
  have hh := retained_length T γ s (L*w^n.toNat+10*L+20) L hT hpos
  dsimp at hh ⊢
  omega
end Pinwheel

#print axioms Pinwheel.endpoint_gap_short
#print axioms Pinwheel.endpoint_brackets
#print axioms Pinwheel.day_shift
#print axioms Pinwheel.day_mono
#print axioms Pinwheel.retained_day_bracket
#print axioms Pinwheel.retained_length
#print axioms Pinwheel.retained_source_bound
