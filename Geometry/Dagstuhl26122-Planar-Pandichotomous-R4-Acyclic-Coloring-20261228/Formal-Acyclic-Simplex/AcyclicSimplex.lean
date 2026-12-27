import Mathlib.Tactic
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add

namespace AcyclicSimplex
noncomputable section
open scoped BigOperators
open Finset
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

section Potential
variable {V : Type*} (G : SimpleGraph V)

def walkWeight (w : V→V→ℝ) {u v : V} : G.Walk u v→ℝ
  | .nil=>0
  | @SimpleGraph.Walk.cons _ _ u x v _ p => w u x + walkWeight w p

theorem walkWeight_concat (w : V→V→ℝ) {u v z : V} (p : G.Walk u v) (h : G.Adj v z) :
    walkWeight G w (p.concat h)=walkWeight G w p+w v z := by
  induction p with
  | nil => simp [SimpleGraph.Walk.concat_nil,walkWeight]
  | cons h p ih => rw [SimpleGraph.Walk.concat_cons]; simp [walkWeight,ih]; ring

theorem walkWeight_copy (w : V→V→ℝ) {u v u' v' : V} (p : G.Walk u v)
    (hu : u=u') (hv : v=v') :
    walkWeight G w (p.copy hu hv)=walkWeight G w p := by subst u'; subst v'; rfl

theorem component_rep (C : G.ConnectedComponent) : ∃ v,G.connectedComponentMk v=C :=
  C.ind (fun v=>⟨v,rfl⟩)

def rootOf (C : G.ConnectedComponent) : V := Classical.choose (component_rep G C)

theorem rootOf_spec (C : G.ConnectedComponent) : G.connectedComponentMk (rootOf G C)=C :=
  Classical.choose_spec (component_rep G C)

def root (v : V) : V := rootOf G (G.connectedComponentMk v)

theorem root_reachable (v : V) : G.Reachable (root G v) v :=
  SimpleGraph.ConnectedComponent.eq.mp (rootOf_spec G _)

theorem root_adj_eq {u v : V} (h : G.Adj u v) : root G u=root G v :=
  congrArg (rootOf G) (SimpleGraph.ConnectedComponent.connectedComponentMk_eq_of_adj h)

def rootPath (v : V) : G.Walk (root G v) v :=
  Classical.choose (root_reachable G v).exists_isPath

theorem rootPath_isPath (v : V) : (rootPath G v).IsPath :=
  Classical.choose_spec (root_reachable G v).exists_isPath

theorem common_root_difference (hG : G.IsAcyclic) (w : V→V→ℝ)
    (hw : ∀ u v,G.Adj u v→w v u= -w u v)
    {r u v : V} (p : G.Walk r u) (q : G.Walk r v)
    (hp : p.IsPath) (hq : q.IsPath) (h : G.Adj u v) :
    walkWeight G w q=walkWeight G w p+w u v := by
  classical
  by_cases hh : u∈q.support
  · rw [hG.path_concat hp hq h hh,walkWeight_concat]
  · have hv := hG.mem_support_of_ne_mem_support_of_adj_of_isPath hp hq h hh
    rw [hG.path_concat hq hp h.symm hv,walkWeight_concat,hw u v h]
    ring

def potential (w : V→V→ℝ) (v : V) : ℝ := -(walkWeight G w (rootPath G v))

theorem forest_potential (hG : G.IsAcyclic) (w : V→V→ℝ)
    (hw : ∀ u v,G.Adj u v→w v u= -w u v) :
    ∀ u v,G.Adj u v→potential G w u-potential G w v=w u v := by
  intro u v h
  let p := rootPath G u
  let q := (rootPath G v).copy (root_adj_eq G h).symm rfl
  have hq : q.IsPath := (SimpleGraph.Walk.isPath_copy _ _ _).2 (rootPath_isPath G v)
  have he := common_root_difference G hG w hw p q (rootPath_isPath G u) hq h
  have hc : walkWeight G w q=walkWeight G w (rootPath G v) := walkWeight_copy G w _ _ _
  rw [hc] at he
  unfold potential
  change walkWeight G w (rootPath G v)=walkWeight G w (rootPath G u)+w u v at he
  linarith

end Potential

section Color
variable {V : Type*} [Fintype V] [DecidableEq V] {k : ℕ}
variable (G : SimpleGraph V) (c : V→Fin k)

def pairGraph (i j : Fin k) : SimpleGraph V where
  Adj u v := G.Adj u v ∧ ((c u=i ∧ c v=j) ∨ (c u=j ∧ c v=i))
  symm := by
    intro u v h
    refine ⟨h.1.symm,?_⟩
    rcases h.2 with h|h
    · exact Or.inr ⟨h.2,h.1⟩
    · exact Or.inl ⟨h.2,h.1⟩
  loopless := ⟨by intro v h; exact G.loopless.irrefl v h.1⟩

def ProperColor : Prop := ∀ u v,G.Adj u v→c u≠c v

