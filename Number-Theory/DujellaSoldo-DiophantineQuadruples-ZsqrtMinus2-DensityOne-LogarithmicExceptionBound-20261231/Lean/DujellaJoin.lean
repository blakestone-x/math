import DujellaRegular
import DujellaZ
import Mathlib.RingTheory.Localization.FractionRing
namespace DujellaJoin
open DujellaZ DujellaRegular
noncomputable section
abbrev K := FractionRing O
def lift : O→+*K := algebraMap O K
theorem lift_injective : Function.Injective lift := IsFractionRing.injective O K
def slope (e:O) : K := 3/(4*lift e)
def intercept (e u:O) : K := (lift e-2*lift u)/4
theorem slope_nonzero (e:O) (he:e≠0) : slope e≠0 := by
  unfold slope
  exact div_ne_zero (by norm_num) (mul_ne_zero (by norm_num) (fun h=>he (lift_injective (by simpa [lift] using h))))
def exceptional (e u:O) : Finset O :=
  (badSet (slope e) (intercept e u) (lift u)).preimage lift lift_injective.injOn
theorem exceptional_card (e u:O) (he:e≠0) (hu:u≠0) :
    (exceptional e u).card≤20 := by
  classical
  unfold exceptional
  rw [Finset.card_preimage]
  exact (Finset.card_filter_le _ _).trans (badSet_card _ _ _ (slope_nonzero e he) (fun h=>hu (lift_injective (by simpa [lift] using h))))
theorem affine_r (z:O) (d:Data) (hd:Conditions z d) (he:d.e≠0) :
    lift d.r=slope d.e*lift z+intercept d.e d.u := by
  have he' : lift d.e≠0 := fun h=>he (lift_injective (by simpa [lift] using h))
  have h1:=congrArg lift hd.1
  have h2:=congrArg lift hd.2.1
  simp only [map_mul,map_add,map_ofNat] at h1 h2
  unfold slope intercept
  field_simp
  linear_combination -(lift d.e)*h2+h1
theorem regular_lift (u v r:O) (i:Fin 4) : lift (regular u v r i)=regular (lift u) (lift v) (lift r) i := by
  fin_cases i <;> simp [regular,map_add,map_mul,map_ofNat]
theorem good_quad (z:O) (d:Data) (hd:Conditions z d) (he:d.e≠0) (hu:d.u≠0)
    (hdiv:d.u∣d.r^2-z) (hz:z∉exceptional d.e d.u) :
    ∃ q:Fin 4→O,IsDQuad z q := by
  classical
  obtain ⟨v,hv⟩:=hdiv
  have hv' : d.u*v+z=d.r^2 := by linear_combination -hv
  have hU : lift d.u≠0 := fun h=>hu (lift_injective (by simpa [lift] using h))
  have hz' : lift z∉badSet (slope d.e) (intercept d.e d.u) (lift d.u) := by
    intro hh;apply hz
    exact Finset.mem_preimage.2 hh
  have hr:=affine_r z d hd he
  have hV : lift v=((lift d.r)^2-lift z)/lift d.u := by
    have hh:=congrArg lift hv'
    simp only [map_mul,map_add,map_pow] at hh
    apply (eq_div_iff hU).2
    linear_combination hh
  obtain ⟨hi,hn⟩:=regular_nondegenerate_away (slope d.e) (intercept d.e d.u) (lift d.u) (lift z) (slope_nonzero _ he) hU hz'
  rw [←hr,←hV] at hi hn
  refine ⟨regular d.u v d.r,regular_quad z d.e d.f d.u v d.r d.s hv' hd.1 hd.2.1 hd.2.2 ?_ ?_⟩
  · intro i j hh
    apply hi
    rw [←regular_lift,←regular_lift,hh]
  · intro i hh
    apply hn i
    rw [←regular_lift,hh,map_zero]
def oddBad (X Y:ℤ) : Finset O := by classical exact Finset.univ.biUnion (fun i:Fin 4=>exceptional (divisors3 i) (if i.val<2 then w*oddPi X Y else oddPi X Y))
def evenBad (X Y:ℤ) : Finset O := by classical exact Finset.univ.biUnion (fun i:Fin 4=>exceptional (w*divisors3 i) (oddPi X Y))
theorem divisor_nonzero (i:Fin 4) : divisors3 i≠0 := by
  intro h
  apply divisor_nonzero_map lift (by norm_num) i
  rw [h,map_zero]
theorem oddBad_card (X Y:ℤ) : (oddBad X Y).card≤80 := by
  classical
  unfold oddBad
  apply (Finset.card_biUnion_le).trans
  calc _ ≤ ∑ _i:Fin 4,20 := Finset.sum_le_sum (fun i _=>exceptional_card _ _ (divisor_nonzero i) (by split_ifs <;> simp [w_nonzero,oddPi_nonzero]))
    _=80 := by decide
