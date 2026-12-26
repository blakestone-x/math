import EJMPolygon
open scoped BigOperators
namespace EJMCyclic
open EJMFinite EJMPhysical EJMRadius EJMPolygon
noncomputable section
set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

abbrev Rep (m h : ℕ) := {z : Q m // weight z=h}

def rotate {m h : ℕ} [NeZero m] (a : Fin m) (z : Rep m h) : Rep m h :=
  ⟨fun i => z.val (i+a), (weight_perm (Equiv.addRight a) z.val).trans z.property⟩

theorem rotate_zero {m h : ℕ} [NeZero m] (z : Rep m h) : rotate 0 z=z := by
  apply Subtype.ext
  funext i
  simp [rotate]

theorem rotate_add {m h : ℕ} [NeZero m] (a b : Fin m) (z : Rep m h) :
    rotate a (rotate b z)=rotate (a+b) z := by
  apply Subtype.ext
  funext i
  simp [rotate,add_assoc]

def rotateEquiv {m h : ℕ} [NeZero m] (a : Fin m) : Rep m h ≃ Rep m h where
  toFun := rotate a
  invFun := rotate (-a)
  left_inv := by intro z; rw [rotate_add,neg_add_cancel,rotate_zero]
  right_inv := by intro z; rw [rotate_add,add_neg_cancel,rotate_zero]

def orbitSetoid (m h : ℕ) [NeZero m] : Setoid (Rep m h) where
  r := fun z w => ∃ a : Fin m, rotate a z=w
  iseqv := {
    refl := fun z => ⟨0,rotate_zero z⟩
    symm := by
      rintro z w ⟨a,rfl⟩
      exact ⟨-a,by rw [rotate_add,neg_add_cancel,rotate_zero]⟩
    trans := by
      rintro z w t ⟨a,rfl⟩ ⟨b,rfl⟩
      exact ⟨b+a,(rotate_add b a z).symm⟩ }

abbrev Orb (m h : ℕ) [NeZero m] := Quotient (orbitSetoid m h)
noncomputable instance orbDecidableEq (m h : ℕ) [NeZero m] : DecidableEq (Orb m h) := Classical.decEq _
noncomputable instance orbFintype (m h : ℕ) [NeZero m] : Fintype (Orb m h) := Fintype.ofFinite _

def orbitOf {m h : ℕ} [NeZero m] (z : Rep m h) : Orb m h := Quotient.mk _ z

theorem orbitOf_rotate {m h : ℕ} [NeZero m] (a : Fin m) (z : Rep m h) :
    orbitOf (rotate a z)=orbitOf z := by
  apply Eq.symm
  apply Quotient.sound
  exact ⟨a,rfl⟩

def fiber {m h : ℕ} [NeZero m] (o : Orb m h) : Finset (Rep m h) :=
  Finset.univ.filter (fun z => orbitOf z=o)

theorem orbit_fiber_le {m h : ℕ} [NeZero m] (o : Orb m h) : (fiber o).card≤m := by
  classical
  have he : fiber o ⊆ Finset.univ.image (fun a : Fin m => rotate a o.out) := by
    intro z hz
    have hh : orbitOf z=o := (Finset.mem_filter.mp (show z ∈ Finset.univ.filter (fun z => orbitOf z=o) from hz)).2
    have h' : orbitOf o.out=orbitOf z := (Quotient.out_eq o).trans hh.symm
    have hr := Quotient.exact h'
    obtain ⟨a,ha⟩ := hr
    exact Finset.mem_image.mpr ⟨a,Finset.mem_univ _,ha⟩
  calc
    _ ≤ _ := Finset.card_le_card he
    _ ≤ _ := by simpa using Finset.card_image_le (s:=(Finset.univ:Finset (Fin m))) (f:=fun a => rotate a o.out)

theorem orbit_fiber_pos {m h : ℕ} [NeZero m] (o : Orb m h) : 0<(fiber o).card := by
  apply Finset.card_pos.mpr
  refine ⟨o.out,?_⟩
  unfold fiber
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,Quotient.out_eq o⟩

theorem orbit_fiber_sum {m h : ℕ} [NeZero m] :
    ∑ o : Orb m h,(fiber o).card=Nat.choose m h := by
  have he := Finset.sum_fiberwise_of_maps_to (s:=(Finset.univ:Finset (Rep m h)))
      (t:=(Finset.univ:Finset (Orb m h))) (g:=orbitOf) (fun _ _ => Finset.mem_univ _)
      (fun _ => (1:ℕ))
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one,Finset.card_univ] at he
  change ∑ o : Orb m h,(fiber o).card=Fintype.card (Rep m h) at he
  rw [Fintype.card_subtype,card_weight_fiber] at he
  exact he

