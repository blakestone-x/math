import LewisTable
namespace Lewis
set_option maxRecDepth 10000
set_option maxHeartbeats 0
def genInv (j : Fin 3) := if j.val < 2 then iterate (gen j) 2 else gen j
theorem genInv_cert : ∀ j : Fin 3, ∀ x : Fin 10,
  genInv j (gen j x) = x ∧ gen j (genInv j x) = x := by decide
def generator (j : Fin 3) : Equiv.Perm (Fin 10) := {
  toFun := gen j
  invFun := genInv j
  left_inv := fun x => (genInv_cert j x).1
  right_inv := fun x => (genInv_cert j x).2 }
theorem alpha_inv_cert : ∀ x : Fin 10, aiFun (aFun x) = x ∧ aFun (aiFun x) = x := by decide
def alpha : Equiv.Perm (Fin 10) := {
  toFun := aFun
  invFun := aiFun
  left_inv := fun x => (alpha_inv_cert x).1
  right_inv := fun x => (alpha_inv_cert x).2 }
def S : Subgroup (Equiv.Perm (Fin 10)) := Subgroup.closure (Set.range generator)
theorem generator_mem (j : Fin 3) : generator j ∈ S := Subgroup.subset_closure ⟨j,rfl⟩
theorem row0 : ∀ x : Fin 10, row 0 x = x := by decide
def HasRow (p : Equiv.Perm (Fin 10)) := ∃ i : Fin 360, ∀ x, p x = row i x
theorem hasRow_one : HasRow 1 := ⟨0,fun x => (row0 x).symm⟩
theorem hasRow_mul (j : Fin 3) (p : Equiv.Perm (Fin 10)) (hp : HasRow p) :
    HasRow (generator j * p) := by
  obtain ⟨i,hi⟩ := hp
  refine ⟨⟨step i j,(transition_cert i j).1⟩,?_⟩
  intro x
  change gen j (p x) = row (step i j) x
  rw [hi x, (transition_cert i j).2 x]
theorem hasRow_inv_mul (j : Fin 3) (p : Equiv.Perm (Fin 10)) (hp : HasRow p) :
    HasRow ((generator j)⁻¹ * p) := by
  by_cases h : j.val < 2
  · have he : (generator j)⁻¹ * p = generator j * (generator j * p) := by
      apply Equiv.ext; intro x
      change genInv j (p x) = gen j (gen j (p x))
      simp [genInv,h,iterate]
    rw [he]
    exact hasRow_mul j _ (hasRow_mul j _ hp)
  · have he : (generator j)⁻¹ * p = generator j * p := by
      apply Equiv.ext; intro x
      change genInv j (p x) = gen j (p x)
      simp [genInv,h]
    rw [he]
    exact hasRow_mul j _ hp
theorem mem_hasRow (p : Equiv.Perm (Fin 10)) (hp : p ∈ S) : HasRow p := by
  unfold S at hp
  induction hp using Subgroup.closure_induction_left with
  | one => exact hasRow_one
  | mul_left x hx y hy ih =>
      obtain ⟨j,rfl⟩ := hx
      exact hasRow_mul j y ih
  | inv_mul_cancel x hx y hy ih =>
      obtain ⟨j,rfl⟩ := hx
      exact hasRow_inv_mul j y ih
