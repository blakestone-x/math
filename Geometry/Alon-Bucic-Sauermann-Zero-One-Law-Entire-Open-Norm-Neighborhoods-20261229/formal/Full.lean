import Mathlib.Tactic
import Mathlib.Analysis.Convex.StrictConvexSpace
set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

namespace StablePatchFormal

abbrev Pt := ℤ × ℤ

def opposite (a : Pt) : Pt := (-a.1,-a.2)

def units (v : Pt) : List Pt :=
  let l : List Pt := [(3,0),(0,3),(3,-3),(2,2),v,(v.1-2,v.2-2)]
  l ++ l.map opposite

structure Row where
  v : Pt
  P : Pt
  A : Pt
  B : Pt
  num : ℤ
  den : ℤ
  deriving DecidableEq, Repr

def rows : Fin 12 → Row :=
  ![⟨(0,3),(-2,1),(-3,0),(0,3),1,3⟩,
    ⟨(0,6),(0,3),(0,-3),(0,6),2,3⟩,
    ⟨(3,6),(3,0),(3,-3),(3,6),1,3⟩,
    ⟨(-2,1),(3,0),(0,-3),(4,1),3,4⟩,
    ⟨(-2,4),(3,0),(2,2),(4,-2),1,2⟩,
    ⟨(1,4),(0,3),(-3,0),(1,4),3,4⟩,
    ⟨(-4,-1),(3,0),(0,-3),(4,1),3,4⟩,
    ⟨(-4,2),(3,0),(-3,0),(6,0),2,3⟩,
    ⟨(-1,2),(-1,2),(3,0),(-3,3),2,3⟩,
    ⟨(-6,-3),(3,0),(0,-3),(6,3),1,2⟩,
    ⟨(-6,0),(3,0),(-3,0),(6,0),2,3⟩,
    ⟨(-3,0),(3,0),(0,-3),(5,2),3,5⟩]

def valid (r : Row) : Prop :=
  r.P ∈ units r.v ∧ r.A ∈ units r.v ∧ r.B ∈ units r.v ∧ r.A ≠ r.B ∧
    0 < r.num ∧ r.num < r.den ∧
    r.den*r.P.1=(r.den-r.num)*r.A.1+r.num*r.B.1 ∧
    r.den*r.P.2=(r.den-r.num)*r.A.2+r.num*r.B.2

instance (r : Row) : Decidable (valid r) := by unfold valid; infer_instance

theorem all_rows_valid : ∀ i : Fin 12, valid (rows i) := by decide

def collision (k : Fin 4) (i j : Fin 3) : Pt :=
  (3*(i.val:ℤ)-2*(k.val:ℤ),3*(j.val:ℤ)-2*(k.val:ℤ))

theorem all_collisions_covered : ∀ (k : Fin 4) (i j : Fin 3),
    i < j → ∃ r : Fin 12, (rows r).v=collision k i j := by decide

theorem distinct_collision_rows : Function.Injective (fun i : Fin 12 => (rows i).v) := by decide

def castPt (p : Pt) : ℝ × ℝ := ((p.1:ℝ),(p.2:ℝ))

theorem castPt_injective : Function.Injective castPt := by
  intro a b hab
  have h1 := congrArg Prod.fst hab
  have h2 := congrArg Prod.snd hab
  change (a.1:ℝ)=(b.1:ℝ) at h1
  change (a.2:ℝ)=(b.2:ℝ) at h2
  exact Prod.ext (by exact_mod_cast h1) (by exact_mod_cast h2)

theorem row_combo (r : Row) (hr : valid r) :
    castPt r.P = (((r.den:ℝ)-(r.num:ℝ))/(r.den:ℝ)) • castPt r.A +
      ((r.num:ℝ)/(r.den:ℝ)) • castPt r.B := by
  rcases hr with ⟨_,_,_,_,hnum,hden,hx,hy⟩
  have hd : (r.den:ℝ) ≠ 0 := by exact_mod_cast (ne_of_gt (lt_trans hnum hden))
  apply Prod.ext
  · change (r.P.1:ℝ) = (((r.den:ℝ)-(r.num:ℝ))/(r.den:ℝ))*(r.A.1:ℝ)+
      ((r.num:ℝ)/(r.den:ℝ))*(r.B.1:ℝ)
    have hh : (r.den:ℝ)*(r.P.1:ℝ) =
      ((r.den:ℝ)-(r.num:ℝ))*(r.A.1:ℝ)+(r.num:ℝ)*(r.B.1:ℝ) := by exact_mod_cast hx
    field_simp
    linarith
  · change (r.P.2:ℝ) = (((r.den:ℝ)-(r.num:ℝ))/(r.den:ℝ))*(r.A.2:ℝ)+
      ((r.num:ℝ)/(r.den:ℝ))*(r.B.2:ℝ)
    have hh : (r.den:ℝ)*(r.P.2:ℝ) =
      ((r.den:ℝ)-(r.num:ℝ))*(r.A.2:ℝ)+(r.num:ℝ)*(r.B.2:ℝ) := by exact_mod_cast hy
    field_simp
    linarith

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [StrictConvexSpace ℝ E]

