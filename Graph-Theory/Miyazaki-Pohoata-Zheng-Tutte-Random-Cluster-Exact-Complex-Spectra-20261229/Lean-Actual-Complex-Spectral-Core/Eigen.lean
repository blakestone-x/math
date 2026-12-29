import Projective
namespace Tutte
open Matrix Complex

def smulPt (a:ℂ) (p:Pt):Pt:=(a*p.1,a*p.2)
def addPt (p q:Pt):Pt:=(p.1+q.1,p.2+q.2)

theorem action_smul (M:M2) (a:ℂ) (p:Pt):
    action M (smulPt a p)=smulPt a (action M p) := by
  apply Prod.ext <;> simp [action,smulPt] <;> ring

theorem action_add (M:M2) (p q:Pt):
    action M (addPt p q)=addPt (action M p) (action M q) := by
  apply Prod.ext <;> simp [action,addPt] <;> ring

theorem action_mul (M N:M2) (p:Pt):
    action (M*N) p=action M (action N p) := by
  apply Prod.ext <;> simp [action,mul_apply,Fin.sum_univ_two] <;> ring

theorem action_one (p:Pt):action 1 p=p := by
  apply Prod.ext <;> simp [action]

theorem root_eigenvector (M:M2) (a:ℂ) (h:a^2-M.trace*a+M.det=0):
    ∃ p:Pt,NZ p ∧ action M p=smulPt a p := by
  rw [trace_fin_two,det_fin_two] at h
  by_cases hb:M 0 1=0
  · by_cases hc:M 1 0=0
    · have he:(a-M 0 0)*(a-M 1 1)=0:=by rw [hb,hc] at h; linear_combination h
      rcases mul_eq_zero.mp he with h1|h2
      · have h1':a=M 0 0:=sub_eq_zero.mp h1
        refine ⟨(1,0),Or.inl one_ne_zero,?_⟩
        apply Prod.ext <;> simp [action,smulPt,hb,hc,h1']
      · have h2':a=M 1 1:=sub_eq_zero.mp h2
        refine ⟨(0,1),Or.inr one_ne_zero,?_⟩
        apply Prod.ext <;> simp [action,smulPt,hb,hc,h2']
    · refine ⟨(a-M 1 1,M 1 0),Or.inr hc,?_⟩
      apply Prod.ext
      · simp [action,smulPt]
        linear_combination -h
      · simp [action,smulPt]; ring
  · refine ⟨(M 0 1,a-M 0 0),Or.inl hb,?_⟩
    apply Prod.ext
    · simp [action,smulPt]; ring
    · simp [action,smulPt]
      linear_combination -h

theorem scalar_nonzero_of_same_line (p q:Pt) (hp:NZ p) (hq:NZ q) (h:cross p q=0):
    ∃ c:ℂ,c≠0 ∧ q=smulPt c p := by
  rcases hp with hp|hp
  · let c:=q.1/p.1
    have he:c*p.1=q.1:=div_mul_cancel₀ _ hp
    have h2:c*p.2=q.2:=by
      apply mul_right_cancel₀ hp
      unfold cross at h
      calc
        c*p.2*p.1=c*p.1*p.2:=by ring
        _=q.1*p.2:=by rw [he]
        _=q.2*p.1:=by linear_combination -h
    have hc:c≠0:=by
      intro h
      rw [h,zero_mul] at he h2
      exact hq.elim (fun h=>h he.symm) (fun h=>h h2.symm)
    exact ⟨c,hc,Prod.ext he.symm h2.symm⟩
  · let c:=q.2/p.2
    have he:c*p.2=q.2:=div_mul_cancel₀ _ hp
    have h1:c*p.1=q.1:=by
      apply mul_right_cancel₀ hp
      unfold cross at h
      calc
        c*p.1*p.2=c*p.2*p.1:=by ring
        _=q.2*p.1:=by rw [he]
        _=q.1*p.2:=by linear_combination h
    have hc:c≠0:=by
      intro h
      rw [h,zero_mul] at he h1
      exact hq.elim (fun h=>h h1.symm) (fun h=>h he.symm)
    exact ⟨c,hc,Prod.ext h1.symm he.symm⟩

theorem distinct_eigenlines (M:M2) (a b:ℂ) (hab:a≠b) (p q:Pt) (hp:NZ p) (hq:NZ q)
    (hMp:action M p=smulPt a p) (hMq:action M q=smulPt b q):cross p q≠0 := by
  intro he
  obtain ⟨c,hc,rfl⟩:=scalar_nonzero_of_same_line p q hp hq he
  rw [action_smul,hMp] at hMq
  have h1:=congrArg Prod.fst hMq
  have h2:=congrArg Prod.snd hMq
  simp [smulPt] at h1 h2
  rcases hp with hp|hp
  · apply hab
    have hh:(c*p.1)*(a-b)=0:=by linear_combination h1
    exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left (mul_ne_zero hc hp))
  · apply hab
    have hh:(c*p.2)*(a-b)=0:=by linear_combination h2
    exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left (mul_ne_zero hc hp))

