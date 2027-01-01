import ExactUniformFour
namespace Crossing
open Classical
def residueCompress (k r₀ z:ℤ) : ℤ :=2*(z/k)+(if z%k=r₀ then 0 else 1)
theorem residueCompress_strict {k r₀ r₁ x y:ℤ} (hk:0<k) (hr:r₀<r₁)
    (hx:x%k=r₀∨x%k=r₁) (hy:y%k=r₀∨y%k=r₁) (hxy:x<y) :
    residueCompress k r₀ x<residueCompress k r₀ y := by
  have hq:=Int.ediv_le_ediv hk hxy.le
  have Hx:=Int.mul_ediv_add_emod x k
  have Hy:=Int.mul_ediv_add_emod y k
  unfold residueCompress
  by_cases H:x/k=y/k
  · rw [H] at Hx
    rcases hx with hx|hx <;> rcases hy with hy|hy <;> simp [hx,hy,hr.ne'] <;> omega
  · split_ifs <;> omega
theorem residueCompress_gap {k r₀ r₁ x y:ℤ} (hk:0<k) (hr:r₀<r₁)
    (hx:x%k=r₀∨x%k=r₁) (hy:y%k=r₀∨y%k=r₁)
    (H:residueCompress k r₀ x+2≤residueCompress k r₀ y) :
    x+k≤y := by
  have Hx:=Int.mul_ediv_add_emod x k
  have Hy:=Int.mul_ediv_add_emod y k
  have hxr:0≤x%k:=Int.emod_nonneg _ hk.ne'
  have hyr:0≤y%k:=Int.emod_nonneg _ hk.ne'
  have hxr':x%k<k:=Int.emod_lt_of_pos _ hk
  have hyr':y%k<k:=Int.emod_lt_of_pos _ hk
  have hq:x/k+1≤y/k:=by unfold residueCompress at H; split_ifs at H <;> omega
  by_cases hq2:x/k+2≤y/k
  · have Hq:=mul_le_mul_of_nonneg_left hq2 hk.le
    rw [mul_add] at Hq
    omega
  · have hqeq:y/k=x/k+1:=by omega
    rw [hqeq,mul_add,mul_one] at Hy
    unfold residueCompress at H
    rcases hx with hx|hx <;> rcases hy with hy|hy <;> simp [hx,hy,hr.ne'] at H <;> omega
end Crossing

#print axioms Crossing.residueCompress
#print axioms Crossing.residueCompress_strict
#print axioms Crossing.residueCompress_gap
