import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.List.OfFn

set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
namespace ShotFIFO
noncomputable section

open List BigOperators

-- Jobs are stored from youngest to oldest. Fill the capacity of each younger
-- job before assigning positive residual work to the next older job.
def residual : ℝ → List ℝ → List ℝ
  | _, [] => []
  | w,b::bs => min w b :: residual (max 0 (w-b)) bs

def admitted : List ℝ → Prop := List.Forall (fun b => 0 < b)

def mass (bs : List ℝ) : ℕ → ℝ
  | 0 => 0
  | k+1 => match bs with
    | [] => 0
    | b::ys => b + mass ys k

def count (w : ℝ) (bs : List ℝ) : ℕ :=
  ((residual w bs).filter (fun b=>decide (0<b))).length

theorem admitted_cons {b : ℝ} {bs : List ℝ} :
    admitted (b::bs) ↔ 0<b ∧ admitted bs := by simp [admitted]

theorem mass_eq_take (bs : List ℝ) (k : ℕ) : mass bs k=(bs.take k).sum := by
  induction k generalizing bs with
  | zero => simp [mass]
  | succ k ih => cases bs <;> simp [mass,ih]

theorem mass_nonneg (bs : List ℝ) (h : admitted bs) (k : ℕ) : 0≤mass bs k := by
  induction k generalizing bs with
  | zero => simp [mass]
  | succ k ih =>
    cases bs with
    | nil => simp [mass]
    | cons b bs =>
      obtain ⟨hb,hbs⟩ := admitted_cons.1 h
      exact add_nonneg hb.le (ih bs hbs)

theorem sum_nonneg (bs : List ℝ) (h : admitted bs) : 0≤bs.sum := by
  have he := mass_nonneg bs h bs.length
  simpa [mass_eq_take] using he

theorem residual_length (w : ℝ) (bs : List ℝ) :
    (residual w bs).length=bs.length := by
  induction bs generalizing w with
  | nil => rfl
  | cons b bs ih => simp [residual,ih]

theorem residual_zero (bs : List ℝ) (h : admitted bs) :
    residual 0 bs=List.replicate bs.length 0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    obtain ⟨hb,hbs⟩ := admitted_cons.1 h
    simp [residual,min_eq_left hb.le,max_eq_left (by linarith : -b≤0),ih hbs]
    rfl

theorem count_zero (bs : List ℝ) (h : admitted bs) : count 0 bs=0 := by
  simp [count,residual_zero bs h]

theorem residual_sum (w : ℝ) (bs : List ℝ) (hw : 0≤w) (h : admitted bs)
    (hcap : w≤bs.sum) : (residual w bs).sum=w := by
  induction bs generalizing w with
  | nil => simp at hcap; simp [residual]; linarith
  | cons b bs ih =>
    obtain ⟨hb,hbs⟩ := admitted_cons.1 h
    have hs := sum_nonneg bs hbs
    have hcap' : max 0 (w-b)≤bs.sum := by simp at hcap; exact max_le hs (by linarith)
    simp [residual,ih _ (le_max_left _ _) hbs hcap']
    by_cases hb' : w≤b
    · rw [min_eq_left hb',max_eq_left (sub_nonpos.mpr hb')]; ring
    · have he : b≤w := le_of_not_ge hb'
      rw [min_eq_right he,max_eq_right (sub_nonneg.mpr he)]; ring

