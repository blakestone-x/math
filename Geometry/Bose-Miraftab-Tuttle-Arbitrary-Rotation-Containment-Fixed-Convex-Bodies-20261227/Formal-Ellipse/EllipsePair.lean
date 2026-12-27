import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
noncomputable section
set_option maxHeartbeats 1000000
set_option linter.unusedVariables false
namespace EllipsePair
abbrev Point := ℝ×ℝ
def normSq (v : Point) : ℝ := v.1^2+v.2^2
def dot (v w : Point) : ℝ := v.1*w.1+v.2*w.2
def vadd (v w : Point) : Point := (v.1+w.1,v.2+w.2)
def vsub (v w : Point) : Point := (v.1-w.1,v.2-w.2)
def scale (s : ℝ) (v : Point) : Point := (s*v.1,s*v.2)
def rot (e v : Point) : Point := (e.1*v.1-e.2*v.2,e.2*v.1+e.1*v.2)
def sim (O e : Point) (scl c : ℝ) (v : Point) : Point :=
  vadd O (scale scl (rot e (vsub v (0,c))))
def ellipseValue (a b : ℝ) (v : Point) : ℝ := v.1^2/a^2+v.2^2/b^2
def ellipse (a b : ℝ) : Set Point := {v|ellipseValue a b v≤1}
def D (a b : ℝ) : ℝ := a^2-b^2
def radiusSq (a b c : ℝ) : ℝ := a^2+c^2+b^2*c^2/D a b

/-- The exact all-interior deficit identity. It replaces the boundary
maximizer argument with two explicitly nonnegative terms. -/
theorem squared_distance_deficit {a b : ℝ} (hb : 0<b) (hab : b<a) (c : ℝ) (v : Point) :
    radiusSq a b c-normSq (vsub v (0,c))=
      a^2*(1-ellipseValue a b v)+D a b*(v.2/b+b*c/D a b)^2 := by
  have ha : 0<a := by linarith
  have hD : 0<D a b := by unfold D; nlinarith
  unfold radiusSq normSq vsub ellipseValue D
  dsimp
  have hDn : a^2-b^2≠0 := hD.ne'
  field_simp [ha.ne',hb.ne',hDn]
  ring

theorem ellipse_in_disk {a b : ℝ} (hb : 0<b) (hab : b<a) (c : ℝ) (v : Point)
    (hv : v∈ellipse a b) : normSq (vsub v (0,c))≤radiusSq a b c := by
  have hD : 0<D a b := by unfold D; nlinarith
  have h1 : 0≤a^2*(1-ellipseValue a b v) := mul_nonneg (sq_nonneg _) (sub_nonneg.mpr hv)
  have h2 : 0≤D a b*(v.2/b+b*c/D a b)^2 := mul_nonneg hD.le (sq_nonneg _)
  have he := squared_distance_deficit hb hab c v
  linarith
