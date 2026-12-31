import UlyanovParity
open scoped BigOperators
namespace UlyanovColor
open UlyanovIncidence UlyanovParity
noncomputable section
variable {V E:Type*} [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E]
def loopless (G:Graph V E) : Prop := ∀ e,G.src e≠G.dst e
def incidEdges (G:Graph V E) (F:Finset E) (v:V) : Finset E :=
    F.filter (fun e=>G.src e=v∨G.dst e=v)
def colorEdges (c:E→Fin 3) (k:Fin 3) : Finset E := Finset.univ.filter (fun e=>c e=k)
def colorDeg (G:Graph V E) (c:E→Fin 3) (k:Fin 3) (v:V) : ℕ :=
    degree G (colorEdges c k) v
def inner (U:Finset V) (G:Graph V E) (e:E) : Prop := G.src e∉U∧G.dst e∉U
def innerEdges (G:Graph V E) (U:Finset V) (v:V) : Finset E :=
    by classical exact (incidEdges G Finset.univ v).filter (inner U G)
def DeletedColor (G:Graph V E) (U:Finset V) : Prop :=
    ∃ c:E→Fin 3,∀ v∉U,Set.InjOn c (↑(innerEdges G U v))
def InteriorColor (G:Graph V E) (U:Finset V) : Prop :=
    ∃ c:E→Fin 3,∀ v∉U,∀ k:Fin 3,colorDeg G c k v=1
def ProperColor (G:Graph V E) : Prop := ∃ c:E→Fin 3,∀ v k,colorDeg G c k v=1
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem degree_card (G:Graph V E) (F:Finset E) (v:V) (h:loopless G) :
    degree G F v=(incidEdges G F v).card := by
  unfold degree incidEdges
  rw [Finset.card_filter]
  apply Finset.sum_congr rfl
  intro e he
  by_cases h1:G.src e=v <;> by_cases h2:G.dst e=v <;> simp [h1,h2]
  exact (h e (h1.trans h2.symm)).elim
omit [Fintype V] [DecidableEq E] in
theorem color_degree_card (G:Graph V E) (c:E→Fin 3) (k:Fin 3) (v:V) (h:loopless G) :
    colorDeg G c k v=((incidEdges G Finset.univ v).filter (fun e=>c e=k)).card := by
  unfold colorDeg
  rw [degree_card G _ _ h]
  congr 1
  ext e
  simp [incidEdges,colorEdges,and_comm]