theorem orbit_weighted_sum {m h : ℕ} [NeZero m] (g : Orb m h→ℂ) :
    ∑ z : Rep m h,g (orbitOf z) = ∑ o : Orb m h,((fiber o).card:ℂ)*g o := by
  have he := Finset.sum_fiberwise_of_maps_to (s:=(Finset.univ:Finset (Rep m h)))
      (t:=(Finset.univ:Finset (Orb m h))) (g:=orbitOf) (fun _ _ => Finset.mem_univ _)
      (fun z => g (orbitOf z))
  rw [← he]
  apply Finset.sum_congr rfl
  intro o ho
  have hh : (∑ z ∈ Finset.univ.filter (fun z : Rep m h => orbitOf z=o),g (orbitOf z)) =
      ∑ z ∈ Finset.univ.filter (fun z : Rep m h => orbitOf z=o),g o := by
    apply Finset.sum_congr rfl
    intro z hz
    rw [(Finset.mem_filter.mp hz).2]
  rw [hh,Finset.sum_const,nsmul_eq_mul]
  rfl

theorem maxLen_le_all (L : ℕ→ℝ) (n : ℕ) (M : ℝ) (hM : 0≤M)
    (hL : ∀ k<n,L k≤M) : maxLen L n≤M := by
  induction n with
  | zero => exact hM
  | succ n ih => exact max_le (ih (fun k hk => hL k (by omega))) (hL n (by omega))

