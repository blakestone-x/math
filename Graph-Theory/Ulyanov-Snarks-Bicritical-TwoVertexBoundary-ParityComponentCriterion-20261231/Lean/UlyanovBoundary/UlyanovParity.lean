import UlyanovIncidence
open scoped BigOperators
namespace UlyanovParity
open UlyanovIncidence
noncomputable section
abbrev F4 := ZMod 4
variable {V E:Type*} [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E]
def degree (G:Graph V E) (F:Finset E) (v:V) : ℕ :=
    ∑ e∈F,((if G.src e=v then 1 else 0)+(if G.dst e=v then 1 else 0))
def cubic (G:Graph V E) : Prop := ∀ v,degree G Finset.univ v=3
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem degree_cast (G:Graph V E) (F:Finset E) (v:V) :
    (degree G F v:F2)=inc G F (fun _=>1) v := by
  unfold degree inc coeff delta
  push_cast
  simp
omit [Fintype V] in
theorem degree_split (G:Graph V E) (F:Finset E) (v:V) :
    degree G F v+degree G Fᶜ v=degree G Finset.univ v := by
  unfold degree
  exact Finset.sum_add_sum_compl F _
omit [Fintype V] in
theorem inc_split (G:Graph V E) (F:Finset E) (f:E→F2) (v:V) :
    inc G F f v+inc G Fᶜ f v=inc G Finset.univ f v := by
  unfold inc
  exact Finset.sum_add_sum_compl F _
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem inc_congr (G:Graph V E) (F:Finset E) (f g:E→F2) (h:∀ e∈F,f e=g e) (v:V) :
    inc G F f v=inc G F g v := by
  unfold inc
  exact Finset.sum_congr rfl (fun e he=>by rw [h e he])
theorem component_complement_degree (G:Graph V E) (F:Finset E) (hc:cubic G) (v:V) :
    ∑ a∈component G F v,(degree G Fᶜ a:F2)=(component G F v).card := by
  have hdeg:∀ a:V,(degree G F a:F2)+(degree G Fᶜ a:F2)=1 := by
    intro a
    have hh:=congrArg (fun n:ℕ=>(n:F2)) (degree_split G F a)
    push_cast at hh
    rw [hc] at hh
    exact hh.trans (by decide)
  have hh:∑ a∈component G F v,((degree G F a:F2)+(degree G Fᶜ a:F2))=∑ _a∈component G F v,(1:F2) :=
    Finset.sum_congr rfl (fun a _=>hdeg a)
  rw [Finset.sum_add_distrib] at hh
  simp only [degree_cast G F,inc_component_zero,zero_add,Finset.sum_const,nsmul_eq_mul,mul_one] at hh
  exact hh
def labelFirst (F:Finset E) (e:E) : F2 := if e∈F then 1 else 0
def labelSecond (F:Finset E) (t:E→F2) (e:E) : F2 := if e∈F then t e else 1
omit [Fintype V] in
theorem first_bound (G:Graph V E) (F:Finset E) (v:V) :
    inc G Finset.univ (labelFirst F) v=(degree G F v:F2) := by
  rw [←inc_split G F]
  rw [inc_congr G F _ (fun _=>1) (by intro e he;simp [labelFirst,he]),
    inc_congr G Fᶜ _ (fun _=>0) (by intro e he;simp [labelFirst,Finset.mem_compl.1 he]),inc_zero,add_zero,degree_cast]
omit [Fintype V] in
theorem second_bound (G:Graph V E) (F:Finset E) (t:E→F2) (v:V) :
    inc G Finset.univ (labelSecond F t) v=inc G F t v+(degree G Fᶜ v:F2) := by
  rw [←inc_split G F]
  rw [inc_congr G F _ t (by intro e he;simp [labelSecond,he]),
    inc_congr G Fᶜ _ (fun _=>1) (by intro e he;simp [labelSecond,Finset.mem_compl.1 he]),degree_cast]