theorem valid_row_impossible (F : (ℝ×ℝ) →ₗ[ℝ] E) (hF : Function.Injective F)
    (r : Row) (hr : valid r) (h : ∀ p ∈ units r.v, ‖F (castPt p)‖=1) : False := by
  have hc := row_combo r hr
  rcases hr with ⟨hp,ha,hb,hne,hn,hd,hx,hy⟩
  have hne' : F (castPt r.A) ≠ F (castPt r.B) := fun he => hne (castPt_injective (hF he))
  have hn' : (0:ℝ)<r.num := by exact_mod_cast hn
  have hd' : (r.num:ℝ)<r.den := by exact_mod_cast hd
  have hdpos : (0:ℝ)<r.den := hn'.trans hd'
  have H := norm_combo_lt_of_ne (show ‖F (castPt r.A)‖≤(1:ℝ) by rw [h _ ha])
    (show ‖F (castPt r.B)‖≤(1:ℝ) by rw [h _ hb]) hne'
    (div_pos (sub_pos.mpr hd') hdpos) (div_pos hn' hdpos)
    (show (((r.den:ℝ)-(r.num:ℝ))/(r.den:ℝ))+((r.num:ℝ)/(r.den:ℝ))=1 by field_simp; ring)
  have hm := congrArg F hc
  rw [map_add,map_smul,map_smul] at hm
  rw [←hm,h _ hp] at H
  linarith

theorem strict_collision_impossible (F : (ℝ×ℝ) →ₗ[ℝ] E) (hF : Function.Injective F)
    (k : Fin 4) (i j : Fin 3) (hij : i<j)
    (h : ∀ p ∈ units (collision k i j), ‖F (castPt p)‖=1) : False := by
  obtain ⟨r,hr⟩ := all_collisions_covered k i j hij
  exact valid_row_impossible F hF (rows r) (all_rows_valid r) (by simpa only [hr] using h)

theorem segment_small_sq (a b m dist : ℝ)
    (ha : a ≤ (20/19)^2) (hb : b ≤ (20/19)^2) (hm : (20/21)^2 ≤ m)
    (hpar : dist=2*a+2*b-4*m) :
    (21/20)^2*dist < 1 := by
  norm_num at *
  linarith

theorem euclidean_near_absence_sq (a b diff sum : ℝ)
    (ha : (20/21)^2 ≤ a) (hb : (20/21)^2 ≤ b) (hd : diff ≤ (20/19)^2)
    (hpar : sum=2*a+2*b-diff) :
    (19/20)^2*(2/3)^2*sum ≥ 4012/3969 := by
  norm_num at *
  linarith

theorem exact_absence_margin : (1:ℝ)<4012/3969 := by norm_num


theorem base_collision_only : ∀ (k : Fin 4) (i j : Fin 3),
    3*i.val=2*k.val → 3*j.val=2*k.val →
    (k.val=0 ∧ i.val=0 ∧ j.val=0) ∨ (k.val=3 ∧ i.val=2 ∧ j.val=2) := by decide

omit [StrictConvexSpace ℝ E] in
theorem unit_list_norms (F : (ℝ×ℝ) →ₗ[ℝ] E) (v : Pt)
    (h1 : ‖F (castPt (3,0))‖=1) (h2 : ‖F (castPt (0,3))‖=1)
    (h3 : ‖F (castPt (3,-3))‖=1) (h4 : ‖F (castPt (2,2))‖=1)
    (h5 : ‖F (castPt v)‖=1) (h6 : ‖F (castPt (v.1-2,v.2-2))‖=1) :
    ∀ p ∈ units v, ‖F (castPt p)‖=1 := by
  have hbase : ∀ p ∈ ([(3,0),(0,3),(3,-3),(2,2),v,(v.1-2,v.2-2)] : List Pt),
      ‖F (castPt p)‖=1 := by
    intro p hp
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hp
    rcases hp with rfl|rfl|rfl|rfl|rfl|rfl <;> assumption
  intro p hp
  change p ∈ ([(3,0),(0,3),(3,-3),(2,2),v,(v.1-2,v.2-2)] : List Pt) ++
    ([(3,0),(0,3),(3,-3),(2,2),v,(v.1-2,v.2-2)] : List Pt).map opposite at hp
  rcases List.mem_append.mp hp with hp|hp
  · exact hbase p hp
  · obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    have he : castPt (opposite q) = - castPt q := by
      apply Prod.ext <;> simp [castPt,opposite]
    rw [he,map_neg,norm_neg]
    exact hbase q hq

#print axioms base_collision_only
#print axioms unit_list_norms
#print axioms all_rows_valid
#print axioms all_collisions_covered
#print axioms distinct_collision_rows
#print axioms castPt_injective
#print axioms row_combo
#print axioms valid_row_impossible
#print axioms strict_collision_impossible
#print axioms segment_small_sq
#print axioms euclidean_near_absence_sq
#print axioms exact_absence_margin
end StablePatchFormal