theorem cyclic_phase_balance (m h : ℕ) [NeZero m] (hm : 2*m≤Nat.choose m h) :
    ∃ g : Rep m h→ℂ, (∀ z,(starRingEnd ℂ) (g z)*g z=1) ∧
      (∀ a z,g (rotate a z)=g z) ∧ (∑ z,g z)=0 := by
  classical
  let d := Fintype.card (Orb m h)
  let e := Fintype.equivFin (Orb m h)
  let L : ℕ→ℝ := fun k => if hk : k<d then ((fiber (e.symm ⟨k,hk⟩)).card:ℝ) else 0
  have hL : ∀ k,0≤L k := by intro k; unfold L; split <;> positivity
  have hLd : ∀ k<d,L k≤m := by
    intro k hk
    simp only [L,dif_pos hk]
    exact_mod_cast orbit_fiber_le (e.symm ⟨k,hk⟩)
  have hsum : sumLen L d=(Nat.choose m h:ℝ) := by
    unfold sumLen
    rw [Finset.sum_range]
    have he : (∑ i : Fin d,L i.val) = ∑ o : Orb m h,((fiber o).card:ℝ) := by
      calc
        _ = ∑ i : Fin d,((fiber (e.symm i)).card:ℝ) := by apply Finset.sum_congr rfl; intro i hi; simp [L,i.isLt]
        _ = _ := Equiv.sum_comp e.symm (fun o : Orb m h => ((fiber o).card:ℝ))
    rw [he,← Nat.cast_sum,orbit_fiber_sum]
  have hmax := maxLen_le_all L d (m:ℝ) (by positivity) hLd
  have hr : 2*maxLen L d-sumLen L d≤‖(0:ℂ)‖ := by
    rw [norm_zero,hsum]
    have hh : ((2*m:ℕ):ℝ)≤(Nat.choose m h:ℝ) := by exact_mod_cast hm
    push_cast at hh
    linarith
  obtain ⟨p,hp,hp0⟩ := polygon_resultant L d hL 0 hr (by rw [norm_zero,hsum]; positivity)
  let G : Orb m h→ℂ := fun o => p (e o).val/((fiber o).card:ℂ)
  have hnorm : ∀ o,‖G o‖=1 := by
    intro o
    have h := hp (e o).val (e o).isLt
    have he : L (e o).val=((fiber o).card:ℝ) := by
      have hs : (e o).val<d := (e o).isLt
      simp only [L,dif_pos hs,Fin.eta,Equiv.symm_apply_apply]
    rw [he] at h
    unfold G
    rw [norm_div,h,show ‖((fiber o).card:ℂ)‖=((fiber o).card:ℝ) by simp]
    exact div_self (by exact_mod_cast (orbit_fiber_pos o).ne')
  let g : Rep m h→ℂ := fun z => G (orbitOf z)
  refine ⟨g,?_,?_,?_⟩
  · intro z
    change (starRingEnd ℂ) (G (orbitOf z))*G (orbitOf z)=1
    rw [mul_comm,Complex.mul_conj,Complex.normSq_eq_norm_sq,hnorm]
    norm_num
  · intro a z
    simp [g,orbitOf_rotate]
  · change ∑ z : Rep m h,G (orbitOf z)=0
    rw [orbit_weighted_sum]
    have he : ∑ o : Orb m h,((fiber o).card:ℂ)*G o = ∑ o : Orb m h,p (e o).val := by
      apply Finset.sum_congr rfl
      intro o ho
      dsimp [G]
      have hn : ((fiber o).card:ℂ)≠0 := by exact_mod_cast (orbit_fiber_pos o).ne'
      field_simp
    rw [he]
    have hh := Equiv.sum_comp e (fun i : Fin d => p i.val)
    rw [hh,Fin.sum_univ_eq_sum_range,hp0]

theorem cyclic_signed_balance {m h : ℕ} [NeZero m] (g : Rep m h→ℂ)
    (hg : ∀ a z,g (rotate a z)=g z) (hs : ∑ z,g z=0) (j : Fin m) :
    ∑ z : Rep m h,g z*(sign2 (z.val j):ℂ)=0 := by
  let F : Fin m→ℂ := fun j => ∑ z : Rep m h,g z*(sign2 (z.val j):ℂ)
  have he : ∀ i : Fin m,F i=F j := by
    intro i
    let a := j-i
    have ha : i+a=j := by dsimp [a]; abel
    have hh := Equiv.sum_comp (rotateEquiv (h:=h) a) (fun z : Rep m h => g z*(sign2 (z.val i):ℂ))
    change (∑ z : Rep m h,g (rotate a z)*(sign2 (z.val (i+a)):ℂ)) = F i at hh
    simp_rw [hg,ha] at hh
    exact hh.symm
  have hsum : ∑ i,F i=0 := by
    unfold F
    rw [Finset.sum_comm]
    have hpoint : ∀ z : Rep m h, (∑ i,g z*(sign2 (z.val i):ℂ))=g z*((m:ℂ)-2*h) := by
      intro z
      rw [← Finset.mul_sum]
      congr 1
      have hh := magnet_weight z.val
      rw [z.property] at hh
      unfold magnet at hh
      simp_rw [char_unit] at hh
      exact_mod_cast hh
    simp_rw [hpoint]
    rw [← Finset.sum_mul,hs,zero_mul]
  simp_rw [he] at hsum
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fin] at hsum
  have hn : (m:ℂ)≠0 := by exact_mod_cast NeZero.ne m
  exact (mul_eq_zero.mp hsum).resolve_left hn

theorem enough_reps (h : ℕ) (hh : 3≤h) : 2*(2*h-1)≤Nat.choose (2*h-1) h := by
  have hs := Nat.choose_symm (n:=2*h-1) (k:=h-1) (by omega)
  rw [show 2*h-1-(h-1)=h by omega] at hs
  have hm : Nat.choose (2*h-1) 2≤Nat.choose (2*h-1) (h-1) := by
    have haux : ∀ k, 2≤k → k≤h-1 → (Nat.choose (2*h-1) 2:ℝ)≤Nat.choose (2*h-1) k := by
      intro k
      induction k with
      | zero => intro hk; omega
      | succ k ih =>
        intro hk hk2
        by_cases he : k+1=2
        · rw [he]
        · have hinc := Nat.choose_succ_right_eq (2*h-1) k
          have hc : (Nat.choose (2*h-1) (k+1):ℝ)*((k+1:ℕ):ℝ) =
              (Nat.choose (2*h-1) k:ℝ)*((2*h-1-k:ℕ):ℝ) := by exact_mod_cast hinc
          have hle : ((k+1:ℕ):ℝ)≤((2*h-1-k:ℕ):ℝ) := by exact_mod_cast (show k+1≤2*h-1-k by omega)
          have hi : (Nat.choose (2*h-1) k:ℝ) ≤ Nat.choose (2*h-1) (k+1) := by
            apply (mul_le_mul_iff_left₀ (by positivity : (0:ℝ)<((k+1:ℕ):ℝ))).mp
            exact (mul_le_mul_of_nonneg_left hle (by positivity)).trans (le_of_eq hc.symm)
          exact le_trans (ih (by omega) (by omega)) hi
    exact_mod_cast haux (h-1) (by omega) (by omega)
  rw [hs]
  apply le_trans _ hm
  rw [Nat.choose_two_right]
  have hn : 4≤2*h-1-1 := by omega
  have he := Nat.mul_le_mul_left (2*h-1) hn
  omega

