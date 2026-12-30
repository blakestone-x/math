import MixedExponent
open scoped commutatorElement
noncomputable section
namespace MixedWord
universe u v
variable {F:Type u} [CommRing F]
def E12 (z:F):UT4 F:=⟨z,0,0,0,0,0⟩
def E23 (z:F):UT4 F:=⟨0,0,0,z,0,0⟩
def E34 (z:F):UT4 F:=⟨0,0,0,0,0,z⟩
def E13 (z:F):UT4 F:=⟨0,z,0,0,0,0⟩
def E24 (z:F):UT4 F:=⟨0,0,0,0,z,0⟩
def E14 (z:F):UT4 F:=⟨0,0,z,0,0,0⟩

theorem E12_pow (n:ℕ): (E12 (1:F))^n=E12 (n:F):=by
  rw [ut_pow_coordinates]; simp [E12]
theorem E23_pow (n:ℕ): (E23 (1:F))^n=E23 (n:F):=by
  rw [ut_pow_coordinates]; simp [E23]
theorem E34_pow (n:ℕ): (E34 (1:F))^n=E34 (n:F):=by
  rw [ut_pow_coordinates]; simp [E34]

theorem comm_E12_E23 (z:F):⁅E12 z,E23 1⁆=E13 z:=by
  change prodUT (prodUT (prodUT (E12 z) (E23 1)) (invUT (E12 z))) (invUT (E23 1))=E13 z
  ext <;> simp [prodUT,invUT,E12,E23,E13]

theorem comm_E23_E34 (z:F):⁅E23 z,E34 1⁆=E24 z:=by
  change prodUT (prodUT (prodUT (E23 z) (E34 1)) (invUT (E23 z))) (invUT (E34 1))=E24 z
  ext <;> simp [prodUT,invUT,E23,E34,E24]

theorem comm_E12_E24 (z:F):⁅E12 z,E24 1⁆=E14 z:=by
  change prodUT (prodUT (prodUT (E12 z) (E24 1)) (invUT (E12 z))) (invUT (E24 1))=E14 z
  ext <;> simp [prodUT,invUT,E12,E24,E14]

theorem ut_factorization (x:UT4 F):
    E34 x.f*E24 x.e*E14 x.c*E23 x.d*E13 x.b*E12 x.a=x:=by
  change prodUT (prodUT (prodUT (prodUT (prodUT (E34 x.f) (E24 x.e)) (E14 x.c)) (E23 x.d)) (E13 x.b)) (E12 x.a)=x
  ext <;> simp [prodUT,E34,E24,E14,E23,E13,E12]

theorem zmod_ut_generated (p:ℕ) [NeZero p]:
    Subgroup.closure ({E12 (1:ZMod p),E23 1,E34 1}:Set (UT4 (ZMod p)))=⊤:=by
  let H:=Subgroup.closure ({E12 (1:ZMod p),E23 1,E34 1}:Set (UT4 (ZMod p)))
  have h12:E12 (1:ZMod p)∈H:=Subgroup.subset_closure (by simp)
  have h23:E23 (1:ZMod p)∈H:=Subgroup.subset_closure (by simp)
  have h34:E34 (1:ZMod p)∈H:=Subgroup.subset_closure (by simp)
  have h12z(z:ZMod p):E12 z∈H:=by
    have hh:=H.pow_mem h12 z.val
    rwa [E12_pow,ZMod.natCast_zmod_val] at hh
  have h23z(z:ZMod p):E23 z∈H:=by
    have hh:=H.pow_mem h23 z.val
    rwa [E23_pow,ZMod.natCast_zmod_val] at hh
  have h34z(z:ZMod p):E34 z∈H:=by
    have hh:=H.pow_mem h34 z.val
    rwa [E34_pow,ZMod.natCast_zmod_val] at hh
  have hcomm (a b:UT4 (ZMod p)) (ha:a∈H) (hb:b∈H):⁅a,b⁆∈H:=
    H.mul_mem (H.mul_mem (H.mul_mem ha hb) (H.inv_mem ha)) (H.inv_mem hb)
  have h13z (z:ZMod p):E13 z∈H:=by
    rw [←comm_E12_E23]
    exact hcomm _ _ (h12z z) h23
  have h24z (z:ZMod p):E24 z∈H:=by
    rw [←comm_E23_E34]
    exact hcomm _ _ (h23z z) h34
  have h14z (z:ZMod p):E14 z∈H:=by
    rw [←comm_E12_E24]
    exact hcomm _ _ (h12z z) (h24z 1)
  change H=⊤
  apply eq_top_iff.2
  intro x _
  rw [←ut_factorization x]
  exact H.mul_mem (H.mul_mem (H.mul_mem (H.mul_mem (H.mul_mem (h34z x.f) (h24z x.e)) (h14z x.c)) (h23z x.d)) (h13z x.b)) (h12z x.a)

