import H77Core
namespace CameronH77
open Letter Finset
theorem pair_word {K:Type*} [Ring K] (w:List Letter) (x:K):
    eval (transPerm K) (Equiv.refl K) w x=x+(exponent w:ℤ) := by
  induction w generalizing x with
  | nil=>simp [eval,exponent]
  | cons l w ih=>
    cases l with
    | A =>
      change eval (transPerm K) (Equiv.refl K) w (x+1)=x+((exponent w+1:ℤ):K)
      rw [ih];push_cast;abel
    | Ai =>
      change eval (transPerm K) (Equiv.refl K) w (x-1)=x+((exponent w-1:ℤ):K)
      rw [ih];push_cast;abel
    | B => exact ih x
    | Bi => exact ih x
theorem pair_witness (n:ℕ) (h:Odd n) (x:ZMod 2):
    eval (transPerm (ZMod 2)) (Equiv.refl _) (List.replicate n A++[B]) x≠x := by
  rw [pair_word]
  have he:exponent (List.replicate n A++[B])=(n:ℤ):=by
    clear h
    induction n with
    | zero=>rfl
    | succ n ih=>rw [List.replicate_succ,List.cons_append,exponent,ih];push_cast;ring
  rw [he,Int.cast_natCast]
  have hne:(n:ZMod 2)≠0:=by
    intro H
    have H':2∣n:=(ZMod.natCast_eq_zero_iff _ _).mp H
    obtain ⟨u,hu⟩:=h
    obtain ⟨v,hv⟩:=H'
    omega
  exact fun H=>hne (add_left_cancel (H.trans (add_zero x).symm))
theorem triple_witness (n:ℕ) (x:ZMod 3):
    eval (Equiv.refl (ZMod 3)) (transPerm _) (List.replicate n A++[B]) x≠x := by
  rw [eval_append,eval_repeat_A]
  change eval (Equiv.refl (ZMod 3)) (transPerm _) [B] (((1:Equiv.Perm (ZMod 3))^n) x)≠x
  rw [one_pow]
  change x+1≠x
  exact fun H=>one_ne_zero (add_left_cancel (H.trans (add_zero x).symm))
variable {ι:Type*} (p:ι→ℕ)
abbrev Ω (u v:ℕ):= (Σ i:ι,ZMod (p i))⊕((Fin (u+1)×ZMod 2)⊕(Fin v×ZMod 3))
variable (c:∀ i,(ZMod (p i))ˣ) [∀ i,Fact (p i).Prime]
def permA (u v:ℕ):Equiv.Perm (Ω p u v):=
  Equiv.sumCongr (Equiv.sigmaCongrRight (fun i=>multPerm (c i)))
    (Equiv.sumCongr (Equiv.prodCongr (Equiv.refl _) (transPerm _)) (Equiv.refl _))
def permB (u v:ℕ):Equiv.Perm (Ω p u v):=
  Equiv.sumCongr (Equiv.sigmaCongrRight (fun i=>transPerm (ZMod (p i))))
    (Equiv.sumCongr (Equiv.refl _) (Equiv.prodCongr (Equiv.refl _) (transPerm _)))
theorem eval_line (u v:ℕ) (w:List Letter) (i:ι) (x:ZMod (p i)):
    eval (permA p c u v) (permB p u v) w (Sum.inl ⟨i,x⟩)=
      Sum.inl ⟨i,eval (multPerm (c i)) (transPerm _) w x⟩ := by
  induction w generalizing x with
  | nil=>rfl
  | cons l w ih=>cases l <;> exact ih _
theorem eval_pair (u v:ℕ) (w:List Letter) (j:Fin (u+1)) (x:ZMod 2):
    eval (permA p c u v) (permB p u v) w (Sum.inr (Sum.inl (j,x)))=
      Sum.inr (Sum.inl (j,eval (transPerm _) (Equiv.refl _) w x)) := by
  induction w generalizing x with
  | nil=>rfl
  | cons l w ih=>cases l <;> exact ih _
theorem eval_triple (u v:ℕ) (w:List Letter) (j:Fin v) (x:ZMod 3):
    eval (permA p c u v) (permB p u v) w (Sum.inr (Sum.inr (j,x)))=
      Sum.inr (Sum.inr (j,eval (Equiv.refl _) (transPerm _) w x)) := by
  induction w generalizing x with
  | nil=>rfl
  | cons l w ih=>cases l <;> exact ih _
