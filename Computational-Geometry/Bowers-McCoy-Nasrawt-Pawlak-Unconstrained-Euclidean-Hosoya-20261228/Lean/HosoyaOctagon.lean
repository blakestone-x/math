import Mathlib.Data.Real.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
open Finset
open Classical
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096
namespace HosoyaOctagon
noncomputable section

def a : ℝ := 9/10
def pt (α : ℝ) (i : Fin 8) : ℝ × ℝ :=
  ![(0,1),(a,a),(1,0),(α,-α),(0,-1),(-α,-α),(-1,0),(-a,a)] i

def sqdist (x y : ℝ × ℝ) : ℝ := (x.1-y.1)^2+(x.2-y.2)^2

def next (i : Fin 8) : Fin 8 := i+1

def cyc (i j : Fin 8) : Prop := j = next i ∨ i = next j

def top (i : Fin 8) : Prop := i.val < 2 ∨ 6 ≤ i.val

def ss : ℝ := a^2+(1-a)^2
def bb (α : ℝ) : ℝ := α^2+(1-α)^2

theorem edge_sq (α : ℝ) (i : Fin 8) :
    sqdist (pt α i) (pt α (next i)) = if top i then ss else bb α := by
  fin_cases i <;> norm_num [pt,next,top,sqdist,ss,bb,a,Fin.add_def,Fin.ext_iff] <;> ring