theorem lox_eigenbasis (M:M2) (h:Lox M):
    ∃ a b:ℂ,∃ p q:Pt, a≠0 ∧ b≠0 ∧ normSq b<normSq a ∧ NZ p ∧ NZ q ∧
      cross p q≠0 ∧ action M p=smulPt a p ∧ action M q=smulPt b q := by
  obtain ⟨a,b,ht,hd,ha,hb,hne⟩:=h
  have ha':a^2-M.trace*a+M.det=0:=by rw [←ht,←hd]; ring
  have hb':b^2-M.trace*b+M.det=0:=by rw [←ht,←hd]; ring
  obtain ⟨p,hp,hMp⟩:=root_eigenvector M a ha'
  obtain ⟨q,hq,hMq⟩:=root_eigenvector M b hb'
  have hab:a≠b:=fun he=>hne (by rw [he])
  have hcross:=distinct_eigenlines M a b hab p q hp hq hMp hMq
  rcases lt_or_gt_of_ne hne with hlt|hgt
  · exact ⟨b,a,q,p,hb,ha,hlt,hq,hp,by rw [cross_swap]; exact neg_ne_zero.mpr hcross,hMq,hMp⟩
  · exact ⟨a,b,p,q,ha,hb,hgt,hp,hq,hcross,hMp,hMq⟩

theorem eigen_power (M:M2) (a:ℂ) (p:Pt) (h:action M p=smulPt a p) (j:ℕ):
    action (M^j) p=smulPt (a^j) p := by
  induction j with
  | zero=>rw [pow_zero,pow_zero,action_one]; apply Prod.ext <;> simp [smulPt]
  | succ j ih =>
    rw [pow_succ,action_mul,h,action_smul,ih,pow_succ]
    apply Prod.ext <;> simp [smulPt] <;> ring

theorem eigenchart_action (M:M2) (a b:ℂ) (p q:Pt) (hp:action M p=smulPt a p)
    (hq:action M q=smulPt b q) (z:ℂ) (j:ℕ) (ha:a≠0) :
    action (M^j) (addPt p (smulPt z q)) =
      smulPt (a^j) (addPt p (smulPt ((b/a)^j*z) q)) := by
  rw [action_add,action_smul,eigen_power M a p hp j,eigen_power M b q hq j]
  apply Prod.ext <;> simp [smulPt,addPt,div_pow] <;> field_simp [pow_ne_zero j ha]

end Tutte

#print axioms Tutte.smulPt
#print axioms Tutte.addPt
#print axioms Tutte.action_smul
#print axioms Tutte.action_add
#print axioms Tutte.action_mul
#print axioms Tutte.action_one
#print axioms Tutte.root_eigenvector
#print axioms Tutte.scalar_nonzero_of_same_line
#print axioms Tutte.distinct_eigenlines
#print axioms Tutte.lox_eigenbasis
#print axioms Tutte.eigen_power
#print axioms Tutte.eigenchart_action