theorem row_realized (i : Fin 360) : ∃ p : Equiv.Perm (Fin 10), p ∈ S ∧ ∀ x, p x = row i x := by
  suffices h : ∀ n : Nat, ∀ hn : n < 360, ∃ p : Equiv.Perm (Fin 10), p ∈ S ∧ ∀ x, p x = row n x by exact h i i.isLt
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn
    let i : Fin 360 := ⟨n,hn⟩
    rcases predecessor_cert i with hz|⟨hlt,he⟩
    · have hn0 : n = 0 := hz
      subst n
      exact ⟨1,S.one_mem,fun x => (row0 x).symm⟩
    · let k := predCode n / 3
      let j : Fin 3 := ⟨predCode n % 3,Nat.mod_lt _ (by decide)⟩
      have hk : k < n := hlt
      obtain ⟨p,hp,hrow⟩ := ih k hk (lt_trans hk hn)
      refine ⟨generator j * p,S.mul_mem (generator_mem j) hp,?_⟩
      intro x
      change gen j (p x) = row n x
      rw [hrow x]
      have hh := (transition_cert ⟨k,lt_trans hk hn⟩ j).2 x
      change row (step k j) x = gen j (row k x) at hh
      have hstep : step k j = n := he
      rw [hstep] at hh
      exact hh.symm
theorem hasRow_mem (p : Equiv.Perm (Fin 10)) (hp : HasRow p) : p ∈ S := by
  obtain ⟨i,hi⟩ := hp
  obtain ⟨q,hq,hqr⟩ := row_realized i
  have h : p=q := by apply Equiv.ext; intro x; rw [hi,hqr]
  simpa [h] using hq
theorem mem_iff (p : Equiv.Perm (Fin 10)) : p ∈ S ↔ HasRow p := ⟨mem_hasRow p,hasRow_mem p⟩
theorem pow_apply_iterate (p : Equiv.Perm (Fin 10)) (n : Nat) (x : Fin 10) :
    (p^n) x = iterate p n x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ']; change p ((p^n) x) = p (iterate p n x); rw [ih]
theorem alpha_not_mem : alpha ∉ S := by
  intro h
  obtain ⟨i,hi⟩ := mem_hasRow alpha h
  obtain ⟨x,hx⟩ := outer_absent_cert i
  exact hx ((hi x).symm)
theorem alpha_sq_cert : ∀ x : Fin 10, aFun (aFun x) = row 226 x := by decide
theorem alpha_sq_mem : alpha^2 ∈ S := hasRow_mem _ ⟨226,fun x => alpha_sq_cert x⟩
theorem alpha_four : alpha^4 = 1 := by
  apply Equiv.ext; intro x
  rw [pow_apply_iterate]
  exact (show ∀ x : Fin 10, iterate aFun 4 x = x from by decide) x
theorem outer_order_bound (p : Equiv.Perm (Fin 10)) (hp : p ∈ S) :
    (p*alpha)^8 = 1 ∧ (p*alpha)^2 ≠ 1 := by
  obtain ⟨i,hi⟩ := mem_hasRow p hp
  have hfun : (⇑(p*alpha) : Fin 10 → Fin 10) = fun x => row i (aFun x) := by
    funext x; exact hi (aFun x)
  obtain ⟨h8,x,h2⟩ := outer_cert i
  constructor
  · apply Equiv.ext; intro x
    rw [pow_apply_iterate,hfun]
    exact h8 x
  · intro h
    apply h2
    rw [←hfun,←pow_apply_iterate,h]
    rfl
def fadd (x y : Nat) : Nat := (x%3+y%3)%3 + 3*((x/3+y/3)%3)
def fmul (x y : Nat) : Nat := (x%3*(y%3)+2*(x/3)*(y/3))%3 +
  3*((x%3*(y/3)+y%3*(x/3))%3)
def fpow (x : Nat) : Nat → Nat
| 0 => 1
| n+1 => fmul x (fpow x n)
def translation (a : Nat) (x : Fin 10) : Fin 10 :=
  if x.val = 9 then 9 else Fin.ofNat 10 (fadd a x.val)
def inversion (x : Fin 10) : Fin 10 :=
  if x.val=9 then 0 else if x.val=0 then 9 else Fin.ofNat 10 (fmul 2 (fpow x.val 7))
def sourceAlpha (x : Fin 10) : Fin 10 :=
  if x.val=9 then 9 else Fin.ofNat 10 (fmul 4 (fpow x.val 3))