theorem count_pos_iff (w : ℝ) (bs : List ℝ) (hw : 0≤w) (h : admitted bs)
    (hcap : w≤bs.sum) : ∀ k : ℕ, k+1≤count w bs ↔ mass bs k<w := by
  induction bs generalizing w with
  | nil =>
    intro k
    have hw0 : w=0 := by simp at hcap; linarith
    subst w
    cases k <;> simp [count,residual,mass]
  | cons b bs ih =>
    obtain ⟨hb,hbs⟩ := admitted_cons.1 h
    have hs := sum_nonneg bs hbs
    have hc : max 0 (w-b)≤bs.sum := by simp at hcap; exact max_le hs (by linarith)
    by_cases hzero : w=0
    · subst w
      intro k
      have hm := mass_nonneg (b::bs) h k
      simp [count_zero _ h,not_lt.mpr hm]
    · have hpos : 0<w := lt_of_le_of_ne hw (Ne.symm hzero)
      have hmin : 0<min w b := lt_min hpos hb
      have hc' : count w (b::bs)=count (max 0 (w-b)) bs + 1 := by
        simp [count,residual,hmin]
      intro k
      cases k with
      | zero => simp [mass,hc',hpos]
      | succ k =>
        rw [hc',Nat.succ_le_succ_iff,ih _ (le_max_left _ _) hbs hc k]
        have hm := mass_nonneg bs hbs k
        simp [mass,lt_max_iff,not_lt.mpr hm]
        constructor <;> intro h <;> linarith

theorem count_suffix_identity (w : ℝ) (bs : List ℝ) (hw : 0≤w) (h : admitted bs)
    (hcap : w≤bs.sum) (n : ℕ) (hn : 1≤n) :
    n≤count w bs ↔ (bs.take (n-1)).sum<w := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
  simpa [mass_eq_take] using count_pos_iff w bs hw h hcap k

theorem arrival_residual (w b : ℝ) (bs : List ℝ) (hw : 0≤w) :
    residual (w+b) (b::bs)=b::residual w bs := by
  simp [residual,min_eq_right (by linarith : b≤w+b),max_eq_right hw]


-- Physical FCFS state: one residual per requirement, nonnegative, bounded,
-- and every younger job must be untouched whenever any older work remains.
inductive Valid : List ℝ → List ℝ → Prop
  | nil : Valid [] []
  | cons {b r : ℝ} {bs rs : List ℝ} :
      0≤r → r≤b → Valid bs rs → (0<rs.sum → r=b) → Valid (b::bs) (r::rs)

theorem Valid.sum_bounds {bs rs : List ℝ} (h : Valid bs rs) :
    0≤rs.sum ∧ rs.sum≤bs.sum := by
  induction h with
  | nil => simp
  | @cons b r bs rs hr hb h hp ih =>
    simp only [List.sum_cons]
    exact ⟨add_nonneg hr ih.1,add_le_add hb ih.2⟩

theorem valid_residual (w : ℝ) (bs : List ℝ) (hw : 0≤w) (h : admitted bs)
    (hcap : w≤bs.sum) : Valid bs (residual w bs) := by
  induction bs generalizing w with
  | nil => exact Valid.nil
  | cons b bs ih =>
    obtain ⟨hb,hbs⟩ := admitted_cons.1 h
    have hs := sum_nonneg bs hbs
    have hc : max 0 (w-b)≤bs.sum := by simp at hcap; exact max_le hs (by linarith)
    refine Valid.cons (le_min hw hb.le) (min_le_right _ _)
      (ih _ (le_max_left _ _) hbs hc) ?_
    rw [residual_sum _ _ (le_max_left _ _) hbs hc]
    intro hp
    have he : 0<w-b := by simpa using hp
    exact min_eq_right (by linarith)

theorem valid_unique {bs rs : List ℝ} (h : Valid bs rs) :
    residual rs.sum bs=rs := by
  induction h with
  | nil => rfl
  | @cons b r bs rs hr hb h hp ih =>
    obtain ⟨hs,hcap⟩ := h.sum_bounds
    have he : min (r+rs.sum) b=r := by
      by_cases hz : rs.sum=0
      · simpa [hz] using min_eq_left hb
      · rw [hp (lt_of_le_of_ne hs (Ne.symm hz))]
        exact min_eq_right (by linarith)
    have hm : max 0 (r+rs.sum-b)=rs.sum := by
      by_cases hz : rs.sum=0
      · simp [hz,max_eq_left (sub_nonpos.mpr hb)]
      · rw [hp (lt_of_le_of_ne hs (Ne.symm hz))]
        rw [show b+rs.sum-b=rs.sum by ring,max_eq_right hs]
    simp [residual,he,hm,ih]

theorem valid_state_iff (bs rs : List ℝ) (w : ℝ) (h : admitted bs)
    (hw : 0≤w) (hcap : w≤bs.sum) :
    Valid bs rs ∧ rs.sum=w ↔ rs=residual w bs := by
  constructor
  · rintro ⟨hv,he⟩
    simpa [he] using (valid_unique hv).symm
  · intro he
    subst rs
    exact ⟨valid_residual w bs hw h hcap,residual_sum w bs hw h hcap⟩

theorem residual_mono (bs : List ℝ) {w v : ℝ} (h : w≤v) :
    List.Forall₂ (· ≤ ·) (residual w bs) (residual v bs) := by
  induction bs generalizing w v with
  | nil => exact List.Forall₂.nil
  | cons b bs ih =>
    exact List.Forall₂.cons (min_le_min h le_rfl)
      (ih (max_le_max le_rfl (sub_le_sub_right h b)))

theorem residual_append (w : ℝ) (ys zs : List ℝ) (hy : admitted ys) (hw : 0≤w) :
    residual w (ys++zs)=residual w ys ++ residual (max 0 (w-ys.sum)) zs := by
  induction ys generalizing w with
  | nil => simp [residual,max_eq_right hw]
  | cons b ys ih =>
    obtain ⟨hb,hys⟩ := admitted_cons.1 hy
    have hs := sum_nonneg ys hys
    have he : max 0 (max 0 (w-b)-ys.sum)=max 0 (w-(b+ys.sum)) := by
      by_cases hwb : 0≤w-b
      · rw [max_eq_right hwb]
        congr 1
        ring
      · rw [max_eq_left (le_of_not_ge hwb),max_eq_left (by linarith),max_eq_left (by linarith)]
    simp [residual,ih _ hys (le_max_left _ _),he]

theorem older_residual (w : ℝ) (bs zs : List ℝ) (b : ℝ) (h : admitted bs) (hw : 0≤w) :
    residual w (bs++b::zs)=residual w bs ++
      (min (max 0 (w-bs.sum)) b :: residual (max 0 (max 0 (w-bs.sum)-b)) zs) := by
  rw [residual_append w bs (b::zs) h hw]
  rfl

section FiniteWork
variable {I : Type*} [DecidableEq I]
open scoped BigOperators

def shotWork (r t y : ℝ) (J : Finset I) (arrival req : I→ℝ) : ℝ :=
  y * Real.exp (-r*t) + ∑ i∈J,req i * Real.exp (-r*(t-arrival i))

def defects (r t : ℝ) (J : Finset I) (arrival req : I→ℝ) : ℝ :=
  ∑ i∈J,req i * (Real.exp (r*t)-Real.exp (r*arrival i))

def served (r t y : ℝ) (J : Finset I) (arrival req : I→ℝ) : ℝ :=
  y + (∑ i∈J,req i) - shotWork r t y J arrival req

theorem exp_decay_cancel (r t s : ℝ) :
    Real.exp (r*t) * Real.exp (-r*(t-s))=Real.exp (r*s) := by
  rw [←Real.exp_add]
  congr 1
  ring

theorem scaled_shotWork (r t y : ℝ) (J : Finset I) (arrival req : I→ℝ) :
    Real.exp (r*t)*shotWork r t y J arrival req =
      y + ∑ i∈J,req i*Real.exp (r*arrival i) := by
  unfold shotWork
  rw [mul_add,Finset.mul_sum]
  have he : Real.exp (r*t)*Real.exp (-r*t)=1 := by
    rw [←Real.exp_add,show r*t + -r*t=0 by ring,Real.exp_zero]
  have h1 : Real.exp (r*t)*(y*Real.exp (-r*t))=y := by
    calc
      _ = y*(Real.exp (r*t)*Real.exp (-r*t)) := by ring
      _ = _ := by rw [he,mul_one]
  rw [h1]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  calc
    _ = req i*(Real.exp (r*t)*Real.exp (-r*(t-arrival i))) := by ring
    _ = _ := by rw [exp_decay_cancel]

theorem scaled_defects (r t : ℝ) (J : Finset I) (arrival req : I→ℝ) :
    defects r t J arrival req =
      Real.exp (r*t)*(∑ i∈J,req i) - ∑ i∈J,req i*Real.exp (r*arrival i) := by
  unfold defects
  rw [Finset.mul_sum,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem defects_nonneg (r t : ℝ) (hr : 0≤r) (J : Finset I) (arrival req : I→ℝ)
    (ha : ∀ i∈J,arrival i≤t) (hb : ∀ i∈J,0≤req i) :
    0≤defects r t J arrival req := by
  apply Finset.sum_nonneg
  intro i hi
  exact mul_nonneg (hb i hi) (sub_nonneg.mpr (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (ha i hi) hr)))

theorem defect_suffix_equiv (r t y : ℝ) (J : Finset I) (arrival req : I→ℝ) :
    (∑ i∈J,req i) < shotWork r t y J arrival req ↔
      defects r t J arrival req < y := by
  have hpos := Real.exp_pos (r*t)
  rw [←mul_lt_mul_iff_of_pos_left hpos,scaled_shotWork,scaled_defects]
  constructor <;> intro h <;> linarith

theorem tagged_sojourn_equiv (r t y : ℝ) (J : Finset I) (arrival req : I→ℝ) :
    served r t y J arrival req < y ↔ defects r t J arrival req < y := by
  rw [←defect_suffix_equiv]
  unfold served
  constructor <;> intro h <;> linarith

theorem tagged_wait_equiv (r t w b : ℝ) (J : Finset I) (arrival req : I→ℝ) :
    served r t (w+b) J arrival req < w ↔
      (Real.exp (r*t)-1)*b + defects r t J arrival req < w := by
  have hpos := Real.exp_pos (r*t)
  have he := scaled_shotWork r t (w+b) J arrival req
  have hd := scaled_defects r t J arrival req
  have haux : served r t (w+b) J arrival req < w ↔
      b+(∑ i∈J,req i)<shotWork r t (w+b) J arrival req := by
    unfold served
    constructor <;> intro h <;> linarith
  rw [haux,←mul_lt_mul_iff_of_pos_left hpos,he,hd]
  constructor <;> intro h <;> linarith [show Real.exp (r*t)*(b+∑ i∈J,req i)=
      Real.exp (r*t)*b+Real.exp (r*t)*(∑ i∈J,req i) by ring,
    show (Real.exp (r*t)-1)*b=Real.exp (r*t)*b-b by ring]

theorem workload_no_arrival (r t dt y : ℝ) (J : Finset I) (arrival req : I→ℝ) :
    shotWork r (t+dt) y J arrival req =
      Real.exp (-r*dt)*shotWork r t y J arrival req := by
  unfold shotWork
  rw [mul_add (Real.exp (-r*dt)) _ _,Finset.mul_sum]
  have h1 : y * Real.exp (-r*(t+dt)) = Real.exp (-r*dt)*(y*Real.exp (-r*t)) := by
    rw [show -r*(t+dt) = -r*dt + -r*t by ring,Real.exp_add]
    ring
  rw [h1]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  rw [show -r*(t+dt-arrival i) = -r*dt + -r*(t-arrival i) by ring,Real.exp_add]
  ring

theorem workload_arrival (r t y : ℝ) (J : Finset I) (arrival req : I→ℝ) (j : I)
    (hj : j∉J) (ht : arrival j=t) :
    shotWork r t y (insert j J) arrival req =
      shotWork r t y J arrival req+req j := by
  simp [shotWork,Finset.sum_insert hj,ht]
  ring

theorem workload_bounds (r t y : ℝ) (hr : 0≤r) (ht : 0≤t) (hy : 0≤y)
    (J : Finset I) (arrival req : I→ℝ)
    (ha : ∀ i∈J,arrival i≤t) (hb : ∀ i∈J,0≤req i) :
    0≤shotWork r t y J arrival req ∧
      shotWork r t y J arrival req≤y+(∑ i∈J,req i) := by
  constructor
  · exact add_nonneg (mul_nonneg hy (Real.exp_pos _).le)
      (Finset.sum_nonneg (fun i hi=>mul_nonneg (hb i hi) (Real.exp_pos _).le))
  · apply add_le_add
    · exact mul_le_of_le_one_right hy (Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hr) ht))
    · apply Finset.sum_le_sum
      intro i hi
      exact mul_le_of_le_one_right (hb i hi) (Real.exp_le_one_iff.mpr
        (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hr) (sub_nonneg.mpr (ha i hi))))

