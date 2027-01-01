import Sorting.Orbit
namespace Sorting
namespace Orbit
variable {I : Type*}

noncomputable def cycleReflect (S T : Layer I) (x : I) : I→I := by
  classical
  exact fun y => if h : inOrbit (rot S T) x y then ((rot S T)^(-Classical.choose h)) x
    else if h' : inOrbit (rot S T) (S.mate x) y then ((rot S T)^(1-Classical.choose h')) (S.mate x) else y

theorem cycleReflect_first (S T : Layer I) (x : I) (k : ℤ) :
    cycleReflect S T x (((rot S T)^k) x)=((rot S T)^(-k)) x := by
  classical
  have h : inOrbit (rot S T) x (((rot S T)^k) x) := ⟨k,rfl⟩
  unfold cycleReflect
  rw [dif_pos h]
  exact reflection_well_defined _ _ (Classical.choose_spec h)

theorem cycleReflect_second (S T : Layer I) (x : I) (hdis : ¬inOrbit (rot S T) x (S.mate x)) (k : ℤ) :
    cycleReflect S T x (((rot S T)^k) (S.mate x))=((rot S T)^(1-k)) (S.mate x) := by
  classical
  have h : inOrbit (rot S T) (S.mate x) (((rot S T)^k) (S.mate x)) := ⟨k,rfl⟩
  have hn : ¬inOrbit (rot S T) x (((rot S T)^k) (S.mate x)) :=
    fun he => hdis (orbit_trans he (orbit_symm h))
  unfold cycleReflect
  rw [dif_neg hn,dif_pos h]
  exact reflection_shift_well_defined _ _ (Classical.choose_spec h)

theorem cycleReflect_inv (S T : Layer I) (x : I) (hdis : ¬inOrbit (rot S T) x (S.mate x))
    (hc : ∀ y,inOrbit (rot S T) x y ∨ inOrbit (rot S T) (S.mate x) y) :
    Function.Involutive (cycleReflect S T x) := by
  intro y
  rcases hc y with ⟨k,rfl⟩|⟨k,rfl⟩
  · rw [cycleReflect_first,cycleReflect_first,neg_neg]
  · rw [cycleReflect_second S T x hdis,cycleReflect_second S T x hdis]
    rw [show 1-(1-k)=k by ring]

theorem cycleReflect_S (S T : Layer I) (x : I) (hdis : ¬inOrbit (rot S T) x (S.mate x))
    (hc : ∀ y,inOrbit (rot S T) x y ∨ inOrbit (rot S T) (S.mate x) y) :
    ∀ y,cycleReflect S T x (S.mate y)=T.mate (cycleReflect S T x y) := by
  intro y
  rcases hc y with ⟨k,rfl⟩|⟨k,rfl⟩
  · rw [flip_pow,cycleReflect_second S T x hdis,cycleReflect_first,flip_pow_T,T_rot S T x]
    calc
      _ = ((rot S T)^(- -k+1)) (S.mate x) := by rw [show 1- -k = - -k+1 by ring]
      _ = ((rot S T)^(- -k)) (((rot S T)^(1:ℤ)) (S.mate x)) := (pow_shift _ _ _ _).symm
      _ = _ := by simp
  · rw [flip_pow,S.inv,cycleReflect_first,cycleReflect_second S T x hdis,flip_pow_T,T_rot S T (S.mate x),S.inv]
    calc
      _ = ((rot S T)^(-(1-k)+1)) x := by rw [show - -k = -(1-k)+1 by ring]
      _ = ((rot S T)^(-(1-k))) (((rot S T)^(1:ℤ)) x) := (pow_shift _ _ _ _).symm
      _ = _ := by simp

theorem cycleReflect_T (S T : Layer I) (x : I) (hdis : ¬inOrbit (rot S T) x (S.mate x))
    (hc : ∀ y,inOrbit (rot S T) x y ∨ inOrbit (rot S T) (S.mate x) y) :
    ∀ y,cycleReflect S T x (T.mate y)=S.mate (cycleReflect S T x y) := by
  intro y
  have inv := cycleReflect_inv S T x hdis hc
  have hh := cycleReflect_S S T x hdis hc (cycleReflect S T x y)
  rw [inv y] at hh
  rw [←hh,inv]

noncomputable def orbitReflect (p : Equiv.Perm I) (x y : I) : I→I := by
  classical
  exact fun z => if h : inOrbit p x z then (p^(-Classical.choose h)) y else z

