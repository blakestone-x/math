import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic

namespace Zhou

def rep (m n k : ℕ) : Prop := ∃ a b : ℕ, a*m+b*n=k

def frob (m n : ℕ) : ℕ := m*n-m-n

theorem rep_add {m n a b : ℕ} (ha : rep m n a) (hb : rep m n b) : rep m n (a+b) := by
  obtain ⟨x,y,rfl⟩ := ha
  obtain ⟨u,v,rfl⟩ := hb
  exact ⟨x+u,y+v,by ring⟩

theorem frob_not_rep {m n : ℕ} (cop : m.Coprime n) (hm : 1<m) (hn : 1<n) :
    ¬rep m n (frob m n) := by
  rintro ⟨a,b,h⟩
  have hmn : m+n≤m*n := Nat.add_le_mul hm hn
  apply cop.mul_add_mul_ne_mul (Nat.add_one_ne_zero a) (Nat.add_one_ne_zero b)
  unfold frob at h
  simp only [Nat.sub_sub] at h
  zify [hmn] at h ⊢
  linear_combination h

theorem rep_of_crt_le {m n k : ℕ} (cop : m.Coprime n)
    (h : (Nat.chineseRemainder cop 0 k).val≤k) : rep m n k := by
  let x := Nat.chineseRemainder cop 0 k
  obtain ⟨a,ha⟩ := Nat.modEq_zero_iff_dvd.mp x.property.1
  obtain ⟨b,hb⟩ := (Nat.modEq_iff_dvd' h).mp x.property.2
  exact ⟨a,b,by rw [mul_comm a m,←ha,mul_comm b n,←hb,Nat.add_sub_of_le h]⟩

theorem above_frob_rep {m n k : ℕ} (cop : m.Coprime n) (hm : 1<m) (hn : 1<n)
    (hk : frob m n<k) : rep m n k := by
  apply rep_of_crt_le cop
  let x := Nat.chineseRemainder cop 0 k
  have hx : x.val<m*n := Nat.chineseRemainder_lt_mul cop 0 k (by omega) (by omega)
  have hmn : m+n≤m*n := Nat.add_le_mul hm hn
  have hxm : x.val≤m*n-m := by
    apply Nat.ModEq.le_of_lt_add
      (x.property.1.trans (Nat.modEq_zero_iff_dvd.mpr (Nat.dvd_sub (dvd_mul_right m n) dvd_rfl)).symm)
    omega
  apply x.property.2.le_of_lt_add
  unfold frob at hk
  omega

theorem crt_bound {m n k : ℕ} (cop : m.Coprime n) (hm : 0<m) (hn : 0<n) :
    (Nat.chineseRemainder cop 0 k).val≤m*n-m := by
  let x := Nat.chineseRemainder cop 0 k
  have hx : x.val<m*n := Nat.chineseRemainder_lt_mul cop 0 k (by omega) (by omega)
  apply Nat.ModEq.le_of_lt_add
    (x.property.1.trans (Nat.modEq_zero_iff_dvd.mpr (Nat.dvd_sub (dvd_mul_right m n) dvd_rfl)).symm)
  omega

-- Exact symmetry of the two-generator numerical semigroup, all k≤F.
theorem frob_symmetry {m n k : ℕ} (cop : m.Coprime n) (hm : 1<m) (hn : 1<n)
    (hk : k≤frob m n) : rep m n (frob m n-k) ↔ ¬rep m n k := by
  constructor
  · intro hc hr
    have h := rep_add hc hr
    rw [Nat.sub_add_cancel hk] at h
    exact frob_not_rep cop hm hn h
  · intro hr
    let x := Nat.chineseRemainder cop 0 k
    have hlt : k<x.val := by
      by_contra! h
      exact hr (rep_of_crt_le cop h)
    have hxm := crt_bound (k:=k) cop (by omega) (by omega)
    change x.val≤m*n-m at hxm
    have hd : n∣x.val-k := (Nat.modEq_iff_dvd' (le_of_lt hlt)).mp x.property.2.symm
    obtain ⟨b,hb⟩ := hd
    have hbpos : 0<b := by
      by_contra! hz
      have hzero : b=0 := by omega
      rw [hzero,mul_zero] at hb
      omega
    have hdiv1 : m∣m*n-m-x.val :=
      Nat.dvd_sub (Nat.dvd_sub (dvd_mul_right m n) dvd_rfl) (Nat.modEq_zero_iff_dvd.mp x.property.1)
    obtain ⟨a,ha⟩ := hdiv1
    have hnle : n≤x.val-k := by rw [hb]; exact Nat.le_mul_of_pos_right _ hbpos
    have hmn : m+n≤m*n := Nat.add_le_mul hm hn
    refine ⟨a,b-1,?_⟩
    have hsub : (b-1)*n=b*n-n := by simpa using Nat.sub_mul b 1 n
    rw [hsub,mul_comm a m,←ha,mul_comm b n,←hb]
    unfold frob at hk ⊢
    change m*n-m-x.val+(x.val-k-n)=m*n-m-n-k
    omega

noncomputable def gaps (m n : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range (frob m n+1)).filter (fun k=>¬rep m n k)

noncomputable def represented (m n : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range (frob m n+1)).filter (rep m n)

theorem gaps_mem {m n k : ℕ} : k∈gaps m n ↔ k≤frob m n ∧ ¬rep m n k := by
  classical
  simp [gaps]

theorem represented_mem {m n k : ℕ} : k∈represented m n ↔ k≤frob m n ∧ rep m n k := by
  classical
  simp [represented]

theorem all_gaps_finite {m n : ℕ} (cop : m.Coprime n) (hm : 1<m) (hn : 1<n) :
    ∀ k, k∈gaps m n ↔ ¬rep m n k := by
  intro k
  rw [gaps_mem]
  constructor
  · exact And.right
  · intro h
    exact ⟨le_of_not_gt (fun hk=>h (above_frob_rep cop hm hn hk)),h⟩

theorem gap_rep_card_equal {m n : ℕ} (cop : m.Coprime n) (hm : 1<m) (hn : 1<n) :
    (gaps m n).card=(represented m n).card := by
  classical
  apply Finset.card_bij (fun k _=>frob m n-k)
  · intro a ha
    rw [gaps_mem] at ha
    rw [represented_mem]
    exact ⟨Nat.sub_le _ _,(frob_symmetry cop hm hn ha.1).2 ha.2⟩
  · intro a ha b hb he
    rw [gaps_mem] at ha hb
    omega
  · intro b hb
    rw [represented_mem] at hb
    refine ⟨frob m n-b,?_,by omega⟩
    rw [gaps_mem]
    refine ⟨Nat.sub_le _ _,?_⟩
    intro hr
    have hh := rep_add hr hb.2
    rw [Nat.sub_add_cancel hb.1] at hh
    exact frob_not_rep cop hm hn hh

theorem gap_rep_card_sum (m n : ℕ) :
    (gaps m n).card+(represented m n).card=frob m n+1 := by
  classical
  unfold gaps represented
  rw [add_comm]
  exact (Finset.card_filter_add_card_filter_not (s:=Finset.range (frob m n+1)) (rep m n)).trans (Finset.card_range _)

theorem genus_formula {m n : ℕ} (cop : m.Coprime n) (hm : 1<m) (hn : 1<n) :
    2*(gaps m n).card=(m-1)*(n-1) := by
  have h := gap_rep_card_sum m n
  rw [←gap_rep_card_equal cop hm hn] at h
  have hmn : m+n≤m*n := Nat.add_le_mul hm hn
  unfold frob at h
  rw [Nat.sub_mul,Nat.mul_sub,one_mul,mul_one]
  omega

def weight (a b : ℕ) (p : ℕ×ℕ) : ℕ := p.1*a+p.2*b

def shape (A B W Z : ℕ) : Finset (ℕ×ℕ) :=
  ((Finset.range A).product (Finset.range B)) \
  ((Finset.Ico (A-W) A).product (Finset.Ico (B-Z) B))

theorem mem_shape {A B W Z : ℕ} (p : ℕ×ℕ) :
    p∈shape A B W Z ↔ p.1<A ∧ p.2<B ∧ (p.1<A-W ∨ p.2<B-Z) := by
  simp [shape]
  omega

theorem shape_card (A B W Z : ℕ) (hW : W≤A) (hZ : Z≤B) :
    (shape A B W Z).card=A*B-W*Z := by
  unfold shape
  rw [Finset.card_sdiff_of_subset]
  · simp [Nat.card_Ico]
    rw [Nat.sub_sub_self hW,Nat.sub_sub_self hZ]
  · intro p hp
    obtain ⟨hp1,hp2⟩ := Finset.mem_product.mp hp
    exact Finset.mem_product.mpr ⟨Finset.mem_range.mpr (Finset.mem_Ico.mp hp1).2,Finset.mem_range.mpr (Finset.mem_Ico.mp hp2).2⟩

-- The actual three Apéry reductions decrease weight by rc, sc, or (r+s)c.
theorem shape_reduce (a b c A B W Z r s : ℕ)
    (hc : 0<c) (hr : 0<r) (hs : 0<s) (hW : W≤A) (hZ : Z≤B)
    (hA : A*a=Z*b+r*c) (hB : B*b=W*a+s*c)
    (p : ℕ×ℕ) : ∃ q∈shape A B W Z, ∃ t : ℕ, weight a b p=weight a b q+t*c := by
  have hcorner : (A-W)*a+(B-Z)*b=(r+s)*c := by
    rw [Nat.sub_mul,Nat.sub_mul,Nat.add_mul]
    have h1 := Nat.mul_le_mul_right a hW
    have h2 := Nat.mul_le_mul_right b hZ
    omega
  generalize h : weight a b p = k
  induction k using Nat.strong_induction_on generalizing p with
  | h k ih =>
    rcases p with ⟨u,v⟩
    by_cases hu : A≤u
    · let p' : ℕ×ℕ := (u-A,v+Z)
      have he : weight a b (u,v)=weight a b p'+r*c := by
        unfold weight p'
        simp only
        rw [Nat.sub_mul,Nat.add_mul]
        have h1 := Nat.mul_le_mul_right a hu
        omega
      have hlt : weight a b p'<k := by
        have hh := Nat.mul_pos hr hc
        omega
      obtain ⟨q,hq,t,ht⟩ := ih (weight a b p') hlt p' rfl
      refine ⟨q,hq,t+r,?_⟩
      rw [←h,he,ht,Nat.add_mul]
      omega
    · by_cases hv : B≤v
      · let p' : ℕ×ℕ := (u+W,v-B)
        have he : weight a b (u,v)=weight a b p'+s*c := by
          unfold weight p'
          simp only
          rw [Nat.add_mul,Nat.sub_mul]
          have h1 := Nat.mul_le_mul_right b hv
          omega
        have hlt : weight a b p'<k := by
          have hh := Nat.mul_pos hs hc
          omega
        obtain ⟨q,hq,t,ht⟩ := ih (weight a b p') hlt p' rfl
        refine ⟨q,hq,t+s,?_⟩
        rw [←h,he,ht,Nat.add_mul]
        omega
      · by_cases hcorner' : A-W≤u ∧ B-Z≤v
        · let p' : ℕ×ℕ := (u-(A-W),v-(B-Z))
          have he : weight a b (u,v)=weight a b p'+(r+s)*c := by
            unfold weight p'
            simp only
            rw [Nat.sub_mul u (A-W) a,Nat.sub_mul v (B-Z) b]
            have h1 := Nat.mul_le_mul_right a hcorner'.1
            have h2 := Nat.mul_le_mul_right b hcorner'.2
            omega
          have hlt : weight a b p'<k := by
            have hh := Nat.mul_pos (Nat.add_pos_left hr s) hc
            omega
          obtain ⟨q,hq,t,ht⟩ := ih (weight a b p') hlt p' rfl
          refine ⟨q,hq,t+(r+s),?_⟩
          rw [←h,he,ht]
          ring
        · refine ⟨(u,v),?_,0,by simpa using h.symm⟩
          rw [mem_shape]
          simp only
          omega

def rep3 (a b c k : ℕ) : Prop := ∃ u v t : ℕ, u*a+v*b+t*c=k

theorem rep3_iff_shape (a b c A B W Z r s : ℕ)
    (hc : 0<c) (hr : 0<r) (hs : 0<s) (hW : W≤A) (hZ : Z≤B)
    (hA : A*a=Z*b+r*c) (hB : B*b=W*a+s*c) (k : ℕ) :
    rep3 a b c k ↔ ∃ p∈shape A B W Z, ∃ t : ℕ, weight a b p+t*c=k := by
  constructor
  · rintro ⟨u,v,t,rfl⟩
    obtain ⟨p,hp,j,hj⟩ := shape_reduce a b c A B W Z r s hc hr hs hW hZ hA hB (u,v)
    refine ⟨p,hp,j+t,?_⟩
    change weight a b p+(j+t)*c=weight a b (u,v)+t*c
    rw [hj,Nat.add_mul]
    omega
  · rintro ⟨p,hp,t,ht⟩
    exact ⟨p.1,p.2,t,ht⟩

def residue (a b c : ℕ) (hc : 0<c) (p : ℕ×ℕ) : Fin c :=
  ⟨weight a b p%c,Nat.mod_lt _ hc⟩

theorem shape_residue_surjective (a b c A B W Z r s : ℕ)
    (ha : 1<a) (hb : 1<b) (cop : a.Coprime b)
    (hc : 0<c) (hr : 0<r) (hs : 0<s) (hW : W≤A) (hZ : Z≤B)
    (hA : A*a=Z*b+r*c) (hB : B*b=W*a+s*c) :
    Function.Surjective (fun p : shape A B W Z => residue a b c hc p.val) := by
  intro j
  let k := j.val+(frob a b+1)*c
  have hk : frob a b<k := by
    have h1 := Nat.le_mul_of_pos_right (frob a b+1) hc
    dsimp [k]
    omega
  obtain ⟨u,v,hu⟩ := above_frob_rep cop ha hb hk
  obtain ⟨p,hp,t,ht⟩ := shape_reduce a b c A B W Z r s hc hr hs hW hZ hA hB (u,v)
  refine ⟨⟨p,hp⟩,Fin.ext ?_⟩
  change weight a b p%c=j.val
  have he : weight a b (u,v)%c=j.val := by
    unfold weight
    simp only
    rw [hu]
    dsimp [k]
    simp [Nat.add_mod,Nat.mod_eq_of_lt j.isLt]
  rw [ht,Nat.add_mul_mod_self_right] at he
  exact he

theorem shape_residue_bijective (a b c A B W Z r s : ℕ)
    (ha : 1<a) (hb : 1<b) (cop : a.Coprime b)
    (hc : 0<c) (hr : 0<r) (hs : 0<s) (hW : W≤A) (hZ : Z≤B)
    (hA : A*a=Z*b+r*c) (hB : B*b=W*a+s*c) (hcard : A*B-W*Z=c) :
    Function.Bijective (fun p : shape A B W Z => residue a b c hc p.val) := by
  have hsur := shape_residue_surjective a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB
  have he : Fintype.card (shape A B W Z) = Fintype.card (Fin c) := by
    rw [Fintype.card_coe,Fintype.card_fin,shape_card A B W Z hW hZ,hcard]
  exact ⟨(Fintype.bijective_iff_surjective_and_card _).2 ⟨hsur,he⟩ |>.1,hsur⟩

noncomputable def shapeEquiv (a b c A B W Z r s : ℕ)
    (ha : 1<a) (hb : 1<b) (cop : a.Coprime b)
    (hc : 0<c) (hr : 0<r) (hs : 0<s) (hW : W≤A) (hZ : Z≤B)
    (hA : A*a=Z*b+r*c) (hB : B*b=W*a+s*c) (hcard : A*B-W*Z=c) :
    shape A B W Z ≃ Fin c := Equiv.ofBijective _
      (shape_residue_bijective a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard)

section Apery
variable (a b c A B W Z r s : ℕ)
variable (ha : 1<a) (hb : 1<b) (cop : a.Coprime b)
variable (hc : 0<c) (hr : 0<r) (hs : 0<s) (hW : W≤A) (hZ : Z≤B)
variable (hA : A*a=Z*b+r*c) (hB : B*b=W*a+s*c) (hcard : A*B-W*Z=c)

noncomputable def aper (j : Fin c) : ℕ :=
  weight a b ((shapeEquiv a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard).symm j).val

theorem aper_residue (j : Fin c) :
    aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j % c=j.val := by
  unfold aper
  let e := shapeEquiv a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard
  exact congrArg Fin.val (e.apply_symm_apply j)

theorem aper_minimum (k : ℕ) :
    rep3 a b c k ↔ aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard ⟨k%c,Nat.mod_lt _ hc⟩≤k := by
  let e := shapeEquiv a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard
  let j : Fin c := ⟨k%c,Nat.mod_lt _ hc⟩
  let p : shape A B W Z := e.symm j
  have he : weight a b p.val = aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j := rfl
  have hp : weight a b p.val%c=k%c := aper_residue a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j
  constructor
  · intro h
    obtain ⟨q,hq,t,ht⟩ := (rep3_iff_shape a b c A B W Z r s hc hr hs hW hZ hA hB k).1 h
    have hEq : e ⟨q,hq⟩=j := by
      apply Fin.ext
      change weight a b q%c=k%c
      rw [←ht,Nat.add_mul_mod_self_right]
    have hqp : (⟨q,hq⟩ : shape A B W Z)=p := e.injective (hEq.trans (e.apply_symm_apply j).symm)
    have hqp' := congrArg Subtype.val hqp
    change q=p.val at hqp'
    rw [hqp',he] at ht
    exact le_of_le_of_eq (Nat.le_add_right _ _) ht
  · intro h
    have h' : weight a b p.val≤k := h
    have hd : c∣k-weight a b p.val := (Nat.modEq_iff_dvd' h').mp hp
    obtain ⟨t,ht⟩ := hd
    exact (rep3_iff_shape a b c A B W Z r s hc hr hs hW hZ hA hB k).2
      ⟨p.val,p.property,t,by rw [mul_comm t c,←ht,Nat.add_sub_of_le h']⟩

noncomputable def gap3 (a b c : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range (frob a b+1)).filter (fun k=>¬rep3 a b c k)

include ha hb cop in
theorem gap3_mem (k : ℕ) : k∈gap3 a b c ↔ ¬rep3 a b c k := by
  classical
  simp only [gap3,Finset.mem_filter,Finset.mem_range]
  constructor
  · exact And.right
  · intro h
    refine ⟨?_,h⟩
    by_contra! hk
    obtain ⟨u,v,huv⟩ := above_frob_rep cop ha hb (by omega : frob a b<k)
    exact h ⟨u,v,0,by simpa using huv⟩

-- Each residue j has exactly aper(j)/c missing nonnegative representatives.
noncomputable def gapEquiv :
    gap3 a b c ≃ (Σ j : Fin c, Fin (aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j / c)) where
  toFun k := by
    let j : Fin c := ⟨k.val%c,Nat.mod_lt _ hc⟩
    refine ⟨j,⟨k.val/c,?_⟩⟩
    have h := (gap3_mem a b c ha hb cop k.val).1 k.property
    rw [aper_minimum a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard] at h
    have hp := aper_residue a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j
    have h1 := Nat.mod_add_div k.val c
    have h2 := Nat.mod_add_div (aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j) c
    by_contra! hh
    have hh' := Nat.mul_le_mul_left c hh
    change aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j % c=k.val%c at hp
    change ¬aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j≤k.val at h
    omega
  invFun z := by
    let k:=z.1.val+c*z.2.val
    refine ⟨k,(gap3_mem a b c ha hb cop k).2 ?_⟩
    rw [aper_minimum a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard]
    have hj : (⟨k%c,Nat.mod_lt _ hc⟩ : Fin c)=z.1 := by
      apply Fin.ext
      change k%c=z.1.val
      dsimp [k]
      rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt z.1.isLt]
    rw [hj]
    have hp := aper_residue a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard z.1
    have h2 := Nat.mod_add_div (aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard z.1) c
    have hlt := Nat.mul_lt_mul_of_pos_left z.2.isLt hc
    dsimp [k]
    omega
  left_inv k := by
    apply Subtype.ext
    change k.val%c+c*(k.val/c)=k.val
    exact Nat.mod_add_div _ _
  right_inv z := by
    have hj : (⟨(z.1.val+c*z.2.val)%c,Nat.mod_lt _ hc⟩ : Fin c)=z.1 := by
      apply Fin.ext
      change (z.1.val+c*z.2.val)%c=z.1.val
      rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt z.1.isLt]
    apply Sigma.ext hj
    apply (Fin.heq_ext_iff (congrArg (fun j : Fin c => aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j / c) hj)).2
    change (z.1.val+c*z.2.val)/c=z.2.val
    rw [Nat.add_mul_div_left _ _ hc, Nat.div_eq_of_lt z.1.isLt,zero_add]

theorem genus3_count :
    (gap3 a b c).card=∑ j : Fin c, aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j / c := by
  have h := Fintype.card_congr (gapEquiv a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard)
  simpa [Fintype.card_sigma] using h

theorem aper_sum :
    (∑ j : Fin c, aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j : ℕ) =
      ∑ p∈shape A B W Z, weight a b p := by
  let e := shapeEquiv a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard
  have hh : (∑ j : Fin c, aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j : ℕ) =
      ∑ p : shape A B W Z, weight a b p.val := Fintype.sum_equiv e.symm _ _ fun _=>rfl
  rw [hh,Finset.sum_coe_sort]

include ha hb cop hc hr hs hW hZ hA hB hcard in
theorem aper_genus_formula :
    (2:ℝ)*c*(gap3 a b c).card =
      2*(∑ p∈shape A B W Z,(weight a b p:ℝ)) - (c:ℝ)*(c-1) := by
  have h (j : Fin c) :
      (j.val:ℝ)+(c:ℝ)*(aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j / c : ℕ) =
        aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j := by
    exact_mod_cast (by
      have hh := Nat.mod_add_div (aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j) c
      rw [aper_residue a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j] at hh
      exact hh)
  have hsum := Finset.sum_congr (s₁:=Finset.univ) rfl (fun j _=>h j)
  rw [Finset.sum_add_distrib,←Finset.mul_sum] at hsum
  have hg : (↑(gap3 a b c).card:ℝ) =
      ∑ j : Fin c, (↑(aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j / c : ℕ):ℝ) := by
    exact_mod_cast genus3_count a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard
  have hAper : (∑ j : Fin c, (↑(aper a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard j):ℝ)) =
      ∑ p∈shape A B W Z,(weight a b p:ℝ) := by
    exact_mod_cast aper_sum a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard
  have hj : (2:ℝ)*(∑ j : Fin c,(j.val:ℝ)) = (c:ℝ)*(c-1) := by
    rw [Fin.sum_univ_eq_sum_range]
    have hh (k : ℕ) : (2:ℝ)*(∑ j∈Finset.range k,(j:ℝ))=(k:ℝ)*(k-1) := by
      induction k with
      | zero => simp
      | succ k ih => rw [Finset.sum_range_succ,Nat.cast_succ]; nlinarith
    exact hh c
  rw [←hg,hAper] at hsum
  linarith

end Apery

theorem sum_range_double (n : ℕ) : (2:ℝ)*(∑ j∈Finset.range n,(j:ℝ))=(n:ℝ)*(n-1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ,Nat.cast_succ]; nlinarith

theorem sum_Ico_double (A W : ℕ) (hW : W≤A) :
    (2:ℝ)*(∑ j∈Finset.Ico (A-W) A,(j:ℝ))=(W:ℝ)*(2*A-W-1) := by
  rw [Finset.sum_Ico_eq_sum_range,Nat.sub_sub_self hW]
  simp_rw [Nat.cast_add]
  rw [Finset.sum_add_distrib,Finset.sum_const,Finset.card_range,nsmul_eq_mul]
  have h := sum_range_double W
  rw [Nat.cast_sub hW]
  nlinarith

theorem corner_subset (A B W Z : ℕ) :
    ((Finset.Ico (A-W) A).product (Finset.Ico (B-Z) B)) ⊆
      (Finset.range A).product (Finset.range B) := by
  intro p hp
  obtain ⟨hp1,hp2⟩ := Finset.mem_product.mp hp
  exact Finset.mem_product.mpr ⟨Finset.mem_range.mpr (Finset.mem_Ico.mp hp1).2,Finset.mem_range.mpr (Finset.mem_Ico.mp hp2).2⟩

theorem shape_sum_first (A B W Z : ℕ) (hW : W≤A) (hZ : Z≤B) :
    (2:ℝ)*(∑ p∈shape A B W Z,(p.1:ℝ)) =
      ((A*B-W*Z : ℕ):ℝ)*(A-1) - (W:ℝ)*Z*(A-W) := by
  have hdiff := Finset.sum_sdiff (f:=fun p : ℕ×ℕ=>(p.1:ℝ)) (corner_subset A B W Z)
  change (∑ p∈shape A B W Z,(p.1:ℝ)) + _ = _ at hdiff
  simp only [Finset.product_eq_sprod] at hdiff
  rw [Finset.sum_product (Finset.Ico (A-W) A) (Finset.Ico (B-Z) B) (fun p : ℕ×ℕ => (p.1:ℝ)),
    Finset.sum_product (Finset.range A) (Finset.range B) (fun p : ℕ×ℕ => (p.1:ℝ))] at hdiff
  simp only [Finset.sum_const,Finset.card_range,Nat.card_Ico,Nat.sub_sub_self hZ,nsmul_eq_mul] at hdiff
  rw [←Finset.mul_sum,←Finset.mul_sum] at hdiff
  have h1 := sum_range_double A
  have h2 := sum_Ico_double A W hW
  have hcard : W*Z≤A*B := Nat.mul_le_mul hW hZ
  rw [Nat.cast_sub hcard]
  push_cast
  have h3 := congrArg (fun t : ℝ => (B:ℝ)*t) h1
  have h4 := congrArg (fun t : ℝ => (Z:ℝ)*t) h2
  nlinarith [h3,h4]

theorem shape_swap (A B W Z : ℕ) :
    (shape A B W Z).image Prod.swap=shape B A Z W := by
  ext p
  rw [Finset.mem_image,mem_shape]
  constructor
  · rintro ⟨q,hq,rfl⟩
    rw [mem_shape] at hq
    simp only [Prod.fst_swap,Prod.snd_swap]
    tauto
  · intro hp
    refine ⟨p.swap,?_,by simp⟩
    rw [mem_shape]
    simp only [Prod.fst_swap,Prod.snd_swap]
    tauto

theorem shape_sum_second (A B W Z : ℕ) (hW : W≤A) (hZ : Z≤B) :
    (2:ℝ)*(∑ p∈shape A B W Z,(p.2:ℝ)) =
      ((A*B-W*Z : ℕ):ℝ)*(B-1) - (W:ℝ)*Z*(B-Z) := by
  have h := shape_sum_first B A Z W hZ hW
  rw [←shape_swap] at h
  rw [Finset.sum_image (fun p _ q _ he => Prod.swap_injective he)] at h
  rw [mul_comm B A,mul_comm Z W] at h
  convert h using 1
  ring

-- Fully checked exact genus of the actual three-generated semigroup.
theorem genus3_shape_formula (a b c A B W Z r s : ℕ)
    (ha : 1<a) (hb : 1<b) (cop : a.Coprime b)
    (hc : 0<c) (hr : 0<r) (hs : 0<s) (hW : W≤A) (hZ : Z≤B)
    (hA : A*a=Z*b+r*c) (hB : B*b=W*a+s*c) (hcard : A*B-W*Z=c) :
    (2:ℝ)*(gap3 a b c).card=
      (A:ℝ)*a+B*b-a-b-c+1-((r:ℝ)+s)*W*Z := by
  have h := aper_genus_formula a b c A B W Z r s ha hb cop hc hr hs hW hZ hA hB hcard
  have h1 := shape_sum_first A B W Z hW hZ
  have h2 := shape_sum_second A B W Z hW hZ
  rw [hcard] at h1 h2
  have hw : (∑ p∈shape A B W Z,(weight a b p:ℝ)) =
      a*(∑ p∈shape A B W Z,(p.1:ℝ))+b*(∑ p∈shape A B W Z,(p.2:ℝ)) := by
    unfold weight
    push_cast
    rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro p _
    ring
  rw [hw] at h
  have hA' : (A:ℝ)*a=(Z:ℝ)*b+(r:ℝ)*c := by exact_mod_cast hA
  have hB' : (B:ℝ)*b=(W:ℝ)*a+(s:ℝ)*c := by exact_mod_cast hB
  have hc' : (0:ℝ)<c := by positivity
  have h3 := congrArg (fun t : ℝ => (a:ℝ)*t) h1
  have h4 := congrArg (fun t : ℝ => (b:ℝ)*t) h2
  have h5 := congrArg (fun t : ℝ => (W:ℝ)*Z*t) (show (A:ℝ)*a-W*a+B*b-Z*b=(r+s)*c by linarith)
  apply (mul_left_cancel₀ (ne_of_gt hc'))
  nlinarith [h3,h4,h5]

section Farey
variable (a b i j r s ell h : ℕ)
def fareyA := r*j-ell*b
def fareyB := h*a-s*i
def fareyW := h*b-s*j
def fareyZ := r*i-ell*a
def fareyC := a*j-b*i

theorem farey_parameters
    (hd : r*h=s*ell+1)
    (hleftX : ell*a≤r*i) (hleftY : ell*b≤r*j)
    (hrightX : s*i≤h*a) (hrightY : s*j≤h*b)
    (hmedx : (r+s)*i≤(ell+h)*a) (hmedy : (ell+h)*b≤(r+s)*j)
    (hxy : b*i<a*j) :
    let A := fareyA b j r ell
    let B := fareyB a i s h
    let W := fareyW b j s h
    let Z := fareyZ a i r ell
    let c := fareyC a b i j
    W≤A ∧ Z≤B ∧ 0<c ∧ A*a=Z*b+r*c ∧ B*b=W*a+s*c ∧ A*B-W*Z=c := by
  dsimp only
  have hW : fareyW b j s h≤fareyA b j r ell := by
    unfold fareyA fareyW
    simp only [Nat.add_mul] at hmedy
    omega
  have hZ : fareyZ a i r ell≤fareyB a i s h := by
    unfold fareyZ fareyB
    simp only [Nat.add_mul] at hmedx
    omega
  have hc : 0<fareyC a b i j := Nat.sub_pos_of_lt hxy
  refine ⟨hW,hZ,hc,?_,?_,?_⟩
  · unfold fareyA fareyZ fareyC
    zify [hleftY,hleftX,le_of_lt hxy]
    ring
  · unfold fareyB fareyW fareyC
    zify [hrightX,hrightY,le_of_lt hxy]
    ring
  · have hc' : (fareyA b j r ell:ℤ)*fareyB a i s h-
        (fareyW b j s h:ℤ)*fareyZ a i r ell=fareyC a b i j := by
      unfold fareyA fareyB fareyW fareyZ fareyC
      push_cast [Nat.cast_sub hleftY,Nat.cast_sub hleftX,Nat.cast_sub hrightX,Nat.cast_sub hrightY,Nat.cast_sub (le_of_lt hxy)]
      have hd' : (r:ℤ)*h=s*ell+1 := by exact_mod_cast hd
      linear_combination ((a:ℤ)*j-b*i)*hd'
    have hc'' : fareyA b j r ell*fareyB a i s h =
        fareyW b j s h*fareyZ a i r ell+fareyC a b i j := by
      exact_mod_cast (show (fareyA b j r ell:ℤ)*fareyB a i s h = (fareyW b j s h:ℤ)*fareyZ a i r ell+fareyC a b i j by linarith)
    omega

-- Finite normalized genus change in the exact Farey coordinates.
theorem farey_genus
    (ha : 1<a) (hb : 1<b) (cop : a.Coprime b)
    (hr : 0<r) (hs : 0<s)
    (hd : r*h=s*ell+1)
    (hleftX : ell*a≤r*i) (hleftY : ell*b≤r*j)
    (hrightX : s*i≤h*a) (hrightY : s*j≤h*b)
    (hmedx : (r+s)*i≤(ell+h)*a) (hmedy : (ell+h)*b≤(r+s)*j)
    (hxy : b*i<a*j) :
    let c := fareyC a b i j
    let q : ℝ := r+s
    let U : ℝ := q*((r:ℝ)*i/a-ell)
    let V : ℝ := q*(h-(s:ℝ)*j/b)
    let d : ℝ := ((r:ℝ)-1)*((s:ℝ)-1)/(r*s)
    let α : ℝ := ((s:ℝ)-1)/(r*q)
    let β : ℝ := ((r:ℝ)-1)/(s*q)
    2*((gaps a b).card-(gap3 a b c).card : ℝ)/(a*b)=d+α*U+β*V+U*V/q := by
  dsimp only
  obtain ⟨hW,hZ,hc,hA,hB,hcard⟩ := farey_parameters a b i j r s ell h hd hleftX hleftY hrightX hrightY hmedx hmedy hxy
  have hgen := genus3_shape_formula a b (fareyC a b i j) (fareyA b j r ell) (fareyB a i s h)
    (fareyW b j s h) (fareyZ a i r ell) r s ha hb cop hc hr hs hW hZ hA hB hcard
  have h0 : (2:ℝ)*(gaps a b).card=((a:ℝ)-1)*((b:ℝ)-1) := by
    have h := genus_formula cop ha hb
    have hh : (2:ℝ)*(gaps a b).card=(↑(a-1):ℝ)*(↑(b-1):ℝ) := by exact_mod_cast h
    rw [Nat.cast_sub (by omega : 1≤a),Nat.cast_sub (by omega : 1≤b),Nat.cast_one] at hh
    exact hh
  have hden : (0:ℝ)<a*b := by positivity
  apply (div_eq_iff (ne_of_gt hden)).2
  unfold fareyA fareyB fareyC fareyW fareyZ at hgen
  unfold fareyC
  push_cast [Nat.cast_sub hleftY,Nat.cast_sub hleftX,Nat.cast_sub hrightX,Nat.cast_sub hrightY,Nat.cast_sub (le_of_lt hxy)] at hgen ⊢
  have hd' : (r:ℝ)*h=s*ell+1 := by exact_mod_cast hd
  have hr' : (r:ℝ)≠0 := by positivity
  have hs' : (s:ℝ)≠0 := by positivity
  have ha' : (a:ℝ)≠0 := by positivity
  have hb' : (b:ℝ)≠0 := by positivity
  have hq' : (r:ℝ)+s≠0 := by positivity
  have hnum : 2*((gaps a b).card-(gap3 a b (a*j-b*i)).card : ℝ) =
      (a:ℝ)*b-((r:ℝ)*j-ell*b)*a-((h:ℝ)*a-s*i)*b+((a:ℝ)*j-b*i)+((r:ℝ)+s)*((h:ℝ)*b-s*j)*((r:ℝ)*i-ell*a) := by
    linarith [h0,hgen]
  rw [hnum]
  field_simp [hr',hs',ha',hb',hq']
  linear_combination -(a:ℝ)*b*((r:ℝ)+s-1)*hd'

end Farey
end Zhou

#print axioms Zhou.rep_add
#print axioms Zhou.frob_not_rep
#print axioms Zhou.rep_of_crt_le
#print axioms Zhou.above_frob_rep
#print axioms Zhou.crt_bound
#print axioms Zhou.frob_symmetry
#print axioms Zhou.gaps_mem
#print axioms Zhou.represented_mem
#print axioms Zhou.all_gaps_finite
#print axioms Zhou.gap_rep_card_equal
#print axioms Zhou.gap_rep_card_sum
#print axioms Zhou.genus_formula
#print axioms Zhou.mem_shape
#print axioms Zhou.shape_card
#print axioms Zhou.shape_reduce
#print axioms Zhou.rep3_iff_shape
#print axioms Zhou.shape_residue_surjective
#print axioms Zhou.shape_residue_bijective
#print axioms Zhou.aper_residue
#print axioms Zhou.aper_minimum
#print axioms Zhou.gap3_mem
#print axioms Zhou.genus3_count
#print axioms Zhou.aper_sum
#print axioms Zhou.aper_genus_formula
#print axioms Zhou.sum_range_double
#print axioms Zhou.sum_Ico_double
#print axioms Zhou.corner_subset
#print axioms Zhou.shape_sum_first
#print axioms Zhou.shape_swap
#print axioms Zhou.shape_sum_second
#print axioms Zhou.genus3_shape_formula
#print axioms Zhou.farey_parameters
#print axioms Zhou.farey_genus