theorem served_nonnegative (r t y : ℝ) (hr : 0≤r) (ht : 0≤t) (hy : 0≤y)
    (J : Finset I) (arrival req : I→ℝ)
    (ha : ∀ i∈J,arrival i≤t) (hb : ∀ i∈J,0≤req i) :
    0≤served r t y J arrival req :=
  sub_nonneg.mpr (workload_bounds r t y hr ht hy J arrival req ha hb).2

theorem served_no_arrival_mono (r t dt y : ℝ) (hr : 0≤r) (hdt : 0≤dt)
    (J : Finset I) (arrival req : I→ℝ) (hw : 0≤shotWork r t y J arrival req) :
    served r t y J arrival req ≤ served r (t+dt) y J arrival req := by
  unfold served
  rw [workload_no_arrival]
  have he : Real.exp (-r*dt)≤1 := Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hr) hdt)
  have hh := mul_le_of_le_one_left hw he
  linarith

theorem served_at_arrival (r t y : ℝ) (J : Finset I) (arrival req : I→ℝ) (j : I)
    (hj : j∉J) (ht : arrival j=t) :
    served r t y (insert j J) arrival req = served r t y J arrival req := by
  unfold served
  rw [workload_arrival r t y J arrival req j hj ht,Finset.sum_insert hj]
  ring

