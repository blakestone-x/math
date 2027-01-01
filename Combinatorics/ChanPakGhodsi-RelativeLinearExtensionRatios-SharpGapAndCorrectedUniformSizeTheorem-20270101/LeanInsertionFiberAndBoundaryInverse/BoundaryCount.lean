import Boundary
namespace ChanPakInsertion
open scoped BigOperators
open Equiv
variable {α:Type*} [Fintype α]

omit [Fintype α] in
theorem boundary_gap_count {n:ℕ} (D:α→Prop) (q:α≃Fin n) (b t:Fin (n+1))
    (hb:validGap D (fun x=>¬D x) q b):
    @Fintype.card {v:Fin (n+2) // validGap (Lnew D) (Unew D) (insertRank q t) v}
       (gapFintype (insertRank q t))=1+(if t=b then 1 else 0) := by
  classical
  let a:Fin (n+2):=⟨b.val+(if t.val<b.val then 1 else 0),by have H:=b.isLt; split_ifs <;> omega⟩
  let c:Fin (n+2):=⟨b.val+(if t.val≤b.val then 1 else 0),by have H:=b.isLt; split_ifs <;> omega⟩
  have H:(Finset.univ.filter (fun v:Fin (n+2)=>validGap (Lnew D) (Unew D) (insertRank q t) v))={a,c}:=by
    ext v
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_insert,Finset.mem_singleton]
    rw [boundary_gap_iff D q b t hb]
    simp only [Fin.ext_iff]
    rfl
  have Hcard:@Fintype.card {v:Fin (n+2) // validGap (Lnew D) (Unew D) (insertRank q t) v}
      (gapFintype (insertRank q t)) = (Finset.univ.filter (fun v:Fin (n+2)=>validGap (Lnew D) (Unew D) (insertRank q t) v)).card:=by
    rw [Fintype.card_subtype]
  rw [Hcard,H]
  by_cases h:t=b
  · subst t
    have hne:a≠c:=by
      intro he
      have HH:=congrArg Fin.val he
      simp [a,c] at HH
    simp [hne]
  · have he:a=c:=by
      apply Fin.ext
      have hval:t.val≠b.val:=fun h' =>h (Fin.ext h')
      simp only [a,c]
      split_ifs <;> omega
    simp [he,h]

theorem boundary_count (r:α→α→Prop) (L U D:α→Prop) (n:ℕ)
    (hord:∀x y,D x → ¬D y → r x y)
    (hL:∀x,L x→D x) (hU:∀x,U x→¬D x):
    Fintype.card (Orders (markedRel (markedRel r L U) (Lnew D) (Unew D)) (n+2)) =
    Fintype.card (Orders (markedRel r L U) (n+1))+Fintype.card (Orders r n) := by
  classical
  rw [insertion_count (markedRel r L U) (Lnew D) (Unew D) (n+1)]
  let e:=orderInsertionEquiv r L U n
  rw [←Equiv.sum_comp e.symm,Fintype.sum_sigma]
  have H (q:Orders r n):
      validGap L U q.val (boundaryRank D q.val) := by
    have HH:=boundaryRank_valid r D q hord
    exact ⟨fun x hx=>HH.1 x (hL x hx),fun x hx=>HH.2 x (hU x hx)⟩
  let b (q:Orders r n):Fin (n+1):=boundaryRank D q.val
  have hsum (q:Orders r n):
      (∑t:{t:Fin (n+1) // validGap L U q.val t},@Fintype.card
        {v:Fin (n+2) // validGap (Lnew D) (Unew D) (insertRank q.val t.val) v}
        (gapFintype (insertRank q.val t.val)))=
      @Fintype.card {t:Fin (n+1) // validGap L U q.val t} (gapFintype q.val)+1 := by
    have HH:=boundaryRank_valid r D q hord
    simp_rw [boundary_gap_count D q.val (b q) _ HH]
    rw [Finset.sum_add_distrib]
    have H1:(∑t:{t:Fin (n+1) // validGap L U q.val t},if t.val=b q then (1:ℕ) else 0)=1:=by
      let t₀:{t:Fin (n+1) // validGap L U q.val t}:=⟨b q,H q⟩
      rw [Finset.sum_eq_single t₀]
      · simp [t₀]
      · intro t _ hneq
        have hne:t.val≠b q:=fun h=>hneq (Subtype.ext h)
        simp [hne]
      · simp
    rw [H1]
    congr 1
    simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,mul_one]
    exact Fintype.card_congr (Equiv.refl _)
  have hchange:
      (∑q:Orders r n,∑t:{t:Fin (n+1) // validGap L U q.val t},@Fintype.card
        {v:Fin (n+2) // validGap (Lnew D) (Unew D) (e.symm ⟨q,t⟩).val v}
        (gapFintype (e.symm ⟨q,t⟩).val))=
      ∑q:Orders r n,(@Fintype.card {t:Fin (n+1) // validGap L U q.val t} (gapFintype q.val)+1) := by
    apply Finset.sum_congr rfl
    intro q _
    exact hsum q
  rw [hchange,Finset.sum_add_distrib,←insertion_count r L U n]
  simp

end ChanPakInsertion
#print axioms ChanPakInsertion.boundary_gap_count
#print axioms ChanPakInsertion.boundary_count
