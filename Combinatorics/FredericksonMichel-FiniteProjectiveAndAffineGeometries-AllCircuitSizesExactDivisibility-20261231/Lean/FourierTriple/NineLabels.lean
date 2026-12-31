import PrimeLabels
namespace CircuitCertificate
variable {E:Type*} [Field E]
theorem nine_label_powers_injective (r:E) (hr0:r≠0)
    (hr:r^9=1) (hne:r^3≠1) : Function.Injective (fun i:Fin 9=>r^(i:ℕ)) := by
  let u : Eˣ:=Units.mk0 r hr0
  have hu:u^9=1 := Units.ext hr
  have hdiv:=orderOf_dvd_iff_pow_eq_one.mpr hu
  have hpos:0<orderOf u:=Nat.pos_of_dvd_of_pos hdiv (by decide)
  have hle:=Nat.le_of_dvd (by decide :0<9) hdiv
  have hord : orderOf u=1∨orderOf u=3∨orderOf u=9 := by
    let a:=orderOf u
    change a=1∨a=3∨a=9
    change a∣9 at hdiv
    change 0<a at hpos
    change a≤9 at hle
    interval_cases a <;> (first | decide | norm_num at hdiv)
  have h3:u^3≠1:=fun h=>hne (congrArg Units.val h)
  have hh:=pow_orderOf_eq_one u
  rcases hord with h|h|h
  · rw [h,pow_one] at hh
    exact False.elim (h3 (by rw [hh]; simp))
  · rw [h] at hh; contradiction
  · intro i j he
    have hh:u^(i:ℕ)=u^(j:ℕ) := Units.ext he
    have hm:=pow_eq_pow_iff_modEq.mp hh
    rw [h,Nat.ModEq,Nat.mod_eq_of_lt i.isLt,Nat.mod_eq_of_lt j.isLt] at hm
    exact Fin.ext hm
#print axioms nine_label_powers_injective
end CircuitCertificate
