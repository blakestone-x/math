import Mathlib.Tactic
open scoped BigOperators
namespace StarPairConvexFormal
noncomputable def prodAffine {ι} (S : Finset ι) (c : ι → ℝ) (z : ℝ) : ℝ :=
 ∏ i ∈ S, (z-c i)
theorem prod_mono {ι} (S : Finset ι) (c : ι → ℝ) {x y : ℝ}
 (hx : ∀ i ∈ S,c i≤x) (hxy : x≤y) : prodAffine S c x≤prodAffine S c y := by
 unfold prodAffine
 exact Finset.prod_le_prod (fun i hi=>sub_nonneg.mpr (hx i hi))
    (fun i _=>sub_le_sub_right hxy _)
theorem prod_strict_mono {ι} (S : Finset ι) (c : ι → ℝ) {x y : ℝ}
 (hS : S.Nonempty) (hx : ∀ i ∈ S,c i≤x) (hxy : x < y) :
 prodAffine S c x<prodAffine S c y := by
 let m := (x+y)/2
 have hxm : x≤m := by unfold m; linarith
 have hmy : m<y := by unfold m; linarith
 apply lt_of_le_of_lt (prod_mono S c hx hxm)
 unfold prodAffine
 apply Finset.prod_lt_prod
 · intro i hi; have h := hx i hi; unfold m; linarith
 · intro i _; linarith
 · obtain ⟨i,hi⟩ := hS
   exact ⟨i,hi,by linarith⟩
theorem chord_identity (t x y a b c : ℝ) :
 (1-t)*(x-c)*a+t*(y-c)*b-
  ((1-t)*x+t*y-c)*((1-t)*a+t*b)=t*(1-t)*(y-x)*(b-a) := by ring
theorem prod_chord_le {ι} (S : Finset ι) (c : ι → ℝ) {x y t : ℝ}
 (hx : ∀ i ∈ S,c i≤x) (hxy : x≤y) (ht0 : 0≤t) (ht1 : t≤1) :
 prodAffine S c ((1-t)*x+t*y)≤(1-t)*prodAffine S c x+t*prodAffine S c y := by
 classical
 induction S using Finset.induction_on with
 | empty => simp [prodAffine]
 | @insert i S hi ih =>
   have hS : ∀ j ∈ S,c j≤x := fun j hj=>hx j (Finset.mem_insert_of_mem hj)
   have hc := hx i (Finset.mem_insert_self _ _)
   have hmono := prod_mono S c hS hxy
   have hi' := ih hS
   have hz : 0≤(1-t)*x+t*y-c i := by
     nlinarith [mul_nonneg ht0 (sub_nonneg.mpr hxy)]
   have hid := chord_identity t x y (prodAffine S c x) (prodAffine S c y) (c i)
   have hg : 0≤t*(1-t)*(y-x)*(prodAffine S c y-prodAffine S c x) :=
     mul_nonneg (mul_nonneg (mul_nonneg ht0 (sub_nonneg.mpr ht1)) (sub_nonneg.mpr hxy)) (sub_nonneg.mpr hmono)
   simp only [prodAffine,Finset.prod_insert hi]
   change ((1-t)*x+t*y-c i)*prodAffine S c ((1-t)*x+t*y) ≤
     (1-t)*((x-c i)*prodAffine S c x)+t*((y-c i)*prodAffine S c y)
   calc
    ((1-t)*x+t*y-c i)*prodAffine S c ((1-t)*x+t*y) ≤
      ((1-t)*x+t*y-c i)*((1-t)*prodAffine S c x+t*prodAffine S c y) :=
       mul_le_mul_of_nonneg_left hi' hz
    _ ≤ (1-t)*((x-c i)*prodAffine S c x)+t*((y-c i)*prodAffine S c y) := by linarith