section WreathGenerators
variable {G:Type u} {T:Type v} [Group G] [AddCommGroup T] [DecidableEq T]

def lampAt (t:T) (b:G):Wreath G T:=⟨fun i=>if i=t then b else 1,0⟩

def lampHom (t:T):G→* Wreath G T where
  toFun:=lampAt t
  map_one':=by
    apply Wreath.ext
    · funext i
      simp [lampAt,unitW,show ((1:Wreath G T)=unitW G T) by rfl]
    · rfl
  map_mul' a b:=by
    change lampAt t (a*b)=prodW (lampAt t a) (lampAt t b)
    apply Wreath.ext
    · funext i
      simp only [lampAt,prodW,sub_zero]
      split <;> simp
    · simp [lampAt,prodW]

theorem lampAt_conjugate_shift (t:T) (b:G):
    lampAt t b=shiftOnly t*lamp b*(shiftOnly t)⁻¹:=by
  apply Wreath.ext
  · funext i
    change (lampAt t b).base i=(conjLamp (shiftOnly t) b).base i
    rw [conjLamp_base]
    simp [lampAt,shiftOnly]
  · exact (conjLamp_shift (shiftOnly t) b).symm

omit [DecidableEq T] in
theorem shiftOnly_pow (t:T) (n:ℕ):(shiftOnly (G:=G) t)^n=shiftOnly (n•t):=by
  induction n with
  | zero => rw [pow_zero,zero_nsmul]; rfl
  | succ n ih =>
    rw [pow_succ,ih]
    change prodW (shiftOnly (n•t)) (shiftOnly t)=_
    apply Wreath.ext
    · funext i
      simp [prodW,shiftOnly]
    · simp [prodW,shiftOnly,succ_nsmul]

def baseSupport (S:Finset T) (f:T→G):Wreath G T:=
  ⟨fun i=>if i∈S then f i else 1,0⟩

theorem baseSupport_empty (f:T→G):baseSupport ∅ f=1:=by
  apply Wreath.ext
  · funext i
    change (if i∈(∅:Finset T) then f i else 1)=1
    simp
  · rfl

theorem baseSupport_insert (S:Finset T) (f:T→G) (t:T) (ht:t∉S):
    baseSupport (insert t S) f=lampAt t (f t)*baseSupport S f:=by
  change baseSupport (insert t S) f=prodW (lampAt t (f t)) (baseSupport S f)
  apply Wreath.ext
  · funext i
    by_cases hi:i=t
    · subst i
      simp [baseSupport,lampAt,prodW,ht]
    · simp [baseSupport,lampAt,prodW,hi]
  · simp [baseSupport,lampAt,prodW]

theorem baseSupport_mem (H:Subgroup (Wreath G T)) (S:Finset T) (f:T→G)
    (hh:∀ t,lampAt t (f t)∈H):baseSupport S f∈H:=by
  induction S using Finset.induction_on with
  | empty => rw [baseSupport_empty]; exact H.one_mem
  | @insert t S ht ih => rw [baseSupport_insert S f t ht]; exact H.mul_mem (hh t) ih

theorem wreath_factor [Fintype T] (x:Wreath G T):
    x=baseSupport Finset.univ x.base*shiftOnly x.shift:=by
  change x=prodW (baseSupport Finset.univ x.base) (shiftOnly x.shift)
  apply Wreath.ext
  · funext i
    simp [baseSupport,shiftOnly,prodW]
  · simp [baseSupport,shiftOnly,prodW]

end WreathGenerators
def cyclicGenerators (p m:ℕ):Set (Wreath (UT4 (ZMod p)) (ZMod (p^m))):=
  {lamp (E12 (1:ZMod p)),lamp (E23 (1:ZMod p)),lamp (E34 (1:ZMod p)),
    shiftOnly (1:ZMod (p^m))}

