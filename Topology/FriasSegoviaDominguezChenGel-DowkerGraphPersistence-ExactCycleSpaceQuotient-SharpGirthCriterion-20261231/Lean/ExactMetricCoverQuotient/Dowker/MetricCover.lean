import Dowker.Canonical
import Mathlib.Data.Real.Basic
namespace Dowker
set_option linter.unusedVariables false
variable {V I : Type*}

/-- Literal finite weighted walk: length accumulated edge by edge. -/
inductive WeightedWalk (E : V→V→Prop) (w : V→V→ℝ) : V→V→ℝ→Prop
  | nil (u : V) : WeightedWalk E w u u 0
  | step {u v z : V} {r : ℝ} : WeightedWalk E w u v r → E v z →
    WeightedWalk E w u z (r+w v z)

/-- Shortest-path distance characterized by attainment and minimality over actual walks. -/
structure WeightedMetric (V : Type*) where
  E : V→V→Prop
  symmetric : ∀ u v,E u v→E v u
  weight : V→V→ℝ
  nonneg : ∀ u v,E u v→0≤weight u v
  dist : V→V→ℝ
  self : ∀ u,dist u u=0
  attain : ∀ u v,WeightedWalk E weight u v (dist u v)
  minimal : ∀ u v r,WeightedWalk E weight u v r→dist u v≤r

variable (G : WeightedMetric V)
theorem weighted_walk_nonneg {u v : V} {r : ℝ} (h : WeightedWalk G.E G.weight u v r) : 0≤r := by
  induction h with
  | nil => exact le_refl _
  | @step v z r hp he ih => exact add_nonneg ih (G.nonneg v z he)

