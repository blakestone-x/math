import Sorting.Reflect
namespace Sorting
namespace Orbit
variable {I : Type*}

def properColor (L : Layer I) (c : I→Bool) : Prop := ∀ i,L.mate i≠i→c (L.mate i)= !c i

theorem color_step (S T : Layer I) (c : I→Bool) (e : I≃I)
    (hS : properColor S c) (hT : properColor T c) (he : ∀ i,e (S.mate i)=T.mate (e i))
    {i : I} (hi : c (e i)=c i) : c (e (S.mate i))=c (S.mate i) := by
  by_cases h : S.mate i=i
  · simpa [h] using hi
  · have ht : T.mate (e i)≠e i := fun h' => h (e.injective ((he i).trans h'))
    rw [he,hT _ ht,hS _ h,hi]

theorem color_rot_step (S T : Layer I) (c : I→Bool) (e : I≃I)
    (hS : properColor S c) (hT : properColor T c)
    (heS : ∀ i,e (S.mate i)=T.mate (e i)) (heT : ∀ i,e (T.mate i)=S.mate (e i))
    {i : I} (hi : c (e i)=c i) : c (e (rot S T i))=c (rot S T i) :=
  color_step T S c e hT hS heT (color_step S T c e hS hT heS hi)

theorem color_orbit (S T : Layer I) (c : I→Bool) (e : I≃I)
    (hS : properColor S c) (hT : properColor T c)
    (heS : ∀ i,e (S.mate i)=T.mate (e i)) (heT : ∀ i,e (T.mate i)=S.mate (e i))
    {x y : I} (hx : c (e x)=c x) (hy : inOrbit (rot S T) x y) : c (e y)=c y := by
  obtain ⟨k,rfl⟩ := hy
  induction k using Int.induction_on with
  | zero => simpa using hx
  | succ n ih =>
    rw [show (n:ℤ)+1=1+(n:ℤ) by omega]
    -- use multiplication in the opposite order for the successor
    have hh : ((rot S T)^(1+(n:ℤ))) x=rot S T (((rot S T)^(n:ℤ)) x) := by
      rw [zpow_add,zpow_one];rfl
    rw [hh]
    exact color_rot_step S T c e hS hT heS heT ih
  | pred n ih =>
    have hh : ((rot S T)^(-(n:ℤ)-1)) x=rot T S (((rot S T)^(-(n:ℤ))) x) := by
      rw [show -(n:ℤ)-1 = -1+ -(n:ℤ) by ring,zpow_add,zpow_neg_one,rot_inv];rfl
    rw [hh]
    exact color_rot_step T S c e hT hS heT heS ih

theorem cycle_reflection_colored (S T : Layer I) (c : I→Bool) (x : I)
    (hS : properColor S c) (hT : properColor T c)
    (hdis : ¬inOrbit (rot S T) x (S.mate x))
    (hc : ∀ y,inOrbit (rot S T) x y∨inOrbit (rot S T) (S.mate x) y) :
    ∃ e : I≃I,(∀ y,e (S.mate y)=T.mate (e y)) ∧ (∀ y,e (T.mate y)=S.mate (e y)) ∧
      (∀ y,c (e y)=c y) := by
  obtain ⟨e,heS,heT,hx⟩ := alternating_cycle_reflection S T x hdis hc
  have hx' : c (e x)=c x := congrArg c hx
  have hy' := color_step S T c e hS hT heS hx'
  exact ⟨e,heS,heT,fun y => (hc y).elim
    (color_orbit S T c e hS hT heS heT hx') (color_orbit S T c e hS hT heS heT hy')⟩

theorem path_reflection_colored (S T : Layer I) (c : I→Bool) (x y : I)
    (hS : properColor S c) (hT : properColor T c) (hx : S.mate x=x) (hy : T.mate y=y)
    (hc : ∀ z,inOrbit (rot S T) x z) (hcolor : c x=c y) :
    ∃ e : I≃I,(∀ z,e (S.mate z)=T.mate (e z)) ∧ (∀ z,e (T.mate z)=S.mate (e z)) ∧
      (∀ z,c (e z)=c z) := by
  obtain ⟨e,heS,heT,he⟩ := alternating_path_reflection S T x y hx hy hc
  have hx' : c (e x)=c x := by rw [he,hcolor]
  exact ⟨e,heS,heT,fun z => color_orbit S T c e hS hT heS heT hx' (hc z)⟩

theorem pow_fixed_difference (p : Equiv.Perm I) (x : I) {k l : ℤ}
    (h : (p^k) x=(p^l) x) : (p^(k-l)) x=x := by
  have hh := congrArg (fun y => (p^(-l)) y) h
  dsimp only at hh
  rw [pow_shift,pow_shift] at hh
  rw [show -l+k=k-l by ring,show -l+l=0 by ring] at hh
  simpa using hh

theorem fixed_zpow_mul (p : Equiv.Perm I) (x : I) {k : ℤ} (h : (p^k) x=x) (l : ℤ) :
    (p^(k*l)) x=x := by
  rw [zpow_mul]
  exact Equiv.Perm.zpow_apply_eq_self_of_apply_eq_self h l

theorem fixed_zpow_sub (p : Equiv.Perm I) (x : I) {k l : ℤ} (hk : (p^k) x=x) (hl : (p^l) x=x) :
    (p^(k-l)) x=x := by
  exact pow_fixed_difference p x (hk.trans hl.symm)

theorem unique_first_fixed (S T : Layer I) (x y : I) (hx : S.mate x=x) (hy : T.mate y=y)
    (hc : ∀ z,inOrbit (rot S T) x z) : ∀ z,S.mate z=z→z=x := by
  intro z hz
  obtain ⟨k,rfl⟩ := hc z
  obtain ⟨m,hm⟩ := hc y
  have hodd : (rot S T ^ (2*m-1)) x=x := by
    rw [←hm,T_rot S T,flip_pow,hx] at hy
    have ht : (rot S T^(1-m)) x=((rot S T)^m) x := by
      calc
        _ = ((rot S T)^(1:ℤ)) (((rot S T)^(-m)) x) := (by rw [pow_shift]; ring_nf)
        _ = ((rot S T)^m) x := by simpa using hy
    have hh := pow_fixed_difference _ _ ht.symm
    simpa [show m-(1-m)=2*m-1 by ring] using hh
  rw [flip_pow,hx] at hz
  have h2 : (rot S T^(2*k)) x=x := by
    have hh := pow_fixed_difference _ _ hz.symm
    simpa [show k- -k=2*k by ring] using hh
  have ha := fixed_zpow_mul _ _ hodd k
  have hb := fixed_zpow_mul _ _ h2 (m-1)
  have hh := fixed_zpow_sub _ _ ha hb
  simpa [show (2*m-1)*k-2*k*(m-1)=k by ring] using hh
end Orbit
end Sorting

#print axioms Sorting.Orbit.properColor
#print axioms Sorting.Orbit.color_step
#print axioms Sorting.Orbit.color_rot_step
#print axioms Sorting.Orbit.color_orbit
#print axioms Sorting.Orbit.cycle_reflection_colored
#print axioms Sorting.Orbit.path_reflection_colored
#print axioms Sorting.Orbit.pow_fixed_difference
#print axioms Sorting.Orbit.fixed_zpow_mul
#print axioms Sorting.Orbit.fixed_zpow_sub
#print axioms Sorting.Orbit.unique_first_fixed