theorem prod_chord_lt {ι} (S : Finset ι) (c : ι → ℝ) {x y t : ℝ}
 (hcard : 2≤S.card) (hx : ∀ i ∈ S,c i≤x) (hxy : x < y) (ht0 : 0 < t) (ht1 : t < 1) :
 prodAffine S c ((1-t)*x+t*y)<(1-t)*prodAffine S c x+t*prodAffine S c y := by
 classical
 obtain ⟨i,hi⟩ := Finset.card_pos.mp (by omega : 0 < S.card)
 let T := S.erase i
 have hins : insert i T=S := Finset.insert_erase hi
 have hiT : i∉T := by simp [T]
 have hTc : 0 < T.card := by
   unfold T
   rw [Finset.card_erase_of_mem hi]
   omega
 have hT : ∀ j ∈ T,c j≤x := fun j hj=>hx j (Finset.mem_of_mem_erase hj)
 have hmono := prod_strict_mono T c (Finset.card_pos.mp hTc) hT hxy
 have hch := prod_chord_le T c hT hxy.le ht0.le ht1.le
 have hc := hx i hi
 have hz : 0≤(1-t)*x+t*y-c i := by
   nlinarith [mul_nonneg ht0.le (sub_nonneg.mpr hxy.le)]
 have hid := chord_identity t x y (prodAffine T c x) (prodAffine T c y) (c i)
 have hg : 0 < t*(1-t)*(y-x)*(prodAffine T c y-prodAffine T c x) :=
   mul_pos (mul_pos (mul_pos ht0 (sub_pos.mpr ht1)) (sub_pos.mpr hxy)) (sub_pos.mpr hmono)
 rw [← hins]
 simp only [prodAffine,Finset.prod_insert hiT]
 change ((1-t)*x+t*y-c i)*prodAffine T c ((1-t)*x+t*y) <
   (1-t)*((x-c i)*prodAffine T c x)+t*((y-c i)*prodAffine T c y)
 calc
  ((1-t)*x+t*y-c i)*prodAffine T c ((1-t)*x+t*y) ≤
    ((1-t)*x+t*y-c i)*((1-t)*prodAffine T c x+t*prodAffine T c y) :=
      mul_le_mul_of_nonneg_left hch hz
  _ < (1-t)*((x-c i)*prodAffine T c x)+t*((y-c i)*prodAffine T c y) := by linarith
noncomputable def starWeight (p : Nat) (x : ℝ) : ℝ :=
 ∏ i ∈ Finset.range p, (x-(i+1:Nat))
noncomputable def pairWeight (p : Nat) (s z : ℝ) : ℝ :=
 prodAffine (Finset.range p) (fun i => (i+1:Nat)*s-((i+1:Nat):ℝ)^2) z
theorem exact_pair_product (p : Nat) (x y : ℝ) :
 pairWeight p (x+y) (x*y)=starWeight p x*starWeight p y := by
 unfold pairWeight starWeight prodAffine
 rw [← Finset.prod_mul_distrib]
 apply Finset.prod_congr rfl
 intro i _
 push_cast
 ring
theorem pair_endpoint_nonneg (p : Nat) (s : ℝ) (hs : (2:ℝ)*p≤s)
 (i : Nat) (hi : i ∈ Finset.range p) :
 (i+1:Nat)*s-((i+1:Nat):ℝ)^2≤(p:ℝ)*(s-p) := by
 have h : ((i+1:Nat):ℝ)≤p := by exact_mod_cast (Nat.succ_le_of_lt (Finset.mem_range.mp hi))
 nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0≤s-p-(i+1:Nat) by linarith)]
theorem pair_strict_chord (p : Nat) (s z0 z1 t : ℝ) (hp : 2≤p)
 (hs : (2:ℝ)*p≤s) (hz : (p:ℝ)*(s-p)≤z0) (h01 : z0 < z1) (ht0 : 0 < t) (ht1 : t < 1) :
 pairWeight p s ((1-t)*z0+t*z1)<(1-t)*pairWeight p s z0+t*pairWeight p s z1 := by
 unfold pairWeight
 apply prod_chord_lt
 · simpa using hp
 · intro i hi
   exact le_trans (pair_endpoint_nonneg p s hs i hi) hz
 · exact h01
 · exact ht0
 · exact ht1
