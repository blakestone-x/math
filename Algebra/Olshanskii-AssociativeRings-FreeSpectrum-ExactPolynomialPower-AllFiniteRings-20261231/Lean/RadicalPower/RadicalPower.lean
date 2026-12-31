import Mathlib.Tactic
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.RingTheory.SimpleRing.Basic
open scoped BigOperators
namespace RadicalPower
section Selectors
variable {R S:Type*} [Ring R] [Ring S]
theorem complement_idem (e:R) (he:e*e=e) : (1-e)*(1-e)=1-e := by
  noncomm_ring [he]
theorem corner_complement_pow (e z:R) (he:e*e=e) (hl:e*z=z) (hr:z*e=z)
    (n:ℕ) (hn:0<n) : (z+(1-e))^n=z^n+(1-e) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h:n=0
    · subst n;simp
    · rw [pow_succ,ih (Nat.pos_of_ne_zero h),pow_succ,add_mul, mul_add, mul_add]
      have hz:z^n*(1-e)=0:=by
        obtain ⟨m,rfl⟩:=Nat.exists_eq_succ_of_ne_zero h
        rw [pow_succ,mul_assoc,mul_sub,mul_one,hr,sub_self,mul_zero]
      have hc:(1-e)*z=0:=by rw [sub_mul,one_mul,hl,sub_self]
      rw [hz,hc,complement_idem e he,add_zero,zero_add]
