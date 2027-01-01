import Untagged
import Mathlib.Data.Fintype.Prod
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Cameron
open Equiv
def cycle3 : Equiv.Perm (Fin 3) := Equiv.swap 0 1 * Equiv.swap 1 2
theorem cycle3_nontrivial : cycle3≠1 := by decide +kernel
theorem cycle3_square_ne_one : cycle3*cycle3≠1 := by decide +kernel
theorem cycle3_square_ne_self : cycle3*cycle3≠cycle3 := by decide +kernel
variable {E : Type*} [DecidableEq E]
abbrev Marker (n:ℕ) (E:Type*) := Equiv.Perm (Option (Fin (n+2))) × (E→Equiv.Perm (Fin 3))
def P (n:ℕ) : Fin (n+2) := ⟨n,by omega⟩
def Q (n:ℕ) : Fin (n+2) := ⟨n+1,by omega⟩
def liftV {n:ℕ} (i:Fin n) : Fin (n+2) := Fin.castAdd 2 i
theorem liftV_lt_P {n:ℕ} (i:Fin n) : liftV i<P n := i.isLt
theorem P_lt_Q (n:ℕ) : P n<Q n := by exact Nat.lt_succ_self _
theorem liftV_lt_Q {n:ℕ} (i:Fin n) : liftV i<Q n := lt_trans (liftV_lt_P i) (P_lt_Q n)
theorem liftV_injective (n:ℕ) : Function.Injective (@liftV n) := by intro x y h; exact Fin.ext (congrArg (fun z:Fin (n+2)=>z.val) h)
theorem liftV_lt_iff {n:ℕ} {i j:Fin n} : liftV i<liftV j ↔ i<j := Iff.rfl
def tag (e:E) (f:E) : Equiv.Perm (Fin 3) := if f=e then cycle3 else 1
@[simp] theorem tag_self (e:E) : tag e e=cycle3 := by simp [tag]
theorem tag_other {e f:E} (h:f≠e) : tag e f=1 := by simp [tag,h]
def markerU (n:ℕ) (u:Untagged (n+2)) : Marker n E := (u.perm,1)
def markerW {n:ℕ} (e:E) (i j:Fin n) : Marker n E :=
  (Equiv.swap (some (P n)) (some (liftV i)) * Equiv.swap (some (Q n)) (some (liftV j)),tag e)
def markerZ {n:ℕ} (i j:Fin n) : Marker n E := markerU n (.chord (liftV i) (liftV j))
def markerC (n:ℕ) : Marker n E := markerU n (.chord (P n) (Q n))
def markerUtag {n:ℕ} (e:E) (i j:Fin n) : Marker n E := markerZ i j * markerW e i j
def actualMarker (n:ℕ) (p:Marker n E) : Equiv.Perm (Option (Fin (n+2)) ⊕ (Σ _ : E, Fin 3)) :=
  Equiv.sumCongr p.1 (Equiv.sigmaCongrRight p.2)
theorem actualMarker_mul {n:ℕ} (a b:Marker n E) : actualMarker n (a*b)=actualMarker n a*actualMarker n b := by
  ext x
  cases x with
  | inl x => rfl
  | inr x => cases x; rfl
theorem actualMarker_injective (n:ℕ) : Function.Injective (actualMarker (E:=E) n) := by
  intro a b h
  apply Prod.ext
  · apply Equiv.ext
    intro x
    have H:=congrArg (fun p=>p (Sum.inl x)) h
    simpa [actualMarker] using H
  · funext e
    apply Equiv.ext
    intro x
    have H:=congrArg (fun p=>p (Sum.inr ⟨e,x⟩)) h
    simpa [actualMarker] using H

