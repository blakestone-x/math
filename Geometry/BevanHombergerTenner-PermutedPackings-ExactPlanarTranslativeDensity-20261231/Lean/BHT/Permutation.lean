import BHT.Lattice
namespace BHT
noncomputable section

theorem bezout (m k h : ℤ) (hm : m=2*k+1) :
    (1-2*h)*m+2*(m*h-k)=1 := by rw [hm]; ring

theorem inv_mod (n : ℕ) (m k h : ℤ) (hm : m=2*k+1)
    (hn : (n:ℤ)=m*h-k) : ((1-2*h:ℤ):ZMod n)*(m:ZMod n)=1 := by
  have hh := bezout m k h hm
  rw [← hn] at hh
  have hc := congrArg (fun z : ℤ => (z:ZMod n)) hh
  push_cast at hc
  simpa using hc

def residuePerm (n : ℕ) (m k h : ℤ) (hm : m=2*k+1)
    (hn : (n:ℤ)=m*h-k) : Equiv.Perm (ZMod n) where
  toFun x := ((1-2*h:ℤ):ZMod n)*x
  invFun y := (m:ZMod n)*y
  left_inv x := by dsimp; rw [← mul_assoc,mul_comm (m:ZMod n),inv_mod n m k h hm hn,one_mul]
  right_inv x := by dsimp; rw [← mul_assoc,inv_mod n m k h hm hn,one_mul]

def permutation (n : ℕ) [NeZero n] (m k h : ℤ)
    (hm : m=2*k+1) (hn : (n:ℤ)=m*h-k) : Equiv.Perm (Fin n) :=
  (ZMod.finEquiv n).toEquiv.trans ((residuePerm n m k h hm hn).trans (ZMod.finEquiv n).toEquiv.symm)

theorem finEquiv_val (n : ℕ) [NeZero n] (i : Fin n) :
    ZMod.finEquiv n i = (i.val:ZMod n) := by
  cases n with
  | zero => exact (NeZero.ne 0 rfl).elim
  | succ n =>
    change (i:ZMod (n+1)) = (i.val:ZMod (n+1))
    exact (Fin.natCast_eq_mk (by exact i.isLt)).symm

theorem perm_congruence (n : ℕ) [NeZero n] (m k h : ℤ)
    (hm : m=2*k+1) (hn : (n:ℤ)=m*h-k) (i : Fin n) :
    (i.val:ZMod n) = (m:ZMod n)*((permutation n m k h hm hn i).val:ZMod n) := by
  rw [← finEquiv_val,← finEquiv_val]
  change ZMod.finEquiv n i = (m:ZMod n)*
    (ZMod.finEquiv n ((ZMod.finEquiv n).symm (residuePerm n m k h hm hn (ZMod.finEquiv n i))))
  rw [RingEquiv.apply_symm_apply]
  change ZMod.finEquiv n i = (m:ZMod n) * (((1-2*h:ℤ):ZMod n)*ZMod.finEquiv n i)
  rw [← mul_assoc,mul_comm (m:ZMod n),inv_mod n m k h hm hn,one_mul]

def plot {n : ℕ} (σ : Equiv.Perm (Fin n)) (i : Fin n) : Plane :=
    vec ((i.val:ℝ)+1) (((σ i).val:ℝ)+1)

theorem plot_bounds {n : ℕ} (σ : Equiv.Perm (Fin n)) (i : Fin n) :
    1 ≤ (plot σ i).fst ∧ (plot σ i).fst ≤ n ∧
    1 ≤ (plot σ i).snd ∧ (plot σ i).snd ≤ n := by
  change 1 ≤ (i.val:ℝ)+1 ∧ (i.val:ℝ)+1 ≤ (n:ℝ) ∧
    1 ≤ ((σ i).val:ℝ)+1 ∧ ((σ i).val:ℝ)+1 ≤ (n:ℝ)
  have h1 : i.val+1 ≤ n := i.isLt
  have h2 : (σ i).val+1 ≤ n := (σ i).isLt
  exact ⟨by linarith [Nat.cast_nonneg (α:=ℝ) i.val],by exact_mod_cast h1,by linarith [Nat.cast_nonneg (α:=ℝ) (σ i).val],by exact_mod_cast h2⟩

theorem perm_difference_lattice (n : ℕ) [NeZero n] (m k h : ℤ)
    (hm : m=2*k+1) (hn : (n:ℤ)=m*h-k) {i i' : Fin n} (hi : i≠i') :
    ∃ j l : ℤ, (j≠0 ∨ l≠0) ∧
      plot (permutation n m k h hm hn) i - plot (permutation n m k h hm hn) i'
        = latticeVec m k h j l := by
  let σ := permutation n m k h hm hn
  let x : ℤ := (i.val:ℤ)-i'.val
  let y : ℤ := ((σ i).val:ℤ)-(σ i').val
  have hc : ((x-m*y:ℤ):ZMod n)=0 := by
    dsimp [x,y,σ]
    push_cast
    rw [perm_congruence n m k h hm hn i,perm_congruence n m k h hm hn i']
    ring
  rcases (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp hc with ⟨d,hd⟩
  let l := -d
  let j := y-h*l
  have hX : x=m*j+k*l := by dsimp [j,l]; rw [hn] at hd; linarith only [hd]
  have hY : y=j+h*l := by simp [j]
  have hne : j≠0 ∨ l≠0 := by
    by_contra! h
    rw [h.1,h.2] at hX
    simp at hX
    have hh : i.val=i'.val := by dsimp [x] at hX; omega
    exact hi (Fin.ext hh)
  refine ⟨j,l,hne,?_⟩
  rw [plot,plot,vec_sub,latticeVec]
  congr 1
  · have hr : (x:ℝ)=(m:ℝ)*(j:ℝ)+(k:ℝ)*(l:ℝ) := by exact_mod_cast hX
    dsimp [x] at hr; push_cast at hr; linarith
  · have hr : (y:ℝ)=(j:ℝ)+(h:ℝ)*(l:ℝ) := by exact_mod_cast hY
    dsimp [y,σ] at hr; push_cast at hr; linarith

theorem plot_min_dist (n : ℕ) [NeZero n] (m k h : ℤ)
    (hm : m=2*k+1) (hn : (n:ℤ)=m*h-k) (hm2 : 2≤m)
    (he : |(h:ℝ)-Real.sqrt 3*(m:ℝ)/2| ≤ 1/2) {i i' : Fin n} (hi : i≠i') :
    (m:ℝ)-2 ≤ dist (plot (permutation n m k h hm hn) i)
      (plot (permutation n m k h hm hn) i') := by
  rcases perm_difference_lattice n m k h hm hn hi with ⟨j,l,hjl,heq⟩
  rw [dist_eq_norm,heq]
  exact lattice_min m k h j l hm hm2 he hjl

end
end BHT

#print axioms BHT.bezout
#print axioms BHT.inv_mod
#print axioms BHT.finEquiv_val
#print axioms BHT.perm_congruence
#print axioms BHT.plot_bounds
#print axioms BHT.perm_difference_lattice
#print axioms BHT.plot_min_dist