-- Actual finite list of younger marked arrivals, and older requirements.
-- y is the postarrival backlog at the chosen older arrival.
theorem finite_queue_defect_event (r t y : ℝ) (m : ℕ)
    (arrival req : Fin m→ℝ) (older : List ℝ)
    (hr : 0≤r) (ht : 0≤t) (hy : 0≤y) (hycap : y≤older.sum)
    (ha : ∀ i,arrival i≤t) (hb : ∀ i,0≤req i)
    (hadm : admitted (List.ofFn req++older)) :
    m+1≤count (shotWork r t y Finset.univ arrival req) (List.ofFn req++older) ↔
      defects r t (Finset.univ : Finset (Fin m)) arrival req<y := by
  obtain ⟨hw,hcap⟩ := workload_bounds r t y hr ht hy Finset.univ arrival req
    (fun i _=>ha i) (fun i _=>hb i)
  have hc : shotWork r t y Finset.univ arrival req≤(List.ofFn req++older).sum := by
    rw [List.sum_append,List.sum_ofFn]
    linarith
  rw [count_pos_iff _ _ hw hadm hc]
  have he : (List.ofFn req++older).take m=List.ofFn req := by
    simpa only [List.length_ofFn] using (List.take_left (l₁:=List.ofFn req) (l₂:=older))
  rw [mass_eq_take,he,List.sum_ofFn]
  exact defect_suffix_equiv r t y Finset.univ arrival req

