import ActualDeviation
open scoped BigOperators
namespace PinwheelGap

theorem averaging_parameters (P T Ω A J : ℕ) (hP : 0<P) (hT : 16*(A+1)<T) (hTJ : T*J≤A*P) :
    let W:=Ω*T
    let E:=4*Ω*(A+1)
    W*J/(E+1)+4*J<P := by
  let W:=Ω*T
  let E:=4*Ω*(A+1)
  let q:=W*J/(E+1)
  have hT0 : 0<T := by omega
  have h1 : 16*J<P := by
    have ha : 16*A<T := by omega
    have hmul := Nat.mul_lt_mul_of_pos_right ha hP
    have hh := Nat.mul_le_mul_left 16 hTJ
    have he : T*(16*J)<T*P := by nlinarith
    exact Nat.lt_of_mul_lt_mul_left he
  have h2 : 4*q<P := by
    by_contra! hn
    have hh1 := Nat.mul_le_mul_right (E+1) hn
    have hh2 := Nat.mul_le_mul_left 4 (Nat.div_mul_le_self (W*J) (E+1))
    have hh3 := Nat.mul_le_mul_left Ω hTJ
    have hh4 : 4*Ω*A<E+1 := by dsimp [E]; nlinarith
    have hh5 := Nat.mul_lt_mul_of_pos_right hh4 hP
    dsimp [q,W] at *
    nlinarith
  change q+4*J<P
  omega

variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

noncomputable def actualBad (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (T : ℕ) (b : I→ℕ) [NeZero P] : Finset (Fin P) :=
  Pinwheel.badGapSlots (fun s : Fin P=>s) (fun s=>actualAt word P hP hp s.val) (fun s=>nominalAt word T b s.val)

omit [Fintype I] in
theorem actualBad_bound (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (T : ℕ) (b : I→ℕ) [NeZero P] :
    (actualBad word P hP hp T b).card≤2*∑ s:Fin P,deviationAt word P hP hp T b s := by
  exact Pinwheel.bad_gap_slot_bound (fun s : Fin P=>s) _ _

-- One actual periodic start has at most E attached payload deviations and no bad interval at either endpoint.
theorem actual_good_window (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (hw : 0<w)
    (b δ : I→ℕ) (Δ bmax Ω : ℕ) (hcov : covering word (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)))
    (hb : ∀ i,1≤b i) (hbmax : ∀ i,b i≤bmax) (hδΔ : ∀ i,δ i≤Δ)
    (hΔ : 2*Δ<PinwheelDyadic.frame w k) (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ))
    (hlarge : 2*(Fintype.card I:ℤ)*Δ*bmax<PinwheelDyadic.frame w k)
    (hTlarge : 16*(2*Δ*(Fintype.card I*bmax+w)+1)<(PinwheelDyadic.frame w k).toNat) [NeZero P] :
    let T:= (PinwheelDyadic.frame w k).toNat
    let A:=2*Δ*(Fintype.card I*bmax+w)
    let E:=4*Ω*(A+1)
    let W:=Ω*T
    ∃ s:Fin P, Pinwheel.windowDev (deviationAt word P hP hp T b) W s≤E ∧ s∉actualBad word P hP hp T b ∧
      Pinwheel.stepSlot s (W-1)∉actualBad word P hP hp T b := by
  dsimp
  let T := (PinwheelDyadic.frame w k).toNat
  let A := 2*Δ*(Fintype.card I*bmax+w)
  let E := 4*Ω*(A+1)
  let W := Ω*T
  let d := deviationAt word P hP hp T b
  let B := actualBad word P hP hp T b
  have hdev : T*(∑ s,d s)≤A*P := actual_deviation_bound word P hP hp hw b δ Δ bmax hcov hb hbmax hδΔ hΔ hsat hlarge
  have hh := averaging_parameters P T Ω A (∑ s,d s) hP hTlarge hdev
  change W*(∑ s,d s)/(E+1)+4*(∑ s,d s)<P at hh
  have hbnd : B.card≤2*∑ s,d s := actualBad_bound word P hP hp T b
  exact Pinwheel.good_window_exists d B W E (W-1) (by omega)
end PinwheelGap

#print axioms PinwheelGap.averaging_parameters
#print axioms PinwheelGap.actualBad
#print axioms PinwheelGap.actualBad_bound
#print axioms PinwheelGap.actual_good_window
