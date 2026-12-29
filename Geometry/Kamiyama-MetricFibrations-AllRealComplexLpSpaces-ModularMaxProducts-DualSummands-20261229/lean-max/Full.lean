import Mathlib.Tactic
import Mathlib.Topology.MetricSpace.Basic

namespace MaxFibrationFormal
variable {A : Type*} [MetricSpace A]

def md (p q : A×ℝ) : ℝ := max (dist p.1 q.1) |p.2-q.2|
def Vertical (p q : A×ℝ) : Prop := dist p.1 q.1≤|p.2-q.2|

theorem vertical_dist (p q : A×ℝ) (h : Vertical p q) : md p q=|p.2-q.2| := max_eq_right h

theorem future_dist (p : A×ℝ) (a : A) (t : ℝ)
    (h : p.2+dist p.1 a≤t) : md p (a,t)=t-p.2 := by
  have ht : p.2≤t := by linarith [dist_nonneg (x:=p.1) (y:=a)]
  unfold md
  simp only [abs_of_nonpos (sub_nonpos.mpr ht),neg_sub]
  exact max_eq_right (by linarith)

theorem future_chain (p q : A×ℝ) (a : A) (t : ℝ)
    (hp : p.2+dist p.1 a≤t) (hq : q.2+dist q.1 a≤t)
    (hv : Vertical p q) (hh : p.2≤q.2) :
    md p q+md q (a,t)=md p (a,t) := by
  rw [vertical_dist p q hv,future_dist q a t hq,future_dist p a t hp,abs_of_nonpos (sub_nonpos.mpr hh)]
  ring

theorem vertical_symm (p q : A×ℝ) (h : Vertical p q) : Vertical q p := by
  unfold Vertical at *
  rw [dist_comm,abs_sub_comm]; exact h

