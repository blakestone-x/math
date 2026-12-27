import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic
noncomputable section
set_option maxHeartbeats 2000000
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
open scoped BigOperators
namespace ParabolicSubdivision
def M (n : ℕ) : ℕ := 100*n^3
def A (n : ℕ) : ℕ := 1024*(M n)^2
def num (n i : ℕ) : ℕ := 2*n^2*i+i^2
def t (n i : ℕ) : ℝ := 1+(num n i:ℝ)/(M n:ℝ)

theorem M_positive {n : ℕ} (hn : 2 ≤ n) : 0 < M n := by unfold M; positivity
theorem A_big {n : ℕ} (hn : 2 ≤ n) : (2:ℝ) ≤ A n := by
  have hm : (1:ℝ) ≤ M n := by exact_mod_cast M_positive hn
  unfold A
  push_cast
  nlinarith

theorem num_bounds {n i : ℕ} (hn : 2 ≤ n) (hi : 1 ≤ i) (hin : i ≤ n) :
    0 < num n i ∧ num n i < 10*n^3 := by
  have h1 : i^2 ≤ n^2 := Nat.pow_le_pow_left hin 2
  have h2 : 2*n^2*i ≤ 2*n^2*n := Nat.mul_le_mul_left _ hin
  have h3 : n^2 ≤ n^3 := by
    calc
      n^2 ≤ n^2*n := Nat.le_mul_of_pos_right _ (by omega)
      _=n^3 := by ring
  constructor
  · unfold num; positivity
  · unfold num
    have hp : 0 < n^3 := by positivity
    have he : 2*n^2*n=2*n^3 := by ring
    omega

theorem t_bounds {n i : ℕ} (hn : 2 ≤ n) (hi : 1 ≤ i) (hin : i ≤ n) :
    1 < t n i ∧ t n i < 11/10 := by
  have hm : (0:ℝ) < M n := by exact_mod_cast M_positive hn
  obtain ⟨h0,hb⟩:=num_bounds hn hi hin
  have h0' : (0:ℝ) < num n i := by exact_mod_cast h0
  have hb' : (num n i:ℝ) < 10*(n:ℝ)^3 := by exact_mod_cast hb
  constructor
  · unfold t; have hh := div_pos h0' hm; linarith
  · unfold t
    have h : (num n i:ℝ)/(M n:ℝ) < 1/10 := by
      apply (div_lt_iff₀ hm).2
      unfold M
      push_cast
      linarith
    linarith