theorem other_sq (α : ℝ) (hα : 89/100 ≤ α) (_hα' : α ≤ a) (i j : Fin 8)
    (hne : i ≠ j) (hc : ¬ cyc i j) : ss < sqdist (pt α i) (pt α j) := by
  fin_cases i <;> fin_cases j <;> norm_num [cyc,next,pt,sqdist,ss,a,Fin.add_def,Fin.ext_iff] at * <;> nlinarith [sq_nonneg α, sq_nonneg (α-89/100)]

 
theorem weight_gap (α : ℝ) (hα : 89/100 ≤ α) (hα' : α < a) :
    0 < bb α ∧ bb α < ss ∧ ss < 1 := by
  have h : 0 < (a-α)*(a+α-1) := mul_pos (sub_pos.mpr hα') (by unfold a; linarith)
  unfold bb ss a at *
  constructor
  · nlinarith [sq_nonneg (1-α)]
  constructor <;> nlinarith

def port : Fin 3 → Fin 8 := ![0,2,6]

def ew (s b : ℝ) (i : Fin 8) : ℝ := if top i then s else b

def degreePort (s b : ℝ) (d : Fin 8) (p : Fin 3) : ℝ :=
  ∑ i : Fin 8, if i ≠ d ∧ (i = port p ∨ next i = port p) then ew s b i else 0

def sacrifice : Fin 8 → Fin 3 := ![0,1,1,1,2,2,2,0]

theorem sum8 (f : Fin 8 → ℝ) :
    (∑ i, f i) = f 0+f 1+f 2+f 3+f 4+f 5+f 6+f 7 := by
  rw [show (univ : Finset (Fin 8)) = {0,1,2,3,4,5,6,7} by decide]
  simp only [sum_insert (by decide : (0 : Fin 8) ∉ ({1,2,3,4,5,6,7} : Finset (Fin 8))),
    sum_insert (by decide : (1 : Fin 8) ∉ ({2,3,4,5,6,7} : Finset (Fin 8))),
    sum_insert (by decide : (2 : Fin 8) ∉ ({3,4,5,6,7} : Finset (Fin 8))),
    sum_insert (by decide : (3 : Fin 8) ∉ ({4,5,6,7} : Finset (Fin 8))),
    sum_insert (by decide : (4 : Fin 8) ∉ ({5,6,7} : Finset (Fin 8))),
    sum_insert (by decide : (5 : Fin 8) ∉ ({6,7} : Finset (Fin 8))),
    sum_insert (by decide : (6 : Fin 8) ∉ ({7} : Finset (Fin 8))), sum_singleton]
  ring

theorem port_degree (s b : ℝ) (d : Fin 8) (hd : top d) (p : Fin 3) :
    degreePort s b d p = 2*s - (if p=0 then 0 else s-b) -
      (if p=sacrifice d then s else 0) := by
  fin_cases d <;> fin_cases p <;>
    simp only [degreePort,sum8] <;>
    norm_num [port,ew,top,sacrifice,next,Fin.add_def,Fin.ext_iff] at * <;> ring

theorem all_sacrifices (p : Fin 3) : ∃ d : Fin 8, top d ∧ sacrifice d=p := by
  fin_cases p
  · exact ⟨0,by norm_num [top],by decide⟩
  · exact ⟨1,by norm_num [top],by decide⟩
  · exact ⟨6,by norm_num [top],by decide⟩


def internal (s b : ℝ) (d : Fin 8) : ℝ :=
  ∑ i : Fin 8, if i ≠ d ∧ next i ≠ d then ew s b i * ew s b (next i) else 0

theorem internal_bound (s b : ℝ) (hs : 0 ≤ s) (hb : 0 ≤ b)
    (hs' : s ≤ 1) (hb' : b ≤ 1) (d : Fin 8) (hd : top d) :
    0 ≤ internal s b d ∧ internal s b d ≤ 6 := by
  have hss : s*s ≤ 1 := by nlinarith [mul_nonneg hs (sub_nonneg.mpr hs')]
  have hbb : b*b ≤ 1 := by nlinarith [mul_nonneg hb (sub_nonneg.mpr hb')]
  have hsb : s*b ≤ 1 := by nlinarith [mul_nonneg hs (sub_nonneg.mpr hb')]
  have hsbn : 0 ≤ s*b := mul_nonneg hs hb
  fin_cases d <;> simp only [internal,sum8] <;>
    norm_num [ew,top,next,Fin.add_def,Fin.ext_iff] at * <;>
    constructor <;> nlinarith [sq_nonneg s,sq_nonneg b]

variable {V : Type*} [Fintype V] [DecidableEq V]

def adjSum (s b L : ℝ) (occ : Finset (V × Fin 3)) (d : V → Fin 8) : ℝ :=
  (∑ v, internal s b (d v)) + L * ∑ e ∈ occ, degreePort s b (d e.1) e.2

def sacrifices (occ : Finset (V × Fin 3)) (d : V → Fin 8) : ℕ :=
  (occ.filter fun e => e.2 = sacrifice (d e.1)).card

def sideCount (occ : Finset (V × Fin 3)) : ℕ :=
  (occ.filter fun e => e.2 ≠ 0).card

omit [DecidableEq V] in
theorem adjSum_formula (s b L : ℝ) (occ : Finset (V × Fin 3))
    (d : V → Fin 8) (hd : ∀ v, top (d v)) :
    adjSum s b L occ d = (∑ v, internal s b (d v)) +
      L*(2*s*occ.card-(s-b)*sideCount occ-s*sacrifices occ d) := by
  unfold adjSum sideCount sacrifices
  congr 1
  congr 1
  simp_rw [port_degree s b _ (hd _) ]
  rw [sum_sub_distrib,sum_sub_distrib]
  simp only [sum_const, nsmul_eq_mul]
  have h1 : (∑ x ∈ occ, if x.2 = 0 then 0 else s-b) =
      (s-b)*((occ.filter fun x => x.2 ≠ 0).card : ℝ) := by
    calc
      _ = ∑ x ∈ occ, if x.2 ≠ 0 then s-b else 0 := by
        apply sum_congr rfl
        intro x hx
        by_cases h : x.2=0 <;> simp [h]
      _ = _ := by rw [← sum_filter]; simp [mul_comm]; ring
  have h2 : (∑ x ∈ occ, if x.2 = sacrifice (d x.1) then s else 0) =
      s*((occ.filter fun x => x.2 = sacrifice (d x.1)).card : ℝ) := by
    rw [← sum_filter]
    simp [mul_comm]
  rw [h1,h2]
  ring

omit [Fintype V] [DecidableEq V] in
theorem choose_no_sacrifice (occ : Finset (V × Fin 3))
    (hfree : ∀ v, ∃ p : Fin 3, (v,p) ∉ occ) :
    ∃ d : V → Fin 8, (∀ v, top (d v)) ∧ sacrifices occ d = 0 := by
  choose p hp using hfree
  choose d hd hdp using fun v => all_sacrifices (p v)
  refine ⟨d,hd,?_⟩
  unfold sacrifices
  apply card_eq_zero.mpr
  apply eq_empty_iff_forall_notMem.mpr
  intro e he
  have he' := mem_filter.mp he
  have hh := hp e.1
  rw [← hdp e.1, ← he'.2] at hh
  exact hh he'.1

omit [Fintype V] [DecidableEq V] in
theorem forced_sacrifice (occ : Finset (V × Fin 3))
    (d : V → Fin 8) (hfull : ∃ v, ∀ p : Fin 3, (v,p) ∈ occ) :
    1 ≤ sacrifices occ d := by
  obtain ⟨v,hv⟩ := hfull
  unfold sacrifices
  exact card_pos.mpr ⟨(v,sacrifice (d v)),mem_filter.mpr ⟨hv _,rfl⟩⟩

omit [DecidableEq V] in
theorem gap_yes (s b L : ℝ) (occ : Finset (V × Fin 3))
    (hs : 9/10 ≤ s) (hs' : s ≤ 1) (hb : 0 ≤ b) (hb' : b ≤ s)
    (hL : 0 ≤ L) (hsmall : (s-b)*(occ.card : ℝ) ≤ 1/50)
    (hfree : ∀ v, ∃ p : Fin 3, (v,p) ∉ occ) :
    ∃ d : V → Fin 8, (∀ v, top (d v)) ∧
      2*s*(occ.card : ℝ)*L-s*L/2+L/3 ≤ adjSum s b L occ d := by
  obtain ⟨d,hd,hsac⟩ := choose_no_sacrifice occ hfree
  refine ⟨d,hd,?_⟩
  rw [adjSum_formula s b L occ d hd,hsac]
  have hint : 0 ≤ ∑ v, internal s b (d v) :=
    sum_nonneg (fun v _ => (internal_bound s b (by linarith) hb hs' (hb'.trans hs') _ (hd v)).1)
  have hcard : (sideCount occ : ℝ) ≤ occ.card := by
    unfold sideCount
    exact_mod_cast card_filter_le occ (fun e => e.2 ≠ 0)
  have hpen : (s-b)*(sideCount occ : ℝ) ≤ 1/50 :=
    (mul_le_mul_of_nonneg_left hcard (sub_nonneg.mpr hb')).trans hsmall
  have h := mul_nonneg hL (sub_nonneg.mpr hpen)
  have h' := mul_nonneg hL (show 0 ≤ s-9/10 by linarith)
  push_cast
  nlinarith

omit [DecidableEq V] in
theorem gap_no (s b L : ℝ) (occ : Finset (V × Fin 3)) (d : V → Fin 8)
    (hs : 9/10 ≤ s) (hs' : s ≤ 1) (hb : 0 ≤ b) (hb' : b ≤ s)
    (hL : 0 ≤ L) (hsize : 6*(Fintype.card V : ℝ) ≤ 3*L/50)
    (hd : ∀ v, top (d v)) (hfull : ∃ v, ∀ p : Fin 3, (v,p) ∈ occ) :
    adjSum s b L occ d ≤ 2*s*(occ.card : ℝ)*L-s*L/2-L/3 := by
  rw [adjSum_formula s b L occ d hd]
  have hint : (∑ v, internal s b (d v)) ≤ 6*(Fintype.card V : ℝ) := by
    calc
      _ ≤ ∑ _v : V, (6 : ℝ) := sum_le_sum fun v _ =>
         (internal_bound s b (by linarith) hb hs' (hb'.trans hs') _ (hd v)).2
      _ = _ := by simp [mul_comm]
  have hsc : (1 : ℝ) ≤ sacrifices occ d := by exact_mod_cast forced_sacrifice occ d hfull
  have hpen : 0 ≤ (s-b)*(sideCount occ : ℝ) := mul_nonneg (sub_nonneg.mpr hb') (by positivity)
  have hsc' : s ≤ s*(sacrifices occ d : ℝ) := by
    simpa using mul_le_mul_of_nonneg_left hsc (show 0 ≤ s by linarith)
  have h := mul_nonneg hL hpen
  have h' := mul_nonneg hL (sub_nonneg.mpr hsc')
  have h'' := mul_nonneg hL (show 0 ≤ s-9/10 by linarith)
  nlinarith


def alpha (n : ℕ) : ℝ := a-1/(100*(n:ℝ)^2)
def bigL (n : ℕ) : ℝ := 100*n

theorem concrete_parameters (n : ℕ) (hn : 2 ≤ n) (s b : ℝ)
    (hs : 0 ≤ s) (hb : 0 ≤ b) (hss : s^2 = ss) (hbb : b^2 = bb (alpha n)) :
    9/10 ≤ s ∧ s ≤ 1 ∧ b ≤ s ∧ (s-b)*(2*((n:ℝ)-1)) ≤ 1/50 := by
  have hn' : (2:ℝ) ≤ n := by exact_mod_cast hn
  have hnpos : 0 < (100:ℝ)*(n:ℝ)^2 := by positivity
  have hd : 0 < 1/(100*(n:ℝ)^2) := by positivity
  have hdu : 1/(100*(n:ℝ)^2) ≤ 1/100 := by
    apply (div_le_iff₀ hnpos).2
    nlinarith
  have ha : 89/100 ≤ alpha n := by unfold alpha a; linarith
  have ha' : alpha n < a := by unfold alpha; linarith
  obtain ⟨_,hbss,hss1⟩ := weight_gap _ ha ha'
  have hsmin : 9/10 ≤ s := by
    unfold ss a at hss
    by_contra h
    have h' : s < 9/10 := lt_of_not_ge h
    nlinarith [mul_nonneg hs (sub_nonneg.mpr h'.le)]
  have hsmax : s ≤ 1 := by
    by_contra h
    have h' : 1 < s := lt_of_not_ge h
    nlinarith [mul_nonneg hs (sub_nonneg.mpr h'.le)]
  have hbs : b ≤ s := by
    by_contra h
    have h' : s < b := lt_of_not_ge h
    have hprod := mul_nonneg (add_nonneg hs hb) (sub_nonneg.mpr h'.le)
    nlinarith
  have hbmin : alpha n ≤ b := by
    unfold bb at hbb
    by_contra h
    have h' : b < alpha n := lt_of_not_ge h
    nlinarith [mul_nonneg (add_nonneg hb (show 0 ≤ alpha n by linarith))
      (sub_nonneg.mpr h'.le),sq_nonneg (1-alpha n)]
  have hdiff : s-b ≤ 2/(100*(n:ℝ)^2) := by
    have heq : (s-b)*(s+b) = 2*(a-alpha n)*(a+alpha n-1) := by
      unfold ss at hss
      unfold bb at hbb
      nlinarith
    have hsum : 1 ≤ s+b := by linarith
    have hprod := mul_nonneg (sub_nonneg.mpr hbs) (sub_nonneg.mpr hsum)
    have ht : a-alpha n = 1/(100*(n:ℝ)^2) := by unfold alpha; ring
    have hbound := mul_nonneg hd.le (show 0 ≤ 2-2*(a+alpha n-1) by unfold a at *; linarith)
    rw [ht] at heq
    rw [show 2/(100*(n:ℝ)^2) = 2*(1/(100*(n:ℝ)^2)) by ring]
    nlinarith
  refine ⟨hsmin,hsmax,hbs,?_⟩
  have hh := mul_le_mul_of_nonneg_right hdiff (show 0 ≤ 2*((n:ℝ)-1) by linarith)
  apply hh.trans
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ hnpos).2
  nlinarith [sq_nonneg ((n:ℝ)-1)]


def rot (k : Fin 4) (p : ℝ × ℝ) : ℝ × ℝ :=
  ![p,(-p.2,p.1),(-p.1,-p.2),(p.2,-p.1)] k

theorem rotation_sq (k : Fin 4) (p q : ℝ × ℝ) :
    sqdist (rot k p) (rot k q) = sqdist p q := by
  fin_cases k <;> simp [rot,sqdist] <;> ring

theorem port_extremes (α : ℝ) (hα : 89/100 ≤ α) (hα' : α ≤ a)
    (k : Fin 4) (i : Fin 8) :
    let p := rot k (pt α i);
    -1 ≤ p.1 ∧ p.1 ≤ 1 ∧
    (p.1 = 1 ∧ p.2 = 0 ∨ p.1 ≤ a) ∧
    (p.1 = -1 ∧ p.2 = 0 ∨ -a ≤ p.1) := by
  fin_cases k <;> fin_cases i <;> norm_num [rot,pt,a] at * <;>
    exact ⟨by linarith,by linarith,Or.inr (by linarith),Or.inr (by linarith)⟩

theorem cross_edge_sq (D : ℝ) (hD : 2 < D) (α β : ℝ)
    (ha : 89/100 ≤ α) (ha' : α ≤ a) (hb : 89/100 ≤ β) (hb' : β ≤ a)
    (k l : Fin 4) (i j : Fin 8) :
    let p := rot k (pt α i);
    let q := rot l (pt β j);
    (D-2)^2 ≤ sqdist p (D+q.1,q.2) ∧
       (sqdist p (D+q.1,q.2) = (D-2)^2 ↔ p=(1,0) ∧ q=(-1,0)) := by
  dsimp
  obtain ⟨hpmin,hpmax,hp,hpn⟩ := port_extremes α ha ha' k i
  obtain ⟨hqmin,hqmax,hq,hqn⟩ := port_extremes β hb hb' l j
  let p := rot k (pt α i)
  let q := rot l (pt β j)
  change (D-2)^2 ≤ sqdist p (D+q.1,q.2) ∧
       (sqdist p (D+q.1,q.2) = (D-2)^2 ↔ p=(1,0) ∧ q=(-1,0))
  change p.1 ≤ 1 at hpmax
  change -1 ≤ q.1 at hqmin
  change (p.1 = 1 ∧ p.2 = 0 ∨ p.1 ≤ a) at hp
  change (q.1 = -1 ∧ q.2 = 0 ∨ -a ≤ q.1) at hqn
  have hgap : 0 ≤ D+q.1-p.1-(D-2) := by linarith
  have hsum : 0 < D+q.1-p.1+(D-2) := by linarith
  have hprod := mul_nonneg hgap hsum.le
  constructor
  · unfold sqdist; dsimp; nlinarith [sq_nonneg (p.2-q.2)]
  constructor
  · intro he
    have hh : D+q.1-p.1 = D-2 := by
      by_contra h
      have hg : 0 < D+q.1-p.1-(D-2) := lt_of_le_of_ne hgap (Ne.symm (sub_ne_zero.mpr h))
      have hpr := mul_pos hg hsum
      unfold sqdist at he
      dsimp at he
      nlinarith [sq_nonneg (p.2-q.2)]
    have hp1 : p.1=1 := by linarith
    have hq1 : q.1= -1 := by linarith
    have hp2 : p.2=0 := by rcases hp with h|h; exact h.2; unfold a at h; linarith
    have hq2 : q.2=0 := by rcases hqn with h|h; exact h.2; unfold a at h; linarith
    exact ⟨Prod.ext hp1 hp2, Prod.ext hq1 hq2⟩
  · rintro ⟨hp,hq⟩
    rw [hp,hq]
    simp [sqdist]
    ring


theorem lattice_length_gap (Q W : ℝ) (hQ : 0 < Q) (hW : 0 < W)
    (x y : ℝ) (_hx : 0 ≤ x) (_hy : y ≤ W) (hxy : x < y)
    (hgrid : 1 ≤ Q^2*(y^2-x^2)) :
    1/(2*Q^2*W) ≤ y-x := by
  have hpos : 0 < 2*Q^2*W := by positivity
  apply (div_le_iff₀ hpos).2
  have h := mul_nonneg (sub_nonneg.mpr hxy.le) (show 0 ≤ 2*W-(y+x) by linarith)
  have h' := mul_nonneg (sq_nonneg Q) h
  nlinarith

theorem threshold_yes (t L C1 C2 r z0 : ℝ) (ht : 0 < t) (hL : 200 ≤ L)
    (hr : r ≤ t^2/50) (hz : 1+t*C1+t^2*C2-t^2/100 ≤ z0) :
    1+t*C1+t^2*(C2-L/3)+r < z0 := by
  have h := mul_nonneg (sq_nonneg t) (show 0 ≤ L-200 by linarith)
  nlinarith [sq_pos_of_pos ht]

theorem threshold_no_mst (t L C1 C2 r z0 : ℝ) (ht : 0 < t) (hL : 200 ≤ L)
    (hr : 0 ≤ r) (hz : z0 ≤ 1+t*C1+t^2*C2+t^2/100) :
    z0 < 1+t*C1+t^2*(C2+L/3)+r := by
  have h := mul_nonneg (sq_nonneg t) (show 0 ≤ L-200 by linarith)
  nlinarith [sq_pos_of_pos ht]

theorem threshold_not_mst (t g K C1 C2 z0 : ℝ) (ht : 0 < t) (_hg : 0 < g)
    (hK : 1 ≤ K) (hscale : t*(1000*K^3) = g) (hC2 : C2 ≤ K^2)
    (hz : z0 ≤ 1+t*C1+t^2*C2+t^2/100) :
    z0 < 1+t*(C1+g) := by
  have hk2 : 1 ≤ K^2 := by nlinarith
  have hk3 : K^2 ≤ K^3 := by nlinarith [mul_nonneg (sq_nonneg K) (show 0 ≤ K-1 by linarith)]
  have hcost : C2+1/100 < 1000*K^3 := by linarith
  have hmul := mul_pos ht (sub_pos.mpr hcost)
  have hmul2 := mul_pos ht hmul
  have htg := congrArg (fun z : ℝ => t*z) hscale
  dsimp at htg
  nlinarith


omit [DecidableEq V] in
theorem actual_gap (occ : Finset (V × Fin 3))
    (hn : 2 ≤ Fintype.card V) (hc : (occ.card : ℝ) = 2*((Fintype.card V : ℝ)-1))
    (s b : ℝ) (hs : 0 ≤ s) (hb : 0 ≤ b)
    (hss : s^2=ss) (hbb : b^2=bb (alpha (Fintype.card V))) :
    let L := bigL (Fintype.card V)
    let target := 2*s*(occ.card : ℝ)*L-s*L/2
    ((∀ v, ∃ p : Fin 3, (v,p) ∉ occ) →
      ∃ d : V → Fin 8, (∀ v, top (d v)) ∧ target+L/3 ≤ adjSum s b L occ d) ∧
    ((∃ v, ∀ p : Fin 3, (v,p) ∈ occ) →
      ∀ d : V → Fin 8, (∀ v, top (d v)) → adjSum s b L occ d ≤ target-L/3) := by
  dsimp
  obtain ⟨hsmin,hsmax,hbs,hsmall⟩ := concrete_parameters _ hn s b hs hb hss hbb
  have hL : 0 ≤ bigL (Fintype.card V) := by unfold bigL; positivity
  have hsize : 6*(Fintype.card V : ℝ) ≤ 3*bigL (Fintype.card V)/50 := by unfold bigL; ring_nf; exact le_rfl
  constructor
  · intro h
    apply gap_yes s b _ occ hsmin hsmax hb hbs hL _ h
    rwa [hc]
  · intro h d hd
    exact gap_no s b _ occ d hsmin hsmax hb hbs hL hsize hd h

end
end HosoyaOctagon

#print axioms HosoyaOctagon.edge_sq
#print axioms HosoyaOctagon.other_sq
#print axioms HosoyaOctagon.weight_gap
#print axioms HosoyaOctagon.sum8
#print axioms HosoyaOctagon.port_degree
#print axioms HosoyaOctagon.all_sacrifices
#print axioms HosoyaOctagon.internal_bound
#print axioms HosoyaOctagon.adjSum_formula
#print axioms HosoyaOctagon.choose_no_sacrifice
#print axioms HosoyaOctagon.forced_sacrifice
#print axioms HosoyaOctagon.gap_yes
#print axioms HosoyaOctagon.gap_no
#print axioms HosoyaOctagon.concrete_parameters
#print axioms HosoyaOctagon.rotation_sq
#print axioms HosoyaOctagon.port_extremes
#print axioms HosoyaOctagon.cross_edge_sq
#print axioms HosoyaOctagon.lattice_length_gap
#print axioms HosoyaOctagon.threshold_yes
#print axioms HosoyaOctagon.threshold_no_mst
#print axioms HosoyaOctagon.threshold_not_mst
#print axioms HosoyaOctagon.actual_gap
