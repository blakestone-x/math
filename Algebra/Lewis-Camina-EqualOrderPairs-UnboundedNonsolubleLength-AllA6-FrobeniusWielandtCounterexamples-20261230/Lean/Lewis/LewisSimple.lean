import LewisGroup
import LewisSimpleTable
namespace Lewis
set_option maxHeartbeats 0
set_option maxRecDepth 10000
noncomputable def rowElt (i : Fin 360) : S :=
  ⟨Classical.choose (row_realized i),(Classical.choose_spec (row_realized i)).1⟩
theorem rowElt_apply (i : Fin 360) (x : Fin 10) : (rowElt i).val x=row i x :=
  (Classical.choose_spec (row_realized i)).2 x
theorem rowElt_zero : rowElt 0=1 := by
  apply Subtype.ext
  apply Equiv.ext
  intro x
  rw [rowElt_apply]
  change row 0 x=x
  exact row0 x
theorem rowElt_surj : Function.Surjective rowElt := by
  intro p
  obtain ⟨i,hi⟩ := mem_hasRow p.val p.property
  refine ⟨i,?_⟩
  apply Subtype.ext
  apply Equiv.ext
  intro x
  rw [rowElt_apply,hi]
noncomputable def representative (r : Fin 6) : S := rowElt ⟨repCode r,rep_bound r⟩
noncomputable def conjugator (i : Fin 360) : S := rowElt ⟨conjPred i, Nat.mod_lt _ (by decide)⟩
theorem row_conjugate (i : Fin 360) (hi : i.val≠0) :
    ∃ r : Fin 6, rowElt i = conjugator i * representative r * (conjugator i)⁻¹ := by
  have hr : witCode i / 360 < 6 := (conjRep_bounds i).resolve_left hi
  let r : Fin 6 := ⟨witCode i / 360,hr⟩
  refine ⟨r,?_⟩
  have hh := (conjRows i).resolve_left hi
  have he : rowElt i * conjugator i = conjugator i * representative r := by
    apply Subtype.ext
    apply Equiv.ext
    intro x
    change (rowElt i).val ((conjugator i).val x) =
      (conjugator i).val ((representative r).val x)
    unfold conjugator representative
    simp only [rowElt_apply]
    exact hh.2 x
  calc
    rowElt i = rowElt i * conjugator i * (conjugator i)⁻¹ := by group
    _ = _ := by rw [he]
noncomputable def pairElt (r : Fin 6) (j : Fin 3) (h : Fin 2) : S :=
  rowElt ⟨pairCode r j h,(pair_bounds r j h).1⟩
noncomputable def pairInvElt (r : Fin 6) (j : Fin 3) (h : Fin 2) : S :=
  rowElt ⟨pairInv r j h,(pair_bounds r j h).2⟩
theorem pairElt_inv (r : Fin 6) (j : Fin 3) (h : Fin 2) :
    (pairElt r j h)⁻¹=pairInvElt r j h := by
  symm
  apply eq_inv_of_mul_eq_one_right
  apply Subtype.ext
  apply Equiv.ext
  intro x
  change (pairElt r j h).val ((pairInvElt r j h).val x)=x
  unfold pairElt pairInvElt
  simp only [rowElt_apply]
  exact pair_inv_cert r j h x
noncomputable def twoConj (r : Fin 6) (j : Fin 3) (h : Fin 2) : S :=
  pairElt r j h * representative r * (pairElt r j h)⁻¹
theorem twoConj_apply (r : Fin 6) (j : Fin 3) (h : Fin 2) (x : Fin 10) :
    (twoConj r j h).val x=pairConj r j h x := by
  unfold twoConj
  rw [pairElt_inv]
  change (pairElt r j h).val ((representative r).val ((pairInvElt r j h).val x))=_
  unfold pairElt representative pairInvElt pairConj
  simp only [rowElt_apply]
