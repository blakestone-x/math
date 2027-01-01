import Insert
namespace ChanPakInsertion
open scoped BigOperators
open Equiv
variable {α:Type*} [Fintype α]

noncomputable def boundaryRank {n:ℕ} (D:α→Prop) (q:α≃Fin n):Fin (n+1) := by
  classical
  exact (insert 0 ((Finset.univ.filter D).image (fun x=>(q x).succ))).max' (by simp)

theorem boundaryRank_valid {n:ℕ} (r:α→α→Prop) (D:α→Prop) (q:Orders r n)
    (hord:∀x y,D x → ¬D y → r x y):
    validGap D (fun x=>¬D x) q.val (boundaryRank D q.val) := by
  classical
  unfold boundaryRank
  refine ⟨?_,?_⟩
  · intro x hx
    have H: (q.val x).succ ≤ (insert 0 ((Finset.univ.filter D).image (fun x=>(q.val x).succ))).max' (by simp) :=
      Finset.le_max' (insert 0 ((Finset.univ.filter D).image (fun x=>(q.val x).succ))) (q.val x).succ (Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨x,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hx⟩,rfl⟩))
    change (q.val x).val+1≤_ at H
    omega
  · intro y hy
    change _ ≤ (q.val y).castSucc
    apply Finset.max'_le
    intro t ht
    rcases Finset.mem_insert.mp ht with rfl|ht
    · exact Fin.zero_le _
    · obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp ht
      have hxy:=q.property x y (hord x y (Finset.mem_filter.mp hx).2 hy)
      change (q.val x).val+1≤(q.val y).val
      omega

omit [Fintype α] in
theorem boundary_unique {n:ℕ} (D:α→Prop) (q:α≃Fin n) {b b':Fin (n+1)}
    (hb:validGap D (fun x=>¬D x) q b) (hb':validGap D (fun x=>¬D x) q b'):
    b=b' := by
  apply Fin.ext
  by_contra H
  have hbad (s t:Fin (n+1)) (hs:validGap D (fun x=>¬D x) q s)
      (ht:validGap D (fun x=>¬D x) q t) (hst:s.val<t.val):False := by
    let i:Fin n:=⟨s.val,by have H:=t.isLt; omega⟩
    let x:=q.symm i
    have Hx:(q x).val=s.val:=by simp [x,i]
    by_cases hd:D x
    · have HH:=hs.1 x hd; omega
    · have HH:=ht.2 x hd; omega
  rcases lt_or_gt_of_ne H with h|h
  · exact hbad b b' hb hb' h
  · exact hbad b' b hb' hb h

def Lnew (D:α→Prop):Option α→Prop
| some x=>D x
| none=>False
def Unew (D:α→Prop):Option α→Prop
| some x=>¬D x
| none=>False

omit [Fintype α] in
theorem boundary_gap_iff {n:ℕ} (D:α→Prop) (q:α≃Fin n) (b t:Fin (n+1))
    (hb:validGap D (fun x=>¬D x) q b) (v:Fin (n+2)):
    validGap (Lnew D) (Unew D) (insertRank q t) v ↔
      (v.val=b.val+(if t.val<b.val then 1 else 0) ∨
       v.val=b.val+(if t.val≤b.val then 1 else 0)) := by
  have hbD (x:α):D x↔(q x).val<b.val:=by
    constructor
    · exact hb.1 x
    · intro h
      by_contra hd
      have HH:=hb.2 x hd
      omega
  have hpos (x:α):(insertRank q t (some x)).val=(q x).val+(if t.val≤(q x).val then 1 else 0):=by
    rw [insert_some]
    by_cases h:t.val≤(q x).val
    · rw [if_pos h,Fin.succAbove_of_le_castSucc _ _ h]; rfl
    · rw [if_neg h,Fin.succAbove_of_castSucc_lt _ _ (by exact Nat.lt_of_not_ge h)]; simp
  have hlow :∀x,D x→(insertRank q t (some x)).val<
      b.val+(if t.val<b.val then 1 else 0):=by
    intro x hx
    have H:=hb.1 x hx
    rw [hpos]
    split_ifs <;> omega
  have hupp :∀x,¬D x→b.val+(if t.val≤b.val then 1 else 0)≤
      (insertRank q t (some x)).val:=by
    intro x hx
    have H:=hb.2 x hx
    rw [hpos]
    split_ifs <;> omega
  constructor
  · intro hv
    have Hlo:b.val+(if t.val<b.val then 1 else 0)≤v.val:=by
      by_cases hb0:b.val=0
      · simp [hb0]
      · let i:Fin n:=⟨b.val-1,by have H:=b.isLt; omega⟩
        let x:=q.symm i
        have hx:(q x).val=b.val-1:=by simp [x,i]
        have hd:D x:=(hbD x).2 (by omega)
        have H:=hv.1 (some x) hd
        rw [hpos,hx] at H
        split_ifs at H ⊢ <;> omega
    have Hhi:v.val≤b.val+(if t.val≤b.val then 1 else 0):=by
      by_cases hbn:b.val=n
      · have H:=v.isLt
        have Ht:=t.isLt
        simp [hbn,show t.val≤n by omega]
        omega
      · let i:Fin n:=⟨b.val,by have H:=b.isLt; omega⟩
        let x:=q.symm i
        have hx:(q x).val=b.val:=by simp [x,i]
        have hd:¬D x:=fun h=>by have HH:=hb.1 x h; omega
        have H:=hv.2 (some x) hd
        rw [hpos,hx] at H
        exact H
    split_ifs at Hlo Hhi ⊢ <;> omega
  · intro hv
    refine ⟨?_,?_⟩
    · intro x hx
      cases x with
      | none=>exact False.elim hx
      | some x=>
        have H:=hlow x hx
        rcases hv with h|h <;> split_ifs at * <;> omega
    · intro x hx
      cases x with
      | none=>exact False.elim hx
      | some x=>
        have H:=hupp x hx
        rcases hv with h|h <;> split_ifs at * <;> omega

end ChanPakInsertion
#print axioms ChanPakInsertion.boundaryRank_valid
#print axioms ChanPakInsertion.boundary_unique
#print axioms ChanPakInsertion.boundary_gap_iff