def lift0 {m : ℕ} (z : Q m) : Q (m+1) := Fin.lastCases 0 z
def dropLast {m : ℕ} (z : Q (m+1)) : Q m := fun i => z i.castSucc

theorem lift0_last {m : ℕ} (z : Q m) : lift0 z (Fin.last m)=0 := by simp [lift0]
theorem lift0_cast {m : ℕ} (z : Q m) (i : Fin m) : lift0 z i.castSucc=z i := by simp [lift0]
theorem drop_lift0 {m : ℕ} (z : Q m) : dropLast (lift0 z)=z := by funext i; simp [dropLast,lift0]
theorem lift0_drop {m : ℕ} (z : Q (m+1)) (hz : z (Fin.last m)=0) :
    lift0 (dropLast z)=z := by
  funext i
  refine Fin.lastCases ?_ (fun i => ?_) i
  · simp [lift0,hz]
  · simp [lift0,dropLast]
theorem weight_lift0 {m : ℕ} (z : Q m) : weight (lift0 z)=weight z := by
  unfold weight
  rw [Fin.sum_univ_castSucc]
  simp [lift0]
theorem weight_drop {m : ℕ} (z : Q (m+1)) (hz : z (Fin.last m)=0) :
    weight (dropLast z)=weight z := by
  rw [← weight_lift0,lift0_drop z hz]

def tieForward {m h : ℕ} (hm : m+1=2*h) (p : Rep m h × Bool) :
    Rep (m+1) h := by
  let z := lift0 p.1.val
  have hz : weight z=h := (weight_lift0 p.1.val).trans p.1.property
  exact if p.2 then ⟨z+allOnes (m+1),by have hw := weight_complement z; omega⟩ else ⟨z,hz⟩

def tieBackward {m h : ℕ} (hm : m+1=2*h) (y : Rep (m+1) h) :
    Rep m h × Bool := by
  by_cases he : y.val (Fin.last m)=0
  · exact (⟨dropLast y.val,(weight_drop y.val he).trans y.property⟩,false)
  · have h1 : y.val (Fin.last m)=1 := by
      have h : ∀ a : ZMod 2,a=0 ∨ a=1 := by decide +kernel
      exact (h _).resolve_left he
    have h0 : (y.val+allOnes (m+1)) (Fin.last m)=0 := by simp [h1,allOnes,f2_add_self]
    have hw : weight (y.val+allOnes (m+1))=h := by have hh := weight_complement y.val; have hy := y.property; omega
    exact (⟨dropLast (y.val+allOnes (m+1)),(weight_drop _ h0).trans hw⟩,true)

theorem tieBackward_forward {m h : ℕ} (hm : m+1=2*h) (p : Rep m h × Bool) :
    tieBackward hm (tieForward hm p)=p := by
  obtain ⟨z,b⟩ := p
  cases b
  · simp [tieBackward,tieForward,lift0_last,drop_lift0]
  · have h1 : (lift0 z.val+allOnes (m+1)) (Fin.last m)=1 := by simp [lift0_last,allOnes]
    have hh : lift0 z.val+allOnes (m+1)+allOnes (m+1)=lift0 z.val := by rw [add_assoc,cube_add_self,add_zero]
    simp [tieBackward,tieForward,h1,hh,drop_lift0]

