import RadicalPath
import RadicalPower
open scoped BigOperators
namespace RadicalPower
section NamedCRT
variable {R K:Type*} [Ring R] {S:K→Type*} [∀ k,Ring (S k)]
theorem named_respects_projection {T:Type*} [Ring T] {X:TwoSidedIdeal R} {n:ℕ}
    (π:R→+*T) (y z:Fin n→X) (h:∀ j,π (y j:R)=π (z j:R))
    (c:(Fin n→X)→R) (hc:c∈namedRing X n) : π (c y)=π (c z) := by
  induction hc using Subring.closure_induction with
  | mem c hc =>
    rcases hc with ⟨a,rfl⟩|⟨j,rfl⟩
    · rfl
    · exact h j
  | zero => rfl
  | one => rfl
  | add x y hx hy ihx ihy => simp [Pi.add_apply,ihx,ihy]
  | neg x hx ih => simp [Pi.neg_apply,ih]
  | mul x y hx hy ihx ihy => simp [Pi.mul_apply,ihx,ihy]
def LocalLabel (X:TwoSidedIdeal R) (n:ℕ) (π:∀ k,R→+*S k) (k:K) :=
    Set.range (fun y:Fin n→X=>fun j=>π k (y j:R))
abbrev KernelIndex (X:TwoSidedIdeal R) (n:ℕ) (π:∀ k,R→+*S k) :=
    Σ k,LocalLabel X n π k
def localLabel {X:TwoSidedIdeal R} {n:ℕ} (π:∀ k,R→+*S k) (k:K) (y:Fin n→X) :
    LocalLabel X n π k := ⟨fun j=>π k (y j:R),⟨y,rfl⟩⟩
noncomputable def representative {X:TwoSidedIdeal R} {n:ℕ} {π:∀ k,R→+*S k}
    (k:KernelIndex X n π) : Fin n→X := Classical.choose k.2.property
theorem representative_projects {X:TwoSidedIdeal R} {n:ℕ} {π:∀ k,R→+*S k}
    (k:KernelIndex X n π) (j:Fin n) : π k.1 (representative k j:R)=k.2.val j :=
  congrFun (Classical.choose_spec k.2.property) j
noncomputable def evalLocal {X:TwoSidedIdeal R} {n:ℕ} (π:∀ k,R→+*S k)
    (a:KernelIndex X n π) : ↥(namedRing X n)→+*S a.1 where
  toFun c:=π a.1 (c.val (representative a))
  map_one':=by simp
  map_zero':=by simp
  map_mul':=by intro x y;simp
  map_add':=by intro x y;simp
theorem evalLocal_surj {X:TwoSidedIdeal R} {n:ℕ} (π:∀ k,R→+*S k)
    (hs:∀ k,Function.Surjective (π k)) (a:KernelIndex X n π) :
    Function.Surjective (evalLocal π a) := by
  intro y
  obtain ⟨c,hc⟩:=hs a.1 y
  exact ⟨⟨fun _=>c,named_constant X n c⟩,hc⟩
theorem evalLocal_at {X:TwoSidedIdeal R} {n:ℕ} (π:∀ k,R→+*S k)
    (k:K) (y:Fin n→X) (c:↥(namedRing X n)) :
    evalLocal π ⟨k,localLabel π k y⟩ c=π k (c.val y) := by
  apply named_respects_projection (π k) _ _ _ c.val c.property
  intro j
  exact representative_projects (π:=π) ⟨k,localLabel π k y⟩ j
