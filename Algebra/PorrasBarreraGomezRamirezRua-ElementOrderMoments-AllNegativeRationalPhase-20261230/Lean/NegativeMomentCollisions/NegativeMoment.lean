import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace NegativeMoment
noncomputable section
open Finset
variable (p : ℕ) [Fact p.Prime]

instance : NeZero p := ⟨(Fact.out : p.Prime).ne_zero⟩

abbrev Cyc (e : ℕ) := ZMod (p^e)

def killed (G : Type) [AddMonoid G] (i : ℕ) : ℕ :=
  Nat.card {x : G // p^i • x=0}

theorem cyclic_kill_dvd (e i : ℕ) (x : Cyc p e) :
    p^i • x=0 ↔ p^(e-min e i) ∣ x.val := by
  conv_lhs => rw [nsmul_eq_mul, ← ZMod.natCast_zmod_val x, ← Nat.cast_mul, ZMod.natCast_eq_zero_iff]
  by_cases h : i≤e
  · rw [min_eq_right h]
    conv_lhs => arg 1; rw [← Nat.pow_sub_mul_pow p h,mul_comm (p^(e-i)) (p^i)]
    exact Nat.mul_dvd_mul_iff_left (Nat.pow_pos (Fact.out : p.Prime).pos)
  · have h' : e ≤ i := by omega
    rw [min_eq_left h',Nat.sub_self,pow_zero]
    refine iff_of_true ?_ (one_dvd _)
    exact dvd_mul_of_dvd_left (Nat.pow_dvd_pow p h') _

/-- The exact finite cardinality of each cyclic p-power torsion subgroup. -/
theorem cyclic_killed (e i : ℕ) : killed p (Cyc p e) i = p^(min e i) := by
  let d := p^(e-min e i)
  let m := p^(min e i)
  have hd : 0<d := Nat.pow_pos (Fact.out : p.Prime).pos
  have hm : 0<m := Nat.pow_pos (Fact.out : p.Prime).pos
  have he : d*m = p^e := by
    dsimp [d,m]
    exact Nat.pow_sub_mul_pow p (min_le_left _ _)
  let f : Fin m → {x : Cyc p e // p^i • x=0} := fun k =>
    ⟨((d*k.val : ℕ) : Cyc p e), (cyclic_kill_dvd p e i _).mpr (by
      have hlt : d*k.val < p^e := by rw [← he]; exact Nat.mul_lt_mul_of_pos_left k.isLt hd
      rw [ZMod.val_natCast_of_lt hlt]
      exact dvd_mul_right d k.val)⟩
  have hf : Function.Bijective f := by
    constructor
    · intro x y h
      apply Fin.ext
      have hh := congrArg (fun a : {x : Cyc p e // p^i • x=0} => a.val.val) h
      have hx : d*x.val < p^e := by rw [← he]; exact Nat.mul_lt_mul_of_pos_left x.isLt hd
      have hy : d*y.val < p^e := by rw [← he]; exact Nat.mul_lt_mul_of_pos_left y.isLt hd
      change ((d*x.val : ℕ) : Cyc p e).val=((d*y.val : ℕ) : Cyc p e).val at hh
      rw [ZMod.val_natCast_of_lt hx,ZMod.val_natCast_of_lt hy] at hh
      exact Nat.mul_left_cancel hd hh
    · intro x
      obtain ⟨k,hk⟩ := (cyclic_kill_dvd p e i x.val).mp x.property
      have hlt : k<m := by
        apply (Nat.mul_lt_mul_left hd).mp
        rw [← hk,he]
        exact ZMod.val_lt x.val
      refine ⟨⟨k,hlt⟩,Subtype.ext ?_⟩
      change ((d*k : ℕ) : Cyc p e)=x.val
      rw [← hk,ZMod.natCast_zmod_val]
  have hc := Nat.card_congr (Equiv.ofBijective f hf)
  rw [Nat.card_fin] at hc
  exact hc.symm

omit [Fact p.Prime] in
theorem killed_prod (G H : Type) [AddMonoid G] [AddMonoid H] (i : ℕ) :
    killed p (G×H) i=killed p G i*killed p H i := by
  let e : {x : G×H // p^i • x=0} ≃ ({x : G // p^i • x=0}×{x : H // p^i • x=0}) :=
    { toFun := fun x => (⟨x.val.1, congrArg Prod.fst x.property⟩,⟨x.val.2,congrArg Prod.snd x.property⟩)
      invFun := fun x => ⟨(x.1.val,x.2.val), Prod.ext x.1.property x.2.property⟩
      left_inv := fun x => Subtype.ext rfl
      right_inv := fun x => Prod.ext (Subtype.ext rfl) (Subtype.ext rfl) }
  simpa [killed,Nat.card_prod] using Nat.card_congr e

omit [Fact p.Prime] in
theorem killed_fun (G : Type) [AddMonoid G] (k i : ℕ) :
    killed p (Fin k→G) i=(killed p G i)^k := by
  let e : {x : Fin k→G // p^i • x=0} ≃ (Fin k→{x : G // p^i • x=0}) :=
    { toFun := fun x j => ⟨x.val j, congrFun x.property j⟩
      invFun := fun x => ⟨fun j => (x j).val,funext (fun j => (x j).property)⟩
      left_inv := fun x => Subtype.ext rfl
      right_inv := fun x => funext (fun j => Subtype.ext rfl) }
  simpa [killed,Nat.card_fun] using Nat.card_congr e

omit [Fact p.Prime] in
theorem killed_eq_card_filter (G : Type) [AddMonoid G] [Fintype G] [DecidableEq G] (i : ℕ) :
    killed p G i=(univ.filter (fun x : G => p^i • x=0)).card := by
  classical
  rw [killed,Nat.card_eq_fintype_card,Fintype.card_subtype]

omit [Fact p.Prime] in
theorem killed_iso (G H : Type) [AddMonoid G] [AddMonoid H] (e : G ≃+ H) (i : ℕ) :
    killed p G i=killed p H i := by
  let f : {x : G // p^i • x=0} ≃ {x : H // p^i • x=0} :=
    Equiv.subtypeEquiv e.toEquiv (fun x => by
      change p^i • x=0 ↔ p^i • e x=0
      rw [← map_nsmul,← map_zero e]
      exact e.injective.eq_iff.symm)
  exact Nat.card_congr f

omit [Fact p.Prime] in
theorem killed_order (G : Type) [AddMonoid G] [Fintype G] (i : ℕ)
    (h : ∀ x : G, p^i • x=0) : killed p G i=Fintype.card G := by
  classical
  rw [killed_eq_card_filter,Finset.filter_true_of_mem (fun x _ => h x),Finset.card_univ]

theorem cyc_annihilate (e i : ℕ) (h : e ≤ i) (x : Cyc p e) : p^i • x=0 := by
  apply (cyclic_kill_dvd p e i x).mpr
  simp [min_eq_left h]

theorem sum_cutoff (T : ℝ) (L k : ℕ) (hk : k ≤ L) :
    T^k = T^L+(1-T)*∑ i ∈ Finset.range L, if k ≤ i then T^i else 0 := by
  induction L with
  | zero =>
    have : k=0 := by omega
    simp [this]
  | succ L ih =>
    rw [Finset.sum_range_succ]
    by_cases h : k ≤ L
    · rw [if_pos h,pow_succ]
      nlinarith [ih h]
    · have hk' : k=L+1 := by omega
      rw [if_neg h,hk']
      have hz : ∑ i ∈ Finset.range L, (if L+1 ≤ i then T^i else 0)=0 := by
        apply Finset.sum_eq_zero
        intro i hi
        have hlt := Finset.mem_range.mp hi
        rw [if_neg (by omega)]
      rw [hz]
      ring

def moment (G : Type) [AddMonoid G] [Fintype G] (s : ℝ) : ℝ :=
  ∑ x : G, (addOrderOf x : ℝ)^s

theorem moment_formula (G : Type) [AddMonoid G] [Fintype G] (s : ℝ) (L : ℕ)
    (h : ∀ x : G, p^L • x=0) :
    moment G s = (Fintype.card G : ℝ)*((p:ℝ)^s)^L +
      (1-(p:ℝ)^s)*∑ i ∈ Finset.range L, (killed p G i : ℝ)*((p:ℝ)^s)^i := by
  classical
  let T : ℝ := (p:ℝ)^s
  have hterm (x : G) : (addOrderOf x : ℝ)^s =
      T^L+(1-T)*∑ i ∈ Finset.range L, if p^i • x=0 then T^i else 0 := by
    obtain ⟨k,hk,he⟩ := (Nat.dvd_prime_pow (Fact.out : p.Prime)).mp (addOrderOf_dvd_of_nsmul_eq_zero (h x))
    have hind (i : ℕ) : (p^i • x=0) ↔ k ≤ i := by
      rw [← addOrderOf_dvd_iff_nsmul_eq_zero,he,Nat.pow_dvd_pow_iff_le_right (Fact.out : p.Prime).one_lt]
    rw [he,Nat.cast_pow]
    have hr : ((p:ℝ)^k)^s = T^k := by
      rw [← Real.rpow_natCast_mul (by positivity : 0≤(p:ℝ)),mul_comm,Real.rpow_mul (by positivity : 0≤(p:ℝ)),Real.rpow_natCast]
    rw [hr]
    simpa only [hind] using sum_cutoff T L k hk
  unfold moment
  change (∑ x : G, (addOrderOf x : ℝ)^s) = (Fintype.card G : ℝ)*T^L+
      (1-T)*∑ i ∈ Finset.range L, (killed p G i : ℝ)*T^i
  simp_rw [hterm]
  rw [Finset.sum_add_distrib,← Finset.mul_sum,Finset.sum_comm]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  congr 2
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.sum_ite,Finset.sum_const_zero,add_zero,Finset.sum_const,nsmul_eq_mul,killed_eq_card_filter]

omit [Fact p.Prime] in
theorem all_killed_of_card (G : Type) [AddMonoid G] [Fintype G] (i : ℕ)
    (h : killed p G i=Fintype.card G) : ∀ x : G, p^i • x=0 := by
  classical
  rw [killed_eq_card_filter,← Finset.card_univ] at h
  have he : (univ.filter (fun x : G => p^i • x=0))=univ :=
    Finset.eq_of_subset_of_card_le (Finset.filter_subset _ _) h.ge
  intro x
  have hx : x∈univ.filter (fun x : G => p^i • x=0) := he.symm ▸ Finset.mem_univ x
  exact (Finset.mem_filter.mp hx).2

abbrev Pone (a : ℕ) :=
  (Fin 3→Cyc p 1) × (Fin (a-2)→Cyc p 2) × Cyc p 3
abbrev Qone (a : ℕ) := Fin (a+1)→Cyc p 2

abbrev Pmore (h b : ℕ) :=
  (Fin 2→Cyc p 1) × (Fin (h-3)→Cyc p 2) × Cyc p b × Cyc p (b+2)
abbrev Qmore (h b : ℕ) := (Fin (h-2)→Cyc p 2) × (Fin 2→Cyc p (b+1))

theorem Pone_killed (a i : ℕ) :
    killed p (Pone p a) i=p^(min 1 i*3+min 2 i*(a-2)+min 3 i) := by
  simp only [Pone,killed_prod,killed_fun,cyclic_killed,← pow_mul,← pow_add]
  congr 1
  omega

theorem Qone_killed (a i : ℕ) :
    killed p (Qone p a) i=p^(min 2 i*(a+1)) := by
  rw [killed_fun,cyclic_killed,← pow_mul]

theorem Pmore_killed (h b i : ℕ) :
    killed p (Pmore p h b) i=p^(min 1 i*2+min 2 i*(h-3)+min b i+min (b+2) i) := by
  simp only [Pmore,killed_prod,killed_fun,cyclic_killed,← pow_mul,← pow_add]
  congr 1
  omega

theorem Qmore_killed (h b i : ℕ) :
    killed p (Qmore p h b) i=p^(min 2 i*(h-2)+min (b+1) i*2) := by
  simp only [Qmore,killed_prod,killed_fun,cyclic_killed,← pow_mul,← pow_add]

theorem Pone_card (a : ℕ) (ha : 2≤a) : Fintype.card (Pone p a)=p^(2*a+2) := by
  simp only [Pone,Fintype.card_prod,Fintype.card_fun,Fintype.card_fin,ZMod.card,← pow_mul,← pow_add]
  congr 1
  omega

theorem Qone_card (a : ℕ) : Fintype.card (Qone p a)=p^(2*a+2) := by
  simp only [Qone,Fintype.card_fun,Fintype.card_fin,ZMod.card,← pow_mul]
  congr 1

theorem Pmore_card (h b : ℕ) (hh : 3≤h) :
    Fintype.card (Pmore p h b)=p^(2*h+2*b-2) := by
  simp only [Pmore,Fintype.card_prod,Fintype.card_fun,Fintype.card_fin,ZMod.card,← pow_mul,← pow_add]
  congr 1
  omega

theorem Qmore_card (h b : ℕ) (hh : 2≤h) :
    Fintype.card (Qmore p h b)=p^(2*h+2*b-2) := by
  simp only [Qmore,Fintype.card_prod,Fintype.card_fun,Fintype.card_fin,ZMod.card,← pow_mul,← pow_add]
  congr 1
  omega

/-- The coefficient difference in the cumulative killed-by-p^i counts. -/
theorem one_count_diff (a i : ℕ) (ha : 2≤a) :
    (killed p (Pone p a) i : ℝ)-(killed p (Qone p a) i : ℝ)=
      if i=1 then ((p:ℝ)-1)*(p:ℝ)^(a+1) else
      if i=2 then -((p:ℝ)-1)*(p:ℝ)^(2*a+1) else 0 := by
  rw [Pone_killed,Qone_killed,Nat.cast_pow,Nat.cast_pow]
  rcases i with _|i
  · simp
  rcases i with _|i
  · have h1 : min 1 1*3+min 2 1*(a-2)+min 3 1 = a+2 := by norm_num; omega
    have h2 : min 2 1*(a+1)=a+1 := by norm_num
    rw [h1,h2,show a+2=a+1+1 by omega,pow_succ]
    norm_num
    ring
  rcases i with _|i
  · have h1 : min 1 2*3+min 2 2*(a-2)+min 3 2=2*a+1 := by norm_num; omega
    have h2 : min 2 2*(a+1)=2*a+2 := by norm_num; omega
    rw [h1,h2]
    norm_num
    rw [show 2*a+2=2*a+1+1 by omega,pow_succ]
    ring
  · have h1 : min 1 (i+3)*3+min 2 (i+3)*(a-2)+min 3 (i+3)=2*a+2 := by
      rw [min_eq_left (by omega),min_eq_left (by omega),min_eq_left (by omega)]
      omega
    have h2 : min 2 (i+3)*(a+1)=2*a+2 := by rw [min_eq_left (by omega)]; omega
    change (p:ℝ)^(min 1 (i+3)*3+min 2 (i+3)*(a-2)+min 3 (i+3)) -
      (p:ℝ)^(min 2 (i+3)*(a+1)) = _
    rw [h1,h2]
    simp

theorem more_count_diff (h b i : ℕ) (hh : 3≤h) (hb : 2≤b) :
    (killed p (Pmore p h b) i : ℝ)-(killed p (Qmore p h b) i : ℝ)=
      if i=1 then ((p:ℝ)-1)*(p:ℝ)^h else
      if i=b+1 then -((p:ℝ)-1)*(p:ℝ)^(2*h+2*b-3) else 0 := by
  rw [Pmore_killed,Qmore_killed,Nat.cast_pow,Nat.cast_pow]
  by_cases hi0 : i=0
  · subst i
    simp
  by_cases hi1 : i=1
  · subst i
    have h1 : min 1 1*2+min 2 1*(h-3)+min b 1+min (b+2) 1=h+1 := by
      rw [min_eq_right (by omega),min_eq_right (by omega),min_eq_right (by omega),min_eq_right (by omega)]
      omega
    have h2 : min 2 1*(h-2)+min (b+1) 1*2=h := by
      rw [min_eq_right (by omega),min_eq_right (by omega)]
      omega
    rw [h1,h2,if_pos rfl,pow_succ]
    ring
  by_cases hib : i≤b
  · have h1 : min 1 i*2+min 2 i*(h-3)+min b i+min (b+2) i=2*h+2*i-4 := by
      rw [min_eq_left (by omega),min_eq_left (by omega),min_eq_right hib,min_eq_right (by omega)]
      omega
    have h2 : min 2 i*(h-2)+min (b+1) i*2=2*h+2*i-4 := by
      rw [min_eq_left (by omega),min_eq_right (by omega)]
      omega
    rw [h1,h2,if_neg hi1,if_neg (by omega : i≠b+1),sub_self]
  by_cases hi : i=b+1
  · subst i
    have h1 : min 1 (b+1)*2+min 2 (b+1)*(h-3)+min b (b+1)+min (b+2) (b+1)=2*h+2*b-3 := by
      rw [min_eq_left (by omega),min_eq_left (by omega),min_eq_left (by omega),min_eq_right (by omega)]
      omega
    have h2 : min 2 (b+1)*(h-2)+min (b+1) (b+1)*2=2*h+2*b-2 := by
      rw [min_eq_left (by omega),min_self]
      omega
    rw [h1,h2,if_neg hi1,if_pos rfl,show 2*h+2*b-2=2*h+2*b-3+1 by omega,pow_succ]
    ring
  · have h1 : min 1 i*2+min 2 i*(h-3)+min b i+min (b+2) i=2*h+2*b-2 := by
      rw [min_eq_left (by omega),min_eq_left (by omega),min_eq_left (by omega),min_eq_left (by omega)]
      omega
    have h2 : min 2 i*(h-2)+min (b+1) i*2=2*h+2*b-2 := by
      rw [min_eq_left (by omega),min_eq_left (by omega)]
      omega
    rw [h1,h2,if_neg hi1,if_neg hi,sub_self]

theorem Pone_annihilate (a : ℕ) (ha : 2≤a) : ∀ x : Pone p a, p^3 • x=0 := by
  apply all_killed_of_card p
  rw [Pone_killed,Pone_card p a ha]
  congr 1
  norm_num
  omega

theorem Qone_annihilate (a : ℕ) : ∀ x : Qone p a, p^3 • x=0 := by
  apply all_killed_of_card p
  rw [Qone_killed,Qone_card]
  congr 1

theorem Pmore_annihilate (h b : ℕ) (hh : 3≤h) (hb : 2≤b) :
    ∀ x : Pmore p h b, p^(b+2) • x=0 := by
  apply all_killed_of_card p
  rw [Pmore_killed,Pmore_card p h b hh]
  congr 1
  rw [min_eq_left (by omega),min_eq_left (by omega),min_eq_left (by omega),min_self]
  omega

theorem Qmore_annihilate (h b : ℕ) (hh : 2≤h) (hb : 2≤b) :
    ∀ x : Qmore p h b, p^(b+2) • x=0 := by
  apply all_killed_of_card p
  rw [Qmore_killed,Qmore_card p h b hh]
  congr 1
  rw [min_eq_left (by omega),min_eq_left (by omega)]
  omega

theorem moment_diff_formula (G H : Type) [AddMonoid G] [AddMonoid H]
    [Fintype G] [Fintype H] (s : ℝ) (L : ℕ) (hcard : Fintype.card G=Fintype.card H)
    (hG : ∀ x : G, p^L • x=0) (hH : ∀ x : H, p^L • x=0) :
    moment G s-moment H s =
      (1-(p:ℝ)^s)*∑ i ∈ Finset.range L,
        ((killed p G i : ℝ)-(killed p H i : ℝ))*((p:ℝ)^s)^i := by
  rw [moment_formula p G s L hG,moment_formula p H s L hH,hcard]
  simp only [sub_mul,Finset.sum_sub_distrib]
  ring

theorem weighted_two_spikes (T A B : ℝ) (j L : ℕ) (hj : 1<j) (hL : j<L) :
    ∑ i ∈ Finset.range L,
      (if i=1 then A else if i=j then -B else 0)*T^i = A*T-B*T^j := by
  have hterm (i : ℕ) :
      (if i=1 then A else if i=j then -B else 0)*T^i =
      (if i=1 then A*T else 0)+(if i=j then -B*T^j else 0) := by
    by_cases h1 : i=1
    · subst i
      simp [show 1≠j by omega]
    · by_cases h2 : i=j
      · subst i
        simp [h1]
      · simp [h1,h2]
  simp_rw [hterm]
  rw [Finset.sum_add_distrib]
  simp [show 1∈Finset.range L by simp; omega,Finset.mem_range.mpr hL]
  ring

theorem one_moment_diff (a : ℕ) (ha : 2≤a) (s : ℝ) :
    moment (Pone p a) s-moment (Qone p a) s =
    ((p:ℝ)-1)*(p:ℝ)^(a+1)*((p:ℝ)^s)*(1-(p:ℝ)^s)*
      (1-(p:ℝ)^a*((p:ℝ)^s)^1) := by
  rw [moment_diff_formula p _ _ s 3
    ((Pone_card p a ha).trans (Qone_card p a).symm)
    (Pone_annihilate p a ha) (Qone_annihilate p a)]
  simp_rw [one_count_diff p a _ ha,neg_mul]
  rw [weighted_two_spikes _ _ _ 2 3 (by decide) (by decide)]
  rw [show 2*a+1=(a+1)+a by omega,pow_add]
  ring

theorem more_moment_diff (h b : ℕ) (hh : 3≤h) (hb : 2≤b) (s : ℝ) :
    moment (Pmore p h b) s-moment (Qmore p h b) s =
    ((p:ℝ)-1)*(p:ℝ)^h*((p:ℝ)^s)*(1-(p:ℝ)^s)*
      (1-(p:ℝ)^(h+2*b-3)*((p:ℝ)^s)^b) := by
  rw [moment_diff_formula p _ _ s (b+2)
    ((Pmore_card p h b hh).trans (Qmore_card p h b (by omega)).symm)
    (Pmore_annihilate p h b hh hb) (Qmore_annihilate p h b (by omega) hb)]
  simp_rw [more_count_diff p h b _ hh hb,neg_mul]
  rw [weighted_two_spikes _ _ _ (b+1) (b+2) (by omega) (by omega)]
  rw [show 2*h+2*b-3=h+(h+2*b-3) by omega,pow_add,pow_succ ((p:ℝ)^s) b]
  ring

theorem rational_power_root (a b : ℕ) (hb : 0<b) :
    (p:ℝ)^a * ((p:ℝ)^(-(a:ℝ)/(b:ℝ)))^b=1 := by
  have hp : 0<(p:ℝ) := by exact_mod_cast (Fact.out : p.Prime).pos
  have hb' : (b:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hb)
  rw [← Real.rpow_natCast ((p:ℝ)^(-(a:ℝ)/(b:ℝ))) b,← Real.rpow_mul hp.le]
  have he : (-(a:ℝ)/(b:ℝ))*(b:ℝ)=-(a:ℝ) := by field_simp
  rw [he,Real.rpow_neg hp.le,Real.rpow_natCast]
  exact mul_inv_cancel₀ (pow_ne_zero _ hp.ne')

theorem one_noniso (a : ℕ) (ha : 2≤a) : ¬Nonempty (Pone p a ≃+ Qone p a) := by
  rintro ⟨e⟩
  have h := killed_iso p _ _ e 1
  have h' := one_count_diff p a 1 ha
  rw [if_pos rfl,h,sub_self] at h'
  have hp : 1<(p:ℝ) := by exact_mod_cast (Fact.out : p.Prime).one_lt
  have hpos : 0<((p:ℝ)-1)*(p:ℝ)^(a+1) := mul_pos (sub_pos.mpr hp) (pow_pos (by linarith) _)
  linarith

theorem more_noniso (h b : ℕ) (hh : 3≤h) (hb : 2≤b) :
    ¬Nonempty (Pmore p h b ≃+ Qmore p h b) := by
  rintro ⟨e⟩
  have he := killed_iso p _ _ e 1
  have hp' := more_count_diff p h b 1 hh hb
  rw [if_pos rfl,he,sub_self] at hp'
  have hp : 1<(p:ℝ) := by exact_mod_cast (Fact.out : p.Prime).one_lt
  have hpos : 0<((p:ℝ)-1)*(p:ℝ)^h := mul_pos (sub_pos.mpr hp) (pow_pos (by linarith) _)
  linarith

theorem collision_one (a : ℕ) (ha : 2≤a) :
    moment (Pone p a) (-(a:ℝ)/1)=moment (Qone p a) (-(a:ℝ)/1) := by
  apply sub_eq_zero.mp
  rw [one_moment_diff p a ha]
  norm_num

theorem collision_more (a b : ℕ) (ha : 2*b≤a) (hb : 2≤b) :
    moment (Pmore p (a-2*b+3) b) (-(a:ℝ)/(b:ℝ)) =
      moment (Qmore p (a-2*b+3) b) (-(a:ℝ)/(b:ℝ)) := by
  apply sub_eq_zero.mp
  rw [more_moment_diff p _ b (by omega) hb]
  rw [show a-2*b+3+2*b-3=a by omega,rational_power_root p a b (by omega)]
  ring

structure FinAbelian where
  Carrier : Type
  [group : AddCommGroup Carrier]
  [finite : Fintype Carrier]

attribute [instance] FinAbelian.group FinAbelian.finite

def pack (G : Type) [AddCommGroup G] [Fintype G] : FinAbelian :=
  { Carrier := G, group := inferInstance, finite := inferInstance }

/-- For EVERY negative rational exponent at most -2, explicit finite
abelian p-groups of equal p-power order with equal actual moments,
nonisomorphic by their p-torsion cardinality. Coprimality is unnecessary. -/
theorem all_negative_rational_collisions (a b : ℕ) (hb : 0<b) (ha : 2*b≤a) :
    ∃ G H : FinAbelian, ∃ N : ℕ,
      Fintype.card G.Carrier=p^N ∧ Fintype.card H.Carrier=p^N ∧
      ¬Nonempty (G.Carrier ≃+ H.Carrier) ∧
      moment G.Carrier (-(a:ℝ)/(b:ℝ))=moment H.Carrier (-(a:ℝ)/(b:ℝ)) := by
  by_cases hb1 : b=1
  · subst b
    exact ⟨pack (Pone p a),pack (Qone p a),2*a+2,
      Pone_card p a (by omega),Qone_card p a,one_noniso p a (by omega),by simpa [pack] using collision_one p a (by omega)⟩
  · let h := a-2*b+3
    have hh : 3≤h := by dsimp [h]; omega
    have hb2 : 2≤b := by omega
    exact ⟨pack (Pmore p h b),pack (Qmore p h b),2*h+2*b-2,
      Pmore_card p h b hh,Qmore_card p h b (by omega),
      more_noniso p h b hh hb2,collision_more p a b ha hb2⟩

/-- The separately credited source's -3/2 example. -/
abbrev Pprior := (Fin 2→Cyc p 1) × Cyc p 4
abbrev Qprior := Fin 2→Cyc p 3

theorem Pprior_killed (i : ℕ) :
    killed p (Pprior p) i=p^(min 1 i*2+min 4 i) := by
  simp only [Pprior,killed_prod,killed_fun,cyclic_killed,← pow_mul,← pow_add]

theorem Qprior_killed (i : ℕ) :
    killed p (Qprior p) i=p^(min 3 i*2) := by
  rw [killed_fun,cyclic_killed,← pow_mul]

theorem Pprior_card : Fintype.card (Pprior p)=p^6 := by
  simp [Pprior,Fintype.card_prod,ZMod.card,← pow_add]

theorem Qprior_card : Fintype.card (Qprior p)=p^6 := by
  simp [Qprior,ZMod.card,← pow_mul]

theorem Pprior_annihilate : ∀ x : Pprior p, p^4 • x=0 := by
  apply all_killed_of_card p
  rw [Pprior_card,Pprior_killed]
  rfl

theorem Qprior_annihilate : ∀ x : Qprior p, p^4 • x=0 := by
  apply all_killed_of_card p
  rw [Qprior_card,Qprior_killed]
  rfl

theorem prior_count_diff (i : ℕ) :
    (killed p (Pprior p) i : ℝ)-(killed p (Qprior p) i : ℝ)=
      if i=1 then ((p:ℝ)-1)*(p:ℝ)^2 else
      if i=3 then -(((p:ℝ)-1)*(p:ℝ)^5) else 0 := by
  rw [Pprior_killed,Qprior_killed,Nat.cast_pow,Nat.cast_pow]
  rcases i with _|i
  · simp
  rcases i with _|i
  · norm_num
    ring
  rcases i with _|i
  · norm_num
  rcases i with _|i
  · norm_num
    ring
  · have h1 : min 1 (i+4)*2+min 4 (i+4)=6 := by
      rw [min_eq_left (by omega),min_eq_left (by omega)]
    have h2 : min 3 (i+4)*2=6 := by rw [min_eq_left (by omega)]
    change (p:ℝ)^(min 1 (i+4)*2+min 4 (i+4))-(p:ℝ)^(min 3 (i+4)*2)=_
    rw [h1,h2]
    simp

theorem prior_moment_diff (s : ℝ) :
    moment (Pprior p) s-moment (Qprior p) s =
      ((p:ℝ)-1)*(p:ℝ)^2*((p:ℝ)^s)*(1-(p:ℝ)^s)*
      (1-(p:ℝ)^3*((p:ℝ)^s)^2) := by
  rw [moment_diff_formula p _ _ s 4 ((Pprior_card p).trans (Qprior_card p).symm)
    (Pprior_annihilate p) (Qprior_annihilate p)]
  simp_rw [prior_count_diff]
  rw [weighted_two_spikes _ _ _ 3 4 (by decide) (by decide)]
  ring

theorem prior_noniso : ¬Nonempty (Pprior p ≃+ Qprior p) := by
  rintro ⟨e⟩
  have h := killed_iso p _ _ e 1
  have h' := prior_count_diff p 1
  rw [if_pos rfl,h,sub_self] at h'
  have hp : 1<(p:ℝ) := by exact_mod_cast (Fact.out : p.Prime).one_lt
  have hpos : 0<((p:ℝ)-1)*(p:ℝ)^2 := mul_pos (sub_pos.mpr hp) (pow_pos (by linarith) _)
  linarith

theorem source_prior_negative_three_halves :
    Fintype.card (Pprior p)=p^6 ∧ Fintype.card (Qprior p)=p^6 ∧
    ¬Nonempty (Pprior p ≃+ Qprior p) ∧
    moment (Pprior p) (-3/2)=moment (Qprior p) (-3/2) := by
  refine ⟨Pprior_card p,Qprior_card p,prior_noniso p,?_⟩
  apply sub_eq_zero.mp
  rw [prior_moment_diff]
  have h := rational_power_root p 3 2 (by decide)
  have he : -(3:ℝ)/2=-(3/2) := by ring
  rw [he]
  norm_num at h
  rw [h]
  ring

theorem all_rational_exponents_at_most_minus_two (s : ℚ) (hs : s≤-2) :
    ∃ G H : FinAbelian, ∃ N : ℕ,
      Fintype.card G.Carrier=p^N ∧ Fintype.card H.Carrier=p^N ∧
      ¬Nonempty (G.Carrier ≃+ H.Carrier) ∧
      moment G.Carrier (s:ℝ)=moment H.Carrier (s:ℝ) := by
  let a := s.num.natAbs
  let b := s.den
  have hb : 0<b := s.den_pos
  have hn : s.num≤0 := Rat.num_nonpos.mpr (by linarith)
  have he : (s:ℝ)=-(a:ℝ)/(b:ℝ) := by
    have hn' := congrArg (fun z : ℤ => (z:ℝ)) (Int.eq_neg_natAbs_of_nonpos hn)
    simp only [Int.cast_neg,Int.cast_natCast] at hn'
    rw [Rat.cast_def,hn']
  have hsr : (s:ℝ)≤-2 := by exact_mod_cast hs
  rw [he] at hsr
  have hb' : 0<(b:ℝ) := by exact_mod_cast hb
  have ha' : 2*(b:ℝ)≤(a:ℝ) := by
    have h := (div_le_iff₀ hb').mp hsr
    linarith
  have ha : 2*b≤a := by exact_mod_cast ha'
  rw [he]
  exact all_negative_rational_collisions p a b hb ha

end
end NegativeMoment








#print axioms NegativeMoment.cyclic_kill_dvd
#print axioms NegativeMoment.cyclic_killed
#print axioms NegativeMoment.killed_prod
#print axioms NegativeMoment.killed_fun
#print axioms NegativeMoment.killed_eq_card_filter
#print axioms NegativeMoment.killed_iso
#print axioms NegativeMoment.killed_order
#print axioms NegativeMoment.cyc_annihilate
#print axioms NegativeMoment.sum_cutoff
#print axioms NegativeMoment.moment_formula
#print axioms NegativeMoment.all_killed_of_card
#print axioms NegativeMoment.Pone_killed
#print axioms NegativeMoment.Qone_killed
#print axioms NegativeMoment.Pmore_killed
#print axioms NegativeMoment.Qmore_killed
#print axioms NegativeMoment.Pone_card
#print axioms NegativeMoment.Qone_card
#print axioms NegativeMoment.Pmore_card
#print axioms NegativeMoment.Qmore_card
#print axioms NegativeMoment.one_count_diff
#print axioms NegativeMoment.more_count_diff
#print axioms NegativeMoment.Pone_annihilate
#print axioms NegativeMoment.Qone_annihilate
#print axioms NegativeMoment.Pmore_annihilate
#print axioms NegativeMoment.Qmore_annihilate
#print axioms NegativeMoment.moment_diff_formula
#print axioms NegativeMoment.weighted_two_spikes
#print axioms NegativeMoment.one_moment_diff
#print axioms NegativeMoment.more_moment_diff
#print axioms NegativeMoment.rational_power_root
#print axioms NegativeMoment.one_noniso
#print axioms NegativeMoment.more_noniso
#print axioms NegativeMoment.collision_one
#print axioms NegativeMoment.collision_more
#print axioms NegativeMoment.all_negative_rational_collisions
#print axioms NegativeMoment.Pprior_killed
#print axioms NegativeMoment.Qprior_killed
#print axioms NegativeMoment.Pprior_card
#print axioms NegativeMoment.Qprior_card
#print axioms NegativeMoment.Pprior_annihilate
#print axioms NegativeMoment.Qprior_annihilate
#print axioms NegativeMoment.prior_count_diff
#print axioms NegativeMoment.prior_moment_diff
#print axioms NegativeMoment.prior_noniso
#print axioms NegativeMoment.source_prior_negative_three_halves
#print axioms NegativeMoment.all_rational_exponents_at_most_minus_two
