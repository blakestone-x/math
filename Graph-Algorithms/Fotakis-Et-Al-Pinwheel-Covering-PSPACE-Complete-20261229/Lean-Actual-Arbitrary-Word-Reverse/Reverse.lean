import DayRanks
open scoped BigOperators
namespace PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

-- Reflected rank model: origin-source hour is w-r, with original ascent bound.
def FiniteDailyProfile (b δ : I→ℕ) (lo hi : ℤ) (p : I→ℤ) (R : ℤ→I→Fin w→Prop) : Prop :=
    (∀ t,lo≤t→t≤hi→∀ i,Pinwheel.due (p i) (b i:ℤ) t ↔ ∃ r,R t i r) ∧
    (∀ t, lo ≤ t → t ≤ hi → ∀ (i : I) (r q : Fin w), R t i r → R t i q → r = q) ∧
    (∀ t,lo≤t→t≤hi→∀ i j r,R t i r→R t j r→i=j) ∧
    (∀ t i r q,lo≤t→t+(b i:ℤ)≤hi→R t i r→R (t+b i) i q→(w:ℤ)-q.val-((w:ℤ)-r.val)≤δ i)

-- Actual transformed periodic covering word entails a finite source Daily schedule of the required length.
theorem reverse_finite_daily (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) [NeZero P] (hw : 0<w)
    (b δ : I→ℕ) (Δ bmax L : ℕ) (hcov : covering word (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)))
    (hb : ∀ i,1≤b i) (hbmax : ∀ i,b i≤bmax) (hδΔ : ∀ i,δ i≤Δ) (hL : 0<L) (hbL : bmax≤L) (hdiv : ∀ i,b i∣L)
    (hΔ : 2*Δ<PinwheelDyadic.frame w k) (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ))
    (hlarge : 2*(Fintype.card I:ℤ)*Δ*bmax<PinwheelDyadic.frame w k)
    (hTlarge : 16*(2*Δ*(Fintype.card I*bmax+w)+1)<(PinwheelDyadic.frame w k).toNat)
    (hcut : Fintype.card I*(2*(4*(L*w^(Fintype.card I)+10*L+20)*(2*Δ*(Fintype.card I*bmax+w)+1))+1)<(PinwheelDyadic.frame w k).toNat) :
    ∃ lo hi : ℤ,∃ p : I→ℤ,∃ R : ℤ→I→Fin w→Prop,
      hi+1-lo>(bmax:ℤ)+(L:ℤ)*w^(Fintype.card I) ∧ FiniteDailyProfile b δ lo hi p R := by
  classical
  let T := PinwheelDyadic.frame w k
  have hT : 0<T := PinwheelDyadic.frame_pos hw k
  have hwindow : ∀ s,w≤(Pinwheel.payloadSlots word s T).card := by
    intro s
    exact Pinwheel.clocks_force_payload word (PinwheelDyadic.clockGap w k) T w hT
      (PinwheelDyadic.clockGap_pos hw k) (PinwheelDyadic.clockGap_dvd k)
      (fun j n m hn hm hnm=>by have hh:=hcov n m hnm (hn.trans hm.symm); rw [hn] at hh; exact hh)
      (PinwheelDyadic.clock_quota hw k) s
  obtain ⟨γ,lo,hi,p,hLen,hprof⟩ := reverse_profile word P hP hp hw b δ Δ bmax L hcov hb hbmax hδΔ hL hbL hΔ hsat hlarge hTlarge hcut
  have hcount : ∀ t,lo≤t→t≤hi→(daySlots word T γ t).card=Pinwheel.dueCount p (fun i=>(b i:ℤ)) t := fun t hlo hhi=>profile_count word T γ t hT p _ (hprof t hlo hhi)
  have hlower : ∀ t,lo≤t→t≤hi→w≤Pinwheel.dueCount p (fun i=>(b i:ℤ)) t := by
    intro t hlo hhi
    rw [←hcount t hlo hhi]
    exact hwindow _
  have hLz : 0<(L:ℤ) := by exact_mod_cast hL
  have hbz : ∀ i,0<(b i:ℤ) := fun i=>by exact_mod_cast (show 0<b i by have hh:=hb i; omega)
  have hdivz : ∀ i,(b i:ℤ)∣(L:ℤ) := fun i=>by exact_mod_cast hdiv i
  have hLenL : (L:ℤ)≤hi+1-lo := by
    have hh : 1≤(w:ℤ)^(Fintype.card I) := by
      have hp : 0<(w:ℤ)^(Fintype.card I) := by positivity
      omega
    have hm := mul_le_mul_of_nonneg_left hh (le_of_lt hLz)
    nlinarith
  have hsatZ := sat_integer (fun i=>(b i:ℤ)) (L:ℤ) w hLz hbz hdivz hsat
  have hall := saturated_all_days p (fun i=>(b i:ℤ)) lo hi L w hbz hLz hdivz hLenL hsatZ hlower
  have hfull : ∀ t,lo≤t→t≤hi→(daySlots word T γ t).card=w := by intro t hlo hhi; rw [hcount t hlo hhi,hall]
  let η : ℤ→Fin w→ℤ := fun t=>if h:lo≤t∧t≤hi then dayOffsets word T γ t (hfull t h.1 h.2) else 0
  have hη : ∀ t,lo≤t→t≤hi→Pinwheel.fullDay word T γ t w (η t) := by
    intro t hlo hhi
    unfold η
    rw [dif_pos ⟨hlo,hhi⟩]
    exact offsets_full word T γ t hT (hfull t hlo hhi)
  let R : ℤ→I→Fin w→Prop := fun t i r=>word (γ+t*T+η t r)=Sum.inl i
  have hrday : ∀ t i r,lo≤t→t≤hi→R t i r→dayVisit word T γ i t (γ+t*T+η t r) := by
    intro t i r hlo hhi hr
    have hh := (hη t hlo hhi).2.1 r
    exact ⟨hr,(day_iff _ _ _ _ hT).mpr ⟨by linarith,by nlinarith⟩⟩
  refine ⟨lo,hi,p,R,hLen,?_,?_,?_,?_⟩
  · intro t hlo hhi i
    constructor
    · intro hd
      obtain ⟨u,hu⟩ := (hprof t hlo hhi i).1.mp hd
      have hw' : (word u).isLeft := by rw [hu.1]; rfl
      have hbnd := (day_iff _ _ _ _ hT).mp hu.2
      obtain ⟨r,hr⟩ := ((hη t hlo hhi).2.2 u hbnd.1 hbnd.2).mp hw'
      have hrR : R t i r := by unfold R; rw [←hr]; exact hu.1
      exact ⟨r,hrR⟩
    · rintro ⟨r,hr⟩
      exact (hprof t hlo hhi i).1.mpr ⟨_,hrday t i r hlo hhi hr⟩
  · intro t hlo hhi i r q hr hq
    have hsame := (hprof t hlo hhi i).2 _ _ (hrday t i r hlo hhi hr) (hrday t i q hlo hhi hq)
    apply (hη t hlo hhi).1.injective
    linarith
  · intro t hlo hhi i j r hr hq
    exact Sum.inl.inj (hr.symm.trans hq)
  · intro t i r q hlo hthi hr hq
    have hbi : 0<(b i:ℤ) := hbz i
    have hhi : t≤hi := by omega
    have hlow' : lo≤t+(b i:ℤ) := by omega
    let D := (hi-lo).toNat
    let d := (t-lo).toNat
    let θ : ℕ→Fin w→ℤ := fun j=>η (lo+(j:ℤ))
    have hd : (d:ℤ)=t-lo := Int.toNat_of_nonneg (by omega)
    have hD : (D:ℤ)=hi-lo := Int.toNat_of_nonneg (by omega)
    have hdb : d+b i≤D := by omega
    have hθ : ∀ j≤D,Pinwheel.fullDay word T γ (lo+j) w (θ j) := fun j hj=>hη _ (by omega) (by omega)
    let n:=γ+t*T+η t r
    let m:=γ+(t+b i)*T+η (t+b i) q
    have hrange := (hη t hlo hhi).2.1 r
    have hqrange := (hη (t+b i) hlow' hthi).2.1 q
    have hnm : n<m := by
      have hmul := mul_le_mul_of_nonneg_right (show (1:ℤ)≤b i by exact_mod_cast hb i) (le_of_lt hT)
      dsimp [n,m]; nlinarith
    have hg := hcov n m hnm (hr.trans hq.symm)
    have hn : word n=Sum.inl i := hr
    rw [hn] at hg
    change T*(b i:ℤ)-δ i≤m-n at hg
    have ht : lo+(d:ℤ)=t := by omega
    have ht' : lo+((d+b i:ℕ):ℤ)=t+b i := by omega
    have hg' : T*(b i:ℤ)-δ i≤(γ+(lo+(d+b i:ℕ))*T+θ (d+b i) q)-(γ+(lo+d)*T+θ d r) := by
      dsimp [θ]; push_cast at ht'; rw [ht,ht']; exact hg
    have hh := Pinwheel.full_day_descent word T γ lo hT w D θ hθ hwindow d (b i) hdb r q (δ i) (by positivity) hg'
    omega
end PinwheelGap

#print axioms PinwheelGap.FiniteDailyProfile
#print axioms PinwheelGap.reverse_finite_daily
