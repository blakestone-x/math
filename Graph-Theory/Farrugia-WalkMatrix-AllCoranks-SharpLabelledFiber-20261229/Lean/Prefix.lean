import Spectral
namespace WalkFiber
open Module.End
section Generic
variable {E:Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

noncomputable def prefixSpan (T:E→ₗ[ℝ] E) (v:E) (n:ℕ):Submodule ℝ E:=
  Submodule.span ℝ (Set.range (fun i:Fin n=>(T^i.val) v))

omit [FiniteDimensional ℝ E] in theorem prefix_mono (T:E→ₗ[ℝ] E) (v:E) (n m:ℕ) (h:n≤m):
    prefixSpan T v n≤prefixSpan T v m:=by
  apply Submodule.span_mono
  rintro x ⟨i,rfl⟩
  exact ⟨⟨i.val,i.isLt.trans_le h⟩,rfl⟩

omit [FiniteDimensional ℝ E] in theorem prefix_plateau (T:E→ₗ[ℝ] E) (v:E) (n:ℕ) (hn:prefixSpan T v n=prefixSpan T v (n+1)):
    krylovSpan T v≤prefixSpan T v n:=by
  have hi:∀ x∈prefixSpan T v n,T x∈prefixSpan T v n:=by
    intro x hx
    unfold prefixSpan at hx
    induction hx using Submodule.span_induction with
    | mem x hx=>
      obtain ⟨i,rfl⟩:=hx
      rw [hn]
      apply Submodule.subset_span
      refine ⟨⟨i.val+1,by omega⟩,?_⟩
      dsimp
      rw [pow_succ',Module.End.mul_apply]
    | zero=>simp
    | add x y hx hy ihx ihy=>rw [map_add]; exact Submodule.add_mem _ ihx ihy
    | smul a x hx ih=>rw [map_smul]; exact Submodule.smul_mem _ _ ih
  have hv:v∈prefixSpan T v n:=by
    rw [hn]
    exact Submodule.subset_span ⟨⟨0,by omega⟩,by simp⟩
  apply Submodule.span_le.mpr
  rintro x ⟨j,rfl⟩
  induction j with
  | zero=>simpa using hv
  | succ j ih=>dsimp; rw [pow_succ',Module.End.mul_apply]; exact hi _ ih

theorem finite_prefix_cyclic (T:E→ₗ[ℝ] E) (v:E) (h:krylovSpan T v=⊤):
    prefixSpan T v (Module.finrank ℝ E)=⊤:=by
  let d:=Module.finrank ℝ E
  by_contra hnot
  have hstrict:∀ n<d,prefixSpan T v n<prefixSpan T v (n+1):=by
    intro n hn
    apply lt_of_le_of_ne (prefix_mono T v n (n+1) (by omega))
    intro he
    have h1:=prefix_plateau T v n he
    rw [h] at h1
    have h2:prefixSpan T v n=⊤:=top_le_iff.mp h1
    have h3:=prefix_mono T v n d hn.le
    rw [h2] at h3
    exact hnot (top_le_iff.mp h3)
  have hr:∀ n≤d,n≤Module.finrank ℝ (prefixSpan T v n):=by
    intro n hn
    induction n with
    | zero=>omega
    | succ n ih=>
      have hh:=Submodule.finrank_lt_finrank_of_lt (hstrict n (by omega))
      have hprev:=ih (by omega)
      omega
  exact hnot (Submodule.eq_top_of_finrank_eq (le_antisymm (Submodule.finrank_le _) (hr d (le_refl _))))

end Generic
end WalkFiber

#print axioms WalkFiber.prefix_mono
#print axioms WalkFiber.prefix_plateau
#print axioms WalkFiber.finite_prefix_cyclic