theorem strict_objective_endpoint (g0 g1 g h0 h1 h A B C t : ℝ)
 (ht0 : 0 < t) (ht1 : t < 1) (hA : 0≤A) (hB : 0 < B)
 (hg : g≤(1-t)*g0+t*g1) (hh : h < (1-t)*h0+t*h1) :
 C+A*g+B*h < max (C+A*g0+B*h0) (C+A*g1+B*h1) := by
 have hga := mul_le_mul_of_nonneg_left hg hA
 have hhb := mul_lt_mul_of_pos_left hh hB
 have hm0 := le_max_left (C+A*g0+B*h0) (C+A*g1+B*h1)
 have hm1 := le_max_right (C+A*g0+B*h0) (C+A*g1+B*h1)
 have h0 := mul_le_mul_of_nonneg_left hm0 (show 0≤1-t by linarith)
 have h1 := mul_le_mul_of_nonneg_left hm1 ht0.le
 nlinarith
theorem integer_z_between (p x y : Nat) (hx : p+1 ≤ x) (hy : p+1 ≤ y) (hxy : y+2 ≤ x) :
 (p:ℝ)*((x:ℝ)+y-p)<(x:ℝ)*y ∧
 (x:ℝ)*y < (((x+y)/2:Nat):ℝ)*((x:ℝ)+y-(((x+y)/2:Nat):ℝ)) := by
 have hxp : (p:ℝ) < x := by exact_mod_cast (show p < x by omega)
 have hyp : (p:ℝ) < y := by exact_mod_cast (show p < y by omega)
 have hlo := mul_pos (sub_pos.mpr hxp) (sub_pos.mpr hyp)
 let b := (x+y)/2
 have hby : y < b := by dsimp [b]; omega
 have hxb : b < x := by dsimp [b]; omega
 have hby' : (y:ℝ) < b := by exact_mod_cast hby
 have hxb' : (b:ℝ) < x := by exact_mod_cast hxb
 have hup := mul_pos (sub_pos.mpr hby') (sub_pos.mpr hxb')
 constructor
 · nlinarith
 · change (x:ℝ)*y < (b:ℝ)*((x:ℝ)+y-b)
   nlinarith
theorem ratio_no_equality (m l p : Nat) (hm : 1 ≤ m) (hl : 1 ≤ l) (hp : 3 ≤ p) :
 m^(p*l)≠(m+1-l)*(m+1)^(p*l-1) := by
 intro he
 have hpl : 3 ≤ p*l := by nlinarith
 have hc : Nat.Coprime (m+1) m := Nat.coprime_self_add_left.mpr (by simp)
 have hd : m+1 ∣ (m+1-l)*(m+1)^(p*l-1) := by
   rw [show p*l-1=p*l-2+1 by omega,pow_succ]
   exact ⟨(m+1-l)*(m+1)^(p*l-2),by ring⟩
 rw [← he] at hd
 have hOne := (hc.pow_right (p*l)).eq_one_of_dvd hd
 omega
theorem threshold_a4_17 : 17^(3*17) < 18^(3*17-1) := by decide
theorem threshold_a4_18 : 19^(3*18-1) < 18^(3*18) := by decide
theorem threshold_a5_51 : 51^(4*51) < 52^(4*51-1) := by decide
theorem threshold_a5_52 : 53^(4*52-1) < 52^(4*52) := by decide
end StarPairConvexFormal
#print axioms StarPairConvexFormal.prod_mono
#print axioms StarPairConvexFormal.prod_strict_mono
#print axioms StarPairConvexFormal.chord_identity
#print axioms StarPairConvexFormal.prod_chord_le
#print axioms StarPairConvexFormal.prod_chord_lt
#print axioms StarPairConvexFormal.exact_pair_product
#print axioms StarPairConvexFormal.pair_endpoint_nonneg
#print axioms StarPairConvexFormal.pair_strict_chord
#print axioms StarPairConvexFormal.strict_objective_endpoint
#print axioms StarPairConvexFormal.integer_z_between
#print axioms StarPairConvexFormal.ratio_no_equality
#print axioms StarPairConvexFormal.threshold_a4_17
#print axioms StarPairConvexFormal.threshold_a4_18
#print axioms StarPairConvexFormal.threshold_a5_51
#print axioms StarPairConvexFormal.threshold_a5_52
