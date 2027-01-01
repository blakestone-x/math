import ExactLinearCoefficient
namespace GraphicCarry
open Classical
variable {ι:Type*}
def encodeVec (p:ℕ) : ℕ→(ι→ℕ)→List (ι→ℕ)
  | 0,_=>[]
  | L+1,d=>(fun i=>d i%p)::encodeVec p L (fun i=>d i/p)
theorem encodeVec_length (p L:ℕ) (d:ι→ℕ) :
    (encodeVec p L d).length=L := by
  induction L generalizing d with
  | zero=>rfl
  | succ L ih=>simp [encodeVec,ih]
theorem encodeVec_digits {p:ℕ} (hp:0<p) (L:ℕ) (d:ι→ℕ) :
    ∀ z∈encodeVec p L d,∀ i,z i<p := by
  induction L generalizing d with
  | zero=>simp [encodeVec]
  | succ L ih=>
    intro z hz i
    rcases List.mem_cons.mp hz with rfl|hz
    · exact Nat.mod_lt _ hp
    · exact ih _ z hz i
theorem encodeVec_value {p:ℕ} (hp:0<p) (L:ℕ) (d:ι→ℕ) (hd:∀ i,d i<p^L) :
    vectorValue p (encodeVec p L d)=d := by
  induction L generalizing d with
  | zero=>
    funext i
    have H:=hd i
    simp [encodeVec,vectorValue,atCoord,value]
    simp at H
    omega
  | succ L ih=>
    have hdiv:∀ i,d i/p<p^L := by
      intro i
      apply (Nat.div_lt_iff_lt_mul hp).mpr
      simpa [pow_succ] using hd i
    funext i
    have H:=congrFun (ih _ hdiv) i
    simp only [vectorValue,encodeVec,atCoord,List.map_cons,value] at *
    rw [H,Nat.mod_add_div]
theorem valueOfDigits_length_bound {p q:ℕ} {A:List (ι→ℕ)} (hp:2≤p)
    (hA:∀ a∈A,∀ i,a i≤q*(p-1)) (i:ι) :
    vectorValue p A i≤q*(p^A.length-1) := by
  unfold vectorValue
  rw [←show (atCoord i A).length=A.length by simp [atCoord]]
  apply value_le_digit_bound hp
  intro x hx
  obtain ⟨a,ha,rfl⟩:=List.mem_map.mp hx
  exact hA a ha i
end GraphicCarry

#print axioms GraphicCarry.encodeVec
#print axioms GraphicCarry.encodeVec_length
#print axioms GraphicCarry.encodeVec_digits
#print axioms GraphicCarry.encodeVec_value
#print axioms GraphicCarry.valueOfDigits_length_bound
