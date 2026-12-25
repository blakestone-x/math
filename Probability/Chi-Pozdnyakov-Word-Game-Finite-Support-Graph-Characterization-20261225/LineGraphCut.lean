import Std

namespace LineGraphCut

def sumBy (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem mem_le_sumBy (xs : List α) (f : α → Nat) (x : α) (hx : x ∈ xs) :
    f x ≤ sumBy xs f := by
  induction xs with
  | nil => simp at hx
  | cons a t ih =>
    simp only [sumBy, List.map_cons, List.sum_cons]
    rcases List.mem_cons.mp hx with he | ht
    · subst x; omega
    · have hb := ih ht
      unfold sumBy at hb
      omega

theorem exists_eq_one (xs : List α) (f : α → Nat) (h : sumBy xs f = 1) :
    ∃ x ∈ xs, f x = 1 := by
  induction xs with
  | nil => simp [sumBy] at h
  | cons a t ih =>
    have ht : f a + sumBy t f = 1 := by simpa [sumBy] using h
    by_cases ha : f a = 0
    · have hsum : sumBy t f = 1 := by omega
      obtain ⟨b,hb,hf⟩ := ih hsum
      exact ⟨b,List.mem_cons_of_mem a hb,hf⟩
    · exact ⟨a,List.mem_cons_self,by omega⟩

theorem all_other_zero (xs : List α) (f : α → Nat) (p : α)
    (hp : p ∈ xs) (hfp : f p = 1) (h : sumBy xs f = 1) :
    ∀ q ∈ xs, q ≠ p → f q = 0 := by
  induction xs with
  | nil => simp at hp
  | cons a t ih =>
    intro q hq hqp
    have hs : f a + sumBy t f = 1 := by simpa [sumBy] using h
    rcases List.mem_cons.mp hp with he | hpt
    · subst p
      have hz : sumBy t f = 0 := by omega
      rcases List.mem_cons.mp hq with he | hqt
      · exact False.elim (hqp he)
      · have hh := mem_le_sumBy t f q hqt
        omega
    · have h1 := mem_le_sumBy t f p hpt
      have hz : sumBy t f = 1 := by omega
      have ha : f a = 0 := by omega
      rcases List.mem_cons.mp hq with he | hqt
      · simpa [he] using ha
      · exact ih hpt hz q hqt hqp

theorem mul_one_components (a b : Nat) (h : a*b=1) : a=1 ∧ b=1 := by
  have ap : 0<a := by
    by_cases h0 : a=0
    · simp [h0] at h
    · omega
  have bp : 0<b := by
    by_cases h0 : b=0
    · simp [h0] at h
    · omega
  have ha := Nat.le_mul_of_pos_right a bp
  have hb := Nat.le_mul_of_pos_left b ap
  omega

/-- A,B count incoming red/blue, C,D outgoing red/blue.
    Separated line-graph crossings, min indegree two, nonzero outdegree. -/
theorem local_separated (A B C D : Nat)
    (hin : 2 ≤ A+B) (hout : 1 ≤ C+D)
    (hAD : A*D ≤ 1) (hBC : B*C ≤ 1)
    (hsep : A*D=0 ∨ B*C=0) :
    (D=0 ∧ A*D=0 ∧ B=B*C) ∨ (C=0 ∧ A=A*D ∧ B*C=0) := by
  by_cases had : A*D=0
  · by_cases hbc : B*C=0
    · rcases Nat.mul_eq_zero.mp had with ha | hd
      · have hb : 0<B := by omega
        have hc : C=0 := by
          rcases Nat.mul_eq_zero.mp hbc with hb0 | hc
          · omega
          · exact hc
        exact Or.inr ⟨hc,by simp [ha],hbc⟩
      · have hc : 0<C := by omega
        have hb : B=0 := by
          rcases Nat.mul_eq_zero.mp hbc with hb | hc0
          · exact hb
          · omega
        exact Or.inl ⟨hd,had,by simp [hb]⟩
    · have hbc1 : B*C=1 := by omega
      obtain ⟨hb,hc⟩ := mul_one_components B C hbc1
      have ha : 0<A := by omega
      have hd : D=0 := by
        rcases Nat.mul_eq_zero.mp had with ha0 | hd
        · omega
        · exact hd
      exact Or.inl ⟨hd,had,by simp [hb,hc]⟩
  · have had1 : A*D=1 := by omega
    obtain ⟨ha,hd⟩ := mul_one_components A D had1
    have hbc : B*C=0 := hsep.resolve_left had
    have hb : 0<B := by omega
    have hc : C=0 := by
      rcases Nat.mul_eq_zero.mp hbc with hb0 | hc
      · omega
      · exact hc
    exact Or.inr ⟨hc,by simp [ha,hd],hbc⟩

/-- No crossing at a vertex forces every incident arc to have one color. -/
theorem local_zero (A B C D : Nat) (hin : 1 ≤ A+B) (hout : 1 ≤ C+D)
    (had : A*D=0) (hbc : B*C=0) :
    (B=0 ∧ D=0) ∨ (A=0 ∧ C=0) := by
  rcases Nat.mul_eq_zero.mp had with ha | hd
  · have hb : 0<B := by omega
    rcases Nat.mul_eq_zero.mp hbc with hb0 | hc
    · omega
    · exact Or.inr ⟨ha,hc⟩
  · have hc : 0<C := by omega
    rcases Nat.mul_eq_zero.mp hbc with hb | hc0
    · exact Or.inl ⟨hb,hd⟩
    · omega

theorem sumBy_congr (xs : List α) (f g : α → Nat) (h : ∀ x ∈ xs, f x=g x) :
    sumBy xs f = sumBy xs g := by
  induction xs with
  | nil => rfl
  | cons a t ih =>
    have hh := ih (fun x hx => h x (List.mem_cons_of_mem a hx))
    simp only [sumBy, List.map_cons, List.sum_cons] at *
    rw [h a List.mem_cons_self, hh]

/-- Global separated-case descent. The color of each vertex is its unique
    outgoing-arc color. Incoming opposite-color counts of this vertex color
    sum to exactly one in each direction, equal to the line-cut counts. -/
theorem separated_descent [DecidableEq α]
    (vs : List α) (A B C D : α → Nat)
    (hin : ∀ v ∈ vs, 2 ≤ A v+B v)
    (hout : ∀ v ∈ vs, 1 ≤ C v+D v)
    (hAD : sumBy vs (fun v => A v*D v)=1)
    (hBC : sumBy vs (fun v => B v*C v)=1)
    (hsep : ∀ v ∈ vs, A v*D v=0 ∨ B v*C v=0) :
    ∃ color : α → Bool,
      (∀ v ∈ vs, if color v then D v=0 else C v=0) ∧
      sumBy vs (fun v => if color v then 0 else A v)=1 ∧
      sumBy vs (fun v => if color v then B v else 0)=1 := by
  let color := fun v => decide (0<C v)
  have hl (v : α) (hv : v ∈ vs) :=
    local_separated (A v) (B v) (C v) (D v)
      (hin v hv) (hout v hv)
      (by rw [← hAD]; exact mem_le_sumBy vs (fun w => A w*D w) v hv)
      (by rw [← hBC]; exact mem_le_sumBy vs (fun w => B w*C w) v hv)
      (hsep v hv)
  have hlocal (v : α) (hv : v ∈ vs) :
      (if color v then D v=0 else C v=0) ∧
      (if color v then 0 else A v)=A v*D v ∧
      (if color v then B v else 0)=B v*C v := by
    rcases hl v hv with ⟨hd,had,hb⟩ | ⟨hc,ha,hbc⟩
    · have hc : 0<C v := by have hh := hout v hv; omega
      simp [color,hc,hd,had]
      exact hb
    · simp [color,hc,hbc]
      exact ha
  refine ⟨color,fun v hv => (hlocal v hv).1,?_,?_⟩
  · rw [sumBy_congr vs _ _ (fun v hv => (hlocal v hv).2.1),hAD]
  · rw [sumBy_congr vs _ _ (fun v hv => (hlocal v hv).2.2),hBC]

/-- Global cut has either separated crossing rows or a single mixed row
    with exactly one red/blue incoming and outgoing incidence. -/
theorem cut_dichotomy [DecidableEq α]
    (vs : List α) (A B C D : α → Nat)
    (hAD : sumBy vs (fun v => A v*D v)=1)
    (hBC : sumBy vs (fun v => B v*C v)=1) :
    (∀ v ∈ vs, A v*D v=0 ∨ B v*C v=0) ∨
    ∃ p ∈ vs, A p=1 ∧ B p=1 ∧ C p=1 ∧ D p=1 ∧
      ∀ q ∈ vs, q≠p → A q*D q=0 ∧ B q*C q=0 := by
  obtain ⟨p,hp,hp1⟩ := exists_eq_one vs (fun v => A v*D v) hAD
  obtain ⟨q,hq,hq1⟩ := exists_eq_one vs (fun v => B v*C v) hBC
  by_cases he : p=q
  · subst q
    obtain ⟨ha,hd⟩ := mul_one_components _ _ hp1
    obtain ⟨hb,hc⟩ := mul_one_components _ _ hq1
    exact Or.inr ⟨p,hp,ha,hb,hc,hd,fun v hv hn =>
      ⟨all_other_zero vs _ p hp hp1 hAD v hv hn,
       all_other_zero vs _ p hp hq1 hBC v hv hn⟩⟩
  · apply Or.inl
    intro v hv
    by_cases hvp : v=p
    · subst v
      exact Or.inr (all_other_zero vs _ q hq hq1 hBC p hp he)
    · exact Or.inl (all_other_zero vs _ p hp hp1 hAD v hv hvp)


structure Arc where
  tail : Nat
  head : Nat
  red : Bool

def incoming (E : List Arc) (v : Nat) (col : Bool) : Nat :=
  (E.filter fun e => e.head == v && e.red == col).length

def outgoing (E : List Arc) (v : Nat) (col : Bool) : Nat :=
  (E.filter fun e => e.tail == v && e.red == col).length

def crossing (E : List Arc) (color : Nat → Bool) (c d : Bool) : Nat :=
  (E.filter fun e => color e.tail == c && color e.head == d).length

theorem mixed_color (E : List Arc) (p : Nat) (base : Nat → Bool) (col : Bool)
    (ht : ∀ e ∈ E, e.tail ≠ p → base e.tail=e.red)
    (hh : ∀ e ∈ E, e.head ≠ p → base e.head=e.red)
    (hloop : ∀ e ∈ E, e.tail=p → e.head=p → e.red=col)
    (hin : incoming E p (!col)=1)
    (hout : outgoing E p (!col)=1) :
    ∃ color : Nat → Bool,
      crossing E color col (!col)=1 ∧ crossing E color (!col) col=1 := by
  let color := fun v => if v=p then col else base v
  have h1 :
      (E.filter fun e => color e.tail == col && color e.head == (!col)) =
      (E.filter fun e => e.tail == p && e.red == (!col)) := by
    apply List.filter_congr
    intro e he
    by_cases htp : e.tail=p
    · by_cases hhp : e.head=p
      · have hc := hloop e he htp hhp
        cases col <;> simp [color,htp,hhp,hc]
      · have hc := hh e he hhp
        cases col <;> simp [color,htp,hhp,hc]
    · by_cases hhp : e.head=p
      · have hc := ht e he htp
        cases col <;> simp [color,htp,hhp,hc]
      · have htc := ht e he htp
        have hhc := hh e he hhp
        cases col <;> cases e.red <;> simp [color,htp,hhp,htc,hhc]
  have h2 :
      (E.filter fun e => color e.tail == (!col) && color e.head == col) =
      (E.filter fun e => e.head == p && e.red == (!col)) := by
    apply List.filter_congr
    intro e he
    by_cases htp : e.tail=p
    · by_cases hhp : e.head=p
      · have hc := hloop e he htp hhp
        cases col <;> simp [color,htp,hhp,hc]
      · have hc := hh e he hhp
        cases col <;> simp [color,htp,hhp,hc]
    · by_cases hhp : e.head=p
      · have hc := ht e he htp
        cases col <;> simp [color,htp,hhp,hc]
      · have htc := ht e he htp
        have hhc := hh e he hhp
        cases col <;> cases e.red <;> simp [color,htp,hhp,htc,hhc]
  refine ⟨color,?_,?_⟩
  · unfold crossing
    rw [h1]
    exact hout
  · unfold crossing
    rw [h2]
    exact hin

/-- Same-row case: each color has one incoming and one outgoing incidence
    at p, and outside p incidences are monochromatic. With at most a
    single loop color at p, one vertex coloring has the exact cut. -/
theorem mixed_descent (E : List Arc) (p : Nat) (base : Nat → Bool)
    (ht : ∀ e ∈ E, e.tail ≠ p → base e.tail=e.red)
    (hh : ∀ e ∈ E, e.head ≠ p → base e.head=e.red)
    (hloop : ∀ e ∈ E, ∀ f ∈ E, e.tail=p → e.head=p →
      f.tail=p → f.head=p → e.red=f.red)
    (hinR : incoming E p true=1) (hinB : incoming E p false=1)
    (houtR : outgoing E p true=1) (houtB : outgoing E p false=1) :
    ∃ color : Nat → Bool,
      crossing E color true false=1 ∧ crossing E color false true=1 := by
  classical
  by_cases hb : ∃ e ∈ E, e.tail=p ∧ e.head=p ∧ e.red=false
  · obtain ⟨e,he,het,heh,heb⟩ := hb
    have hblue : ∀ f ∈ E, f.tail=p → f.head=p → f.red=false := by
      intro f hf hft hfh
      rw [hloop f hf e he hft hfh het heh,heb]
    obtain ⟨color,h1,h2⟩ := mixed_color E p base false ht hh hblue hinR houtR
    exact ⟨color,h2,h1⟩
  · have hred : ∀ e ∈ E, e.tail=p → e.head=p → e.red=true := by
      intro e he het heh
      cases h : e.red
      · exact False.elim (hb ⟨e,he,het,heh,h⟩)
      · rfl
    exact mixed_color E p base true ht hh hred hinB houtB


theorem incoming_positive (E : List Arc) (e : Arc) (he : e ∈ E) :
    0 < incoming E e.head e.red := by
  unfold incoming
  apply List.length_pos_iff.mpr
  apply List.ne_nil_of_mem (a:=e)
  exact List.mem_filter.mpr ⟨he,by simp⟩

theorem outgoing_positive (E : List Arc) (e : Arc) (he : e ∈ E) :
    0 < outgoing E e.tail e.red := by
  unfold outgoing
  apply List.length_pos_iff.mpr
  apply List.ne_nil_of_mem (a:=e)
  exact List.mem_filter.mpr ⟨he,by simp⟩

theorem crossing_from_sum
    (E : List Arc) (vs : List Nat) (color : Nat → Bool) (col : Bool)
    (hv : ∀ e ∈ E, e.head ∈ vs)
    (ht : ∀ e ∈ E, color e.tail=e.red)
    (hs : sumBy vs (fun v => if color v = !col then incoming E v col else 0)=1) :
    crossing E color col (!col)=1 := by
  let f := fun v => if color v = !col then incoming E v col else 0
  obtain ⟨p,hp,hp1⟩ := exists_eq_one vs f hs
  have hpc : color p = !col := by
    by_cases h : color p = !col
    · exact h
    · simp [f,h] at hp1
  have hpin : incoming E p col=1 := by simpa [f,hpc] using hp1
  have hf :
      (E.filter fun e => color e.tail == col && color e.head == (!col)) =
      (E.filter fun e => e.head == p && e.red == col) := by
    apply List.filter_congr
    intro e he
    apply Bool.eq_iff_iff.mpr
    simp only [Bool.and_eq_true,beq_iff_eq]
    constructor
    · intro ⟨htc,hhc⟩
      have her : e.red=col := (ht e he).symm.trans htc
      have hp' : e.head=p := by
        by_cases hh : e.head=p
        · exact hh
        · have hz := all_other_zero vs f p hp hp1 hs e.head (hv e he) hh
          have hpos := incoming_positive E e he
          rw [her] at hpos
          simp [f,hhc] at hz
          omega
      exact ⟨hp',her⟩
    · intro ⟨hp',her⟩
      exact ⟨(ht e he).trans her,by rw [hp',hpc]⟩
  unfold crossing
  rw [hf]
  exact hpin

/-- Full incoming-degree branch of the line-graph cut descent, at the
    level of explicit filtered edge lists. Line-cut counts are incidence
    products; the output is actual crossing-edge counts on the base graph. -/
theorem line_graph_cut_descends
    (E : List Arc) (vs : List Nat)
    (hend : ∀ e ∈ E, e.tail ∈ vs ∧ e.head ∈ vs)
    (hloop : ∀ p, ∀ e ∈ E, ∀ f ∈ E, e.tail=p → e.head=p →
      f.tail=p → f.head=p → e.red=f.red)
    (hin : ∀ v ∈ vs, 2 ≤ incoming E v true + incoming E v false)
    (hout : ∀ v ∈ vs, 1 ≤ outgoing E v true + outgoing E v false)
    (hAD : sumBy vs (fun v => incoming E v true * outgoing E v false)=1)
    (hBC : sumBy vs (fun v => incoming E v false * outgoing E v true)=1) :
    ∃ color : Nat → Bool,
      crossing E color true false=1 ∧ crossing E color false true=1 := by
  let A := fun v => incoming E v true
  let B := fun v => incoming E v false
  let C := fun v => outgoing E v true
  let D := fun v => outgoing E v false
  rcases cut_dichotomy vs A B C D hAD hBC with hsep | ⟨p,hp,ha,hb,hc,hd,hmix⟩
  · obtain ⟨color,hcolor,hsR,hsB⟩ :=
      separated_descent vs A B C D hin hout hAD hBC hsep
    have htt : ∀ e ∈ E, color e.tail=e.red := by
      intro e he
      have hm := hcolor e.tail (hend e he).1
      have hpos := outgoing_positive E e he
      cases hcol : color e.tail <;> cases hec : e.red <;>
        simp [hcol,hec,C,D] at hm hpos ⊢ <;> omega
    have hsr : sumBy vs (fun v => if color v = !true then incoming E v true else 0)=1 := by
      rw [← hsR]
      apply sumBy_congr
      intro v hv
      cases h : color v <;> simp [h,A]
    have hsb : sumBy vs (fun v => if color v = !false then incoming E v false else 0)=1 := by
      rw [← hsB]
      apply sumBy_congr
      intro v hv
      cases h : color v <;> simp [h,B]
    exact ⟨color,
      crossing_from_sum E vs color true (fun e he => (hend e he).2) htt hsr,
      crossing_from_sum E vs color false (fun e he => (hend e he).2) htt hsb⟩
  · let base := fun v => decide (0<C v)
    have hmono (v : Nat) (hv : v ∈ vs) (hn : v≠p) :
        (B v=0 ∧ D v=0) ∨ (A v=0 ∧ C v=0) :=
      local_zero _ _ _ _ (by have h := hin v hv; change 2 ≤ A v + B v at h; omega)
        (hout v hv) (hmix v hv hn).1 (hmix v hv hn).2
    have htt : ∀ e ∈ E, e.tail≠p → base e.tail=e.red := by
      intro e he hn
      have hv := (hend e he).1
      have hpos := outgoing_positive E e he
      rcases hmono e.tail hv hn with ⟨hb0,hd0⟩ | ⟨ha0,hc0⟩
      · have hC : 0<C e.tail := by have h := hout e.tail hv; change 1 ≤ C e.tail + D e.tail at h; omega
        cases hec : e.red
        · rw [hec] at hpos
          change 0 < D e.tail at hpos
          omega
        · simp [base,hC]
      · cases hec : e.red
        · simp [base,hc0]
        · rw [hec] at hpos
          change 0 < C e.tail at hpos
          omega
    have hhh : ∀ e ∈ E, e.head≠p → base e.head=e.red := by
      intro e he hn
      have hv := (hend e he).2
      have hpos := incoming_positive E e he
      rcases hmono e.head hv hn with ⟨hb0,hd0⟩ | ⟨ha0,hc0⟩
      · have hC : 0<C e.head := by have h := hout e.head hv; change 1 ≤ C e.head + D e.head at h; omega
        cases hec : e.red
        · rw [hec] at hpos
          change 0 < B e.head at hpos
          omega
        · simp [base,hC]
      · cases hec : e.red
        · simp [base,hc0]
        · rw [hec] at hpos
          change 0 < A e.head at hpos
          omega
    exact mixed_descent E p base htt hhh (hloop p) ha hb hc hd


def reverseArc (e : Arc) : Arc := ⟨e.head,e.tail,e.red⟩

theorem incoming_reverse (E : List Arc) (v : Nat) (col : Bool) :
    incoming (E.map reverseArc) v col = outgoing E v col := by
  simp [incoming,outgoing,List.filter_map,Function.comp_def,reverseArc]

theorem outgoing_reverse (E : List Arc) (v : Nat) (col : Bool) :
    outgoing (E.map reverseArc) v col = incoming E v col := by
  simp [incoming,outgoing,List.filter_map,Function.comp_def,reverseArc]

theorem crossing_reverse (E : List Arc) (color : Nat → Bool) (c d : Bool) :
    crossing (E.map reverseArc) color c d = crossing E color d c := by
  simp [crossing,List.filter_map,Function.comp_def,reverseArc,Bool.and_comm]

theorem line_graph_cut_descends_either_degree
    (E : List Arc) (vs : List Nat)
    (hend : ∀ e ∈ E, e.tail ∈ vs ∧ e.head ∈ vs)
    (hloop : ∀ p, ∀ e ∈ E, ∀ f ∈ E, e.tail=p → e.head=p →
      f.tail=p → f.head=p → e.red=f.red)
    (hdeg : ((∀ v ∈ vs, 2 ≤ incoming E v true + incoming E v false) ∧
      (∀ v ∈ vs, 1 ≤ outgoing E v true + outgoing E v false)) ∨
      ((∀ v ∈ vs, 1 ≤ incoming E v true + incoming E v false) ∧
      (∀ v ∈ vs, 2 ≤ outgoing E v true + outgoing E v false)))
    (hAD : sumBy vs (fun v => incoming E v true * outgoing E v false)=1)
    (hBC : sumBy vs (fun v => incoming E v false * outgoing E v true)=1) :
    ∃ color : Nat → Bool,
      crossing E color true false=1 ∧ crossing E color false true=1 := by
  rcases hdeg with ⟨hin,hout⟩ | ⟨hin,hout⟩
  · exact line_graph_cut_descends E vs hend hloop hin hout hAD hBC
  · have hre : ∀ e ∈ E.map reverseArc, e.tail∈vs ∧ e.head∈vs := by
      intro e he
      obtain ⟨f,hf,rfl⟩ := List.mem_map.mp he
      exact ⟨(hend f hf).2,(hend f hf).1⟩
    have hrl : ∀ p, ∀ e ∈ E.map reverseArc, ∀ f ∈ E.map reverseArc,
        e.tail=p → e.head=p → f.tail=p → f.head=p → e.red=f.red := by
      intro p e he f hf het heh hft hfh
      obtain ⟨g,hg,rfl⟩ := List.mem_map.mp he
      obtain ⟨h,hh,rfl⟩ := List.mem_map.mp hf
      exact hloop p g hg h hh heh het hfh hft
    have hri : ∀ v ∈ vs, 2 ≤ incoming (E.map reverseArc) v true +
        incoming (E.map reverseArc) v false := by
      simpa only [incoming_reverse] using hout
    have hro : ∀ v ∈ vs, 1 ≤ outgoing (E.map reverseArc) v true +
        outgoing (E.map reverseArc) v false := by
      simpa only [outgoing_reverse] using hin
    have hrAD : sumBy vs (fun v => incoming (E.map reverseArc) v true *
        outgoing (E.map reverseArc) v false)=1 := by
      simpa only [incoming_reverse,outgoing_reverse,Nat.mul_comm] using hBC
    have hrBC : sumBy vs (fun v => incoming (E.map reverseArc) v false *
        outgoing (E.map reverseArc) v true)=1 := by
      simpa only [incoming_reverse,outgoing_reverse,Nat.mul_comm] using hAD
    obtain ⟨color,h1,h2⟩ :=
      line_graph_cut_descends (E.map reverseArc) vs hre hrl hri hro hrAD hrBC
    exact ⟨color,by simpa only [crossing_reverse] using h2,
      by simpa only [crossing_reverse] using h1⟩

/-- Enumerate the directed line-graph arcs of the selected ordered colors,
    by their unique intermediate vertex. For a nodup full vertex list
    this is exactly the complete list of the corresponding transitions. -/
def lineCrossingPairs (E : List Arc) (vs : List Nat) (c d : Bool) :
    List (Arc × Arc) :=
  vs.flatMap fun v =>
    (E.filter fun e => e.head == v && e.red == c).flatMap fun e =>
      (E.filter fun f => f.tail == v && f.red == d).map fun f => (e,f)

theorem pair_count (xs : List α) (ys : List β) :
    (xs.flatMap fun a => ys.map fun b => (a,b)).length = xs.length * ys.length := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    simp only [List.flatMap_cons,List.length_append,List.length_map,List.length_cons]
    rw [ih,Nat.add_mul]
    simp [Nat.add_comm]

theorem line_crossing_pairs_count (E : List Arc) (vs : List Nat) (c d : Bool) :
    (lineCrossingPairs E vs c d).length =
      sumBy vs (fun v => incoming E v c * outgoing E v d) := by
  induction vs with
  | nil => rfl
  | cons v t ih =>
    unfold lineCrossingPairs at *
    simp only [List.flatMap_cons,List.length_append,sumBy,List.map_cons,List.sum_cons]
    rw [pair_count,ih]
    rfl

theorem actual_line_graph_cut_descends
    (E : List Arc) (vs : List Nat)
    (hend : ∀ e ∈ E, e.tail ∈ vs ∧ e.head ∈ vs)
    (hloop : ∀ p, ∀ e ∈ E, ∀ f ∈ E, e.tail=p → e.head=p →
      f.tail=p → f.head=p → e.red=f.red)
    (hdeg : ((∀ v ∈ vs, 2 ≤ incoming E v true + incoming E v false) ∧
      (∀ v ∈ vs, 1 ≤ outgoing E v true + outgoing E v false)) ∨
      ((∀ v ∈ vs, 1 ≤ incoming E v true + incoming E v false) ∧
      (∀ v ∈ vs, 2 ≤ outgoing E v true + outgoing E v false)))
    (h1 : (lineCrossingPairs E vs true false).length=1)
    (h2 : (lineCrossingPairs E vs false true).length=1) :
    ∃ color : Nat → Bool,
      crossing E color true false=1 ∧ crossing E color false true=1 := by
  rw [line_crossing_pairs_count] at h1 h2
  exact line_graph_cut_descends_either_degree E vs hend hloop hdeg h1 h2

#print axioms actual_line_graph_cut_descends
#print axioms line_crossing_pairs_count
#print axioms line_graph_cut_descends
#print axioms mixed_descent
#print axioms separated_descent
#print axioms cut_dichotomy
end LineGraphCut
