import PalOverlap
namespace Palindrome
open scoped BigOperators
noncomputable section
local instance (L R:ℕ):Fintype (Coords L R):=inferInstanceAs (Fintype (Fin L ⊕ Fin R))

theorem decode_at_free (g n:ℕ) (x:FreeDigits g n) (i:Fin (half n-1)):
    freeDecode g n x (i.val+1)=((x.2 i).val:ℤ):=by
  have h:=i.isLt
  unfold half at h
  have hi:i.val+1<n:=by omega
  have hmin:min (i.val+1) (n-1-(i.val+1))=i.val+1:=min_eq_left (by omega)
  unfold freeDecode
  rw [dif_pos hi]
  dsimp only
  rw [dif_neg (by omega : ¬ min (i.val+1) (n-1-(i.val+1))=0)]
  have He:(⟨min (i.val+1) (n-1-(i.val+1))-1,by rw [hmin,Nat.add_sub_cancel]; exact i.isLt⟩:Fin (half n-1))=i:=by
    apply Fin.ext
    change min (i.val+1) (n-1-(i.val+1))-1=i.val
    rw [hmin,Nat.add_sub_cancel]
  rw [He]

def PairSample (g m d:ℕ):Type:=FreeDigits g (m+d) × FreeDigits g m

def fullCoord (g m d:ℕ) (x:PairSample g m d):
    Coords (half (m+d)-1) (half m-1) → Fin g:=
  fun i=>match i with
    | Sum.inl i=>x.1.2 i
    | Sum.inr i=>x.2.2 i

def sampleEquiv (g m d:ℕ):PairSample g m d ≃
    (Fin (g-1) × Fin (g-1)) × (Coords (half (m+d)-1) (half m-1) → Fin g) where
  toFun x:=((x.1.1,x.2.1),fullCoord g m d x)
  invFun x:=((x.1.1,fun i=>x.2 (Sum.inl i)),(x.1.2,fun i=>x.2 (Sum.inr i)))
  left_inv x:=by rcases x with ⟨⟨a,b⟩,⟨c,d⟩⟩; rfl
  right_inv x:=by
    rcases x with ⟨⟨a,b⟩,f⟩
    apply Prod.ext
    · rfl
    · funext i
      cases i <;> rfl

theorem eligible_bounds (m d j:ℕ) (hj:1 ≤ j) (hw:j+d+2 ≤ m/2):
    j+d+1 ≤ half (m+d)-1  ∧  j+1 ≤ half m-1:=by unfold half; omega

