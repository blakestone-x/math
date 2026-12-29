import SizeSource
namespace Roommates
open scoped BigOperators
variable {V : Type*} {c : ℕ} [Fintype V] {G : Instance V c}

def Perfect (G : Instance V c) (p : V→Fin c) : Prop :=
  ∀ v,p (G.nbr v (p v))=(p v).rev

omit [Fintype V] in theorem stable_rank (m : V→Option (Fin c)) (hm : Stable G m) :
    ∃ p : V→Fin c, Perfect G p ∧ (∀ v,m v=some (p v)) ∧
      ∀ v r,¬(r<p v ∧ r.rev<p (G.nbr v r)) := by
  classical
  choose p hp using stable_perfect G m hm
  refine ⟨p,?_,hp,?_⟩
  · intro v
    exact Option.some.inj ((hp _).symm.trans (hm.1 v _ (hp v)))
  · intro v r hh
    exact (hm.2 v r) ⟨Or.inr ⟨p v,hp v,hh.1⟩,Or.inr ⟨p _,hp _,hh.2⟩⟩

def partnerEquiv (p : V→Fin c) (hp : Perfect G p) : V≃V :=
  ⟨fun v=>G.nbr v (p v),fun v=>G.nbr v (p v),
    fun v=>by dsimp; rw [hp,G.back],fun v=>by dsimp; rw [hp,G.back]⟩

def portEquiv (G : Instance V c) : (V×Fin c)≃(V×Fin c) :=
  ⟨fun a=>(G.nbr a.1 a.2,a.2.rev),fun a=>(G.nbr a.1 a.2,a.2.rev),
    fun a=>by simp [G.back,Fin.rev_rev],fun a=>by simp [G.back,Fin.rev_rev]⟩

theorem rank_sum (p : V→Fin c) (hp : Perfect G p) :
    2*(∑ v:V,(p v).val)=Fintype.card V*(c-1) := by
  have hlocal : ∀ v,(p v).val+(p (partnerEquiv p hp v)).val=c-1 := by
    intro v
    change (p v).val+(p (G.nbr v (p v))).val=c-1
    rw [hp,Fin.val_rev]
    have h:=(p v).isLt
    omega
  have hsum : (∑ v:V,((p v).val+(p (partnerEquiv p hp v)).val))=
      ∑ _v:V,(c-1) := by apply Finset.sum_congr rfl; intro v _; exact hlocal v
  rw [Finset.sum_add_distrib,Equiv.sum_comp (partnerEquiv p hp) (fun v=>(p v).val)] at hsum
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul] at hsum
  rw [two_mul]
  exact hsum

def desire (p : V→Fin c) (a : V×Fin c) : ℕ := if a.2<p a.1 then 1 else 0

def unmatchedPort (p : V→Fin c) (a : V×Fin c) : ℕ := if a.2≠p a.1 then 1 else 0

theorem desire_sum (p : V→Fin c) : ∑ a,desire p a=∑ v,(p v).val := by
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro v _
  have h : (Finset.Iio (p v)).card=(p v).val := Fin.card_Iio _
  have he : Finset.Iio (p v)=Finset.univ.filter (fun r=>r<p v) := by ext r; simp
  rw [←h,he]
  rw [Finset.card_filter]
  rfl

theorem unmatched_sum (p : V→Fin c) : ∑ a,unmatchedPort p a=Fintype.card V*(c-1) := by
  rw [Fintype.sum_prod_type]
  have h : ∀ v, (∑ r:Fin c,unmatchedPort p (v,r))=c-1 := by
    intro v
    have he : (Finset.univ.erase (p v)).card=c-1 := by simp
    have hh : Finset.univ.erase (p v)=Finset.univ.filter (fun r=>r≠p v) := by ext r; simp
    rw [←he,hh,Finset.card_filter]
    rfl
  simp_rw [h]
  simp

theorem pointwise_saturation (p : V→Fin c) (hp : Perfect G p)
    (hs : ∀ v r,¬(r<p v ∧ r.rev<p (G.nbr v r))) :
    ∀ v r, (if r<p v then (1:ℕ) else 0)+(if r.rev<p (G.nbr v r) then 1 else 0)=
      (if r≠p v then 1 else 0) := by
  have hle : ∀ a,desire p a+desire p (portEquiv G a)≤unmatchedPort p a := by
    intro a
    obtain ⟨v,r⟩:=a
    by_cases he : r=p v
    · subst r
      have h:=hp v
      simp [desire,unmatchedPort,portEquiv,h]
    · have hh:=hs v r
      change (if r<p v then (1:ℕ) else 0)+(if r.rev<p (G.nbr v r) then 1 else 0)≤(if r≠p v then 1 else 0)
      split_ifs <;> omega
  have hsum : (∑ a:V×Fin c,(desire p a+desire p (portEquiv G a)))=∑ a,unmatchedPort p a := by
    rw [Finset.sum_add_distrib,Equiv.sum_comp (portEquiv G) (desire p),desire_sum,unmatched_sum]
    have h:=rank_sum p hp
    omega
  intro v r
  let a : V×Fin c:=(v,r)
  have hh : desire p a+desire p (portEquiv G a)=unmatchedPort p a := by
    apply le_antisymm (hle a)
    by_contra! hl
    have hlt : (∑ a:V×Fin c,(desire p a+desire p (portEquiv G a)))<∑ a,unmatchedPort p a :=
      Finset.sum_lt_sum (fun a _=>hle a) ⟨a,Finset.mem_univ _,hl⟩
    omega
  exact hh

end Roommates
#print axioms Roommates.Perfect
#print axioms Roommates.stable_rank
#print axioms Roommates.partnerEquiv
#print axioms Roommates.portEquiv
#print axioms Roommates.rank_sum
#print axioms Roommates.desire
#print axioms Roommates.unmatchedPort
#print axioms Roommates.desire_sum
#print axioms Roommates.unmatched_sum
#print axioms Roommates.pointwise_saturation
