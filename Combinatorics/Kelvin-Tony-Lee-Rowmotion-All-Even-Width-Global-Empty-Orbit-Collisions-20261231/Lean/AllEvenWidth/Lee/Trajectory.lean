import Lee.Transitions
import Lee.OrbitCore
namespace Lee
open Function
set_option linter.unusedSimpArgs false

def trI (r : ℕ) := (List.range (2*r-1)).map (initRamp r)
def trIs (r b : ℕ) := (List.range (b-r+1)).map (Ishift r)
def trII (r b h : ℕ) := (List.range (r-h)).map (II r b)
def trIII (r b h : ℕ) := (List.range (r-1)).map (IIIramp r b h)
def trIIIs (r b h : ℕ) := (List.range (b-3*r+1+h)).map (IIIshift r b h)
def trIV (r b h : ℕ) := (List.range (r-1+h)).map (IV r b h)
def trV (r b h : ℕ) := (List.range r).map (V r b h)
def trVI (r b h : ℕ) := (List.range (r-1)).map (VIramp r b h)
def trVIs (r b h : ℕ) := (List.range (b-r+1-h)).map (VIshift r b h)
def trVII (r b h : ℕ) := (List.range r).map (VII r b h)

def trace (r b h : ℕ) : List State :=
  trI r ++ trIs r b ++ trII r b h ++ trIII r b h ++ trIIIs r b h ++
  trIV r b h ++ trV r b h ++ trVI r b h ++ trVIs r b h ++ trVII r b h

abbrev F (r b h : ℕ) := row (2*r) (cap r b h)

theorem segment_I (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (initRamp r 0) (Ishift r 0) (trI r) := by
  unfold trI
  apply of_steps _ _ _ _ (by omega)
  · intro j hj; exact I_ramp r b h j hr hb hh (by omega)
  · rw [F,I_ramp _ _ _ _ hr hb hh (by omega),show 2*r-1-1+1=2*r-1 by omega,I_begin]

theorem segment_Is (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (Ishift r 0) (II r b 0) (trIs r b) := by
  unfold trIs
  apply of_steps _ _ _ _ (by omega)
  · intro j hj; exact Ishift_step r b h j hr hb hh (by omega)
  · rw [F,Ishift_step _ _ _ _ hr hb hh (by omega),show b-r+1-1+1=b-r+1 by omega,I_end _ _ hr hb]

theorem segment_II (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (II r b 0) (IIIramp r b h 0) (trII r b h) := by
  unfold trII
  apply of_steps _ _ _ _ (by omega)
  · intro j hj; exact II_step r b h j hr hb hh (by omega)
  · rw [show r-h-1=r-1-h by omega]; exact II_end r b h hr hb hh

theorem segment_III (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (IIIramp r b h 0) (IIIshift r b h 0) (trIII r b h) := by
  unfold trIII
  apply of_steps _ _ _ _ (by omega)
  · intro j hj; exact IIIramp_step r b h j hr hb hh (by omega)
  · rw [F,IIIramp_step _ _ _ _ hr hb hh (by omega),show r-1-1+1=r-1 by omega,IIIshift_begin]

theorem segment_IIIs (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (IIIshift r b h 0) (IV r b h 0) (trIIIs r b h) := by
  unfold trIIIs
  apply of_steps _ _ _ _ (by omega)
  · intro j hj; exact IIIshift_step r b h j hr hb hh (by omega)
  · rw [F,IIIshift_step _ _ _ _ hr hb hh (by omega),show b-3*r+1+h-1+1=b-3*r+1+h by omega,III_end _ _ _ hr hb hh]

theorem segment_IV (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (IV r b h 0) (V r b h 0) (trIV r b h) := by
  unfold trIV
  apply of_steps _ _ _ _ (by omega)
  · intro j hj; exact IV_step r b h j hr hb hh (by omega)
  · rw [show r-1+h-1=r-2+h by omega]; exact IV_end r b h hr hb hh

theorem segment_V (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (V r b h 0) (VIramp r b h 0) (trV r b h) := by
  unfold trV
  apply of_steps _ _ _ _ (by omega)
  · intro j hj; exact V_step r b h j hr hb hh (by omega)
  · exact V_end r b h hr hb hh

theorem segment_VI (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (VIramp r b h 0) (VIshift r b h 0) (trVI r b h) := by
  unfold trVI
  apply of_steps _ _ _ _ (by omega)
  · intro j hj; exact VIramp_step r b h j hr hb hh (by omega)
  · rw [F,VIramp_step _ _ _ _ hr hb hh (by omega),show r-1-1+1=r-1 by omega,VIshift_begin]

theorem segment_VIs (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (VIshift r b h 0) (VII r b h 0) (trVIs r b h) := by
  unfold trVIs
  apply of_steps _ _ _ _ (by omega)
  · intro j hj; exact VIshift_step r b h j hr hb hh (by omega)
  · rw [F,VIshift_step _ _ _ _ hr hb hh (by omega),show b-r+1-h-1+1=b-r+1-h by omega,VI_end _ _ _ hr hb hh]

theorem segment_VII (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (VII r b h 0) (initRamp r 0) (trVII r b h) := by
  unfold trVII
  apply of_steps _ _ _ _ (by omega)
  · intro j hj; exact VII_step r b h j hr hb hh (by omega)
  · exact VII_end r b h hr hb hh

theorem trace_segment (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    Segment (F r b h) (initRamp r 0) (initRamp r 0) (trace r b h) := by
  unfold trace
  have h1 := segment_I r b h hr hb hh
  have h2 := segment_Is r b h hr hb hh
  have h3 := segment_II r b h hr hb hh
  have h4 := segment_III r b h hr hb hh
  have h5 := segment_IIIs r b h hr hb hh
  have h6 := segment_IV r b h hr hb hh
  have h7 := segment_V r b h hr hb hh
  have h8 := segment_VI r b h hr hb hh
  have h9 := segment_VIs r b h hr hb hh
  have h10 := segment_VII r b h hr hb hh
  exact segment_append _ _ _ _ _ _
    (segment_append _ _ _ _ _ _
      (segment_append _ _ _ _ _ _
        (segment_append _ _ _ _ _ _
          (segment_append _ _ _ _ _ _
            (segment_append _ _ _ _ _ _
              (segment_append _ _ _ _ _ _
                (segment_append _ _ _ _ _ _
                  (segment_append _ _ _ _ _ _ h1 h2) h3) h4) h5) h6) h7) h8) h9) h10

#print axioms Lee.segment_I
#print axioms Lee.segment_Is
#print axioms Lee.segment_II
#print axioms Lee.segment_III
#print axioms Lee.segment_IIIs
#print axioms Lee.segment_IV
#print axioms Lee.segment_V
#print axioms Lee.segment_VI
#print axioms Lee.segment_VIs
#print axioms Lee.segment_VII
#print axioms Lee.trace_segment

end Lee