def Flow2F (G:Graph V E) (F:Finset E) (p q:V→F2) : Prop :=
    ∃ t:E→F2,(∀ v,inc G Finset.univ (labelFirst F) v=p v)∧(∀ v,inc G Finset.univ (labelSecond F t) v=q v)
def Criteria2 (G:Graph V E) (F:Finset E) (p q:V→F2) : Prop :=
    (∀ v,(degree G F v:F2)=p v)∧∀ v,∑ a∈component G F v,q a=(component G F v).card
theorem flow2_criterion (G:Graph V E) (F:Finset E) (p q:V→F2) (hc:cubic G) :
    Flow2F G F p q↔Criteria2 G F p q := by
  constructor
  · rintro ⟨t,hp,hq⟩
    refine ⟨fun v=>(first_bound G F v).symm.trans (hp v),?_⟩
    intro v
    calc _=∑ a∈component G F v,(inc G F t a+(degree G Fᶜ a:F2)) :=
       Finset.sum_congr rfl (fun a _=>(hq a).symm.trans (second_bound G F t a))
      _=_ := by rw [Finset.sum_add_distrib,inc_component_zero,zero_add,component_complement_degree G F hc]
  · rintro ⟨hp,hq⟩
    let r(a:V):F2:=q a-(degree G Fᶜ a:F2)
    have hr:∀ v,∑ a∈component G F v,r a=0 := by
      intro v;unfold r
      rw [Finset.sum_sub_distrib,hq,component_complement_degree G F hc,sub_self]
    obtain ⟨t,ht⟩:=(inc_surjective_components G F r).2 hr
    refine ⟨t,fun v=>(first_bound G F v).trans (hp v),?_⟩
    intro v
    rw [second_bound,ht]
    simp [r]
def Admissible2 (G:Graph V E) (p q:V→F2) : Prop :=
    ∃ f g:E→F2,(∀ e,f e≠0∨g e≠0)∧(∀ v,inc G Finset.univ f v=p v)∧(∀ v,inc G Finset.univ g v=q v)
theorem nonzero_bit : ∀ a:F2,a≠0→a=1 := by decide
omit [Fintype V] in
theorem admissible2_flow (G:Graph V E) (p q:V→F2) :
    Admissible2 G p q↔∃ F:Finset E,Flow2F G F p q := by
  classical
  constructor
  · rintro ⟨f,g,hfg,hp,hq⟩
    let F:Finset E:=Finset.univ.filter (fun e=>f e≠0)
    have hf:∀ e,labelFirst F e=f e := by
      intro e;by_cases he:f e=0
      · simp [F,labelFirst,he]
      · simp [F,labelFirst,nonzero_bit _ he]
    have hg:∀ e,labelSecond F g e=g e := by
      intro e;by_cases he:f e=0
      · have hh:=nonzero_bit (g e) ((hfg e).resolve_left (by simp [he]))
        simp [F,labelSecond,he,hh]
      · simp [F,labelSecond,he]
    exact ⟨F,g,fun v=>(inc_congr G Finset.univ _ _ (fun e _=>hf e) v).trans (hp v),
      fun v=>(inc_congr G Finset.univ _ _ (fun e _=>hg e) v).trans (hq v)⟩
  · rintro ⟨F,t,hp,hq⟩
    refine ⟨labelFirst F,labelSecond F t,?_,hp,hq⟩
    intro e
    by_cases h:e∈F <;> simp [labelFirst,labelSecond,h]
theorem admissible2_criterion (G:Graph V E) (p q:V→F2) (hc:cubic G) :
    Admissible2 G p q↔∃ F:Finset E,Criteria2 G F p q := by
  rw [admissible2_flow]
  exact exists_congr (fun F=>flow2_criterion G F p q hc)

def parity : F4→+*F2 := ZMod.castHom (by decide : 2∣4) F2
def evenLift : F2→+F4 where
  toFun a := if a=0 then 0 else 2
  map_zero' := by decide
  map_add' := by decide
