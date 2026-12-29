import MarkedAlgebra
import FullCoverage
namespace Tutte
open Complex Matrix

abbrev Pt:=ℂ × ℂ
def cross (p q:Pt):ℂ:=p.1*q.2-p.2*q.1

def action (M:M2) (p:Pt):Pt:=(M 0 0*p.1+M 0 1*p.2,M 1 0*p.1+M 1 1*p.2)

def NZ (p:Pt):Prop:=p.1≠0 ∨ p.2≠0
def Fixed (M:M2) (p:Pt):Prop:=cross p (action M p)=0

theorem cross_swap (p q:Pt):cross p q= -cross q p := by simp [cross]; ring

theorem cross_action (M:M2) (p q:Pt):cross (action M p) (action M q)=M.det*cross p q := by
  rw [det_fin_two]
  simp [action,cross]
  ring

theorem trace_cross (M:M2) (p q:Pt):
    cross p (action M q)+cross (action M p) q=M.trace*cross p q := by
  rw [trace_fin_two]
  simp [action,cross]
  ring

theorem action_NZ (M:M2) (hd:M.det≠0) (p:Pt) (hp:NZ p):NZ (action M p) := by
  by_contra! hn
  unfold NZ at hn hp
  push Not at hn
  obtain ⟨h1,h2⟩:=hn
  rcases hp with hp|hp
  · have h:=cross_action M p (0,1)
    simp [cross,h1,h2] at h
    exact h.elim hd hp
  · have h:=cross_action M p (1,0)
    simp [cross,h1,h2] at h
    exact h.elim hd hp

theorem cross_trans {p q r:Pt} (hq:NZ q) (h1:cross p q=0) (h2:cross q r=0):cross p r=0 := by
  unfold cross at h1 h2 ⊢
  rcases hq with h|h
  · apply mul_left_cancel₀ h
    linear_combination r.1*h1+p.1*h2
  · apply mul_left_cancel₀ h
    linear_combination r.2*h1+p.2*h2

theorem no_swap_of_trace (M:M2) (ht:M.trace≠0) (p q:Pt) (hpq:cross p q≠0)
    (h1:cross (action M p) q=0) (h2:cross p (action M q)=0):False := by
  have h:=trace_cross M p q
  rw [h1,h2,zero_add] at h
  exact mul_ne_zero ht hpq h.symm

theorem mover_shortcut (M:M2) (hd:M.det≠0) (ht:M.trace≠0)
    (p q:Pt) (hp:NZ p) (hq:NZ q) (hpq:cross p q≠0) (hmove:cross p (action M p)≠0):
    (cross p (action M p)≠0 ∧ cross q (action M p)≠0) ∨
      (cross p (action M (action M p))≠0 ∧ cross q (action M (action M p))≠0) := by
  by_cases h:cross q (action M p)=0
  · right
    have hnp:=action_NZ M hd p hp
    have hnp2:=action_NZ M hd (action M p) hnp
    have hcross:cross (action M p) (action M (action M p))≠0:=by
      rw [cross_action]
      exact mul_ne_zero hd hmove
    constructor
    · intro he
      have hA:cross (action M q) (action M (action M p))=0:=by rw [cross_action,h,mul_zero]
      have hB:cross (action M (action M p)) p=0:=by rw [cross_swap,he,neg_zero]
      have hs:=cross_trans hnp2 hA hB
      exact no_swap_of_trace M ht p q hpq (by rw [cross_swap,h,neg_zero]) (by rw [cross_swap,hs,neg_zero])
    · intro he
      have hA:cross (action M p) q=0:=by rw [cross_swap,h,neg_zero]
      exact hcross (cross_trans hq hA he)
  · exact Or.inl ⟨hmove,h⟩

theorem S_fixed_polynomial (x:ℂ) (p:Pt):
    Fixed (S x) p ↔ p.1*((x-1)*p.2-p.1)=0 := by
  unfold Fixed
  simp [-mul_eq_zero,cross,action,S]
  constructor <;> intro h <;> linear_combination -h

theorem P_fixed_polynomial (s y:ℂ) (p:Pt):
    Fixed (P s y) p ↔ p.2*(p.2-(y-1)*p.1)=0 := by
  unfold Fixed
  simp [-mul_eq_zero,cross,action,P]
  constructor <;> intro h <;> linear_combination -h