-- The tag is in position m (zero-based). Positive residual in the tag or
-- older jobs is equivalent to count ≥ m+1; older jobs remain iff count ≥ m+2.
theorem finite_tagged_events (r t w b : ℝ) (m : ℕ)
    (arrival req : Fin m→ℝ) (older : List ℝ)
    (hr : 0≤r) (ht : 0≤t) (hw : 0≤w) (hb : 0<b) (hwcap : w≤older.sum)
    (ha : ∀ i,arrival i≤t) (hreq : ∀ i,0≤req i)
    (hadm : admitted (List.ofFn req++b::older)) :
    (m+1≤count (shotWork r t (w+b) Finset.univ arrival req) (List.ofFn req++b::older) ↔
      defects r t (Finset.univ : Finset (Fin m)) arrival req<w+b) ∧
    (m+2≤count (shotWork r t (w+b) Finset.univ arrival req) (List.ofFn req++b::older) ↔
      (Real.exp (r*t)-1)*b+defects r t Finset.univ arrival req<w) := by
  have hy : 0≤w+b := add_nonneg hw hb.le
  have hycap : w+b≤(b::older).sum := by simp; linarith
  refine ⟨finite_queue_defect_event r t (w+b) m arrival req (b::older)
    hr ht hy hycap ha hreq hadm,?_⟩
  obtain ⟨hwo,hc0⟩ := workload_bounds r t (w+b) hr ht hy Finset.univ arrival req
    (fun i _=>ha i) (fun i _=>hreq i)
  have hc : shotWork r t (w+b) Finset.univ arrival req≤(List.ofFn req++b::older).sum := by
    rw [List.sum_append,List.sum_ofFn,List.sum_cons]
    linarith
  rw [count_pos_iff _ _ hwo hadm hc (m+1),mass_eq_take]
  have he : (List.ofFn req++b::older).take (m+1)=List.ofFn req++[b] := by
    have hh := List.take_left (l₁:=List.ofFn req++[b]) (l₂:=older)
    simpa only [List.length_append,List.length_ofFn,List.length_cons,List.length_nil,zero_add,
      List.append_assoc,List.singleton_append] using hh
  rw [he,List.sum_append,List.sum_ofFn,List.sum_cons,List.sum_nil,add_zero,←tagged_wait_equiv]
  unfold served
  constructor <;> intro h <;> linarith