theorem finite_extend_injective {A C:Type*} [DecidableEq A] [DecidableEq C] [Fintype C]
    (S T:Finset A) (hTS:T⊆S) (c:A→C) (hc:Set.InjOn c ↑T) (hcard:S.card=Fintype.card C) :
    ∃ f:A→C,Set.InjOn f ↑S∧∀ a∈T,f a=c a := by
  classical
  let D:=S\T
  let R:Finset C:=Finset.univ\T.image c
  have hD:D.card=S.card-T.card:=Finset.card_sdiff_of_subset hTS
  have hR:R.card=Fintype.card C-T.card:=by
    unfold R
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ,Finset.card_image_of_injOn hc]
  let e : {a:A//a∈D}≃{b:C//b∈R} :=
    Fintype.equivOfCardEq (by rw [Fintype.card_coe,Fintype.card_coe,hD,hR,hcard])
  let f(a:A):C:=if ha:a∈D then (e ⟨a,ha⟩).val else c a
  refine ⟨f,?_,?_⟩
  · intro a ha b hb hab
    by_cases haD:a∈D <;> by_cases hbD:b∈D
    · have he : (e ⟨a,haD⟩).val=(e ⟨b,hbD⟩).val := by simpa [f,haD,hbD] using hab
      exact congrArg Subtype.val (e.injective (Subtype.ext he))
    · have hbT:b∈T:=by
        by_contra hh;exact hbD (Finset.mem_sdiff.2 ⟨hb,hh⟩)
      have he : (e ⟨a,haD⟩).val=c b := by simpa [f,haD,hbD] using hab
      have hmem := (e ⟨a,haD⟩).property
      have hnot := (Finset.mem_sdiff.1 hmem).2
      exact (hnot (he.symm ▸ Finset.mem_image_of_mem c hbT)).elim
    · have haT:a∈T:=by
        by_contra hh;exact haD (Finset.mem_sdiff.2 ⟨ha,hh⟩)
      have he : c a=(e ⟨b,hbD⟩).val := by simpa [f,haD,hbD] using hab
      have hmem := (e ⟨b,hbD⟩).property
      have hnot := (Finset.mem_sdiff.1 hmem).2
      exact (hnot (he ▸ Finset.mem_image_of_mem c haT)).elim
    · have haT:a∈T:=by by_contra hh;exact haD (Finset.mem_sdiff.2 ⟨ha,hh⟩)
      have hbT:b∈T:=by by_contra hh;exact hbD (Finset.mem_sdiff.2 ⟨hb,hh⟩)
      exact hc haT hbT (by simpa [f,haD,hbD] using hab)
  · intro a ha
    have hh:a∉D:=fun h=>(Finset.mem_sdiff.1 h).2 ha
    simp [f,hh]
omit [Fintype V] [DecidableEq E] in
theorem proper_color_at (G:Graph V E) (c:E→Fin 3) (v:V) (hg:cubic G) (hn:loopless G) :
    Set.InjOn c ↑(incidEdges G Finset.univ v)↔∀ k:Fin 3,colorDeg G c k v=1 := by
  classical
  let S:=incidEdges G Finset.univ v
  have hS:S.card=3:=(degree_card G Finset.univ v hn).symm.trans (hg v)
  constructor
  · intro hi k
    have him:(S.image c).card=3:=by rw [Finset.card_image_of_injOn hi,hS]
    have he:S.image c=Finset.univ:=Finset.eq_univ_of_card _ (by rw [Fintype.card_fin];exact him)
    obtain ⟨e,he,hce⟩:=Finset.mem_image.1 (he.symm ▸ Finset.mem_univ k)
    have hs:(S.filter (fun f=>c f=k))={e}:=by
      ext f
      simp only [Finset.mem_filter,Finset.mem_singleton]
      exact ⟨fun h=>hi h.1 he (h.2.trans hce.symm),fun h=>h.symm ▸ ⟨he,hce⟩⟩
    rw [color_degree_card G c k v hn]
    change (S.filter (fun f=>c f=k)).card=1
    rw [hs,Finset.card_singleton]
  · intro h a ha b hb hab
    have hh: (S.filter (fun e=>c e=c a)).card=1 := (color_degree_card G c (c a) v hn).symm.trans (h _)
    apply (Finset.card_le_one.1 (le_of_eq hh)) a (Finset.mem_filter.2 ⟨ha,rfl⟩) b (Finset.mem_filter.2 ⟨hb,hab.symm⟩)
omit [Fintype V] in
theorem deletion_extend (G:Graph V E) (U:Finset V) (hc:cubic G) (hn:loopless G) :
    DeletedColor G U↔InteriorColor G U := by
  classical
  constructor
  · rintro ⟨c,hc'⟩
    have hlocal:∀ v:V,∃ f:E→Fin 3,v∉U→
        Set.InjOn f ↑(incidEdges G Finset.univ v)∧∀ e∈innerEdges G U v,f e=c e := by
      intro v
      by_cases hv:v∈U
      · exact ⟨c,fun h=>(h hv).elim⟩
      · obtain ⟨f,hf,hagree⟩:=finite_extend_injective (incidEdges G Finset.univ v) (innerEdges G U v)
          (by unfold innerEdges;exact Finset.filter_subset _ _) c (hc' v hv) (by rw [←degree_card G _ _ hn,hc,Fintype.card_fin])
        exact ⟨f,fun _=>⟨hf,hagree⟩⟩
    choose f hf using hlocal
    let c'(e:E):Fin 3:=if G.src e∉U∧G.dst e∈U then f (G.src e) e else
      if G.src e∈U∧G.dst e∉U then f (G.dst e) e else c e
    have hagree:∀ v∉U,∀ e∈incidEdges G Finset.univ v,c' e=f v e := by
      intro v hv e he
      have hinc:(G.src e=v∨G.dst e=v):=(Finset.mem_filter.1 he).2
      rcases hinc with hs|ht
      · by_cases h:G.dst e∈U
        · simp [c',hs,hv,h]
        · have hh:e∈innerEdges G U v:=by unfold innerEdges;exact Finset.mem_filter.2 ⟨he,⟨hs.symm ▸ hv,h⟩⟩
          simp [c',hs,hv,h,(hf v hv).2 e hh]
      · by_cases h:G.src e∈U
        · simp [c',ht,hv,h]
        · have hh:e∈innerEdges G U v:=by unfold innerEdges;exact Finset.mem_filter.2 ⟨he,⟨h,ht.symm ▸ hv⟩⟩
          simp [c',ht,hv,h,(hf v hv).2 e hh]
    refine ⟨c',fun v hv=> (proper_color_at G c' v hc hn).1 ?_⟩
    intro e he e' he' hh
    exact (hf v hv).1 he he' ((hagree v hv e he).symm.trans (hh.trans (hagree v hv e' he')))
  · rintro ⟨c,h⟩
    refine ⟨c,fun v hv=>?_⟩
    exact ((proper_color_at G c v hc hn).2 (h v hv)).mono (by unfold innerEdges;exact Finset.filter_subset _ _)

omit [Fintype V] [DecidableEq E] in
theorem color_degree_sum (G:Graph V E) (c:E→Fin 3) (v:V) :
    ∑ k:Fin 3,colorDeg G c k v=degree G Finset.univ v := by
  unfold colorDeg degree colorEdges
  simp only [Finset.sum_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e _
  rw [Finset.sum_ite_eq]
  simp
omit [Fintype V] [DecidableEq E] in
theorem color_inc (G:Graph V E) (c:E→Fin 3) (f:Fin 3→F2) (v:V) :
    inc G Finset.univ (fun e=>f (c e)) v=∑ k:Fin 3,(colorDeg G c k v:F2)*f k := by
  unfold colorDeg
  simp only [degree_cast,inc,colorEdges,Finset.sum_filter,Finset.sum_mul,ite_mul,zero_mul,mul_one]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e _
  rw [Finset.sum_ite_eq]
  simp
omit [Fintype E] [DecidableEq E] in
theorem degree_global_sum (G:Graph V E) (F:Finset E) :
    ∑ v:V,degree G F v=2*F.card := by
  unfold degree
  rw [Finset.sum_comm]
  simp [Finset.sum_add_distrib,Finset.sum_ite_eq,Nat.mul_comm]
omit [DecidableEq E] in
theorem even_order (G:Graph V E) (hc:cubic G) : (Fintype.card V:F2)=0 := by
  have hh:=degree_global_sum G Finset.univ
  unfold cubic at hc
  simp only [hc,Finset.sum_const,Finset.card_univ,nsmul_eq_mul] at hh
  have he:=congrArg (fun n:ℕ=>(n:F2)) hh
  push_cast at he
  have h3:(3:F2)=1:=by decide
  have h2:(2:F2)=0:=by decide
  rw [h3,h2,mul_one,zero_mul] at he
  exact he
omit [DecidableEq E] in
theorem color_same_parity (G:Graph V E) (u v:V) (hne:u≠v) (c:E→Fin 3)
    (hc:cubic G) (hi:∀ a∉({u,v}:Finset V),∀ k:Fin 3,colorDeg G c k a=1) (k:Fin 3) :
    (colorDeg G c k u:F2)=(colorDeg G c k v:F2) := by
  classical
  let U:Finset V:=Finset.univ.erase u
  let S:Finset V:=U.erase v
  let r(a:V):F2:=(colorDeg G c k a:F2)
  have hu:u∈(Finset.univ:Finset V):=Finset.mem_univ _
  have hv:v∈U:=Finset.mem_erase.2 ⟨hne.symm,Finset.mem_univ _⟩
  have hU:U.card+1=Fintype.card V:=by rw [show U.card=(Finset.univ.erase u).card from rfl,Finset.card_erase_of_mem hu,Finset.card_univ];have h:0<Fintype.card V:=Fintype.card_pos_iff.2 ⟨u⟩;omega
  have hS:S.card+1=U.card:=by rw [show S.card=(U.erase v).card from rfl,Finset.card_erase_of_mem hv];have h:=Finset.card_pos.2 ⟨v,hv⟩;omega
  have hcast:(S.card:F2)=0 := by
    have hh:S.card+2=Fintype.card V:=by omega
    have he:=congrArg (fun n:ℕ=>(n:F2)) hh
    push_cast at he
    have h2:(2:F2)=0:=by decide
    rw [h2,add_zero,even_order G hc] at he
    exact he
  have hsum:∑ a∈S,r a=0 := by
    have hh:∀ a∈S,r a=1 := by
      intro a ha
      have h1:a≠v:=(Finset.mem_erase.1 ha).1
      have h2:a≠u:=(Finset.mem_erase.1 (Finset.mem_erase.1 ha).2).1
      unfold r
      rw [hi a (by simp [h1,h2]) k]
      rfl
    rw [Finset.sum_congr rfl hh,Finset.sum_const,nsmul_eq_mul,mul_one,hcast]
  have htot:∑ a:V,r a=0 := by
    unfold r colorDeg
    rw [←Nat.cast_sum,degree_global_sum]
    push_cast
    rw [show (2:F2)=0 by decide,zero_mul]
  have h1:=Finset.sum_erase_add (Finset.univ:Finset V) r hu
  have h2:=Finset.sum_erase_add U r hv
  change (∑ a∈U,r a)+r u=∑ a:V,r a at h1
  change (∑ a∈S,r a)+r v=∑ a∈U,r a at h2
  rw [hsum,zero_add] at h2
  rw [←h2,htot] at h1
  change r u=r v
  calc r u= -(r v) := by linear_combination h1
    _=r v := neg_bit _
theorem parity_classification : ∀ r:Fin 3→F2,(∑ k:Fin 3,r k)=1→
    (∀ k,r k=1)∨∃ d:Fin 3,∀ k,r k=(if k=d then 1 else 0) := by decide
theorem all_counts_one (d:Fin 3→ℕ) (hs:∑ k:Fin 3,d k=3) (hp:∀ k,(d k:F2)=1) :
    ∀ k,d k=1 := by
  have hpos:∀ k,1≤d k:=by
    intro k
    by_contra hn
    have h0:d k=0:=by omega
    have hh:=hp k
    rw [h0] at hh
    exact zero_ne_one hh
  intro k
  have hrest:2≤∑ j∈(Finset.univ:Finset (Fin 3)).erase k,d j := by
    calc 2=∑ _j∈(Finset.univ:Finset (Fin 3)).erase k,1 := by simp [Finset.card_erase_of_mem (Finset.mem_univ k)]
      _≤_ := Finset.sum_le_sum (fun j _=>hpos j)
  have hh:=Finset.sum_erase_add (Finset.univ:Finset (Fin 3)) d (Finset.mem_univ k)
  have hk:=hpos k
  omega
omit [DecidableEq E] in
theorem distinguished_color (G:Graph V E) (u v:V) (hne:u≠v) (c:E→Fin 3) (hc:cubic G)
    (hno:¬ProperColor G) (hi:∀ a∉({u,v}:Finset V),∀ k:Fin 3,colorDeg G c k a=1) :
    ∃ d:Fin 3,∀ k:Fin 3,(colorDeg G c k u:F2)=(if k=d then 1 else 0)∧
      (colorDeg G c k v:F2)=(if k=d then 1 else 0) := by
  have hs:∑ k:Fin 3,(colorDeg G c k u:F2)=1 := by
    rw [←Nat.cast_sum,color_degree_sum,hc]
    decide
  rcases parity_classification (fun k=>(colorDeg G c k u:F2)) hs with h|⟨d,hd⟩
  · exfalso;apply hno
    refine ⟨c,fun a k=>?_⟩
    by_cases ha:a=u
    · subst a
      exact all_counts_one (fun k=>colorDeg G c k u) ((color_degree_sum G c u).trans (hc u)) h k
    · by_cases hb:a=v
      · subst a
        apply all_counts_one (fun k=>colorDeg G c k v) ((color_degree_sum G c v).trans (hc v)) _ k
        intro k
        rw [←color_same_parity G u v hne c hc hi k,h]
      · exact hi a (by simp [ha,hb]) k
  · exact ⟨d,fun k=>⟨hd k,(color_same_parity G u v hne c hc hi k).symm.trans (hd k)⟩⟩

def pairCharge2 (u v:V) (a:F2) (w:V) : F2 := a*(delta u w+delta v w)
def pairCharge4 (u v:V) (a:F4) (w:V) : F4 := if w=u then a else if w=v then -a else 0
theorem nonzero_color_map : ∀ (d:Fin 3) (a b:F2),a≠0∨b≠0→
    ∃ f g:Fin 3→F2,(f d=a∧g d=b)∧(∀ k,f k≠0∨g k≠0)∧(∑ k,f k)=0∧(∑ k,g k)=0 := by
  intro d a b h
  have ha:a=0∨a=1:=by by_cases hh:a=0;exact Or.inl hh;exact Or.inr (nonzero_bit _ hh)
  have hb:b=0∨b=1:=by by_cases hh:b=0;exact Or.inl hh;exact Or.inr (nonzero_bit _ hh)
  rcases ha with rfl|rfl <;> rcases hb with rfl|rfl
  · simp at h
  · fin_cases d
    · exact ⟨![0,1,1],![1,0,1],by decide⟩
    · exact ⟨![1,0,1],![0,1,1],by decide⟩
    · exact ⟨![1,1,0],![0,1,1],by decide⟩
  · fin_cases d
    · exact ⟨![1,0,1],![0,1,1],by decide⟩
    · exact ⟨![0,1,1],![1,0,1],by decide⟩
    · exact ⟨![0,1,1],![1,1,0],by decide⟩
  · fin_cases d
    · exact ⟨![1,0,1],![1,1,0],by decide⟩
    · exact ⟨![0,1,1],![1,1,0],by decide⟩
    · exact ⟨![0,1,1],![1,0,1],by decide⟩
omit [DecidableEq E] in
theorem color_support2 (G:Graph V E) (u v:V) (hne:u≠v) (hc:cubic G) (hno:¬ProperColor G)
    (h:InteriorColor G {u,v}) (a b:F2) (hab:a≠0∨b≠0) :
    Admissible2 G (pairCharge2 u v a) (pairCharge2 u v b) := by
  obtain ⟨c,hi⟩:=h
  obtain ⟨d,hd⟩:=distinguished_color G u v hne c hc hno hi
  obtain ⟨f,g,⟨hfd,hgd⟩,hfg,hf,hg⟩:=nonzero_color_map d a b hab
  have hbound (m:Fin 3→F2) (x:F2) (hm:m d=x) (hs:∑ k,m k=0) :
      ∀ w,inc G Finset.univ (fun e=>m (c e)) w=pairCharge2 u v x w := by
    intro w
    rw [color_inc]
    by_cases hu:w=u
    · subst w
      have he:∑ k:Fin 3,(colorDeg G c k u:F2)*m k=∑ k:Fin 3,((if k=d then 1 else 0):F2)*m k :=
        Finset.sum_congr rfl (fun k _=>by rw [(hd k).1])
      rw [he]
      simp only [ite_mul,one_mul,zero_mul,Finset.sum_ite_eq',Finset.mem_univ,if_true]
      simp [pairCharge2,delta,hne.symm,hm]
    · by_cases hv:w=v
      · subst w
        have he:∑ k:Fin 3,(colorDeg G c k v:F2)*m k=∑ k:Fin 3,((if k=d then 1 else 0):F2)*m k :=
          Finset.sum_congr rfl (fun k _=>by rw [(hd k).2])
        rw [he]
        simp only [ite_mul,one_mul,zero_mul,Finset.sum_ite_eq',Finset.mem_univ,if_true]
        simp [pairCharge2,delta,hne,hm]
      · have he:∑ k:Fin 3,(colorDeg G c k w:F2)*m k=∑ k:Fin 3,m k :=
          Finset.sum_congr rfl (fun k _=>by rw [hi w (by simp [hu,hv]) k];simp)
        rw [he,hs]
        simp [pairCharge2,delta,Ne.symm hu,Ne.symm hv]
  exact ⟨fun e=>f (c e),fun e=>g (c e),fun e=>hfg (c e),hbound f a hfd hf,hbound g b hgd hg⟩

def decode2 (a b:F2) : Fin 3 := if a=0 then 0 else if b=0 then 1 else 2
def firstColor (k:Fin 3) : F2 := if k=0 then 0 else 1
def secondColor (k:Fin 3) : F2 := if k=1 then 0 else 1
theorem decode_correct : ∀ a b:F2,a≠0∨b≠0→firstColor (decode2 a b)=a∧secondColor (decode2 a b)=b := by decide
theorem three_parity_color : ∀ r:Fin 3→F2,(∑ k,r k)=1→
    (∑ k,r k*firstColor k)=0→(∑ k,r k*secondColor k)=0→∀ k,r k=1 := by decide
omit [Fintype V] [DecidableEq E] in
theorem support2_color (G:Graph V E) (u v:V) (hc:cubic G) (a b:F2)
    (h:Admissible2 G (pairCharge2 u v a) (pairCharge2 u v b)) :
    InteriorColor G {u,v} := by
  obtain ⟨f,g,hfg,hf,hg⟩:=h
  let c(e:E):Fin 3:=decode2 (f e) (g e)
  have hfc:∀ e,firstColor (c e)=f e:=fun e=>(decode_correct _ _ (hfg e)).1
  have hgc:∀ e,secondColor (c e)=g e:=fun e=>(decode_correct _ _ (hfg e)).2
  refine ⟨c,fun w hw k=>?_⟩
  have hu:w≠u:=fun h=>hw (by simp [h])
  have hv:w≠v:=fun h=>hw (by simp [h])
  have hs:∑ k:Fin 3,(colorDeg G c k w:F2)=1 := by rw [←Nat.cast_sum,color_degree_sum,hc];decide
  have h1:∑ k:Fin 3,(colorDeg G c k w:F2)*firstColor k=0 := by
    rw [←color_inc,inc_congr G Finset.univ _ f (fun e _=>hfc e),hf]
    simp [pairCharge2,delta,Ne.symm hu,Ne.symm hv]
  have h2:∑ k:Fin 3,(colorDeg G c k w:F2)*secondColor k=0 := by
    rw [←color_inc,inc_congr G Finset.univ _ g (fun e _=>hgc e),hg]
    simp [pairCharge2,delta,Ne.symm hu,Ne.symm hv]
  exact all_counts_one (fun k=>colorDeg G c k w) ((color_degree_sum G c w).trans (hc w))
    (three_parity_color _ hs h1 h2) k

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem pair4_even_identity (u v:V) (hne:u≠v) :
    pairCharge4 u v (2:F4)=correspondence (fun _=>0) (pairCharge2 u v 1) (fun _=>0) := by
  funext w
  by_cases hu:w=u
  · subst w
    simp [pairCharge4,pairCharge2,correspondence,bitLift,delta,hne.symm,evenLift_one]
  · by_cases hv:w=v
    · subst w
      simp [pairCharge4,pairCharge2,correspondence,bitLift,delta,hne,hne.symm,evenLift_one]
      decide
    · simp [pairCharge4,pairCharge2,correspondence,bitLift,delta,hu,hv,Ne.symm hu,Ne.symm hv]
omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem pair4_odd_identity (u v:V) (hne:u≠v) (b:F2) :
    pairCharge4 u v (1+evenLift (b+1))=
      correspondence (fun w=>delta u w+delta v w) (pairCharge2 u v b) (delta u) := by
  funext w
  by_cases hu:w=u
  · subst w;simp [pairCharge4,pairCharge2,correspondence,bitLift,delta,hne.symm]
  · by_cases hv:w=v
    · subst w
      fin_cases b <;> simp [pairCharge4,pairCharge2,correspondence,bitLift,delta,hne,hne.symm] <;> decide
    · simp [pairCharge4,pairCharge2,correspondence,bitLift,delta,hu,hv,Ne.symm hu,Ne.symm hv]
omit [Fintype V] in
theorem pairCharge2_one (u v:V) : pairCharge2 u v 1=fun w=>delta u w+delta v w := by funext w;simp [pairCharge2]
omit [Fintype V] in
theorem pairCharge2_zero (u v:V) : pairCharge2 u v 0=fun _=>0 := by funext w;simp [pairCharge2]
theorem pair4_even_equiv (G:Graph V E) (u v:V) (hne:u≠v) (hc:cubic G) :
    Admissible4 G (pairCharge4 u v (2:F4))↔Admissible2 G (pairCharge2 u v 0) (pairCharge2 u v 1) := by
  rw [pair4_even_identity u v hne,pairCharge2_zero]
  exact (all_even_correspondence G (pairCharge2 u v 1) hc).symm
theorem pair4_odd_equiv (G:Graph V E) (u v:V) (hne:u≠v) (hc:cubic G) (b:F2) :
    Admissible4 G (pairCharge4 u v (1+evenLift (b+1)))↔
      Admissible2 G (pairCharge2 u v 1) (pairCharge2 u v b) := by
  rw [pair4_odd_identity u v hne b,pairCharge2_one]
  exact (two_odd_correspondence G u v hne (pairCharge2 u v b) hc).symm
theorem four_nonzero_cases : ∀ a:F4,a≠0→a=2∨∃ b:F2,a=1+evenLift (b+1) := by decide
theorem local_color2_iff (G:Graph V E) (u v:V) (hne:u≠v) (hc:cubic G) (hn:loopless G)
    (hno:¬ProperColor G) (a b:F2) (hab:a≠0∨b≠0) :
    DeletedColor G {u,v}↔Admissible2 G (pairCharge2 u v a) (pairCharge2 u v b) := by
  rw [deletion_extend G _ hc hn]
  exact ⟨fun h=>color_support2 G u v hne hc hno h a b hab,support2_color G u v hc a b⟩
theorem local_color4_iff (G:Graph V E) (u v:V) (hne:u≠v) (hc:cubic G) (hn:loopless G)
    (hno:¬ProperColor G) (a:F4) (ha:a≠0) :
    DeletedColor G {u,v}↔Admissible4 G (pairCharge4 u v a) := by
  rcases four_nonzero_cases a ha with rfl|⟨b,rfl⟩
  · rw [pair4_even_equiv G u v hne hc]
    exact local_color2_iff G u v hne hc hn hno 0 1 (Or.inr one_ne_zero)
  · rw [pair4_odd_equiv G u v hne hc b]
    exact local_color2_iff G u v hne hc hn hno 1 b (Or.inl one_ne_zero)
def Bicritical (G:Graph V E) : Prop := ∀ u v,u≠v→DeletedColor G {u,v}
def AllPair2 (G:Graph V E) : Prop := ∀ u v,u≠v→∀ a b:F2,a≠0∨b≠0→Admissible2 G (pairCharge2 u v a) (pairCharge2 u v b)
def AllPair4 (G:Graph V E) : Prop := ∀ u v,u≠v→∀ a:F4,a≠0→Admissible4 G (pairCharge4 u v a)
theorem bicritical_group2 (G:Graph V E) (hc:cubic G) (hn:loopless G) (hno:¬ProperColor G) :
    Bicritical G↔AllPair2 G := by
  constructor
  · intro h u v huv a b hab
    exact (local_color2_iff G u v huv hc hn hno a b hab).1 (h u v huv)
  · intro h u v huv
    exact (local_color2_iff G u v huv hc hn hno 1 0 (Or.inl one_ne_zero)).2 (h u v huv 1 0 (Or.inl one_ne_zero))
theorem bicritical_group4 (G:Graph V E) (hc:cubic G) (hn:loopless G) (hno:¬ProperColor G) :
    Bicritical G↔AllPair4 G := by
  constructor
  · intro h u v huv a ha
    exact (local_color4_iff G u v huv hc hn hno a ha).1 (h u v huv)
  · intro h u v huv
    exact (local_color4_iff G u v huv hc hn hno (1:F4) (by decide)).2 (h u v huv (1:F4) (by decide))

def Almost2 (G:Graph V E) : Prop :=
    ∀ p q:V→F2,(∑ v:V,p v)=0→(∑ v:V,q v)=0→
      (∃ v,p v≠0∨q v≠0)→Admissible2 G p q
def Almost4 (G:Graph V E) : Prop :=
    ∀ b:V→F4,(∑ v:V,b v)=0→(∃ v,b v≠0)→Admissible4 G b
theorem pairCharge2_sum (u v:V) (a:F2) : ∑ w:V,pairCharge2 u v a w=0 := by
  unfold pairCharge2
  rw [←Finset.mul_sum,Finset.sum_add_distrib,sum_delta,sum_delta]
  simp only [Finset.mem_univ,if_true]
  rw [double_zero,mul_zero]
theorem pairCharge4_sum (u v:V) (a:F4) (hne:u≠v) : ∑ w:V,pairCharge4 u v a w=0 := by
  have he:∀ w,pairCharge4 u v a w=(if w=u then a else 0)+(if w=v then -a else 0) := by
    intro w
    by_cases hu:w=u <;> by_cases hv:w=v
    · exact (hne (hu.symm.trans hv)).elim
    · subst w;simp [pairCharge4,hne]
    · subst w;simp [pairCharge4,hne.symm]
    · simp [pairCharge4,hu,hv]
  simp only [he,Finset.sum_add_distrib,Finset.sum_ite_eq',Finset.mem_univ,if_true,add_neg_cancel]
theorem almost2_bicritical (G:Graph V E) (hc:cubic G) (hn:loopless G) (hno:¬ProperColor G)
    (h:Almost2 G) : Bicritical G := by
  apply (bicritical_group2 G hc hn hno).2
  intro u v hne a b hab
  apply h _ _ (pairCharge2_sum u v a) (pairCharge2_sum u v b)
  exact ⟨u,by simpa [pairCharge2,delta,hne.symm] using hab⟩
theorem almost4_bicritical (G:Graph V E) (hc:cubic G) (hn:loopless G) (hno:¬ProperColor G)
    (h:Almost4 G) : Bicritical G := by
  apply (bicritical_group4 G hc hn hno).2
  intro u v hne a ha
  apply h _ (pairCharge4_sum u v a hne)
  exact ⟨u,by simpa [pairCharge4] using ha⟩
end
end UlyanovColor

#print axioms UlyanovColor.degree_card
#print axioms UlyanovColor.color_degree_card
#print axioms UlyanovColor.finite_extend_injective
#print axioms UlyanovColor.proper_color_at
#print axioms UlyanovColor.deletion_extend
#print axioms UlyanovColor.color_degree_sum
#print axioms UlyanovColor.color_inc
#print axioms UlyanovColor.degree_global_sum
#print axioms UlyanovColor.even_order
#print axioms UlyanovColor.color_same_parity
#print axioms UlyanovColor.parity_classification
#print axioms UlyanovColor.all_counts_one
#print axioms UlyanovColor.distinguished_color
#print axioms UlyanovColor.nonzero_color_map
#print axioms UlyanovColor.color_support2
#print axioms UlyanovColor.decode_correct
#print axioms UlyanovColor.three_parity_color
#print axioms UlyanovColor.support2_color
#print axioms UlyanovColor.pair4_even_identity
#print axioms UlyanovColor.pair4_odd_identity
#print axioms UlyanovColor.pairCharge2_one
#print axioms UlyanovColor.pairCharge2_zero
#print axioms UlyanovColor.pair4_even_equiv
#print axioms UlyanovColor.pair4_odd_equiv
#print axioms UlyanovColor.four_nonzero_cases
#print axioms UlyanovColor.local_color2_iff
#print axioms UlyanovColor.local_color4_iff
#print axioms UlyanovColor.bicritical_group2
#print axioms UlyanovColor.bicritical_group4
#print axioms UlyanovColor.pairCharge2_sum
#print axioms UlyanovColor.pairCharge4_sum
#print axioms UlyanovColor.almost2_bicritical
#print axioms UlyanovColor.almost4_bicritical
