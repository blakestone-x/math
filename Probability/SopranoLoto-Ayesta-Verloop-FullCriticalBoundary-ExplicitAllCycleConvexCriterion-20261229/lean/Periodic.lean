import Global
namespace CycleReplay
open Finset
open scoped BigOperators

def periodicPrefix (p : List ℤ) (n : ℕ) : List ℤ :=
  (List.replicate (n/p.length) p).flatten ++ p.take (n%p.length)

theorem flatten_repeat_sum (p : List ℤ) (m : ℕ) :
    (List.replicate m p).flatten.sum=(m : ℤ)*p.sum := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.replicate_succ,List.flatten_cons,List.sum_append,ih]
    push_cast
    ring

theorem flatten_repeat_length (p : List ℤ) (m : ℕ) :
    (List.replicate m p).flatten.length=p.length*m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.replicate_succ,List.flatten_cons,List.length_append,ih,Nat.mul_succ]
    omega

theorem periodicPrefix_length (p : List ℤ) (n : ℕ) (hp : 0<p.length) :
    (periodicPrefix p n).length=n := by
  unfold periodicPrefix
  rw [List.length_append,flatten_repeat_length,List.length_take,
    Nat.min_eq_left (Nat.mod_lt _ hp).le]
  have h := Nat.mod_add_div n p.length
  omega

theorem sum_center (l : List ℤ) (lam : ℤ) :
    (l.map (fun x => x-lam)).sum=l.sum-(l.length : ℤ)*lam := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.map_cons,List.sum_cons,ih,List.sum_cons,List.length_cons]
    push_cast
    ring

theorem balanced_period_discrepancy (p : List ℤ) (n : ℕ) (lam D : ℤ)
    (hp : 0<p.length) (hD : 0≤D)
    (hbal : p.sum=(p.length : ℤ)*lam)
    (hb : ∀ x∈p, |x-lam|≤D) :
    |(periodicPrefix p n).sum-(n : ℤ)*lam|≤(p.length : ℤ)*D := by
  have hm : n%p.length<p.length := Nat.mod_lt _ hp
  have hn : (n%p.length : ℕ)+(p.length)*(n/p.length)=n := Nat.mod_add_div _ _
  have hn' : (n%p.length : ℤ)+(p.length : ℤ)*(n/p.length : ℤ)=(n : ℤ) := by exact_mod_cast hn
  let r := p.take (n%p.length)
  have hr : r.length=n%p.length := by simp [r,hm.le]
  have hbound := bounded_list_sum D (r.map (fun x => x-lam)) (fun y hy => by
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    exact hb x (List.mem_of_mem_take hx))
  rw [sum_center,List.length_map,hr] at hbound
  unfold periodicPrefix
  rw [List.sum_append,flatten_repeat_sum,hbal,←hn']
  change |(n/p.length : ℤ)*((p.length : ℤ)*lam)+r.sum -
      ((n%p.length : ℤ)+(p.length : ℤ)*(n/p.length : ℤ))*lam|≤_
  have he : (n/p.length : ℤ)*((p.length : ℤ)*lam)+r.sum -
      ((n%p.length : ℤ)+(p.length : ℤ)*(n/p.length : ℤ))*lam =
      r.sum-(n%p.length : ℤ)*lam := by ring
  rw [he]
  exact hbound.trans (mul_le_mul_of_nonneg_right (by exact_mod_cast hm.le) hD)

theorem safe_credit (q B service slots lam : ℤ) (hq : B≤q)
    (h : |service-slots*lam|≤B) :
    0≤q+slots*lam-service ∧ q+slots*lam-service≤q+B := by
  rw [abs_le] at h
  constructor <;> linarith

end CycleReplay

#print axioms CycleReplay.flatten_repeat_sum
#print axioms CycleReplay.flatten_repeat_length
#print axioms CycleReplay.periodicPrefix_length
#print axioms CycleReplay.sum_center
#print axioms CycleReplay.balanced_period_discrepancy
#print axioms CycleReplay.safe_credit
