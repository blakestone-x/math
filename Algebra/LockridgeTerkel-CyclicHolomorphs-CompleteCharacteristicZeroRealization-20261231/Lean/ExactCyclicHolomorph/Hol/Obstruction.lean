import Hol.Two
namespace HolReal
variable {R : Type*} [Ring R]

theorem square_zero_power (x : R) (hx : x*x=0) (n : ℕ) :
    (1+x)^n = 1+n•x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ,ih,succ_nsmul]
    have h : (n•x)*x=0 := by rw [smul_mul_assoc,hx,nsmul_zero]
    noncomm_ring [h]

theorem square_zero_torsion [Finite Rˣ] (x : R) (hx : x*x=0) :
    ∃ n : ℕ, 0<n ∧ n•x=0 := by
  let u : Rˣ := ⟨1+x,1-x,by noncomm_ring [hx],by noncomm_ring [hx]⟩
  have h := congrArg Units.val (pow_orderOf_eq_one u)
  change ((1+x)^orderOf u)=1 at h
  rw [square_zero_power x hx] at h
  exact ⟨orderOf u,orderOf_pos u,by simpa using h⟩

theorem no_quaternion_reflection [CharZero R] [Finite Rˣ]
    (h s : Rˣ) (_hh : (h:R)^2 = -1) (hs : (s:R)^2 = 1)
    (hsh : (s:R)*(h:R)*(s:R)=-(h:R)) : False := by
  let H := (h:R)
  let S := (s:R)
  have hS : S*S=1 := by simpa [pow_two] using hs
  have hHS : S*H=-(H*S) := by
    change S*H*S=-H at hsh
    calc S*H=(S*H*S)*S := by rw [mul_assoc,mul_assoc,hS,mul_one]
      _=-(H*S) := by rw [hsh,neg_mul]
  let p := (1+S)*H*(1-S)
  let q := (1-S)*H*(1+S)
  have hpm : p*p=0 := by
    have hc : (1-S)*(1+S)=0 := by noncomm_ring [hS]
    dsimp [p]
    calc _ = (1+S)*H*((1-S)*(1+S))*H*(1-S) := by noncomm_ring
      _=0 := by rw [hc]; simp
  have hqm : q*q=0 := by
    have hc : (1+S)*(1-S)=0 := by noncomm_ring [hS]
    dsimp [q]
    calc _ = (1-S)*H*((1+S)*(1-S))*H*(1+S) := by noncomm_ring
      _=0 := by rw [hc]; simp
  have hpq : p+q=4•H := by
    have h' : S*H*S=-H := hsh
    dsimp [p,q]
    noncomm_ring [h']
  obtain ⟨m,hm,hp⟩ := square_zero_torsion p hpm
  obtain ⟨n,hn,hq⟩ := square_zero_torsion q hqm
  have hp' : (m*n)•p=0 := by rw [mul_nsmul,hp,nsmul_zero]
  have hq' : (m*n)•q=0 := by rw [Nat.mul_comm,mul_nsmul,hq,nsmul_zero]
  have hzero : (m*n*4)•H=0 := by
    rw [Nat.mul_comm (m*n) 4,mul_nsmul,←hpq,nsmul_add,hp',hq',add_zero]
  have hz := congrArg (fun x : R=>x*(↑h⁻¹:R)) hzero
  change ((m*n*4)•H)*(↑h⁻¹:R)=0*(↑h⁻¹:R) at hz
  rw [zero_mul,smul_mul_assoc] at hz
  change (m*n*4)•((h:R)*(↑h⁻¹:R))=0 at hz
  rw [Units.mul_inv,nsmul_one] at hz
  exact (Nat.ne_of_gt (Nat.mul_pos (Nat.mul_pos hm hn) (by decide : 0<4))) (by exact_mod_cast hz)

end HolReal

#print axioms HolReal.square_zero_power
#print axioms HolReal.square_zero_torsion
#print axioms HolReal.no_quaternion_reflection
