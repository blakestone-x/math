import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Tactic
namespace MounBudden

variable {C : Type*}

def rainbowFree (a b:ℕ) (f:ℕ→C) : Prop :=
  ∀ x y : ℕ, a≤x → a≤y → x+y≤b →
    f x=f y ∨ f x=f (x+y) ∨ f y=f (x+y)

def pioneer (a:ℕ) (f:ℕ→C) (q:ℕ) : Prop :=
  ∀ x, a≤x → x<q → f x≠f q

noncomputable def pioneers (a b:ℕ) (f:ℕ→C) : Finset ℕ := by
  classical
  exact (Finset.Icc a b).filter (pioneer a f)

theorem mem_pioneers (a b:ℕ) (f:ℕ→C) (q:ℕ) :
    q∈pioneers a b f ↔ a≤q ∧ q≤b ∧ pioneer a f q := by
  classical
  simp [pioneers,and_assoc]

theorem pioneer_reflect {a b q:ℕ} {f:ℕ→C} (ha:1≤a)
    (h:rainbowFree a b f) (hq:pioneer a f q) (hqb:q≤b)
    {x:ℕ} (hx:a≤x) (hqx:a≤q-x) (hxq:x≤q) :
    f x=f (q-x) := by
  have he:x+(q-x)=q := by omega
  have hr:=h x (q-x) hx hqx (by omega)
  rw [he] at hr
  rcases hr with hf|hf|hf
  · exact hf
  · exact False.elim (hq x hx (by omega) hf)
  · exact False.elim (hq (q-x) hqx (by omega) hf)