theorem cyclic_wreath_four_generated (p m:ℕ) (hp:Nat.Prime p):
    Subgroup.closure (cyclicGenerators p m)=⊤:=by
  letI:NeZero p:=⟨hp.ne_zero⟩
  letI:NeZero (p^m):=⟨pow_ne_zero _ hp.ne_zero⟩
  let H:=Subgroup.closure (cyclicGenerators p m)
  have h12:lamp (T:=ZMod (p^m)) (E12 (1:ZMod p))∈H:=Subgroup.subset_closure (by simp [cyclicGenerators])
  have h23:lamp (T:=ZMod (p^m)) (E23 (1:ZMod p))∈H:=Subgroup.subset_closure (by simp [cyclicGenerators])
  have h34:lamp (T:=ZMod (p^m)) (E34 (1:ZMod p))∈H:=Subgroup.subset_closure (by simp [cyclicGenerators])
  have ht:shiftOnly (G:=UT4 (ZMod p)) (1:ZMod (p^m))∈H:=Subgroup.subset_closure (by simp [cyclicGenerators])
  let φ:=lampHom (G:=UT4 (ZMod p)) (0:ZMod (p^m))
  have hK:Subgroup.closure ({E12 (1:ZMod p),E23 1,E34 1}:Set (UT4 (ZMod p)))≤H.comap φ:=by
    apply (Subgroup.closure_le _).2
    intro z hz
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hz
    rcases hz with rfl|rfl|rfl
    · exact h12
    · exact h23
    · exact h34
  rw [zmod_ut_generated p] at hK
  have hLamp(b:UT4 (ZMod p)):lamp (T:=ZMod (p^m)) b∈H:=hK (Subgroup.mem_top b)
  have hShift(t:ZMod (p^m)):shiftOnly (G:=UT4 (ZMod p)) t∈H:=by
    have hh:=H.pow_mem ht t.val
    rw [shiftOnly_pow,nsmul_eq_mul,mul_one,ZMod.natCast_zmod_val] at hh
    exact hh
  have hAt (t:ZMod (p^m)) (b:UT4 (ZMod p)):lampAt t b∈H:=by
    rw [lampAt_conjugate_shift]
    exact H.mul_mem (H.mul_mem (hShift _) (hLamp _)) (H.inv_mem (hShift _))
  change H=⊤
  apply eq_top_iff.2
  intro x _
  rw [wreath_factor x]
  exact H.mul_mem (baseSupport_mem H _ _ (fun i=>hAt i (x.base i))) (hShift _)

theorem prime_wreath_four_generators (p m:ℕ) (hp:Nat.Prime p):
    ∃ S:Finset (PrimeWreath p m),S.card≤4 ∧ Subgroup.closure (S:Set (PrimeWreath p m))=⊤:=by
  classical
  let L:List (PrimeWreath p m):=
    [lamp (E12 (1:ZMod p)),lamp (E23 (1:ZMod p)),lamp (E34 (1:ZMod p)),
      shiftOnly (1:ZMod (p^m))]
  let S:=L.toFinset
  refine ⟨S,List.toFinset_card_le L,?_⟩
  have hh:=cyclic_wreath_four_generated p m hp
  have hS:(S:Set (PrimeWreath p m))=cyclicGenerators p m:=by
    ext z
    change z∈L.toFinset ↔ z∈cyclicGenerators p m
    rw [List.mem_toFinset]
    simp only [L,cyclicGenerators,List.mem_cons,List.not_mem_nil,or_false]
    rfl
  rw [hS]
  exact hh

/-- The other source strengthening: the p-group counterexamples can be
    generated by at most four elements, uniformly as the error tends to zero. -/
theorem no_real_uniform_gap_four_generated (p:ℕ) (hp:Nat.Prime p) (ε:ℝ) (hε:0<ε):
    ∃ m:ℕ,0<m ∧ Finite (PrimeWreath p m) ∧ IsPGroup p (PrimeWreath p m) ∧
      derivedSeries (PrimeWreath p m) 3=⊥ ∧ derivedSeries (PrimeWreath p m) 2≠⊥ ∧
      (∃ S:Finset (PrimeWreath p m),S.card≤4 ∧ Subgroup.closure (S:Set (PrimeWreath p m))=⊤) ∧
      let g:PrimeWreath p m:=lamp (lampB (ZMod p))
      0<(failureFraction g:ℝ) ∧ (failureFraction g:ℝ)<ε:=by
  obtain ⟨m,hm,hfin,hpg,h3,h2,hlo,hhi⟩:=no_real_uniform_gap p hp ε hε
  exact ⟨m,hm,hfin,hpg,h3,h2,prime_wreath_four_generators p m hp,hlo,hhi⟩

end MixedWord

#print axioms MixedWord.E12_pow
#print axioms MixedWord.E23_pow
#print axioms MixedWord.E34_pow
#print axioms MixedWord.comm_E12_E23
#print axioms MixedWord.comm_E23_E34
#print axioms MixedWord.comm_E12_E24
#print axioms MixedWord.ut_factorization
#print axioms MixedWord.zmod_ut_generated
#print axioms MixedWord.lampAt_conjugate_shift
#print axioms MixedWord.shiftOnly_pow
#print axioms MixedWord.baseSupport_empty
#print axioms MixedWord.baseSupport_insert
#print axioms MixedWord.baseSupport_mem
#print axioms MixedWord.wreath_factor
#print axioms MixedWord.cyclic_wreath_four_generated
#print axioms MixedWord.prime_wreath_four_generators
#print axioms MixedWord.no_real_uniform_gap_four_generated