end FiniteWork
end
end ShotFIFO



#print axioms ShotFIFO.residual
#print axioms ShotFIFO.admitted
#print axioms ShotFIFO.mass
#print axioms ShotFIFO.count
#print axioms ShotFIFO.admitted_cons
#print axioms ShotFIFO.mass_eq_take
#print axioms ShotFIFO.mass_nonneg
#print axioms ShotFIFO.sum_nonneg
#print axioms ShotFIFO.residual_length
#print axioms ShotFIFO.residual_zero
#print axioms ShotFIFO.count_zero
#print axioms ShotFIFO.residual_sum
#print axioms ShotFIFO.count_pos_iff
#print axioms ShotFIFO.count_suffix_identity
#print axioms ShotFIFO.arrival_residual
#print axioms ShotFIFO.Valid
#print axioms ShotFIFO.Valid.sum_bounds
#print axioms ShotFIFO.valid_residual
#print axioms ShotFIFO.valid_unique
#print axioms ShotFIFO.valid_state_iff
#print axioms ShotFIFO.residual_mono
#print axioms ShotFIFO.residual_append
#print axioms ShotFIFO.older_residual
#print axioms ShotFIFO.shotWork
#print axioms ShotFIFO.defects
#print axioms ShotFIFO.served
#print axioms ShotFIFO.exp_decay_cancel
#print axioms ShotFIFO.scaled_shotWork
#print axioms ShotFIFO.scaled_defects
#print axioms ShotFIFO.defects_nonneg
#print axioms ShotFIFO.defect_suffix_equiv
#print axioms ShotFIFO.tagged_sojourn_equiv
#print axioms ShotFIFO.tagged_wait_equiv
#print axioms ShotFIFO.workload_no_arrival
#print axioms ShotFIFO.workload_arrival
#print axioms ShotFIFO.workload_bounds
#print axioms ShotFIFO.served_nonnegative
#print axioms ShotFIFO.served_no_arrival_mono
#print axioms ShotFIFO.served_at_arrival
#print axioms ShotFIFO.finite_queue_defect_event
#print axioms ShotFIFO.finite_tagged_events
