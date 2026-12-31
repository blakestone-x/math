import WeightedRows
open scoped BigOperators
namespace WeightedRows
variable {ι : Type*} [DecidableEq ι]
noncomputable def dataEven3 (q : ℝ) : ℝ × ℝ := ((q^3 * (q + 1)^2 * (q^4 - q^2 + 1) * 1/2:ℝ),((q^3 * (-q^3 + 2 * q + 1) * 1/2) * (1):ℝ))
noncomputable def dataEven4 (q : ℝ) : ℝ × ℝ := ((q^3 * (q^3 + 1)^2 * 1/2:ℝ),((q^3 * (q^3 + 1) * 1/2) * (1):ℝ))
noncomputable def dataEven5 (q : ℝ) : ℝ × ℝ := ((q^3 * (q^3 - 1)^2 * 1/2:ℝ),((q^3 * (-q^3 + 1) * 1/2) * (1):ℝ))
noncomputable def dataEven7 (q : ℝ) : ℝ × ℝ := ((q^7 * (q^4 - q^2 + 1):ℝ),((q^7) * (1):ℝ))
noncomputable def dataEven8 (q : ℝ) : ℝ × ℝ := ((q^12:ℝ),((0):ℝ))
noncomputable def dataEven9 (q : ℝ) : ℝ × ℝ := (((q + 1) * (q^2 + q + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1):ℝ),((q^4 + q + 1) * (1):ℝ))
noncomputable def dataEven10 (q : ℝ) : ℝ × ℝ := ((q^3 * (q + 1) * (q^2 - q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1):ℝ),((q^3 * (q^4 + q + 1)) * (1):ℝ))
noncomputable def dataEven11 (q : ℝ) : ℝ × ℝ := (((q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2:ℝ),(((q + 1) * (q^2 - q + 1) * (q^3 - q + 1)) * (1):ℝ))
noncomputable def dataEven12 (q : ℝ) : ℝ × ℝ := ((q * (q^4 - q^2 + 1) * (q + 1)^2 * (q^2 - q + 1)^2:ℝ),((q * (q + 1) * (q^2 - q + 1) * (q^3 - q^2 + 1)) * (1):ℝ))
noncomputable def dataEven13 (q : ℝ) : ℝ × ℝ := ((q^3 * (q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2:ℝ),((-q^3 * (q - 1) * (q + 1) * (q^2 - q + 1)) * (1):ℝ))
noncomputable def dataEven14 (q : ℝ) : ℝ × ℝ := (((q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2:ℝ),(((q + 1) * (q^2 - q + 1) * (q^4 + 1)) * (1):ℝ))
noncomputable def dataEven15 (q : ℝ) : ℝ × ℝ := ((q * (q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2:ℝ),((q * (q + 1) * (q^2 - q + 1)) * (1):ℝ))
noncomputable def dataEven16 (q : ℝ) : ℝ × ℝ := (((q^2 + q + 1) * (q^4 - q^2 + 1) * (q + 1)^2 * (q^2 - q + 1)^2:ℝ),(((q + 1) * (q^2 - q + 1) * (q^4 + q + 1)) * (1):ℝ))
noncomputable def dataEven17 (q : ℝ) : ℝ × ℝ := (((q - 1) * (q^2 + q + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1):ℝ),((-q^4 + q - 1) * (1):ℝ))
noncomputable def dataEven18 (q : ℝ) : ℝ × ℝ := ((q^3 * (q - 1) * (q^2 - q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1):ℝ),((-q^3 * (q^4 - q + 1)) * (1):ℝ))
noncomputable def dataEven19 (q : ℝ) : ℝ × ℝ := (((q - 1) * (q + 1) * (q^2 + q + 1) * (q^2 - q + 1)^2 * (q^4 - q^2 + 1):ℝ),((-q^7 - q^3 + q - 1) * (1):ℝ))
noncomputable def dataEven20 (q : ℝ) : ℝ × ℝ := (((q - 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2:ℝ),((-(q - 1) * (q^2 + q + 1) * (q^3 - q - 1)) * (1):ℝ))
noncomputable def dataEven21 (q : ℝ) : ℝ × ℝ := ((q * (q^4 - q^2 + 1) * (q - 1)^2 * (q^2 + q + 1)^2:ℝ),((q * (q - 1) * (q^2 + q + 1) * (q^3 + q^2 - 1)) * (1):ℝ))
noncomputable def dataEven22 (q : ℝ) : ℝ × ℝ := ((q^3 * (q - 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2:ℝ),((q^3 * (q - 1) * (q + 1) * (q^2 + q + 1)) * (1):ℝ))
noncomputable def dataEven23 (q : ℝ) : ℝ × ℝ := (((q - 1) * (q^2 - q + 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2:ℝ),(((q - 1) * (q^2 + q + 1) * (q^4 + 1)) * (1):ℝ))
noncomputable def dataEven24 (q : ℝ) : ℝ × ℝ := ((q * (q - 1) * (q^2 - q + 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2:ℝ),((q * (q - 1) * (q^2 + q + 1)) * (1):ℝ))
noncomputable def dataEven25 (q : ℝ) : ℝ × ℝ := (((q - 1) * (q + 1) * (q^2 + q + 1)^2 * (q^2 - q + 1) * (q^4 - q^2 + 1):ℝ),((q^7 + q^3 - q - 1) * (1):ℝ))
noncomputable def dataEven26 (q : ℝ) : ℝ × ℝ := (((q - 1)^2 * (q + 1)^2 * (q^2 - q + 1)^2 * (q^4 - q^2 + 1):ℝ),((-(q - 1) * (q + 1) * (q^2 - q + 1) * (2 * q^3 - q^2 - q + 1)) * (1):ℝ))
noncomputable def dataEven27 (q : ℝ) : ℝ × ℝ := (((q - 1)^2 * (q + 1)^2 * (q^2 + q + 1)^2 * (q^4 - q^2 + 1):ℝ),(((q - 1) * (q + 1) * (q^2 + q + 1) * (2 * q^3 + q^2 - q - 1)) * (1):ℝ))
noncomputable def dataEven28 (q : ℝ) : ℝ × ℝ := (((q - 1)^2 * (q + 1)^2 * (q^2 + q + 1)^2 * (q^2 - q + 1)^2:ℝ),((-q^6 + 1) * (1):ℝ))
noncomputable def dataEven29 (q : ℝ) : ℝ × ℝ := (((q^2 - q + 1) * (q^4 - q^2 + 1) * (q - 1)^2 * (q^2 + q + 1)^2:ℝ),((-(q - 1) * (q^2 + q + 1) * (q^4 - q + 1)) * (1):ℝ))
noncomputable def highEvenRows (q : ℝ) : List (ℝ×ℝ) := [
  dataEven3 q,
  dataEven4 q,
  dataEven5 q,
  dataEven7 q,
  dataEven8 q,
  dataEven9 q,
  dataEven10 q,
  dataEven11 q,
  dataEven12 q,
  dataEven13 q,
  dataEven14 q,
  dataEven15 q,
  dataEven16 q,
  dataEven17 q,
  dataEven18 q,
  dataEven19 q,
  dataEven20 q,
  dataEven21 q,
  dataEven22 q,
  dataEven23 q,
  dataEven24 q,
  dataEven25 q,
  dataEven26 q,
  dataEven27 q,
  dataEven28 q,
  dataEven29 q]
theorem highEvenAll (q : ℝ) (hq : 2≤q) (p : ℝ×ℝ) (hp : p∈highEvenRows q) : HighGood (SEven q) p.1 p.2 := by
  simp only [highEvenRows,List.mem_cons,List.not_mem_nil,or_false] at hp
  rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact highEven3 q hq
  · exact highEven4 q hq
  · exact highEven5 q hq
  · exact highEven7 q hq
  · exact highEven8 q hq
  · exact highEven9 q hq
  · exact highEven10 q hq
  · exact highEven11 q hq
  · exact highEven12 q hq
  · exact highEven13 q hq
  · exact highEven14 q hq
  · exact highEven15 q hq
  · exact highEven16 q hq
  · exact highEven17 q hq
  · exact highEven18 q hq
  · exact highEven19 q hq
  · exact highEven20 q hq
  · exact highEven21 q hq
  · exact highEven22 q hq
  · exact highEven23 q hq
  · exact highEven24 q hq
  · exact highEven25 q hq
  · exact highEven26 q hq
  · exact highEven27 q hq
  · exact highEven28 q hq
  · exact highEven29 q hq
noncomputable def dataOdd3 (q : ℝ) : ℝ × ℝ := ((q^3 * (q + 1)^2 * (q^4 - q^2 + 1) * 1/2:ℝ),((q^3 * (-q^3 + 2 * q + 1) * 1/2) * (1):ℝ))
noncomputable def dataOdd4 (q : ℝ) : ℝ × ℝ := ((q^3 * (q^3 + 1)^2 * 1/2:ℝ),((q^3 * (q^3 + 1) * 1/2) * (1):ℝ))
noncomputable def dataOdd5 (q : ℝ) : ℝ × ℝ := ((q^3 * (q^3 - 1)^2 * 1/2:ℝ),((q^3 * (-q^3 + 1) * 1/2) * (1):ℝ))
noncomputable def dataOdd6 (q : ℝ) : ℝ × ℝ := ((q^3 * (q - 1)^2 * (q^4 - q^2 + 1) * 1/2:ℝ),((q^3 * (q^3 - 2 * q + 1) * 1/2) * (1):ℝ))
noncomputable def dataOdd7 (q : ℝ) : ℝ × ℝ := ((q^11 - q^9 + q^7:ℝ),((q^7) * (1):ℝ))
noncomputable def dataOdd8 (q : ℝ) : ℝ × ℝ := ((q^12:ℝ),((0):ℝ))
noncomputable def dataOdd9 (q : ℝ) : ℝ × ℝ := ((q^8 + q^4 + 1:ℝ),((q^4 + 1) * (1):ℝ))
noncomputable def dataOdd10 (q : ℝ) : ℝ × ℝ := ((q^9 + q^5 + q:ℝ),((q) * (1):ℝ))
noncomputable def dataOdd11 (q : ℝ) : ℝ × ℝ := ((q^11 + q^7 + q^3:ℝ),((q^7 + q^3) * (1):ℝ))
noncomputable def dataOdd12 (q : ℝ) : ℝ × ℝ := ((q^12 + q^8 + q^4:ℝ),((q^4) * (1):ℝ))
noncomputable def dataOdd13 (q : ℝ) : ℝ × ℝ := (((q + 1) * (q^2 + q + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1):ℝ),((q^4 + q + 1) * (1):ℝ))
noncomputable def dataOdd14 (q : ℝ) : ℝ × ℝ := ((q^3 * (q + 1) * (q^2 - q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1):ℝ),((q^3 * (q^4 + q + 1)) * (1):ℝ))
noncomputable def dataOdd15 (q : ℝ) : ℝ × ℝ := (((q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2:ℝ),(((q + 1) * (q^2 - q + 1) * (q^3 - q + 1)) * (1):ℝ))
noncomputable def dataOdd16 (q : ℝ) : ℝ × ℝ := ((q * (q^4 - q^2 + 1) * (q + 1)^2 * (q^2 - q + 1)^2:ℝ),((q * (q + 1) * (q^2 - q + 1) * (q^3 - q^2 + 1)) * (1):ℝ))
noncomputable def dataOdd17 (q : ℝ) : ℝ × ℝ := ((q^3 * (q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2:ℝ),((-q^3 * (q - 1) * (q + 1) * (q^2 - q + 1)) * (1):ℝ))
noncomputable def dataOdd18 (q : ℝ) : ℝ × ℝ := (((q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2:ℝ),(((q + 1) * (q^2 - q + 1) * (q^4 + 1)) * (1):ℝ))
noncomputable def dataOdd19 (q : ℝ) : ℝ × ℝ := ((q * (q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2:ℝ),((q * (q + 1) * (q^2 - q + 1)) * (1):ℝ))
noncomputable def dataOdd20 (q : ℝ) : ℝ × ℝ := (((q^2 + q + 1) * (q^4 - q^2 + 1) * (q + 1)^2 * (q^2 - q + 1)^2:ℝ),(((q + 1) * (q^2 - q + 1) * (q^4 + q + 1)) * (1):ℝ))
noncomputable def dataOdd21 (q : ℝ) : ℝ × ℝ := (((q - 1) * (q^2 + q + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1):ℝ),((-q^4 + q - 1) * (1):ℝ))
noncomputable def dataOdd22 (q : ℝ) : ℝ × ℝ := ((q^3 * (q - 1) * (q^2 - q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1):ℝ),((-q^3 * (q^4 - q + 1)) * (1):ℝ))
noncomputable def dataOdd23 (q : ℝ) : ℝ × ℝ := (((q^4 - q^2 + 1) * (q^2 - q + 1)^2 * (q + 1) * (q^2 + q + 1) * (q - 1):ℝ),((-q^7 - q^3 + q - 1) * (1):ℝ))
noncomputable def dataOdd24 (q : ℝ) : ℝ × ℝ := (((q - 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2:ℝ),((-(q - 1) * (q^2 + q + 1) * (q^3 - q - 1)) * (1):ℝ))
noncomputable def dataOdd25 (q : ℝ) : ℝ × ℝ := ((q * (q^4 - q^2 + 1) * (q - 1)^2 * (q^2 + q + 1)^2:ℝ),((q * (q - 1) * (q^2 + q + 1) * (q^3 + q^2 - 1)) * (1):ℝ))
noncomputable def dataOdd26 (q : ℝ) : ℝ × ℝ := ((q^3 * (q - 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2:ℝ),((q^3 * (q - 1) * (q + 1) * (q^2 + q + 1)) * (1):ℝ))
noncomputable def dataOdd27 (q : ℝ) : ℝ × ℝ := (((q - 1) * (q^2 - q + 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2:ℝ),(((q - 1) * (q^2 + q + 1) * (q^4 + 1)) * (1):ℝ))
noncomputable def dataOdd28 (q : ℝ) : ℝ × ℝ := ((q * (q - 1) * (q^2 - q + 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2:ℝ),((q * (q - 1) * (q^2 + q + 1)) * (1):ℝ))
noncomputable def dataOdd29 (q : ℝ) : ℝ × ℝ := (((q^4 - q^2 + 1) * (q^2 + q + 1)^2 * (q - 1) * (q^2 - q + 1) * (q + 1):ℝ),((q^7 + q^3 - q - 1) * (1):ℝ))
noncomputable def dataOdd30 (q : ℝ) : ℝ × ℝ := (((q - 1)^2 * (q + 1)^2 * (q^2 - q + 1)^2 * (q^4 - q^2 + 1):ℝ),((-(q - 1) * (q + 1) * (q^2 - q + 1) * (2 * q^3 - q^2 - q + 1)) * (1):ℝ))
noncomputable def dataOdd31 (q : ℝ) : ℝ × ℝ := (((q - 1)^2 * (q + 1)^2 * (q^2 + q + 1)^2 * (q^4 - q^2 + 1):ℝ),(((q - 1) * (q + 1) * (q^2 + q + 1) * (2 * q^3 + q^2 - q - 1)) * (1):ℝ))
noncomputable def dataOdd32 (q : ℝ) : ℝ × ℝ := (((q + 1)^2 * (q - 1)^2 * (q^2 - q + 1)^2 * (q^2 + q + 1)^2:ℝ),((-q^6 + 1) * (1):ℝ))
noncomputable def dataOdd33 (q : ℝ) : ℝ × ℝ := (((q^2 - q + 1) * (q^4 - q^2 + 1) * (q - 1)^2 * (q^2 + q + 1)^2:ℝ),((-(q - 1) * (q^2 + q + 1) * (q^4 - q + 1)) * (1):ℝ))
noncomputable def highOddRows (q : ℝ) : List (ℝ×ℝ) := [
  dataOdd3 q,
  dataOdd4 q,
  dataOdd5 q,
  dataOdd6 q,
  dataOdd7 q,
  dataOdd8 q,
  dataOdd9 q,
  dataOdd10 q,
  dataOdd11 q,
  dataOdd12 q,
  dataOdd13 q,
  dataOdd14 q,
  dataOdd15 q,
  dataOdd16 q,
  dataOdd17 q,
  dataOdd18 q,
  dataOdd19 q,
  dataOdd20 q,
  dataOdd21 q,
  dataOdd22 q,
  dataOdd23 q,
  dataOdd24 q,
  dataOdd25 q,
  dataOdd26 q,
  dataOdd27 q,
  dataOdd28 q,
  dataOdd29 q,
  dataOdd30 q,
  dataOdd31 q,
  dataOdd32 q,
  dataOdd33 q]
theorem highOddAll (q : ℝ) (hq : 3≤q) (p : ℝ×ℝ) (hp : p∈highOddRows q) : HighGood (SOdd q) p.1 p.2 := by
  simp only [highOddRows,List.mem_cons,List.not_mem_nil,or_false] at hp
  rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact highOdd3 q hq
  · exact highOdd4 q hq
  · exact highOdd5 q hq
  · exact highOdd6 q hq
  · exact highOdd7 q hq
  · exact highOdd8 q hq
  · exact highOdd9 q hq
  · exact highOdd10 q hq
  · exact highOdd11 q hq
  · exact highOdd12 q hq
  · exact highOdd13 q hq
  · exact highOdd14 q hq
  · exact highOdd15 q hq
  · exact highOdd16 q hq
  · exact highOdd17 q hq
  · exact highOdd18 q hq
  · exact highOdd19 q hq
  · exact highOdd20 q hq
  · exact highOdd21 q hq
  · exact highOdd22 q hq
  · exact highOdd23 q hq
  · exact highOdd24 q hq
  · exact highOdd25 q hq
  · exact highOdd26 q hq
  · exact highOdd27 q hq
  · exact highOdd28 q hq
  · exact highOdd29 q hq
  · exact highOdd30 q hq
  · exact highOdd31 q hq
  · exact highOdd32 q hq
  · exact highOdd33 q hq
theorem high_good_positive (s t : Finset ι) (e u : ι) (c : ι → ℝ) (v : ι → ℂ)
    (he : e∈s) (ht : t⊆s) (het : e∈t) (heu : e≠u)
    (hc : ∀ i∈s, 0<c i) (hd : 0<(v e).re)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1)
    (B : ℝ) (hB : (∑ i ∈ (s.erase e).erase u,c i)≤B)
    (hgood : HighGood B (v e).re (v u).re) :
    0<(∑ i ∈ t,v i).re :=
  row_one_exception s t c v e u he ht het heu hc hd hnorm hgood.1 (le_trans hB hgood.2)
theorem triality_even_high (s t : Finset ι) (e u : ι) (c : ι → ℝ) (v : ι → ℂ)
    (he : e∈s) (ht : t⊆s) (het : e∈t) (heu : e≠u)
    (hc : ∀ i∈s, 0<c i) (hd : 0<(v e).re)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1)
    (q : ℝ) (hq : 2≤q)
    (hB : (∑ i ∈ (s.erase e).erase u,c i)≤SEven q)
    (hrow : ((v e).re,(v u).re)∈highEvenRows q) :
    0<(∑ i ∈ t,v i).re :=
  high_good_positive s t e u c v he ht het heu hc hd hnorm (SEven q) hB (highEvenAll q hq _ hrow)
theorem triality_odd_high (s t : Finset ι) (e u : ι) (c : ι → ℝ) (v : ι → ℂ)
    (he : e∈s) (ht : t⊆s) (het : e∈t) (heu : e≠u)
    (hc : ∀ i∈s, 0<c i) (hd : 0<(v e).re)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1)
    (q : ℝ) (hq : 3≤q)
    (hB : (∑ i ∈ (s.erase e).erase u,c i)≤SOdd q)
    (hrow : ((v e).re,(v u).re)∈highOddRows q) :
    0<(∑ i ∈ t,v i).re :=
  high_good_positive s t e u c v he ht het heu hc hd hnorm (SOdd q) hB (highOddAll q hq _ hrow)
theorem zip_mul_swap (a b : List ℝ) :
    List.zipWith (·*·) a b=List.zipWith (·*·) b a := by
  induction a generalizing b with
  | nil => cases b <;> rfl
  | cons a as ih =>
    cases b with
    | nil => rfl
    | cons b bs => simp [ih,mul_comm]
theorem zip_negative_swap (a b : List ℝ) :
    List.zipWith (·*·) b (a.map (min 0))=List.zipWith (fun v n => min 0 v*n) a b := by
  induction a generalizing b with
  | nil => cases b <;> rfl
  | cons a as ih =>
    cases b with
    | nil => rfl
    | cons b bs => simp [ih,mul_comm]
theorem low_table_transfer (s t : Finset ι) (e : ι) (v : ι → ℂ)
    (ht : t⊆s) (het : e∈t)
    (n : ℕ) (ty : ι → Fin n) (values counts : List ℝ)
    (hlv : values.length=n) (hlc : counts.length=n)
    (hcount : ∀ j : Fin n, (((s.erase e).filter (fun i => ty i=j)).card:ℝ)=counts[j.val]!)
    (hvalue : ∀ i ∈ s.erase e, (v i).re=values[(ty i).val]!)
    (hmargin : 0<(v e).re+(List.zipWith (fun v n => min 0 v*n) values counts).sum) :
    0<(∑ i ∈ t,v i).re := by
  apply negative_subtotal_bound s t v e ht het
  have hm : ∀ i ∈ s.erase e, min 0 (v i).re=(values.map (min 0))[(ty i).val]! := by
    intro i hi
    have hh : (ty i).val<values.length := by omega
    have hh' : (ty i).val<(values.map (min 0)).length := by simpa using hh
    rw [getElem!_pos (values.map (min 0)) (ty i).val hh',List.getElem_map,←getElem!_pos values _ hh,hvalue i hi]
  rw [Finset.sum_congr rfl hm,grouped_table_sum _ n ty _ counts (by simpa using hlv) hlc hcount,
    zip_negative_swap]
  exact hmargin

theorem triality_even_row6_large (s t : Finset ι) (e u : ι) (c : ι → ℝ) (v : ι → ℂ)
    (he : e∈s) (ht : t⊆s) (het : e∈t) (heu : e≠u)
    (hc : ∀ i∈s, 0<c i)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1)
    (q : ℝ) (hq : 3≤q)
    (hB : (∑ i ∈ (s.erase e).erase u,c i)≤SEven q)
    (hd : (v e).re=q^3*(q-1)^2*(q^4-q^2+1)/2)
    (hv : (v u).re=q^3*(q^3-2*q+1)/2) :
    0<(∑ i ∈ t,v i).re := by
  have hg : HighGood (SEven q) (v e).re (v u).re := by rw [hd,hv]; simpa [div_eq_mul_inv] using highEven6 q hq
  have hpos : 0<(v e).re := by linarith [hg.1,min_le_left (0:ℝ) (v u).re]
  exact high_good_positive s t e u c v he ht het heu hc hpos hnorm (SEven q) hB hg
theorem triality_even_low (s t : Finset ι) (e : ι) (v : ι → ℂ)
    (ht : t⊆s) (het : e∈t) (q : ℝ) (hq : 2≤q)
    (ty : ι → Fin 28)
    (hc : ∀ j : Fin 28, (((s.erase e).filter (fun i => ty i=j)).card:ℝ)=((countEven q).drop 1)[j.val]!)
    (hv : ∀ i ∈ s.erase e, (v i).re=((lowEven q).drop 1)[(ty i).val]!)
    (hd : (v e).re=q*(q^4-q^2+1)) :
    0<(∑ i ∈ t,v i).re := by
  apply low_table_transfer s t e v ht het 28 ty ((lowEven q).drop 1) ((countEven q).drop 1) (by rfl) (by rfl) hc hv
  rw [hd]
  simpa only [mul_one] using lowEvenPositive q hq
theorem triality_odd_low (s t : Finset ι) (e : ι) (v : ι → ℂ)
    (ht : t⊆s) (het : e∈t) (q : ℝ) (hq : 3≤q)
    (ty : ι → Fin 32)
    (hc : ∀ j : Fin 32, (((s.erase e).filter (fun i => ty i=j)).card:ℝ)=((countOdd q).drop 1)[j.val]!)
    (hv : ∀ i ∈ s.erase e, (v i).re=((lowOdd q).drop 1)[(ty i).val]!)
    (hd : (v e).re=q^5-q^3+q) :
    0<(∑ i ∈ t,v i).re := by
  apply low_table_transfer s t e v ht het 32 ty ((lowOdd q).drop 1) ((countOdd q).drop 1) (by rfl) (by rfl) hc hv
  rw [hd]
  simpa only [mul_one] using lowOddPositive q hq
theorem triality_even_row6_two (s t : Finset ι) (e : ι) (v : ι → ℂ)
    (ht : t⊆s) (het : e∈t)
    (ty : ι → Fin 28)
    (hc : ∀ j : Fin 28, (((s.erase e).filter (fun i => ty i=j)).card:ℝ)=((countEven 2).drop 1)[j.val]!)
    (hv : ∀ i ∈ s.erase e, (v i).re=((row6Even 2).drop 1)[(ty i).val]!)
    (hd : (v e).re=52) :
    0<(∑ i ∈ t,v i).re := by
  apply low_table_transfer s t e v ht het 28 ty ((row6Even 2).drop 1) ((countEven 2).drop 1) (by rfl) (by rfl) hc hv
  rw [hd,lowEvenRow6AtTwo]
  norm_num
theorem triality_even_high_from_counts (s t : Finset ι) (e u : ι)
    (c : ι → ℝ) (v : ι → ℂ) (he : e∈s) (ht : t⊆s) (het : e∈t) (heu : e≠u)
    (hc : ∀ i∈s, 0<c i) (hd : 0<(v e).re)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1) (q : ℝ) (hq : 2≤q)
    (ty : ι → Fin 27)
    (hcount : ∀ j : Fin 27, ((((s.erase e).erase u).filter (fun i => ty i=j)).card:ℝ)=((countEven q).drop 2)[j.val]!)
    (hcentral : ∀ i ∈ (s.erase e).erase u, c i=((centEven q).drop 2)[(ty i).val]!)
    (hrow : ((v e).re,(v u).re)∈highEvenRows q) :
    0<(∑ i ∈ t,v i).re := by
  have hg := highEvenAll q hq _ hrow
  apply grouped_centralizer_bound s t e u 27 ty ((centEven q).drop 2) ((countEven q).drop 2)
    c v (by rfl) (by rfl) hcount hcentral he ht het heu hc hd hnorm hg.1
  rw [zip_mul_swap,centralizerEvenMass]
  exact hg.2
theorem triality_odd_high_from_counts (s t : Finset ι) (e u : ι)
    (c : ι → ℝ) (v : ι → ℂ) (he : e∈s) (ht : t⊆s) (het : e∈t) (heu : e≠u)
    (hc : ∀ i∈s, 0<c i) (hd : 0<(v e).re)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1) (q : ℝ) (hq : 3≤q)
    (ty : ι → Fin 31)
    (hcount : ∀ j : Fin 31, ((((s.erase e).erase u).filter (fun i => ty i=j)).card:ℝ)=((countOdd q).drop 2)[j.val]!)
    (hcentral : ∀ i ∈ (s.erase e).erase u, c i=((centOdd q).drop 2)[(ty i).val]!)
    (hrow : ((v e).re,(v u).re)∈highOddRows q) :
    0<(∑ i ∈ t,v i).re := by
  have hg := highOddAll q hq _ hrow
  apply grouped_centralizer_bound s t e u 31 ty ((centOdd q).drop 2) ((countOdd q).drop 2)
    c v (by rfl) (by rfl) hcount hcentral he ht het heu hc hd hnorm hg.1
  rw [zip_mul_swap,centralizerOddMass]
  exact hg.2

theorem triality_even_row6_large_from_counts (s t : Finset ι) (e u : ι)
    (c : ι → ℝ) (v : ι → ℂ) (he : e∈s) (ht : t⊆s) (het : e∈t) (heu : e≠u)
    (hc : ∀ i∈s, 0<c i)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1) (q : ℝ) (hq : 3≤q)
    (ty : ι → Fin 27)
    (hcount : ∀ j : Fin 27, ((((s.erase e).erase u).filter (fun i => ty i=j)).card:ℝ)=((countEven q).drop 2)[j.val]!)
    (hcentral : ∀ i ∈ (s.erase e).erase u, c i=((centEven q).drop 2)[(ty i).val]!)
    (hd : (v e).re=q^3*(q-1)^2*(q^4-q^2+1)/2)
    (hv : (v u).re=q^3*(q^3-2*q+1)/2) :
    0<(∑ i ∈ t,v i).re := by
  apply triality_even_row6_large s t e u c v he ht het heu hc hnorm q hq _ hd hv
  have hh : (∑ i ∈ (s.erase e).erase u,c i) = ∑ i ∈ (s.erase e).erase u, ((centEven q).drop 2)[(ty i).val]! :=
    Finset.sum_congr rfl hcentral
  rw [hh,grouped_table_sum _ 27 ty _ _ (by rfl) (by rfl) hcount,zip_mul_swap,centralizerEvenMass]
omit [DecidableEq ι] in
theorem trivial_positive (t : Finset ι) (e : ι) (v : ι → ℂ) (he : e∈t)
    (hv : ∀ i ∈ t,v i=1) : 0<(∑ i ∈ t,v i).re := by
  rw [Finset.sum_congr rfl hv]
  simp only [Finset.sum_const,nsmul_eq_mul,Complex.natCast_re,mul_one]
  exact_mod_cast Finset.card_pos.mpr ⟨e,he⟩
end WeightedRows

#print axioms WeightedRows.highEvenAll
#print axioms WeightedRows.highOddAll
#print axioms WeightedRows.high_good_positive
#print axioms WeightedRows.triality_even_high
#print axioms WeightedRows.triality_odd_high
#print axioms WeightedRows.zip_mul_swap
#print axioms WeightedRows.zip_negative_swap
#print axioms WeightedRows.low_table_transfer
#print axioms WeightedRows.triality_even_row6_large
#print axioms WeightedRows.triality_even_low
#print axioms WeightedRows.triality_odd_low
#print axioms WeightedRows.triality_even_row6_two
#print axioms WeightedRows.triality_even_high_from_counts
#print axioms WeightedRows.triality_odd_high_from_counts
#print axioms WeightedRows.triality_even_row6_large_from_counts
#print axioms WeightedRows.trivial_positive