theorem tieForward_backward {m h : ℕ} (hm : m+1=2*h) (y : Rep (m+1) h) :
    tieForward hm (tieBackward hm y)=y := by
  by_cases he : y.val (Fin.last m)=0
  · apply Subtype.ext
    simp [tieBackward,tieForward,he,lift0_drop]
  · have h1 : y.val (Fin.last m)=1 := by
      have h : ∀ a : ZMod 2,a=0 ∨ a=1 := by decide +kernel
      exact (h _).resolve_left he
    have h0 : (y.val+allOnes (m+1)) (Fin.last m)=0 := by simp [h1,allOnes,f2_add_self]
    apply Subtype.ext
    simp only [tieBackward,dif_neg he,tieForward,if_pos]
    rw [lift0_drop _ h0,add_assoc,cube_add_self,add_zero]

def tieEquiv {m h : ℕ} (hm : m+1=2*h) : Rep m h × Bool ≃ Rep (m+1) h where
  toFun := tieForward hm
  invFun := tieBackward hm
  left_inv := tieBackward_forward hm
  right_inv := tieForward_backward hm

def alphaPlus : ℂ := (1+Complex.I)/((Real.sqrt 2:ℝ):ℂ)
def alphaMinus : ℂ := (1-Complex.I)/((Real.sqrt 2:ℝ):ℂ)

theorem alphaPlus_unit : (starRingEnd ℂ) alphaPlus*alphaPlus=1 := by
  have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
  have hn : (((Real.sqrt 2:ℝ):ℂ))≠0 := by intro he; rw [he] at hs; norm_num at hs
  unfold alphaPlus
  rw [map_div₀,map_add,Complex.conj_I,map_one,Complex.conj_ofReal]
  field_simp
  rw [hs]
  linear_combination -Complex.I_sq

theorem alphaMinus_unit : (starRingEnd ℂ) alphaMinus*alphaMinus=1 := by
  have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
  have hn : (((Real.sqrt 2:ℝ):ℂ))≠0 := by intro he; rw [he] at hs; norm_num at hs
  unfold alphaMinus
  rw [map_div₀,map_sub,Complex.conj_I,map_one,Complex.conj_ofReal]
  field_simp
  rw [hs]
  linear_combination -Complex.I_sq

theorem alpha_cross : ((starRingEnd ℂ) alphaPlus*alphaMinus).re=0 := by
  unfold alphaPlus alphaMinus
  rw [map_div₀,map_add,Complex.conj_I,map_one,Complex.conj_ofReal,div_mul_div_comm]
  have he : (1-Complex.I)*(1-Complex.I)=-2*Complex.I := by linear_combination Complex.I_sq
  rw [← sub_eq_add_neg,he,← pow_two]
  have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
  rw [hs]
  have he : (-2*Complex.I)/2=-Complex.I := by ring
  rw [he]
  simp

def tieLift {m h : ℕ} (hm : m+1=2*h) (g : Rep m h→ℂ) (y : Q (m+1)) : ℂ :=
  if hy : weight y=h then
    let p := tieBackward hm ⟨y,hy⟩
    (if p.2 then alphaMinus else alphaPlus)*g p.1
  else 0

theorem tieLift_forward {m h : ℕ} (hm : m+1=2*h) (g : Rep m h→ℂ) (p : Rep m h × Bool) :
    tieLift hm g (tieForward hm p).val=(if p.2 then alphaMinus else alphaPlus)*g p.1 := by
  unfold tieLift
  rw [dif_pos (tieForward hm p).property]
  change (if (tieBackward hm (tieForward hm p)).2 then alphaMinus else alphaPlus)*g (tieBackward hm (tieForward hm p)).1=_
  rw [tieBackward_forward]

theorem tieForward_complement {m h : ℕ} (hm : m+1=2*h) (p : Rep m h × Bool) :
    (tieForward hm (p.1,!p.2)).val=(tieForward hm p).val+allOnes (m+1) := by
  obtain ⟨z,b⟩ := p
  cases b
  · simp [tieForward]
  · simp [tieForward,add_assoc,cube_add_self]

theorem alpha_cross_reverse : ((starRingEnd ℂ) alphaMinus*alphaPlus).re=0 := by
  have h : (starRingEnd ℂ) ((starRingEnd ℂ) alphaPlus*alphaMinus) =
      (starRingEnd ℂ) alphaMinus*alphaPlus := by rw [map_mul,Complex.conj_conj,mul_comm]
  rw [← h,Complex.conj_re,alpha_cross]

