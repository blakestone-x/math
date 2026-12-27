import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

namespace CylinderInjective
open scoped BigOperators
abbrev V := ZMod 2 × ZMod 2

def vx : V := (1,0)
def vy : V := (0,1)
def vz : V := (1,1)

def Steps (m p : ℕ) (a b : Fin p → V) : Prop :=
  (∀ i, a i ≠ 0 ∧ b i ≠ 0) ∧
  (∀ i j, (i.val+j.val)%p<m → a i≠b j) ∧
  (∑ i, a i) = ∑ i, b i

theorem nonzero_three (x : V) (hx : x≠0) : x=vx ∨ x=vy ∨ x=vz := by
  revert hx
  fin_cases x <;> decide

theorem third_unique (x y z w : V)
    (hx : x≠0) (hy : y≠0) (hz : z≠0) (hw : w≠0)
    (hxy : x≠y) (hxz : x≠z) (hyz : y≠z) (hxw : x≠w) (hyw : y≠w) : z=w := by
  rcases nonzero_three x hx with rfl|rfl|rfl <;>
    rcases nonzero_three y hy with rfl|rfl|rfl <;>
    rcases nonzero_three z hz with rfl|rfl|rfl <;>
    rcases nonzero_three w hw with rfl|rfl|rfl <;>
    first | rfl | exact False.elim (hxy rfl) | exact False.elim (hxz rfl) | exact False.elim (hyz rfl) | exact False.elim (hxw rfl) | exact False.elim (hyw rfl)

theorem odd_nsmul (p : ℕ) (hp : p%2=1) (x : V) : p • x=x := by
  rcases x with ⟨a,b⟩
  have hcast : (p:ZMod 2)=1 := by
    rw [←ZMod.natCast_mod p 2,hp]
    rfl
  apply Prod.ext
  · change p • a=a
    rw [nsmul_eq_mul,hcast,one_mul]
  · change p • b=b
    rw [nsmul_eq_mul,hcast,one_mul]

theorem even_nsmul (p : ℕ) (hp : p%2=0) (x : V) : p • x=0 := by
  rcases x with ⟨a,b⟩
  have hcast : (p:ZMod 2)=0 := by
    rw [←ZMod.natCast_mod p 2,hp]
    rfl
  apply Prod.ext
  · change p • a=0
    rw [nsmul_eq_mul,hcast,zero_mul]
  · change p • b=0
    rw [nsmul_eq_mul,hcast,zero_mul]

def detect (x : V) : V →+ ZMod 2 where
  toFun y := x.2*y.1+x.1*y.2
  map_zero' := by simp
  map_add' a b := by simp [mul_add]; ring

theorem detect_other (x y : V) (hx : x≠0) (hy : y≠0) (hxy : x≠y) :
    detect x y=1 := by
  revert hx hy hxy
  fin_cases x <;> fin_cases y <;> decide

theorem detect_self (x : V) : detect x x=0 := by
  fin_cases x <;> decide

theorem odd_sum_avoids (x : V) (hx : x≠0) (p : ℕ) (hp : p%2=1)
    (b : Fin p → V) (hb : ∀ i, b i≠0 ∧ x≠b i) : (∑ i,b i)≠x := by
  intro he
  have h := congrArg (detect x) he
  rw [detect_self, map_sum] at h
  have hones : (∑ i : Fin p, detect x (b i)) = (p:ZMod 2) := by
    simp_rw [fun i => detect_other x (b i) hx (hb i).1 (hb i).2]
    simp
  rw [hones,← ZMod.natCast_mod p 2,hp] at h
  exact one_ne_zero h