theorem evalLocal_distinct_kernels {X:TwoSidedIdeal R} {n:ℕ} [∀ k,Nontrivial (S k)]
    (π:∀ k,R→+*S k) (hs:∀ k,Function.Surjective (π k))
    (e:K→R) (hemap:∀ k j,π j (e k)=RadicalPath.coordinateIdem (S:=S) k j)
    (a b:KernelIndex X n π) (hne:a≠b) :
    TwoSidedIdeal.ker (evalLocal π a)≠TwoSidedIdeal.ker (evalLocal π b) := by
  classical
  intro heq
  rcases a with ⟨i,τ⟩
  rcases b with ⟨j,σ⟩
  by_cases h:i=j
  · subst j
    have htt:τ≠σ:=fun hh=>hne (by subst σ;rfl)
    have hdiff:∃ k,τ.val k≠σ.val k:=by
      by_contra hn;push Not at hn
      exact htt (Subtype.ext (funext hn))
    obtain ⟨k,hk⟩:=hdiff
    obtain ⟨c,hc⟩:=hs i (σ.val k)
    let z:↥(namedRing X n):=⟨fun y=>(y k:R)-c,
      (namedRing X n).sub_mem (named_coordinate X n k) (named_constant X n c)⟩
    have hz1:evalLocal π ⟨i,τ⟩ z≠0:=by
      change π i ((representative (π:=π) ⟨i,τ⟩ k:R)-c)≠0
      rw [map_sub,representative_projects (π:=π) ⟨i,τ⟩ k,hc]
      exact sub_ne_zero.2 hk
    have hz2:evalLocal π ⟨i,σ⟩ z=0:=by
      change π i ((representative (π:=π) ⟨i,σ⟩ k:R)-c)=0
      rw [map_sub,representative_projects (π:=π) ⟨i,σ⟩ k,hc,sub_self]
    apply hz1
    apply (TwoSidedIdeal.mem_ker (evalLocal π ⟨i,τ⟩)).1
    rw [heq]
    exact (TwoSidedIdeal.mem_ker _).2 hz2
  · let z:↥(namedRing X n):=⟨fun _=>e i,named_constant X n (e i)⟩
    have hz1:evalLocal π ⟨i,τ⟩ z=1:=by
      change π i (e i)=1
      rw [hemap]
      simp [RadicalPath.coordinateIdem]
    have hz2:evalLocal π ⟨j,σ⟩ z=0:=by
      change π j (e i)=0
      rw [hemap]
      simp [RadicalPath.coordinateIdem,Ne.symm h]
    have hzero:evalLocal π ⟨i,τ⟩ z=0:=by
      apply (TwoSidedIdeal.mem_ker (evalLocal π ⟨i,τ⟩)).1
      rw [heq]
      exact (TwoSidedIdeal.mem_ker _).2 hz2
    rw [hz1] at hzero
    exact one_ne_zero hzero
theorem named_local_selector [Finite R] [Fintype K] [∀ k,IsSimpleRing (S k)]
    {X:TwoSidedIdeal R} {n:ℕ} (π:∀ k,R→+*S k) (hs:∀ k,Function.Surjective (π k))
    (e:K→R) (he:∀ k,e k*e k=e k)
    (hemap:∀ k j,π j (e k)=RadicalPath.coordinateIdem (S:=S) k j)
    (L:ℕ) (hL:0<L) (hn:∀ x,(∀ k,π k x=0)→x^L=0)
    (k:K) (τ:LocalLabel X n π k) :
    (fun y:Fin n→X=>@ite R (localLabel π k y=τ) (Classical.propDecidable _) (e k) 0)∈namedRing X n := by
  classical
  letI:Finite X:=Finite.of_injective Subtype.val Subtype.val_injective
  letI:∀ k,Finite (LocalLabel X n π k):=fun k=>Finite.of_surjective (localLabel π k) (fun y=>by obtain ⟨x,hx⟩:=y.property; exact ⟨x,Subtype.ext hx⟩)
  letI:∀ k,Fintype (LocalLabel X n π k):=fun k=>Fintype.ofFinite _
  letI:Finite (KernelIndex X n π):=inferInstance
  letI:Fintype (KernelIndex X n π):=Fintype.ofFinite _
  let a:KernelIndex X n π:=⟨k,τ⟩
  obtain ⟨E,hE⟩:=RadicalPath.crt_surjective (evalLocal π)
    (evalLocal_surj π hs) (evalLocal_distinct_kernels π hs e hemap)
    (RadicalPath.coordinateIdem (S:=fun a:KernelIndex X n π=>S a.1) a)
  let f:=RadicalPath.productHom π
  have hnil:∀ x,f x=0→x^L=0:=fun x hx=>hn x (fun k=>congrFun hx k)
  letI : ∀ y:Fin n→X,Decidable (localLabel π k y=τ):=fun y=>Classical.propDecidable _
  have hsem:∀ y,f (E.val y)=if localLabel π k y=τ then f (e k) else 0:=by
    intro y
    funext j
    have hh:=congrFun hE ⟨j,localLabel π j y⟩
    change evalLocal π ⟨j,localLabel π j y⟩ E=RadicalPath.coordinateIdem (S:=fun a:KernelIndex X n π=>S a.1) a ⟨j,localLabel π j y⟩ at hh
    rw [evalLocal_at] at hh
    by_cases h:j=k
    · subst j
      have hidx: (⟨k,localLabel π k y⟩:KernelIndex X n π)=a ↔ localLabel π k y=τ:=by
        change (⟨k,localLabel π k y⟩:KernelIndex X n π)=⟨k,τ⟩ ↔ _
        simp
      change _ = _
      by_cases hloc:localLabel π k y=τ
      · rw [if_pos hloc]
        change π k (E.val y)=π k (e k)
        rw [hemap,hh]
        simp [RadicalPath.coordinateIdem,hloc,a]
      · rw [if_neg hloc]
        change π k (E.val y)=0
        rw [hh]
        simp [RadicalPath.coordinateIdem,hidx,hloc]
    · have hnidx:(⟨j,localLabel π j y⟩:KernelIndex X n π)≠a:=fun he=>h (congrArg Sigma.fst he)
      have hz:π j (E.val y)=0:=by rw [hh];simp [RadicalPath.coordinateIdem,hnidx]
      by_cases hloc:localLabel π k y=τ
      · rw [if_pos hloc]
        change π j (E.val y)=π j (e k)
        rw [hz,hemap];simp [RadicalPath.coordinateIdem,h]
      · rw [if_neg hloc]
        exact hz
  exact named_exact_selector f L hL hnil (e k) (he k) E.val E.property _ hsem