theorem split_pair
    (hgeo : ∀ x y : A, ∀ r : ℝ, 0≤r → r≤dist x y →
      ∃ z, dist x z=r ∧ dist z y=dist x y-r)
    (p q : A×ℝ) (hp : 0≤p.2) (hq : 0≤q.2) :
    ∃ r : A×ℝ, 0≤r.2 ∧ Vertical p r ∧ Vertical r q ∧ md p r+md r q=md p q := by
  by_cases h : Vertical p q
  · exact ⟨p,hp,by simp [Vertical],h,by simp [md]⟩
  · unfold Vertical at h
    have hd : |p.2-q.2|<dist p.1 q.1 := lt_of_not_ge h
    have hs := abs_lt.mp hd
    let δ := (dist p.1 q.1+q.2-p.2)/2
    have hd0 : 0≤δ := by dsimp [δ]; linarith [hs.2]
    have hd1 : δ≤dist p.1 q.1 := by dsimp [δ]; linarith [hs.1]
    obtain ⟨z,hz,hz'⟩ := hgeo p.1 q.1 δ hd0 hd1
    let r : A×ℝ := (z,p.2+δ)
    have hrp : r.2-p.2=δ := by dsimp [r]; ring
    have hrq : r.2-q.2=dist p.1 q.1-δ := by dsimp [r,δ]; ring
    have hpr : Vertical p r := by
      unfold Vertical
      change dist p.1 z≤|p.2-r.2|
      rw [hz,abs_sub_comm,hrp,abs_of_nonneg hd0]
    have hrq' : Vertical r q := by
      unfold Vertical
      change dist z q.1≤|r.2-q.2|
      rw [hz',hrq,abs_of_nonneg (sub_nonneg.mpr hd1)]
    refine ⟨r,by dsimp [r]; linarith,hpr,hrq',?_⟩
    rw [vertical_dist p r hpr,vertical_dist r q hrq',abs_sub_comm p.2 r.2,hrp,hrq,abs_of_nonneg hd0,abs_of_nonneg (sub_nonneg.mpr hd1)]
    unfold md
    rw [max_eq_left hd.le]
    ring

section Transport
variable {W : A×ℝ → Type*}

theorem vertical_transport (T : ∀ p q : A×ℝ, W p→W q)
    (hinv : ∀ p q, 0≤p.2 → 0≤q.2 → ∀ (v : W p), T q p (T p q v)=v)
    (hgeo : ∀ p q r, 0≤p.2 → 0≤q.2 → 0≤r.2 → md p q+md q r=md p r → ∀ v : W p, T q r (T p q v)=T p r v)
    (p q : A×ℝ) (a : A) (t : ℝ)
    (hp : p.2+dist p.1 a≤t) (hq : q.2+dist q.1 a≤t)
    (hp0 : 0≤p.2) (hq0 : 0≤q.2) (hv : Vertical p q) (v : W p) :
    T p q v=T (a,t) q (T p (a,t) v) := by
  have ht0 : 0≤t := by linarith [dist_nonneg (x:=p.1) (y:=a)]
  rcases le_total p.2 q.2 with h|h
  · rw [←hgeo p q (a,t) hp0 hq0 ht0 (future_chain p q a t hp hq hv h),hinv q (a,t) hq0 ht0]
  · have H := hgeo q p (a,t) hq0 hp0 ht0 (future_chain q p a t hq hp (vertical_symm p q hv) h) (T p q v)
    rw [hinv p q hp0 hq0] at H
    rw [H,hinv q (a,t) hq0 ht0]

theorem split_transport (T : ∀ p q : A×ℝ, W p→W q)
    (hinv : ∀ p q, 0≤p.2 → 0≤q.2 → ∀ (v : W p), T q p (T p q v)=v)
    (hgeo : ∀ p q r, 0≤p.2 → 0≤q.2 → 0≤r.2 → md p q+md q r=md p r → ∀ v : W p, T q r (T p q v)=T p r v)
    (p q r : A×ℝ) (a : A) (t : ℝ)
    (hp : p.2+dist p.1 a≤t) (hq : q.2+dist q.1 a≤t) (hr : r.2+dist r.1 a≤t)
    (hp0 : 0≤p.2) (hq0 : 0≤q.2) (hr0 : 0≤r.2)
    (hpr : Vertical p r) (hrq : Vertical r q) (hs : md p r+md r q=md p q) (v : W p) :
    T p q v=T (a,t) q (T p (a,t) v) := by
  have ht0 : 0≤t := by linarith [dist_nonneg (x:=p.1) (y:=a)]
  rw [←hgeo p r q hp0 hr0 hq0 hs,vertical_transport T hinv hgeo p r a t hp hr hp0 hr0 hpr,
    vertical_transport T hinv hgeo r q a t hr hq hr0 hq0 hrq,hinv (a,t) r ht0 hr0]

theorem ray_composition (T : ∀ p q : A×ℝ, W p→W q)
    (hinv : ∀ p q, 0≤p.2 → 0≤q.2 → ∀ (v : W p), T q p (T p q v)=v)
    (ht : ∀ p q r, 0≤p.2 → 0≤q.2 → 0≤r.2 → md p q+md q r=md p r → ∀ v : W p, T q r (T p q v)=T p r v)
    (hgeo : ∀ x y : A, ∀ r : ℝ, 0≤r → r≤dist x y →
      ∃ z, dist x z=r ∧ dist z y=dist x y-r)
    (p q z : A×ℝ) (hp : 0≤p.2) (hq : 0≤q.2) (hz : 0≤z.2) (v : W p) :
    T q z (T p q v)=T p z v := by
  obtain ⟨rp,hrp,hp1,hp2,hp3⟩ := split_pair hgeo p q hp hq
  obtain ⟨rq,hrq,hq1,hq2,hq3⟩ := split_pair hgeo q z hq hz
  obtain ⟨rz,hrz,hz1,hz2,hz3⟩ := split_pair hgeo p z hp hz
  let a := p.1
  let H (w : A×ℝ) := w.2+dist w.1 a
  let t := H p+H q+H z+H rp+H rq+H rz
  have hH : ∀ w : A×ℝ, 0≤w.2 → 0≤H w := by intro w hw; dsimp [H]; positivity
  have hp' : H p≤t := by dsimp [t]; linarith [hH q hq,hH z hz,hH rp hrp,hH rq hrq,hH rz hrz]
  have hq' : H q≤t := by dsimp [t]; linarith [hH p hp,hH z hz,hH rp hrp,hH rq hrq,hH rz hrz]
  have hz' : H z≤t := by dsimp [t]; linarith [hH p hp,hH q hq,hH rp hrp,hH rq hrq,hH rz hrz]
  have hrp' : H rp≤t := by dsimp [t]; linarith [hH p hp,hH q hq,hH z hz,hH rq hrq,hH rz hrz]
  have hrq' : H rq≤t := by dsimp [t]; linarith [hH p hp,hH q hq,hH z hz,hH rp hrp,hH rz hrz]
  have hrz' : H rz≤t := by dsimp [t]; linarith [hH p hp,hH q hq,hH z hz,hH rp hrp,hH rq hrq]
  have ht0 : 0≤t := by linarith [hp',hH p hp]
  rw [split_transport T hinv ht p q rp a t hp' hq' hrp' hp hq hrp hp1 hp2 hp3,
      split_transport T hinv ht q z rq a t hq' hz' hrq' hq hz hrq hq1 hq2 hq3,
      hinv (a,t) q ht0 hq,split_transport T hinv ht p z rz a t hp' hz' hrz' hp hz hrz hz1 hz2 hz3]

end Transport
section Rectangle
variable {B : Type*} {W : A×B→Type*}

def Horizontal (T : ∀ p q : A×B, W p→W q) (b : B) : Prop :=
  ∀ a a' a'' (v : W (a,b)), T (a',b) (a'',b) (T (a,b) (a',b) v)=T (a,b) (a'',b) v

def VertAssoc (T : ∀ p q : A×B, W p→W q) (a : A) : Prop :=
  ∀ b b' b'' (v : W (a,b)), T (a,b') (a,b'') (T (a,b) (a,b') v)=T (a,b) (a,b'') v

def Rect (T : ∀ p q : A×B, W p→W q) : Prop :=
  ∀ a a' b b' (v : W (a,b)), 
    T (a',b) (a',b') (T (a,b) (a',b) v)=T (a,b) (a',b') v ∧
    T (a,b') (a',b') (T (a,b) (a,b') v)=T (a,b) (a',b') v

omit [MetricSpace A] in
theorem horizontal_transfer (T : ∀ p q : A×B, W p→W q)
    (hinv : ∀ p q (v : W p), T q p (T p q v)=v)
    (hr : Rect T) (b0 b : B) (h : Horizontal T b0) : Horizontal T b := by
  intro a a' a'' v
  have H (x y : A) (u : W (x,b)) :
      T (x,b) (y,b) u=T (y,b0) (y,b) (T (x,b0) (y,b0) (T (x,b) (x,b0) u)) := by
    have R := hr x y b0 b (T (x,b) (x,b0) u)
    rw [hinv] at R
    exact R.2.trans R.1.symm
  rw [H a a',H a' a'',hinv,h a a' a'',←H a a'']

omit [MetricSpace A] in
theorem vertical_transfer (T : ∀ p q : A×B, W p→W q)
    (hinv : ∀ p q (v : W p), T q p (T p q v)=v)
    (hr : Rect T) (a0 a : A) (h : VertAssoc T a0) : VertAssoc T a := by
  intro b b' b'' v
  have H (x y : B) (u : W (a,x)) :
      T (a,x) (a,y) u=T (a0,y) (a,y) (T (a0,x) (a0,y) (T (a,x) (a0,x) u)) := by
    have R := hr a0 a x y (T (a,x) (a0,x) u)
    rw [hinv] at R
    exact R.1.trans R.2.symm
  rw [H b b',H b' b'',hinv,h b b' b'',←H b b'']

omit [MetricSpace A] in
theorem rectangle_composition (T : ∀ p q : A×B, W p→W q)
    (hr : Rect T) (hh : ∀ b,Horizontal T b) (hv : ∀ a,VertAssoc T a)
    (p q r : A×B) (v : W p) : T q r (T p q v)=T p r v := by
  obtain ⟨a,b⟩:=p
  obtain ⟨a',b'⟩:=q
  obtain ⟨a'',b''⟩:=r
  rw [←(hr a a' b b' v).1,←(hr a' a'' b' b'' _).1]
  rw [(hr a' a'' b b' _).2,←(hr a' a'' b b' _).1]
  rw [hh b a a' a'',hv a'' b b' b'',(hr a a'' b b'' _).1]

omit [MetricSpace A] in
theorem rectangle_two_slices (T : ∀ p q : A×B, W p→W q)
    (hinv : ∀ p q (v : W p), T q p (T p q v)=v)
    (hr : Rect T) (a0 : A) (b0 : B) (hh : Horizontal T b0) (hv : VertAssoc T a0)
    (p q r : A×B) (v : W p) : T q r (T p q v)=T p r v :=
  rectangle_composition T hr (horizontal_transfer T hinv hr b0 · hh)
    (vertical_transfer T hinv hr a0 · hv) p q r v

end Rectangle
end MaxFibrationFormal
#print axioms MaxFibrationFormal.vertical_dist
#print axioms MaxFibrationFormal.future_dist
#print axioms MaxFibrationFormal.future_chain
#print axioms MaxFibrationFormal.vertical_symm
#print axioms MaxFibrationFormal.split_pair
#print axioms MaxFibrationFormal.vertical_transport
#print axioms MaxFibrationFormal.split_transport
#print axioms MaxFibrationFormal.ray_composition
#print axioms MaxFibrationFormal.horizontal_transfer
#print axioms MaxFibrationFormal.vertical_transfer
#print axioms MaxFibrationFormal.rectangle_composition
#print axioms MaxFibrationFormal.rectangle_two_slices