def bitLift (a:F2) : F4 := if a=0 then 0 else 1
theorem parity_bit : ∀ a:F2,parity (bitLift a)=a := by decide
theorem parity_even : ∀ a:F2,parity (evenLift a)=0 := by decide
theorem evenLift_injective : Function.Injective evenLift := by
  have h:∀ a b:F2,evenLift a=evenLift b→a=b := by decide
  exact fun _ _=>h _ _
theorem evenLift_ker : ∀ a:F4,parity a=0↔∃ b:F2,evenLift b=a := by decide
theorem evenLift_neg : ∀ a:F2,-evenLift a=evenLift a := by decide
theorem odd_repr : ∀ a:F4,parity a=1↔∃ b:F2,1+evenLift b=a := by decide
theorem even_nonzero : ∀ a:F4,parity a=0→a≠0→a=2 := by decide
theorem odd_nonzero : ∀ a:F2,(1:F4)+evenLift a≠0 := by decide
theorem parity_one : parity (1:F4)=1 := by decide
theorem parity_two : parity (2:F4)=0 := by decide
theorem evenLift_one : evenLift (1:F2)=2 := by decide
theorem neg_bit : ∀ a:F2,-a=a := by decide
theorem evenLift_nat (n:ℕ) : evenLift (n:F2)=2*(n:F4) := by
  induction n with
  | zero => simp
  | succ n ih => push_cast;rw [map_add,ih,evenLift_one];ring
def signedCoeff (G:Graph V E) (e:E) (v:V) : F4 :=
    (if G.src e=v then 1 else 0)-(if G.dst e=v then 1 else 0)
def boundary4 (G:Graph V E) (F:Finset E) (f:E→F4) (v:V) : F4 :=
    ∑ e∈F,signedCoeff G e v*f e
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem coeff_parity (G:Graph V E) (e:E) (v:V) : parity (signedCoeff G e v)=coeff G e v := by
  unfold signedCoeff coeff delta
  by_cases h1:G.src e=v <;> by_cases h2:G.dst e=v <;> simp [h1,h2]
  all_goals decide
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem boundary_parity (G:Graph V E) (F:Finset E) (f:E→F4) (v:V) :
    parity (boundary4 G F f v)=inc G F (fun e=>parity (f e)) v := by
  simp [boundary4,inc,map_sum,map_mul,coeff_parity]
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem coeff_lift (G:Graph V E) (e:E) (v:V) (t:F2) :
    signedCoeff G e v*evenLift t=evenLift (coeff G e v*t) := by
  unfold signedCoeff coeff delta
  by_cases h1:G.src e=v <;> by_cases h2:G.dst e=v <;> simp [h1,h2,evenLift_neg]
  · have hh:(1:F2)+1=0:=by decide
    rw [hh,zero_mul,map_zero]
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem boundary_lift (G:Graph V E) (F:Finset E) (t:E→F2) (v:V) :
    boundary4 G F (fun e=>evenLift (t e)) v=evenLift (inc G F t v) := by
  simp [boundary4,inc,coeff_lift,map_sum]
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem boundary_add (G:Graph V E) (F:Finset E) (f g:E→F4) (v:V) :
    boundary4 G F (fun e=>f e+g e) v=boundary4 G F f v+boundary4 G F g v := by
  simp [boundary4,mul_add,Finset.sum_add_distrib]
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem boundary_congr (G:Graph V E) (F:Finset E) (f g:E→F4) (h:∀ e∈F,f e=g e) (v:V) :
    boundary4 G F f v=boundary4 G F g v := by
  unfold boundary4
  exact Finset.sum_congr rfl (fun e he=>by rw [h e he])
omit [Fintype V] in
theorem boundary_split (G:Graph V E) (F:Finset E) (f:E→F4) (v:V) :
    boundary4 G F f v+boundary4 G Fᶜ f v=boundary4 G Finset.univ f v := by
  unfold boundary4
  exact Finset.sum_add_sum_compl F _
