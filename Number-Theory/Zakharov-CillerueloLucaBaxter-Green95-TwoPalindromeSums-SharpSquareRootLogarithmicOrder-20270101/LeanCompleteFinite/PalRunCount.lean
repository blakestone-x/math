import PalMirrorCount
namespace Palindrome
open scoped BigOperators
noncomputable section

def RunEvent (g n:ℕ) (W:Finset (Fin n)) (c:Fin g) (x:FreeDigits g n):Prop:=
  ∀ i∈W,freeDecode g n x i.val=(c.val:ℤ)

theorem run_fixed (g n:ℕ) (hg:2 ≤ g) (hn:0<n) (W:Finset (Fin n)) (c:Fin g) (x:FreeDigits g n)
    (H:RunEvent g n W c x):
    ∀ i∈fixedIndices n W,x.2 i=c:=by
  intro i hi
  have Hm: i.val+1∈mirrorSet n W:=(Finset.mem_filter.mp hi).2
  obtain ⟨k,hk,he⟩:=Finset.mem_image.mp Hm
  have HH:=H k hk
  have Hpal:=decode_pal g n hg hn x
  have Hdec:=decode_at_free g n x i
  have Hmirror:freeDecode g n x k.val=freeDecode g n x (i.val+1):=by
    by_cases h:k.val ≤ n-1-k.val
    · have he':k.val=i.val+1:=by simpa [mirrorVal,min_eq_left h] using he
      rw [he']
    · have he':n-1-k.val=i.val+1:=by
        change min k.val (n-1-k.val)=i.val+1 at he
        rw [min_eq_right (by omega)] at he
        exact he
      rw [←he']
      exact (Hpal.2.2.1 k.val k.isLt).symm
  rw [Hmirror,Hdec] at HH
  apply Fin.ext
  exact_mod_cast HH

theorem forced_function_count (g n:ℕ) (S:Finset (Fin (half n-1))) (c:Fin g):
    Nat.card {f:Fin (half n-1) → Fin g // ∀i∈S,f i=c}=g^(half n-1-S.card):=by
  let A:Fin (half n-1) → Finset (Fin g):=fun i=>if i∈S then {c} else Finset.univ
  have E:{f:Fin (half n-1) → Fin g // ∀i∈S,f i=c}≃{f:Fin (half n-1) → Fin g // ∀i,f i∈A i}:=
    Equiv.subtypeEquivRight (fun f=>by
      constructor
      · intro H i
        by_cases hi:i∈S
        · simp [A,hi,H i hi]
        · simp [A,hi]
      · intro H i hi
        have :=H i
        simpa [A,hi] using this)
  rw [Nat.card_congr E,mask_card_classes g ∅ S (by simp : Disjoint (∅:Finset (Fin (half n-1))) S) A 1 1]
  · simp
  · intro i hi; exact False.elim (Finset.notMem_empty i hi)
  · intro i hi; simp [A,hi]
  · intro i _ hi; simp [A,hi]

local instance (g n:ℕ):Fintype (FreeDigits g n):=inferInstanceAs (Fintype (Fin (g-1) × (Fin (half n-1) → Fin g)))

theorem run_count_upper (g n:ℕ) (hg:2 ≤ g) (hn:0<n) (W:Finset (Fin n)) (c:Fin g):
    Nat.card {x:FreeDigits g n // RunEvent g n W c x} ≤ (g-1)*g^(half n-1-(fixedIndices n W).card):=by
  classical
  let S:=fixedIndices n W
  let e:{x:FreeDigits g n // RunEvent g n W c x} → Fin (g-1) × {f:Fin (half n-1) → Fin g // ∀i∈S,f i=c}:=
    fun x=> (x.val.1,⟨x.val.2,run_fixed g n hg hn W c x.val x.property⟩)
  have he:Function.Injective e:=by
    intro x y h
    apply Subtype.ext
    apply Prod.ext
    · change x.val.1=y.val.1
      have Hfst:=congrArg (fun z:Fin (g-1) × {f:Fin (half n-1) → Fin g // ∀i∈S,f i=c}=>z.1) h
      exact Hfst
    · change x.val.2=y.val.2
      have Hsnd:=congrArg (fun z:Fin (g-1) × {f:Fin (half n-1) → Fin g // ∀i∈S,f i=c}=>z.2.val) h
      exact Hsnd
  have H:=Nat.card_le_card_of_injective e he
  rw [Nat.card_prod,Nat.card_fin,forced_function_count] at H
  exact H

def runProbability (g n:ℕ) (W:Finset (Fin n)) (c:Fin g):ℚ:=
  (Nat.card {x:FreeDigits g n // RunEvent g n W c x}:ℚ)/(Nat.card (FreeDigits g n):ℚ)

theorem run_probability_upper (g n:ℕ) (hg:2 ≤ g) (hn:0<n) (W:Finset (Fin n)) (c:Fin g):
    runProbability g n W c ≤ 1/(g:ℚ)^(fixedIndices n W).card:=by
  unfold runProbability
  have H:=run_count_upper g n hg hn W c
  have HF:Nat.card (FreeDigits g n)=(g-1)*g^(half n-1):=by
    change Nat.card (Fin (g-1) × (Fin (half n-1) → Fin g))=_
    rw [Nat.card_prod,Nat.card_fin,Nat.card_eq_fintype_card,Fintype.card_fun,Fintype.card_fin,Fintype.card_fin]
  rw [HF]
  have hG:(1:ℚ)<g:=by exact_mod_cast (show 1<g by omega)
  have h0:0<((g:ℚ)-1)*(g:ℚ)^(half n-1):=mul_pos (by linarith) (pow_pos (by linarith) _)
  push_cast [show 1 ≤ g by omega]
  have Hcast:(Nat.card {x:FreeDigits g n // RunEvent g n W c x}:ℚ) ≤ ((g:ℚ)-1)*(g:ℚ)^(half n-1-(fixedIndices n W).card):=by
    have H' : (Nat.card {x:FreeDigits g n // RunEvent g n W c x}:ℚ) ≤ ((g-1)*g^(half n-1-(fixedIndices n W).card):ℕ):=by exact_mod_cast H
    push_cast [show 1 ≤ g by omega] at H'
    exact H'
  apply le_trans (div_le_div_of_nonneg_right Hcast h0.le)
  have HS:(fixedIndices n W).card ≤ half n-1:=by
    have :=Finset.card_le_univ (s:=fixedIndices n W)
    simpa using this
  have HE:half n-1=(half n-1-(fixedIndices n W).card)+(fixedIndices n W).card:=by omega
  have hp:(g:ℚ)^(half n-1)=(g:ℚ)^(half n-1-(fixedIndices n W).card)*(g:ℚ)^(fixedIndices n W).card:=by rw [←pow_add,←HE]
  rw [hp]
  have hg0:(g:ℚ) ≠ 0:=by linarith
  have hg1:(g:ℚ)-1 ≠ 0:=by linarith
  field_simp
  exact le_rfl

end
end Palindrome
#print axioms Palindrome.run_fixed
#print axioms Palindrome.forced_function_count
#print axioms Palindrome.run_count_upper
#print axioms Palindrome.run_probability_upper