def AcyclicColor : Prop :=
  ProperColor G c ∧ ∀ i j : Fin k,i<j→(pairGraph G c i j).IsAcyclic

def ColorPairSet (i j : Fin k) : Set V := {v | c v=i ∨ c v=j}

theorem pair_adj_colors (i j : Fin k) {u v : V} (h : (pairGraph G c i j).Adj u v) :
    u∈ColorPairSet c i j ∧ v∈ColorPairSet c i j := by
  rcases h.2 with ⟨hu,hv⟩|⟨hu,hv⟩
  · exact ⟨Or.inl hu,Or.inr hv⟩
  · exact ⟨Or.inr hu,Or.inl hv⟩

theorem pairWalk_support (i j : Fin k) {u v : V} (p : (pairGraph G c i j).Walk u v)
    (hu : u∈ColorPairSet c i j) : ∀ x∈p.support,x∈ColorPairSet c i j := by
  induction p with
  | nil => intro x hx; simp at hx; subst x; exact hu
  | @cons u v z h p ih =>
    intro x hx
    simp only [SimpleGraph.Walk.support_cons,List.mem_cons] at hx
    rcases hx with rfl|hx
    · exact hu
    · exact ih (pair_adj_colors G c i j h).2 x hx

theorem pair_acyclic_of_induce (i j : Fin k)
    (hInduced : (G.induce (ColorPairSet c i j)).IsAcyclic) :
    (pairGraph G c i j).IsAcyclic := by
  intro u p hp
  have hu : u∈ColorPairSet c i j := by
    cases p with
    | nil => exact (hp.not_nil (by simp)).elim
    | cons h p => exact (pair_adj_colors G c i j h).1
  let S := ColorPairSet c i j
  have hs := pairWalk_support G c i j p hu
  let q := p.induce S hs
  have hq : q.IsCycle := by
    have hmap : (q.map (SimpleGraph.Embedding.induce (G:=pairGraph G c i j) S).toHom).IsCycle := by
      simpa [q] using hp
    exact (SimpleGraph.Walk.map_isCycle_iff_of_injective
      (f:=(SimpleGraph.Embedding.induce (G:=pairGraph G c i j) S).toHom) (SimpleGraph.Embedding.induce (G:=pairGraph G c i j) S).injective).1 hmap
  let f : (pairGraph G c i j).induce S →g G.induce S :=
    ⟨id,fun h=>h.1⟩
  have hcycle : (q.map f).IsCycle :=
    (SimpleGraph.Walk.map_isCycle_iff_of_injective (f:=f) Function.injective_id).2 hq
  exact hInduced _ hcycle

theorem acyclic_color_of_induced (hP : ProperColor G c)
    (h : ∀ i j : Fin k,i<j→(G.induce (ColorPairSet c i j)).IsAcyclic) :
    AcyclicColor G c := ⟨hP,fun i j hij=>pair_acyclic_of_induce G c i j (h i j hij)⟩

-- d represents prescribed symmetric squared-length derivatives.
def symmetricD (d : V→V→ℝ) : Prop := ∀ u v,G.Adj u v→d u v=d v u

def pairW (i : Fin k) (d : V→V→ℝ) (u v : V) : ℝ :=
  if c u=i then d u v else -(d u v)

theorem pairW_skew (i j : Fin k) (hij : i<j) (d : V→V→ℝ) (hd : symmetricD G d)
    (u v : V) (h : (pairGraph G c i j).Adj u v) :
    pairW c i d v u= -pairW c i d u v := by
  rcases h with ⟨hAdj,⟨hu,hv⟩|⟨hu,hv⟩⟩
  · simp [pairW,hu,hv,Ne.symm (ne_of_lt hij),hd u v hAdj]
  · simp [pairW,hu,hv,Ne.symm (ne_of_lt hij),hd u v hAdj]

def pairPotential (i j : Fin k) (d : V→V→ℝ) (v : V) : ℝ :=
  potential (pairGraph G c i j) (pairW c i d) v

theorem pairPotential_difference (hA : AcyclicColor G c) (i j : Fin k) (hij : i<j)
    (d : V→V→ℝ) (hd : symmetricD G d)
    (u v : V) (h : G.Adj u v) (hu : c u=i) (hv : c v=j) :
    pairPotential G c i j d u-pairPotential G c i j d v=d u v := by
  have hpair : (pairGraph G c i j).Adj u v := ⟨h,Or.inl ⟨hu,hv⟩⟩
  have he := forest_potential (pairGraph G c i j) (hA.2 i j hij) (pairW c i d)
    (pairW_skew G c i j hij d hd) u v hpair
  simpa [pairPotential,pairW,hu] using he

def totalCoord (x : Fin k→ℝ) : ℝ := ∑ i,x i

def center (x : Fin k→ℝ) : Fin k→ℝ := fun i=>x i-totalCoord x/(k:ℝ)

