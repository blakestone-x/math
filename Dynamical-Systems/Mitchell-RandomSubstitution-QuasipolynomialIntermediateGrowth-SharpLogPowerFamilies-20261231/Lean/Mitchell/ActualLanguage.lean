import Mitchell.Counts
namespace Mitchell
noncomputable section

theorem extend_r (P : Params) (m : ℕ) (w : Word) (hw : w ∈ words P m P.r) :
    ∃ v ∈ words P (m+1) P.r, w <+: v := by
  let u := List.replicate (P.t P.r) (P.r-1) ++ List.replicate (P.k-1-P.t P.r) 0
  obtain ⟨z,hz⟩ := expand_nonempty (words P m) (words_nonempty P m) u
  refine ⟨w++z,?_ ,⟨z,rfl⟩⟩
  rw [words,rule_level P P.r P.hr (by rfl),Finset.singleton_biUnion]
  exact mem_join.mpr ⟨w,hw,z,hz,rfl⟩

theorem d_context (P : Params) (m : ℕ) (w : Word) (hw : w ∈ words P m P.r) :
    List.replicate (P.k^m) 0 ++ w ++ List.replicate ((P.k-2)*P.k^m) 0
      ∈ words P (m+1) (P.r+1) := by
  rw [words,rule_d,Finset.singleton_biUnion]
  have hZ := words_zero P m
  have hE := expand_zero P m (P.k-2)
  rw [expand,expand,hZ,hE]
  exact mem_join.mpr ⟨List.replicate (P.k^m) 0,by simp,w++List.replicate ((P.k-2)*P.k^m) 0,mem_join.mpr ⟨w,hw,List.replicate ((P.k-2)*P.k^m) 0,by simp,rfl⟩,by simp⟩

