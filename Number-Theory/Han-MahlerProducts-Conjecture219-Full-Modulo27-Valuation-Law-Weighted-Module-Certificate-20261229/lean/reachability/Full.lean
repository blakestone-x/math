import Mathlib.Tactic

namespace WeightedReachability
variable {R : Type*} [CommRing R] {S D I : Type*}
variable {V : Type*} [AddCommGroup V] [Module R V]

def envelope (G : S → Finset V) (s : S) : Submodule R V :=
  Submodule.span R (↑(G s) : Set V)

def run (next : S → D → S) (step : S → D → V →ₗ[R] V) :
    S × V → List D → S × V
  | (s,v), [] => (s,v)
  | (s,v), d :: ds => run next step (next s d, step s d v) ds

theorem generator_mem (G : S → Finset V) (s : S) (v : V)
    (h : v ∈ G s) : v ∈ envelope (R:=R) G s :=
  Submodule.subset_span h

theorem step_mem (G : S → Finset V) (next : S → D → S)
    (step : S → D → V →ₗ[R] V)
    (h : ∀ s d v, v ∈ G s → step s d v ∈ envelope (R:=R) G (next s d))
    (s : S) (d : D) (v : V) (hv : v ∈ envelope (R:=R) G s) :
    step s d v ∈ envelope (R:=R) G (next s d) := by
  have hs : envelope (R:=R) G s ≤ (envelope (R:=R) G (next s d)).comap (step s d) :=
    Submodule.span_le.mpr (fun u hu => h s d u hu)
  exact hs hv

theorem run_mem (G : S → Finset V) (next : S → D → S)
    (step : S → D → V →ₗ[R] V)
    (h : ∀ s d v, v ∈ G s → step s d v ∈ envelope (R:=R) G (next s d))
    (w : List D) (s : S) (v : V) (hv : v ∈ envelope (R:=R) G s) :
    (run next step (s,v) w).2 ∈ envelope (R:=R) G (run next step (s,v) w).1 := by
  induction w generalizing s v with
  | nil => exact hv
  | cons d ds ih =>
    exact ih (next s d) (step s d v) (step_mem G next step h s d v hv)

theorem annihilate_span (G : S → Finset V) (out : S → V →ₗ[R] R)
    (s : S) (h : ∀ v ∈ G s, out s v = 0)
    (v : V) (hv : v ∈ envelope (R:=R) G s) : out s v = 0 := by
  have h' : envelope (R:=R) G s ≤ (out s).ker :=
    Submodule.span_le.mpr (fun v hv => LinearMap.mem_ker.mpr (h v hv))
  exact LinearMap.mem_ker.mp (h' hv)

theorem accepted_zero (G : S → Finset V) (next : S → D → S)
    (step : S → D → V →ₗ[R] V) (out : S → V →ₗ[R] R)
    (accept : S → Prop)
    (hstep : ∀ s d v, v ∈ G s → step s d v ∈ envelope (R:=R) G (next s d))
    (hout : ∀ s, accept s → ∀ v ∈ G s, out s v = 0)
    (s : S) (v : V) (hv : v ∈ envelope (R:=R) G s)
    (w : List D) (ha : accept (run next step (s,v) w).1) :
    out (run next step (s,v) w).1 (run next step (s,v) w).2 = 0 :=
  annihilate_span G out _ (hout _ ha) _ (run_mem G next step hstep w s v hv)

theorem sum_mem (G : S → Finset V) (s : S) (coeff : V → R) :
    ∑ v ∈ G s, coeff v • v ∈ envelope (R:=R) G s := by
  apply Submodule.sum_mem
  intro v hv
  exact Submodule.smul_mem _ _ (generator_mem G s v hv)

theorem explicit_certificate (G : S → Finset V) (next : S → D → S)
    (step : S → D → V →ₗ[R] V) (out : S → V →ₗ[R] R)
    (accept : S → Prop) (initialState : I → S) (initialRow : I → V)
    (initCoeff : I → V → R) (transCoeff : S → D → V → V → R)
    (hinit : ∀ i, initialRow i = ∑ v ∈ G (initialState i), initCoeff i v • v)
    (hstep : ∀ s d v, v ∈ G s →
      step s d v = ∑ u ∈ G (next s d), transCoeff s d v u • u)
    (hout : ∀ s, accept s → ∀ v ∈ G s, out s v = 0)
    (i : I) (w : List D) (ha : accept (run next step (initialState i,initialRow i) w).1) :
    out (run next step (initialState i,initialRow i) w).1
      (run next step (initialState i,initialRow i) w).2 = 0 := by
  apply accepted_zero G next step out accept _ hout _ _ _ w ha
  · intro s d v hv
    rw [hstep s d v hv]
    exact sum_mem G (next s d) _
  · rw [hinit i]
    exact sum_mem G (initialState i) _

end WeightedReachability
#print axioms WeightedReachability.generator_mem
#print axioms WeightedReachability.step_mem
#print axioms WeightedReachability.run_mem
#print axioms WeightedReachability.annihilate_span
#print axioms WeightedReachability.accepted_zero
#print axioms WeightedReachability.sum_mem
#print axioms WeightedReachability.explicit_certificate