theorem center_zero_sum (x : Fin k→ℝ) (hk : 0<k) : totalCoord (center x)=0 := by
  have h : (k:ℝ)≠0 := by exact_mod_cast Nat.ne_of_gt hk
  unfold totalCoord center
  rw [Finset.sum_sub_distrib]
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  field_simp
  simp [totalCoord]

theorem center_difference (x : Fin k→ℝ) (i j : Fin k) :
    center x i-center x j=x i-x j := by unfold center; ring

def e (i : Fin k) : Fin k→ℝ := fun j=>if j=i then 1 else 0

theorem total_e (i : Fin k) : totalCoord (e i)=1 := by simp [totalCoord,e]

def simplex (i : Fin k) : Fin k→ℝ := center (e i)

theorem simplex_zero_sum (i : Fin k) (hk : 0<k) : totalCoord (simplex i)=0 :=
  center_zero_sum _ hk

theorem simplex_diff (i j l : Fin k) :
    simplex i l-simplex j l=e i l-e j l := by
  simp [simplex,center,total_e]

def rawP (G : SimpleGraph V) (c : V→Fin k) (d : V→V→ℝ) (v : V) : Fin k→ℝ :=
  fun j=>if c v<j then -(pairPotential G c (c v) j d v)
    else if j<c v then pairPotential G c j (c v) d v else 0

def displacement (d : V→V→ℝ) (v : V) : Fin k→ℝ :=
  center (rawP G c d v)

theorem rawP_self (d : V→V→ℝ) (v : V) : rawP G c d v (c v)=0 := by simp [rawP]

theorem displacement_i (d : V→V→ℝ) (v : V) (j : Fin k) (hij : c v<j) :
    displacement G c d v (c v)-displacement G c d v j =
      pairPotential G c (c v) j d v := by
  unfold displacement
  rw [center_difference,rawP_self]
  simp [rawP,hij]

theorem displacement_j (d : V→V→ℝ) (v : V) (i : Fin k) (hij : i<c v) :
    displacement G c d v i-displacement G c d v (c v) =
      pairPotential G c i (c v) d v := by
  unfold displacement
  rw [center_difference,rawP_self]
  simp [rawP,hij,not_lt_of_ge hij.le]

theorem displacement_zero_sum (d : V→V→ℝ) (v : V) (hk : 0<k) :
    totalCoord (displacement G c d v)=0 := center_zero_sum _ hk

def inner (x y : Fin k→ℝ) : ℝ := ∑ l,x l*y l

theorem simplex_inner (i j : Fin k) (p : Fin k→ℝ) :
    inner (fun l=>simplex i l-simplex j l) p=p i-p j := by
  unfold inner
  simp_rw [simplex_diff,sub_mul]
  rw [Finset.sum_sub_distrib]
  simp [e,ite_mul]

def normSq (x : Fin k→ℝ) : ℝ := ∑ l,x l^2

theorem normSq_nonneg (x : Fin k→ℝ) : 0≤normSq x := Finset.sum_nonneg (fun l _=>sq_nonneg _)

theorem simplex_normalized_distance (i j : Fin k) (h : i≠j) :
    normSq (fun l=>simplex i l-simplex j l)/2=1 := by
  have he : normSq (fun l=>simplex i l-simplex j l)=
      inner (fun l=>simplex i l-simplex j l) (fun l=>simplex i l-simplex j l) := by
    simp [normSq,inner,pow_two]
  rw [he,simplex_inner,simplex_diff,simplex_diff]
  simp [e,h,Ne.symm h]

def basePlacement (v : V) : Fin k→ℝ := simplex (c v)

theorem inner_symm (x y : Fin k→ℝ) : inner x y=inner y x :=
  Finset.sum_congr rfl (fun i _=>mul_comm _ _)

def derivative (p : V→Fin k→ℝ) (u v : V) : ℝ :=
  inner (fun l=>basePlacement c u l-basePlacement c v l) (fun l=>p u l-p v l)

theorem derivative_symm (p : V→Fin k→ℝ) (u v : V) : derivative c p u v=derivative c p v u := by
  unfold derivative inner
  exact Finset.sum_congr rfl (fun l _=>by ring)

theorem derivative_forward (hA : AcyclicColor G c) (d : V→V→ℝ) (hd : symmetricD G d)
    (u v : V) (h : G.Adj u v) (hij : c u<c v) :
    derivative c (displacement G c d) u v=d u v := by
  unfold derivative basePlacement
  rw [simplex_inner]
  have hu := displacement_i G c d u (c v) hij
  have hv := displacement_j G c d v (c u) hij
  have he := pairPotential_difference G c hA (c u) (c v) hij d hd u v h rfl rfl
  linarith

theorem derivative_exact (hA : AcyclicColor G c) (d : V→V→ℝ) (hd : symmetricD G d)
    (u v : V) (h : G.Adj u v) :
    derivative c (displacement G c d) u v=d u v := by
  rcases lt_or_gt_of_ne (hA.1 u v h) with hlt|hgt
  · exact derivative_forward G c hA d hd u v h hlt
  · rw [derivative_symm c _ u v,derivative_forward G c hA d hd v u h.symm hgt,hd v u h.symm]