theorem finite_unit_power [Finite R] (z:R) (hz:IsUnit z) (H:ℕ)
    (hH:Nat.card Rˣ∣H) : z^H=1 := by
  obtain ⟨k,rfl⟩:=hH
  let u:=hz.unit
  have hu:(u:R)=z:=hz.unit_spec
  rw [←hu,←Units.val_pow_eq_pow_val,pow_mul,pow_card_eq_one',one_pow,Units.val_one]
theorem corner_power_match [Finite R] (f:R→+*S) (hn:∀ x,f x=0→IsNilpotent x)
    (e x:R) (he:e*e=e) (hx:f x=f e) (H:ℕ) (hH:0<H) (hunit:Nat.card Rˣ∣H) :
    (e*x*e)^H=e := by
  let z:=e*x*e
  have hl:e*z=z:=by dsimp [z];rw [←mul_assoc,←mul_assoc,he]
  have hr:z*e=z:=by dsimp [z];rw [mul_assoc (e*x),he]
  have hfe:f e*f e=f e:=by rw [←map_mul,he]
  have hzero:f (z-e)=0:=by dsimp [z];simp [hx,hfe]
  have hu:IsUnit (z+(1-e)):=by
    have hh:=(hn _ hzero).isUnit_add_one
    convert hh using 1; abel
  have hh:=finite_unit_power (z+(1-e)) hu H hunit
  rw [corner_complement_pow e z he hl hr H hH] at hh
  change z^H=e
  exact add_right_cancel (show z^H+(1-e)=e+(1-e) by rw [hh];abel)
theorem corner_power_miss (f:R→+*S) (L H:ℕ) (hn:∀ x,f x=0→x^L=0)
    (hLH:L≤H) (e x:R) (hx:f x=0) : (e*x*e)^H=0 := by
  apply pow_eq_zero_of_le hLH
  apply hn
  simp [hx]
theorem selector_power_exact [Finite R] (f:R→+*S) (L:ℕ) (hL:0<L)
    (hn:∀ x,f x=0→x^L=0) (e x:R) (he:e*e=e) (matchLabel:Prop)
    [Decidable matchLabel] (hx:f x=(if matchLabel then f e else 0)) :
    (e*x*e)^(L*Nat.card Rˣ)=(if matchLabel then e else 0) := by
  letI:Finite Rˣ:=Finite.of_injective Units.val Units.val_injective
  have hc:0<Nat.card Rˣ:=Nat.card_pos
  by_cases h:matchLabel
  · rw [if_pos h] at hx ⊢
    exact corner_power_match f (fun x h=>⟨L,hn x h⟩) e x he hx _ (Nat.mul_pos hL hc)
      (dvd_mul_left _ _)
  · rw [if_neg h] at hx ⊢
    exact corner_power_miss f L _ hn (by
      calc L=L*1:=by simp
           _≤L*Nat.card Rˣ:=Nat.mul_le_mul_left _ hc) e x hx
theorem selector_pointwise [Finite R] {Y K:Type*} [DecidableEq K]
    (f:R→+*S) (L:ℕ) (hL:0<L) (hn:∀ x,f x=0→x^L=0)
    (e:R) (he:e*e=e) (E:Y→R) (label:Y→K) (τ:K)
    (hsem:∀ y,f (E y)=if label y=τ then f e else 0) :
    (fun y=> (e*E y*e)^(L*Nat.card Rˣ))=(fun y=>if label y=τ then e else 0) := by
  funext y
  exact selector_power_exact f L hL hn e (E y) he _ (hsem y)
end Selectors
section Marked
variable {R I:Type*} [Ring R] {S:I→Type*} [∀ i,Ring (S i)]
abbrev MarkedSet (n s:ℕ) := ↥((Finset.univ:Finset (Fin n)).powersetCard s)
theorem marked_card {n s:ℕ} (U:MarkedSet n s) : U.val.card=s:=(Finset.mem_powersetCard.1 U.property).2
def markIso {n s:ℕ} (U:MarkedSet n s) : Fin s ≃o ↥U.val := U.val.orderIsoOfFin (marked_card U)
def markIndex {n s:ℕ} (U:MarkedSet n s) (k:Fin s) : Fin n := (markIso U k).val
theorem markIndex_mem {n s:ℕ} (U:MarkedSet n s) (k:Fin s) : markIndex U k∈U.val:=(markIso U k).property
theorem markIndex_surj {n s:ℕ} (U:MarkedSet n s) (j:Fin n) (hj:j∈U.val) :
    ∃ k,markIndex U k=j := ⟨(markIso U).symm ⟨j,hj⟩,congrArg Subtype.val ((markIso U).apply_symm_apply ⟨j,hj⟩)⟩
theorem marked_difference {n s:ℕ} (U V:MarkedSet n s) (h:U≠V) :
    ∃ k:Fin s,markIndex V k∉U.val := by
  classical
  by_contra hn
  push Not at hn
  have hsub:V.val⊆U.val:=by
    intro j hj
    obtain ⟨k,rfl⟩:=markIndex_surj V j hj
    exact hn k
  have he:=Finset.eq_of_subset_of_card_le hsub (by rw [marked_card U,marked_card V])
  exact h (Subtype.ext he.symm)
def Label (X:TwoSidedIdeal R) (π:∀ i,R→+*S i) :=
    Set.range (fun x:X=>fun i=>π i (x:R))
noncomputable def base {X:TwoSidedIdeal R} {π:∀ i,R→+*S i} (τ:Label X π) : X :=
    Classical.choose τ.property
theorem base_projects {X:TwoSidedIdeal R} {π:∀ i,R→+*S i} (τ:Label X π) (i:I) :
    π i (base τ:R)=τ.val i:=congrFun (Classical.choose_spec τ.property) i
def perturb {X:TwoSidedIdeal R} (a r:X) : X := ⟨(a:R)+(r:R),X.add_mem a.property r.property⟩
noncomputable def testPoint {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (τ:Fin n→Label X π) (U:MarkedSet n s) (r:Fin s→X) (j:Fin n) : X :=
    if hj:j∈U.val then perturb (base (τ j)) (r ((markIso U).symm ⟨j,hj⟩)) else base (τ j)
theorem testPoint_mark {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (τ:Fin n→Label X π) (U:MarkedSet n s) (r:Fin s→X) (k:Fin s) :
    (testPoint τ U r (markIndex U k):R)-(base (τ (markIndex U k)):R)=(r k:R) := by
  rw [testPoint,dif_pos (markIndex_mem U k)]
  have he:(⟨markIndex U k,markIndex_mem U k⟩:↥U.val)=markIso U k:=rfl
  rw [he,(markIso U).symm_apply_apply]
  simp [perturb,add_sub_cancel_left]
theorem testPoint_unmarked {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (τ:Fin n→Label X π) (U:MarkedSet n s) (r:Fin s→X) (j:Fin n) (hj:j∉U.val) :
    testPoint τ U r j=base (τ j) := by simp [testPoint,hj]
theorem testPoint_projects {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (τ:Fin n→Label X π) (U:MarkedSet n s) (r:Fin s→X) (hr:∀ k i,π i (r k:R)=0)
    (j:Fin n) (i:I) : π i (testPoint τ U r j:R)=(τ j).val i := by
  unfold testPoint
  split
  · simp [perturb,hr,base_projects]
  · exact base_projects (τ j) i
inductive Factor (R I:Type*) (s:ℕ)
  | constant : R→Factor R I s
  | corner : I→Factor R I s
  | mark : Fin s→Factor R I s
def fixedFactor {s:ℕ} (e:I→R) (r:Fin s→R) : Factor R I s→R
  | .constant c=>c
  | .corner i=>e i
  | .mark k=>r k
noncomputable def witnessFactor {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (e:I→R) (τ:Fin n→Label X π) (U:MarkedSet n s) (y:Fin n→X) : Factor R I s→R
  | .constant c=>c
  | .corner i=> @ite R (∀ j,π i (y j:R)=(τ j).val i) (Classical.propDecidable _) (e i) 0
  | .mark k=>(y (markIndex U k):R)-(base (τ (markIndex U k)):R)
noncomputable def witness {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (p:List (Factor R I s)) (e:I→R) (τ:Fin n→Label X π) (U:MarkedSet n s) (y:Fin n→X) : R :=
    (p.map (witnessFactor e τ U y)).prod
theorem witness_diagonal {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (p:List (Factor R I s)) (e:I→R) (τ:Fin n→Label X π) (U:MarkedSet n s)
    (r:Fin s→X) (hr:∀ k i,π i (r k:R)=0) :
    witness p e τ U (testPoint τ U r)=(p.map (fixedFactor e (fun k=>(r k:R)))).prod := by
  unfold witness
  congr 1
  apply List.map_congr_left
  intro x _
  cases x with
  | constant c=>rfl
  | corner i=>
    simp only [witnessFactor,fixedFactor]
    rw [if_pos (fun j=>testPoint_projects τ U r hr j i)]
  | mark k=>exact testPoint_mark τ U r k
theorem witness_wrong_subset {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (p:List (Factor R I s)) (e:I→R) (τ:Fin n→Label X π) (U V:MarkedSet n s)
    (r:Fin s→X) (hm:∀ k,Factor.mark k∈p) (hne:U≠V) :
    witness p e τ V (testPoint τ U r)=0 := by
  obtain ⟨k,hk⟩:=marked_difference U V hne
  unfold witness
  apply List.prod_eq_zero
  apply List.mem_map.2
  exact ⟨Factor.mark k,hm k,by
    simp only [witnessFactor]
    rw [testPoint_unmarked τ U r _ hk,sub_self]⟩
theorem witness_wrong_label {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (p:List (Factor R I s)) (e:I→R) (τ σ:Fin n→Label X π) (U V:MarkedSet n s)
    (r:Fin s→X) (hr:∀ k i,π i (r k:R)=0) (hc:∀ i,Factor.corner i∈p) (hne:τ≠σ) :
    witness p e σ V (testPoint τ U r)=0 := by
  classical
  have hh:∃ j i,(τ j).val i≠(σ j).val i:=by
    by_contra h
    push Not at h
    exact hne (funext (fun j=>Subtype.ext (funext (h j))))
  obtain ⟨j,i,hji⟩:=hh
  unfold witness
  apply List.prod_eq_zero
  apply List.mem_map.2
  exact ⟨Factor.corner i,hc i,by
    simp only [witnessFactor]
    apply if_neg
    intro h
    exact hji ((testPoint_projects τ U r hr j i).symm.trans (h j))⟩
abbrev WitnessIndex (n s:ℕ) (X:TwoSidedIdeal R) (π:∀ i,R→+*S i) :=
    (Fin n→Label X π)×MarkedSet n s
theorem witness_offdiag {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (p:List (Factor R I s)) (e:I→R) (r:Fin s→X) (hr:∀ k i,π i (r k:R)=0)
    (hc:∀ i,Factor.corner i∈p) (hm:∀ k,Factor.mark k∈p)
    (a b:WitnessIndex n s X π) (hne:a≠b) :
    witness p e b.1 b.2 (testPoint a.1 a.2 r)=0 := by
  classical
  by_cases h:a.1=b.1
  · have hne':a.2≠b.2:=fun hh=>hne (Prod.ext h hh)
    rw [←h]
    exact witness_wrong_subset p e a.1 a.2 b.2 r hm hne'
  · exact witness_wrong_label p e a.1 b.1 a.2 b.2 r hr hc h
noncomputable def binarySum {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    [Fintype (Label X π)] (p:List (Factor R I s)) (e:I→R)
    (bits:WitnessIndex n s X π→Bool) : (Fin n→X)→R :=
    ∑ a:WitnessIndex n s X π,if bits a then witness p e a.1 a.2 else 0
theorem binarySum_eval {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    [Fintype (Label X π)] (p:List (Factor R I s)) (e:I→R) (r:Fin s→X)
    (hr:∀ k i,π i (r k:R)=0) (hc:∀ i,Factor.corner i∈p) (hm:∀ k,Factor.mark k∈p)
    (bits:WitnessIndex n s X π→Bool) (a:WitnessIndex n s X π) :
    binarySum p e bits (testPoint a.1 a.2 r)=
      if bits a then (p.map (fixedFactor e (fun k=>(r k:R)))).prod else 0 := by
  classical
  unfold binarySum
  rw [Finset.sum_apply,Finset.sum_eq_single a]
  · by_cases h:bits a <;> simp [h,witness_diagonal p e a.1 a.2 r hr]
  · intro b _ hne
    by_cases h:bits b <;> simp [h,witness_offdiag p e r hr hc hm a b hne.symm]
  · simp
theorem binarySum_injective {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    [Fintype (Label X π)] (p:List (Factor R I s)) (e:I→R) (r:Fin s→X)
    (hr:∀ k i,π i (r k:R)=0) (hc:∀ i,Factor.corner i∈p) (hm:∀ k,Factor.mark k∈p)
    (hne:(p.map (fixedFactor e (fun k=>(r k:R)))).prod≠0) :
    Function.Injective (binarySum p e (X:=X) (π:=π) (n:=n)) := by
  classical
  intro u v he
  funext a
  have hh:=congrFun he (testPoint a.1 a.2 r)
  rw [binarySum_eval p e r hr hc hm u a,binarySum_eval p e r hr hc hm v a] at hh
  cases hu:u a <;> cases hv:v a <;> simp_all
theorem witnessIndex_card {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    [Fintype (Label X π)] :
    Fintype.card (WitnessIndex n s X π)=(Fintype.card (Label X π))^n*Nat.choose n s := by
  simp [WitnessIndex,MarkedSet]
def namedRing (X:TwoSidedIdeal R) (n:ℕ) : Subring ((Fin n→X)→R) :=
    Subring.closure (Set.range (fun c:R=>fun _:Fin n→X=>c)∪
      Set.range (fun j:Fin n=>fun y:Fin n→X=>(y j:R)))
theorem named_constant (X:TwoSidedIdeal R) (n:ℕ) (c:R) :
    (fun _:Fin n→X=>c)∈namedRing X n :=
  Subring.subset_closure (Or.inl ⟨c,rfl⟩)
theorem named_coordinate (X:TwoSidedIdeal R) (n:ℕ) (j:Fin n) :
    (fun y:Fin n→X=>(y j:R))∈namedRing X n :=
  Subring.subset_closure (Or.inr ⟨j,rfl⟩)
theorem named_exact_selector {n:ℕ} {X:TwoSidedIdeal R} [Finite R]
    {S₀:Type*} [Ring S₀] (f:R→+*S₀) (L:ℕ) (hL:0<L) (hn:∀ x,f x=0→x^L=0)
    (e:R) (he:e*e=e) (E:(Fin n→X)→R) (hE:E∈namedRing X n)
    (matchLabel:(Fin n→X)→Prop) [∀ y,Decidable (matchLabel y)]
    (hsem:∀ y,f (E y)=if matchLabel y then f e else 0) :
    (fun y=>if matchLabel y then e else 0)∈namedRing X n := by
  let c:(Fin n→X)→R:=fun _=>e
  have hc:c∈namedRing X n:=named_constant X n e
  have hp:((c*E*c)^(L*Nat.card Rˣ))∈namedRing X n:=
    (namedRing X n).pow_mem ((namedRing X n).mul_mem ((namedRing X n).mul_mem hc hE) hc) _
  have heq:((c*E*c)^(L*Nat.card Rˣ))=(fun y=>if matchLabel y then e else 0):=by
    funext y
    exact selector_power_exact f L hL hn e (E y) he _ (hsem y)
  rwa [←heq]
theorem witness_mem_namedRing {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    (p:List (Factor R I s)) (e:I→R) (τ:Fin n→Label X π) (U:MarkedSet n s)
    (hc:∀ i,(fun y=>witnessFactor e τ U y (.corner i))∈namedRing X n) :
    witness p e τ U∈namedRing X n := by
  induction p with
  | nil => exact (namedRing X n).one_mem
  | cons x p ih =>
    change (fun y=>witnessFactor e τ U y x)*witness p e τ U∈namedRing X n
    apply (namedRing X n).mul_mem _ ih
    cases x with
    | constant c=>exact named_constant X n c
    | corner i=>exact hc i
    | mark k=>
      exact (namedRing X n).sub_mem (named_coordinate X n (markIndex U k))
        (named_constant X n (base (τ (markIndex U k)):R))
theorem binarySum_mem_namedRing {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    [Fintype (Label X π)] (p:List (Factor R I s)) (e:I→R)
    (hc:∀ (τ:Fin n→Label X π) (U:MarkedSet n s) i,
        (fun y=>witnessFactor e τ U y (.corner i))∈namedRing X n)
    (bits:WitnessIndex n s X π→Bool) :
    binarySum p e bits∈namedRing X n := by
  unfold binarySum
  apply (namedRing X n).sum_mem
  intro a _
  split
  · exact witness_mem_namedRing p e a.1 a.2 (hc a.1 a.2)
  · exact (namedRing X n).zero_mem
theorem namedRing_card_lower {n s:ℕ} {X:TwoSidedIdeal R} {π:∀ i,R→+*S i}
    [Fintype (Label X π)] [Fintype ↥(namedRing X n)]
    (p:List (Factor R I s)) (e:I→R) (r:Fin s→X)
    (hr:∀ k i,π i (r k:R)=0) (hc:∀ i,Factor.corner i∈p) (hm:∀ k,Factor.mark k∈p)
    (hne:(p.map (fixedFactor e (fun k=>(r k:R)))).prod≠0)
    (hs:∀ (τ:Fin n→Label X π) (U:MarkedSet n s) i,
        (fun y=>witnessFactor e τ U y (.corner i))∈namedRing X n) :
    2^((Fintype.card (Label X π))^n*Nat.choose n s)≤Fintype.card ↥(namedRing X n) := by
  classical
  let F:(WitnessIndex n s X π→Bool)→↥(namedRing X n):=
    fun b=>⟨binarySum p e b,binarySum_mem_namedRing p e hs b⟩
  have hF:Function.Injective F:=fun _ _ h=>binarySum_injective p e r hr hc hm hne (congrArg Subtype.val h)
  have h:=Fintype.card_le_of_injective F hF
  rw [Fintype.card_fun,witnessIndex_card,Fintype.card_bool] at h
  exact h
end Marked
end RadicalPower
#print axioms RadicalPower.complement_idem
#print axioms RadicalPower.corner_complement_pow
#print axioms RadicalPower.finite_unit_power
#print axioms RadicalPower.corner_power_match
#print axioms RadicalPower.corner_power_miss
#print axioms RadicalPower.selector_power_exact
#print axioms RadicalPower.selector_pointwise
#print axioms RadicalPower.marked_card
#print axioms RadicalPower.markIndex_mem
#print axioms RadicalPower.markIndex_surj
#print axioms RadicalPower.marked_difference
#print axioms RadicalPower.base_projects
#print axioms RadicalPower.testPoint_mark
#print axioms RadicalPower.testPoint_unmarked
#print axioms RadicalPower.testPoint_projects
#print axioms RadicalPower.witness_diagonal
#print axioms RadicalPower.witness_wrong_subset
#print axioms RadicalPower.witness_wrong_label
#print axioms RadicalPower.witness_offdiag
#print axioms RadicalPower.binarySum_eval
#print axioms RadicalPower.binarySum_injective
#print axioms RadicalPower.witnessIndex_card
#print axioms RadicalPower.named_constant
#print axioms RadicalPower.named_coordinate
#print axioms RadicalPower.named_exact_selector
#print axioms RadicalPower.witness_mem_namedRing
#print axioms RadicalPower.binarySum_mem_namedRing
#print axioms RadicalPower.namedRing_card_lower