def genElt (j : Fin 3) : S := ⟨generator j,generator_mem j⟩
theorem twoConj_prod (r : Fin 6) (j : Fin 3) :
    twoConj r j 0 * twoConj r j 1=genElt j := by
  apply Subtype.ext
  apply Equiv.ext
  intro x
  change (twoConj r j 0).val ((twoConj r j 1).val x)=gen j x
  rw [twoConj_apply,twoConj_apply]
  exact pair_prod_cert r j x
theorem normal_rep (N : Subgroup S) (hn : N.Normal) (p : S) (hp : p∈N) (hne : p≠1) :
    ∃ r : Fin 6, representative r∈N := by
  obtain ⟨i,rfl⟩ := rowElt_surj p
  have hi : i.val≠0 := by
    intro hi
    have he : i=0 := Fin.ext hi
    exact hne (he ▸ rowElt_zero)
  obtain ⟨r,h⟩ := row_conjugate i hi
  have hm := hn.conj_mem _ hp (conjugator i)⁻¹
  refine ⟨r,?_⟩
  rw [h] at hm
  have he : (conjugator i)⁻¹*(conjugator i*representative r*(conjugator i)⁻¹)*((conjugator i)⁻¹)⁻¹ = representative r := by group
  rw [he] at hm
  exact hm
theorem normal_all_generators (N : Subgroup S) (hn : N.Normal) (p : S) (hp : p∈N) (hne : p≠1)
    (j : Fin 3) : genElt j∈N := by
  obtain ⟨r,hr⟩ := normal_rep N hn p hp hne
  have h0 : twoConj r j 0∈N := hn.conj_mem _ hr _
  have h1 : twoConj r j 1∈N := hn.conj_mem _ hr _
  rw [←twoConj_prod r j]
  exact N.mul_mem h0 h1
theorem simple_normal (N : Subgroup S) (hn : N.Normal) : N=⊥ ∨ N=⊤ := by
  classical
  by_cases he : ∀ x∈N, x=1
  · exact Or.inl ((Subgroup.eq_bot_iff_forall N).2 he)
  · push Not at he
    obtain ⟨p,hp,hne⟩ := he
    have hmap : S ≤ N.map S.subtype := by
      unfold S
      apply (Subgroup.closure_le (N.map S.subtype)).2
      rintro _ ⟨j,rfl⟩
      exact ⟨genElt j,normal_all_generators N hn p hp hne j,rfl⟩
    right
    apply (Subgroup.eq_top_iff' N).2
    intro x
    obtain ⟨y,hy,heq⟩ := hmap x.property
    have heq' : y=x := Subtype.ext heq
    simpa [heq'] using hy
theorem S_noncommute : genElt 0 * genElt 2 ≠ genElt 2 * genElt 0 := by
  intro h
  have hh := congrArg (fun p : S => p.val (9:Fin 10)) h
  change gen 0 (gen 2 9)=gen 2 (gen 0 9) at hh
  exact (show gen 0 (gen 2 9) ≠ gen 2 (gen 0 9) from by decide) hh
theorem S_nontrivial : Nontrivial S := by
  refine ⟨⟨genElt 0,1,?_⟩⟩
  intro h
  apply S_noncommute
  rw [h,one_mul,mul_one]
theorem S_simple : IsSimpleGroup S := by
  letI := S_nontrivial
  exact ⟨simple_normal⟩
end Lewis
#print axioms Lewis.rowElt_apply
#print axioms Lewis.rowElt_zero
#print axioms Lewis.rowElt_surj
#print axioms Lewis.row_conjugate
#print axioms Lewis.pairElt_inv
#print axioms Lewis.twoConj_apply
#print axioms Lewis.twoConj_prod
#print axioms Lewis.normal_rep
#print axioms Lewis.normal_all_generators
#print axioms Lewis.simple_normal
#print axioms Lewis.S_noncommute
#print axioms Lewis.S_nontrivial
#print axioms Lewis.S_simple