theorem independent_length_derivatives (hA : AcyclicColor G c) (hk : 0<k)
    (d : V→V→ℝ) (hd : symmetricD G d) :
    ∃ p : V→Fin k→ℝ,(∀ v,totalCoord (p v)=0) ∧
      (∀ u v,G.Adj u v→derivative c p u v=d u v) :=
  ⟨displacement G c d,fun v=>displacement_zero_sum G c d v hk,derivative_exact G c hA d hd⟩

def perturbed (p : V→Fin k→ℝ) (t : ℝ) (v : V) : Fin k→ℝ := fun i=>basePlacement c v i+t*p v i

def distanceSq (x y : Fin k→ℝ) : ℝ := normSq (fun i=>x i-y i)/2

theorem perturbed_total (p : V→Fin k→ℝ) (t : ℝ) (hk : 0<k)
    (hp : ∀ v,totalCoord (p v)=0) (v : V) :
    totalCoord (perturbed c p t v)=0 := by
  unfold perturbed totalCoord
  rw [Finset.sum_add_distrib,←Finset.mul_sum]
  change totalCoord (basePlacement c v)+t*totalCoord (p v)=0
  rw [hp v,show totalCoord (basePlacement c v)=0 from simplex_zero_sum _ hk]
  ring

theorem distance_expansion (p : V→Fin k→ℝ) (t : ℝ) (u v : V) (hne : c u≠c v) :
    distanceSq (perturbed c p t u) (perturbed c p t v)=
      1+t*derivative c p u v+t^2*(normSq (fun i=>p u i-p v i)/2) := by
  have hbase : normSq (fun i=>basePlacement c u i-basePlacement c v i)/2=1 :=
    simplex_normalized_distance _ _ hne
  have he : normSq (fun i=>perturbed c p t u i-perturbed c p t v i)=
      normSq (fun i=>basePlacement c u i-basePlacement c v i)+
      2*t*derivative c p u v+t^2*normSq (fun i=>p u i-p v i) := by
    unfold normSq derivative inner
    rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    unfold perturbed
    ring
  unfold distanceSq
  rw [he]
  linarith

theorem distance_hasDerivAt (p : V→Fin k→ℝ) (u v : V) (hne : c u≠c v) :
    HasDerivAt (fun t : ℝ=>distanceSq (perturbed c p t u) (perturbed c p t v))
      (derivative c p u v) 0 := by
  rw [show (fun t : ℝ=>distanceSq (perturbed c p t u) (perturbed c p t v)) =
    (fun t : ℝ=>1+t*derivative c p u v+t^2*(normSq (fun i=>p u i-p v i)/2)) from
      funext (fun t=>distance_expansion c p t u v hne)]
  have h1 := (hasDerivAt_id (0:ℝ)).mul_const (derivative c p u v)
  have h2 := (hasDerivAt_pow 2 (0:ℝ)).mul_const (normSq (fun i=>p u i-p v i)/2)
  have h := ((hasDerivAt_const (0:ℝ) (1:ℝ)).fun_add h1).fun_add h2
  simpa using h

theorem independent_actual_derivatives (hA : AcyclicColor G c) (hk : 0<k)
    (d : V→V→ℝ) (hd : symmetricD G d) :
    ∃ p : V→Fin k→ℝ,(∀ v,totalCoord (p v)=0) ∧
      ∀ u v,G.Adj u v→HasDerivAt
        (fun t : ℝ=>distanceSq (perturbed c p t u) (perturbed c p t v)) (d u v) 0 := by
  obtain ⟨p,hp,hder⟩ := independent_length_derivatives G c hA hk d hd
  refine ⟨p,hp,?_⟩
  intro u v h
  rw [←hder u v h]
  exact distance_hasDerivAt c p u v (hA.1 u v h)

def maxBound (p : V→Fin k→ℝ) : ℝ :=
  ∑ u : V,∑ v : V,normSq (fun i=>p u i-p v i)/2

theorem maxBound_nonneg (p : V→Fin k→ℝ) : 0≤maxBound p :=
  Finset.sum_nonneg (fun u _=>Finset.sum_nonneg (fun v _=>div_nonneg (normSq_nonneg _) (by norm_num)))

theorem pair_le_maxBound (p : V→Fin k→ℝ) (u v : V) :
    normSq (fun i=>p u i-p v i)/2≤maxBound p := by
  have h1 : normSq (fun i=>p u i-p v i)/2≤∑ w : V,normSq (fun i=>p u i-p w i)/2 :=
    Finset.single_le_sum (f:=fun w=>normSq (fun i=>p u i-p w i)/2) (fun w _=>div_nonneg (normSq_nonneg _) (by norm_num)) (Finset.mem_univ v)
  have h2 : (∑ w : V,normSq (fun i=>p u i-p w i)/2)≤maxBound p :=
    Finset.single_le_sum (f:=fun z=>∑ w : V,normSq (fun i=>p z i-p w i)/2) (fun z _=>Finset.sum_nonneg (fun w _=>div_nonneg (normSq_nonneg _) (by norm_num))) (Finset.mem_univ u)
  exact h1.trans h2

