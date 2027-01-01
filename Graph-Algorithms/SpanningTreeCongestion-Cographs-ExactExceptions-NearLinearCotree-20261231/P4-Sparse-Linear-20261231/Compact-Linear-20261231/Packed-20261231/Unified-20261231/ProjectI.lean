import InteriorKey
namespace Compact.Inside
open List Engine Jump Machine

def cost (T : Int) (t : Code) := qty (labels (view T t))

theorem offer_eq (D : Bag) (c : Cuts) :
    qty (offers c.t D) c.h = D.length - qty D (credit c+1) := by
  induction D with
  | nil => simp [offers,qty]
  | cons a t ih =>
    simp only [offers,map_cons,qty,length_cons,credit] at ih ⊢
    split <;> split <;> omega

theorem peakWhite (a b : Int) (D S : Bag) :
    peak a b D (White (qty D) (qty S)) = if a<b then qty S (a+1) else 0 := by
  apply Int.le_antisymm
  · rw [peak_le];split
    · exact ⟨nonneg _ _,fun i p _ => by
        have := anti S (a+1) i (by omega)
        unfold White;omega⟩
    · exact ⟨by omega,by intro i;omega⟩
  · obtain ⟨g,h⟩ := (peak_le a b _ D (White (qty D) (qty S))).mp (Int.le_refl _)
    split
    · have w := h (a+1) (by omega) (by omega)
      unfold White at w ⊢;omega
    · exact g

-- Four sample sites plus the reflected cut. No scan over the price range.
def sampleBand (l a b : Int) (D U : Tail) : Band :=
  if a<b then ⟨D (a+1)-White D U l,U (a+1)⟩ else ⟨0,0⟩

def sampleReg (c : Cuts) (D U : Tail) : Reg :=
  ⟨White D U c.l,White D U c.h,D c.l-D (credit c+1),U c.l,
    sampleBand c.l c.l (mid c) D U,sampleBand c.l (mid c) c.h D U⟩

theorem sample_ok (c : Cuts) (D : Bag) (U : Tail) (s : Engine.State (qty D) U)
    (d : Within c D) :
    sampleReg c (qty D) U=readReg c D (White (qty D) U) := by
  obtain ⟨S,rfl⟩ := s.1
  have h : qty D c.l = (D.length:Int) := by
    obtain ⟨j,k⟩ := full_count D
    have := count_bound D c.l
    by_cases h : j ≤ c.l
    · rw [low_eq d j h] at k;exact k
    · have := anti D c.l j (by omega);omega
  have e (i j : Int) : sampleBand c.l i j (qty D) (qty S) =
      bandAt i j D (White (qty D) (qty S)) c.l := by
    simp only [sampleBand,bandAt,peakWhite];split <;> rfl
  simp only [sampleReg,readReg,e,offer_eq]
  congr 1 <;> (try unfold White) <;> omega

theorem rebase (T : Int) (t : Code) (f u : Tail) (p : Real f) (r : Red (cost T t) f u) :
    Engine.State (cost T t) u ∧ (want T t f ↔ want T t (White (cost T t) u)) := by
  obtain ⟨R,rfl⟩ := p
  obtain ⟨V,h⟩ := scan_exists R (labels (view T t))
  have eq : u = qty V := unique_red r (scan_red h)
  subst u
  obtain ⟨W,w⟩ := split_scan h
  unfold cost at *
  refine ⟨⟨⟨V,rfl⟩,W,w⟩,?_⟩
  rw [w,asBag,asBag]
  unfold someRoute
  refine exists_congr fun i => exists_congr fun z => and_congr_right fun a => ?_
  apply path_normalize z.2 _ _ false (U:=V)
  · rw [(route_costs a).1];exact r
  · rw [(route_costs a).1];exact w

end Compact.Inside
#print axioms Compact.Inside.sample_ok
#print axioms Compact.Inside.rebase