theorem pioneer_nonclose_doubling {a b q' q:ℕ} {f:ℕ→C} (ha:1≤a)
    (h:rainbowFree a b f) (hp:pioneer a f q') (hq:pioneer a f q)
    (hq'b:a≤q') (hqbb:q≤b) (hgap:q'+a≤q) :
    2*q'≤q := by
  have e:=pioneer_reflect ha h hq hqbb hq'b (by omega : a≤q-q') (by omega)
  by_contra hn
  exact hp (q-q') (by omega) (by omega) e.symm

theorem pioneer_period {a b q' q x:ℕ} {f:ℕ→C} (ha:1≤a)
    (h:rainbowFree a b f) (hp:pioneer a f q') (hq:pioneer a f q)
    (hle:q'≤q) (hb:q≤b) (hx:a≤x) (hxa:x+a≤q') :
    f x=f (x+(q-q')) := by
  have h1:=pioneer_reflect ha h hp (by omega : q'≤b) hx
    (by omega : a≤q'-x) (by omega)
  have h2:=pioneer_reflect ha h hq hb (by omega : a≤q'-x)
    (by omega : a≤q-(q'-x)) (by omega)
  have e : q-(q'-x)=x+(q-q') := by omega
  rw [e] at h2
  exact h1.trans h2

theorem pioneer_close_excludes_middle {a b q' q p:ℕ} {f:ℕ→C} (ha:1≤a)
    (h:rainbowFree a b f) (hp:pioneer a f q') (hq:pioneer a f q)
    (hle:q'<q) (hb:q≤b) (hpa:pioneer a f p)
    (hlo:a+(q-q')≤p) (hhi:p+a≤q) : False := by
  have e:=pioneer_period ha h hp hq (by omega : q'≤q) hb
    (by omega : a≤p-(q-q')) (by omega : p-(q-q')+a≤q')
  rw [show p-(q-q')+(q-q')=p by omega] at e
  exact hpa _ (by omega) (by omega) e

theorem close_pioneer_count {a b q' q:ℕ} {f:ℕ→C} (ha:1≤a)
    (h:rainbowFree a b f) (hp:pioneer a f q') (hq:pioneer a f q)
    (ha':a≤q') (hle:q'<q) (hb:q≤b) (hgap:q-q'<a)
    (hcon:∀ p,q'<p→p<q→¬pioneer a f p) :
    (pioneers a q f).card≤a+1 := by
  classical
  by_cases hsmall:q<2*a
  · calc
      (pioneers a q f).card ≤ (Finset.Icc a q).card := Finset.card_le_card (Finset.filter_subset _ _)
      _ ≤ a+1 := by rw [Nat.card_Icc]; omega
  · let d:=q-q'
    let A:=Finset.Ico a (a+d)
    let B:=Finset.Ico (q-a+1) (q'+1)
    have hsub : pioneers a q f ⊆ A∪B∪{q} := by
      intro p hpp
      obtain ⟨hpa,hpq,hpp⟩:=(mem_pioneers a q f p).mp hpp
      by_cases ep:p=q
      · simp [ep]
      have hpq':p≤q' := by
        by_contra hn
        exact hcon p (by omega) (by omega) hpp
      by_cases hlo:p<a+d
      · simp [A,hpa,hlo]
      · have hhi:q-a+1≤p := by
          by_contra hn
          exact pioneer_close_excludes_middle ha h hp hq hle hb hpp (by omega) (by omega)
        simp [B,hhi,show p<q'+1 by omega]
    calc
      (pioneers a q f).card ≤ (A∪B∪{q}).card := Finset.card_le_card hsub
      _ ≤ (A∪B).card+({q}:Finset ℕ).card := Finset.card_union_le _ _
      _ ≤ A.card+B.card+1 := by
        rw [Finset.card_singleton]
        have := Finset.card_union_le A B
        omega
      _ ≤ a+1 := by simp [A,B,d,Nat.card_Ico]; omega

theorem pioneer_step_doubling {a b q' q:ℕ} {f:ℕ→C} (ha:1≤a)
    (h:rainbowFree a b f) (hp:pioneer a f q') (hq:pioneer a f q)
    (ha':a≤q') (hle:q'<q) (hb:q≤b)
    (hcon:∀ p,q'<p→p<q→¬pioneer a f p)
    (hc:a+2≤(pioneers a q f).card) : 2*q'≤q := by
  by_cases hgap:q'+a≤q
  · exact pioneer_nonclose_doubling ha h hp hq ha' hb hgap
  · have e:=close_pioneer_count ha h hp hq ha' hle hb (by omega) hcon
    omega

noncomputable def colors (a b:ℕ) (f:ℕ→C) : Finset C := by
  classical
  exact (Finset.Icc a b).image f

theorem pioneer_injective {a b:ℕ} {f:ℕ→C} :
    Set.InjOn f (↑(pioneers a b f):Set ℕ) := by
  intro x hx y hy he
  obtain ⟨hxa,hxb,hxp⟩:=(mem_pioneers a b f x).mp hx
  obtain ⟨hya,hyb,hyp⟩:=(mem_pioneers a b f y).mp hy
  rcases lt_trichotomy x y with h|h|h
  · exact False.elim (hyp x hxa h he)
  · exact h
  · exact False.elim (hxp y hya h he.symm)

theorem image_pioneers (a b:ℕ) (f:ℕ→C) :
    letI : DecidableEq C := Classical.decEq C
    (pioneers a b f).image f=colors a b f := by
  classical
  ext c
  simp only [colors,Finset.mem_image,Finset.mem_Icc]
  constructor
  · rintro ⟨q,hq,rfl⟩
    obtain ⟨ha,hb,_⟩:=(mem_pioneers a b f q).mp hq
    exact ⟨q,⟨ha,hb⟩,rfl⟩
  · rintro ⟨x,hx,rfl⟩
    let S:=(Finset.Icc a x).filter fun y=>f y=f x
    have hn:S.Nonempty := ⟨x,by simp [S,hx.1]⟩
    let q:=S.min' hn
    have hq:q∈S := Finset.min'_mem _ _
    have hq':(a≤q ∧ q≤x) ∧ f q=f x := by simpa [S] using hq
    refine ⟨q,(mem_pioneers a b f q).mpr ⟨hq'.1.1,by omega,?_⟩,hq'.2⟩
    intro y hya hyq he
    have hy:y∈S := by simp [S,hya,show y≤x by omega,he.trans hq'.2]
    have e:=Finset.min'_le S y hy
    change q≤y at e
    omega

theorem colors_card_eq_pioneers (a b:ℕ) (f:ℕ→C) :
    (colors a b f).card=(pioneers a b f).card := by
  classical
  rw [← image_pioneers]
  exact Finset.card_image_of_injOn pioneer_injective

theorem prefix_subset {a c b:ℕ} {f:ℕ→C} (h:c≤b) :
    pioneers a c f ⊆ pioneers a b f := by
  intro x hx
  obtain ⟨ha,hc,hp⟩:=(mem_pioneers a c f x).mp hx
  exact (mem_pioneers a b f x).mpr ⟨ha,by omega,hp⟩

theorem card_upper_by_span (a b:ℕ) (f:ℕ→C) :
    (pioneers a b f).card≤b+1-a := by
  have h: pioneers a b f ⊆ Finset.Icc a b := by
    intro x hx
    obtain ⟨ha,hb,_⟩:=(mem_pioneers a b f x).mp hx
    exact Finset.mem_Icc.mpr ⟨ha,hb⟩
  simpa using Finset.card_le_card h

theorem final_two {a b:ℕ} {f:ℕ→C} (hc:2≤(pioneers a b f).card) :
    ∃ q' q, a≤q' ∧ q'<q ∧ q≤b ∧ pioneer a f q' ∧ pioneer a f q ∧
      (∀ p,q'<p→p<q→¬pioneer a f p) ∧
      (pioneers a q f).card=(pioneers a b f).card ∧
      (pioneers a q' f).card+1=(pioneers a b f).card := by
  classical
  let P:=pioneers a b f
  change 2≤P.card at hc
  have hn:P.Nonempty := Finset.card_pos.mp (by omega)
  let q:=P.max' hn
  have hq:q∈P := Finset.max'_mem _ _
  let Q:=P.erase q
  have hcard:Q.card+1=P.card := Finset.card_erase_add_one hq
  have hn':Q.Nonempty := Finset.card_pos.mp (by omega)
  let q':=Q.max' hn'
  have hq':q'∈Q := Finset.max'_mem _ _
  have hqP:q'∈P := Finset.mem_of_mem_erase hq'
  obtain ⟨haq,hbq,hpq⟩:=(mem_pioneers a b f q).mp hq
  obtain ⟨haq',hbq',hpq'⟩:=(mem_pioneers a b f q').mp hqP
  have hle:q'<q := lt_of_le_of_ne (Finset.le_max' _ _ hqP) (Finset.ne_of_mem_erase hq')
  have hP:pioneers a q f=P := by
    apply le_antisymm (prefix_subset hbq)
    intro p hp
    obtain ⟨ha,hb,hpi⟩:=(mem_pioneers a b f p).mp hp
    exact (mem_pioneers a q f p).mpr ⟨ha,Finset.le_max' _ _ hp,hpi⟩
  have hQ:pioneers a q' f=Q := by
    ext p
    constructor
    · intro hp
      obtain ⟨ha,hb,hpi⟩:=(mem_pioneers a q' f p).mp hp
      exact Finset.mem_erase.mpr ⟨by omega,(mem_pioneers a b f p).mpr ⟨ha,by omega,hpi⟩⟩
    · intro hp
      have hpp: p∈P := Finset.mem_of_mem_erase hp
      obtain ⟨ha,hb,hpi⟩:=(mem_pioneers a b f p).mp hpp
      exact (mem_pioneers a q' f p).mpr ⟨ha,Finset.le_max' _ _ hp,hpi⟩
  refine ⟨q',q,haq',hle,hbq,hpq',hpq,?_,by rw [hP],by rw [hQ,hcard]⟩
  intro p hlo hhi hpi
  have hp:p∈Q := Finset.mem_erase.mpr ⟨by omega,
    (mem_pioneers a b f p).mpr ⟨by omega,by omega,hpi⟩⟩
  have e:=Finset.le_max' Q p hp
  change p≤q' at e
  omega

theorem basic_exponential_bound (a b:ℕ) (ha:1≤a) (f:ℕ→C)
    (h:rainbowFree a b f) (hc:a+1≤(pioneers a b f).card) :
    2*a*2^((pioneers a b f).card-(a+1))≤b := by
  induction b using Nat.strong_induction_on with
  | h b ih =>
    by_cases hbase:(pioneers a b f).card=a+1
    · have e:=card_upper_by_span a b f
      rw [hbase,Nat.sub_self,pow_zero,mul_one]
      omega
    · have hp:a+2≤(pioneers a b f).card := by omega
      obtain ⟨q',q,ha',hlt,hqb,hp',hq,hcon,hcard,hcard'⟩:=final_two (by omega : 2≤(pioneers a b f).card)
      have hdouble:=pioneer_step_doubling ha h hp' hq ha' hlt hqb hcon (by omega)
      have hsmall:q'<b := by omega
      have hr:rainbowFree a q' f := fun x y hx hy hxy=>h x y hx hy (by omega)
      have e:=ih q' hsmall hr (by omega)
      have he : (pioneers a b f).card-(a+1)=((pioneers a q' f).card-(a+1))+1 := by omega
      rw [he,pow_succ,← mul_assoc]
      omega

theorem plateau_upper (a b:ℕ) (ha:1≤a) (hb:b<4*a) (f:ℕ→C)
    (h:rainbowFree a b f) : (colors a b f).card≤a+1 := by
  rw [colors_card_eq_pioneers]
  by_contra hn
  have hc:a+2≤(pioneers a b f).card := by omega
  have e:=basic_exponential_bound a b ha f h (by omega)
  have he:1≤(pioneers a b f).card-(a+1) := by omega
  have hp:2^1≤2^((pioneers a b f).card-(a+1)) := Nat.pow_le_pow_right (by decide) he
  have hh:=Nat.mul_le_mul_left (2*a) hp
  norm_num at hh
  omega

def tailColor (a b x:ℕ) : ℕ := if x≤b-a then 0 else x

theorem tail_rainbow_free (a b:ℕ) : rainbowFree a b (tailColor a b) := by
  intro x y hx hy hxy
  left
  unfold tailColor
  rw [if_pos (by omega),if_pos (by omega)]

theorem tail_pioneers (a b:ℕ) (ha:1≤a) (hb:2*a≤b) :
    pioneers a b (tailColor a b)={a}∪Finset.Icc (b-a+1) b := by
  classical
  ext x
  rw [mem_pioneers,Finset.mem_union,Finset.mem_singleton,Finset.mem_Icc]
  constructor
  · rintro ⟨hax,hxb,hxp⟩
    by_cases he:x=a
    · exact Or.inl he
    · right
      refine ⟨?_,hxb⟩
      by_contra hn
      have hc:=hxp a (by omega) (by omega)
      unfold tailColor at hc
      rw [if_pos (by omega),if_pos (by omega)] at hc
      exact hc rfl
  · rintro (rfl|⟨hlo,hhi⟩)
    · exact ⟨le_rfl,by omega,fun y hy hlt=>False.elim (by omega)⟩
    · refine ⟨by omega,hhi,?_⟩
      intro y hy hyx
      unfold tailColor
      rw [if_neg (by omega : ¬ x≤b-a)]
      split <;> omega

theorem tail_color_count (a b:ℕ) (ha:1≤a) (hb:2*a≤b) :
    (colors a b (tailColor a b)).card=a+1 := by
  rw [colors_card_eq_pioneers,tail_pioneers a b ha hb,
    Finset.card_union_of_disjoint]
  · simp [Nat.card_Icc]
    omega
  · apply Finset.disjoint_left.mpr
    intro x hx hy
    rw [Finset.mem_singleton] at hx
    rw [Finset.mem_Icc] at hy
    omega

theorem exact_plateau (a b:ℕ) (ha:1≤a) (hb:2*a≤b) (hbu:b<4*a) :
    (∀ (C:Type) (f:ℕ→C), rainbowFree a b f→(colors a b f).card≤a+1) ∧
    ∃ f:ℕ→ℕ, rainbowFree a b f ∧ (colors a b f).card=a+1 :=
  ⟨fun _ f h=>plateau_upper a b ha hbu f h,
    ⟨tailColor a b,tail_rainbow_free a b,tail_color_count a b ha hb⟩⟩

def shiftedFree (c n:ℕ) (f:ℕ→C) : Prop :=
  ∀ x y:ℕ, 1≤x→1≤y→x+y+c≤n →
    f x=f y ∨ f x=f (x+y+c) ∨ f y=f (x+y+c)

theorem shift_equivalence (c n:ℕ) (f:ℕ→C) :
    shiftedFree c n f ↔ rainbowFree (c+1) (n+c) (fun x=>f (x-c)) := by
  constructor
  · intro h x y hx hy hxy
    have e:=h (x-c) (y-c) (by omega) (by omega) (by omega)
    simpa only [show x-c+(y-c)+c=x+y-c by omega] using e
  · intro h x y hx hy hxy
    have e:=h (x+c) (y+c) (by omega) (by omega) (by omega)
    simpa only [show x+c-c=x by omega,show y+c-c=y by omega,
      show x+c+(y+c)-c=x+y+c by omega] using e

theorem shifted_color_count (c n:ℕ) (f:ℕ→C) :
    colors (c+1) (n+c) (fun x=>f (x-c))=colors 1 n f := by
  classical
  ext k
  simp only [colors,Finset.mem_image,Finset.mem_Icc]
  constructor
  · rintro ⟨x,⟨hx,hxb⟩,rfl⟩
    exact ⟨x-c,⟨by omega,by omega⟩,rfl⟩
  · rintro ⟨x,⟨hx,hxb⟩,rfl⟩
    exact ⟨x+c,⟨by omega,by omega⟩,by rw [Nat.add_sub_cancel]⟩

theorem shifted_exact_plateau (c n:ℕ) (hc:1≤c) (hn:c+3≤n) (hn':n≤3*c+3) :
    (∀ (C:Type) (f:ℕ→C), shiftedFree c n f→(colors 1 n f).card≤c+2) ∧
    ∃ f:ℕ→ℕ, shiftedFree c n f ∧ (colors 1 n f).card=c+2 := by
  constructor
  · intro C f h
    have e:=plateau_upper (c+1) (n+c) (by omega) (by omega) _ ((shift_equivalence c n f).mp h)
    rw [shifted_color_count] at e
    exact e
  · let g:=tailColor (c+1) (n+c)
    let f:=fun x=>g (x+c)
    have he : shiftedFree c n f := by
      intro x y hx hy hxy
      have e:=tail_rainbow_free (c+1) (n+c) (x+c) (y+c) (by omega) (by omega) (by omega)
      simpa only [f,g,show x+c+(y+c)=x+y+c+c by omega] using e
    refine ⟨f,he,?_⟩
    have ht:=tail_color_count (c+1) (n+c) (by omega) (by omega)
    rw [← shifted_color_count]
    have heq : colors (c+1) (n+c) (fun x=>f (x-c))=colors (c+1) (n+c) g := by
      classical
      ext k
      simp only [colors,Finset.mem_image,Finset.mem_Icc]
      constructor <;> rintro ⟨x,⟨hx,hxb⟩,hk⟩ <;> refine ⟨x,⟨hx,hxb⟩,?_⟩
      · simpa only [f,show x-c+c=x by omega] using hk
      · simpa only [f,show x-c+c=x by omega] using hk
    rw [heq]
    exact ht

theorem threshold_predecessor {a b r:ℕ} {f:ℕ→C} (ha:1≤a) (hr:a+1≤r)
    (h:rainbowFree a b f) (hc:r+1≤(colors a b f).card) :
    ∃ b',2*b'≤b ∧ rainbowFree a b' f ∧ r≤(colors a b' f).card := by
  rw [colors_card_eq_pioneers] at hc
  obtain ⟨q',q,ha',hlt,hqb,hp',hq,hcon,hcard,hcard'⟩:=final_two (by omega : 2≤(pioneers a b f).card)
  have hd:=pioneer_step_doubling ha h hp' hq ha' hlt hqb hcon (by omega)
  refine ⟨q',by omega,fun x y hx hy hxy=>h x y hx hy (by omega),?_⟩
  rw [colors_card_eq_pioneers]
  omega

section Valuation
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩

theorem valuation_add_of_lt {x y:ℕ} (hx:0<x) (hy:0<y)
    (h:padicValNat 2 x<padicValNat 2 y) :
    padicValNat 2 (x+y)=padicValNat 2 x := by
  let k:=padicValNat 2 x
  have hxd : 2^k ∣ x := pow_padicValNat_dvd
  have hyd : 2^k ∣ y := (padicValNat_dvd_iff_le (by omega)).mpr (by omega)
  have hyd' : 2^(k+1)∣y := (padicValNat_dvd_iff_le (by omega)).mpr (by omega)
  have hnot : ¬2^(k+1)∣x := pow_succ_padicValNat_not_dvd (by omega)
  have hlo : k≤padicValNat 2 (x+y) :=
    (padicValNat_dvd_iff_le (by omega)).mp (dvd_add hxd hyd)
  have hhi : ¬k+1≤padicValNat 2 (x+y) := by
    intro hh
    have hsum : 2^(k+1)∣x+y := (padicValNat_dvd_iff_le (by omega)).mpr hh
    exact hnot ((Nat.dvd_add_iff_left hyd').2 hsum)
  omega

theorem valuation_rainbow_free (a b:ℕ) (ha:1≤a) :
    rainbowFree a b (padicValNat 2) := by
  intro x y hx hy _
  rcases lt_trichotomy (padicValNat 2 x) (padicValNat 2 y) with h|h|h
  · exact Or.inr (Or.inl (valuation_add_of_lt (by omega) (by omega) h).symm)
  · exact Or.inl h
  · right; right
    rw [Nat.add_comm]
    exact (valuation_add_of_lt (by omega) (by omega) h).symm

theorem valuation_realized {a b k:ℕ} (_ha:1≤a) (hb:4*a≤b) (hk:2^k≤b) :
    ∃ x, a≤x ∧ x≤b ∧ padicValNat 2 x=k := by
  let p:=2^k
  have hp:0<p := pow_pos (by decide) _
  have hval:padicValNat 2 p=k := by simp [p]
  by_cases hpa:a≤p
  · exact ⟨p,hpa,hk,hval⟩
  · let m:=2*(a/p)+1
    let x:=p*m
    have hm:0<m := by omega
    have hlo:a≤x := by
      have h1:=Nat.lt_mul_div_succ a hp
      have h2 : a/p+1≤m := by omega
      exact (Nat.le_of_lt h1).trans (Nat.mul_le_mul_left p h2)
    have hhi:x≤b := by
      have h1:=Nat.div_mul_le_self a p
      have he:x=2*((a/p)*p)+p := by dsimp [x,m]; ring
      rw [he]
      omega
    have hv:padicValNat 2 m=0 := padicValNat.eq_zero_of_not_dvd (by dsimp [m]; omega)
    refine ⟨x,hlo,hhi,?_⟩
    rw [show x=p*m by rfl,padicValNat.mul (by omega) (by omega),hval,hv,add_zero]

theorem valuation_color_lower (a b r:ℕ) (ha:1≤a) (hb:4*a≤b) (hr:2^r≤b) :
    r+1≤(colors a b (padicValNat 2)).card := by
  classical
  have hs:Finset.range (r+1) ⊆ colors a b (padicValNat 2) := by
    intro k hk
    have hkr:k≤r := by simpa using hk
    have hpow:2^k≤b := (Nat.pow_le_pow_right (by decide : 0<2) hkr).trans hr
    obtain ⟨x,hxa,hxb,hval⟩:=valuation_realized ha hb hpow
    simp only [colors,Finset.mem_image,Finset.mem_Icc]
    exact ⟨x,⟨hxa,hxb⟩,hval⟩
  simpa using Finset.card_le_card hs

theorem log_lower (a b:ℕ) (ha:1≤a) (hb:4*a≤b) :
    Nat.log 2 b+1≤(colors a b (padicValNat 2)).card := by
  apply valuation_color_lower a b _ ha hb
  exact Nat.pow_log_le_self 2 (by omega)

end Valuation

theorem boundary_pow (c:ℕ) (hc:3≤c) : 2*c+3<2^(c+1) := by
  induction c, hc using Nat.le_induction with
  | base => decide
  | succ c h ih =>
    rw [pow_succ]
    omega

theorem published_bound_false (c:ℕ) (hc:3≤c) :
    ∃ f:ℕ→ℕ, shiftedFree c (c+3) f ∧
      Nat.log 2 (2*c+3)+2≤(colors 1 (c+3) f).card := by
  obtain ⟨f,hf,hcard⟩:=(shifted_exact_plateau c (c+3) (by omega) (by omega) (by omega)).2
  refine ⟨f,hf,?_⟩
  have hlog:=Nat.log_lt_of_lt_pow (by omega : 2*c+3≠0) (boundary_pow c hc)
  rw [hcard]
  omega

section Dissociation
open scoped BigOperators

theorem balanced_state_impossible {a q b:ℕ} {f:ℕ→C}
    (ha:1≤a) (_haq:a≤q) (hb:3*q≤b) (h:rainbowFree a b f)
    (P N:Finset ℕ) (s:ℕ) (hs:a≤s) (hs':s≤3*q)
    (hD:Disjoint P N)
    (hR:∀ z∈P∪N,a≤z ∧ z≤q)
    (hI:Set.InjOn f (↑(P∪N):Set ℕ))
    (hF:∀ z∈P∪N,f s≠f z)
    (hbal:s+∑ z∈P,z=∑ z∈N,z) : False := by
  generalize hsize:P.card+N.card=n
  induction n using Nat.strong_induction_on generalizing P N s with
  | h n ih =>
    by_cases hsub:∃ y∈N,y+a≤s
    · obtain ⟨y,hy,hy'⟩:=hsub
      have hyu:y∈P∪N := Finset.mem_union_right _ hy
      have hyR:=hR y hyu
      have hyF:=hF y hyu
      let N':=N.erase y
      have hsub' : P∪N' ⊆ P∪N := by
        intro z hz
        rcases Finset.mem_union.mp hz with hzp|hzn
        · exact Finset.mem_union_left _ hzp
        · exact Finset.mem_union_right _ (Finset.mem_of_mem_erase hzn)
      have hyne : ∀ z∈P∪N',y≠z := by
        intro z hz he
        subst z
        rcases Finset.mem_union.mp hz with hzp|hzn
        · exact Finset.disjoint_left.mp hD hzp hy
        · exact Finset.notMem_erase y N hzn
      have hr:=h (s-y) y (by omega) hyR.1 (by omega)
      rw [show s-y+y=s by omega] at hr
      have hsum : (∑ z∈N.erase y,z)+y=∑ z∈N,z := Finset.sum_erase_add N (fun z=>z) hy
      have hcard:=Finset.card_erase_add_one hy
      have hsize' : P.card+N'.card<n := by dsimp [N']; omega
      apply ih _ hsize' P N' (s-y) (by omega) (by omega)
      · exact hD.mono_right (Finset.erase_subset _ _)
      · exact fun z hz=>hR z (hsub' hz)
      · exact hI.mono hsub'
      · intro z hz he
        rcases hr with e|e|e
        · exact hyne z hz (hI hyu (hsub' hz) (e.symm.trans he))
        · exact hF z (hsub' hz) (e.symm.trans he)
        · exact hyF e.symm
      · dsimp [N']; omega
      · rfl
    · push Not at hsub
      have hn:N.Nonempty := by
        by_contra hn
        have he:N=∅ := Finset.not_nonempty_iff_eq_empty.mp hn
        rw [he,Finset.sum_empty] at hbal
        omega
      obtain ⟨y,hy⟩:=hn
      have hyR:=hR y (Finset.mem_union_right _ hy)
      by_cases hpn:P.Nonempty
      · obtain ⟨x,hx⟩:=hpn
        have hxu:x∈P∪N := Finset.mem_union_left _ hx
        have hxR:=hR x hxu
        have hxF:=hF x hxu
        let P':=P.erase x
        have hsub' : P'∪N ⊆ P∪N := by
          intro z hz
          rcases Finset.mem_union.mp hz with hzp|hzn
          · exact Finset.mem_union_left _ (Finset.mem_of_mem_erase hzp)
          · exact Finset.mem_union_right _ hzn
        have hxne : ∀ z∈P'∪N,x≠z := by
          intro z hz he
          subst z
          rcases Finset.mem_union.mp hz with hzp|hzn
          · exact Finset.notMem_erase x P hzp
          · exact Finset.disjoint_left.mp hD hx hzn
        have hsx:s+x≤3*q := by have := hsub y hy; omega
        have hr:=h s x hs hxR.1 (by omega)
        have hsum : (∑ z∈P.erase x,z)+x=∑ z∈P,z := Finset.sum_erase_add P (fun z=>z) hx
        have hcard:=Finset.card_erase_add_one hx
        have hsize':P'.card+N.card<n := by dsimp [P']; omega
        apply ih _ hsize' P' N (s+x) (by omega) hsx
        · exact hD.mono_left (Finset.erase_subset _ _)
        · exact fun z hz=>hR z (hsub' hz)
        · exact hI.mono hsub'
        · intro z hz he
          rcases hr with e|e|e
          · exact hxF e
          · exact hF z (hsub' hz) (e.trans he)
          · exact hxne z hz (hI hxu (hsub' hz) (e.trans he))
        · dsimp [P']; omega
        · rfl
      · have hpe:P=∅ := Finset.not_nonempty_iff_eq_empty.mp hpn
        rw [hpe,Finset.sum_empty,add_zero] at hbal
        have hsum : (∑ z∈N.erase y,z)+y=∑ z∈N,z := Finset.sum_erase_add N (fun z=>z) hy
        have hsmall : (∑ z∈N.erase y,z)<a := by have := hsub y hy; omega
        have hne:N.erase y=∅ := by
          by_contra he
          obtain ⟨z,hz⟩:=Finset.nonempty_iff_ne_empty.mpr he
          have hzR:=hR z (Finset.mem_union_right _ (Finset.mem_of_mem_erase hz))
          have hle : z≤∑ w∈N.erase y,w := Finset.single_le_sum (f:=fun z:ℕ=>z) (fun z _=>Nat.zero_le z) hz
          omega
        rw [hne,Finset.sum_empty,zero_add] at hsum
        have e:s=y := hbal.trans hsum.symm
        exact hF y (Finset.mem_union_right _ hy) (by rw [e])

theorem disjoint_equal_sum_impossible {a q b:ℕ} {f:ℕ→C}
    (ha:1≤a) (haq:a≤q) (hb:3*q≤b) (h:rainbowFree a b f)
    (P N:Finset ℕ) (hP:P.Nonempty) (hD:Disjoint P N)
    (hR:∀z∈P∪N,a≤z∧z≤q)
    (hI:Set.InjOn f (↑(P∪N):Set ℕ))
    (he:(∑ z∈P,z)=∑ z∈N,z) : False := by
  obtain ⟨x,hx⟩:=hP
  have hxu:x∈P∪N := Finset.mem_union_left _ hx
  have hxR:=hR x hxu
  let P':=P.erase x
  have hsub:P'∪N⊆P∪N := by
    intro z hz
    rcases Finset.mem_union.mp hz with hp|hn
    · exact Finset.mem_union_left _ (Finset.mem_of_mem_erase hp)
    · exact Finset.mem_union_right _ hn
  apply balanced_state_impossible ha haq hb h P' N x hxR.1 (by omega)
  · exact hD.mono_left (Finset.erase_subset _ _)
  · exact fun z hz=>hR z (hsub hz)
  · exact hI.mono hsub
  · intro z hz hcolor
    have hne:x≠z := by
      intro e
      subst z
      rcases Finset.mem_union.mp hz with hzp|hzn
      · exact Finset.notMem_erase x P hzp
      · exact Finset.disjoint_left.mp hD hx hzn
    exact hne (hI hxu (hsub hz) hcolor)
  · have hsum:(∑ z∈P.erase x,z)+x=∑ z∈P,z := Finset.sum_erase_add P _ hx
    dsimp [P']
    omega

theorem subset_sums_injective {a q b:ℕ} {f:ℕ→C}
    (ha:1≤a) (haq:a≤q) (hb:3*q≤b) (h:rainbowFree a b f)
    (R:Finset ℕ) (hR:∀z∈R,a≤z ∧ z≤q) (hI:Set.InjOn f (↑R:Set ℕ)) :
    Set.InjOn (fun S:Finset ℕ => ∑ z∈S,z) (↑R.powerset:Set (Finset ℕ)) := by
  intro U hU V hV he
  have hu:U⊆R := Finset.mem_powerset.mp hU
  have hv:V⊆R := Finset.mem_powerset.mp hV
  by_contra hne
  let P:=U\V
  let N:=V\U
  have hD:Disjoint P N := by
    apply Finset.disjoint_left.mpr
    intro x hp hn
    exact (Finset.mem_sdiff.mp hp).2 (Finset.mem_sdiff.mp hn).1
  have hsub:P∪N⊆R := by
    intro z hz
    rcases Finset.mem_union.mp hz with hp|hn
    · exact hu (Finset.mem_sdiff.mp hp).1
    · exact hv (Finset.mem_sdiff.mp hn).1
  have eU:(∑ z∈P,z)+(∑ z∈U∩V,z)=∑ z∈U,z := by
    have hsub:U∩V⊆U := Finset.inter_subset_left
    have hdiff:U\(U∩V)=P := by ext z; simp [P]
    rw [←hdiff]
    exact Finset.sum_sdiff hsub
  have eV:(∑ z∈N,z)+(∑ z∈U∩V,z)=∑ z∈V,z := by
    have hsub:U∩V⊆V := Finset.inter_subset_right
    have hdiff:V\(U∩V)=N := by ext z; simp [N]
    rw [←hdiff]
    exact Finset.sum_sdiff hsub
  change (∑ z∈U,z)=∑ z∈V,z at he
  have hsum:(∑ z∈P,z)=∑ z∈N,z := by omega
  have hP:P.Nonempty := by
    by_contra hn
    have hzero:P=∅ := Finset.not_nonempty_iff_eq_empty.mp hn
    have hN:N=∅ := by
      by_contra hn'
      obtain ⟨y,hy⟩:=Finset.nonempty_iff_ne_empty.mpr hn'
      have hyR:=hR y (hsub (Finset.mem_union_right _ hy))
      have hle:y≤∑ z∈N,z := Finset.single_le_sum (f:=fun z:ℕ=>z) (fun z _=>Nat.zero_le z) hy
      rw [hzero,Finset.sum_empty] at hsum
      omega
    exact hne (Finset.Subset.antisymm (by simpa [P,Finset.sdiff_eq_empty_iff_subset] using hzero)
      (by simpa [N,Finset.sdiff_eq_empty_iff_subset] using hN))
  exact disjoint_equal_sum_impossible ha haq hb h P N hP hD (fun z hz=>hR z (hsub hz)) (hI.mono hsub) hsum

theorem distinct_subset_sum_count {a q b:ℕ} {f:ℕ→C}
    (ha:1≤a) (haq:a≤q) (hb:3*q≤b) (h:rainbowFree a b f)
    (R:Finset ℕ) (hR:∀z∈R,a≤z ∧ z≤q) (hI:Set.InjOn f (↑R:Set ℕ)) :
    (R.powerset.image (fun S=>∑ z∈S,z)).card=2^R.card := by
  rw [Finset.card_image_of_injOn (subset_sums_injective ha haq hb h R hR hI),Finset.card_powerset]

theorem subset_sum_span_bound {a q b:ℕ} {f:ℕ→C}
    (ha:1≤a) (haq:a≤q) (hb:3*q≤b) (h:rainbowFree a b f)
    (R:Finset ℕ) (hR:∀z∈R,a≤z ∧ z≤q) (hI:Set.InjOn f (↑R:Set ℕ)) :
    2^R.card≤R.card*q+1 := by
  rw [← distinct_subset_sum_count ha haq hb h R hR hI]
  have hsub:R.powerset.image (fun S=>∑ z∈S,z) ⊆ Finset.range (R.card*q+1) := by
    intro t ht
    obtain ⟨S,hS,rfl⟩:=Finset.mem_image.mp ht
    have hs:S⊆R := Finset.mem_powerset.mp hS
    have hle:(∑ z∈S,z)≤∑ _z∈S,q := Finset.sum_le_sum (fun z hz=>(hR z (hs hz)).2)
    have hle' : (∑ z∈S,z)≤S.card*q := by simpa using hle
    have hcard : S.card*q≤R.card*q := Nat.mul_le_mul_right q (Finset.card_le_card hs)
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le (hle'.trans hcard))
  simpa using Finset.card_le_card hsub

end Dissociation

theorem two_upper (b:ℕ) (f:ℕ→C) (h:rainbowFree 2 b f) :
    (colors 2 b f).card≤max 3 (Nat.log 2 b+1) := by
  rw [colors_card_eq_pioneers]
  by_cases hsmall:(pioneers 2 b f).card≤3
  · exact hsmall.trans (le_max_left _ _)
  · have hbound:=basic_exponential_bound 2 b (by decide) f h (by omega)
    have he: (pioneers 2 b f).card-1=2+((pioneers 2 b f).card-3) := by omega
    have hp : 2^((pioneers 2 b f).card-1)≤b := by
      rw [he,pow_add]
      exact hbound
    have hl:=Nat.le_log_of_pow_le (by decide : 1<2) hp
    have hl':(pioneers 2 b f).card≤Nat.log 2 b+1 := by omega
    exact hl'.trans (le_max_right _ _)

theorem exact_two (b:ℕ) (hb:5≤b) :
    (∀ (C:Type) (f:ℕ→C), rainbowFree 2 b f →
        (colors 2 b f).card≤max 3 (Nat.log 2 b+1)) ∧
    ∃ f:ℕ→ℕ, rainbowFree 2 b f ∧
      (colors 2 b f).card=max 3 (Nat.log 2 b+1) := by
  refine ⟨fun _ f h=>two_upper b f h,?_⟩
  by_cases hsmall:b<8
  · have hl:Nat.log 2 b<3 := Nat.log_lt_of_lt_pow (by omega) hsmall
    rw [max_eq_left (by omega : Nat.log 2 b+1≤3)]
    exact ⟨tailColor 2 b,tail_rainbow_free 2 b,tail_color_count 2 b (by decide) (by omega)⟩
  · have hl:3≤Nat.log 2 b := Nat.le_log_of_pow_le (by decide) (by omega)
    have hlow:=log_lower 2 b (by decide) (by omega)
    have hhigh:=two_upper b (padicValNat 2) (valuation_rainbow_free 2 b (by decide))
    have he:max 3 (Nat.log 2 b+1)=Nat.log 2 b+1 := max_eq_right (by omega)
    refine ⟨padicValNat 2,valuation_rainbow_free 2 b (by decide),?_⟩
    omega

theorem shifted_postcompose {c n:ℕ} {f:ℕ→C} (h:shiftedFree c n f)
    {D:Type*} (g:C→D) : shiftedFree c n (g∘f) := by
  intro x y hx hy hxy
  rcases h x y hx hy hxy with e|e|e
  · exact Or.inl (congrArg g e)
  · exact Or.inr (Or.inl (congrArg g e))
  · exact Or.inr (Or.inr (congrArg g e))

theorem coarsen_exact {c n r:ℕ} {f:ℕ→ℕ} (h:shiftedFree c n f)
    (hr:1≤r) (hc:r≤(colors 1 n f).card) :
    ∃ g:ℕ→ℕ, shiftedFree c n g ∧ (colors 1 n g).card=r := by
  classical
  obtain ⟨T,hT,hcard⟩:=Finset.exists_subset_card_eq hc
  have hne:T.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨t,ht⟩:=hne
  let p:=fun x:ℕ=>if x∈T then x else t
  refine ⟨p∘f,shifted_postcompose h p,?_⟩
  have he:colors 1 n (p∘f)=T := by
    ext k
    simp only [colors,Finset.mem_image,Finset.mem_Icc,Function.comp_apply]
    constructor
    · rintro ⟨x,_,rfl⟩
      unfold p
      split <;> assumption
    · intro hk
      have hk':k∈colors 1 n f := hT hk
      simp only [colors,Finset.mem_image,Finset.mem_Icc] at hk'
      obtain ⟨x,hx,e⟩:=hk'
      exact ⟨x,hx,by simp [p,e,hk]⟩
  rw [he,hcard]

theorem literal_counterexample (c:ℕ) (hc:3≤c) :
    ∃ f:ℕ→ℕ, shiftedFree c (c+3) f ∧
      (colors 1 (c+3) f).card=Nat.log 2 (2*c+3)+2 := by
  obtain ⟨f,hf,hc'⟩:=published_bound_false c hc
  exact coarsen_exact hf (by omega) hc'

end MounBudden


#print axioms MounBudden.mem_pioneers
#print axioms MounBudden.pioneer_reflect
#print axioms MounBudden.pioneer_nonclose_doubling
#print axioms MounBudden.pioneer_period
#print axioms MounBudden.pioneer_close_excludes_middle
#print axioms MounBudden.close_pioneer_count
#print axioms MounBudden.pioneer_step_doubling
#print axioms MounBudden.pioneer_injective
#print axioms MounBudden.image_pioneers
#print axioms MounBudden.colors_card_eq_pioneers
#print axioms MounBudden.prefix_subset
#print axioms MounBudden.card_upper_by_span
#print axioms MounBudden.final_two
#print axioms MounBudden.basic_exponential_bound
#print axioms MounBudden.plateau_upper
#print axioms MounBudden.tail_rainbow_free
#print axioms MounBudden.tail_pioneers
#print axioms MounBudden.tail_color_count
#print axioms MounBudden.exact_plateau
#print axioms MounBudden.shift_equivalence
#print axioms MounBudden.shifted_color_count
#print axioms MounBudden.shifted_exact_plateau
#print axioms MounBudden.threshold_predecessor
#print axioms MounBudden.valuation_add_of_lt
#print axioms MounBudden.valuation_rainbow_free
#print axioms MounBudden.valuation_realized
#print axioms MounBudden.valuation_color_lower
#print axioms MounBudden.log_lower
#print axioms MounBudden.boundary_pow
#print axioms MounBudden.published_bound_false
#print axioms MounBudden.balanced_state_impossible
#print axioms MounBudden.disjoint_equal_sum_impossible
#print axioms MounBudden.subset_sums_injective
#print axioms MounBudden.distinct_subset_sum_count
#print axioms MounBudden.subset_sum_span_bound
#print axioms MounBudden.two_upper
#print axioms MounBudden.exact_two
#print axioms MounBudden.shifted_postcompose
#print axioms MounBudden.coarsen_exact
#print axioms MounBudden.literal_counterexample