theorem tieLift_unit {m h : ℕ} (hm : m+1=2*h) (g : Rep m h→ℂ)
    (hg : ∀ z,(starRingEnd ℂ) (g z)*g z=1) (y : Q (m+1)) (hy : weight y=h) :
    (starRingEnd ℂ) (tieLift hm g y)*tieLift hm g y=1 := by
  let p := tieBackward hm ⟨y,hy⟩
  have he : (tieForward hm p).val=y := congrArg Subtype.val (tieForward_backward hm ⟨y,hy⟩)
  rw [← he,tieLift_forward,map_mul]
  let a := if p.2 then alphaMinus else alphaPlus
  change (starRingEnd ℂ) a*(starRingEnd ℂ) (g p.1)*(a*g p.1)=1
  have ha : (starRingEnd ℂ) a*a=1 := by dsimp [a]; split <;> first | exact alphaMinus_unit | exact alphaPlus_unit
  calc
    _ = ((starRingEnd ℂ) a*a)*((starRingEnd ℂ) (g p.1)*g p.1) := by ring
    _ = _ := by rw [ha,hg,one_mul]

theorem tieLift_quadrature {m h : ℕ} (hm : m+1=2*h) (g : Rep m h→ℂ)
    (hg : ∀ z,(starRingEnd ℂ) (g z)*g z=1) (y : Q (m+1)) (hy : weight y=h) :
    ((starRingEnd ℂ) (tieLift hm g y)*tieLift hm g (y+allOnes (m+1))).re=0 := by
  let p := tieBackward hm ⟨y,hy⟩
  have he : (tieForward hm p).val=y := congrArg Subtype.val (tieForward_backward hm ⟨y,hy⟩)
  rw [← he,← tieForward_complement hm p,tieLift_forward,tieLift_forward,map_mul]
  let a := if p.2 then alphaMinus else alphaPlus
  let b := if !p.2 then alphaMinus else alphaPlus
  change ((starRingEnd ℂ) a*(starRingEnd ℂ) (g p.1)*(b*g p.1)).re=0
  have hab : ((starRingEnd ℂ) a*b).re=0 := by
    dsimp [a,b]
    cases hq : p.2
    · simpa [hq] using alpha_cross
    · simpa [hq] using alpha_cross_reverse
  calc
    _ = (((starRingEnd ℂ) a*b)*((starRingEnd ℂ) (g p.1)*g p.1)).re := by congr 1; ring
    _ = _ := by rw [hg,mul_one,hab]