theorem ball_path {u v : V} {r t : ℝ} (h : WeightedWalk G.E G.weight u v r) (hr : r≤t) :
    Relation.ReflTransGen (fun x y=>G.E x y ∧ G.dist u x≤t ∧ G.dist u y≤t) u v := by
  induction h with
  | nil => exact Relation.ReflTransGen.refl
  | @step v z r hp he ih =>
    have hr' : r≤t := by linarith [G.nonneg v z he]
    have hv : G.dist u v≤t := le_trans (G.minimal _ _ _ hp) hr'
    have hz : G.dist u z≤t := le_trans (G.minimal _ _ _ (WeightedWalk.step hp he)) hr
    exact (ih hr').tail ⟨he,hv,hz⟩

theorem ball_relation_symm (u : V) (t : ℝ) :
    ∀ x y, (G.E x y ∧ G.dist u x≤t ∧ G.dist u y≤t)→
      (G.E y x ∧ G.dist u y≤t ∧ G.dist u x≤t) :=
  fun x y h=>⟨G.symmetric x y h.1,h.2.2,h.2.1⟩

theorem reflTrans_reverse {E : V→V→Prop} (hs : ∀ x y,E x y→E y x)
    {u v : V} (h : Relation.ReflTransGen E u v) : Relation.ReflTransGen E v u := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail hpath hlast ih => exact (Relation.ReflTransGen.single (hs _ _ hlast)).trans ih

theorem metric_ball_connected (l x y : V) (t : ℝ) (hx : G.dist l x≤t) (hy : G.dist l y≤t) :
    Relation.ReflTransGen (fun u v=>G.E u v ∧ G.dist l u≤t ∧ G.dist l v≤t) x y :=
  (reflTrans_reverse (ball_relation_symm G l t) (ball_path G (G.attain l x) hx)).trans
    (ball_path G (G.attain l y) hy)

def Covered (landmark : I→V) (t : ℝ) := {v : V // ∃ i,G.dist (landmark i) v≤t}

theorem transport_cover_path {P : V→Prop} {E : V→V→Prop} {u v : V}
    (h : Relation.ReflTransGen (fun x y=>E x y ∧ P x ∧ P y) u v) (hu : P u) (hv : P v) :
    Relation.ReflTransGen (fun x y : {v // P v}=>E x.val y.val) ⟨u,hu⟩ ⟨v,hv⟩ := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | @tail b c hpath hedge ih =>
    exact (ih hedge.2.1).tail hedge.1

theorem lift_ball_path (landmark : I→V) (i : I) (t : ℝ)
    (x y : Covered G landmark t) (hx : G.dist (landmark i) x.val≤t)
    (hy : G.dist (landmark i) y.val≤t) :
    Relation.ReflTransGen (fun u v : Covered G landmark t=>
      G.E u.val v.val ∧ G.dist (landmark i) u.val≤t ∧ G.dist (landmark i) v.val≤t) x y := by
  have h := metric_ball_connected G (landmark i) x.val y.val t hx hy
  let P : V→Prop := fun v=>∃ i,G.dist (landmark i) v≤t
  let R : V→V→Prop := fun u v=>G.E u v ∧ G.dist (landmark i) u≤t ∧ G.dist (landmark i) v≤t
  have h' : Relation.ReflTransGen (fun u v=>R u v ∧ P u ∧ P v) x.val y.val :=
    Relation.ReflTransGen.mono (fun u v hu=>⟨hu,⟨i,hu.2.1⟩,⟨i,hu.2.2⟩⟩) h
  exact transport_cover_path h' x.property y.property

noncomputable def metricCover (landmark : I→V) (t : ℝ) (ht : 0≤t) :
    Cover (Covered G landmark t) I where
  E x y:=G.E x.val y.val
  member i v:=G.dist (landmark i) v.val≤t
  vertexCovered v:=v.property
  nonempty i:=⟨⟨landmark i,⟨i,by rw [G.self]; exact ht⟩⟩,by rw [G.self]; exact ht⟩
  connected i u v hu hv:=lift_ball_path G landmark i t u v hu hv

theorem metric_nerve_triangle_iff (landmark : I→V) (t : ℝ) (ht : 0≤t) (i j k : I) :
    nerveTriangle (metricCover G landmark t ht) i j k ↔
      ∃ v : V,G.dist (landmark i) v≤t ∧ G.dist (landmark j) v≤t ∧ G.dist (landmark k) v≤t := by
  constructor
  · rintro ⟨v,h⟩; exact ⟨v.val,h⟩
  · rintro ⟨v,hi,hj,hk⟩; exact ⟨⟨v,⟨i,hi⟩⟩,hi,hj,hk⟩

variable {F : Type*} [Field F]
noncomputable def exact_metric_cycle_classes (landmark : I→V) (t : ℝ) (ht : 0≤t) :=
  exact_cycle_classes (F:=F) (metricCover G landmark t ht)


def scaleIncl (landmark : I→V) {s t : ℝ} (hst : s≤t) :
    Covered G landmark s→Covered G landmark t :=
  fun v=>⟨v.val,by obtain ⟨i,hi⟩:=v.property; exact ⟨i,le_trans hi hst⟩⟩

theorem metric_scale_natural (landmark : I→V) {s t : ℝ} (hs : 0≤s) (hst : s≤t)
    (c : Chain F (Covered G landmark s))
    (hc : c∈cycles (unionEdge (metricCover G landmark s hs))) :
    nQ (metricCover G landmark t (le_trans hs hst))
      (q (metricCover G landmark t (le_trans hs hst)) (chainMap (scaleIncl G landmark hst) c))=
      nQ (metricCover G landmark t (le_trans hs hst)) (q (metricCover G landmark s hs) c) := by
  exact q_natural_cycle _ _ (scaleIncl G landmark hst) (fun u v h=>h)
    (fun i v h=>le_trans h hst) c hc

theorem metric_kernel_monotone (landmark : I→V) {s t : ℝ} (hs : 0≤s) (hst : s≤t) :
    K (F:=F) (metricCover G landmark s hs) ≤
      (K (metricCover G landmark t (le_trans hs hst))).comap (chainMap (scaleIncl G landmark hst)) :=
  mapK _ _ _ (fun u v h=>h) (fun i v h=>le_trans h hst)


theorem metric_nerve_edge_iff (landmark : I→V) (t : ℝ) (ht : 0≤t) (i j : I) :
    nerveEdge (metricCover G landmark t ht) i j ↔
      ∃ v : V,G.dist (landmark i) v≤t ∧ G.dist (landmark j) v≤t := by
  constructor
  · rintro ⟨v,h⟩; exact ⟨v.val,h⟩
  · rintro ⟨v,hi,hj⟩; exact ⟨⟨v,⟨i,hi⟩⟩,hi,hj⟩

theorem metric_union_edge_iff (landmark : I→V) (t : ℝ) (ht : 0≤t)
    (u v : Covered G landmark t) :
    unionEdge (metricCover G landmark t ht) u v ↔
      G.E u.val v.val ∧ ∃ i,G.dist (landmark i) u.val≤t ∧ G.dist (landmark i) v.val≤t := by
  constructor
  · rintro ⟨i,hE,hu,hv⟩; exact ⟨hE,i,hu,hv⟩
  · rintro ⟨hE,i,hu,hv⟩; exact ⟨i,hE,hu,hv⟩

end Dowker

#print axioms Dowker.weighted_walk_nonneg
#print axioms Dowker.ball_path
#print axioms Dowker.ball_relation_symm
#print axioms Dowker.reflTrans_reverse
#print axioms Dowker.metric_ball_connected
#print axioms Dowker.Covered
#print axioms Dowker.transport_cover_path
#print axioms Dowker.lift_ball_path
#print axioms Dowker.metricCover
#print axioms Dowker.metric_nerve_triangle_iff
#print axioms Dowker.exact_metric_cycle_classes
#print axioms Dowker.scaleIncl
#print axioms Dowker.metric_scale_natural
#print axioms Dowker.metric_kernel_monotone
#print axioms Dowker.metric_nerve_edge_iff
#print axioms Dowker.metric_union_edge_iff
