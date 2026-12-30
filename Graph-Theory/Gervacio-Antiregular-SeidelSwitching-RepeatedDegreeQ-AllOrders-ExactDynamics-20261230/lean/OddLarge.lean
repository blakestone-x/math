import OddFinish
namespace OddSwitchGraph
open EvenSwitchGraph SwitchingWalk

theorem flipA_not_pal {m : ℕ} (x y : Fin m → Bool) (a : Fin m) : flipA x a≠pal y := by
  intro h
  have h1 := congrFun h (some (a,false))
  have h2 := congrFun h (some (a,true))
  simp [flipA,oneFlip,pal,toggle] at h1 h2
  cases x a <;> simp_all

theorem flipAB_not_pal {m : ℕ} (x y : Fin m → Bool) (a b : Fin m) : flipAB x a b≠pal y := by
  intro h
  have h1 := congrFun h (some (a,false))
  have h2 := congrFun h (some (a,true))
  simp [flipAB,twoFlip,pal,toggle] at h1 h2
  cases x a <;> simp_all

theorem flipA_ne_flipAB {m : ℕ} (x : Fin m → Bool) (a b : Fin m) (hab : a≠b) :
    flipA x a≠flipAB x a b := by
  intro h
  have hh := congrFun h (some (b,false))
  simp [flipA,flipAB,oneFlip,twoFlip,pal,toggle,Ne.symm hab] at hh

theorem prefix_orbit_ne_flipA (m k r : ℕ) (hm : m=k*k+r) (x : Fin m → Bool) (a : Fin m)
    (i : ℕ) (hi : i ≤ k) : OddOrbit m i≠flipA x a := by
  have hsq : i*i ≤ m := by nlinarith
  obtain ⟨y,hy,_⟩ := odd_square_stages m i hsq
  rw [hy]
  exact Ne.symm (flipA_not_pal x y a)

theorem prefix_orbit_ne_flipAB (m k r : ℕ) (hm : m=k*k+r) (x : Fin m → Bool) (a b : Fin m)
    (i : ℕ) (hi : i ≤ k) : OddOrbit m i≠flipAB x a b := by
  have hsq : i*i ≤ m := by nlinarith
  obtain ⟨y,hy,_⟩ := odd_square_stages m i hsq
  rw [hy]
  exact Ne.symm (flipAB_not_pal x y a b)

theorem odd_square_sign_distinct (m i j : ℕ) (hij : i < j) (hj : j*j ≤ m) :
    OddOrbit m i≠OddOrbit m j := by
  intro h
  exact odd_square_distinct m i j hij hj (fun u v => by rw [h])

def oddExtra (k r : ℕ) : ℕ :=
  if r=0 ∨ r=2*k then 0 else if r=2*k-1 then 2 else 1