def labelDerivative (label : V→V→Bool) (u v : V) : ℝ := if label u v then 1 else -1

def StrictLabels (label : V→V→Bool) (x : V→Fin k→ℝ) : Prop :=
  ∀ u v,G.Adj u v→ (if label u v then 1<distanceSq (x u) (x v)
    else distanceSq (x u) (x v)<1)

theorem strict_simplex_placement (hA : AcyclicColor G c) (hk : 0<k)
    (label : V→V→Bool) (hl : ∀ u v,G.Adj u v→label u v=label v u) :
    ∃ x : V→Fin k→ℝ,(∀ v,totalCoord (x v)=0) ∧ StrictLabels G label x := by
  let d := labelDerivative label
  have hd : symmetricD G d := by intro u v h; simp [d,labelDerivative,hl u v h]
  obtain ⟨p,hp,hder⟩ := independent_length_derivatives G c hA hk d hd
  let M := maxBound p
  have hM : 0≤M := maxBound_nonneg p
  let t : ℝ := 1/(2*(1+M))
  have ht : 0<t := by dsimp [t]; positivity
  have htm : t*M<1 := by
    unfold t
    rw [show 1/(2*(1+M))*M=M/(2*(1+M)) by ring]
    apply (div_lt_iff₀ (by positivity : 0<2*(1+M))).2 ?_
    linarith
  refine ⟨perturbed c p t,perturbed_total c p t hk hp,?_⟩
  intro u v h
  have he := distance_expansion c p t u v (hA.1 u v h)
  rw [hder u v h] at he
  have hq : 0≤normSq (fun i=>p u i-p v i)/2 := div_nonneg (normSq_nonneg _) (by norm_num)
  have hqM := pair_le_maxBound p u v
  change normSq (fun i=>p u i-p v i)/2≤M at hqM
  cases hl' : label u v
  · simp [hl']
    have hd' : d u v= -1 := by simp [d,labelDerivative,hl']
    rw [hd'] at he
    have hmul := mul_le_mul_of_nonneg_left hqM ht.le
    have hsmall : t*(normSq (fun i=>p u i-p v i)/2)<1 := hmul.trans_lt htm
    have hstrict := mul_lt_mul_of_pos_left hsmall ht
    nlinarith
  · simp [hl']
    have hd' : d u v=1 := by simp [d,labelDerivative,hl']
    rw [hd'] at he
    have hnon := mul_nonneg (sq_nonneg t) hq
    nlinarith

section Injective
open Filter
open scoped Topology

def serial (v : V) : ℝ := ((Fintype.equivFin V v).val:ℝ)

theorem serial_injective : Function.Injective (serial (V:=V)) := by
  intro u v h
  apply (Fintype.equivFin V).injective
  apply Fin.ext
  unfold serial at h
  exact_mod_cast h

def direction (i j : Fin k) : Fin k→ℝ := fun l=>e i l-e j l

theorem direction_sum (i j : Fin k) : totalCoord (direction i j)=0 := by
  unfold totalCoord direction
  rw [Finset.sum_sub_distrib]
  change totalCoord (e i)-totalCoord (e j)=0
  simp [total_e]

theorem direction_at (i j : Fin k) (hne : i≠j) : direction i j i=1 := by simp [direction,e,hne]

def nearPlacement (x : V→Fin k→ℝ) (i j : Fin k) (t : ℝ) (v : V) : Fin k→ℝ :=
  fun l=>x v l+t*serial v*direction i j l

theorem near_zero (x : V→Fin k→ℝ) (i j : Fin k) :
    nearPlacement x i j 0=x := by ext v l; simp [nearPlacement]

theorem near_total (x : V→Fin k→ℝ) (i j : Fin k) (t : ℝ)
    (hx : ∀ v,totalCoord (x v)=0) (v : V) :
    totalCoord (nearPlacement x i j t v)=0 := by
  unfold totalCoord nearPlacement
  rw [Finset.sum_add_distrib,←Finset.mul_sum]
  change totalCoord (x v)+t*serial v*totalCoord (direction i j)=0
  rw [hx v,direction_sum]
  ring

theorem near_distance_continuous (x : V→Fin k→ℝ) (i j : Fin k) (u v : V) :
    Continuous (fun t : ℝ=>distanceSq (nearPlacement x i j t u) (nearPlacement x i j t v)) := by
  unfold distanceSq normSq nearPlacement
  apply Continuous.div_const
  apply continuous_finset_sum
  intro l hl
  fun_prop

theorem near_strict_eventually (x : V→Fin k→ℝ) (i j : Fin k) (label : V→V→Bool)
    (hx : StrictLabels G label x) :
    ∀ᶠ t : ℝ in 𝓝 0,StrictLabels G label (nearPlacement x i j t) := by
  unfold StrictLabels
  apply Filter.eventually_all.2
  intro u
  apply Filter.eventually_all.2
  intro v
  by_cases h : G.Adj u v
  · have hc := (near_distance_continuous x i j u v).continuousAt (x:=0)
    have hh := hx u v h
    cases hlabel : label u v
    · simp [hlabel] at hh ⊢
      have hlt : distanceSq (nearPlacement x i j 0 u) (nearPlacement x i j 0 v)<1 := by simpa [near_zero] using hh
      exact fun _=>hc.eventually_lt continuousAt_const hlt
    · simp [hlabel] at hh ⊢
      have hlt : 1<distanceSq (nearPlacement x i j 0 u) (nearPlacement x i j 0 v) := by simpa [near_zero] using hh
      exact fun _=>continuousAt_const.eventually_lt hc hlt
  · exact Filter.Eventually.of_forall (fun _ hh=>(h hh).elim)

def forbiddenScalars (x : V→Fin k→ℝ) (i : Fin k) : Finset ℝ :=
  (Finset.univ : Finset (V×V)).image (fun uv=>(x uv.2 i-x uv.1 i)/(serial uv.1-serial uv.2))

theorem near_injective (x : V→Fin k→ℝ) (i j : Fin k) (hne : i≠j) (t : ℝ)
    (ht : t∉forbiddenScalars x i) : Function.Injective (nearPlacement x i j t) := by
  intro u v h
  by_contra huv
  have hs : serial u≠serial v := fun h=>huv (serial_injective h)
  have he := congrFun h i
  simp [nearPlacement,direction_at i j hne] at he
  have heq : (x v i-x u i)/(serial u-serial v)=t := by
    apply (div_eq_iff (sub_ne_zero.mpr hs)).2
    linarith [show t*(serial u-serial v)=t*serial u-t*serial v by ring]
  exact ht (Finset.mem_image.mpr ⟨(u,v),Finset.mem_univ _,heq⟩)

theorem injective_strict_placement (hA : AcyclicColor G c) (hk : 2≤k)
    (label : V→V→Bool) (hl : ∀ u v,G.Adj u v→label u v=label v u) :
    ∃ x : V→Fin k→ℝ,Function.Injective x ∧ (∀ v,totalCoord (x v)=0) ∧ StrictLabels G label x := by
  obtain ⟨x,hx,hs⟩ := strict_simplex_placement G c hA (by omega) label hl
  let i : Fin k := ⟨0,by omega⟩
  let j : Fin k := ⟨1,by omega⟩
  have hne : i≠j := by intro h; have hh := congrArg Fin.val h; simp [i,j] at hh
  obtain ⟨ε,hε,hnear⟩ := Metric.eventually_nhds_iff.mp (near_strict_eventually G x i j label hs)
  obtain ⟨t,ht,htnot⟩ := (Set.Ioo_infinite (show (0:ℝ)<ε from hε)).exists_notMem_finset (forbiddenScalars x i)
  have hdist : dist t 0<ε := by rw [Real.dist_eq,sub_zero,abs_of_pos ht.1]; exact ht.2
  exact ⟨nearPlacement x i j t,near_injective x i j hne t htnot,near_total x i j t hx,hnear hdist⟩

end Injective
end Color

section Euclidean
variable {V : Type*} [Fintype V] [DecidableEq V]

def sumLinear (k : ℕ) : EuclideanSpace ℝ (Fin k) →ₗ[ℝ] ℝ where
  toFun := fun x=>totalCoord x.ofLp
  map_add' := by
    intro x y
    simp [totalCoord,WithLp.ofLp_add,Pi.add_apply,Finset.sum_add_distrib]
  map_smul' := by
    intro r x
    simp only [WithLp.ofLp_smul,Pi.smul_apply,smul_eq_mul,totalCoord,RingHom.id_apply]
    rw [Finset.mul_sum]

def hyperplane (k : ℕ) : Submodule ℝ (EuclideanSpace ℝ (Fin k)) :=
  (sumLinear k).ker

theorem sumLinear_surjective (k : ℕ) (hk : 0<k) : Function.Surjective (sumLinear k) := by
  intro r
  let i : Fin k := ⟨0,hk⟩
  refine ⟨EuclideanSpace.single i r,?_⟩
  change totalCoord (EuclideanSpace.single i r).ofLp=r
  simp [totalCoord,EuclideanSpace.single,PiLp.single_apply]

theorem hyperplane_finrank (k : ℕ) (hk : 0<k) :
    Module.finrank ℝ (hyperplane k)=k-1 := by
  have h := LinearMap.finrank_range_add_finrank_ker (sumLinear k)
  rw [LinearMap.range_eq_top.mpr (sumLinear_surjective k hk),finrank_top,Module.finrank_self,
    finrank_euclideanSpace_fin] at h
  unfold hyperplane
  omega

def scaleEmbed (x : Fin k→ℝ) (hx : totalCoord x=0) : hyperplane k :=
  ⟨WithLp.toLp 2 (fun i=>x i/Real.sqrt 2),by
    change totalCoord (fun i=>x i/Real.sqrt 2)=0
    unfold totalCoord
    rw [←Finset.sum_div]
    change totalCoord x/Real.sqrt 2=0
    simp [hx]⟩

theorem scaleEmbed_injective (x y : Fin k→ℝ) (hx : totalCoord x=0) (hy : totalCoord y=0)
    (h : scaleEmbed x hx=scaleEmbed y hy) : x=y := by
  have he := congrArg (fun z : hyperplane k=>z.1.ofLp) h
  change (fun i=>x i/Real.sqrt 2)=(fun i=>y i/Real.sqrt 2) at he
  funext i
  have hh := congrFun he i
  have hs : Real.sqrt 2≠0 := by positivity
  exact (div_left_inj' hs).mp hh

theorem scaleEmbed_distSq (x y : Fin k→ℝ) (hx : totalCoord x=0) (hy : totalCoord y=0) :
    dist (scaleEmbed x hx) (scaleEmbed y hy)^2=distanceSq x y := by
  rw [dist_eq_norm]
  change ‖(WithLp.toLp 2 (fun i : Fin k=>x i/Real.sqrt 2) : EuclideanSpace ℝ (Fin k)) -
    WithLp.toLp 2 (fun i : Fin k=>y i/Real.sqrt 2)‖^2=distanceSq x y
  rw [EuclideanSpace.norm_sq_eq]
  simp only [WithLp.ofLp_sub,WithLp.ofLp_toLp,Pi.sub_apply,Real.norm_eq_abs,sq_abs,distanceSq,normSq]
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i hi
  rw [←sub_div,div_pow,Real.sq_sqrt (by norm_num : 0≤(2:ℝ))]

def EuclideanLabels (G : SimpleGraph V) (label : V→V→Bool) {d : ℕ}
    (x : V→EuclideanSpace ℝ (Fin d)) : Prop :=
  ∀ u v,G.Adj u v→(if label u v then 1<dist (x u) (x v) else dist (x u) (x v)<1)

theorem acyclic_color_euclidean (G : SimpleGraph V) (c : V→Fin k)
    (hk : 2≤k) (hA : AcyclicColor G c)
    (label : V→V→Bool) (hl : ∀ u v,G.Adj u v→label u v=label v u) :
    ∃ x : V→EuclideanSpace ℝ (Fin (k-1)),Function.Injective x ∧ EuclideanLabels G label x := by
  obtain ⟨x,hx,hzero,hstrict⟩ := injective_strict_placement G c hA hk label hl
  have he := hyperplane_finrank k (by omega)
  rw [←he]
  let y : V→hyperplane k := fun v=>scaleEmbed (x v) (hzero v)
  let E := (stdOrthonormalBasis ℝ (hyperplane k)).repr
  let z := fun v=>E (y v)
  refine ⟨z,?_,?_⟩
  · intro u v h
    exact hx (scaleEmbed_injective (x u) (x v) (hzero u) (hzero v) (E.injective h))
  · intro u v h
    have heq : dist (z u) (z v)^2=distanceSq (x u) (x v) := by
      change dist (E (y u)) (E (y v))^2=_
      rw [LinearIsometryEquiv.dist_map]
      exact scaleEmbed_distSq _ _ _ _
    have hh := hstrict u v h
    cases hlabel : label u v
    · simp [hlabel] at hh ⊢
      have hn : 0≤dist (z u) (z v) := dist_nonneg
      by_contra hc
      have hsq := mul_le_mul_of_nonneg_right (le_of_not_gt hc) hn
      nlinarith
    · simp [hlabel] at hh ⊢
      have hn : 0≤dist (z u) (z v) := dist_nonneg
      by_contra hc
      have hh' := mul_le_mul_of_nonneg_right (le_of_not_gt hc) hn
      nlinarith

theorem acyclic_five_color_R4 (G : SimpleGraph V) (c : V→Fin 5)
    (hA : AcyclicColor G c) (label : V→V→Bool)
    (hl : ∀ u v,G.Adj u v→label u v=label v u) :
    ∃ x : V→EuclideanSpace ℝ (Fin 4),Function.Injective x ∧ EuclideanLabels G label x :=
  acyclic_color_euclidean G c (by decide) hA label hl

theorem induced_five_color_R4 (G : SimpleGraph V) (c : V→Fin 5)
    (hP : ProperColor G c)
    (h : ∀ i j : Fin 5,i<j→(G.induce (ColorPairSet c i j)).IsAcyclic)
    (label : V→V→Bool) (hl : ∀ u v,G.Adj u v→label u v=label v u) :
    ∃ x : V→EuclideanSpace ℝ (Fin 4),Function.Injective x ∧ EuclideanLabels G label x :=
  acyclic_five_color_R4 G c (acyclic_color_of_induced G c hP h) label hl

end Euclidean
end
end AcyclicSimplex





#print axioms AcyclicSimplex.walkWeight
#print axioms AcyclicSimplex.walkWeight_concat
#print axioms AcyclicSimplex.walkWeight_copy
#print axioms AcyclicSimplex.component_rep
#print axioms AcyclicSimplex.rootOf
#print axioms AcyclicSimplex.rootOf_spec
#print axioms AcyclicSimplex.root
#print axioms AcyclicSimplex.root_reachable
#print axioms AcyclicSimplex.root_adj_eq
#print axioms AcyclicSimplex.rootPath
#print axioms AcyclicSimplex.rootPath_isPath
#print axioms AcyclicSimplex.common_root_difference
#print axioms AcyclicSimplex.potential
#print axioms AcyclicSimplex.forest_potential
#print axioms AcyclicSimplex.pairGraph
#print axioms AcyclicSimplex.ProperColor
#print axioms AcyclicSimplex.AcyclicColor
#print axioms AcyclicSimplex.ColorPairSet
#print axioms AcyclicSimplex.pair_adj_colors
#print axioms AcyclicSimplex.pairWalk_support
#print axioms AcyclicSimplex.pair_acyclic_of_induce
#print axioms AcyclicSimplex.acyclic_color_of_induced
#print axioms AcyclicSimplex.symmetricD
#print axioms AcyclicSimplex.pairW
#print axioms AcyclicSimplex.pairW_skew
#print axioms AcyclicSimplex.pairPotential
#print axioms AcyclicSimplex.pairPotential_difference
#print axioms AcyclicSimplex.totalCoord
#print axioms AcyclicSimplex.center
#print axioms AcyclicSimplex.center_zero_sum
#print axioms AcyclicSimplex.center_difference
#print axioms AcyclicSimplex.e
#print axioms AcyclicSimplex.total_e
#print axioms AcyclicSimplex.simplex
#print axioms AcyclicSimplex.simplex_zero_sum
#print axioms AcyclicSimplex.simplex_diff
#print axioms AcyclicSimplex.rawP
#print axioms AcyclicSimplex.displacement
#print axioms AcyclicSimplex.rawP_self
#print axioms AcyclicSimplex.displacement_i
#print axioms AcyclicSimplex.displacement_j
#print axioms AcyclicSimplex.displacement_zero_sum
#print axioms AcyclicSimplex.inner
#print axioms AcyclicSimplex.simplex_inner
#print axioms AcyclicSimplex.normSq
#print axioms AcyclicSimplex.normSq_nonneg
#print axioms AcyclicSimplex.simplex_normalized_distance
#print axioms AcyclicSimplex.basePlacement
#print axioms AcyclicSimplex.inner_symm
#print axioms AcyclicSimplex.derivative
#print axioms AcyclicSimplex.derivative_symm
#print axioms AcyclicSimplex.derivative_forward
#print axioms AcyclicSimplex.derivative_exact
#print axioms AcyclicSimplex.independent_length_derivatives
#print axioms AcyclicSimplex.perturbed
#print axioms AcyclicSimplex.distanceSq
#print axioms AcyclicSimplex.perturbed_total
#print axioms AcyclicSimplex.distance_expansion
#print axioms AcyclicSimplex.distance_hasDerivAt
#print axioms AcyclicSimplex.independent_actual_derivatives
#print axioms AcyclicSimplex.maxBound
#print axioms AcyclicSimplex.maxBound_nonneg
#print axioms AcyclicSimplex.pair_le_maxBound
#print axioms AcyclicSimplex.labelDerivative
#print axioms AcyclicSimplex.StrictLabels
#print axioms AcyclicSimplex.strict_simplex_placement
#print axioms AcyclicSimplex.serial
#print axioms AcyclicSimplex.serial_injective
#print axioms AcyclicSimplex.direction
#print axioms AcyclicSimplex.direction_sum
#print axioms AcyclicSimplex.direction_at
#print axioms AcyclicSimplex.nearPlacement
#print axioms AcyclicSimplex.near_zero
#print axioms AcyclicSimplex.near_total
#print axioms AcyclicSimplex.near_distance_continuous
#print axioms AcyclicSimplex.near_strict_eventually
#print axioms AcyclicSimplex.forbiddenScalars
#print axioms AcyclicSimplex.near_injective
#print axioms AcyclicSimplex.injective_strict_placement
#print axioms AcyclicSimplex.sumLinear
#print axioms AcyclicSimplex.hyperplane
#print axioms AcyclicSimplex.sumLinear_surjective
#print axioms AcyclicSimplex.hyperplane_finrank
#print axioms AcyclicSimplex.scaleEmbed
#print axioms AcyclicSimplex.scaleEmbed_injective
#print axioms AcyclicSimplex.scaleEmbed_distSq
#print axioms AcyclicSimplex.EuclideanLabels
#print axioms AcyclicSimplex.acyclic_color_euclidean
#print axioms AcyclicSimplex.acyclic_five_color_R4
#print axioms AcyclicSimplex.induced_five_color_R4
