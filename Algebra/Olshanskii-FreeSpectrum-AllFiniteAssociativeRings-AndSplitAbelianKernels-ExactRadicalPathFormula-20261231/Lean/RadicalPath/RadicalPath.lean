import Mathlib.Tactic
import Mathlib.RingTheory.SimpleRing.Basic
import Mathlib.RingTheory.Nilpotent.Basic
open scoped BigOperators
namespace RadicalPath
section CRT
variable {C R S:Type*} [Ring C] [Ring R] [Ring S]
def surjImage (f:C→+*R) (hf:Function.Surjective f) (I:TwoSidedIdeal C) : TwoSidedIdeal R :=
  TwoSidedIdeal.mk' {y|∃ x∈I,f x=y}
    ⟨0,I.zero_mem,map_zero f⟩
    (by rintro x y ⟨a,ha,rfl⟩ ⟨b,hb,rfl⟩;exact ⟨a+b,I.add_mem ha hb,map_add f a b⟩)
    (by rintro x ⟨a,ha,rfl⟩;exact ⟨-a,I.neg_mem ha,map_neg f a⟩)
    (by rintro x y ⟨b,hb,rfl⟩;obtain ⟨a,rfl⟩:=hf x;exact ⟨a*b,I.mul_mem_left a b hb,map_mul f a b⟩)
    (by rintro x y ⟨a,ha,rfl⟩;obtain ⟨b,rfl⟩:=hf y;exact ⟨a*b,I.mul_mem_right a b ha,map_mul f a b⟩)
theorem mem_surjImage (f:C→+*R) (hf:Function.Surjective f) (I:TwoSidedIdeal C) (y:R) :
    y∈surjImage f hf I↔∃ x∈I,f x=y := by simp [surjImage]