theorem actual_success_iff (g m d j:ℕ) (hg:2 ≤ g) (hj:1 ≤ j) (hw:j+d+2 ≤ m/2) (x:PairSample g m d):
    Successful (g:ℤ) m d (freeDecode g (m+d) x.1) (freeDecode g m x.2) j ↔
      ∀ i, fullCoord g m d x i ∈ globalMask g (half (m+d)-1) (half m-1) d j (by omega) i:=by
  let L:=half (m+d)-1
  let R:=half m-1
  let p:=freeDecode g (m+d) x.1
  let q:=freeDecode g m x.2
  let f:=fullCoord g m d x
  have HB:=eligible_bounds m d j hj hw
  change Successful (g:ℤ) m d p q j ↔ ∀ i, f i∈globalMask g L R d j (by omega) i
  have p_eq (i:Fin L):p (i.val+1)=(f (Sum.inl i)).val:=decode_at_free g (m+d) x.1 i
  have q_eq (i:Fin R):q (i.val+1)=(f (Sum.inr i)).val:=decode_at_free g m x.2 i
  constructor
  · intro H i
    by_cases hB:i∈Bound L R d j
    · rw [globalMask,if_pos hB]
      rcases i with i|i
      · rw [bound_inl] at hB
        have Hp:p (i.val+1) ≤ (g:ℤ)-2:=by rcases hB with h|h; rw [h]; exact H.2.2.1; rw [h]; exact H.2.2.2.1
        rw [p_eq] at Hp
        simp only [boundaryAllowed,Finset.mem_erase,Finset.mem_univ,and_true]
        intro h
        have Hv:=congrArg Fin.val h
        dsimp [TopDigit] at Hv
        omega
      · rw [bound_inr] at hB
        have Hq:1 ≤ q (i.val+1):=by rcases hB with h|h; rw [h]; exact H.2.2.2.2.2.1; rw [h]; exact H.2.2.2.2.2.2
        rw [q_eq] at Hq
        simp only [boundaryAllowed,Finset.mem_erase,Finset.mem_univ,and_true]
        intro h
        have Hv:=congrArg Fin.val h
        dsimp [BottomDigit] at Hv
        omega
    · by_cases hM:i∈Mid L R d j
      · rw [globalMask,if_neg hB,if_pos hM]
        rcases i with i|i
        · rw [mid_inl] at hM
          have Hp:=H.2.2.2.2.1 (i.val+1-j) (by omega) (by omega)
          rw [show j+(i.val+1-j)=i.val+1 by omega,p_eq] at Hp
          apply Finset.mem_singleton.mpr
          apply Fin.ext
          dsimp [TopDigit]
          omega
        · exact False.elim (mid_inr L R d j i hM)
      · simp [globalMask,hB,hM]
  · intro H
    have pBound (r:ℕ) (hr:1 ≤ r) (hrL:r ≤ L) (hb:r=j ∨ r=j+d+1):p r ≤ (g:ℤ)-2:=by
      let i:Fin L:=⟨r-1,by omega⟩
      have he:i.val+1=r:=by dsimp [i]; omega
      have hB:(Sum.inl i:Coords L R)∈Bound L R d j:=by rw [bound_inl,he]; exact hb
      have h:=H (Sum.inl i)
      rw [globalMask,if_pos hB] at h
      simp only [boundaryAllowed,Finset.mem_erase,Finset.mem_univ,and_true] at h
      have hne:(f (Sum.inl i)).val ≠ g-1:=fun H'=>h (Fin.ext H')
      have HH:=(f (Sum.inl i)).isLt
      rw [←he,p_eq]
      omega
    have qBound (r:ℕ) (hr:1 ≤ r) (hrR:r ≤ R) (hb:r=j ∨ r=j+1):1 ≤ q r:=by
      let i:Fin R:=⟨r-1,by omega⟩
      have he:i.val+1=r:=by dsimp [i]; omega
      have hB:(Sum.inr i:Coords L R)∈Bound L R d j:=by rw [bound_inr,he]; exact hb
      have h:=H (Sum.inr i)
      rw [globalMask,if_pos hB] at h
      simp only [boundaryAllowed,Finset.mem_erase,Finset.mem_univ,and_true] at h
      have hne:(f (Sum.inr i)).val ≠ 0:=fun H'=>h (Fin.ext H')
      rw [←he,q_eq]
      omega
    refine ⟨hj,hw,pBound j hj (by dsimp [L]; omega) (Or.inl rfl),
      pBound (j+d+1) (by omega) (by dsimp [L]; omega) (Or.inr rfl),?_,
      qBound j hj (by dsimp [R]; omega) (Or.inl rfl),
      qBound (j+1) (by omega) (by dsimp [R]; omega) (Or.inr rfl)⟩
    intro k hk hkd
    let i:Fin L:=⟨j+k-1,by dsimp [L]; omega⟩
    have he:i.val+1=j+k:=by dsimp [i]; omega
    have hM:(Sum.inl i:Coords L R)∈Mid L R d j:=by rw [mid_inl,he]; omega
    have hB:(Sum.inl i:Coords L R)∉Bound L R d j:=fun h=>Finset.disjoint_left.mp (bound_mid_disjoint L R d j) h hM
    have h:=H (Sum.inl i)
    rw [globalMask,if_neg hB,if_pos hM,Finset.mem_singleton] at h
    have Hv:=congrArg Fin.val h
    dsimp [TopDigit] at Hv
    rw [←he,p_eq]
    omega

end
end Palindrome
#print axioms Palindrome.decode_at_free
#print axioms Palindrome.actual_success_iff