theorem tieLift_sum_zero {m h : ℕ} (hm : m+1=2*h) (g : Rep m h→ℂ)
    (hs : ∑ z,g z=0) (hsgn : ∀ j : Fin m,∑ z : Rep m h,g z*(sign2 (z.val j):ℂ)=0)
    (j : Fin (m+1)) :
    ∑ y ∈ Finset.univ.filter (fun y : Q (m+1) => weight y=h ∧ y j=1),tieLift hm g y=0 := by
  have hf : ∑ y ∈ Finset.univ.filter (fun y : Q (m+1) => weight y=h ∧ y j=1),tieLift hm g y =
      ∑ y : Rep (m+1) h,if y.val j=1 then tieLift hm g y.val else 0 := by
    rw [← Finset.sum_subtype (Finset.univ.filter (fun y : Q (m+1) => weight y=h)) (by intro y; simp)
      (fun y : Q (m+1) => if y j=1 then tieLift hm g y else 0)]
    rw [← Finset.sum_filter,Finset.filter_filter]
  rw [hf]
  have hh := Equiv.sum_comp (tieEquiv hm) (fun y : Rep (m+1) h => if y.val j=1 then tieLift hm g y.val else 0)
  rw [← hh,Fintype.sum_prod_type]
  simp_rw [Fintype.sum_bool]
  change ∑ z : Rep m h,((if (tieForward hm (z,true)).val j=1 then tieLift hm g (tieForward hm (z,true)).val else 0)+
    (if (tieForward hm (z,false)).val j=1 then tieLift hm g (tieForward hm (z,false)).val else 0))=0
  simp_rw [tieLift_forward]
  have he : ∀ z : Rep m h,
      ((if (tieForward hm (z,true)).val j=1 then (if (z,true).2 then alphaMinus else alphaPlus)*g z else 0)+
      (if (tieForward hm (z,false)).val j=1 then (if (z,false).2 then alphaMinus else alphaPlus)*g z else 0)) =
      ((alphaPlus+alphaMinus)/2)*g z+((alphaMinus-alphaPlus)/2)*g z*(sign2 (lift0 z.val j):ℂ) := by
    intro z
    have h : ∀ x : ZMod 2,x=0 ∨ x=1 := by decide +kernel
    rcases h (lift0 z.val j) with h0|h1
    · simp [tieForward,allOnes,h0,sign2]
      ring
    · simp [tieForward,allOnes,h1,sign2,show (1:ZMod 2)+1=0 by decide]
      ring
  calc
    _ = ∑ z : Rep m h, (((alphaPlus+alphaMinus)/2)*g z+((alphaMinus-alphaPlus)/2)*g z*(sign2 (lift0 z.val j):ℂ)) := by
      apply Finset.sum_congr rfl
      intro z hz
      exact he z
    _ = 0 := by
      rw [Finset.sum_add_distrib,← Finset.mul_sum,hs,mul_zero,zero_add]
      have hs' : ∑ z : Rep m h,g z*(sign2 (lift0 z.val j):ℂ)=0 := by
        refine Fin.lastCases ?_ (fun i => ?_) j
        · simp [lift0_last,sign2,hs]
        · simp_rw [lift0_cast]
          exact hsgn i
      calc
        _ = ((alphaMinus-alphaPlus)/2)*(∑ z : Rep m h,g z*(sign2 (lift0 z.val j):ℂ)) := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro z hz
          ring
        _ = _ := by rw [hs',mul_zero]

theorem generic_zero_tie (m h : ℕ) [NeZero m] (hm : m+1=2*h) (hc : 2*m≤Nat.choose m h) :
    ∃ q : Q (m+1)→ℂ,
      (∀ y, weight y=h → (starRingEnd ℂ) (q y)*q y=1 ∧
        ((starRingEnd ℂ) (q y)*q (y+allOnes (m+1))).re=0) ∧
      (∀ j : Fin (m+1),∑ y ∈ Finset.univ.filter (fun y : Q (m+1) => weight y=h ∧ y j=1),q y=0) := by
  obtain ⟨g,hg,hr,hs⟩ := cyclic_phase_balance m h hc
  exact ⟨tieLift hm g,fun y hy => ⟨tieLift_unit hm g hg y hy,tieLift_quadrature hm g hg y hy⟩,
    tieLift_sum_zero hm g hs (fun j => cyclic_signed_balance g hr hs j)⟩

end
end EJMCyclic

#print axioms EJMCyclic.rotate_zero
#print axioms EJMCyclic.rotate_add
#print axioms EJMCyclic.orbitOf_rotate
#print axioms EJMCyclic.orbit_fiber_le
#print axioms EJMCyclic.orbit_fiber_pos
#print axioms EJMCyclic.orbit_fiber_sum
#print axioms EJMCyclic.orbit_weighted_sum
#print axioms EJMCyclic.maxLen_le_all
#print axioms EJMCyclic.cyclic_phase_balance
#print axioms EJMCyclic.cyclic_signed_balance
#print axioms EJMCyclic.enough_reps
#print axioms EJMCyclic.lift0_last
#print axioms EJMCyclic.lift0_cast
#print axioms EJMCyclic.drop_lift0
#print axioms EJMCyclic.lift0_drop
#print axioms EJMCyclic.weight_lift0
#print axioms EJMCyclic.weight_drop
#print axioms EJMCyclic.tieBackward_forward
#print axioms EJMCyclic.tieForward_backward
#print axioms EJMCyclic.alphaPlus_unit
#print axioms EJMCyclic.alphaMinus_unit
#print axioms EJMCyclic.alpha_cross
#print axioms EJMCyclic.tieLift_forward
#print axioms EJMCyclic.tieForward_complement
#print axioms EJMCyclic.alpha_cross_reverse
#print axioms EJMCyclic.tieLift_unit
#print axioms EJMCyclic.tieLift_quadrature
#print axioms EJMCyclic.tieLift_sum_zero
#print axioms EJMCyclic.generic_zero_tie