theorem liftV_ne_P {n:ℕ} (i:Fin n) : liftV i≠P n := ne_of_lt (liftV_lt_P i)
theorem liftV_ne_Q {n:ℕ} (i:Fin n) : liftV i≠Q n := ne_of_lt (liftV_lt_Q i)
theorem markerW_sends {n:ℕ} (e:E) {i j:Fin n} (hij:i<j) :
    (markerW e i j).1 none=none ∧
    (markerW e i j).1 (some (P n))=some (liftV i) ∧
    (markerW e i j).1 (some (Q n))=some (liftV j) := by
  have hPQ:=ne_of_lt (P_lt_Q n)
  have hij' := fun h=>hij.ne (liftV_injective n h)
  simp [markerW,Equiv.Perm.mul_apply,Equiv.swap_apply_def,hPQ,Ne.symm hPQ,liftV_ne_P,liftV_ne_Q,
    Ne.symm (liftV_ne_P i),Ne.symm (liftV_ne_Q i),Ne.symm (liftV_ne_P j),Ne.symm (liftV_ne_Q j),hij',Ne.symm hij']
theorem markerW_conjugates {n:ℕ} (e:E) {i j:Fin n} (hij:i<j) :
    markerW e i j * markerC n = markerUtag e i j := by
  apply Prod.ext
  · have ⟨h0,hP,hQ⟩:=markerW_sends e hij
    let w:Equiv.Perm (Option (Fin (n+2))) := (markerW e i j).1
    change w*(Untagged.X (P n)*Untagged.X (Q n))=(Untagged.X (liftV i)*Untagged.X (liftV j))*w
    rw [←mul_assoc,Untagged.X,Equiv.mul_swap_eq_swap_mul,h0,hP,mul_assoc,Untagged.X,Equiv.mul_swap_eq_swap_mul,h0,hQ,←mul_assoc]
    rfl
  · funext f
    simp [markerW,markerC,markerUtag,markerZ,markerU]

structure EdgeSystem (n:ℕ) (E:Type*) where
  src : E→Fin n
  dst : E→Fin n
  forward : ∀ e,src e<dst e
  injective : Function.Injective (fun e=>(src e,dst e))
namespace EdgeSystem
variable {n:ℕ} (G:EdgeSystem n E)
def cCode (_G:EdgeSystem n E) : Untagged (n+2) := .chord (P n) (Q n)
def zCode (e:E) : Untagged (n+2) := .chord (liftV (G.src e)) (liftV (G.dst e))
def Allowed (c:Untagged (n+2)) : Prop :=
    c=.one ∨ c=G.cCode ∨ (∃ i:Fin n,c=.star (liftV i)) ∨ ∃ e:E,c=G.zCode e
theorem allowed_valid {c:Untagged (n+2)} (h:G.Allowed c) : c.valid := by
  rcases h with rfl|rfl|⟨i,rfl⟩|⟨e,rfl⟩
  · trivial
  · exact P_lt_Q n
  · trivial
  · exact liftV_lt_iff.mpr (G.forward e)
