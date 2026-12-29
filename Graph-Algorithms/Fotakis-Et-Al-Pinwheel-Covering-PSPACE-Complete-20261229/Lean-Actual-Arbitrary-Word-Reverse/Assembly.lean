import Profile
open scoped BigOperators
namespace PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

-- Literal extracted phase profile on the whole retained interval of an arbitrary transformed covering word.
theorem reverse_profile (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) [NeZero P] (hw : 0<w)
    (b δ : I→ℕ) (Δ bmax L : ℕ) (hcov : covering word (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)))
    (hb : ∀ i,1≤b i) (hbmax : ∀ i,b i≤bmax) (hδΔ : ∀ i,δ i≤Δ) (hL : 0<L) (hbL : bmax≤L)
    (hΔ : 2*Δ<PinwheelDyadic.frame w k) (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ))
    (hlarge : 2*(Fintype.card I:ℤ)*Δ*bmax<PinwheelDyadic.frame w k)
    (hTlarge : 16*(2*Δ*(Fintype.card I*bmax+w)+1)<(PinwheelDyadic.frame w k).toNat)
    (hcut : Fintype.card I*(2*(4*(L*w^(Fintype.card I)+10*L+20)*(2*Δ*(Fintype.card I*bmax+w)+1))+1)<(PinwheelDyadic.frame w k).toNat) :
    ∃ γ lo hi : ℤ,∃ p : I→ℤ,
      hi+1-lo>(bmax:ℤ)+(L:ℤ)*w^(Fintype.card I) ∧
      ∀ t,lo≤t→t≤hi→∀ i,
        (Pinwheel.due (p i) (b i:ℤ) t ↔ ∃ u,dayVisit word (PinwheelDyadic.frame w k) γ i t u) ∧
        (∀ u v,dayVisit word (PinwheelDyadic.frame w k) γ i t u→dayVisit word (PinwheelDyadic.frame w k) γ i t v→u=v) := by
  classical
  let T := (PinwheelDyadic.frame w k).toNat
  let A := 2*Δ*(Fintype.card I*bmax+w)
  let Ω := L*w^(Fintype.card I)+10*L+20
  let E := 4*Ω*(A+1)
  let W := Ω*T
  have hTz : 0<PinwheelDyadic.frame w k := PinwheelDyadic.frame_pos hw k
  have hT : 0<T := by dsimp [T]; omega
  have hTcast : (T:ℤ)=PinwheelDyadic.frame w k := Int.toNat_of_nonneg (le_of_lt hTz)
  have hΩ : 0<Ω := by dsimp [Ω]; omega
  have hW : 0<W := Nat.mul_pos hΩ hT
  have hpos := actual_presence word P hP hp hw (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) hcov Δ bmax (fun i=>by change (1:ℤ)≤b i; exact_mod_cast hb i) (fun i=>by change (b i:ℤ)≤bmax; exact_mod_cast hbmax i) (fun _=>by positivity) (fun i=>by change (δ i:ℤ)≤Δ; exact_mod_cast hδΔ i) hΔ (by simpa [one_div] using hsat) hlarge
  obtain ⟨s,hsdev,hsbad,hebad⟩ := actual_good_window word P hP hp hw b δ Δ bmax Ω hcov hb hbmax hδΔ hΔ hsat hlarge hTlarge
  change Pinwheel.windowDev (deviationAt word P hP hp T b) W s≤E at hsdev
  change s∉actualBad word P hP hp T b at hsbad
  change Pinwheel.stepSlot s (W-1)∉actualBad word P hP hp T b at hebad
  let e : ℤ := (s.val:ℤ)+W-1
  have hsbad' : residue P hP s.val∉actualBad word P hP hp T b := by rw [residue_id]; exact hsbad
  have hebad' : residue P hP e∉actualBad word P hP hp T b := by
    rw [show e=(s.val:ℤ)+((W-1:ℕ):ℤ) from by dsimp [e]; omega,residue_step,residue_id]
    exact hebad
  have hwidth : ∀ i,4*(T:ℤ)*b i≤e-(s.val:ℤ) := by
    intro i
    have hh : 4*b i+1≤Ω := by have h1:=hbmax i; dsimp [Ω]; omega
    have hm := Nat.mul_le_mul_right T hh
    have hm' : (4*b i+1)*T≤W := hm
    have hh' : 0<(T:ℤ) := by exact_mod_cast hT
    dsimp [e]
    have hcast : (((4*b i+1)*T:ℕ):ℤ)≤W := by exact_mod_cast hm'
    push_cast at hcast
    nlinarith
  have hbr : ∀ i : I, ∃ a z : ℤ,word a=Sum.inl i ∧ word z=Sum.inl i ∧ (s.val:ℤ)≤a ∧ a≤(s.val:ℤ)+2*(T:ℤ)*b i ∧ e-2*(T:ℤ)*b i≤z ∧ z≤e ∧ a≤z := by
    intro i
    exact actual_bracketed word P hP hp T b i (hpos i) s.val e hT (by have hh:=hb i; omega) (hwidth i) hsbad' hebad'
  choose a z ha hz ha0 ha1 hz0 hz1 haz using hbr
  have hvisit : ∀ i : I, ∃ m,visit word P hP hp (Sum.inl i) (a i) (ha i) m=z i := fun i=>visits_complete word P hP hp _ _ (ha i) _ (hz i) (haz i)
  choose m hm using hvisit
  let v : I→ℕ→ℤ := fun i=>visit word P hP hp (Sum.inl i) (a i) (ha i)
  have hdev : ∀ i, ∑ j∈Finset.range (m i),|v i (j+1)-v i j-(T:ℤ)*b i|≤(E:ℤ) := by
    intro i
    apply window_visit_deviation word P hP hp T b i (a i) (ha i) (m i) W E s (ha0 i) _ hsdev
    rw [hm i]
    have hh := hz1 i
    dsimp [e] at hh
    omega
  obtain ⟨γ,hγ0,hγT,havoid⟩ := Pinwheel.choose_cut a (E:ℤ) (T:ℤ) (by exact_mod_cast hT) (by exact_mod_cast hcut)
  have hd : ∀ i j,j≤m i→Pinwheel.day (T:ℤ) γ (v i j)=Pinwheel.day (T:ℤ) γ (a i)+(j:ℤ)*b i := by
    intro i j hj
    have hh := Pinwheel.bounded_deviation (v i) ((T:ℤ)*b i) E (m i) j hj (hdev i)
    have hh' := Pinwheel.day_progression (v i) T γ E (b i) (by exact_mod_cast hT) hγ0 hγT (by simpa [v,visit_zero] using havoid i) j hh
    simpa [v,visit_zero] using hh'
  let lo := Pinwheel.day (T:ℤ) γ s.val+2*(L:ℤ)+4
  let hi := Pinwheel.day (T:ℤ) γ e-2*(L:ℤ)-4
  have hLen : hi+1-lo>(bmax:ℤ)+(L:ℤ)*w^(Fintype.card I) := by
    have hh := Pinwheel.retained_source_bound (T:ℤ) γ s.val L w (Fintype.card I) bmax (by exact_mod_cast hT) (by exact_mod_cast hL) (by exact_mod_cast hw) (by positivity) (by exact_mod_cast hbL)
    dsimp at hh
    change Pinwheel.day (T:ℤ) γ ((s.val:ℤ)+(Ω:ℤ)*T-1)-2*(L:ℤ)-4+1-(Pinwheel.day T γ s.val+2*(L:ℤ)+4)>_ at hh
    have heq : e=(s.val:ℤ)+(Ω:ℤ)*T-1 := by dsimp [e,W]
    rw [←heq] at hh
    exact hh
  refine ⟨γ,lo,hi,fun i=>Pinwheel.day T γ (a i),hLen,?_⟩
  intro t htlo hthi i
  have hbr' := Pinwheel.retained_day_bracket T γ s.val e (a i) (z i) (b i) L (by exact_mod_cast hT) (by have hh:=hb i; exact_mod_cast (show 0<b i by omega)) (by have hh: b i≤L:=(hbmax i).trans hbL; exact_mod_cast hh) ⟨ha0 i,ha1 i⟩ ⟨hz0 i,hz1 i⟩ t htlo hthi
  have hprof := actual_profile word P hP hp i (a i) (ha i) T γ (b i) (by exact_mod_cast hT) (by have hh:=hb i; exact_mod_cast (show 0<b i by omega)) (m i) (hd i) t hbr'.1 (by rw [hm i]; exact hbr'.2)
  simpa only [hTcast] using hprof
end PinwheelGap

#print axioms PinwheelGap.reverse_profile