theorem ker_inclusion_eq [IsSimpleRing S] [Nontrivial R] (f:C→+*R) (g:C→+*S)
    (hg:Function.Surjective g) (h:TwoSidedIdeal.ker g≤TwoSidedIdeal.ker f) :
    TwoSidedIdeal.ker g=TwoSidedIdeal.ker f := by
  apply le_antisymm h
  intro x hx
  by_contra hnot
  let I:=surjImage g hg (TwoSidedIdeal.ker f)
  have hmem:g x∈I:=(mem_surjImage g hg _ _).2 ⟨x,hx,rfl⟩
  have hne:g x≠0:=fun hh=>hnot ((TwoSidedIdeal.mem_ker g).2 hh)
  have h1:=IsSimpleRing.one_mem_of_ne_zero_mem I hne hmem
  obtain ⟨y,hy,hyg⟩:=(mem_surjImage g hg _ _).1 h1
  have hy':1-y∈TwoSidedIdeal.ker g:=(TwoSidedIdeal.mem_ker g).2 (by simp [hyg])
  have hfy:=(TwoSidedIdeal.mem_ker f).1 (h hy')
  have hyf:=(TwoSidedIdeal.mem_ker f).1 hy
  simp [hyf] at hfy
theorem distinct_ker_separates [IsSimpleRing R] [IsSimpleRing S] (f:C→+*R) (g:C→+*S)
    (hf:Function.Surjective f) (hg:Function.Surjective g)
    (hne:TwoSidedIdeal.ker f≠TwoSidedIdeal.ker g) :
    ∃ x:C,f x=1∧g x=0 := by
  have hn:¬TwoSidedIdeal.ker g≤TwoSidedIdeal.ker f:=fun hh=>hne (ker_inclusion_eq f g hg hh).symm
  obtain ⟨x,hx,hnot⟩:=SetLike.not_le_iff_exists.mp hn
  let I:=surjImage f hf (TwoSidedIdeal.ker g)
  have hmem:f x∈I:=(mem_surjImage f hf _ _).2 ⟨x,hx,rfl⟩
  have hne':f x≠0:=fun hh=>hnot ((TwoSidedIdeal.mem_ker f).2 hh)
  obtain ⟨y,hy,hyf⟩:=(mem_surjImage f hf _ _).1 (IsSimpleRing.one_mem_of_ne_zero_mem I hne' hmem)
  exact ⟨y,hyf,(TwoSidedIdeal.mem_ker g).1 hy⟩
variable {I:Type*} {S':I→Type*} [∀ i,Ring (S' i)] [∀ i,IsSimpleRing (S' i)]
theorem selector_finite (f:∀ i,C→+*S' i) (hs:∀ i,Function.Surjective (f i))
    (hk:∀ i j,i≠j→TwoSidedIdeal.ker (f i)≠TwoSidedIdeal.ker (f j))
    (i:I) (T:Finset I) (hi:i∉T) : ∃ x:C,f i x=1∧∀ j∈T,f j x=0 := by
  classical
  induction T using Finset.induction_on with
  | empty => exact ⟨1,map_one _,by simp⟩
  | @insert j T hj ih =>
    have hne:i≠j:=fun h=>hi (h ▸ Finset.mem_insert_self j T)
    obtain ⟨a,ha,hza⟩:=distinct_ker_separates (f i) (f j) (hs i) (hs j) (hk i j hne)
    obtain ⟨b,hb,hzb⟩:=ih (fun h=>hi (Finset.mem_insert_of_mem h))
    refine ⟨a*b,by simp [ha,hb],?_⟩
    intro k hk'
    rcases Finset.mem_insert.1 hk' with rfl|h
    · simp [hza]
    · simp [hzb k h]
theorem selector_all [Fintype I] (f:∀ i,C→+*S' i) (hs:∀ i,Function.Surjective (f i))
    (hk:∀ i j,i≠j→TwoSidedIdeal.ker (f i)≠TwoSidedIdeal.ker (f j))
    (i:I) : ∃ x:C, f i x=1∧∀ j≠i,f j x=0 := by
  classical
  obtain ⟨x,hx,hz⟩:=selector_finite f hs hk i (Finset.univ.erase i) (by simp)
  exact ⟨x,hx,fun j hj=>hz j (by simp [hj])⟩
theorem crt_surjective [Fintype I] (f:∀ i,C→+*S' i) (hs:∀ i,Function.Surjective (f i))
    (hk:∀ i j,i≠j→TwoSidedIdeal.ker (f i)≠TwoSidedIdeal.ker (f j)) :
    Function.Surjective (fun x:C=>fun i=>f i x) := by
  classical
  intro y
  choose a ha using selector_all f hs hk
  choose b hb using fun i=>hs i (y i)
  refine ⟨∑ i:I,a i*b i,?_⟩
  funext i
  change f i (∑ j:I,a j*b j)=y i
  rw [map_sum]
  rw [Finset.sum_eq_single i]
  · simp [(ha i).1,hb]
  · intro j _ hj
    simp [(ha j).2 i (Ne.symm hj)]
  · simp
end CRT
section Lift
variable {C R:Type*} [Ring C] [Ring R]
def defect (a:C) : C := a^2-a
def improve (a:C) : C := 3*a^2-2*a^3
theorem defect_improve (a:C) : defect (improve a)=(defect a)^2*(4*defect a-3) := by
  unfold improve defect
  noncomm_ring
theorem defect_commute (a:C) : Commute ((defect a)^2) (4*defect a-3) := by
  change (defect a)^2*(4*defect a-3)=(4*defect a-3)*(defect a)^2
  noncomm_ring
theorem improve_pow_nil (a:C) (n:ℕ) (hn:0<n) (ha:(defect a)^(n+1)=0) :
    (defect (improve a))^n=0 := by
  rw [defect_improve,(defect_commute a).mul_pow,←pow_mul,
    pow_eq_zero_of_le (by omega : n+1≤2*n) ha,zero_mul]
theorem improve_map (f:C→+*R) (a:C) (h:f a*f a=f a) : f (improve a)=f a := by
  have h2:(f a)^2=f a:=by simpa [pow_two] using h
  have h3:(f a)^3=f a:=by rw [pow_succ,h2,h]
  simp only [improve,map_sub,map_mul,map_ofNat,map_pow,h2,h3]
  noncomm_ring
theorem improve_corner_left (a e:C) (h:e*a=a) : e*improve a=improve a := by
  have h2:e*a^2=a^2:=by rw [pow_two,←mul_assoc,h]
  have h3:e*a^3=a^3:=by rw [pow_succ,←mul_assoc,h2]
  unfold improve
  rw [mul_sub,←mul_assoc,show e*3=3*e by noncomm_ring,mul_assoc,h2,
    ←mul_assoc,show e*2=2*e by noncomm_ring,mul_assoc,h3]
theorem improve_corner_right (a e:C) (h:a*e=a) : improve a*e=improve a := by
  have h2:a^2*e=a^2:=by rw [pow_two,mul_assoc,h]
  have h3:a^3*e=a^3:=by rw [pow_succ,mul_assoc,h]
  unfold improve
  rw [sub_mul,mul_assoc,h2,mul_assoc,h3]
theorem lift_idem_corner_pow (f:C→+*R) (e:C) :
    ∀ n (a:C),e*a=a→a*e=a→f a*f a=f a→(defect a)^n=0→
      ∃ b:C,e*b=b∧b*e=b∧b*b=b∧f b=f a := by
  intro n
  induction n with
  | zero =>
    intro a hl hr hf hn
    have hz:(1:C)=0:=by simpa using hn
    have ha:a=0:=by rw [←one_mul a,hz,zero_mul]
    exact ⟨a,hl,hr,by simp [ha],rfl⟩
  | succ n ih =>
    intro a hl hr hf hn
    by_cases h:n=0
    · subst n
      have hd:defect a=0:=by simpa using hn
      exact ⟨a,hl,hr,sub_eq_zero.mp (by simpa [defect,pow_two] using hd),rfl⟩
    · have hmap:=improve_map f a hf
      obtain ⟨b,hbl,hbr,hbi,hbf⟩:=ih (improve a) (improve_corner_left a e hl)
        (improve_corner_right a e hr) (by rw [hmap];exact hf) (improve_pow_nil a n (Nat.pos_of_ne_zero h) hn)
      exact ⟨b,hbl,hbr,hbi,hbf.trans hmap⟩
theorem lift_idem_corner (f:C→+*R) (hn:∀ x,f x=0→IsNilpotent x)
    (e a:C) (hl:e*a=a) (hr:a*e=a) (hf:f a*f a=f a) :
    ∃ b:C,e*b=b∧b*e=b∧b*b=b∧f b=f a := by
  have hz:f (defect a)=0:=by simp [defect,pow_two,hf]
  obtain ⟨n,hn'⟩:=hn _ hz
  exact lift_idem_corner_pow f e n a hl hr hf hn'
theorem lift_idem (f:C→+*R) (hs:Function.Surjective f)
    (hn:∀ x,f x=0→IsNilpotent x) (r:R) (hr:r*r=r) :
    ∃ b:C,b*b=b∧f b=r := by
  obtain ⟨a,rfl⟩:=hs r
  obtain ⟨b,_,_,hbi,hbf⟩:=lift_idem_corner f hn 1 a (one_mul a) (mul_one a) hr
  exact ⟨b,hbi,hbf⟩
variable {I:Type*}
def OrthogonalOn (T:Finset I) (e:I→C) : Prop :=
    (∀ i∈T,e i*e i=e i)∧∀ i∈T,∀ j∈T,i≠j→e i*e j=0
theorem orthogonal_sum_left (T:Finset I) (e:I→C) (h:OrthogonalOn T e)
    (i:I) (hi:i∈T) : e i*(∑ j∈T,e j)=e i := by
  classical
  rw [Finset.mul_sum,Finset.sum_eq_single i]
  · exact h.1 i hi
  · intro j hj hjne
    exact h.2 i hi j hj hjne.symm
  · exact fun hfalse=>(hfalse hi).elim
theorem orthogonal_sum_right (T:Finset I) (e:I→C) (h:OrthogonalOn T e)
    (i:I) (hi:i∈T) : (∑ j∈T,e j)*e i=e i := by
  classical
  rw [Finset.sum_mul,Finset.sum_eq_single i]
  · exact h.1 i hi
  · intro j hj hjne
    exact h.2 j hj i hi hjne
  · exact fun hfalse=>(hfalse hi).elim
theorem orthogonal_sum_idem (T:Finset I) (e:I→C) (h:OrthogonalOn T e) :
    (∑ i∈T,e i)*(∑ i∈T,e i)=∑ i∈T,e i := by
  rw [Finset.sum_mul]
  exact Finset.sum_congr rfl (fun i hi=>orthogonal_sum_left T e h i hi)
theorem orthogonal_lift_finite (f:C→+*R) (hs:Function.Surjective f) (hn:∀ x,f x=0→IsNilpotent x)
    (r:I→R) (T:Finset I) (hr:OrthogonalOn T r) :
    ∃ e:I→C,OrthogonalOn T e∧∀ i∈T,f (e i)=r i := by
  classical
  induction T using Finset.induction_on with
  | empty => exact ⟨fun _=>0,by simp [OrthogonalOn]⟩
  | @insert i T hi ih =>
    have ht:OrthogonalOn T r:=⟨fun j hj=>hr.1 j (Finset.mem_insert_of_mem hj),
        fun j hj k hk hne=>hr.2 j (Finset.mem_insert_of_mem hj) k (Finset.mem_insert_of_mem hk) hne⟩
    obtain ⟨e,he,hem⟩:=ih ht
    let c:=1-∑ j∈T,e j
    have hci:c*c=c:=by
      dsimp [c]
      have hh:=orthogonal_sum_idem T e he
      noncomm_ring [hh]
    have hleft:∀ j∈T,c*e j=0:=by
      intro j hj
      dsimp [c]
      rw [sub_mul,one_mul,orthogonal_sum_right T e he j hj,sub_self]
    have hright:∀ j∈T,e j*c=0:=by
      intro j hj
      dsimp [c]
      rw [mul_sub,mul_one,orthogonal_sum_left T e he j hj,sub_self]
    have hfc:f c=1-∑ j∈T,r j:=by
      simp only [c,map_sub,map_one,map_sum]
      congr 1
      exact Finset.sum_congr rfl hem
    have hri:r i*r i=r i:=hr.1 i (Finset.mem_insert_self _ _)
    have hfl:f c*r i=r i:=by
      rw [hfc,sub_mul,one_mul,Finset.sum_mul]
      have hh:(∑ j∈T,r j*r i)=0:=Finset.sum_eq_zero (fun j hj=>hr.2 j (Finset.mem_insert_of_mem hj) i (Finset.mem_insert_self _ _) (fun h=>hi (h ▸ hj)))
      rw [hh,sub_zero]
    have hfr:r i*f c=r i:=by
      rw [hfc,mul_sub,mul_one,Finset.mul_sum]
      have hh:(∑ j∈T,r i*r j)=0:=Finset.sum_eq_zero (fun j hj=>hr.2 i (Finset.mem_insert_self _ _) j (Finset.mem_insert_of_mem hj) (fun h=>hi (h ▸ hj)))
      rw [hh,sub_zero]
    obtain ⟨a,ha⟩:=hs (r i)
    have hca:f (c*a*c)=r i:=by rw [map_mul,map_mul,ha,hfl,hfr]
    obtain ⟨b,hbl,hbr,hbi,hbf⟩:=lift_idem_corner f hn c (c*a*c)
      (by rw [←mul_assoc,←mul_assoc,hci]) (by rw [mul_assoc (c*a),hci]) (by rw [hca,hri])
    have hfb:f b=r i:=hbf.trans hca
    have hbL:∀ j∈T,b*e j=0:=by intro j hj;rw [←hbr, mul_assoc, hleft j hj,mul_zero]
    have hbR:∀ j∈T,e j*b=0:=by intro j hj;rw [←hbl,←mul_assoc,hright j hj,zero_mul]
    let E:I→C:=fun j=>if j=i then b else e j
    have Ei:E i=b:=by simp [E]
    have Et:∀ j∈T,E j=e j:=by intro j hj;have hne:j≠i:=fun h=>hi (h ▸ hj);simp [E,hne]
    refine ⟨E,⟨?_,?_⟩,?_⟩
    · intro j hj
      rcases Finset.mem_insert.1 hj with rfl|hj
      · rw [Ei];exact hbi
      · rw [Et j hj];exact he.1 j hj
    · intro j hj k hk hne
      rcases Finset.mem_insert.1 hj with hj'|hj'
      · subst j
        rcases Finset.mem_insert.1 hk with hk'|hk'
        · subst k;exact (hne rfl).elim
        · rw [Ei,Et k hk'];exact hbL k hk'
      · rcases Finset.mem_insert.1 hk with hk'|hk'
        · subst k;rw [Et j hj',Ei];exact hbR j hj'
        · rw [Et j hj',Et k hk'];exact he.2 j hj' k hk' hne
    · intro j hj
      rcases Finset.mem_insert.1 hj with rfl|hj
      · rw [Ei];exact hfb
      · rw [Et j hj];exact hem j hj
def CompleteOrthogonal [Fintype I] (e:I→C) : Prop :=
    OrthogonalOn Finset.univ e∧∑ i:I,e i=1
theorem orthogonal_lift_complete [Fintype I] (f:C→+*R) (hs:Function.Surjective f)
    (hn:∀ x,f x=0→IsNilpotent x) (r:I→R) (hr:CompleteOrthogonal r) :
    ∃ e:I→C,CompleteOrthogonal e∧∀ i,f (e i)=r i := by
  obtain ⟨e,he,hem⟩:=orthogonal_lift_finite f hs hn r Finset.univ hr.1
  let z:=1-∑ i:I,e i
  have hfz:f z=0:=by
    dsimp [z]
    rw [map_sub,map_one,map_sum,Finset.sum_congr rfl hem,hr.2,sub_self]
  have hzi:IsIdempotentElem z:=by
    change z*z=z
    dsimp [z]
    have hh:=orthogonal_sum_idem Finset.univ e he
    noncomm_ring [hh]
  have hz:=hzi.eq_zero_of_isNilpotent (hn z hfz)
  exact ⟨e,⟨he,by exact (sub_eq_zero.mp hz).symm⟩,fun i=>hem i (Finset.mem_univ _)⟩
theorem orthogonal_conjugacy [Fintype I] (f:C→+*R) (hn:∀ x,f x=0→IsNilpotent x)
    (e E:I→C) (he:CompleteOrthogonal e) (hE:CompleteOrthogonal E)
    (hf:∀ i,f (E i)=f (e i)) :
    ∃ u:Cˣ,f (u:C)=1 ∧ ∀ i,E i=(u:C)*e i*(↑u⁻¹:C) := by
  classical
  let a:=∑ i:I,E i*e i
  have ha:f a=1:=by
    dsimp [a]
    rw [map_sum]
    calc
      _=∑ i:I,f (e i):=by
        apply Finset.sum_congr rfl
        intro i _
        rw [map_mul,hf,←map_mul,he.1.1 i (Finset.mem_univ _)]
      _=1:=by rw [←map_sum,he.2,map_one]
  have hnil:=hn (a-1) (by simp [ha])
  have hu:IsUnit a:=by simpa using hnil.isUnit_add_one
  let u:=hu.unit
  have huc:(u:C)=a:=hu.unit_spec
  refine ⟨u,by rw [huc,ha],?_⟩
  intro i
  have hl:E i*a=E i*e i:=by
    dsimp [a]
    rw [Finset.mul_sum,Finset.sum_eq_single i]
    · rw [←mul_assoc,hE.1.1 i (Finset.mem_univ _)]
    · intro j _ hjne
      rw [←mul_assoc,hE.1.2 i (Finset.mem_univ _) j (Finset.mem_univ _) hjne.symm,zero_mul]
    · simp
  have hr:a*e i=E i*e i:=by
    dsimp [a]
    rw [Finset.sum_mul,Finset.sum_eq_single i]
    · rw [mul_assoc,he.1.1 i (Finset.mem_univ _)]
    · intro j _ hjne
      rw [mul_assoc,he.1.2 j (Finset.mem_univ _) i (Finset.mem_univ _) hjne,mul_zero]
    · simp
  have hh:E i*(u:C)=(u:C)*e i:=by rw [huc,hl,hr]
  rw [←hh,mul_assoc,Units.mul_inv, mul_one]
theorem nilpotent_idempotent_zero (f:C→+*R) (hn:∀ x,f x=0→IsNilpotent x)
    (e:C) (he:e*e=e) (h:f e=0) : e=0 :=
  IsIdempotentElem.eq_zero_of_isNilpotent he (hn e h)
end Lift
section Product
variable {I C:Type*} [Ring C] {S:I→Type*} [∀ i,Ring (S i)]
def productHom (f:∀ i,C→+*S i) : C→+*(∀ i,S i) where
  toFun x i:=f i x
  map_one':=by funext i;simp
  map_zero':=by funext i;simp
  map_mul':=by intro x y;funext i;simp
  map_add':=by intro x y;funext i;simp
noncomputable def coordinateIdem (i:I) : ∀ j,S j := fun j=> @ite (S j) (j=i) (Classical.propDecidable _) 1 0
theorem coordinateIdem_complete [Fintype I] : CompleteOrthogonal (coordinateIdem (S:=S)) := by
  classical
  refine ⟨⟨?_,?_⟩,?_⟩
  · intro i _
    funext j
    change coordinateIdem (S:=S) i j*coordinateIdem (S:=S) i j=coordinateIdem (S:=S) i j
    by_cases h:j=i <;> simp [coordinateIdem,h]
  · intro i _ j _ hij
    funext k
    change coordinateIdem (S:=S) i k*coordinateIdem (S:=S) j k=0
    by_cases h:k=i
    · simp [coordinateIdem,h,hij]
    · simp [coordinateIdem,h]
  · funext j
    rw [Finset.sum_apply,Finset.sum_eq_single j]
    · simp [coordinateIdem]
    · intro i _ hi
      simp [coordinateIdem,hi.symm]
    · simp
theorem crt_lift_selectors [Fintype I] [∀ i,IsSimpleRing (S i)] (f:∀ i,C→+*S i)
    (hs:∀ i,Function.Surjective (f i)) (hk:∀ i j,i≠j→TwoSidedIdeal.ker (f i)≠TwoSidedIdeal.ker (f j))
    (hn:∀ x,(∀ i,f i x=0)→IsNilpotent x) :
    ∃ e:I→C,CompleteOrthogonal e∧∀ i j,f j (e i)=coordinateIdem i j := by
  have hsurj:Function.Surjective (productHom f):=crt_surjective f hs hk
  have hnil:∀ x,productHom f x=0→IsNilpotent x:=by
    intro x hx
    apply hn x
    intro i
    exact congrFun hx i
  obtain ⟨e,he,hem⟩:=orthogonal_lift_complete (productHom f) hsurj hnil coordinateIdem coordinateIdem_complete
  exact ⟨e,he,fun i j=>congrFun (hem i) j⟩
end Product
section Rows
variable {I A:Type*} [DecidableEq I] [AddCommGroup A]
def BinaryIndependent (F:I→I→A) (T:Finset I) : Prop :=
    ∀ U V:Finset I,U⊆T→V⊆T→(∑ j∈U,F j)=(∑ j∈V,F j)→U=V
theorem subset_sum_at_row (F:I→I→A) (a:I) (U:Finset I)
    (hz:∀ j∈U,j≠a→F j a=0) :
    (∑ j∈U,F j) a=if a∈U then F a a else 0 := by
  rw [Finset.sum_apply]
  by_cases ha:a∈U
  · rw [if_pos ha,Finset.sum_eq_single a]
    · intro j hj hne
      exact hz j hj hne
    · exact fun h=>(h ha).elim
  · rw [if_neg ha]
    exact Finset.sum_eq_zero fun j hj=>hz j hj (fun h=>ha (h ▸ hj))
theorem independent_insert (F:I→I→A) (a:I) (T:Finset I)
    (hne:F a a≠0) (hz:∀ j∈T,F j a=0) (hT:BinaryIndependent F T) :
    BinaryIndependent F (insert a T) := by
  classical
  intro U V hU hV he
  have hu:∀ j∈U,j≠a→F j a=0:=by
    intro j hj hne'
    exact hz j ((Finset.mem_insert.1 (hU hj)).resolve_left hne')
  have hv:∀ j∈V,j≠a→F j a=0:=by
    intro j hj hne'
    exact hz j ((Finset.mem_insert.1 (hV hj)).resolve_left hne')
  have hh:=congrFun he a
  rw [subset_sum_at_row F a U hu,subset_sum_at_row F a V hv] at hh
  have hmem:a∈U↔a∈V:=by
    by_cases hu':a∈U <;> by_cases hv':a∈V <;> simp [hu',hv',hne,hne.symm] at hh ⊢
  have hsub:∀ W:Finset I,W⊆insert a T→W.erase a⊆T:=by
    intro W hW j hj
    obtain ⟨hne',hj'⟩:=Finset.mem_erase.1 hj
    exact (Finset.mem_insert.1 (hW hj')).resolve_left hne'
  have herase:(∑ j∈U.erase a,F j)=(∑ j∈V.erase a,F j):=by
    by_cases hau:a∈U
    · have hav:=hmem.1 hau
      exact add_right_cancel (by rw [Finset.sum_erase_add _ _ hau,Finset.sum_erase_add _ _ hav,he])
    · have hav:a∉V:=fun h=>hau (hmem.2 h)
      rwa [Finset.erase_eq_of_notMem hau,Finset.erase_eq_of_notMem hav]
  have hre:=hT (U.erase a) (V.erase a) (hsub U hU) (hsub V hV) herase
  ext j
  by_cases hj:j=a
  · subst j;exact hmem
  · have h:=Finset.ext_iff.1 hre j
    simpa [Finset.mem_erase,hj] using h
theorem triangular_binary_packing [DecidableEq A] (F:I→I→A) (b:ℕ) (S:Finset I)
    (hdiag:∀ i∈S,F i i≠0)
    (hrow:∀ i∈S,((S.filter fun j=>F j i≠0)).card≤b) :
    ∃ T⊆S,BinaryIndependent F T∧S.card≤b*T.card := by
  classical
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    by_cases hem:S.Nonempty
    · obtain ⟨a,ha⟩:=hem
      let D:=S.filter (fun j=>F j a≠0)
      let S':=S\D
      have haD:a∈D:=Finset.mem_filter.2 ⟨ha,hdiag a ha⟩
      have hD:D⊆S:=Finset.filter_subset _ _
      have hsub:S'⊆S:=Finset.sdiff_subset
      have hss:S'⊂S:=Finset.ssubset_iff_subset_ne.2 ⟨hsub,fun h=>by
        have hmem:a∈S':=h.symm ▸ ha
        exact (Finset.mem_sdiff.1 hmem).2 haD⟩
      have hrow':∀ i∈S',(S'.filter (fun j=>F j i≠0)).card≤b:=by
        intro i hi
        exact (Finset.card_le_card (Finset.filter_subset_filter _ hsub)).trans (hrow i (hsub hi))
      obtain ⟨T,hT,hind,hsize⟩:=ih S' hss (fun i hi=>hdiag i (hsub hi)) hrow'
      have haT:a∉T:=fun hh=>(Finset.mem_sdiff.1 (hT hh)).2 haD
      have hz:∀ j∈T,F j a=0:=by
        intro j hj
        by_contra hne
        obtain ⟨hjs,hjD⟩:=Finset.mem_sdiff.1 (hT hj)
        exact hjD (Finset.mem_filter.2 ⟨hjs,hne⟩)
      refine ⟨insert a T,Finset.insert_subset ha (hT.trans hsub),independent_insert F a T (hdiag a ha) hz hind,?_⟩
      have hc: S'.card+D.card=S.card:=by
        dsimp [S']
        exact Finset.card_sdiff_add_card_eq_card hD
      have hd:D.card≤b:=hrow a ha
      rw [Finset.card_insert_of_notMem haT,Nat.mul_succ]
      omega
    · have h:S=∅:=Finset.not_nonempty_iff_eq_empty.1 hem
      subst S
      refine ⟨∅,Finset.Subset.refl _,?_,by simp⟩
      intro U V hU hV _
      have hU':U=∅:=Finset.subset_empty.1 hU
      have hV':V=∅:=Finset.subset_empty.1 hV
      exact hU'.trans hV'.symm
omit [DecidableEq I] in
theorem binary_sum_card (F:I→I→A) (T:Finset I) (h:BinaryIndependent F T)
    [DecidableEq (I→A)] :
    (T.powerset.image (fun U=>∑ j∈U,F j)).card=2^T.card := by
  rw [Finset.card_image_of_injOn,Finset.card_powerset]
  intro U hU V hV he
  exact h U V (Finset.mem_powerset.1 hU) (Finset.mem_powerset.1 hV) he
theorem label_binary_packing {K:Type*} [DecidableEq K] [DecidableEq A]
    (F:Finset K→Finset K→A) (labels:Finset K→Finset K) (S:Finset (Finset K)) (r s:ℕ)
    (hsize:∀ i∈S,i.card=s) (hlabels:∀ i∈S,(labels i).card=r)
    (hdiag:∀ i∈S,F i i≠0)
    (hsupport:∀ i∈S,∀ j∈S,F j i≠0→j⊆labels i) :
    ∃ T⊆S,BinaryIndependent F T∧S.card≤Nat.choose r s*T.card := by
  classical
  apply triangular_binary_packing F (Nat.choose r s) S hdiag
  intro i hi
  have hh:S.filter (fun j=>F j i≠0)⊆(labels i).powersetCard s:=by
    intro j hj
    obtain ⟨hjs,hjne⟩:=Finset.mem_filter.1 hj
    exact Finset.mem_powersetCard.2 ⟨hsupport i hi j hjs hjne,hsize j hjs⟩
  calc
    _≤((labels i).powersetCard s).card:=Finset.card_le_card hh
    _=Nat.choose r s:=by rw [Finset.card_powersetCard,hlabels i hi]
end Rows
section PathWords
variable {C R I L:Type*} [Ring C] [Ring R]
def pathWord (e:L→C) : List (L×C)→L→C
  | [],i=>e i
  | (j,b)::p,i=>e j*b*pathWord e p i
theorem absent_idem_zero {S:I→Type*} [∀ i,Ring (S i)] (E:L→C) (hE:∀ l,E l*E l=E l)
    (g:C→+*R) (f:∀ i,R→+*S i) (hn:∀ x,(∀ i,f i x=0)→IsNilpotent x)
    (A:I→L) [DecidableEq L] (hsem:∀ l i,f i (g (E l))=(if A i=l then 1 else 0))
    (l:L) (habs:∀ i,A i≠l) : g (E l)=0 := by
  apply IsIdempotentElem.eq_zero_of_isNilpotent
  · change g (E l)*g (E l)=g (E l)
    rw [←map_mul,hE]
  · apply hn
    intro i
    rw [hsem,if_neg (habs i)]
theorem pathWord_support (E:L→C) (g:C→+*R) (A:I→L)
    (habs:∀ l,(∀ i,A i≠l)→g (E l)=0) (p:List (L×C)) (i:L)
    (hn:g (pathWord E p i)≠0) :
    (∃ j,A j=i)∧∀ l∈p.map Prod.fst,∃ j,A j=l := by
  classical
  induction p with
  | nil =>
    refine ⟨?_,by simp⟩
    by_contra hh
    push Not at hh
    exact hn (habs i hh)
  | cons x p ih =>
    rcases x with ⟨l,b⟩
    have hh:g (E l)*g b*g (pathWord E p i)≠0:=by simpa [pathWord] using hn
    have htail:g (pathWord E p i)≠0:=fun he=>hh (by rw [he,mul_zero])
    obtain ⟨hfinal,hrest⟩:=ih htail
    refine ⟨hfinal,?_⟩
    intro k hk
    simp only [List.map_cons,List.mem_cons] at hk
    rcases hk with rfl|hk
    · by_contra he
      push Not at he
      exact hh (by rw [habs k he,zero_mul,zero_mul])
    · exact hrest k hk
theorem pathWord_lift (E:L→C) (e:I→R) (g:C→+*R) (hg:Function.Surjective g)
    (A:I→L) (u:Rˣ) (he:∀ i,g (E (A i))=(u:R)*e i*(↑u⁻¹:R))
    (p:List (I×R)) (i:I) :
    ∃ q:List (L×C),q.map Prod.fst=p.map (fun x=>A x.1)∧
      g (pathWord E q (A i))=(u:R)*pathWord e p i*(↑u⁻¹:R) := by
  induction p with
  | nil => exact ⟨[],rfl,he i⟩
  | cons x p ih =>
    rcases x with ⟨j,r⟩
    obtain ⟨b,hb⟩:=hg ((u:R)*r*(↑u⁻¹:R))
    obtain ⟨q,hq,hqv⟩:=ih
    refine ⟨(A j,b)::q,by simp [hq],?_⟩
    simp only [pathWord,map_mul,he,hb,hqv]
    simp [mul_assoc,←mul_assoc (↑u⁻¹:R) (u:R),Units.inv_mul]
theorem pathWord_nonzero_lift (E:L→C) (e:I→R) (g:C→+*R) (hg:Function.Surjective g)
    (A:I→L) (u:Rˣ) (he:∀ i,g (E (A i))=(u:R)*e i*(↑u⁻¹:R))
    (p:List (I×R)) (i:I) (hn:pathWord e p i≠0) :
    ∃ q:List (L×C),q.map Prod.fst=p.map (fun x=>A x.1)∧g (pathWord E q (A i))≠0 := by
  obtain ⟨q,hq,hv⟩:=pathWord_lift E e g hg A u he p i
  refine ⟨q,hq,?_⟩
  intro hh
  rw [hv] at hh
  have heq:=congrArg (fun z:R=>(↑u⁻¹:R)*z*(u:R)) hh
  apply hn
  simpa [mul_assoc,←mul_assoc (↑u⁻¹:R) (u:R),←mul_assoc (u:R) (↑u⁻¹:R)] using heq
theorem local_selectors_complete [Fintype I] [Fintype L] [DecidableEq L]
    {S:I→Type*} [∀ i,Ring (S i)]
    (E:L→C) (hE:CompleteOrthogonal E) (g:C→+*R) (f:∀ i,R→+*S i)
    (hn:∀ x,(∀ i,f i x=0)→IsNilpotent x) (A:I→L) (hA:Function.Injective A)
    (hsem:∀ l i,f i (g (E l))=(if A i=l then 1 else 0)) :
    CompleteOrthogonal (fun i=>g (E (A i))) := by
  classical
  refine ⟨⟨?_,?_⟩,?_⟩
  · intro i _
    rw [←map_mul,hE.1.1 _ (Finset.mem_univ _)]
  · intro i _ j _ hne
    rw [←map_mul,hE.1.2 _ (Finset.mem_univ _) _ (Finset.mem_univ _) (fun he=>hne (hA he)),map_zero]
  · have hh:∑ l:L,g (E l)=1:=by rw [←map_sum,hE.2,map_one]
    rw [←hh]
    calc
      _=∑ l∈Finset.univ.image A,g (E l):=by
        rw [Finset.sum_image]
        exact fun i _ j _ he=>hA he
      _=_:=by
        apply Finset.sum_subset (Finset.subset_univ _)
        intro l _ hl
        apply absent_idem_zero E (fun l=>hE.1.1 l (Finset.mem_univ _)) g f hn A hsem
        intro i he
        exact hl (Finset.mem_image.2 ⟨i,Finset.mem_univ _,he⟩)
theorem local_path_word_witness [Fintype I] [Fintype L] [DecidableEq L]
    {S:I→Type*} [∀ i,Ring (S i)]
    (E:L→C) (hE:CompleteOrthogonal E) (g:C→+*R) (hg:Function.Surjective g)
    (f:∀ i,R→+*S i) (hn:∀ x,(∀ i,f i x=0)→IsNilpotent x)
    (A:I→L) (hA:Function.Injective A)
    (hsem:∀ l i,f i (g (E l))=(if A i=l then 1 else 0))
    (e:I→R) (he:CompleteOrthogonal e) (hemap:∀ i j,f j (e i)=coordinateIdem i j)
    (p:List (I×R)) (i:I) (hp:pathWord e p i≠0) :
    ∃ q:List (L×C),q.map Prod.fst=p.map (fun x=>A x.1)∧g (pathWord E q (A i))≠0 := by
  classical
  have hlocal:=local_selectors_complete E hE g f hn A hA hsem
  have hnil:∀ x,productHom f x=0→IsNilpotent x:=fun x h=>hn x (fun i=>congrFun h i)
  have hmap:∀ i,productHom f (g (E (A i)))=productHom f (e i):=by
    intro i
    funext j
    change f j (g (E (A i)))=f j (e i)
    rw [hsem,hemap]
    by_cases h:j=i
    · subst j;simp [coordinateIdem]
    · have hne:A j≠A i:=fun he=>h (hA he)
      simp [coordinateIdem,h,hne]
  obtain ⟨u,_,hu⟩:=orthogonal_conjugacy (productHom f) hnil e (fun i=>g (E (A i))) he hlocal hmap
  exact pathWord_nonzero_lift E e g hg A u hu p i hp
end PathWords
end RadicalPath
#print axioms RadicalPath.mem_surjImage
#print axioms RadicalPath.ker_inclusion_eq
#print axioms RadicalPath.distinct_ker_separates
#print axioms RadicalPath.selector_finite
#print axioms RadicalPath.selector_all
#print axioms RadicalPath.crt_surjective
#print axioms RadicalPath.defect_improve
#print axioms RadicalPath.defect_commute
#print axioms RadicalPath.improve_pow_nil
#print axioms RadicalPath.improve_map
#print axioms RadicalPath.improve_corner_left
#print axioms RadicalPath.improve_corner_right
#print axioms RadicalPath.lift_idem_corner_pow
#print axioms RadicalPath.lift_idem_corner
#print axioms RadicalPath.lift_idem
#print axioms RadicalPath.orthogonal_sum_left
#print axioms RadicalPath.orthogonal_sum_right
#print axioms RadicalPath.orthogonal_sum_idem
#print axioms RadicalPath.orthogonal_lift_finite
#print axioms RadicalPath.orthogonal_lift_complete
#print axioms RadicalPath.orthogonal_conjugacy
#print axioms RadicalPath.nilpotent_idempotent_zero
#print axioms RadicalPath.coordinateIdem_complete
#print axioms RadicalPath.crt_lift_selectors
#print axioms RadicalPath.subset_sum_at_row
#print axioms RadicalPath.independent_insert
#print axioms RadicalPath.triangular_binary_packing
#print axioms RadicalPath.binary_sum_card
#print axioms RadicalPath.label_binary_packing
#print axioms RadicalPath.absent_idem_zero
#print axioms RadicalPath.pathWord_support
#print axioms RadicalPath.pathWord_lift
#print axioms RadicalPath.pathWord_nonzero_lift
#print axioms RadicalPath.local_selectors_complete
#print axioms RadicalPath.local_path_word_witness