def ULabel := {c:Untagged (n+2) // G.Allowed c}
def Label := G.ULabel ⊕ (E×Bool)
def oneLabel : G.Label := Sum.inl ⟨.one,Or.inl rfl⟩
def cLabel : G.Label := Sum.inl ⟨G.cCode,Or.inr (Or.inl rfl)⟩
def xLabel (i:Fin n) : G.Label := Sum.inl ⟨.star (liftV i),Or.inr (Or.inr (Or.inl ⟨i,rfl⟩))⟩
def zLabel (e:E) : G.Label := Sum.inl ⟨G.zCode e,Or.inr (Or.inr (Or.inr ⟨e,rfl⟩))⟩
def wLabel (e:E) : G.Label := Sum.inr (e,false)
def uLabel (e:E) : G.Label := Sum.inr (e,true)
def mark : G.Label→Marker n E
  | Sum.inl u=>markerU n u.val
  | Sum.inr (e,b)=>if b then markerUtag e (G.src e) (G.dst e) else markerW e (G.src e) (G.dst e)
@[simp] theorem mark_one : G.mark G.oneLabel=1 := rfl
@[simp] theorem mark_c : G.mark G.cLabel=markerC n := rfl
@[simp] theorem mark_z (e:E) : G.mark (G.zLabel e)=markerZ (G.src e) (G.dst e) := rfl
@[simp] theorem mark_x (i:Fin n) : G.mark (G.xLabel i)=markerU n (.star (liftV i)) := rfl
@[simp] theorem mark_w (e:E) : G.mark (G.wLabel e)=markerW e (G.src e) (G.dst e) := rfl
@[simp] theorem mark_u (e:E) : G.mark (G.uLabel e)=markerUtag e (G.src e) (G.dst e) := rfl
theorem mark_untagged_tag (c:G.ULabel) (e:E) : (G.mark (.inl c)).2 e=1 := rfl
theorem mark_tagged_tag (e f:E) (b:Bool) : (G.mark (.inr (e,b))).2 f=tag e f := by
  cases b <;> simp [mark,markerUtag,markerZ,markerU,markerW]
theorem z_nontrivial (e:E) : (markerZ (E:=E) (G.src e) (G.dst e))≠1 := by
  intro h
  have H:=congrArg (fun p:Marker n E=>(p.1 none)) h
  change (Untagged.perm (G.zCode e)) none=none at H
  rw [zCode,Untagged.chord_none _ _ (ne_of_lt (liftV_lt_iff.mpr (G.forward e)))] at H
  contradiction
theorem c_nontrivial : markerC (E:=E) n≠1 := by
  intro h
  have H:=congrArg (fun p:Marker n E=>p.1 none) h
  change (Untagged.perm (.chord (P n) (Q n))) none=none at H
  rw [Untagged.chord_none _ _ (ne_of_lt (P_lt_Q n))] at H
  contradiction
theorem mark_injective : Function.Injective G.mark := by
  intro a b h
  cases a with
  | inl u =>
    cases b with
    | inl v =>
      have H:=congrArg Prod.fst h
      apply congrArg Sum.inl
      apply Subtype.ext
      exact Untagged.perm_injective_valid (G.allowed_valid u.property) (G.allowed_valid v.property) H
    | inr v =>
      obtain ⟨e,b⟩:=v
      have H:=congrArg (fun p:Marker n E=>p.2 e) h
      change (G.mark (.inl u)).2 e=(G.mark (.inr (e,b))).2 e at H
      rw [G.mark_untagged_tag,G.mark_tagged_tag,tag_self] at H
      exact (cycle3_nontrivial H.symm).elim
  | inr u =>
    obtain ⟨e,a⟩:=u
    cases b with
    | inl v =>
      have H:=congrArg (fun p:Marker n E=>p.2 e) h
      change (G.mark (.inr (e,a))).2 e=(G.mark (.inl v)).2 e at H
      rw [G.mark_tagged_tag,G.mark_untagged_tag,tag_self] at H
      exact (cycle3_nontrivial H).elim
    | inr v =>
      obtain ⟨f,b⟩:=v
      have hef:e=f:=by
        by_contra hn
        have H:=congrArg (fun p:Marker n E=>p.2 e) h
        change (G.mark (.inr (e,a))).2 e=(G.mark (.inr (f,b))).2 e at H
        rw [G.mark_tagged_tag,G.mark_tagged_tag,tag_self,tag_other hn] at H
        exact cycle3_nontrivial H
      subst f
      cases a <;> cases b
      · rfl
      · change markerW e (G.src e) (G.dst e)=markerZ (G.src e) (G.dst e)*markerW e (G.src e) (G.dst e) at h
        have H := mul_right_cancel (by simpa using h : 1*markerW e (G.src e) (G.dst e)=markerZ (G.src e) (G.dst e)*markerW e (G.src e) (G.dst e))
        exact (G.z_nontrivial e H.symm).elim
      · change markerZ (G.src e) (G.dst e)*markerW e (G.src e) (G.dst e)=markerW e (G.src e) (G.dst e) at h
        have H := mul_right_cancel (by simpa using h : markerZ (G.src e) (G.dst e)*markerW e (G.src e) (G.dst e)=1*markerW e (G.src e) (G.dst e))
        exact (G.z_nontrivial e H).elim
      · rfl

theorem no_chord_inverse {a b:Fin (n+2)} (hab:a<b) (D:G.ULabel) :
    (Untagged.perm (.chord a b))*D.val.perm≠1 := by
  intro h
  have H:=Untagged.table_complete (a:=.chord a b) (b:=D.val) (c:=.one) hab (G.allowed_valid D.property) (show Untagged.valid .one from trivial)
    (show Untagged.perm (.chord a b)*D.val.perm=Untagged.perm .one from h)
  simp [Untagged.Table] at H
theorem no_tag_double (e f:E) (a b:Bool) (c:G.Label) :
    G.mark (.inr (e,a))*G.mark (.inr (f,b))≠G.mark c := by
  intro h
  have H (g:E) := congrArg (fun p:Marker n E=>p.2 g) h
  by_cases hef:e=f
  · subst f
    have H' := H e
    change (G.mark (.inr (e,a))).2 e*(G.mark (.inr (e,b))).2 e=(G.mark c).2 e at H'
    rw [G.mark_tagged_tag,G.mark_tagged_tag,tag_self] at H'
    cases c with
    | inl u =>
        rw [G.mark_untagged_tag] at H'
        exact cycle3_square_ne_one H'
    | inr u =>
        obtain ⟨g,c⟩:=u
        rw [G.mark_tagged_tag] at H'
        by_cases h:g=e
        · subst g; rw [tag_self] at H';exact cycle3_square_ne_self H'
        · rw [tag_other (Ne.symm h)] at H';exact cycle3_square_ne_one H'
  · have He:=H e
    have Hf:=H f
    change (G.mark (.inr (e,a))).2 e*(G.mark (.inr (f,b))).2 e=(G.mark c).2 e at He
    change (G.mark (.inr (e,a))).2 f*(G.mark (.inr (f,b))).2 f=(G.mark c).2 f at Hf
    rw [G.mark_tagged_tag,G.mark_tagged_tag,tag_self,tag_other hef,mul_one] at He
    rw [G.mark_tagged_tag,G.mark_tagged_tag,tag_other (Ne.symm hef),tag_self,one_mul] at Hf
    cases c with
    | inl u =>
        rw [G.mark_untagged_tag] at He
        exact cycle3_nontrivial He
    | inr u =>
        obtain ⟨g,c⟩:=u
        rw [G.mark_tagged_tag] at He Hf
        by_cases h:g=e
        · subst g; rw [tag_other (Ne.symm hef)] at Hf;exact cycle3_nontrivial Hf
        · rw [tag_other (Ne.symm h)] at He;exact cycle3_nontrivial He
theorem untag_product_output {a b:G.ULabel} {c:G.Label}
    (h:G.mark (.inl a)*G.mark (.inl b)=G.mark c) :
    ∃ d:G.ULabel,c=.inl d ∧ Untagged.Table a.val b.val d.val := by
  cases c with
  | inl d =>
    have H:=congrArg Prod.fst h
    exact ⟨d,rfl,Untagged.table_complete (G.allowed_valid a.property) (G.allowed_valid b.property) (G.allowed_valid d.property) H⟩
  | inr d =>
    obtain ⟨e,c⟩:=d
    have H:=congrArg (fun p:Marker n E=>p.2 e) h
    change (G.mark (.inl a)).2 e*(G.mark (.inl b)).2 e=(G.mark (.inr (e,c))).2 e at H
    rw [G.mark_untagged_tag,G.mark_untagged_tag,one_mul,G.mark_tagged_tag,tag_self] at H
    exact (cycle3_nontrivial H.symm).elim
theorem left_untagged_output {D:G.ULabel} {e:E} {b:Bool} {c:G.Label}
    (h:G.mark (.inl D)*G.mark (.inr (e,b))=G.mark c) : ∃ d:Bool,c=.inr (e,d) := by
  have H:=congrArg (fun p:Marker n E=>p.2 e) h
  change (G.mark (.inl D)).2 e*(G.mark (.inr (e,b))).2 e=(G.mark c).2 e at H
  rw [G.mark_untagged_tag,G.mark_tagged_tag,tag_self,one_mul] at H
  cases c with
  | inl d => rw [G.mark_untagged_tag] at H;exact (cycle3_nontrivial H).elim
  | inr u =>
    obtain ⟨f,d⟩:=u
    rw [G.mark_tagged_tag] at H
    by_cases hef:e=f
    · subst f; exact ⟨d,rfl⟩
    · rw [tag_other hef] at H; exact (cycle3_nontrivial H).elim
theorem right_untagged_output {D:G.ULabel} {e:E} {b:Bool} {c:G.Label}
    (h:G.mark (.inr (e,b))*G.mark (.inl D)=G.mark c) : ∃ d:Bool,c=.inr (e,d) := by
  have H:=congrArg (fun p:Marker n E=>p.2 e) h
  change (G.mark (.inr (e,b))).2 e*(G.mark (.inl D)).2 e=(G.mark c).2 e at H
  rw [G.mark_tagged_tag,G.mark_untagged_tag,tag_self,mul_one] at H
  cases c with
  | inl d => rw [G.mark_untagged_tag] at H;exact (cycle3_nontrivial H).elim
  | inr u =>
    obtain ⟨f,d⟩:=u
    rw [G.mark_tagged_tag] at H
    by_cases hef:e=f
    · subst f; exact ⟨d,rfl⟩
    · rw [tag_other hef] at H; exact (cycle3_nontrivial H).elim
theorem left_untagged_complete {D:G.ULabel} {e:E} {b d:Bool}
    (h:G.mark (.inl D)*G.mark (.inr (e,b))=G.mark (.inr (e,d))) :
    ((.inl D:G.Label)=G.oneLabel ∧ b=d) ∨
    ((.inl D:G.Label)=G.zLabel e ∧ b=false ∧ d=true) := by
  cases b <;> cases d
  · left; refine ⟨G.mark_injective ?_,rfl⟩
    rw [G.mark_one]
    exact mul_right_cancel (h.trans (one_mul _).symm)
  · right; refine ⟨G.mark_injective ?_,rfl,rfl⟩
    change G.mark (.inl D)*G.mark (G.wLabel e)=G.mark (G.uLabel e) at h
    rw [G.mark_w,G.mark_u,markerUtag] at h
    rw [G.mark_z]
    exact mul_right_cancel h
  · exfalso
    change G.mark (.inl D)*(markerZ (G.src e) (G.dst e)*markerW e (G.src e) (G.dst e))=markerW e (G.src e) (G.dst e) at h
    rw [←mul_assoc] at h
    have H : G.mark (.inl D)*markerZ (G.src e) (G.dst e)=1 := mul_right_cancel (h.trans (one_mul _).symm)
    have HH : markerZ (G.src e) (G.dst e)*G.mark (.inl D)=1 := mul_eq_one_comm.mp H
    exact G.no_chord_inverse (liftV_lt_iff.mpr (G.forward e)) D (congrArg Prod.fst HH)
  · left; refine ⟨G.mark_injective ?_,rfl⟩
    rw [G.mark_one]
    exact mul_right_cancel (h.trans (one_mul _).symm)
theorem right_untagged_complete {D:G.ULabel} {e:E} {b d:Bool}
    (h:G.mark (.inr (e,b))*G.mark (.inl D)=G.mark (.inr (e,d))) :
    ((.inl D:G.Label)=G.oneLabel ∧ b=d) ∨
    ((.inl D:G.Label)=G.cLabel ∧ b=false ∧ d=true) := by
  cases b <;> cases d
  · left; refine ⟨G.mark_injective ?_,rfl⟩
    rw [G.mark_one]
    exact mul_left_cancel (h.trans (mul_one _).symm)
  · right; refine ⟨G.mark_injective ?_,rfl,rfl⟩
    change G.mark (G.wLabel e)*G.mark (.inl D)=G.mark (G.uLabel e) at h
    rw [G.mark_w,G.mark_u,←markerW_conjugates e (G.forward e)] at h
    rw [G.mark_c]
    exact mul_left_cancel h
  · exfalso
    change markerUtag e (G.src e) (G.dst e)*G.mark (.inl D)=markerW e (G.src e) (G.dst e) at h
    rw [←markerW_conjugates e (G.forward e),mul_assoc] at h
    have H : markerC n*G.mark (.inl D)=1 := mul_left_cancel (h.trans (mul_one _).symm)
    exact G.no_chord_inverse (P_lt_Q n) D (congrArg Prod.fst H)
  · left; refine ⟨G.mark_injective ?_,rfl⟩
    rw [G.mark_one]
    exact mul_left_cancel (h.trans (mul_one _).symm)
end EdgeSystem
end Cameron

#print axioms Cameron.cycle3
#print axioms Cameron.cycle3_nontrivial
#print axioms Cameron.cycle3_square_ne_one
#print axioms Cameron.cycle3_square_ne_self
#print axioms Cameron.Marker
#print axioms Cameron.P
#print axioms Cameron.Q
#print axioms Cameron.liftV
#print axioms Cameron.liftV_lt_P
#print axioms Cameron.P_lt_Q
#print axioms Cameron.liftV_lt_Q
#print axioms Cameron.liftV_injective
#print axioms Cameron.liftV_lt_iff
#print axioms Cameron.tag
#print axioms Cameron.tag_self
#print axioms Cameron.tag_other
#print axioms Cameron.markerU
#print axioms Cameron.markerW
#print axioms Cameron.markerZ
#print axioms Cameron.markerC
#print axioms Cameron.markerUtag
#print axioms Cameron.actualMarker
#print axioms Cameron.actualMarker_mul
#print axioms Cameron.actualMarker_injective
#print axioms Cameron.liftV_ne_P
#print axioms Cameron.liftV_ne_Q
#print axioms Cameron.markerW_sends
#print axioms Cameron.markerW_conjugates
#print axioms Cameron.EdgeSystem
#print axioms Cameron.EdgeSystem.cCode
#print axioms Cameron.EdgeSystem.zCode
#print axioms Cameron.EdgeSystem.Allowed
#print axioms Cameron.EdgeSystem.allowed_valid
#print axioms Cameron.EdgeSystem.ULabel
#print axioms Cameron.EdgeSystem.Label
#print axioms Cameron.EdgeSystem.oneLabel
#print axioms Cameron.EdgeSystem.cLabel
#print axioms Cameron.EdgeSystem.xLabel
#print axioms Cameron.EdgeSystem.zLabel
#print axioms Cameron.EdgeSystem.wLabel
#print axioms Cameron.EdgeSystem.uLabel
#print axioms Cameron.EdgeSystem.mark
#print axioms Cameron.EdgeSystem.mark_one
#print axioms Cameron.EdgeSystem.mark_c
#print axioms Cameron.EdgeSystem.mark_z
#print axioms Cameron.EdgeSystem.mark_x
#print axioms Cameron.EdgeSystem.mark_w
#print axioms Cameron.EdgeSystem.mark_u
#print axioms Cameron.EdgeSystem.mark_untagged_tag
#print axioms Cameron.EdgeSystem.mark_tagged_tag
#print axioms Cameron.EdgeSystem.z_nontrivial
#print axioms Cameron.EdgeSystem.c_nontrivial
#print axioms Cameron.EdgeSystem.mark_injective
#print axioms Cameron.EdgeSystem.no_chord_inverse
#print axioms Cameron.EdgeSystem.no_tag_double
#print axioms Cameron.EdgeSystem.untag_product_output
#print axioms Cameron.EdgeSystem.left_untagged_output
#print axioms Cameron.EdgeSystem.right_untagged_output
#print axioms Cameron.EdgeSystem.left_untagged_complete
#print axioms Cameron.EdgeSystem.right_untagged_complete
