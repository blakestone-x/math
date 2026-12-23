import Pairs
import ParityBase

/-! One even label in each nonzero column, two opposite even labels
and any odd labels at zero. We adjoin the identity separately.
All fibers of jumps may have arbitrary sizes and internal structure. -/
namespace Column
open Parity Finset
set_option maxHeartbeats 1200000
abbrev Labels (n p : ℕ) := ZMod n × ZMod (2*p)

variable {n p M L : ℕ} [NeZero n] [NeZero p] [NeZero M]
  {q : ZMod M →+ Labels n p} {S : Finset (ZMod M)}
  {f : ZMod n → ZMod p} {a : ZMod p}

def piece (q : ZMod M →+ Labels n p) (S : Finset (ZMod M)) (i : ZMod n) :=
  S.filter (fun x => (q x).1=i)

def select (q : ZMod M →+ Labels n p) (S : Finset (ZMod M)) (I : Finset (ZMod n)) :=
  S.filter (fun x => (q x).1 ∈ I)

def weight (q : ZMod M →+ Labels n p) (S : Finset (ZMod M)) (i : ZMod n) :=
  (piece q S i).card

def fiber (q : ZMod M →+ Labels n p) (z : Labels n p) :=
  univ.filter (fun x => q x=z)

def Shape (q : ZMod M →+ Labels n p) (S : Finset (ZMod M))
    (f : ZMod n → ZMod p) (a : ZMod p) : Prop :=
  ∀ x ∈ S, if (q x).1=0 then
    (q x).2 = dbl p a ∨ (q x).2 = dbl p (-a) ∨ x=0 ∨ ∃ z, (q x).2=dbl p z+1
  else (q x).2=dbl p (f (q x).1)

structure Model (q : ZMod M →+ Labels n p) (S : Finset (ZMod M))
    (f : ZMod n → ZMod p) (a : ZMod p) (L : ℕ) : Prop where
  size : n+1=2*p
  sym : ∀ i, f (-i)= -f i
  base : f 0=0
  shape : Shape q S f a
  width : ∀ z, (fiber q z).card=L
  sums : ∀ t, ∃ x ∈ S, ∃ y ∈ S, x+y=t

omit [NeZero n] [NeZero p] [NeZero M] in
theorem bill (q : ZMod M →+ Labels n p) (S : Finset (ZMod M)) (I : Finset (ZMod n)) :
    (select q S I).card=∑ i ∈ I, weight q S i := by
  exact (sum_card_fiberwise_eq_card_filter S I (fun x => (q x).1)).symm

omit [NeZero p] [NeZero M] in
theorem full_bill (q : ZMod M →+ Labels n p) (S : Finset (ZMod M)) :
    (∑ i, weight q S i) = S.card := by rw [← bill];simp [select]

omit [NeZero n] [NeZero p] in
theorem uniform (q : ZMod M →+ Labels n p) (sur : Function.Surjective q)
    (ord : M=n*(2*p)*L) [NeZero n] [NeZero p] (z : Labels n p) :
    (fiber q z).card=L := by
  have same (u v : Labels n p) : (fiber q u).card ≤ (fiber q v).card := by
    obtain ⟨b,hb⟩ := sur (v-u)
    refine card_le_card_of_injOn (·+b) ?_ (fun _ _ _ _ h => add_right_cancel h)
    intro x hx
    exact mem_filter.mpr ⟨mem_univ _,by
      rw [map_add,(mem_filter.mp hx).2,hb,add_sub_cancel]⟩
  have t : M=n*(2*p)*(fiber q z).card := by
    have e : (univ : Finset (ZMod M)).card = ∑ u : Labels n p, (fiber q u).card :=
      card_eq_sum_card_fiberwise (f:=q) (fun _ _ => mem_univ _)
    rw [sum_congr rfl (fun u _ => le_antisymm (same u z) (same z u)),
      sum_const,smul_eq_mul,card_univ,card_univ,Fintype.card_prod,
      ZMod.card,ZMod.card,ZMod.card] at e
    exact e
  exact Nat.eq_of_mul_eq_mul_left (by have := NeZero.pos n;have := NeZero.pos p;positivity)
    (t.symm.trans ord)

omit [NeZero p] [NeZero n] in
theorem fiber_cost (w : ∀ z, (fiber q z).card=L) (U : Finset (Labels n p))
    (B : Finset (ZMod M)) (h : ∀ y, q y ∈ U → y ∈ B) :
    U.card*L ≤ B.card := by
  have inc : univ.filter (fun y => q y ∈ U) ⊆ B :=
    fun y hy => h _ (mem_filter.mp hy).2
  have t := card_le_card inc
  rw [← sum_card_fiberwise_eq_card_filter] at t
  change (∑ z ∈ U,(fiber q z).card) ≤ B.card at t
  simpa only [w,sum_const,smul_eq_mul] using t

-- The doubling is the one used by the previous parity construction.

variable {w : ℕ}

theorem even_inj : Function.Injective (dbl w) := by
  intro a b h
  obtain ⟨i,rfl⟩ := ZMod.intCast_surjective a
  obtain ⟨j,rfl⟩ := ZMod.intCast_surjective b
  rw [dbl_int,dbl_int,← Int.cast_ofNat (R:=ZMod (2*w)) (n:=2),
    ← Int.cast_mul,← Int.cast_mul,ZMod.intCast_eq_intCast_iff_dvd_sub] at h
  rw [ZMod.intCast_eq_intCast_iff_dvd_sub]
  rw [← mul_sub,Nat.cast_mul,Nat.cast_ofNat] at h
  exact (mul_dvd_mul_iff_left (by norm_num : (2:ℤ) ≠ 0)).mp h