theorem large_terminal_trace (m k r : ℕ) (hk : 4 ≤ k) (hm : m=k*k+r) (hr : r ≤ 2*k) :
    let T := k+oddExtra k r
    GaugeStep (OddOrbit m T)=OddOrbit m T ∧
    ∀ i j : ℕ, i < j → j ≤ T → OddOrbit m i≠OddOrbit m j := by
  obtain ⟨x,hx,hw⟩ := odd_square_stages m k (by omega)
  rw [show m-k*k=r by omega] at hw
  dsimp [oddExtra]
  by_cases hend : r=0 ∨ r=2*k
  · rw [if_pos hend,Nat.add_zero,hx]
    constructor
    · exact terminal_edge_fixed x hk hr hw hend
    · intro i j hij hj
      exact odd_square_sign_distinct m i j hij (by nlinarith)
  · rw [if_neg hend]
    have hrr : 0 < r ∧ r < 2*k := by push Not at hend; omega
    let a : Fin m := ⟨k*k,by omega⟩
    have ha : a.val=k*k := rfl
    by_cases hex : r=2*k-1
    · rw [if_pos hex]
      let b : Fin m := ⟨k*k+1,by omega⟩
      have hb : b.val=k*k+1 := rfl
      have h1 : OddOrbit m (k+1)=flipA x a := by rw [OddOrbit,hx,terminal_step_one x hk (Or.inr hex) hw a ha]; rfl
      have h2 : OddOrbit m (k+2)=flipAB x a b := by
        rw [show k+2=(k+1)+1 by omega,OddOrbit,h1,flipA_exceptional_step x hk hex hw a b ha hb]
      rw [h2]
      constructor
      · exact flipAB_fixed x hk (by omega) hw a b ha hb
      · intro i j hij hj
        by_cases h : j ≤ k
        · exact odd_square_sign_distinct m i j hij (by nlinarith)
        · by_cases h' : j=k+1
          · rw [h',h1]
            exact prefix_orbit_ne_flipA m k r hm x a i (by omega)
          · have hj' : j=k+2 := by omega
            rw [hj',h2]
            by_cases hi : i ≤ k
            · exact prefix_orbit_ne_flipAB m k r hm x a b i hi
            · rw [show i=k+1 by omega,h1]
              exact flipA_ne_flipAB x a b (fun he => by have hh := congrArg Fin.val he; omega)
    · rw [if_neg hex]
      by_cases hone : r=1
      · have h1 : OddOrbit m (k+1)=flipA x a := by rw [OddOrbit,hx,terminal_step_one x hk (Or.inl hone) hw a ha]; rfl
        rw [h1]
        constructor
        · exact flipA_fixed_r1 x hk hone hw a ha
        · intro i j hij hj
          by_cases h : j ≤ k
          · exact odd_square_sign_distinct m i j hij (by nlinarith)
          · rw [show j=k+1 by omega,h1]
            exact prefix_orbit_ne_flipA m k r hm x a i (by omega)
      · let b : Fin m := ⟨k*k+1,by omega⟩
        have hb : b.val=k*k+1 := rfl
        have h1 : OddOrbit m (k+1)=flipAB x a b := by rw [OddOrbit,hx,terminal_step_two x hk (by omega) hw a b ha hb]; rfl
        rw [h1]
        constructor
        · exact flipAB_fixed x hk (by omega) hw a b ha hb
        · intro i j hij hj
          by_cases h : j ≤ k
          · exact odd_square_sign_distinct m i j hij (by nlinarith)
          · rw [show j=k+1 by omega,h1]
            exact prefix_orbit_ne_flipAB m k r hm x a b i (by omega)

theorem oddOrbit_fixed_after (m T : ℕ) (h : GaugeStep (OddOrbit m T)=OddOrbit m T) (n : ℕ) :
    OddOrbit m (T+n)=OddOrbit m T := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.add_succ,OddOrbit,ih,h]

theorem odd_large_exact (m k r : ℕ) (hk : 4 ≤ k) (hm : m=k*k+r) (hr : r ≤ 2*k) :
    let T := k+oddExtra k r
    OddOrbit m (T+1)=OddOrbit m T ∧
    ∀ i j : ℕ, i < j → (∀ u v, adjO (OddOrbit m i) u v=adjO (OddOrbit m j) u v) → T ≤ i := by
  let T := k+oddExtra k r
  have hh := large_terminal_trace m k r hk hm hr
  change GaugeStep (OddOrbit m T)=OddOrbit m T ∧
    (∀ i j : ℕ, i < j → j ≤ T → OddOrbit m i≠OddOrbit m j) at hh
  change OddOrbit m (T+1)=OddOrbit m T ∧ _
  refine ⟨hh.1,?_⟩
  intro i j hij he
  have hn (n : ℕ) : OddOrbit m n none=true := by
    induction n with
    | zero => rfl
    | succ n ih => exact gaugeStep_none _ ih
  have hs := odd_gauge_injective _ _ (hn i) (hn j) he
  by_contra h
  by_cases hj : j ≤ T
  · exact hh.2 i j hij hj hs
  · have hret := oddOrbit_fixed_after m T hh.1 (j-T)
    rw [show T+(j-T)=j by omega] at hret
    exact hh.2 i T (by omega) (by omega) (hs.trans hret)

#print axioms flipA_not_pal
#print axioms flipAB_not_pal
#print axioms flipA_ne_flipAB
#print axioms prefix_orbit_ne_flipA
#print axioms prefix_orbit_ne_flipAB
#print axioms odd_square_sign_distinct
#print axioms large_terminal_trace
#print axioms oddOrbit_fixed_after
#print axioms odd_large_exact

end OddSwitchGraph
