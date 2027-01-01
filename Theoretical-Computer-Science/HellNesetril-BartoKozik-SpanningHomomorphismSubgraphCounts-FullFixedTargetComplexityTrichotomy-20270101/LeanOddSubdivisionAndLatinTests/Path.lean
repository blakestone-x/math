import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
namespace HSubdivision

theorem full_path_endpoint (t:ℕ) (c:ℕ→ZMod 2)
    (h:∀i<t,c (i+1)=c i+1) : c t=c 0+(t:ZMod 2) := by
  induction t with
  | zero=>simp
  | succ t ih=>
    rw [h t (by omega),ih (fun i hi=>h i (by omega)),Nat.cast_succ]
    ring

theorem path_extension (t:ℕ) (_ht:0<t) (S:Finset ℕ) (x y:ZMod 2) :
    (∃c:ℕ→ZMod 2,c 0=x ∧ c t=y ∧ ∀i<t,i∈S→c (i+1)=c i+1) ↔
      ((∀i<t,i∈S)→y=x+(t:ZMod 2)) := by
  constructor
  · rintro ⟨c,hx,hy,hc⟩ hfull
    rw [←hy,←hx]
    exact full_path_endpoint t c (fun i hi=>hc i hi (hfull i hi))
  · intro h
    by_cases hfull:∀i<t,i∈S
    · refine ⟨fun i=>x+(i:ZMod 2),by simp,(h hfull).symm,?_⟩
      intro i _ _
      push_cast
      ring
    · push Not at hfull
      obtain ⟨r,hrt,hr⟩:=hfull
      let c:ℕ→ZMod 2:=fun i=>if i≤r then x+(i:ZMod 2) else y+(i:ZMod 2)-(t:ZMod 2)
      refine ⟨c,?_,?_,?_⟩
      · simp [c]
      · simp [c,show ¬t≤r by omega]
      · intro i hi hiS
        have hin:i≠r:=fun he=>hr (he ▸ hiS)
        by_cases hir:i<r
        · simp only [c,if_pos (show i≤r by omega),if_pos (show i+1≤r by omega),Nat.cast_add,Nat.cast_one]
          ring
        · simp only [c,if_neg (show ¬i≤r by omega),if_neg (show ¬i+1≤r by omega),Nat.cast_add,Nat.cast_one]
          ring

theorem different_iff_step (x y:ZMod 2):y≠x↔y=x+1 := by
  have H : (1:ZMod 2)+1=0 := by
    rw [one_add_one_eq_two]
    exact ZMod.natCast_self 2
  fin_cases x <;> fin_cases y
  · change (0:ZMod 2)≠0 ↔ 0=0+1
    simp
  · change (1:ZMod 2)≠0 ↔ 1=0+1
    simp
  · change (0:ZMod 2)≠1 ↔ 0=1+1
    simp [H]
  · change (1:ZMod 2)≠1 ↔ 1=1+1
    simp [H]

theorem odd_path_extension (t:ℕ) (ht:0<t) (htodd:(t:ZMod 2)=1) (S:Finset ℕ) (x y:ZMod 2) :
    (∃c:ℕ→ZMod 2,c 0=x ∧ c t=y ∧ ∀i<t,i∈S→c (i+1)≠c i) ↔
      ((∀i<t,i∈S)→y≠x) := by
  simp_rw [different_iff_step]
  rw [path_extension t ht,htodd]

theorem odd_subdivision_feasible {V E:Type*} (src dst:E→V) (t:ℕ) (ht:0<t) (htodd:(t:ZMod 2)=1)
    (S:E→Finset ℕ) :
    (∃color:V→ZMod 2,∃paths:E→ℕ→ZMod 2,
      ∀e,paths e 0=color (src e) ∧ paths e t=color (dst e) ∧
        ∀i<t,i∈S e→paths e (i+1)≠paths e i) ↔
      (∃color:V→ZMod 2,∀e,(∀i<t,i∈S e)→color (dst e)≠color (src e)) := by
  constructor
  · rintro ⟨color,paths,H⟩
    exact ⟨color,fun e=>(odd_path_extension t ht htodd (S e) _ _).1 ⟨paths e,H e⟩⟩
  · rintro ⟨color,H⟩
    have hex (e:E) := (odd_path_extension t ht htodd (S e) _ _).2 (H e)
    exact ⟨color,fun e=>Classical.choose (hex e),fun e=>Classical.choose_spec (hex e)⟩

end HSubdivision

#print axioms HSubdivision.full_path_endpoint
#print axioms HSubdivision.path_extension
#print axioms HSubdivision.different_iff_step
#print axioms HSubdivision.odd_path_extension
#print axioms HSubdivision.odd_subdivision_feasible