theorem ellipse_circle_contact {a b : ℝ} (hb : 0<b) (hab : b<a) (c : ℝ) (v : Point)
    (hv : v∈ellipse a b) :
    normSq (vsub v (0,c))=radiusSq a b c ↔
      ellipseValue a b v=1 ∧ v.2/b+b*c/D a b=0 := by
  have ha : 0<a := by linarith
  have hD : 0<D a b := by unfold D; nlinarith
  have h1 : 0≤a^2*(1-ellipseValue a b v) := mul_nonneg (sq_nonneg _) (sub_nonneg.mpr hv)
  have h2 : 0≤D a b*(v.2/b+b*c/D a b)^2 := mul_nonneg hD.le (sq_nonneg _)
  have he := squared_distance_deficit hb hab c v
  constructor
  · intro h
    rw [h,sub_self] at he
    have h1' : a^2*(1-ellipseValue a b v)=0 := by linarith
    have h2' : D a b*(v.2/b+b*c/D a b)^2=0 := by linarith
    have he1 := (mul_eq_zero.mp h1').resolve_left (sq_pos_of_pos ha).ne'
    have he2 := (mul_eq_zero.mp h2').resolve_left hD.ne'
    exact ⟨by linarith,(sq_eq_zero_iff).mp he2⟩
  · rintro ⟨h1',h2'⟩
    rw [h1',h2'] at he
    linarith

theorem normSq_nonneg (v : Point) : 0≤normSq v := by unfold normSq; positivity
theorem normSq_zero_iff (v : Point) : normSq v=0 ↔ v=(0,0) := by
  constructor
  · intro h
    have h1 : v.1=0 := by unfold normSq at h; nlinarith [sq_nonneg v.2]
    have h2 : v.2=0 := by unfold normSq at h; nlinarith [sq_nonneg v.1]
    exact Prod.ext h1 h2
  · rintro rfl; norm_num [normSq]
theorem rot_norm (e v : Point) (he : normSq e=1) : normSq (rot e v)=normSq v := by
  unfold normSq rot at *
  dsimp
  nlinarith [congrArg (fun x:ℝ=>x*v.1^2) he,congrArg (fun x:ℝ=>x*v.2^2) he]
theorem scale_norm (scl : ℝ) (v : Point) : normSq (scale scl v)=scl^2*normSq v := by
  unfold normSq scale; dsimp; ring
theorem sim_norm (O e v : Point) (scl c : ℝ) (he : normSq e=1) :
    normSq (vsub (sim O e scl c v) O)=scl^2*normSq (vsub v (0,c)) := by
  have h : vsub (sim O e scl c v) O=scale scl (rot e (vsub v (0,c))) := by
    apply Prod.ext <;> simp [sim,vsub,vadd,scale]
  rw [h,scale_norm,rot_norm e _ he]
theorem direct_similarity_determinant (scl : ℝ) (e : Point) (hscl : 0<scl) (he : normSq e=1) :
    0 < (scl*e.1)*(scl*e.1)-(-scl*e.2)*(scl*e.2) := by
  unfold normSq at he
  have hh : (scl*e.1)*(scl*e.1)-(-scl*e.2)*(scl*e.2)=scl^2 := by nlinarith [congrArg ((scl^2)*·) he]
  rw [hh]
  positivity

def halfDiff (p q : Point) : Point := scale (1/2) (vsub p q)
def halfSum (p q O : Point) : Point := vsub (scale (1/2) (vadd p q)) O
theorem equal_radius_orthogonal (p q O : Point) (r : ℝ)
    (hp : normSq (vsub p O)=r^2) (hq : normSq (vsub q O)=r^2) :
    dot (halfDiff p q) (halfSum p q O)=0 := by
  unfold normSq vsub at hp hq
  unfold dot halfDiff halfSum scale vsub vadd
  dsimp at *
  linarith [show ((p.1-O.1)^2+(p.2-O.2)^2)-((q.1-O.1)^2+(q.2-O.2)^2)=
    4*(((p.1-q.1)/2)*((p.1+q.1)/2-O.1)+((p.2-q.2)/2)*((p.2+q.2)/2-O.2)) by ring]

theorem halfDiff_nonzero {p q : Point} (hne : p≠q) : 0<normSq (halfDiff p q) := by
  have h := normSq_nonneg (halfDiff p q)
  by_contra! hn
  have he := (normSq_zero_iff (halfDiff p q)).mp (le_antisymm hn h)
  apply hne
  have hx := congrArg Prod.fst he
  have hy := congrArg Prod.snd he
  unfold halfDiff scale vsub at hx hy
  dsimp at hx hy
  exact Prod.ext (by linarith) (by linarith)

theorem unit_axis {d : Point} (hd : 0<normSq d) :
    normSq (scale (1/Real.sqrt (normSq d)) d)=1 := by
  rw [scale_norm]
  have hs : 0<Real.sqrt (normSq d) := Real.sqrt_pos.2 hd
  field_simp [hs.ne']
  exact (Real.sq_sqrt hd.le).symm

/-- Orthogonal vector decomposition in the positively oriented frame
(e,Je), with actual signed vertical component. -/
theorem orthogonal_frame {e m : Point} (he : normSq e=1) (hm : dot e m=0) :
    m=rot e (0,dot (rot e (0,1)) m) := by
  unfold normSq at he
  unfold dot at hm
  unfold rot dot
  dsimp
  apply Prod.ext <;> dsimp
  · nlinarith [congrArg (e.1*·) hm,congrArg (m.1*·) he]
  · nlinarith [congrArg (e.2*·) hm,congrArg (m.2*·) he]


/-- Explicit solution of the contact-angle matching problem, in signed
half-chord coordinates rather than angles. -/
theorem contact_parameters {a b d h : ℝ} (hb : 0<b) (hab : b<a) (hd : 0<d) :
    ∃ c X Y scl : ℝ,0<X ∧ 0<scl ∧
      ellipseValue a b (X,Y)=1 ∧ ellipseValue a b (-X,Y)=1 ∧
      Y/b+b*c/D a b=0 ∧ scl*X=d ∧ scl*(Y-c)=-h := by
  have ha : 0<a := by linarith
  have hD : 0<D a b := by unfold D; nlinarith
  let B := Real.sqrt (a^2*d^2+b^2*h^2)
  have hB : 0<B := Real.sqrt_pos.2 (add_pos_of_pos_of_nonneg (mul_pos (sq_pos_of_pos ha) (sq_pos_of_pos hd)) (mul_nonneg (sq_nonneg _) (sq_nonneg _)))
  have hB2 : B^2=a^2*d^2+b^2*h^2 := by dsimp [B]; exact Real.sq_sqrt (by positivity)
  let c:=D a b*h/B
  let X:=a^2*d/B
  let Y:= -b^2*h/B
  let scl:=B/a^2
  refine ⟨c,X,Y,scl,?_,?_,?_,?_,?_,?_,?_⟩
  · dsimp [X]; positivity
  · dsimp [scl]; positivity
  · unfold ellipseValue
    dsimp [X,Y]
    field_simp [ha.ne',hb.ne',hB.ne']
    rw [hB2]
  · unfold ellipseValue
    dsimp [X,Y]
    field_simp [ha.ne',hb.ne',hB.ne']
    rw [hB2]
  · dsimp [Y,c]
    field_simp [hb.ne',hB.ne',hD.ne']
    ring
  · dsimp [scl,X]
    field_simp [ha.ne',hB.ne']
  · dsimp [scl,Y,c]
    unfold D
    field_simp [ha.ne',hB.ne']
    ring

/-- Exact two outer contacts: all equality points satisfy the same
vertical coordinate and the same nonzero absolute horizontal coordinate. -/
theorem outer_contacts_exact {a b c X Y : ℝ}
    (hb : 0<b) (hab : b<a) (hX : 0<X)
    (hxy : ellipseValue a b (X,Y)=1) (hy : Y/b+b*c/D a b=0)
    (v : Point) (hv : v∈ellipse a b) :
    normSq (vsub v (0,c))=radiusSq a b c ↔ v=(X,Y) ∨ v=(-X,Y) := by
  have ha : 0<a := by linarith
  rw [ellipse_circle_contact hb hab c v hv]
  constructor
  · rintro ⟨hval,hvert⟩
    have hh : v.2/b=Y/b := by linarith
    have hvy : v.2=Y := (div_left_inj' hb.ne').mp hh
    unfold ellipseValue at hval hxy
    dsimp at hxy
    rw [hvy] at hval
    have hx : v.1^2/a^2=X^2/a^2 := by linarith
    have hx' : v.1^2=X^2 := (div_left_inj' (sq_pos_of_pos ha).ne').mp hx
    have hmul : (v.1-X)*(v.1+X)=0 := by nlinarith
    rcases mul_eq_zero.mp hmul with h|h
    · exact Or.inl (Prod.ext (by linarith) hvy)
    · exact Or.inr (Prod.ext (by linarith) hvy)
  · rintro (rfl|rfl)
    · exact ⟨hxy,hy⟩
    · constructor
      · unfold ellipseValue at *
        dsimp at *
        simpa using hxy
      · exact hy

theorem frame_scale_axis {d : Point} (hd : 0<normSq d) :
    scale (Real.sqrt (normSq d)) (scale (1/Real.sqrt (normSq d)) d)=d := by
  have hs : 0<Real.sqrt (normSq d) := Real.sqrt_pos.2 hd
  unfold scale
  apply Prod.ext <;> dsimp <;> field_simp [hs.ne']

theorem frame_orthogonal {d m : Point} (hd : 0<normSq d) (hm : dot d m=0) :
    dot (scale (1/Real.sqrt (normSq d)) d) m=0 := by
  unfold dot scale at *
  dsimp
  linarith [congrArg ((1/Real.sqrt (normSq d))*·) hm]

/-- Pair-matching in the actual direct similarity. No assumptions about
the angular separation or antipodal status are imposed. -/
theorem map_contacts (O d m e : Point) (c X Y scl dl h : ℝ)
    (hd : scale dl e=d) (hm : m=rot e (0,-h))
    (hs1 : scl*X=dl) (hs2 : scl*(Y-c)=-h) :
    sim O e scl c (X,Y)=vadd O (vadd d m) ∧
    sim O e scl c (-X,Y)=vadd O (vsub m d) := by
  have hdx := congrArg Prod.fst hd
  have hdy := congrArg Prod.snd hd
  have hmx := congrArg Prod.fst hm
  have hmy := congrArg Prod.snd hm
  simp only [scale,rot] at hdx hdy hmx hmy
  unfold sim rot vadd vsub scale
  dsimp at *
  constructor <;> apply Prod.ext <;> dsimp
  all_goals nlinarith [congrArg (e.1*·) hs1,congrArg (e.2*·) hs1,
    congrArg (e.1*·) hs2,congrArg (e.2*·) hs2]

theorem half_reconstruct (p q O : Point) :
    vadd O (vadd (halfDiff p q) (halfSum p q O))=p ∧
    vadd O (vsub (halfSum p q O) (halfDiff p q))=q := by
  constructor <;> apply Prod.ext <;> simp [vadd,vsub,halfDiff,halfSum,scale] <;> ring

/-- Actual similarity of one fixed noncircular ellipse contained in
the sample disk, intersecting its circle at exactly p,q. -/
theorem arbitrary_circle_pair {a b : ℝ} (hb : 0<b) (hab : b<a)
    (O p q : Point) (r : ℝ) (hr : 0<r) (hne : p≠q)
    (hp : normSq (vsub p O)=r^2) (hq : normSq (vsub q O)=r^2) :
    ∃ (e : Point) (scl c : ℝ),normSq e=1 ∧ 0<scl ∧
      (∀ v∈ellipse a b,normSq (vsub (sim O e scl c v) O)≤r^2) ∧
      (∀ w : Point,normSq (vsub w O)=r^2 →
        ((∃ v∈ellipse a b,sim O e scl c v=w) ↔ w=p ∨ w=q)) ∧
      (∃ v w : Point,ellipseValue a b v=1 ∧ ellipseValue a b w=1 ∧
        sim O e scl c v=p ∧ sim O e scl c w=q) := by
  let d:=halfDiff p q
  let m:=halfSum p q O
  have hd : 0<normSq d := halfDiff_nonzero hne
  let dl:=Real.sqrt (normSq d)
  have hdl : 0<dl := Real.sqrt_pos.2 hd
  let e:=scale (1/dl) d
  have he : normSq e=1 := unit_axis hd
  have horth : dot d m=0 := equal_radius_orthogonal p q O r hp hq
  have horth' : dot e m=0 := frame_orthogonal hd horth
  let h:= -dot (rot e (0,1)) m
  have hm : m=rot e (0,-h) := by simpa [h] using orthogonal_frame he horth'
  have hd' : scale dl e=d := frame_scale_axis hd
  obtain ⟨c,X,Y,scl,hX,hscl,hxy,hxy',hy,hscale,hscale'⟩ := contact_parameters hb hab hdl (h:=h)
  obtain ⟨hmap1,hmap2⟩ := map_contacts O d m e c X Y scl dl h hd' hm hscale hscale'
  obtain ⟨hr1,hr2⟩ := half_reconstruct p q O
  have hmp : sim O e scl c (X,Y)=p := hmap1.trans hr1
  have hmq : sim O e scl c (-X,Y)=q := hmap2.trans hr2
  have hval : (X,Y)∈ellipse a b := by change ellipseValue a b (X,Y)≤1; rw [hxy]
  have hval' : (-X,Y)∈ellipse a b := by change ellipseValue a b (-X,Y)≤1; rw [hxy']
  have hR := (ellipse_circle_contact hb hab c (X,Y) hval).2 ⟨hxy,hy⟩
  have hscaleR : scl^2*radiusSq a b c=r^2 := by
    have hh := sim_norm O e (X,Y) scl c he
    rw [hmp,hp,hR] at hh
    exact hh.symm
  refine ⟨e,scl,c,he,hscl,?_,?_,⟨(X,Y),(-X,Y),hxy,hxy',hmp,hmq⟩⟩
  · intro v hv
    rw [sim_norm O e v scl c he,←hscaleR]
    exact mul_le_mul_of_nonneg_left (ellipse_in_disk hb hab c v hv) (sq_nonneg _)
  · intro w hw
    constructor
    · rintro ⟨v,hv,rfl⟩
      rw [sim_norm O e v scl c he,←hscaleR] at hw
      have hh := mul_left_cancel₀ (sq_pos_of_pos hscl).ne' hw
      rcases (outer_contacts_exact hb hab hX hxy hy v hv).1 hh with rfl|rfl
      · exact Or.inl hmp
      · exact Or.inr hmq
    · rintro (rfl|rfl)
      · exact ⟨(X,Y),hval,hmp⟩
      · exact ⟨(-X,Y),hval',hmq⟩


/-- Any cocircular sample, finite or not, admits exact pair isolation by
an actual positive direct similarity of the fixed ellipse. -/
theorem cocircular_pair_isolation {a b : ℝ} (hb : 0<b) (hab : b<a)
    (P : Set Point) (O p q : Point) (r : ℝ)
    (hr : 0<r) (hne : p≠q) (hp : p∈P) (hq : q∈P)
    (hcircle : ∀ w∈P,normSq (vsub w O)=r^2) :
    ∃ (e : Point) (scl c : ℝ),normSq e=1 ∧ 0<scl ∧
      (sim O e scl c '' ellipse a b)∩P={p,q} ∧
      (sim O e scl c '' ellipse a b)⊆{w | normSq (vsub w O)≤r^2} ∧
      (∃ v w : Point,ellipseValue a b v=1 ∧ ellipseValue a b w=1 ∧
        sim O e scl c v=p ∧ sim O e scl c w=q) := by
  obtain ⟨e,scl,c,he,hscl,hdisk,hcontact,hboundary⟩ :=
    arbitrary_circle_pair hb hab O p q r hr hne (hcircle p hp) (hcircle q hq)
  refine ⟨e,scl,c,he,hscl,?_,?_,hboundary⟩
  · ext w
    constructor
    · rintro ⟨⟨v,hv,heq⟩,hw⟩
      rcases (hcontact w (hcircle w hw)).1 ⟨v,hv,heq⟩ with rfl|rfl <;> simp
    · intro hw
      have h : w=p∨w=q := by simpa using hw
      have hwP : w∈P := by rcases h with rfl|rfl <;> assumption
      obtain ⟨v,hv,heq⟩ := (hcontact w (hcircle w hwP)).2 h
      exact ⟨⟨v,hv,heq⟩,hwP⟩
  · rintro w ⟨v,hv,rfl⟩
    exact hdisk v hv


theorem sim_injective (O e : Point) (scl c : ℝ) (he : normSq e=1) (hscl : 0<scl) :
    Function.Injective (sim O e scl c) := by
  intro v w h
  have hx := congrArg Prod.fst h
  have hy := congrArg Prod.snd h
  simp [sim,vadd,vsub,scale,rot] at hx hy
  have hx' := hx.resolve_right hscl.ne'
  have hy' := hy.resolve_right hscl.ne'
  have h1 : e.1*(v.1-w.1)-e.2*(v.2-w.2)=0 := by linarith
  have h2 : e.2*(v.1-w.1)+e.1*(v.2-w.2)=0 := by linarith
  unfold normSq at he
  apply Prod.ext
  · nlinarith [congrArg (e.1*·) h1,congrArg (e.2*·) h2,
      congrArg ((v.1-w.1)*·) he]
  · nlinarith [congrArg (e.2*·) h1,congrArg (e.1*·) h2,
      congrArg ((v.2-w.2)*·) he]

theorem ellipseValue_scale (a b s : ℝ) (v : Point) :
    ellipseValue a b (scale s v)=s^2*ellipseValue a b v := by
  unfold ellipseValue scale
  dsimp
  ring

/-- Algebraic boundary equality is an actual topological frontier point
of the transformed filled ellipse, without assuming boundary preservation. -/
theorem image_boundary {a b : ℝ} (O e : Point) (scl c : ℝ)
    (he : normSq e=1) (hscl : 0<scl) (v : Point) (hv : ellipseValue a b v=1) :
    sim O e scl c v∈frontier (sim O e scl c '' ellipse a b) := by
  let S:=sim O e scl c
  let E:=S '' ellipse a b
  let f : ℝ→Point := fun s=>S (scale s v)
  have hf : Continuous f := by unfold f S sim vadd vsub scale rot; fun_prop
  have hmem : S v∈E := ⟨v,by change ellipseValue a b v≤1; rw [hv],rfl⟩
  change S v∈closure E \ interior E
  refine ⟨subset_closure hmem,?_⟩
  intro h
  have h1 : (1:ℝ)∈f⁻¹' interior E := by
    change S (scale 1 v)∈interior E
    simpa [scale] using h
  have hopen : IsOpen (f⁻¹' interior E) := isOpen_interior.preimage hf
  obtain ⟨ε,hε,hball⟩ := Metric.isOpen_iff.mp hopen 1 h1
  let s : ℝ := 1+ε/2
  have hball' : s∈Metric.ball (1:ℝ) ε := by
    rw [Metric.mem_ball,Real.dist_eq]
    dsimp [s]
    rw [abs_of_nonneg (by linarith)]
    linarith
  have hfs := interior_subset (hball hball')
  obtain ⟨w,hw,heq⟩ := hfs
  have heq' : w=scale s v := sim_injective O e scl c he hscl heq
  rw [heq'] at hw
  change ellipseValue a b (scale s v)≤1 at hw
  rw [ellipseValue_scale,hv,mul_one] at hw
  dsimp [s] at hw
  nlinarith

/-- Complete pair-isolation conclusion with actual topological boundary
of the transformed filled ellipse. -/
theorem source_pair_isolation {a b : ℝ} (hb : 0<b) (hab : b<a)
    (P : Set Point) (O p q : Point) (r : ℝ)
    (hr : 0<r) (hne : p≠q) (hp : p∈P) (hq : q∈P)
    (hcircle : ∀ w∈P,normSq (vsub w O)=r^2) :
    ∃ (e : Point) (scl c : ℝ),normSq e=1 ∧ 0<scl ∧
      (sim O e scl c '' ellipse a b)∩P={p,q} ∧
      (sim O e scl c '' ellipse a b)⊆{w | normSq (vsub w O)≤r^2} ∧
      p∈frontier (sim O e scl c '' ellipse a b) ∧
      q∈frontier (sim O e scl c '' ellipse a b) := by
  obtain ⟨e,scl,c,he,hscl,hpair,hdisk,⟨v,w,hv,hw,hp',hq'⟩⟩ :=
    cocircular_pair_isolation hb hab P O p q r hr hne hp hq hcircle
  refine ⟨e,scl,c,he,hscl,hpair,hdisk,?_,?_⟩
  · rw [←hp']
    exact image_boundary O e scl c he hscl v hv
  · rw [←hq']
    exact image_boundary O e scl c he hscl w hw
#print axioms squared_distance_deficit
#print axioms ellipse_in_disk
#print axioms ellipse_circle_contact
#print axioms normSq_nonneg
#print axioms normSq_zero_iff
#print axioms rot_norm
#print axioms scale_norm
#print axioms sim_norm
#print axioms direct_similarity_determinant
#print axioms equal_radius_orthogonal
#print axioms halfDiff_nonzero
#print axioms unit_axis
#print axioms orthogonal_frame
#print axioms contact_parameters
#print axioms outer_contacts_exact
#print axioms frame_scale_axis
#print axioms frame_orthogonal
#print axioms map_contacts
#print axioms half_reconstruct
#print axioms arbitrary_circle_pair
#print axioms cocircular_pair_isolation
#print axioms sim_injective
#print axioms ellipseValue_scale
#print axioms image_boundary
#print axioms source_pair_isolation
end EllipsePair