theorem evenBad_card (X Y:ℤ) : (evenBad X Y).card≤80 := by
  classical
  unfold evenBad
  apply (Finset.card_biUnion_le).trans
  calc _ ≤ ∑ _i:Fin 4,20 := Finset.sum_le_sum (fun i _=>exceptional_card _ _ (mul_ne_zero w_nonzero (divisor_nonzero i)) (oddPi_nonzero X Y))
    _=80 := by decide
section Prime
variable {p:ℕ} [Fact p.Prime]
def primeT (X Y:ℤ) : ZMod p := -( (2*X+1:ℤ):ZMod p)/((2*Y+1:ℤ):ZMod p)
theorem primeRoot (X Y:ℤ) (hp:3<p) (hn:(2*X+1)^2+2*(2*Y+1)^2=p) :
    primeT (p:=p) X Y*primeT X Y=(-2:ZMod p) := root_from_norm hn (odd_y_nonzero X Y hp hn)
theorem odd_quad_from_locus (A B X Y:ℤ) (hp:3<p) (hn:(2*X+1)^2+2*(2*Y+1)^2=p)
    (hz:oddZ A B∉oddBad X Y)
    (hgood:∃ j:Fin 7,primeResidue X Y hp hn (oddZ A B)=values (primeT X Y) (primeRoot X Y hp hn) j) :
    ∃ q:Fin 4→O,IsDQuad (oddZ A B) q := by
  classical
  obtain ⟨j,hj⟩:=hgood
  obtain ⟨i,hi⟩:=value_covered hp (primeT X Y) (primeRoot X Y hp hn) j
  have hh: (primeResidue X Y hp hn (oddData A B X Y i).e)^2=primeResidue X Y hp hn (oddZ A B)∨
       (primeResidue X Y hp hn (oddData A B X Y i).e)^2=9*primeResidue X Y hp hn (oddZ A B) := by
    rw [odd_e,hj]
    exact hi
  apply good_quad (oddZ A B) (oddData A B X Y i) (odd_conditions A B X Y i)
  · rw [odd_e];exact divisor_nonzero i
  · exact odd_u_nonzero A B X Y i
  · exact odd_local_success A B X Y hp hn i hh
  · rw [odd_e,odd_u]
    intro he
    exact hz (Finset.mem_biUnion.2 ⟨i,Finset.mem_univ _,he⟩)
theorem even_quad_from_locus (A B X Y:ℤ) (hp:3<p) (hn:(2*X+1)^2+2*(2*Y+1)^2=p)
    (hz:evenZ A B∉evenBad X Y)
    (hgood:∃ j:Fin 7,primeResidue X Y hp hn (evenZ A B)=(-2)*values (primeT X Y) (primeRoot X Y hp hn) j) :
    ∃ q:Fin 4→O,IsDQuad (evenZ A B) q := by
  classical
  obtain ⟨j,hj⟩:=hgood
  obtain ⟨i,hi⟩:=even_value_covered hp (primeT X Y) (primeRoot X Y hp hn) j
  have hh: (primeResidue X Y hp hn (evenData A B X Y i).e)^2=primeResidue X Y hp hn (evenZ A B)∨
       (primeResidue X Y hp hn (evenData A B X Y i).e)^2=9*primeResidue X Y hp hn (evenZ A B) := by
    rw [even_e,hj]
    exact hi
  apply good_quad (evenZ A B) (evenData A B X Y i) (even_conditions A B X Y i)
  · rw [even_e];exact mul_ne_zero w_nonzero (divisor_nonzero i)
  · exact even_u_nonzero A B X Y i
  · exact even_local_success A B X Y hp hn i hh
  · rw [even_e,even_u]
    intro he
    exact hz (Finset.mem_biUnion.2 ⟨i,Finset.mem_univ _,he⟩)
end Prime
end
end DujellaJoin

#print axioms DujellaJoin.lift_injective
#print axioms DujellaJoin.slope_nonzero
#print axioms DujellaJoin.exceptional_card
#print axioms DujellaJoin.affine_r
#print axioms DujellaJoin.regular_lift
#print axioms DujellaJoin.good_quad
#print axioms DujellaJoin.divisor_nonzero
#print axioms DujellaJoin.oddBad_card
#print axioms DujellaJoin.evenBad_card
#print axioms DujellaJoin.primeRoot
#print axioms DujellaJoin.odd_quad_from_locus
#print axioms DujellaJoin.even_quad_from_locus