omit [Fintype E] [DecidableEq E] in
theorem signed_component_zero (G:Graph V E) (F:Finset E) (f:E→F4) (v:V) :
    ∑ a∈component G F v,boundary4 G F f a=0 := by
  unfold boundary4
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro e he
  rw [←Finset.sum_mul]
  have hh:∑ a∈component G F v,signedCoeff G e a=0 := by
    unfold signedCoeff
    rw [Finset.sum_sub_distrib,Finset.sum_ite_eq,Finset.sum_ite_eq]
    by_cases h:G.src e∈component G F v
    · simp [h,(edge_same_component G F v e he).1 h]
    · have hh:G.dst e∉component G F v:=fun hp=>h ((edge_same_component G F v e he).2 hp)
      simp [h,hh]
  rw [hh,zero_mul]
def baseLabel (F:Finset E) (e:E) : F4 := if e∈F then 1 else 2
def labels4 (F:Finset E) (t:E→F2) (e:E) : F4 := if e∈F then 1+evenLift (t e) else 2
omit [Fintype V] in
theorem base_parity (G:Graph V E) (F:Finset E) (v:V) :
    parity (boundary4 G Finset.univ (baseLabel F) v)=(degree G F v:F2) := by
  rw [boundary_parity,←first_bound]
  apply inc_congr
  intro e _
  by_cases h:e∈F <;> simp [baseLabel,labelFirst,h,parity_one,parity_two]
theorem base_component (G:Graph V E) (F:Finset E) (hc:cubic G) (v:V) :
    ∑ a∈component G F v,boundary4 G Finset.univ (baseLabel F) a=2*((component G F v).card:F4) := by
  have he:∀ a,boundary4 G Finset.univ (baseLabel F) a=
      boundary4 G F (fun _=>1) a+evenLift (inc G Fᶜ (fun _=>1) a) := by
    intro a
    rw [←boundary_split G F,boundary_congr G F _ (fun _=>1) (by intro e he;simp [baseLabel,he]),
      boundary_congr G Fᶜ _ (fun _=>evenLift (1:F2)) (by intro e he;simp [baseLabel,Finset.mem_compl.1 he,evenLift_one]),
      boundary_lift]
  simp only [he,Finset.sum_add_distrib,signed_component_zero,zero_add,←map_sum,←degree_cast]
  rw [component_complement_degree G F hc,evenLift_nat]
omit [Fintype V] in
theorem labels4_bound (G:Graph V E) (F:Finset E) (t:E→F2) (v:V) :
    boundary4 G Finset.univ (labels4 F t) v=boundary4 G Finset.univ (baseLabel F) v+evenLift (inc G F t v) := by
  let g(e:E):F4:=if e∈F then evenLift (t e) else 0
  have he:∀ e,labels4 F t e=baseLabel F e+g e:=by intro e;by_cases h:e∈F <;> simp [labels4,baseLabel,g,h]
  rw [boundary_congr G Finset.univ _ _ (fun e _=>he e),boundary_add,←boundary_split G F (fun e=>g e),
    boundary_congr G F _ (fun e=>evenLift (t e)) (by intro e he;simp [g,he]),boundary_lift,
    boundary_congr G Fᶜ _ (fun _=>0) (by intro e he;simp [g,Finset.mem_compl.1 he])]
  simp [boundary4]
def Flow4F (G:Graph V E) (F:Finset E) (b:V→F4) : Prop :=
    ∃ t:E→F2,∀ v,boundary4 G Finset.univ (labels4 F t) v=b v
def Criteria4 (G:Graph V E) (F:Finset E) (b:V→F4) : Prop :=
    (∀ v,(degree G F v:F2)=parity (b v))∧
      ∀ v,∑ a∈component G F v,b a=2*((component G F v).card:F4)