theorem source_generators :
  gen 0 = translation 1 ∧ gen 1 = translation 3 ∧ gen 2 = inversion ∧ aFun = sourceAlpha := by
  constructor
  · funext x; exact (show ∀ x : Fin 10, gen 0 x=translation 1 x from by decide) x
  constructor
  · funext x; exact (show ∀ x : Fin 10, gen 1 x=translation 3 x from by decide) x
  constructor
  · funext x; exact (show ∀ x : Fin 10, gen 2 x=inversion x from by decide) x
  · funext x; exact (show ∀ x : Fin 10, aFun x=sourceAlpha x from by decide) x
theorem conjugate_cert : ∀ j : Fin 3, ∀ x : Fin 10,
  aFun (gen j (aiFun x)) = row (#[5,13,333] : Array Nat)[j.val]! x ∧
  aiFun (gen j (aFun x)) = row (#[25,11,333] : Array Nat)[j.val]! x := by decide
theorem conjugate_generator (j : Fin 3) :
    alpha * generator j * alpha⁻¹ ∈ S ∧ alpha⁻¹ * generator j * alpha ∈ S := by
  constructor
  · refine hasRow_mem _ ⟨⟨(#[5,13,333] : Array Nat)[j.val]!,?_⟩,?_⟩
    · exact (show ∀ j : Fin 3, (#[5,13,333] : Array Nat)[j.val]! < 360 from by decide) j
    · exact fun x => (conjugate_cert j x).1
  · refine hasRow_mem _ ⟨⟨(#[25,11,333] : Array Nat)[j.val]!,?_⟩,?_⟩
    · exact (show ∀ j : Fin 3, (#[25,11,333] : Array Nat)[j.val]! < 360 from by decide) j
    · exact fun x => (conjugate_cert j x).2
theorem conj_closed (a : Equiv.Perm (Fin 10))
    (hg : ∀ j : Fin 3, a * generator j * a⁻¹ ∈ S)
    (p : Equiv.Perm (Fin 10)) (hp : p ∈ S) : a*p*a⁻¹ ∈ S := by
  unfold S at hp
  induction hp using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨j,rfl⟩ := hx
    exact hg j
  | one => simp
  | mul x y hx hy ihx ihy =>
    have he : a*(x*y)*a⁻¹ = (a*x*a⁻¹)*(a*y*a⁻¹) := by group
    rw [he]
    exact S.mul_mem ihx ihy
  | inv x hx ih =>
    have he : a*x⁻¹*a⁻¹ = (a*x*a⁻¹)⁻¹ := by group
    rw [he]
    exact S.inv_mem ih
theorem alpha_normalizes (p : Equiv.Perm (Fin 10)) (hp : p ∈ S) :
    alpha*p*alpha⁻¹ ∈ S ∧ alpha⁻¹*p*alpha ∈ S := by
  refine ⟨conj_closed alpha (fun j => (conjugate_generator j).1) p hp,?_⟩
  have h := conj_closed alpha⁻¹ (fun j => by simpa using (conjugate_generator j).2) p hp
  simpa using h
def block (a b : Equiv.Perm (Fin 10)) : Equiv.Perm (Fin 10 ⊕ Fin 10) := Equiv.sumCongr a b
def beta : Equiv.Perm (Fin 10 ⊕ Fin 10) := {
  toFun := fun x => match x with | .inl i => .inr i | .inr j => .inl (alpha j)
  invFun := fun x => match x with | .inl i => .inr (alpha⁻¹ i) | .inr j => .inl j
  left_inv := by intro x; cases x <;> simp
  right_inv := by intro x; cases x <;> simp }
theorem beta_sq : beta^2 = block alpha alpha := by
  apply Equiv.ext; intro x
  cases x <;> rfl
theorem block_mul (a b c d : Equiv.Perm (Fin 10)) : block a b * block c d = block (a*c) (b*d) := by
  apply Equiv.ext; intro x; cases x <;> rfl
theorem block_one : block 1 1 = 1 := by apply Equiv.ext; intro x; cases x <;> rfl
theorem block_pow (a b : Equiv.Perm (Fin 10)) (n : Nat) :
  (block a b)^n = block (a^n) (b^n) := by
  induction n with
  | zero => simpa using block_one.symm
  | succ n ih => rw [pow_succ,ih,block_mul,pow_succ,pow_succ]
theorem beta_four : beta^4 = block (alpha^2) (alpha^2) := by
  rw [show (4:Nat)=2*2 by decide,pow_mul,beta_sq,block_pow]
theorem beta_eight : beta^8 = 1 := by
  rw [show (8:Nat)=2*4 by decide,pow_mul,beta_sq,block_pow,alpha_four,block_one]
theorem twist_sq (a b : Equiv.Perm (Fin 10)) :
  (block a b * beta)^2 = block (a*alpha*b) (b*a*alpha) := by
  apply Equiv.ext; intro x; cases x <;> rfl
theorem twist_pow (a b : Equiv.Perm (Fin 10)) (ha : a∈S) (hb : b∈S) :
    (block a b * beta)^16 = 1 := by
  have h1 : a*alpha*b = (a*(alpha*b*alpha⁻¹))*alpha := by group
  have h2 := (outer_order_bound (a*(alpha*b*alpha⁻¹)) (S.mul_mem ha (alpha_normalizes b hb).1)).1
  have h3 := (outer_order_bound (b*a) (S.mul_mem hb ha)).1
  rw [show (16:Nat)=2*8 by decide,pow_mul,twist_sq,h1,block_pow,h2,h3,block_one]
theorem twist_not_four (a b : Equiv.Perm (Fin 10)) (ha : a∈S) (hb : b∈S) :
    (block a b * beta)^4 ≠ 1 := by
  intro h
  have hh : (block a b * beta)^4 = block ((a*alpha*b)^2) ((b*a*alpha)^2) := by
    rw [show (4:Nat)=2*2 by decide,pow_mul,twist_sq,block_pow]
  rw [hh] at h
  apply (outer_order_bound (b*a) (S.mul_mem hb ha)).2
  apply Equiv.ext; intro x
  have hx := DFunLike.congr_fun h (Sum.inr x)
  exact Sum.inr.inj hx
theorem beta_conj (a b : Equiv.Perm (Fin 10)) :
  beta * block a b * beta⁻¹ = block (alpha*b*alpha⁻¹) a := by
  apply Equiv.ext; intro x; cases x <;> rfl
theorem beta_inv_conj (a b : Equiv.Perm (Fin 10)) :
  beta⁻¹ * block a b * beta = block b (alpha⁻¹*a*alpha) := by
  apply Equiv.ext; intro x; cases x <;> rfl
def L : Subgroup (Equiv.Perm (Fin 10 ⊕ Fin 10)) where
  carrier := {p | ∃ a b : Equiv.Perm (Fin 10), a∈S ∧ b∈S ∧ p=block a b}
  one_mem' := ⟨1,1,S.one_mem,S.one_mem,block_one.symm⟩
  mul_mem' := by
    rintro x y ⟨a,b,ha,hb,rfl⟩ ⟨c,d,hc,hd,rfl⟩
    exact ⟨a*c,b*d,S.mul_mem ha hc,S.mul_mem hb hd,block_mul a b c d⟩
  inv_mem' := by
    rintro x ⟨a,b,ha,hb,rfl⟩
    refine ⟨a⁻¹,b⁻¹,S.inv_mem ha,S.inv_mem hb,?_⟩
    apply Equiv.ext; intro x; cases x <;> rfl
theorem block_mem (a b : Equiv.Perm (Fin 10)) (ha : a∈S) (hb : b∈S) :
    block a b ∈ L := ⟨a,b,ha,hb,rfl⟩
theorem beta_normalizes_L (x : Equiv.Perm (Fin 10 ⊕ Fin 10)) (hx : x ∈ L) :
    beta*x*beta⁻¹ ∈ L ∧ beta⁻¹*x*beta ∈ L := by
  obtain ⟨a,b,ha,hb,rfl⟩ := hx
  rw [beta_conj,beta_inv_conj]
  exact ⟨block_mem _ _ (alpha_normalizes b hb).1 ha,block_mem _ _ hb (alpha_normalizes a ha).2⟩
theorem beta_pow_normalizes_L (n : Nat) (x : Equiv.Perm (Fin 10 ⊕ Fin 10)) (hx : x∈L) :
    beta^n*x*(beta^n)⁻¹ ∈ L := by
  induction n with
  | zero => simpa
  | succ n ih =>
    rw [pow_succ']
    have he : beta*beta^n*x*(beta*beta^n)⁻¹ = beta*(beta^n*x*(beta^n)⁻¹)*beta⁻¹ := by group
    rw [he]; exact (beta_normalizes_L _ ih).1
theorem beta_four_mem : beta^4 ∈ L := by
  rw [beta_four]
  exact block_mem _ _ alpha_sq_mem alpha_sq_mem
theorem beta_sq_not_mem : beta^2 ∉ L := by
  rw [beta_sq]
  rintro ⟨a,b,ha,hb,h⟩
  have he : alpha=a := by
    apply Equiv.ext; intro x
    have hx := DFunLike.congr_fun h (Sum.inl x)
    exact Sum.inl.inj hx
  exact alpha_not_mem (he ▸ ha)
theorem beta_not_mem : beta ∉ L := by
  rintro ⟨a,b,ha,hb,h⟩
  have hx := DFunLike.congr_fun h (Sum.inl (0 : Fin 10))
  cases hx
theorem twist_three_pow (a b : Equiv.Perm (Fin 10)) (ha : a∈S) (hb : b∈S) :
    (block a b * beta^3)^16 = 1 ∧ (block a b * beta^3)^4 ≠ 1 := by
  have he : block a b * beta^3 = block (a*alpha) (b*alpha) * beta := by
    rw [show (3:Nat)=2+1 by decide,pow_add,beta_sq,pow_one,←mul_assoc,block_mul]
  have h1 : (a*alpha)*alpha*(b*alpha) = (a*alpha^2*b)*alpha := by rw [pow_two]; group
  have h2 : (b*alpha)*(a*alpha)*alpha = (b*(alpha*a*alpha⁻¹)*alpha^2)*alpha := by rw [pow_two]; group
  have h3 := outer_order_bound (a*alpha^2*b) (S.mul_mem (S.mul_mem ha alpha_sq_mem) hb)
  have h4 := outer_order_bound (b*(alpha*a*alpha⁻¹)*alpha^2)
    (S.mul_mem (S.mul_mem hb (alpha_normalizes a ha).1) alpha_sq_mem)
  constructor
  · rw [he,show (16:Nat)=2*8 by decide,pow_mul,twist_sq,h1,h2,block_pow,h3.1,h4.1,block_one]
  · rw [he,show (4:Nat)=2*2 by decide,pow_mul,twist_sq,h1,h2,block_pow]
    intro h
    apply h4.2
    apply Equiv.ext; intro x
    exact Sum.inr.inj (DFunLike.congr_fun h (Sum.inr x))
theorem odd_twist (l : Equiv.Perm (Fin 10 ⊕ Fin 10)) (hl : l∈L) (j : Nat) (hj : j%2=1) :
    (l*beta^j)^16=1 ∧ (l*beta^j)^4≠1 := by
  have hr : j%4=1 ∨ j%4=3 := by omega
  have hdecomp : j = 4*(j/4)+j%4 := by omega
  have hpow : (beta^4)^(j/4) ∈ L := L.pow_mem beta_four_mem _
  have hmem : l*(beta^4)^(j/4) ∈ L := L.mul_mem hl hpow
  obtain ⟨a,b,ha,hb,hab⟩ := hmem
  have he : l*beta^j = block a b*beta^(j%4) := by
    calc
      l*beta^j = l*beta^(4*(j/4)+j%4) := congrArg (fun n => l*beta^n) hdecomp
      _ = (l*(beta^4)^(j/4))*beta^(j%4) := by rw [pow_add,pow_mul,mul_assoc]
      _ = _ := by rw [hab]
  rw [he]
  rcases hr with hr|hr
  · rw [hr,pow_one]
    exact ⟨twist_pow a b ha hb,twist_not_four a b ha hb⟩
  · rw [hr]
    exact twist_three_pow a b ha hb
theorem centralizer_trivial (p : Equiv.Perm (Fin 10))
    (hp : ∀ s : Equiv.Perm (Fin 10), s∈S → p*s=s*p) : p=1 := by
  have hcomm (j : Fin 3) (x : Fin 10) : p (gen j x)=gen j (p x) := by
    exact DFunLike.congr_fun (hp (generator j) (generator_mem j)) x
  have hfix : p 9 = 9 := by
    have h := hcomm 0 9
    have h9 : gen 0 9 = 9 := by decide
    rw [h9] at h
    exact (show ∀ x : Fin 10, gen 0 x=x → x=9 from by decide) (p 9) h.symm
  have hzero : p 0 = 0 := by
    have h := hcomm 2 9
    have h0 : gen 2 9 = 0 := by decide
    rw [hfix,h0] at h
    exact h
  have hiter (j : Fin 3) (n : Nat) (x : Fin 10) :
      p (iterate (gen j) n x) = iterate (gen j) n (p x) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change p (gen j (iterate (gen j) n x)) = gen j (iterate (gen j) n (p x))
      rw [hcomm,ih]
  apply Equiv.ext
  intro x
  rcases (show ∀ x : Fin 10, x=9 ∨ ∃ i j : Fin 3, x=iterate (gen 0) i (iterate (gen 1) j 0) from by decide) x with hx|⟨i,j,hx⟩
  · simp [hx,hfix]
  · change p x=x
    conv_lhs => rw [hx,hiter,hiter,hzero]
    exact hx.symm
end Lewis
#print axioms Lewis.genInv_cert
#print axioms Lewis.alpha_inv_cert
#print axioms Lewis.generator_mem
#print axioms Lewis.row0
#print axioms Lewis.hasRow_one
#print axioms Lewis.hasRow_mul
#print axioms Lewis.hasRow_inv_mul
#print axioms Lewis.mem_hasRow
#print axioms Lewis.row_realized
#print axioms Lewis.hasRow_mem
#print axioms Lewis.mem_iff
#print axioms Lewis.pow_apply_iterate
#print axioms Lewis.alpha_not_mem
#print axioms Lewis.alpha_sq_cert
#print axioms Lewis.alpha_sq_mem
#print axioms Lewis.alpha_four
#print axioms Lewis.outer_order_bound
#print axioms Lewis.source_generators
#print axioms Lewis.conjugate_cert
#print axioms Lewis.conjugate_generator
#print axioms Lewis.conj_closed
#print axioms Lewis.alpha_normalizes
#print axioms Lewis.beta_sq
#print axioms Lewis.block_mul
#print axioms Lewis.block_one
#print axioms Lewis.block_pow
#print axioms Lewis.beta_four
#print axioms Lewis.beta_eight
#print axioms Lewis.twist_sq
#print axioms Lewis.twist_pow
#print axioms Lewis.twist_not_four
#print axioms Lewis.beta_conj
#print axioms Lewis.beta_inv_conj
#print axioms Lewis.block_mem
#print axioms Lewis.beta_normalizes_L
#print axioms Lewis.beta_pow_normalizes_L
#print axioms Lewis.beta_four_mem
#print axioms Lewis.beta_sq_not_mem
#print axioms Lewis.beta_not_mem
#print axioms Lewis.twist_three_pow
#print axioms Lewis.odd_twist
#print axioms Lewis.centralizer_trivial