theorem named_path_selector [Finite R] [Fintype K] [∀ k,IsSimpleRing (S k)]
    {I:Type*} {X:TwoSidedIdeal R} {n s:ℕ}
    (π:∀ k,R→+*S k) (hs:∀ k,Function.Surjective (π k))
    (e:K→R) (he:∀ k,e k*e k=e k)
    (hemap:∀ k j,π j (e k)=RadicalPath.coordinateIdem (S:=S) k j)
    (L:ℕ) (hL:0<L) (hn:∀ x,(∀ k,π k x=0)→x^L=0)
    (path:I→K) (τ:Fin n→Label X (fun i=>π (path i))) (U:MarkedSet n s) (i:I) :
    (fun y=>witnessFactor (fun i=>e (path i)) τ U y (.corner i))∈namedRing X n := by
  classical
  let τi:=localLabel π (path i) (fun j=>base (τ j))
  have hh:=named_local_selector π hs e he hemap L hL hn (path i) τi
  have heq:(fun y:Fin n→X=>witnessFactor (fun i=>e (path i)) τ U y (.corner i)) =
      (fun y=>if localLabel π (path i) y=τi then e (path i) else 0):=by
    funext y
    simp only [witnessFactor]
    have hiff:(∀ j,π (path i) (y j:R)=(τ j).val i)↔localLabel π (path i) y=τi:=by
      constructor
      · intro h
        apply Subtype.ext
        funext j
        exact (h j).trans (base_projects (τ j) i).symm
      · intro h j
        have hh:=congrFun (congrArg Subtype.val h) j
        exact hh.trans (base_projects (τ j) i)
    by_cases h:localLabel π (path i) y=τi
    · rw [if_pos h,if_pos (hiff.2 h)]
    · rw [if_neg h,if_neg (fun h' => h (hiff.1 h'))]
  rw [heq]
  convert hh using 1
  funext y
  by_cases h:localLabel π (path i) y=τi <;> simp [h]
theorem named_radical_path_lower [Finite R] [Fintype K] [∀ k,IsSimpleRing (S k)]
    {I:Type*} {X:TwoSidedIdeal R} {n s:ℕ}
    (π:∀ k,R→+*S k) (hs:∀ k,Function.Surjective (π k))
    (e:K→R) (he:∀ k,e k*e k=e k)
    (hemap:∀ k j,π j (e k)=RadicalPath.coordinateIdem (S:=S) k j)
    (L:ℕ) (hL:0<L) (hn:∀ x,(∀ k,π k x=0)→x^L=0)
    (path:I→K) [Fintype (Label X (fun i=>π (path i)))] [Fintype ↥(namedRing X n)]
    (p:List (Factor R I s)) (r:Fin s→X)
    (hr:∀ k i,π (path i) (r k:R)=0) (hc:∀ i,Factor.corner i∈p) (hm:∀ k,Factor.mark k∈p)
    (hne:(p.map (fixedFactor (fun i=>e (path i)) (fun k=>(r k:R)))).prod≠0) :
    2^((Fintype.card (Label X (fun i=>π (path i))))^n*Nat.choose n s)≤Fintype.card ↥(namedRing X n) := by
  apply namedRing_card_lower p (fun i=>e (path i)) r hr hc hm hne
  intro τ U i
  exact named_path_selector π hs e he hemap L hL hn path τ U i
end NamedCRT
end RadicalPower
#print axioms RadicalPower.named_respects_projection
#print axioms RadicalPower.representative_projects
#print axioms RadicalPower.evalLocal_surj
#print axioms RadicalPower.evalLocal_at
#print axioms RadicalPower.evalLocal_distinct_kernels
#print axioms RadicalPower.named_local_selector
#print axioms RadicalPower.named_path_selector
#print axioms RadicalPower.named_radical_path_lower