theorem flow4_criterion (G:Graph V E) (F:Finset E) (b:V→F4) (hc:cubic G) :
    Flow4F G F b↔Criteria4 G F b := by
  constructor
  · rintro ⟨t,ht⟩
    refine ⟨?_,?_⟩
    · intro v
      rw [←ht,labels4_bound,map_add,base_parity,parity_even,add_zero]
    · intro v
      simp only [←ht,labels4_bound,Finset.sum_add_distrib,←map_sum,inc_component_zero,map_zero,add_zero]
      exact base_component G F hc v
  · rintro ⟨hp,hb⟩
    have hr:∀ v,∃ r:F2,evenLift r=b v-boundary4 G Finset.univ (baseLabel F) v := by
      intro v
      apply (evenLift_ker _).1
      rw [map_sub,base_parity,hp,sub_self]
    choose r hr using hr
    have hzero:∀ v,∑ a∈component G F v,r a=0 := by
      intro v;apply evenLift_injective
      rw [map_sum,map_zero]
      simp only [hr,Finset.sum_sub_distrib,hb,base_component G F hc,sub_self]
    obtain ⟨t,ht⟩:=(inc_surjective_components G F r).2 hzero
    refine ⟨t,?_⟩
    intro v
    rw [labels4_bound,ht,hr]
    ring
def Admissible4 (G:Graph V E) (b:V→F4) : Prop :=
    ∃ f:E→F4,(∀ e,f e≠0)∧∀ v,boundary4 G Finset.univ f v=b v
omit [Fintype V] in
theorem admissible4_flow (G:Graph V E) (b:V→F4) :
    Admissible4 G b↔∃ F:Finset E,Flow4F G F b := by
  classical
  constructor
  · rintro ⟨f,hf,hb⟩
    let F:Finset E:=Finset.univ.filter (fun e=>parity (f e)=1)
    have ht:∀ e,∃ t:F2,e∈F→1+evenLift t=f e := by
      intro e
      by_cases he:e∈F
      · obtain ⟨t,ht⟩:=(odd_repr (f e)).1 (Finset.mem_filter.1 he).2
        exact ⟨t,fun _=>ht⟩
      · exact ⟨0,fun hh=>(he hh).elim⟩
    choose t ht using ht
    refine ⟨F,t,?_⟩
    intro v
    rw [boundary_congr G Finset.univ _ f ?_]
    · exact hb v
    · intro e _
      by_cases he:e∈F
      · simp [labels4,he,ht e he]
      · have hpar:parity (f e)=0 := by
          by_contra hh
          exact he (Finset.mem_filter.2 ⟨Finset.mem_univ _,nonzero_bit _ hh⟩)
        simp [labels4,he,even_nonzero _ hpar (hf e)]
  · rintro ⟨F,t,ht⟩
    refine ⟨labels4 F t,?_,ht⟩
    intro e
    by_cases he:e∈F
    · simp [labels4,he,odd_nonzero]
    · simp [labels4,he]
      decide
theorem admissible4_criterion (G:Graph V E) (b:V→F4) (hc:cubic G) :
    Admissible4 G b↔∃ F:Finset E,Criteria4 G F b := by
  rw [admissible4_flow]
  exact exists_congr (fun F=>flow4_criterion G F b hc)

def correspondence (p q h:V→F2) (v:V) : F4 := bitLift (p v)+evenLift (q v+h v)
omit [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E] in
theorem parity_correspondence (p q h:V→F2) (v:V) :
    parity (correspondence p q h v)=p v := by rw [correspondence,map_add,parity_bit,parity_even,add_zero]