theorem large_odd_impossible {m p : ℕ} (hp : p%2=1) (hm : p≤m)
    (a b : Fin p → V) : ¬ Steps m p a b := by
  rintro ⟨hnz,hd,hs⟩
  have hpos : 0<p := by omega
  let i0 : Fin p := ⟨0,hpos⟩
  have hab (i j : Fin p) : a i≠b j := hd i j (lt_of_lt_of_le (Nat.mod_lt _ hpos) hm)
  by_cases hc : ∀ i, a i=a i0
  · have he : (∑ i,a i)=a i0 := by
      simp_rw [hc]
      simpa using odd_nsmul p hp (a i0)
    exact odd_sum_avoids (a i0) (hnz i0).1 p hp b (fun i=>⟨(hnz i).2,hab i0 i⟩) (hs.symm.trans he)
  · push Not at hc
    obtain ⟨i,hi⟩ := hc
    have hcB (j : Fin p) : b j=b i0 :=
      third_unique (a i) (a i0) (b j) (b i0) (hnz i).1 (hnz i0).1
        (hnz j).2 (hnz i0).2 hi (hab i j) (hab i0 j) (hab i i0) (hab i0 i0)
    have he : (∑ j,b j)=b i0 := by
      simp_rw [hcB]
      simpa using odd_nsmul p hp (b i0)
    exact odd_sum_avoids (b i0) (hnz i0).2 p hp a
      (fun j=>⟨(hnz j).1,(hab j i0).symm⟩) (hs.trans he)

theorem even_steps {m p : ℕ} (hp : p%2=0) : ∃ a b : Fin p → V, Steps m p a b := by
  refine ⟨fun _=>vx,fun _=>vz,?_,?_,?_⟩
  · intro i
    change vx ≠ 0 ∧ vz ≠ 0
    decide
  · intro i j hij
    change vx≠vz
    decide
  · simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin]
    rw [even_nsmul p hp vx,even_nsmul p hp vz]

theorem odd_small_steps {m p : ℕ} (hp : p%2=1) (hm : m<p) :
    ∃ a b : Fin p → V, Steps m p a b := by
  let i0 : Fin p := ⟨0,by omega⟩
  let im : Fin p := ⟨m,hm⟩
  let a : Fin p → V := fun i => if i=i0 then vy else vx
  let b : Fin p → V := fun i => if i=im then vy else vz
  refine ⟨a,b,?_,?_,?_⟩
  · intro i
    dsimp [a,b]
    split_ifs <;> decide
  · intro i j hij
    dsimp [a,b]
    split_ifs with h1 h2 h2
    · subst i j
      dsimp [i0,im] at hij
      rw [zero_add,Nat.mod_eq_of_lt hm] at hij
      omega
    · decide
    · decide
    · decide
  · have ha (i : Fin p) : a i = vx + (if i=i0 then vy-vx else 0) := by
      dsimp [a]
      split_ifs <;> abel
    have hb (i : Fin p) : b i = vz + (if i=im then vy-vz else 0) := by
      dsimp [b]
      split_ifs <;> abel
    simp_rw [ha,hb,Finset.sum_add_distrib]
    simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,Finset.sum_ite_eq',Finset.mem_univ,if_true]
    rw [odd_nsmul p hp vx,odd_nsmul p hp vz]
    abel

theorem step_classification {m p : ℕ} :
    (∃ a b : Fin p → V, Steps m p a b) ↔ p%2=0 ∨ m<p := by
  constructor
  · rintro ⟨a,b,h⟩
    by_contra! he
    exact large_odd_impossible (by omega) he.2 a b h
  · rintro (he|he)
    · exact even_steps he
    · by_cases hp : p%2=0
      · exact even_steps hp
      · exact odd_small_steps (by omega) he

section King
variable {m p : ℕ} [NeZero p]

def KingColor (m p : ℕ) (f : ℕ → ZMod p → V) : Prop :=
  (∀ s, 1≤s → s<m → ∀ u, f (s+1) (u+1)≠f s u ∧ f (s+1) u≠f s u) ∧
  (∀ s, 1≤s → s+1<m → ∀ u, f (s+2) (u+1)≠f s u) ∧
  (∀ s, 1≤s → s≤m → ∀ u, f s (u+1)≠f s u)

theorem square_zero (a b c d : V) (hab : a≠b) (hac : a≠c) (had : a≠d)
    (hbc : b≠c) (hbd : b≠d) (hcd : c≠d) : a+b+c+d=0 := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    first | exact False.elim (hab rfl) | exact False.elim (hac rfl) | exact False.elim (had rfl) | exact False.elim (hbc rfl) | exact False.elim (hbd rfl) | exact False.elim (hcd rfl) | decide