theorem R_fixed_polynomial (y:ℂ) (p:Pt):
    Fixed (R y) p ↔ p.1*(p.1+p.2)=0 := by
  unfold Fixed
  simp [-mul_eq_zero,cross,action,R]
  constructor <;> intro h <;> linear_combination h

theorem SP_no_common (x s y:ℂ) (hQ:(x-1)*(y-1)≠1) (p:Pt) (hp:NZ p):
    ¬(Fixed (S x) p ∧ Fixed (P s y) p) := by
  rintro ⟨hS,hP⟩
  rw [S_fixed_polynomial] at hS
  rw [P_fixed_polynomial] at hP
  by_cases h1:p.1=0
  · have h2:p.2≠0:=hp.resolve_left (by simp [h1])
    simp [h1] at hP
    exact h2 hP
  · have h2:p.2≠0:=by
      intro he
      simp [he] at hS
      exact h1 hS
    have hS':(x-1)*p.2=p.1:=sub_eq_zero.mp ((mul_eq_zero.mp hS).resolve_left h1)
    have hP':p.2=(y-1)*p.1:=sub_eq_zero.mp ((mul_eq_zero.mp hP).resolve_left h2)
    apply hQ
    apply mul_right_cancel₀ h1
    calc
      (x-1)*(y-1)*p.1=(x-1)*p.2:=by rw [hP']; ring
      _=1*p.1:=by simp [hS']

theorem RP_no_common (s y:ℂ) (hy:y≠0) (p:Pt) (hp:NZ p):
    ¬(Fixed (R y) p ∧ Fixed (P s y) p) := by
  rintro ⟨hR,hP⟩
  rw [R_fixed_polynomial] at hR
  rw [P_fixed_polynomial] at hP
  by_cases h1:p.1=0
  · have h2:p.2≠0:=hp.resolve_left (by simp [h1])
    simp [h1] at hP
    exact h2 hP
  · have hR':p.1+p.2=0:=(mul_eq_zero.mp hR).resolve_left h1
    have h2:p.2≠0:=by intro h; rw [h,add_zero] at hR'; exact h1 hR'
    have hP':p.2=(y-1)*p.1:=sub_eq_zero.mp ((mul_eq_zero.mp hP).resolve_left h2)
    have hprod:y*p.1=0:=by linear_combination hR'-hP'
    exact mul_ne_zero hy h1 hprod

theorem initial_nonfixed_S (x y:ℂ) (hx:x≠0) (hQ:(x-1)*(y-1)≠1):
    ¬Fixed (S x) (x^3,x^2+x+y) := by
  rw [S_fixed_polynomial]
  intro h
  have he:= (mul_eq_zero.mp h).resolve_left (pow_ne_zero _ hx)
  apply hQ
  linear_combination he

theorem all_spectral_readout (x y:ℂ) (hE:¬Exceptional x y):
    (∃ M:M2,Allowed x y M ∧ Lox M) ∧
    (∃ k:ℕ,3≤k ∧ geom x k≠0 ∧ geom x k+y-1≠0 ∧
      Function.Injective (readout (geom x k) y)) := by
  constructor
  · exact all_nonexceptional_spectral x y hE
  · obtain ⟨k,hk,hs,ht⟩:=readout_exists x y (by
      rintro ⟨hx|hx,hy⟩
      · subst x; subst y; apply hE; left; norm_num
      · exact hE (Or.inr (Or.inl ⟨hx,Or.inr hy⟩)))
    exact ⟨k,hk,hs,ht,readout_injective _ _ hs ht⟩

end Tutte

#print axioms Tutte.Pt
#print axioms Tutte.cross
#print axioms Tutte.action
#print axioms Tutte.NZ
#print axioms Tutte.Fixed
#print axioms Tutte.cross_swap
#print axioms Tutte.cross_action
#print axioms Tutte.trace_cross
#print axioms Tutte.action_NZ
#print axioms Tutte.cross_trans
#print axioms Tutte.no_swap_of_trace
#print axioms Tutte.mover_shortcut
#print axioms Tutte.S_fixed_polynomial
#print axioms Tutte.P_fixed_polynomial
#print axioms Tutte.R_fixed_polynomial
#print axioms Tutte.SP_no_common
#print axioms Tutte.RP_no_common
#print axioms Tutte.initial_nonfixed_S
#print axioms Tutte.all_spectral_readout