omit [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E] in
theorem parity_slice_bijection (p h:V→F2) (b:V→F4)
    (hb:∀ v,parity (b v)=p v) : ∃! q:V→F2,correspondence p q h=b := by
  classical
  have hr:∀ v,∃ r:F2,evenLift r=b v-bitLift (p v) := by
    intro v
    apply (evenLift_ker _).1
    rw [map_sub,parity_bit,hb,sub_self]
  choose r hr using hr
  let q(v:V):F2:=r v-h v
  refine ⟨q,?_,?_⟩
  · funext v
    unfold correspondence q
    rw [sub_add_cancel,hr]
    ring
  · intro q' hq'
    funext v
    have he:=congrFun hq' v
    unfold correspondence at he
    have hr':evenLift (q' v+h v)=evenLift (r v) := by rw [hr];linear_combination he
    have hh:=evenLift_injective hr'
    dsimp [q]
    rw [←hh,add_sub_cancel_right]
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem sum_delta (S:Finset V) (u:V) : ∑ a∈S,delta u a=(if u∈S then 1 else 0) := by
  unfold delta;rw [Finset.sum_ite_eq]
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem bitLift_delta (u a:V) : bitLift (delta u a)=(if u=a then 1 else 0) := by
  by_cases he:u=a <;> simp [delta,bitLift,he]
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem pair_bit (u v a:V) (hne:u≠v) :
    bitLift (delta u a+delta v a)=bitLift (delta u a)+bitLift (delta v a) := by
  by_cases h1:u=a <;> by_cases h2:v=a
  · exact (hne (h1.trans h2.symm)).elim
  · simp [delta,bitLift,h1,h2]
  · simp [delta,bitLift,h1,h2]
  · simp [delta,bitLift,h1,h2]
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem pair_sum_correspondence (S:Finset V) (u v:V) (hne:u≠v) (q:V→F2)
    (hmem:u∈S↔v∈S) :
    ∑ a∈S,correspondence (fun a=>delta u a+delta v a) q (delta u) a=evenLift (∑ a∈S,q a) := by
  unfold correspondence
  simp only [pair_bit u v _ hne,Finset.sum_add_distrib,←map_sum,map_add,sum_delta]
  simp only [bitLift_delta]
  rw [Finset.sum_ite_eq,Finset.sum_ite_eq]
  by_cases hu:u∈S
  · have hv:=hmem.1 hu
    simp [hu,hv,evenLift_one]
    have hh:(2:F4)+2=0:=by decide
    linear_combination hh
  · have hv:v∉S:=fun h=>hu (hmem.2 h)
    simp [hu,hv]
omit [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E] in
theorem zero_sum_correspondence (S:Finset V) (q:V→F2) :
    ∑ a∈S,correspondence (fun _=>0) q (fun _=>0) a=evenLift (∑ a∈S,q a) := by
  simp [correspondence,bitLift,map_sum]
omit [Fintype E] [DecidableEq E] in
theorem pair_component_both (G:Graph V E) (F:Finset E) (u v a:V)
    (hp:∀ w,(degree G F w:F2)=delta u w+delta v w) :
    u∈component G F a↔v∈component G F a := by
  have hh:∑ w∈component G F a,(delta u w+delta v w)=0 := by
    simp only [←hp,degree_cast]
    exact inc_component_zero G F (fun _=>1) a
  rw [Finset.sum_add_distrib,sum_delta,sum_delta] at hh
  by_cases hu:u∈component G F a <;> by_cases hv:v∈component G F a <;> simp [hu,hv] at hh ⊢
omit [Fintype E] [DecidableEq E] in
theorem criteria2_4_zero (G:Graph V E) (F:Finset E) (q:V→F2) :
    Criteria2 G F (fun _=>0) q↔Criteria4 G F (correspondence (fun _=>0) q (fun _=>0)) := by
  unfold Criteria2 Criteria4
  simp only [parity_correspondence,zero_sum_correspondence,←evenLift_nat]
  exact and_congr_right' (forall_congr' (fun a=>evenLift_injective.eq_iff.symm))