theorem t_strictMono {n i j : ℕ} (hn : 2 ≤ n) (hij : i < j) : t n i < t n j := by
  have hm : (0:ℝ) < M n := by exact_mod_cast M_positive hn
  have hh : num n i < num n j := by
    unfold num
    exact Nat.add_lt_add_of_le_of_lt (Nat.mul_le_mul_left _ hij.le) (Nat.pow_lt_pow_left hij (by decide))
  unfold t
  have hh' : (num n i:ℝ)<(num n j:ℝ) := by exact_mod_cast hh
  exact add_lt_add_right (div_lt_div_of_pos_right hh' hm) 1

/-- Distinct ordered endpoint pairs have distinct sums of the integer
Sidon-style labels. The base 2n² exceeds each sum-of-squares remainder. -/
theorem sum_num_injective {n i j k l : ℕ} (hn : 2 ≤ n) (hij : i < j) (hkl : k < l)
    (hj : j ≤ n) (hl : l ≤ n)
    (h : num n i+num n j=num n k+num n l) : i=k ∧ j=l := by
  let b:=2*n^2
  have hb : 0 < b := by dsimp [b]; positivity
  have hrem1 : i^2+j^2 < b := by
    have hi : i < n := hij.trans_le hj
    have h1 := Nat.pow_lt_pow_left hi (by decide : 2≠0)
    have h2 := Nat.pow_le_pow_left hj 2
    dsimp [b]; omega
  have hrem2 : k^2+l^2 < b := by
    have hk : k < n := hkl.trans_le hl
    have h1 := Nat.pow_lt_pow_left hk (by decide : 2≠0)
    have h2 := Nat.pow_le_pow_left hl 2
    dsimp [b]; omega
  have he1 : num n i+num n j=(i^2+j^2)+b*(i+j) := by unfold num b; ring
  have he2 : num n k+num n l=(k^2+l^2)+b*(k+l) := by unfold num b; ring
  rw [he1,he2] at h
  have hdiv := congrArg (·/b) h
  simp only at hdiv
  rw [Nat.add_mul_div_left _ _ hb,Nat.add_mul_div_left _ _ hb,Nat.div_eq_of_lt hrem1,Nat.div_eq_of_lt hrem2,
      zero_add,zero_add] at hdiv
  have hs : i+j=k+l := hdiv
  rw [hs] at h
  have hs2 : i^2+j^2=k^2+l^2 := Nat.add_right_cancel h
  have hsR : (i:ℝ)+j=k+l := by exact_mod_cast hs
  have hs2R : (i:ℝ)^2+(j:ℝ)^2=(k:ℝ)^2+(l:ℝ)^2 := by exact_mod_cast hs2
  have hp : (i:ℝ)*j=(k:ℝ)*l := by nlinarith [congrArg (·^2) hsR]
  have hz : ((i:ℝ)-k)*((i:ℝ)-l)=0 := by nlinarith [congrArg ((i:ℝ)*·) hsR]
  rcases mul_eq_zero.mp hz with h1|h2
  · have hi : i=k := by exact_mod_cast sub_eq_zero.mp h1
    exact ⟨hi,by omega⟩
  · have hi : i=l := by exact_mod_cast sub_eq_zero.mp h2
    omega

theorem pair_sum_separation {n i j k l : ℕ} (hn : 2 ≤ n) (hij : i < j) (hkl : k < l)
    (hj : j ≤ n) (hl : l ≤ n) (hne : i≠k ∨ j≠l) :
    1/(M n:ℝ) ≤ |(t n i+t n j)-(t n k+t n l)| := by
  have hm : (0:ℝ) < M n := by exact_mod_cast M_positive hn
  have hnum : num n i+num n j≠num n k+num n l := by
    intro he
    exact hne.elim (fun hi=>hi (sum_num_injective hn hij hkl hj hl he).1)
      (fun hne' => hne' (sum_num_injective hn hij hkl hj hl he).2)
  have hgap : (1:ℝ) ≤ |((num n i+num n j:ℕ):ℝ)-((num n k+num n l:ℕ):ℝ)| := by
    rcases lt_or_gt_of_ne hnum with hh|hh
    · rw [abs_of_nonpos]
      · have h : (num n i+num n j:ℝ)+1 ≤ num n k+num n l := by exact_mod_cast hh
        push_cast
        linarith
      · exact sub_nonpos.mpr (by exact_mod_cast hh.le)
    · rw [abs_of_nonneg]
      · have h : (num n k+num n l:ℝ)+1 ≤ num n i+num n j := by exact_mod_cast hh
        push_cast
        linarith
      · exact sub_nonneg.mpr (by exact_mod_cast hh.le)
  have he : (t n i+t n j)-(t n k+t n l)=
      (((num n i+num n j:ℕ):ℝ)-((num n k+num n l:ℕ):ℝ))/(M n:ℝ) := by
    unfold t; push_cast; ring
  rw [he,abs_div,abs_of_pos hm]
  exact div_le_div_of_nonneg_right hgap hm.le

abbrev Edge (n : ℕ) := {p : Fin n × Fin n // p.1 < p.2}
abbrev Vertex (n : ℕ) := Fin n ⊕ Edge n
abbrev Point := ℝ×ℝ
def label {n : ℕ} (i : Fin n) : ℕ := i.val+1
def left {n : ℕ} (e : Edge n) : Fin n := e.val.1
def right {n : ℕ} (e : Edge n) : Fin n := e.val.2
def old {n : ℕ} (i : Fin n) : Point := (t n (label i),-(A n:ℝ)*(t n (label i))^2)
def p {n : ℕ} (e : Edge n) : ℝ := t n (label (left e))*t n (label (right e))
def u {n : ℕ} (e : Edge n) : ℝ := -((A n:ℝ)+1)*(t n (label (left e))+t n (label (right e)))/2
def new {n : ℕ} (e : Edge n) : Point := (u e,(u e)^2-((A n:ℝ)+1)*p e)
def draw {n : ℕ} : Vertex n→Point := Sum.elim old new
def endpoint {n : ℕ} (e : Edge n) (b : Bool) : Fin n := if b then right e else left e
def midpoint (a b : Point) : Point := ((a.1+b.1)/2,(a.2+b.2)/2)
def mid {n : ℕ} (e : Edge n) (b : Bool) : Point := midpoint (old (endpoint e b)) (new e)
def line (s : ℝ) (z : Point) : ℝ := z.2-s*z.1

theorem midpoint_parabola {n : ℕ} (e : Edge n) (b : Bool) :
    (mid e b).2=2*(mid e b).1^2 := by
  cases b  <;> simp [mid,midpoint,old,new,endpoint,u,p]  <;> ring

theorem label_bounds {n : ℕ} (i : Fin n) : 1 ≤ label i ∧ label i ≤ n := by unfold label; omega
theorem label_strict {n : ℕ} (e : Edge n) : label (left e) < label (right e) := by
  have h := e.property
  change e.val.1.val < e.val.2.val at h
  unfold label left right
  omega
theorem t_of_vertex_bounds {n : ℕ} (hn : 2 ≤ n) (i : Fin n) :
    1 < t n (label i) ∧ t n (label i) < 11/10 := t_bounds hn (label_bounds i).1 (label_bounds i).2
theorem t_of_vertex_injective {n : ℕ} (hn : 2 ≤ n) :
    Function.Injective (fun i : Fin n=>t n (label i)) := by
  intro i j he
  by_contra hnij
  rcases lt_or_gt_of_ne hnij with h|h
  · exact (t_strictMono hn (show label i < label j by exact Nat.succ_lt_succ h)).ne he
  · exact (t_strictMono hn (show label j < label i by exact Nat.succ_lt_succ h)).ne he.symm
theorem p_bounds {n : ℕ} (hn : 2 ≤ n) (e : Edge n) : 1 < p e ∧ p e < 121/100 := by
  obtain ⟨ha,hb⟩ := t_of_vertex_bounds hn (left e)
  obtain ⟨hc,hd⟩ := t_of_vertex_bounds hn (right e)
  unfold p
  constructor  <;> nlinarith [mul_pos (sub_pos.mpr ha) (sub_pos.mpr hc),mul_pos (sub_pos.mpr hb) (sub_pos.mpr hd)]
theorem u_bounds {n : ℕ} (hn : 2 ≤ n) (e : Edge n) :
    -(11/10)*((A n:ℝ)+1) < u e ∧ u e < -((A n:ℝ)+1) := by
  obtain ⟨ha,hb⟩ := t_of_vertex_bounds hn (left e)
  obtain ⟨hc,hd⟩ := t_of_vertex_bounds hn (right e)
  have hA := A_big hn
  unfold u
  constructor  <;> nlinarith [mul_pos (show (0:ℝ) < A n+1 by linarith) (sub_pos.mpr hb),
    mul_pos (show (0:ℝ) < A n+1 by linarith) (sub_pos.mpr hd),
    mul_pos (show (0:ℝ) < A n+1 by linarith) (sub_pos.mpr ha),
    mul_pos (show (0:ℝ) < A n+1 by linarith) (sub_pos.mpr hc)]
theorem u_separation {n : ℕ} (hn : 2 ≤ n) {e f : Edge n} (hne : e≠f) :
    ((A n:ℝ)+1)/(2*M n) ≤ |u e-u f| := by
  have hn' : label (left e)≠label (left f) ∨ label (right e)≠label (right f) := by
    by_contra! h
    apply hne
    apply Subtype.ext
    exact Prod.ext (Fin.ext (by simpa [label,left] using h.1)) (Fin.ext (by simpa [label,right] using h.2))
  have hh := pair_sum_separation hn (label_strict e) (label_strict f)
      (label_bounds (right e)).2 (label_bounds (right f)).2 hn'
  have hA := A_big hn
  have he : u e-u f=-((A n:ℝ)+1)/2*((t n (label (left e))+t n (label (right e)))-(t n (label (left f))+t n (label (right f)))) := by unfold u; ring
  rw [he,abs_mul,abs_of_nonpos (by linarith)]
  have h := mul_le_mul_of_nonneg_left hh (show 0 ≤ -(-((A n:ℝ)+1)/2) by linarith)
  convert h using 1  <;> ring


theorem gap_square {n : ℕ} (hn : 2 ≤ n) {e f : Edge n} (hne : e≠f) :
    (A n:ℝ)+1 < (u e-u f)^2 := by
  have hm : (0:ℝ)<M n := by exact_mod_cast M_positive hn
  have ha := A_big hn
  have h := u_separation hn hne
  have hd : 0 ≤ ((A n:ℝ)+1)/(2*M n) := by positivity
  have hsq : (((A n:ℝ)+1)/(2*M n))^2 ≤ (u e-u f)^2 := by
    rw [←sq_abs (u e-u f)]
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (add_nonneg hd (abs_nonneg (u e-u f)))]
  have he : (A n:ℝ)=1024*(M n:ℝ)^2 := by unfold A; push_cast; ring
  have hbig : (A n:ℝ)+1 < (((A n:ℝ)+1)/(2*M n))^2 := by
    rw [div_pow]
    apply (lt_div_iff₀ (sq_pos_of_pos (by positivity))).2
    have hh : 0 < (A n:ℝ)+1-(2*M n)^2 := by rw [he]; nlinarith
    nlinarith [mul_pos hh (show 0 < (A n:ℝ)+1 by linarith)]
  exact hbig.trans_le hsq

theorem old_support_old {n : ℕ} (hn : 2 ≤ n) {i j : Fin n} (hne : i≠j) :
    line (-2*(A n:ℝ)*t n (label j)) (old i) <
      line (-2*(A n:ℝ)*t n (label j)) (old j) := by
  have ha := A_big hn
  have hne' : t n (label i)≠t n (label j) := fun h=>hne (t_of_vertex_injective hn h)
  have hh := mul_pos (show 0 < (A n:ℝ) by linarith) (sq_pos_of_ne_zero (sub_ne_zero.mpr hne'))
  unfold line old
  dsimp
  nlinarith

/-- A single exact tangent-like line exposes each new vertex among all
new vertices: the square gap dominates the correction to its ordinate. -/
theorem new_support_new {n : ℕ} (hn : 2 ≤ n) {e f : Edge n} (hne : e≠f) :
    line (2*u e) (new e) < line (2*u e) (new f) := by
  have hgap := gap_square hn hne
  obtain ⟨hp1,hp2⟩ := p_bounds hn e
  obtain ⟨hq1,hq2⟩ := p_bounds hn f
  have ha := A_big hn
  have hh : (A n:ℝ)+1 > ((A n:ℝ)+1)*(p f-p e) := by
    have h := mul_pos (show 0 < (A n:ℝ)+1 by linarith) (show 0 < 1-(p f-p e) by linarith)
    linarith
  unfold line new
  dsimp
  nlinarith

theorem old_support_new {n : ℕ} (hn : 2 ≤ n) (i : Fin n) (e : Edge n) :
    line (-2*(A n:ℝ)*t n (label i)) (new e) <
      line (-2*(A n:ℝ)*t n (label i)) (old i) := by
  obtain ⟨ha,hb⟩ := t_of_vertex_bounds hn i
  obtain ⟨hu1,hu2⟩ := u_bounds hn e
  obtain ⟨hp1,hp2⟩ := p_bounds hn e
  have hA := A_big hn
  have hur : 0 < -u e := by linarith
  have hh : 0 < 2*(A n:ℝ)*t n (label i)+u e := by
    have h := mul_pos (show 0 < 2*(A n:ℝ) by linarith) (sub_pos.mpr ha)
    nlinarith
  have hcross := mul_pos hur hh
  have hother := mul_pos (show 0 < (A n:ℝ)+1 by linarith) (show 0 < p e by linarith)
  have hsq := mul_nonneg (show 0 ≤ (A n:ℝ) by linarith) (sq_nonneg (t n (label i)))
  unfold line new old
  dsimp
  nlinarith

theorem new_support_old {n : ℕ} (hn : 2 ≤ n) (e : Edge n) (i : Fin n) :
    line (2*u e) (new e) < line (2*u e) (old i) := by
  obtain ⟨ha,hb⟩ := t_of_vertex_bounds hn i
  obtain ⟨hu1,hu2⟩ := u_bounds hn e
  obtain ⟨hp1,hp2⟩ := p_bounds hn e
  have hA := A_big hn
  have hsq1 : ((A n:ℝ)+1)^2 < (u e)^2 := by
    nlinarith [mul_pos (show 0 < -u e-((A n:ℝ)+1) by linarith) (show 0 < -u e+((A n:ℝ)+1) by linarith)]
  have hsq2 : t n (label i)^2 < 121/100 := by nlinarith
  have hsq3 := mul_lt_mul_of_pos_left hsq2 (show 0 < (A n:ℝ) by linarith)
  have hsq4 : (A n:ℝ)*121/100 < ((A n:ℝ)+1)^2 := by nlinarith
  have hcross := mul_pos (show 0 < -2*u e by linarith) (show 0 < t n (label i) by linarith)
  have hother := mul_pos (show 0 < (A n:ℝ)+1 by linarith) (show 0 < p e by linarith)
  unfold line new old
  dsimp
  nlinarith

/-- Every actual drawn vertex has a strictly supporting affine line,
simultaneously against both clusters. -/
theorem vertex_exposed {n : ℕ} (hn : 2 ≤ n) (v : Vertex n) :
    (∃ s : ℝ, ∀ w : Vertex n,w≠v → line s (draw v) < line s (draw w)) ∨
    (∃ s : ℝ, ∀ w : Vertex n,w≠v → line s (draw w) < line s (draw v)) := by
  cases v with
  | inl i =>
    right
    refine ⟨-2*(A n:ℝ)*t n (label i),?_⟩
    intro w hw
    cases w with
    | inl j=>exact old_support_old hn (fun he=>hw (congrArg Sum.inl he))
    | inr e=>exact old_support_new hn i e
  | inr e =>
    left
    refine ⟨2*u e,?_⟩
    intro w hw
    cases w with
    | inl i=>exact new_support_old hn e i
    | inr f=>exact new_support_new hn (fun he=>hw (congrArg Sum.inr he.symm))

theorem vertex_injective {n : ℕ} (hn : 2 ≤ n) : Function.Injective (draw (n:=n)) := by
  intro v w he
  by_contra hne
  rcases vertex_exposed hn v with ⟨s,hs⟩|⟨s,hs⟩
  · have h := hs w (fun he=>hne he.symm)
    rw [he] at h
    exact lt_irrefl _ h
  · have h := hs w (fun he=>hne he.symm)
    rw [he] at h
    exact lt_irrefl _ h

theorem endpoint_injective {n : ℕ} (e : Edge n) : Function.Injective (endpoint e) := by
  intro a b h
  have hne : left e≠right e := ne_of_lt e.property
  cases a <;> cases b <;> simp [endpoint] at * <;> tauto

theorem u_gap_gt_one {n : ℕ} (hn : 2 ≤ n) {e f : Edge n} (hne : e≠f) :
    1 < |u e-u f| := by
  have h := u_separation hn hne
  have hm : (1:ℝ) ≤ M n := by exact_mod_cast M_positive hn
  have hbig : 1 < ((A n:ℝ)+1)/(2*M n) := by
    apply (lt_div_iff₀ (by positivity)).2
    unfold A
    push_cast
    nlinarith
  exact hbig.trans_le h

theorem mid_abscissa_injective {n : ℕ} (hn : 2 ≤ n) :
    Function.Injective (fun x : Edge n×Bool=>(mid x.1 x.2).1) := by
  intro ⟨e,a⟩ ⟨f,b⟩ h
  change (t n (label (endpoint e a))+u e)/2=(t n (label (endpoint f b))+u f)/2 at h
  by_cases hef : e=f
  · subst f
    have hab : a=b := by
      apply endpoint_injective e
      apply t_of_vertex_injective hn
      linarith
    exact congrArg (fun b=>(e,b)) hab
  · exfalso
    have hh := u_gap_gt_one hn hef
    obtain ⟨h1,h2⟩ := t_of_vertex_bounds hn (endpoint e a)
    obtain ⟨h3,h4⟩ := t_of_vertex_bounds hn (endpoint f b)
    have he : u e-u f=t n (label (endpoint f b))-t n (label (endpoint e a)) := by linarith
    rw [he] at hh
    have hsmall : |t n (label (endpoint f b))-t n (label (endpoint e a))| < 1 := by
      apply abs_lt.mpr
      constructor <;> linarith
    exact (not_lt_of_ge hh.le) hsmall

theorem midpoint_exposed {n : ℕ} (hn : 2 ≤ n) (x : Edge n×Bool) :
    ∃ s : ℝ,∀ y : Edge n×Bool,y≠x →
      line s (mid x.1 x.2) < line s (mid y.1 y.2) := by
  refine ⟨4*(mid x.1 x.2).1,?_⟩
  intro y hy
  have hne : (mid y.1 y.2).1≠(mid x.1 x.2).1 := fun h=>hy (mid_abscissa_injective hn h)
  have hp := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
  unfold line
  rw [midpoint_parabola,midpoint_parabola]
  nlinarith

theorem midpoint_injective {n : ℕ} (hn : 2 ≤ n) :
    Function.Injective (fun x : Edge n×Bool=>mid x.1 x.2) := by
  intro x y h
  exact mid_abscissa_injective hn (congrArg Prod.fst h)

/-- An actual midpoint of two different drawn vertices cannot be any
drawn vertex, by its strict supporting functional. -/
theorem midpoint_not_vertex {n : ℕ} (hn : 2 ≤ n) (e : Edge n) (b : Bool) (v : Vertex n) :
    mid e b≠draw v := by
  intro he
  let a : Vertex n := Sum.inl (endpoint e b)
  let c : Vertex n := Sum.inr e
  have hne : a≠c := by simp [a,c]
  have hm : midpoint (draw a) (draw c)=draw v := he
  have hlin (s : ℝ) : line s (draw v)=(line s (draw a)+line s (draw c))/2 := by
    rw [←hm]
    unfold line midpoint
    dsimp
    ring
  rcases vertex_exposed hn v with ⟨s,hs⟩|⟨s,hs⟩
  · have ha : line s (draw v) ≤ line s (draw a) := by by_cases h:a=v <;> [simp [h]; exact (hs a h).le]
    have hc : line s (draw v) ≤ line s (draw c) := by by_cases h:c=v <;> [simp [h]; exact (hs c h).le]
    by_cases h:a=v
    · have hc' := hs c (fun h' => hne (h.trans h'.symm))
      linarith [hlin s]
    · linarith [hlin s,hs a h]
  · have ha : line s (draw a) ≤ line s (draw v) := by by_cases h:a=v <;> [simp [h]; exact (hs a h).le]
    have hc : line s (draw c) ≤ line s (draw v) := by by_cases h:c=v <;> [simp [h]; exact (hs c h).le]
    by_cases h:a=v
    · have hc' := hs c (fun h' => hne (h.trans h'.symm))
      linarith [hlin s]
    · linarith [hlin s,hs a h]


abbrev ChosenEdge {n : ℕ} (E : Set (Edge n)) := {e : Edge n // e∈E}
abbrev SubVertex {n : ℕ} (E : Set (Edge n)) := Fin n ⊕ ChosenEdge E
def subAdj {n : ℕ} {E : Set (Edge n)} : SubVertex E → SubVertex E → Prop
  | Sum.inl i,Sum.inr e=> i=left e.val ∨ i=right e.val
  | Sum.inr e,Sum.inl i=> i=left e.val ∨ i=right e.val
  | _,_=>False
def subdivision {n : ℕ} (E : Set (Edge n)) : SimpleGraph (SubVertex E) where
  Adj := subAdj
  symm := by intro u v h; cases u <;> cases v <;> exact h
  loopless := ⟨by intro v h; cases v <;> exact h⟩
def chosenEdges {n : ℕ} (G : SimpleGraph (Fin n)) : Set (Edge n) :=
  {e | G.Adj (left e) (right e)}
def liftVertex {n : ℕ} {E : Set (Edge n)} : SubVertex E → Vertex n
  | Sum.inl i=>Sum.inl i
  | Sum.inr e=>Sum.inr e.val
theorem liftVertex_injective {n : ℕ} (E : Set (Edge n)) :
    Function.Injective (liftVertex (E:=E)) := by
  intro a b h
  cases a <;> cases b <;> simp [liftVertex] at *
  all_goals first | exact h | exact Subtype.ext h
def drawSub {n : ℕ} {E : Set (Edge n)} (v : SubVertex E) : Point := draw (liftVertex v)
def subMid {n : ℕ} {E : Set (Edge n)} (e : ChosenEdge E) (b : Bool) : Point := mid e.val b

/-- Exact graph incidence: every edge of the one-subdivision is obtained
from one of the two original endpoints of a unique new vertex. -/
theorem subdivision_edge_iff {n : ℕ} (E : Set (Edge n)) (v w : SubVertex E) :
    (subdivision E).Adj v w ↔
    ∃ e : ChosenEdge E,∃ b : Bool,
      (v=Sum.inl (endpoint e.val b) ∧ w=Sum.inr e) ∨
      (w=Sum.inl (endpoint e.val b) ∧ v=Sum.inr e) := by
  constructor
  · intro h
    cases v <;> cases w
    · exact False.elim h
    · rename_i i e
      change i=left e.val ∨ i=right e.val at h
      rcases h with h|h
      · exact ⟨e,false,Or.inl ⟨congrArg Sum.inl h,rfl⟩⟩
      · exact ⟨e,true,Or.inl ⟨congrArg Sum.inl h,rfl⟩⟩
    · rename_i e i
      change i=left e.val ∨ i=right e.val at h
      rcases h with h|h
      · exact ⟨e,false,Or.inr ⟨congrArg Sum.inl h,rfl⟩⟩
      · exact ⟨e,true,Or.inr ⟨congrArg Sum.inl h,rfl⟩⟩
    · exact False.elim h
  · rintro ⟨e,b,h|h⟩
    all_goals
      obtain ⟨rfl,rfl⟩ := h
      cases b <;> simp [subdivision,subAdj,endpoint]

theorem subdivision_midpoint_actual {n : ℕ} {E : Set (Edge n)} (e : ChosenEdge E) (b : Bool) :
    subMid e b=midpoint (drawSub (E:=E) (Sum.inl (endpoint e.val b))) (drawSub (Sum.inr e)) := rfl

/-- All strict support and noncoincidence conditions of the source,
on the actual subdivision of every chosen original edge set. -/
theorem actual_subdivision_drawing {n : ℕ} (hn : 2 ≤ n) (E : Set (Edge n)) :
    Function.Injective (drawSub (E:=E)) ∧
    Function.Injective (fun x : ChosenEdge E×Bool=>subMid x.1 x.2) ∧
    (∀ v : SubVertex E,
      (∃ s : ℝ,∀ w : SubVertex E,w≠v → line s (drawSub v) < line s (drawSub w)) ∨
      (∃ s : ℝ,∀ w : SubVertex E,w≠v → line s (drawSub w) < line s (drawSub v))) ∧
    (∀ x : ChosenEdge E×Bool,∃ s : ℝ,∀ y : ChosenEdge E×Bool,y≠x →
      line s (subMid x.1 x.2) < line s (subMid y.1 y.2)) ∧
    (∀ e : ChosenEdge E,∀ b : Bool,∀ v : SubVertex E,subMid e b≠drawSub v) := by
  have hl := liftVertex_injective E
  have hi : Function.Injective (fun x : ChosenEdge E×Bool=>(x.1.val,x.2)) := by
    rintro ⟨a,ab⟩ ⟨b,bb⟩ h
    have h1 : a.val=b.val := congrArg Prod.fst h
    have h2 : ab=bb := congrArg Prod.snd h
    exact Prod.ext (Subtype.ext h1) h2
  have ha : Function.Injective (drawSub (E:=E)) := by
    intro a b h
    exact hl (vertex_injective hn h)
  have hb : Function.Injective (fun x : ChosenEdge E×Bool=>subMid x.1 x.2) := by
    intro a b h
    exact hi (midpoint_injective hn (show mid a.1.val a.2=mid b.1.val b.2 from h))
  refine ⟨ha,hb,?_,?_,?_⟩
  · intro v
    rcases vertex_exposed hn (liftVertex v) with ⟨s,hs⟩|⟨s,hs⟩
    · exact Or.inl ⟨s,fun w hw=>hs (liftVertex w) (fun h=>hw (hl h))⟩
    · exact Or.inr ⟨s,fun w hw=>hs (liftVertex w) (fun h=>hw (hl h))⟩
  · intro x
    obtain ⟨s,hs⟩ := midpoint_exposed hn (x.1.val,x.2)
    exact ⟨s,fun y hy=>hs (y.1.val,y.2) (fun h=>hy (hi h))⟩
  · intro e b v
    exact midpoint_not_vertex hn e.val b (liftVertex v)

theorem for_every_simple_graph {n : ℕ} (hn : 2 ≤ n) (G : SimpleGraph (Fin n)) :
    Function.Injective (drawSub (E:=chosenEdges G)) ∧
    (∀ v : SubVertex (chosenEdges G),
      (∃ s : ℝ,∀ w : SubVertex (chosenEdges G),w≠v → line s (drawSub v) < line s (drawSub w)) ∨
      (∃ s : ℝ,∀ w : SubVertex (chosenEdges G),w≠v → line s (drawSub w) < line s (drawSub v))) ∧
    (∀ e : ChosenEdge (chosenEdges G),∀ b : Bool,∀ v : SubVertex (chosenEdges G),subMid e b≠drawSub v) := by
  obtain ⟨h1,_,h3,_,h5⟩ := actual_subdivision_drawing hn (chosenEdges G)
  exact ⟨h1,h3,h5⟩

def tn (n i : ℕ) : ℤ := (M n:ℤ)+num n i
def gridOld {n : ℕ} (i : Fin n) : ℤ×ℤ :=
  (4*(M n:ℤ)*tn n (label i),-4*(A n:ℤ)*(tn n (label i))^2)
def gridNew {n : ℕ} (e : Edge n) : ℤ×ℤ :=
  let a:=tn n (label (left e))
  let b:=tn n (label (right e))
  (-2*(M n:ℤ)*((A n:ℤ)+1)*(a+b),((A n:ℤ)+1)^2*(a+b)^2-4*((A n:ℤ)+1)*a*b)
def gridDraw {n : ℕ} : Vertex n→ℤ×ℤ := Sum.elim gridOld gridNew
def scale (r : ℝ) (v : Point) : Point := (r*v.1,r*v.2)
def realPoint (z : ℤ×ℤ) : Point := (z.1,z.2)

theorem gridOld_exact {n : ℕ} (hn : 2 ≤ n) (i : Fin n) :
    realPoint (gridOld i)=scale (4*(M n:ℝ)^2) (old i) := by
  have hm : (M n:ℝ)≠0 := by exact_mod_cast (M_positive hn).ne'
  unfold realPoint gridOld scale old t tn
  push_cast
  apply Prod.ext <;> dsimp <;> field_simp [hm] <;> ring

theorem gridNew_exact {n : ℕ} (hn : 2 ≤ n) (e : Edge n) :
    realPoint (gridNew e)=scale (4*(M n:ℝ)^2) (new e) := by
  have hm : (M n:ℝ)≠0 := by exact_mod_cast (M_positive hn).ne'
  unfold realPoint gridNew scale new u p t tn
  push_cast
  apply Prod.ext <;> dsimp <;> field_simp [hm] <;> ring

theorem grid_exact {n : ℕ} (hn : 2 ≤ n) (v : Vertex n) :
    realPoint (gridDraw v)=scale (4*(M n:ℝ)^2) (draw v) := by
  rcases v with i|e
  · exact gridOld_exact hn i
  · exact gridNew_exact hn e

/-- Uniform integer coordinate scale preserves every strict supporting
line and midpoint equality. -/
theorem scale_line (r s : ℝ) (v : Point) : line s (scale r v)=r*line s v := by
  unfold line scale; dsimp; ring
theorem scale_midpoint (r : ℝ) (a b : Point) : midpoint (scale r a) (scale r b)=scale r (midpoint a b) := by
  unfold midpoint scale; apply Prod.ext <;> dsimp <;> ring
theorem grid_vertex_exposed {n : ℕ} (hn : 2 ≤ n) (v : Vertex n) :
    (∃ s : ℝ,∀ w : Vertex n,w≠v → line s (realPoint (gridDraw v)) < line s (realPoint (gridDraw w))) ∨
    (∃ s : ℝ,∀ w : Vertex n,w≠v → line s (realPoint (gridDraw w)) < line s (realPoint (gridDraw v))) := by
  have hm : (0:ℝ)<M n := by exact_mod_cast M_positive hn
  rcases vertex_exposed hn v with ⟨s,hs⟩|⟨s,hs⟩
  · left
    refine ⟨s,fun w hw=>?_⟩
    rw [grid_exact hn v,grid_exact hn w,scale_line,scale_line]
    exact mul_lt_mul_of_pos_left (hs w hw) (by positivity)
  · right
    refine ⟨s,fun w hw=>?_⟩
    rw [grid_exact hn v,grid_exact hn w,scale_line,scale_line]
    exact mul_lt_mul_of_pos_left (hs w hw) (by positivity)

def gridMid {n : ℕ} (e : Edge n) (b : Bool) : Point :=
  midpoint (realPoint (gridOld (endpoint e b))) (realPoint (gridNew e))
theorem gridMid_exact {n : ℕ} (hn : 2 ≤ n) (e : Edge n) (b : Bool) :
    gridMid e b=scale (4*(M n:ℝ)^2) (mid e b) := by
  unfold gridMid mid
  rw [gridOld_exact hn,gridNew_exact hn,scale_midpoint]
theorem grid_midpoint_exposed {n : ℕ} (hn : 2 ≤ n) (x : Edge n×Bool) :
    ∃ s : ℝ,∀ y : Edge n×Bool,y≠x →
      line s (gridMid x.1 x.2) < line s (gridMid y.1 y.2) := by
  obtain ⟨s,hs⟩ := midpoint_exposed hn x
  have hm : (0:ℝ)<M n := by exact_mod_cast M_positive hn
  refine ⟨s,fun y hy=>?_⟩
  rw [gridMid_exact hn,gridMid_exact hn,scale_line,scale_line]
  exact mul_lt_mul_of_pos_left (hs y hy) (by positivity)
theorem scale_injective {r : ℝ} (hr : r≠0) : Function.Injective (scale r) := by
  intro a b h
  apply Prod.ext
  · exact (mul_left_cancel₀ hr) (congrArg Prod.fst h)
  · exact (mul_left_cancel₀ hr) (congrArg Prod.snd h)
theorem grid_midpoint_not_vertex {n : ℕ} (hn : 2 ≤ n) (e : Edge n) (b : Bool) (v : Vertex n) :
    gridMid e b≠realPoint (gridDraw v) := by
  rw [gridMid_exact hn,grid_exact hn]
  have hm : (0:ℝ)<M n := by exact_mod_cast M_positive hn
  exact fun h=>midpoint_not_vertex hn e b v (scale_injective (by positivity) h)

theorem coordinate_bound {n : ℕ} (hn : 2 ≤ n) (v : Vertex n) :
    |(draw v).1|≤8*((A n:ℝ)+1)^2 ∧ |(draw v).2|≤8*((A n:ℝ)+1)^2 := by
  have ha := A_big hn
  cases v with
  | inl i =>
    obtain ⟨h1,h2⟩ := t_of_vertex_bounds hn i
    change |t n (label i)|≤8*((A n:ℝ)+1)^2 ∧
      |-(A n:ℝ)*(t n (label i))^2|≤8*((A n:ℝ)+1)^2
    rw [abs_of_pos (by linarith : 0<t n (label i)),abs_mul,abs_of_nonpos (by linarith : -(A n:ℝ)≤0),abs_of_nonneg (sq_nonneg _)]
    have hs : t n (label i)^2≤2 := by nlinarith
    have hh := mul_le_mul_of_nonneg_left hs (show 0≤(A n:ℝ) by linarith)
    constructor <;> nlinarith
  | inr e =>
    obtain ⟨h1,h2⟩ := u_bounds hn e
    obtain ⟨hp1,hp2⟩ := p_bounds hn e
    change |u e|≤8*((A n:ℝ)+1)^2 ∧ |(u e)^2-((A n:ℝ)+1)*p e|≤8*((A n:ℝ)+1)^2
    have hu : |u e|≤2*((A n:ℝ)+1) := by rw [abs_of_neg (by linarith)]; linarith
    have hs : (u e)^2≤4*((A n:ℝ)+1)^2 := by
      rw [←sq_abs (u e)]
      nlinarith [mul_nonneg (sub_nonneg.mpr hu) (show 0≤2*((A n:ℝ)+1)+|u e| by positivity)]
    constructor
    · nlinarith
    · calc
        _≤|(u e)^2|+|((A n:ℝ)+1)*p e| := abs_sub _ _
        _=(u e)^2+((A n:ℝ)+1)*p e := by rw [abs_of_nonneg (sq_nonneg _),abs_of_nonneg (by positivity)]
        _≤_ := by
          have hh := mul_le_mul_of_nonneg_left (show p e≤2 by linarith) (show 0≤(A n:ℝ)+1 by linarith)
          nlinarith

/-- Explicit polynomial integer grid bound, with an absolute constant
128*1024²*100⁶ and exponent eighteen. -/
theorem polynomial_grid_bound {n : ℕ} (hn : 2 ≤ n) (v : Vertex n) :
    |(realPoint (gridDraw v)).1|≤128*1024^2*100^6*(n:ℝ)^18 ∧
    |(realPoint (gridDraw v)).2|≤128*1024^2*100^6*(n:ℝ)^18 := by
  have hm : (0:ℝ)<M n := by exact_mod_cast M_positive hn
  have ha := A_big hn
  obtain ⟨hx,hy⟩ := coordinate_bound hn v
  rw [grid_exact hn]
  change |4*(M n:ℝ)^2*(draw v).1|≤_ ∧ |4*(M n:ℝ)^2*(draw v).2|≤_
  simp only [abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤4),abs_of_nonneg (sq_nonneg (M n:ℝ))]
  have hh : ((A n:ℝ)+1)^2≤4*(A n:ℝ)^2 := by nlinarith
  have hscale : 4*(M n:ℝ)^2*(8*((A n:ℝ)+1)^2)≤128*1024^2*100^6*(n:ℝ)^18 := by
    calc
      _≤4*(M n:ℝ)^2*(8*(4*(A n:ℝ)^2)) := by gcongr
      _=_ := by unfold A M; push_cast; ring
  exact ⟨(mul_le_mul_of_nonneg_left hx (by positivity)).trans hscale,
    (mul_le_mul_of_nonneg_left hy (by positivity)).trans hscale⟩

#print axioms M_positive
#print axioms A_big
#print axioms num_bounds
#print axioms t_bounds
#print axioms t_strictMono
#print axioms sum_num_injective
#print axioms pair_sum_separation
#print axioms midpoint_parabola
#print axioms label_bounds
#print axioms label_strict
#print axioms t_of_vertex_bounds
#print axioms t_of_vertex_injective
#print axioms p_bounds
#print axioms u_bounds
#print axioms u_separation
#print axioms gap_square
#print axioms old_support_old
#print axioms new_support_new
#print axioms old_support_new
#print axioms new_support_old
#print axioms vertex_exposed
#print axioms vertex_injective
#print axioms endpoint_injective
#print axioms u_gap_gt_one
#print axioms mid_abscissa_injective
#print axioms midpoint_exposed
#print axioms midpoint_injective
#print axioms midpoint_not_vertex
#print axioms liftVertex_injective
#print axioms subdivision_edge_iff
#print axioms subdivision_midpoint_actual
#print axioms actual_subdivision_drawing
#print axioms for_every_simple_graph
#print axioms gridOld_exact
#print axioms gridNew_exact
#print axioms grid_exact
#print axioms scale_line
#print axioms scale_midpoint
#print axioms grid_vertex_exposed
#print axioms gridMid_exact
#print axioms grid_midpoint_exposed
#print axioms scale_injective
#print axioms grid_midpoint_not_vertex
#print axioms coordinate_bound
#print axioms polynomial_grid_bound
end ParabolicSubdivision