theorem even_ne_odd (a b : ZMod w) : dbl w a ≠ dbl w b+1 := by
  intro he
  obtain ⟨i,rfl⟩ := ZMod.intCast_surjective a
  obtain ⟨j,rfl⟩ := ZMod.intCast_surjective b
  rw [dbl_int,dbl_int] at he
  let p := ZMod.castHom (dvd_mul_right 2 w) (ZMod 2)
  have h := congrArg p he
  rw [map_mul,map_add,map_mul,map_one,map_ofNat,show (2:ZMod 2)=0 by decide,
      zero_mul,zero_mul,zero_add] at h
  exact zero_ne_one h


namespace Model

omit [NeZero n] [NeZero p] in
theorem split_sum (h : Model q S f a L)
    {x : ZMod M} {s : ZMod n} {v : ZMod (2*p)} (hs : s≠0) (he : q x=(s,v)) :
    ∃ i j, i≠0 ∧ i+j=s ∧ x ∈ plus (piece q S i) (piece q S j) ∧
    ((j≠0 ∧ v=dbl p (f i+f j)) ∨
     (j=0 ∧ (v=dbl p (f s+a) ∨ v=dbl p (f s-a) ∨ x ∈ piece q S s ∧ v=dbl p (f s) ∨
        ∃ z, v=dbl p z+1))) := by
  obtain ⟨u,hu,t,ht,g⟩ := h.sums x
  have d : ∃ u ∈ S, ∃ t ∈ S, u+t=x ∧ (q u).1≠0 := by
    by_cases b : (q u).1=0
    · refine ⟨t,ht,u,hu,(add_comm _ _).trans g,?_⟩
      intro e
      rw [← g,map_add] at he
      have k := congrArg Prod.fst he
      simp only [Prod.fst_add,b,e,zero_add] at k
      exact hs k.symm
    exact ⟨u,hu,t,ht,g,b⟩
  obtain ⟨y,hy,b,hb,eq,ne⟩ := d
  have e : q y+q b=(s,v) := by rw [← map_add,eq,he]
  have r : (q y).1+(q b).1=s := congrArg Prod.fst e
  have w : (q y).2+(q b).2=v := congrArg Prod.snd e
  have y' := h.shape y hy
  rw [ite_eq_right ne] at y'
  have b' := h.shape b hb
  refine ⟨(q y).1,(q b).1,ne,r,?_,?_⟩
  · rw [← eq]
    exact add_mem (mem_filter.mpr ⟨hy,rfl⟩) (mem_filter.mpr ⟨hb,rfl⟩)
  rw [y'] at w
  split at b'
  · rename_i zero
    rw [zero,add_zero] at r
    rw [r] at w
    refine .inr ⟨zero,?_⟩
    rcases b' with ep|en|e0|⟨z,k⟩
    · exact .inl (by rw [← w,ep,map_add])
    · exact .inr (.inl (by rw [← w,en,← map_add,sub_eq_add_neg]))
    · rw [e0,add_zero] at eq
      rw [e0,map_zero,Prod.snd_zero,add_zero] at w
      exact .inr (.inr (.inl ⟨by rw [← eq];exact mem_filter.mpr ⟨hy,r⟩,w.symm⟩))
    exact .inr (.inr (.inr ⟨f s+z,by rw [← w,k,← add_assoc,map_add]⟩))
  rename_i hn
  exact .inl ⟨hn,by rw [← w,b',map_add]⟩

omit [NeZero n] [NeZero p] in
theorem even (h : Model q S f a L) {x : ZMod M} {s : ZMod n} {z : ZMod p}
    (hs : s≠0) (he : q x=(s,dbl p z)) :
    z=f s+a ∨ z=f s-a ∨ (z=f s ∧ x ∈ piece q S s) ∨
      ∃ i j, i≠0 ∧ j≠0 ∧ i+j=s ∧ z=f i+f j ∧ x ∈ plus (piece q S i) (piece q S j) := by
  obtain ⟨i,j,hi,g,r,b⟩ := h.split_sum hs he
  rcases b with ⟨hj,u⟩|⟨_,u|u|⟨m,u⟩|⟨t,u⟩⟩
  · exact .inr (.inr (.inr ⟨i,j,hi,hj,g,even_inj u,r⟩))
  · exact .inl (even_inj u)
  · exact .inr (.inl (even_inj u))
  · exact .inr (.inr (.inl ⟨even_inj u,m⟩))
  exact False.elim (even_ne_odd _ _ u)

omit [NeZero n] in
theorem mixed (h : Model q S f a L) {s : ZMod n} (hs : s≠0) :
    p*L ≤ weight q S s*weight q S 0 := by
  let g (z : ZMod p) : Labels n p := (s,dbl p z+1)
  have inj : Function.Injective g :=
    fun _ _ e => even_inj (add_right_cancel (Prod.mk.inj e).2)
  have t : (univ.image g).card=p := by rw [card_image_of_injective _ inj,card_univ,ZMod.card]
  conv_lhs => rw [← t]
  refine (fiber_cost h.width _ (plus (piece q S s) (piece q S 0)) ?_).trans (cross _ _)
  intro x hx
  obtain ⟨z,_,e⟩ := mem_image.mp hx
  obtain ⟨i,j,_,r,b,⟨_,k⟩|⟨j0,_⟩⟩ := h.split_sum hs (show q x=(s,dbl p z+1) from e.symm)
  · exact False.elim (even_ne_odd _ _ k.symm)
  rw [j0,add_zero] at r
  rwa [← r,← j0]

end Model
end Column