omit [Fintype E] [DecidableEq E] in
theorem criteria2_4_pair (G:Graph V E) (F:Finset E) (u v:V) (hne:u≠v) (q:V→F2) :
    Criteria2 G F (fun a=>delta u a+delta v a) q↔
      Criteria4 G F (correspondence (fun a=>delta u a+delta v a) q (delta u)) := by
  unfold Criteria2 Criteria4
  simp only [parity_correspondence]
  constructor
  · rintro ⟨hp,hq⟩
    refine ⟨hp,fun a=>?_⟩
    rw [pair_sum_correspondence _ u v hne q (pair_component_both G F u v a hp),hq,evenLift_nat]
  · rintro ⟨hp,hb⟩
    refine ⟨hp,fun a=>?_⟩
    apply evenLift_injective
    rw [evenLift_nat,←hb a,pair_sum_correspondence _ u v hne q (pair_component_both G F u v a hp)]
theorem all_even_correspondence (G:Graph V E) (q:V→F2) (hc:cubic G) :
    Admissible2 G (fun _=>0) q↔Admissible4 G (correspondence (fun _=>0) q (fun _=>0)) := by
  rw [admissible2_criterion G _ _ hc,admissible4_criterion G _ hc]
  exact exists_congr (fun F=>criteria2_4_zero G F q)
theorem two_odd_correspondence (G:Graph V E) (u v:V) (hne:u≠v) (q:V→F2) (hc:cubic G) :
    Admissible2 G (fun a=>delta u a+delta v a) q↔
      Admissible4 G (correspondence (fun a=>delta u a+delta v a) q (delta u)) := by
  rw [admissible2_criterion G _ _ hc,admissible4_criterion G _ hc]
  exact exists_congr (fun F=>criteria2_4_pair G F u v hne q)

def support (p:V→F2) : Finset V := Finset.univ.filter (fun v=>p v≠0)
omit [Fintype E] [DecidableEq V] [DecidableEq E] in
theorem support_card_parity (p:V→F2) : ∑ v:V,p v=((support p).card:F2) := by
  have he:∀ v,p v=if p v≠0 then 1 else 0 := by
    intro v;by_cases hv:p v=0
    · simp [hv]
    · simp [nonzero_bit _ hv]
  calc _=∑ v:V,(if p v≠0 then 1 else 0) := Finset.sum_congr rfl (fun v _=>he v)
    _=_ := by unfold support;rw [←Finset.sum_filter];simp
omit [Fintype E] [DecidableEq V] [DecidableEq E] in
theorem zero_support (p:V→F2) (h:(support p).card=0) : p=fun _=>0 := by
  have he:support p=∅:=Finset.card_eq_zero.1 h
  funext v
  by_contra hv
  have hh:v∈support p:=by simp [support,hv]
  rw [he] at hh
  exact Finset.notMem_empty v hh
omit [Fintype E] [DecidableEq E] in
theorem two_support (p:V→F2) (h:(support p).card=2) :
    ∃ u v:V,u≠v∧p=(fun a=>delta u a+delta v a) := by
  obtain ⟨u,v,hne,hF⟩:=Finset.card_eq_two.1 h
  have hu:p u≠0:=by
    have hh:u∈support p:=by rw [hF];simp
    simpa [support] using hh
  have hv:p v≠0:=by
    have hh:v∈support p:=by rw [hF];simp
    simpa [support] using hh
  refine ⟨u,v,hne,?_⟩
  funext a
  by_cases h1:a=u
  · subst a;simp [delta,hne.symm,nonzero_bit _ hu]
  · by_cases h2:a=v
    · subst a;simp [delta,hne,nonzero_bit _ hv]
    · have hz:p a=0:=by
        by_contra hn
        have hh:a∈support p:=by simp [support,hn]
        rw [hF] at hh
        simp [h1,h2] at hh
      simp [delta,Ne.symm h1,Ne.symm h2,hz]
omit [Fintype E] [DecidableEq E] in
theorem support_at_most_two (p:V→F2) (hsmall:(support p).card≤2) (heven:∑ v:V,p v=0) :
    p=(fun _=>0)∨∃ u v:V,u≠v∧p=(fun a=>delta u a+delta v a) := by
  rw [support_card_parity] at heven
  by_cases h0:(support p).card=0
  · exact Or.inl (zero_support p h0)
  · have h2:(support p).card=2:=by
      by_contra hn
      have h1:(support p).card=1:=by omega
      rw [h1] at heven
      exact one_ne_zero heven
    exact Or.inr (two_support p h2)