theorem derangement_line (u v:ℕ) (w:List Letter)
    (hw:Derangement (permA p c u v) (permB p u v) w) (i:ι) :
    Derangement (multPerm (c i)) (transPerm _) w := by
  intro x hx
  apply hw (Sum.inl ⟨i,x⟩)
  rw [eval_line,hx]
theorem derangement_exp_ne_zero (u v:ℕ) (w:List Letter)
    (hw:Derangement (permA p c u v) (permB p u v) w) :
    exponent w≠0 := by
  intro he
  apply hw (Sum.inr (Sum.inl (0,0)))
  rw [eval_pair,pair_word,he]
  simp
theorem derangement_exp_odd (u v:ℕ) (w:List Letter)
    (hw:Derangement (permA p c u v) (permB p u v) w) :
    ¬(2:ℤ)∣exponent w := by
  intro hd
  apply hw (Sum.inr (Sum.inl (0,0)))
  rw [eval_pair,pair_word]
  have he:(exponent w:ZMod 2)=0:=(ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr hd
  simp [he]
theorem derangement_countB_pos [Nonempty ι] (u v:ℕ) (w:List Letter)
    (hw:Derangement (permA p c u v) (permB p u v) w) :
    0<countB w := by
  by_contra! h
  have hz:countB w=0:=by omega
  let i:ι:=Classical.choice inferInstance
  exact (derangement_line p c u v w hw i 0) (no_B_fixes_zero (c i) w hz)
theorem composite_witness (u v L:ℕ) (hodd:Odd L) (hpow:∀ i,c i^L=1) :
    Derangement (permA p c u v) (permB p u v) (List.replicate L A++[B]) := by
  intro z hz
  rcases z with ⟨i,x⟩|⟨j,x⟩|⟨j,x⟩
  · rw [eval_line,line_witness (hpow i)] at hz
    have H:x+1=x:=eq_of_heq (Sigma.mk.inj_iff.mp (Sum.inl.inj hz)).2
    exact one_ne_zero (add_left_cancel (H.trans (add_zero x).symm))
  · rw [eval_pair] at hz
    have H:=congrArg Prod.snd (Sum.inl.inj (Sum.inr.inj hz))
    exact pair_witness L hodd x H
  · rw [eval_triple] at hz
    have H:=congrArg Prod.snd (Sum.inr.inj (Sum.inr.inj hz))
    exact triple_witness L x H
theorem no_singleton_orbits (u v:ℕ) (z:Ω p u v):
    permA p c u v z≠z∨permB p u v z≠z := by
  rcases z with ⟨i,x⟩|⟨j,x⟩|⟨j,x⟩
  · right
    intro h
    change Sum.inl (⟨i,x+1⟩:Σ i:ι,ZMod (p i))=Sum.inl ⟨i,x⟩ at h
    have H:x+1=x:=eq_of_heq (Sigma.mk.inj_iff.mp (Sum.inl.inj h)).2
    exact one_ne_zero (add_left_cancel (H.trans (add_zero x).symm))
  · left
    intro h
    change Sum.inr (Sum.inl (j,x+1))=Sum.inr (Sum.inl (j,x)) at h
    have H:=congrArg Prod.snd (Sum.inl.inj (Sum.inr.inj h))
    exact one_ne_zero (add_left_cancel (H.trans (add_zero x).symm))
  · right
    intro h
    change Sum.inr (Sum.inr (j,x+1))=Sum.inr (Sum.inr (j,x)) at h
    have H:=congrArg Prod.snd (Sum.inr.inj (Sum.inr.inj h))
    exact one_ne_zero (add_left_cancel (H.trans (add_zero x).symm))
end CameronH77

#print axioms CameronH77.pair_word
#print axioms CameronH77.pair_witness
#print axioms CameronH77.triple_witness
#print axioms CameronH77.Ω
#print axioms CameronH77.permA
#print axioms CameronH77.permB
#print axioms CameronH77.eval_line
#print axioms CameronH77.eval_pair
#print axioms CameronH77.eval_triple
#print axioms CameronH77.derangement_line
#print axioms CameronH77.derangement_exp_ne_zero
#print axioms CameronH77.derangement_exp_odd
#print axioms CameronH77.derangement_countB_pos
#print axioms CameronH77.composite_witness
#print axioms CameronH77.no_singleton_orbits