def WordAt (P : Params) (m : ℕ) := {w : Word // w ∈ words P m P.r}

def extendWord (P : Params) (m : ℕ) (w : WordAt P m) : WordAt P (m+1) :=
  ⟨Classical.choose (extend_r P m w.val w.property),
    (Classical.choose_spec (extend_r P m w.val w.property)).1⟩

theorem extendWord_prefix (P : Params) (m : ℕ) (w : WordAt P m) :
    w.val <+: (extendWord P m w).val :=
  (Classical.choose_spec (extend_r P m w.val w.property)).2

def tower (P : Params) (m : ℕ) (w : WordAt P m) : (n : ℕ) → WordAt P (m+n)
  | 0 => w
  | n+1 => extendWord P (m+n) (tower P m w n)

theorem tower_prefix (P : Params) (m : ℕ) (w : WordAt P m) {i j : ℕ} (hij : i≤j) :
    (tower P m w i).val <+: (tower P m w j).val := by
  induction j,hij using Nat.le_induction with
  | base => exact ⟨[],by simp⟩
  | succ j hj ih => exact ih.trans (extendWord_prefix P (m+j) (tower P m w j))

theorem tower_length (P : Params) (m : ℕ) (w : WordAt P m) (n : ℕ) :
    (tower P m w n).val.length=P.k^(m+n) :=
  words_length P (m+n) P.r _ (tower P m w n).property

theorem tower_index (P : Params) (m : ℕ) (w : WordAt P m) (n : ℕ) :
    n < (tower P m w n).val.length := by
  rw [tower_length]
  have hp : n < P.k^n := Nat.lt_pow_self (by have := P.hk; omega)
  exact hp.trans_le (Nat.pow_le_pow_right (by have := P.hk; omega) (by omega))

def point (P : Params) (m : ℕ) (w : WordAt P m) (z : ℤ) : ℕ :=
  if 0 ≤ z then (tower P m w z.toNat).val[z.toNat]'(tower_index P m w z.toNat)
  else 0

theorem point_read (P : Params) (m : ℕ) (w : WordAt P m) (N : ℕ) (z : ℤ)
    (hz : 0≤z) (hN : z.toNat≤N) :
    point P m w z = (tower P m w N).val[z.toNat]'(lt_of_le_of_lt hN (tower_index P m w N)) := by
  unfold point
  rw [if_pos hz]
  exact (tower_prefix P m w hN).getElem (tower_index P m w z.toNat)

def window (x : ℤ → ℕ) (p : ℤ) (n : ℕ) : Word :=
  List.ofFn (fun i : Fin n => x (p+(i.val:ℤ)))

def Factor (u v : Word) : Prop := ∃ l r : Word, v=l++u++r

def Allowed (P : Params) (u : Word) : Prop :=
  ∃ m a : ℕ, a≤P.r+1 ∧ ∃ v ∈ words P m a, Factor u v

def X (P : Params) (x : ℤ → ℕ) : Prop := ∀ p : ℤ, ∀ n : ℕ, Allowed P (window x p n)

def ActualWord (P : Params) (u : Word) : Prop :=
  ∃ x : ℤ → ℕ, X P x ∧ ∃ p : ℤ, window x p u.length=u

theorem window_length (x : ℤ→ℕ) (p : ℤ) (n : ℕ) : (window x p n).length=n := by
  simp [window]

theorem context_window (P : Params) (m : ℕ) (w : WordAt P m) (p : ℤ) (n : ℕ) :
    Allowed P (window (point P m w) p n) := by
  let N := p.natAbs+n
  let L := P.k^(m+N)
  let v := (tower P m w N).val
  let V := List.replicate L 0 ++ v ++ List.replicate ((P.k-2)*L) 0
  have hL : N<L := by simpa [L,tower_length] using tower_index P m w N
  have hvL : v.length=L := tower_length P m w N
  have hV : V.length= L+L+(P.k-2)*L := by simp [V,hvL,Nat.add_assoc]
  have hP : 0 ≤ p+(L:ℤ) := by
    have hN : p.natAbs≤N := by simp [N]
    omega
  let off := (p+(L:ℤ)).toNat
  have hoff : (off:ℤ)=p+L := Int.toNat_of_nonneg hP
  have hRange : off+n≤V.length := by
    have hN : p.natAbs+n=N := rfl
    omega
  have hwindow : window (point P m w) p n = (V.drop off).take n := by
    apply List.ext_getElem
    · simp [window_length,List.length_take,List.length_drop]; omega
    · intro i hi1 hi2
      have hi : i<n := by simpa [window] using hi1
      let z := p+(i:ℤ)
      have hiN : |z| ≤ (N:ℤ) := by
        have hN : (N:ℤ)=(p.natAbs:ℤ)+n := by simp [N]
        rw [abs_le]; dsimp [z]; omega
      have hidx : (off+i:ℕ)<V.length := by omega
      have hidxCast : ((off+i:ℕ):ℤ)=z+L := by dsimp [z]; omega
      rw [List.getElem_take,List.getElem_drop]
      change (window (point P m w) p n)[i] = V[off+i]
      simp only [window,List.getElem_ofFn]
      change point P m w z = V[off+i]
      by_cases hz : 0≤z
      · have hzN : z.toNat≤N := by omega
        have hge : L≤off+i := by omega
        have hlt : off+i<L+L := by omega
        rw [point_read P m w N z hz hzN]
        change _ = (List.replicate L 0 ++ v ++ List.replicate ((P.k-2)*L) 0)[off+i]
        rw [List.getElem_append_left (by simp [hvL]; exact hlt),
          List.getElem_append_right (by simp; exact hge)]
        have he : off+i-L=z.toNat := by omega
        simp only [List.length_replicate,he]; rfl
      · have hlt : off+i<L := by omega
        have hlt' : off+i<L+L := by omega
        simp only [point,if_neg hz]
        change _ = (List.replicate L 0 ++ v ++ List.replicate ((P.k-2)*L) 0)[off+i]
        rw [List.getElem_append_left (by simp [hvL]; exact hlt'),
          List.getElem_append_left (by simp; exact hlt)]
        simp
  refine ⟨m+N+1,P.r+1,by rfl,V,d_context P (m+N) v (tower P m w N).property,?_⟩
  refine ⟨V.take off,(V.drop off).drop n,?_⟩
  rw [hwindow,List.append_assoc,List.take_append_drop,List.take_append_drop]

theorem point_X (P : Params) (m : ℕ) (w : WordAt P m) : X P (point P m w) :=
  context_window P m w

theorem words_r_actual (P : Params) (m : ℕ) (w : Word) (hw : w ∈ words P m P.r) :
    ActualWord P w := by
  let u : WordAt P m := ⟨w,hw⟩
  refine ⟨point P m u,point_X P m u,0,?_⟩
  apply List.ext_getElem
  · simp [window_length]
  · intro i hi1 hi2
    simp only [window,List.getElem_ofFn]
    change point P m u (0+(i:ℤ))=w[i]
    have hiZ : 0 ≤ (i:ℤ) := by positivity
    rw [zero_add,point_read P m u i (i:ℤ) hiZ (by simp)]
    have hpref := tower_prefix P m u (i:=0) (j:=i) (Nat.zero_le i)
    have hh := hpref.getElem (show i < (tower P m u 0).val.length by exact hi2)
    simpa using hh.symm

end
end Mitchell

#print axioms Mitchell.extend_r
#print axioms Mitchell.d_context
#print axioms Mitchell.extendWord_prefix
#print axioms Mitchell.tower_prefix
#print axioms Mitchell.tower_length
#print axioms Mitchell.tower_index
#print axioms Mitchell.point_read
#print axioms Mitchell.window_length
#print axioms Mitchell.context_window
#print axioms Mitchell.point_X
#print axioms Mitchell.words_r_actual