theorem support_two_slice (G:Graph V E) (p:V→F2) (hc:cubic G)
    (hsmall:(support p).card≤2) (heven:∑ v:V,p v=0) :
    ∃ h:V→F2,(∀ q:V→F2,Admissible2 G p q↔Admissible4 G (correspondence p q h))∧
      (∀ q:V→F2,∑ v:V,correspondence p q h v=evenLift (∑ v:V,q v)) := by
  rcases support_at_most_two p hsmall heven with hp|⟨u,v,hne,hp⟩
  · subst p
    exact ⟨fun _=>0,fun q=>all_even_correspondence G q hc,fun q=>zero_sum_correspondence Finset.univ q⟩
  · subst p
    exact ⟨delta u,fun q=>two_odd_correspondence G u v hne q hc,fun q=>pair_sum_correspondence Finset.univ u v hne q (by simp)⟩
end
end UlyanovParity

#print axioms UlyanovParity.degree_cast
#print axioms UlyanovParity.degree_split
#print axioms UlyanovParity.inc_split
#print axioms UlyanovParity.inc_congr
#print axioms UlyanovParity.component_complement_degree
#print axioms UlyanovParity.first_bound
#print axioms UlyanovParity.second_bound
#print axioms UlyanovParity.flow2_criterion
#print axioms UlyanovParity.nonzero_bit
#print axioms UlyanovParity.admissible2_flow
#print axioms UlyanovParity.admissible2_criterion
#print axioms UlyanovParity.parity_bit
#print axioms UlyanovParity.parity_even
#print axioms UlyanovParity.evenLift_injective
#print axioms UlyanovParity.evenLift_ker
#print axioms UlyanovParity.evenLift_neg
#print axioms UlyanovParity.odd_repr
#print axioms UlyanovParity.even_nonzero
#print axioms UlyanovParity.odd_nonzero
#print axioms UlyanovParity.parity_one
#print axioms UlyanovParity.parity_two
#print axioms UlyanovParity.evenLift_one
#print axioms UlyanovParity.neg_bit
#print axioms UlyanovParity.evenLift_nat
#print axioms UlyanovParity.coeff_parity
#print axioms UlyanovParity.boundary_parity
#print axioms UlyanovParity.coeff_lift
#print axioms UlyanovParity.boundary_lift
#print axioms UlyanovParity.boundary_add
#print axioms UlyanovParity.boundary_congr
#print axioms UlyanovParity.boundary_split
#print axioms UlyanovParity.signed_component_zero
#print axioms UlyanovParity.base_parity
#print axioms UlyanovParity.base_component
#print axioms UlyanovParity.labels4_bound
#print axioms UlyanovParity.flow4_criterion
#print axioms UlyanovParity.admissible4_flow
#print axioms UlyanovParity.admissible4_criterion
#print axioms UlyanovParity.parity_correspondence
#print axioms UlyanovParity.parity_slice_bijection
#print axioms UlyanovParity.sum_delta
#print axioms UlyanovParity.bitLift_delta
#print axioms UlyanovParity.pair_bit
#print axioms UlyanovParity.pair_sum_correspondence
#print axioms UlyanovParity.zero_sum_correspondence
#print axioms UlyanovParity.pair_component_both
#print axioms UlyanovParity.criteria2_4_zero
#print axioms UlyanovParity.criteria2_4_pair
#print axioms UlyanovParity.all_even_correspondence
#print axioms UlyanovParity.two_odd_correspondence
#print axioms UlyanovParity.support_card_parity
#print axioms UlyanovParity.zero_support
#print axioms UlyanovParity.two_support
#print axioms UlyanovParity.support_at_most_two
#print axioms UlyanovParity.support_two_slice