theorem orbitReflect_formula (p : Equiv.Perm I) (x y : I) (hy : inOrbit p x y) (k : ℤ) :
    orbitReflect p x y ((p^k) x)=(p^(-k)) y := by
  classical
  have h : inOrbit p x ((p^k) x) := ⟨k,rfl⟩
  unfold orbitReflect
  rw [dif_pos h]
  obtain ⟨m,rfl⟩ := hy
  exact orbit_transfer _ _ (reflection_well_defined _ _ (Classical.choose_spec h))

theorem orbitReflect_inv (p : Equiv.Perm I) (x y : I) (hc : ∀ z,inOrbit p x z) :
    Function.Involutive (orbitReflect p x y) := by
  intro z
  obtain ⟨k,rfl⟩ := hc z
  obtain ⟨m,hm⟩ := hc y
  rw [orbitReflect_formula p x y (hc y),←hm,pow_shift,orbitReflect_formula p x _ (hc _),pow_shift]
  rw [show -(-k+m)+m=k by ring]

theorem pathReflect_S (S T : Layer I) (x y : I) (hx : S.mate x=x) (hy : T.mate y=y)
    (hc : ∀ z,inOrbit (rot S T) x z) :
    ∀ z,orbitReflect (rot S T) x y (S.mate z)=T.mate (orbitReflect (rot S T) x y z) := by
  intro z
  obtain ⟨k,rfl⟩ := hc z
  rw [flip_pow,hx,orbitReflect_formula _ _ _ (hc y),orbitReflect_formula _ _ _ (hc y),flip_pow_T,hy]

theorem pathReflect_T (S T : Layer I) (x y : I) (hx : S.mate x=x) (hy : T.mate y=y)
    (hc : ∀ z,inOrbit (rot S T) x z) :
    ∀ z,orbitReflect (rot S T) x y (T.mate z)=S.mate (orbitReflect (rot S T) x y z) := by
  intro z
  have inv := orbitReflect_inv _ x y hc
  have hh := pathReflect_S S T x y hx hy hc (orbitReflect (rot S T) x y z)
  rw [inv z] at hh
  rw [←hh,inv]

/-- Alternating cycle reflection on a complete two-orbit component. -/
theorem alternating_cycle_reflection (S T : Layer I) (x : I)
    (hdis : ¬inOrbit (rot S T) x (S.mate x))
    (hc : ∀ y,inOrbit (rot S T) x y ∨ inOrbit (rot S T) (S.mate x) y) :
    ∃ e : I≃I, (∀ y,e (S.mate y)=T.mate (e y)) ∧ (∀ y,e (T.mate y)=S.mate (e y)) ∧ e x=x := by
  let e : I≃I := ⟨cycleReflect S T x,cycleReflect S T x,cycleReflect_inv S T x hdis hc,cycleReflect_inv S T x hdis hc⟩
  refine ⟨e,cycleReflect_S S T x hdis hc,cycleReflect_T S T x hdis hc,?_⟩
  simpa using cycleReflect_first S T x 0

/-- Alternating path reflection when each endpoint is free in a different matching. -/
theorem alternating_path_reflection (S T : Layer I) (x y : I)
    (hx : S.mate x=x) (hy : T.mate y=y) (hc : ∀ z,inOrbit (rot S T) x z) :
    ∃ e : I≃I,(∀ z,e (S.mate z)=T.mate (e z)) ∧ (∀ z,e (T.mate z)=S.mate (e z)) ∧ e x=y := by
  let e : I≃I := ⟨orbitReflect (rot S T) x y,orbitReflect (rot S T) x y,orbitReflect_inv _ x y hc,orbitReflect_inv _ x y hc⟩
  refine ⟨e,pathReflect_S S T x y hx hy hc,pathReflect_T S T x y hx hy hc,?_⟩
  simpa using orbitReflect_formula (rot S T) x y (hc y) 0
end Orbit
end Sorting

#print axioms Sorting.Orbit.cycleReflect
#print axioms Sorting.Orbit.cycleReflect_first
#print axioms Sorting.Orbit.cycleReflect_second
#print axioms Sorting.Orbit.cycleReflect_inv
#print axioms Sorting.Orbit.cycleReflect_S
#print axioms Sorting.Orbit.cycleReflect_T
#print axioms Sorting.Orbit.orbitReflect
#print axioms Sorting.Orbit.orbitReflect_formula
#print axioms Sorting.Orbit.orbitReflect_inv
#print axioms Sorting.Orbit.pathReflect_S
#print axioms Sorting.Orbit.pathReflect_T
#print axioms Sorting.Orbit.alternating_cycle_reflection
#print axioms Sorting.Orbit.alternating_path_reflection