theorem double_zero (a : V) : a+a=0 := by
  fin_cases a <;> decide

theorem square_differences (a b c d : V) (h : a+b+c+d=0) :
    b-a=d-c ∧ c-a=d-b := by
  constructor
  · have ha := double_zero a
    have hd := double_zero d
    linear_combination h - ha - hd
  · have ha := double_zero a
    have hd := double_zero d
    linear_combination h - ha - hd

omit [NeZero p] in
theorem king_square {f : ℕ → ZMod p → V} (hf : KingColor m p f)
    (s : ℕ) (hs : 1≤s) (hs' : s+1<m) (u : ZMod p) :
    f (s+1) (u+1)-f s u = f (s+2) (u+1)-f (s+1) u ∧
    f (s+1) u-f s u = f (s+2) (u+1)-f (s+1) (u+1) := by
  obtain ⟨he,hd,hr⟩ := hf
  have h1 := he s hs (by omega) u
  have h2 := he (s+1) (by omega) hs' u
  have h3 := he (s+1) (by omega) hs' (u+1)
  have h4 := hd s hs hs' u
  have h5 := hr (s+1) (by omega) (by omega) u
  have hh := square_zero (f s u) (f (s+1) (u+1)) (f (s+1) u) (f (s+2) (u+1))
    h1.1.symm h1.2.symm h4.symm h5 h3.2.symm h2.1.symm
  exact square_differences _ _ _ _ hh

def kingA (f : ℕ → ZMod p → V) (u : ZMod p) : V := f 2 (u+1)-f 1 u
def kingB (f : ℕ → ZMod p → V) (v : ZMod p) : V := f 2 (1-v)-f 1 (1-v)

omit [NeZero p] in
theorem kingA_edge {f : ℕ → ZMod p → V} (hf : KingColor m p f)
    (s : ℕ) (hs : 1≤s) (hs' : s<m) (u : ZMod p) :
    f (s+1) (u+1)-f s u=kingA f u := by
  induction s using Nat.strong_induction_on with
  | h s ih =>
    by_cases h1 : s=1
    · subst s; rfl
    · have hprev := (king_square hf (s-1) (by omega) (by omega) u).1
      rw [show s-1+1=s by omega,show s-1+2=s+1 by omega] at hprev
      rw [←hprev]
      have hx := ih (s-1) (by omega) (by omega) (by omega)
      rw [show s-1+1=s by omega] at hx
      exact hx

omit [NeZero p] in
theorem kingB_edge {f : ℕ → ZMod p → V} (hf : KingColor m p f)
    (s : ℕ) (hs : 1≤s) (hs' : s<m) (u : ZMod p) :
    f (s+1) u-f s u=kingB f ((s:ZMod p)-u) := by
  induction s using Nat.strong_induction_on generalizing u with
  | h s ih =>
    by_cases h1 : s=1
    · subst s
      simp [kingB]
    · have hprev := (king_square hf (s-1) (by omega) (by omega) (u-1)).2
      rw [show s-1+1=s by omega,show s-1+2=s+1 by omega,sub_add_cancel] at hprev
      rw [←hprev]
      have hx := ih (s-1) (by omega) (by omega) (by omega) (u-1)
      rw [show s-1+1=s by omega] at hx
      rw [hx]
      congr 1
      rw [Nat.cast_sub (by omega : 1≤s),Nat.cast_one]
      ring

omit [NeZero p] in
theorem king_steps_ne {f : ℕ → ZMod p → V} (hm : 3≤m) (hf : KingColor m p f)
    (u v : ZMod p) (s : ℕ) (hs : s<m) (he : u+v=(s:ZMod p)) :
    kingA f u≠kingB f v := by
  intro hab
  by_cases h0 : s=0
  · subst s
    have ha := kingA_edge hf 1 (by omega) (by omega) u
    have hb := kingB_edge hf 1 (by omega) (by omega) (u+1)
    have hev : (1:ZMod p)-(u+1)=v := by rw [show (1:ZMod p)-(u+1) = -u by ring]; linear_combination -he
    rw [Nat.cast_one,hev] at hb
    have hrow := hf.2.2 1 (by omega) (by omega) u
    apply hrow
    rw [←hab,←ha] at hb
    exact sub_right_injective hb
  · have ha := kingA_edge hf s (by omega) hs u
    have hb := kingB_edge hf s (by omega) hs u
    have hev : (s:ZMod p)-u=v := by linear_combination -he
    rw [hev] at hb
    have hrow := hf.2.2 (s+1) (by omega) (by omega) u
    apply hrow
    rw [←hab,←ha] at hb
    exact (sub_left_injective hb).symm

theorem king_sums (f : ℕ → ZMod p → V) :
    (∑ u, kingA f u) = ∑ v, kingB f v := by
  have hpoint (u : ZMod p) : kingA f u - kingB f (-u) = f 1 (u+1)-f 1 u := by
    unfold kingA kingB
    rw [show (1:ZMod p)-(-u)=u+1 by ring]
    abel
  have h := Finset.sum_congr (s₁:=Finset.univ) rfl (fun u _ => hpoint u)
  rw [Finset.sum_sub_distrib,Finset.sum_sub_distrib] at h
  have hshift := Equiv.sum_comp (Equiv.addRight (1:ZMod p)) (f 1)
  change (∑ u, f 1 (u+1))=∑ u, f 1 u at hshift
  have hneg := Equiv.sum_comp (Equiv.neg (ZMod p)) (kingB f)
  change (∑ u, kingB f (-u))=∑ u, kingB f u at hneg
  rw [hshift,hneg,sub_self] at h
  exact sub_eq_zero.mp h

theorem king_to_steps {f : ℕ → ZMod p → V} (hm : 3≤m) (hf : KingColor m p f) :
    Steps m p (kingA f ∘ ZMod.finEquiv p) (kingB f ∘ ZMod.finEquiv p) := by
  refine ⟨?_,?_,?_⟩
  · intro i
    change kingA f _≠0 ∧ kingB f _≠0
    unfold kingA kingB
    exact ⟨sub_ne_zero.mpr (hf.1 1 (by omega) (by omega) _).1,
      sub_ne_zero.mpr (hf.1 1 (by omega) (by omega) _).2⟩
  · intro i j h
    change kingA f (ZMod.finEquiv p i)≠kingB f (ZMod.finEquiv p j)
    have he : ZMod.finEquiv p i + ZMod.finEquiv p j = (((i.val+j.val)%p:ℕ):ZMod p) := by
      have hv (i : Fin p) : ZMod.finEquiv p i=(i.val:ZMod p) := by
        cases p with
        | zero => exact Fin.elim0 i
        | succ p =>
          have h := ZMod.natCast_zmod_val (ZMod.finEquiv (p+1) i)
          exact h.symm
      rw [hv,hv,←Nat.cast_add,ZMod.natCast_mod]
    exact king_steps_ne hm hf _ _ _ h he
  · change (∑ i, kingA f (ZMod.finEquiv p i))=∑ i,kingB f (ZMod.finEquiv p i)
    exact (Equiv.sum_comp (ZMod.finEquiv p).toEquiv (kingA f)).trans
      ((king_sums f).trans (Equiv.sum_comp (ZMod.finEquiv p).toEquiv (kingB f)).symm)

theorem king_necessary (hm : 3≤m) {f : ℕ → ZMod p → V} (hf : KingColor m p f) :
    p%2=0 ∨ m<p :=
  step_classification.mp ⟨_,_,king_to_steps hm hf⟩

theorem cyclic_antiderivative (hp : 2≤p) (g : ZMod p → V) (hg : ∑ u,g u=0) :
    ∃ F : ZMod p → V, ∀ u, F (u+1)-F u=g u := by
  let F : ZMod p → V := fun u=>∑ i ∈ Finset.range u.val,g (i:ZMod p)
  refine ⟨F,?_⟩
  intro u
  letI : Fact (1<p) := ⟨by omega⟩
  have hv := ZMod.val_lt u
  have hval : (u+1).val=(u.val+1)%p := by rw [ZMod.val_add,ZMod.val_one]
  have htotal : ∑ i ∈ Finset.range p,g (i:ZMod p)=0 := by
    rw [←Fin.sum_univ_eq_sum_range (fun i:ℕ=>g (i:ZMod p))]
    have hv' (i : Fin p) : (i.val:ZMod p)=ZMod.finEquiv p i := by
      cases p with
      | zero => exact Fin.elim0 i
      | succ p => exact ZMod.natCast_zmod_val (ZMod.finEquiv (p+1) i)
    simp_rw [hv']
    exact (Equiv.sum_comp (ZMod.finEquiv p).toEquiv g).trans hg
  by_cases h : u.val+1<p
  · change (∑ i ∈ Finset.range (u+1).val,g (i:ZMod p))-
       (∑ i ∈ Finset.range u.val,g (i:ZMod p))=g u
    rw [hval,Nat.mod_eq_of_lt h,Finset.sum_range_succ,ZMod.natCast_zmod_val]
    abel
  · have he : u.val+1=p := by omega
    have hz : (u+1).val=0 := by rw [hval,he,Nat.mod_self]
    change (∑ i ∈ Finset.range (u+1).val,g (i:ZMod p))-
       (∑ i ∈ Finset.range u.val,g (i:ZMod p))=g u
    rw [hz,Finset.range_zero,Finset.sum_empty]
    have ht : (∑ i ∈ Finset.range (u.val+1),g (i:ZMod p))=0 := by
      simpa only [he] using htotal
    rw [Finset.sum_range_succ,ZMod.natCast_zmod_val] at ht
    exact sub_eq_iff_eq_add.mpr (by simpa [add_comm] using ht.symm)

def extendRows (B : ZMod p → V) (F : ZMod p → V) : ℕ → ZMod p → V
  | 0 => F
  | r+1 => fun u=>extendRows B F r u+B (((r+1:ℕ):ZMod p)-u)

omit [NeZero p] in
theorem row_difference (A B : ZMod p → V) (F : ZMod p → V)
    (hF : ∀ u, F (u+1)-F u=A u-B (-u)) (r : ℕ) (u : ZMod p) :
    extendRows B F r (u+1)-extendRows B F r u =
      A u-B ((r:ZMod p)-u) := by
  induction r with
  | zero => simpa [extendRows] using hF u
  | succ r ih =>
    simp only [extendRows]
    rw [show ((r+1:ℕ):ZMod p)-(u+1)=(r:ZMod p)-u by push_cast; ring]
    linear_combination ih

theorem king_construct (hp : 2≤p)
    (A B : ZMod p → V)
    (hnz : ∀ u,A u≠0 ∧ B u≠0)
    (hne : ∀ u v (s:ℕ), s<m → u+v=(s:ZMod p) → A u≠B v)
    (hsum : (∑ u,A u)=∑ v,B v) :
    ∃ f : ℕ → ZMod p → V, KingColor m p f := by
  let g : ZMod p → V := fun u=>A u-B (-u)
  have hg : ∑ u,g u=0 := by
    dsimp [g]
    rw [Finset.sum_sub_distrib]
    have he := Equiv.sum_comp (Equiv.neg (ZMod p)) B
    change (∑ u,B (-u))=∑ u,B u at he
    rw [he,hsum,sub_self]
  obtain ⟨F,hF⟩ := cyclic_antiderivative hp g hg
  let f : ℕ → ZMod p → V := fun s=>extendRows B F (s-1)
  have hrow (s:ℕ) (_hs:1≤s) (u:ZMod p) :
      f s (u+1)-f s u = A u-B (((s-1:ℕ):ZMod p)-u) := row_difference A B F hF _ _
  have hv (s:ℕ) (hs:1≤s) (u:ZMod p) :
      f (s+1) u-f s u=B ((s:ZMod p)-u) := by
    dsimp [f]
    have he : extendRows B F s u=extendRows B F (s-1) u+B ((s:ZMod p)-u) := by
      conv_lhs => rw [show s=(s-1)+1 by omega]
      rw [extendRows,show s-1+1=s by omega]
    rw [he]
    abel
  have hh (s:ℕ) (hs:1≤s) (u:ZMod p) :
      f (s+1) (u+1)-f s u=A u := by
    have h1 := hv s hs (u+1)
    have h2 := hrow s hs u
    rw [Nat.cast_sub hs,Nat.cast_one,show (s:ZMod p)-1-u=(s:ZMod p)-(u+1) by ring] at h2
    linear_combination h1+h2
  refine ⟨f,?_,?_,?_⟩
  · intro s hs _hs' u
    constructor
    · intro h
      exact (hnz u).1 (by rw [←hh s hs u,h,sub_self])
    · intro h
      exact (hnz ((s:ZMod p)-u)).2 (by rw [←hv s hs u,h,sub_self])
  · intro s hs hs' u h
    have h1 := hh s hs u
    have h2 := hv (s+1) (by omega) (u+1)
    rw [Nat.cast_add,Nat.cast_one,show (s:ZMod p)+1-(u+1)=(s:ZMod p)-u by ring] at h2
    have hz : A u+B ((s:ZMod p)-u)=0 := by linear_combination h-h1-h2
    have hb := double_zero (B ((s:ZMod p)-u))
    exact hne u ((s:ZMod p)-u) s (by omega) (by ring) (by linear_combination hz-hb)
  · intro s hs hs' u h
    have he := hrow s hs u
    rw [h,sub_self] at he
    exact hne u (((s-1:ℕ):ZMod p)-u) (s-1) (by omega) (by ring) (sub_eq_zero.mp he.symm)

theorem king_from_steps (hp : 2≤p) (a b : Fin p → V) (h : Steps m p a b) :
    ∃ f : ℕ → ZMod p → V, KingColor m p f := by
  let e := (ZMod.finEquiv p).toEquiv
  let A : ZMod p → V := a ∘ e.symm
  let B : ZMod p → V := b ∘ e.symm
  apply king_construct hp A B
  · intro u
    exact h.1 (e.symm u)
  · intro u v s hs he
    apply h.2.1
    have hval (u : ZMod p) : (e.symm u).val=u.val := by
      cases p with
      | zero => omega
      | succ p => rfl
    rw [hval,hval,←ZMod.val_add,he,ZMod.val_natCast]
    exact (Nat.mod_le _ _).trans_lt hs
  · change (∑ u,a (e.symm u))=∑ u,b (e.symm u)
    exact (Equiv.sum_comp e.symm a).trans (h.2.2.trans (Equiv.sum_comp e.symm b).symm)

theorem king_classification (hm : 3≤m) (hp : 2≤p) :
    (∃ f : ℕ → ZMod p → V, KingColor m p f) ↔ p%2=0 ∨ m<p := by
  constructor
  · rintro ⟨f,hf⟩
    exact king_necessary hm hf
  · intro h
    obtain ⟨a,b,h⟩ := step_classification.mpr h
    exact king_from_steps hp a b h

end King
end CylinderInjective

#print axioms CylinderInjective.nonzero_three
#print axioms CylinderInjective.third_unique
#print axioms CylinderInjective.odd_nsmul
#print axioms CylinderInjective.even_nsmul
#print axioms CylinderInjective.detect_other
#print axioms CylinderInjective.detect_self
#print axioms CylinderInjective.odd_sum_avoids
#print axioms CylinderInjective.large_odd_impossible
#print axioms CylinderInjective.even_steps
#print axioms CylinderInjective.odd_small_steps
#print axioms CylinderInjective.step_classification
#print axioms CylinderInjective.square_zero
#print axioms CylinderInjective.double_zero
#print axioms CylinderInjective.square_differences
#print axioms CylinderInjective.king_square
#print axioms CylinderInjective.kingA_edge
#print axioms CylinderInjective.kingB_edge
#print axioms CylinderInjective.king_steps_ne
#print axioms CylinderInjective.king_sums
#print axioms CylinderInjective.king_to_steps
#print axioms CylinderInjective.king_necessary
#print axioms CylinderInjective.cyclic_antiderivative
#print axioms CylinderInjective.row_difference
#print axioms CylinderInjective.king_construct
#print axioms CylinderInjective.king_from_steps
#print axioms CylinderInjective.king_classification
