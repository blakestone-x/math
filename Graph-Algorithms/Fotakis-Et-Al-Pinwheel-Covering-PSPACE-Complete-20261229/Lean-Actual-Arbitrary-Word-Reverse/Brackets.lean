import GoodActual
namespace PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

def residue (P : ℕ) (hP : 0<P) (n : ℤ) : Fin P := ⟨(n%(P:ℤ)).toNat,by
  have hh := Int.emod_lt_of_pos n (show 0<(P:ℤ) by exact_mod_cast hP)
  have he := Int.emod_nonneg n (show (P:ℤ)≠0 by exact_mod_cast hP.ne')
  omega⟩

theorem residue_cast (P : ℕ) (hP : 0<P) (n : ℤ) : ((residue P hP n).val:ℤ)=n%(P:ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast hP.ne'))

theorem residue_id (P : ℕ) (hP : 0<P) (s : Fin P) : residue P hP s.val=s := by
  apply Fin.ext
  change ((s.val:ℤ)%(P:ℤ)).toNat=s.val
  rw [Int.emod_eq_of_lt (by positivity) (by exact_mod_cast s.isLt),Int.toNat_natCast]

theorem residue_step (P : ℕ) (hP : 0<P) [NeZero P] (n : ℤ) (j : ℕ) : residue P hP (n+j)=Pinwheel.stepSlot (residue P hP n) j := by
  apply Fin.ext
  have hPz : 0<(P:ℤ) := by exact_mod_cast hP
  have he : ((n+(j:ℤ))%(P:ℤ)).toNat=((n%(P:ℤ)).toNat+j%P)%P := by
    have hm : ((n%(P:ℤ)).toNat:ℤ)=n%(P:ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg _ (ne_of_gt hPz))
    have hh : (n+(j:ℤ))%(P:ℤ)=(((n%(P:ℤ)).toNat+j%P:ℕ):ℤ)%(P:ℤ) := by
      calc
        _ = (n%(P:ℤ)+(j:ℤ)%(P:ℤ))%(P:ℤ) := Int.add_emod _ _ _
        _ = _ := by congr 1; push_cast; rw [hm]
    rw [hh,←Int.natCast_mod,Int.toNat_natCast]
  exact he

-- Every present job has a short preceding/following actual gap when this endpoint is not bad.
omit [Fintype I] in
theorem endpoint_actual (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) [NeZero P]
    (T : ℕ) (b : I→ℕ) (i : I) (hi : (Occ word P (Sum.inl i)).Nonempty) (u : ℤ)
    (hgood : residue P hP u∉actualBad word P hP hp T b) :
    ∃ v : ℤ,∃ g : ℕ,word v=Sum.inl i ∧ word (v+(g:ℤ))=Sum.inl i ∧ v≤u ∧ u<v+g ∧ g≤2*T*b i := by
  have hPz : 0<(P:ℤ) := by exact_mod_cast hP
  have hum : u%(P:ℤ)∈Finset.Ico 0 (P:ℤ) := Finset.mem_Ico.mpr ⟨Int.emod_nonneg _ (ne_of_gt hPz),Int.emod_lt_of_pos _ hPz⟩
  rw [←arc_cover word P hP hp (Sum.inl i) hi] at hum
  obtain ⟨r,hr,hu⟩ := Finset.mem_biUnion.mp hum
  obtain ⟨a,ha,he⟩ := arc_mem.mp hu
  have hri := (occ_mem.mp hr).2.2
  let v := u-(a:ℤ)
  have hmod : (v%(P:ℤ))=r%(P:ℤ) := by
    have hh := arc_mod_start he
    dsimp [v]
    calc
      _ = (u%(P:ℤ)-(a:ℤ)%(P:ℤ))%(P:ℤ) := Int.sub_emod _ _ _
      _ = ((u%(P:ℤ))-(a:ℤ))%(P:ℤ) := by symm; rw [Int.sub_emod,Int.emod_emod]
      _ = _ := hh
  have hvi : word v=Sum.inl i := (word_congr word P hp hmod).trans hri
  let g:=gap word P hP hp (Sum.inl i) r
  have hg : g=nextGap word P hP hp (Sum.inl i) v hvi := gap_mod word P hP hp _ r v hri hvi hmod.symm
  have hnext : word (v+(g:ℤ))=Sum.inl i := by rw [hg]; exact (next_gap_spec _ _ _ _ _ _ _).2
  have hno : residue P hP u=Pinwheel.stepSlot (residue P hP r) a := by
    rw [←residue_step]
    apply Fin.ext
    change (u%(P:ℤ)).toNat=((r+(a:ℤ))%(P:ℤ)).toNat
    rw [he]
  have hrres : ((residue P hP r).val:ℤ)=r := by
    rw [residue_cast,Int.emod_eq_of_lt (occ_mem.mp hr).1 (occ_mem.mp hr).2.1]
  have hact : actualAt word P hP hp ((residue P hP r).val:ℤ)=g := by rw [hrres]; simp [actualAt,hri,g]
  have hnom : nominalAt word T b ((residue P hP r).val:ℤ)=T*b i := by rw [hrres]; simp [nominalAt,hri]
  have hshort := Pinwheel.endpoint_gap_short (fun s : Fin P=>s) (fun s=>actualAt word P hP hp s.val) (fun s=>nominalAt word T b s.val) (residue P hP r) a
    (by change a<actualAt word P hP hp ((residue P hP r).val:ℤ); rw [hact]; exact ha) (by rw [←hno]; exact hgood)
  change actualAt word P hP hp ((residue P hP r).val:ℤ)≤2*nominalAt word T b ((residue P hP r).val:ℤ) at hshort
  rw [hact,hnom] at hshort
  exact ⟨v,g,hvi,hnext,by dsimp [v]; omega,by dsimp [v]; omega,by simpa [mul_assoc] using hshort⟩

-- Endpoints simultaneously good give literal occurrences of every present label near both ends.
omit [Fintype I] in
theorem actual_bracketed (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) [NeZero P]
    (T : ℕ) (b : I→ℕ) (i : I) (hi : (Occ word P (Sum.inl i)).Nonempty) (s e : ℤ)
    (hT : 0<T) (hb : 0<b i) (hwin : 4*(T:ℤ)*b i≤e-s)
    (hs : residue P hP s∉actualBad word P hP hp T b) (he : residue P hP e∉actualBad word P hP hp T b) :
    ∃ a z : ℤ,word a=Sum.inl i ∧ word z=Sum.inl i ∧ s≤a ∧ a≤s+2*(T:ℤ)*b i ∧ e-2*(T:ℤ)*b i≤z ∧ z≤e ∧ a≤z := by
  obtain ⟨u,g,hu,hu',hu0,hu1,hg⟩ := endpoint_actual word P hP hp T b i hi s hs
  obtain ⟨v,h,hv,hv',hv0,hv1,hh⟩ := endpoint_actual word P hP hp T b i hi e he
  obtain ⟨a,z,ha,hz,ha0,ha1,hz0,hz1,haz⟩ := Pinwheel.endpoint_brackets s e ((T:ℤ)*b i) u v g h (by positivity) (by nlinarith) ⟨hu0,hu1⟩ ⟨hv0,hv1⟩ (by exact_mod_cast (show g≤2*(T*b i) by simpa [mul_assoc] using hg)) (by exact_mod_cast (show h≤2*(T*b i) by simpa [mul_assoc] using hh))
  refine ⟨a,z,?_,hz ▸ hv,ha0,by nlinarith,by nlinarith,hz1,haz⟩
  rcases ha with rfl|rfl <;> assumption
end PinwheelGap

#print axioms PinwheelGap.residue
#print axioms PinwheelGap.residue_cast
#print axioms PinwheelGap.residue_id
#print axioms PinwheelGap.residue_step
#print axioms PinwheelGap.endpoint_actual
#print axioms PinwheelGap.actual_bracketed
