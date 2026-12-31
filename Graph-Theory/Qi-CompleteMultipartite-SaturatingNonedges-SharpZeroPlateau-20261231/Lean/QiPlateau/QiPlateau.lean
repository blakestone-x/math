import Mathlib.Tactic
import Mathlib.Data.Fintype.Card
open scoped BigOperators
namespace QiPlateau
structure Graph (V:Type*) where
  adj : V→V→Prop
  symm : ∀ ⦃u v⦄,adj u v→adj v u
  loopless : ∀ v,¬adj v v
def pair {V:Type*} (x y u v:V) : Prop := (u=x∧v=y)∨(u=y∧v=x)
theorem pair_symm {V:Type*} (x y u v:V) : pair x y u v↔pair x y v u := by
  unfold pair
  aesop
theorem pair_loop {V:Type*} (x y:V) (h:x≠y) (v:V) : ¬pair x y v v := by
  unfold pair
  aesop
def add {V:Type*} (G:Graph V) (x y:V) (h:x≠y) : Graph V where
  adj u v:=G.adj u v∨pair x y u v
  symm := by intro u v h;exact h.elim (fun hh=>Or.inl (G.symm hh)) (Or.inr ∘ (pair_symm x y u v).1)
  loopless v:=by simp [G.loopless v,pair_loop x y h v]
def del {V:Type*} (G:Graph V) (x y:V) : Graph V where
  adj u v:=G.adj u v∧¬pair x y u v
  symm:=by intro u v h;exact ⟨G.symm h.1,fun hh=>h.2 ((pair_symm x y v u).1 hh)⟩
  loopless v:=fun h=>G.loopless v h.1
def embeds {U V:Type*} (H:Graph U) (G:Graph V) : Prop :=
    ∃ f:U↪V,∀ u v,H.adj u v→G.adj (f u) (f v)
def free {U V:Type*} (H:Graph U) (G:Graph V) : Prop := ¬embeds H G
def Zero {U V:Type*} (H:Graph U) (G:Graph V) : Prop :=
    free H G ∧ ∀ x y (h:x≠y),¬G.adj x y→free H (add G x y h)
theorem embeds_mono {U V:Type*} {H K:Graph U} {G J:Graph V}
    (h:embeds H G) (hH:∀ u v,K.adj u v→H.adj u v) (hG:∀ u v,G.adj u v→J.adj u v) :
    embeds K J := by
  obtain ⟨f,hf⟩:=h
  exact ⟨f,fun u v huv=>hG _ _ (hf _ _ (hH _ _ huv))⟩
theorem zero_to_deleted {U V:Type*} (H:Graph U) (G:Graph V) (hz:Zero H G)
    (a b:U) (hab:H.adj a b) : free (del H a b) G := by
  rintro ⟨f,hf⟩
  have hab':a≠b:=by intro he;subst b;exact H.loopless a hab
  have hne:f a≠f b:=fun he=>hab' (f.injective he)
  by_cases he:G.adj (f a) (f b)
  · apply hz.1
    refine ⟨f,?_⟩
    intro u v huv
    by_cases hp:pair a b u v
    · rcases hp with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
      · exact he
      · exact G.symm he
    · exact hf u v ⟨huv,hp⟩
  · apply hz.2 (f a) (f b) hne he
    refine ⟨f,?_⟩
    intro u v huv
    by_cases hp:pair a b u v
    · apply Or.inr
      rcases hp with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> simp [pair]
    · exact Or.inl (hf u v ⟨huv,hp⟩)
theorem deleted_to_zero {U V:Type*} (H:Graph U) (G:Graph V) (hE:∃ a b,H.adj a b)
    (hd:∀ a b,H.adj a b→free (del H a b) G) : Zero H G := by
  have hfree:free H G:=by
    intro he
    obtain ⟨a,b,hab⟩:=hE
    exact hd a b hab (embeds_mono he (fun u v h=>h.1) (fun u v h=>h))
  refine ⟨hfree,?_⟩
  intro x y hxy hnone he
  obtain ⟨f,hf⟩:=he
  have hused:∃ a b,H.adj a b∧pair x y (f a) (f b):=by
    by_contra hn
    push Not at hn
    apply hfree
    refine ⟨f,fun u v huv=>?_⟩
    exact (hf u v huv).resolve_right (hn u v huv)
  obtain ⟨a,b,hab,hpair⟩:=hused
  apply hd a b hab
  refine ⟨f,?_⟩
  intro u v huv
  apply (hf u v huv.1).resolve_right
  intro hp
  apply huv.2
  rcases hpair with ⟨ha,hb⟩|⟨ha,hb⟩ <;> rcases hp with ⟨hu,hv⟩|⟨hu,hv⟩
  · exact Or.inl ⟨f.injective (hu.trans ha.symm),f.injective (hv.trans hb.symm)⟩
  · exact Or.inr ⟨f.injective (hu.trans hb.symm),f.injective (hv.trans ha.symm)⟩
  · exact Or.inr ⟨f.injective (hu.trans hb.symm),f.injective (hv.trans ha.symm)⟩
  · exact Or.inl ⟨f.injective (hu.trans ha.symm),f.injective (hv.trans hb.symm)⟩
theorem zero_iff_deleted {U V:Type*} (H:Graph U) (G:Graph V) (hE:∃ a b,H.adj a b) :
    Zero H G↔∀ a b,H.adj a b→free (del H a b) G :=
  ⟨zero_to_deleted H G,deleted_to_zero H G hE⟩
theorem zero_monotone {U V:Type*} (H:Graph U) (G J:Graph V) (hE:∃ a b,H.adj a b)
    (hz:Zero H G) (hsub:∀ u v,J.adj u v→G.adj u v) : Zero H J := by
  apply (zero_iff_deleted H J hE).2
  intro a b hab he
  exact zero_to_deleted H G hz a b hab (embeds_mono he (fun u v h=>h) hsub)
def multipartite {V I:Type*} (part:V→I) : Graph V where
  adj u v:=part u≠part v
  symm:=by intro u v h;exact Ne.symm h
  loopless:=by intro v;exact not_not_intro rfl
def SingletonPart {U I:Type*} (part:U→I) (a:U) : Prop := ∀ u,part u=part a→u=a
theorem clique_deleted_non_single {U I:Type*} (part:U→I) (hp:Function.Surjective part)
    (a b:U) (hNS:¬SingletonPart part a) :
    ∃ f:I↪U, (∀ i,part (f i)=i) ∧ ∀ i j,i≠j→(del (multipartite part) a b).adj (f i) (f j) := by
  classical
  unfold SingletonPart at hNS
  push Not at hNS
  obtain ⟨a',ha',hne⟩:=hNS
  let f:I→U:=fun i=>if i=part a then a' else Classical.choose (hp i)
  have hpart:∀ i,part (f i)=i:=by
    intro i
    by_cases hi:i=part a
    · simp [f,hi,ha']
    · simp [f,hi,Classical.choose_spec (hp i)]
  have hinj:Function.Injective f:=by
    intro i j he
    have hh:=congrArg part he
    simpa only [hpart] using hh
  refine ⟨⟨f,hinj⟩,hpart,?_⟩
  intro i j hij
  refine ⟨?_,?_⟩
  · change part (f i)≠part (f j)
    simpa only [hpart] using hij
  · intro hh
    have hf:∀ i,f i≠a:=by
      intro i he
      have hi:i=part a:=by rw [←hpart i,he]
      have hh:f i=a':=by simp [f,hi]
      exact hne (hh.symm.trans he)
    exact hh.elim (fun h=>hf i h.1) (fun h=>hf j h.2)
theorem clique_deleted_one_non_single {U I:Type*} (part:U→I) (hp:Function.Surjective part)
    (a b:U) (hNS:¬(SingletonPart part a∧SingletonPart part b)) :
    ∃ f:I↪U,∀ i j,i≠j→(del (multipartite part) a b).adj (f i) (f j) := by
  classical
  by_cases ha:SingletonPart part a
  · have hb:¬SingletonPart part b:=fun h=>hNS ⟨ha,h⟩
    obtain ⟨f,hp,he⟩:=clique_deleted_non_single part hp b a hb
    refine ⟨f,fun i j hij=>⟨(he i j hij).1,?_⟩⟩
    intro hh;exact (he i j hij).2 (hh.elim Or.inr Or.inl)
  · obtain ⟨f,hp,he⟩:=clique_deleted_non_single part hp a b ha
    exact ⟨f,he⟩
theorem multipartite_zero_small_singletons {U V I J:Type*} [Fintype I] [Fintype J]
    (part:U→I) (hp:Function.Surjective part) (color:V→J)
    (hcap:Fintype.card J<Fintype.card I) (hE:∃ a b,part a≠part b)
    (hNS:∀ a b,part a≠part b→¬(SingletonPart part a∧SingletonPart part b)) :
    Zero (multipartite part) (multipartite color) := by
  apply deleted_to_zero _ _ hE
  intro a b hab he
  obtain ⟨f,hf⟩:=clique_deleted_one_non_single part hp a b (hNS a b hab)
  obtain ⟨g,hg⟩:=he
  have hi:Function.Injective (fun i=>color (g (f i))):=by
    intro i j hh
    by_contra hne
    exact hg _ _ (hf i j hne) hh
  have hcard:=Fintype.card_le_of_injective _ hi
  omega
section Incidence
variable (F:Type*) [Field F]
def incident (p l:F×F) : Prop := p.2=l.1*p.1+l.2
theorem two_points_one_line (p q l m:F×F) (hpq:p≠q)
    (hpl:incident F p l) (hql:incident F q l) (hpm:incident F p m) (hqm:incident F q m) : l=m := by
  obtain ⟨x,y⟩:=p
  obtain ⟨X,Y⟩:=q
  obtain ⟨a,b⟩:=l
  obtain ⟨A,B⟩:=m
  simp only [incident] at hpl hql hpm hqm
  have hx:x≠X:=by
    intro he
    subst X
    have hy:y=Y:=hpl.trans hql.symm
    exact hpq (by simp [hy])
  have hh:(a-A)*(x-X)=0:=by linear_combination -hpl+hql+hpm-hqm
  have ha:a=A:=sub_eq_zero.1 ((mul_eq_zero.1 hh).resolve_right (sub_ne_zero.2 hx))
  subst A
  have hb:b=B:=by linear_combination hpm-hpl
  simp [hb]
theorem two_lines_one_point (p q l m:F×F) (hlm:l≠m)
    (hpl:incident F p l) (hql:incident F q l) (hpm:incident F p m) (hqm:incident F q m) : p=q := by
  by_contra hpq
  exact hlm (two_points_one_line F p q l m hpq hpl hql hpm hqm)
def incidenceGraph : Graph ((F×F)⊕(F×F)) where
  adj u v:=match u,v with
    | Sum.inl p,Sum.inr l=>incident F p l
    | Sum.inr l,Sum.inl p=>incident F p l
    | _,_=>False
  symm:=by intro u v h;cases u <;> cases v <;> exact h
  loopless:=by intro v;cases v <;> exact id
def TriangleFree {V:Type*} (G:Graph V) : Prop := ∀ a b c,G.adj a b→G.adj b c→G.adj c a→False
def C4Free {V:Type*} (G:Graph V) : Prop :=
    ∀ a b c d,a≠c→b≠d→G.adj a b→G.adj b c→G.adj c d→G.adj d a→False
theorem incidence_triangle_free : TriangleFree (incidenceGraph F) := by
  intro a b c hab hbc hca
  cases a <;> cases b <;> cases c <;> first | exact hab | exact hbc | exact hca
theorem incidence_C4_free : C4Free (incidenceGraph F) := by
  intro a b c d hac hbd hab hbc hcd hda
  cases a <;> cases b <;> cases c <;> cases d <;> try first | exact hab | exact hbc | exact hcd | exact hda
  · rename_i p l q m
    have he:=two_points_one_line F p q l m (fun h=>hac (congrArg Sum.inl h)) hab hbc hda hcd
    exact hbd (congrArg Sum.inr he)
  · rename_i l p m q
    have he:=two_lines_one_point F p q l m (fun h=>hac (congrArg Sum.inr h)) hab hda hbc hcd
    exact hbd (congrArg Sum.inl he)
def incidences := {pl:(F×F)×(F×F)//incident F pl.1 pl.2}
def incidenceEquiv : (F×F×F) ≃ incidences F where
  toFun t:=⟨((t.1,t.2.1*t.1+t.2.2),(t.2.1,t.2.2)),rfl⟩
  invFun pl:=(pl.1.1.1,pl.1.2.1,pl.1.2.2)
  left_inv t:=rfl
  right_inv pl:=by
    rcases pl with ⟨⟨⟨x,y⟩,⟨a,b⟩⟩,h⟩
    apply Subtype.ext
    change ((x,a*x+b),a,b)=((x,y),a,b)
    have hy:y=a*x+b:=h
    rw [hy]
theorem incidence_count [Fintype F] [Fintype (incidences F)] :
    Fintype.card (incidences F)=(Fintype.card F)^3 := by
  rw [←Fintype.card_congr (incidenceEquiv F)]
  simp [Fintype.card_prod,pow_succ,Nat.mul_assoc]
end Incidence
theorem tripartite_triangle_C4_zero {U V:Type*} (part:U→Fin 3) (hp:Function.Surjective part)
    (hthree:∀ a b c,part a≠part b→part b≠part c→part c≠part a→
      ¬(SingletonPart part a∧SingletonPart part b∧SingletonPart part c))
    (G:Graph V) (hT:TriangleFree G) (hC:C4Free G) : Zero (multipartite part) G := by
  classical
  have hE:∃ a b,part a≠part b:=by
    obtain ⟨a,ha⟩:=hp 0
    obtain ⟨b,hb⟩:=hp 1
    refine ⟨a,b,?_⟩
    rw [ha,hb];decide
  apply deleted_to_zero _ _ hE
  intro a b hab he
  change part a≠part b at hab
  obtain ⟨f,hf⟩:=he
  by_cases hs:SingletonPart part a∧SingletonPart part b
  · have hidx:∃ i:Fin 3,i≠part a∧i≠part b:=by
      have hh:∀ x y:Fin 3,x≠y→∃ i:Fin 3,i≠x∧i≠y:=by decide
      exact hh _ _ hab
    obtain ⟨i,hia,hib⟩:=hidx
    obtain ⟨c,hc⟩:=hp i
    have hca:part c≠part a:=by simpa [hc] using hia
    have hcb:part c≠part b:=by simpa [hc] using hib
    have hns:¬SingletonPart part c:=fun hn=>hthree a b c hab hcb.symm hca ⟨hs.1,hs.2,hn⟩
    unfold SingletonPart at hns
    push Not at hns
    obtain ⟨d,hd,hne⟩:=hns
    have had:part a≠part d:=by rw [hd];exact hca.symm
    have hbd:part b≠part d:=by rw [hd];exact hcb.symm
    have hlocal:∀ x y,part x≠part y→part y≠part a→part y≠part b→
        (del (multipartite part) a b).adj x y:=by
      intro x y hxy hya hyb
      refine ⟨hxy,?_⟩
      rintro (⟨_,rfl⟩|⟨_,rfl⟩)
      · exact hyb rfl
      · exact hya rfl
    apply hC (f a) (f c) (f b) (f d) (fun h=>hab (congrArg part (f.injective h)))
      (fun h=>hne (f.injective h.symm))
    · exact hf _ _ (hlocal a c hca.symm hca hcb)
    · exact G.symm (hf _ _ (hlocal b c hcb.symm hca hcb))
    · exact hf _ _ (hlocal b d hbd (by rw [hd];exact hca) (by rw [hd];exact hcb))
    · exact G.symm (hf _ _ (hlocal a d had (by rw [hd];exact hca) (by rw [hd];exact hcb)))
  · obtain ⟨g,hg⟩:=clique_deleted_one_non_single part hp a b hs
    exact hT (f (g 0)) (f (g 1)) (f (g 2)) (hf _ _ (hg 0 1 (by decide)))
      (hf _ _ (hg 1 2 (by decide))) (hf _ _ (hg 2 0 (by decide)))
section Joined
variable {V K I U:Type*}
def joined (color:V→K) (a:K) (J:Graph V) : Graph V where
  adj u v:=color u≠color v∨(color u=a∧color v=a∧J.adj u v)
  symm:=by
    intro u v h
    exact h.elim (Or.inl ∘ Ne.symm) (fun h=>Or.inr ⟨h.2.1,h.1,J.symm h.2.2⟩)
  loopless v:=by
    rintro (h|h)
    · exact h rfl
    · exact J.loopless v h.2.2
theorem joined_same_color (color:V→K) (a:K) (J:Graph V) (u v:V)
    (h:(joined color a J).adj u v) (he:color u=color v) : color u=a∧color v=a∧J.adj u v :=
  h.resolve_left (not_not_intro he)
theorem clique_color_collision [Fintype I] [Fintype K] (f:I→V) (color:V→K)
    (hcard:Fintype.card K<Fintype.card I) :
    ∃ i j,i≠j∧color (f i)=color (f j) := by
  classical
  by_contra hn
  push Not at hn
  have hi:Function.Injective (fun i=>color (f i)):=by
    intro i j he
    by_contra hne
    exact hn i j hne he
  have hc:=Fintype.card_le_of_injective _ hi
  omega
theorem joined_clique_collision (color:V→K) (a:K) (J:Graph V) (hT:TriangleFree J)
    (f:I→V) (hcl:∀ i j,i≠j→(joined color a J).adj (f i) (f j))
    (i j:I) (hne:i≠j) (he:color (f i)=color (f j)) :
    color (f i)=a∧color (f j)=a∧∀ k,k≠i→k≠j→color (f k)≠a := by
  obtain ⟨hi,hj,heij⟩:=joined_same_color color a J _ _ (hcl i j hne) he
  refine ⟨hi,hj,?_⟩
  intro k hki hkj hk
  have hjk:=(joined_same_color color a J _ _ (hcl j k hkj.symm) (hj.trans hk.symm)).2.2
  have hki':=(joined_same_color color a J _ _ (hcl k i hki) (hk.trans hi.symm)).2.2
  exact hT _ _ _ heij hjk hki'
noncomputable def compressedColor (color:V→K) (f:I→V) (i:I) (k:I) : Option K :=
  @ite (Option K) (k=i) (Classical.propDecidable _) none (some (color (f k)))
-- The only exceptional value is the representative chosen for removal.
theorem compressedColor_injective (color:V→K) (a:K) (J:Graph V) (hT:TriangleFree J)
    (f:I→V) (hcl:∀ i j,i≠j→(joined color a J).adj (f i) (f j))
    (i j:I) (hne:i≠j) (he:color (f i)=color (f j)) :
    Function.Injective (compressedColor color f i) := by
  classical
  obtain ⟨hi,hj,hother⟩:=joined_clique_collision color a J hT f hcl i j hne he
  intro k l hkl
  by_cases hk:k=i
  · by_cases hl:l=i
    · exact hk.trans hl.symm
    · simp [compressedColor,hk,hl] at hkl
  · by_cases hl:l=i
    · simp [compressedColor,hk,hl] at hkl
    · have hh:color (f k)=color (f l):=by simpa [compressedColor,hk,hl] using hkl
      by_contra hnekl
      obtain ⟨ha,hb,_⟩:=joined_same_color color a J _ _ (hcl k l hnekl) hh
      have hk':k=j:=by by_contra hkj;exact hother k hk hkj ha
      have hl':l=j:=by by_contra hlj;exact hother l hl hlj hb
      exact hnekl (hk'.trans hl'.symm)
theorem joined_clique_bound [Fintype I] [Fintype K] (color:V→K) (a:K) (J:Graph V)
    (hT:TriangleFree J) (f:I→V) (hcl:∀ i j,i≠j→(joined color a J).adj (f i) (f j)) :
    Fintype.card I≤Fintype.card K+1 := by
  by_contra hn
  obtain ⟨i,j,hne,he⟩:=clique_color_collision f color (by omega)
  have hc:=Fintype.card_le_of_injective _ (compressedColor_injective color a J hT f hcl i j hne he)
  rw [Fintype.card_option] at hc
  omega
theorem joined_no_double_multipartite [Fintype I] [Fintype K] (part:U→I)
    (hp:Function.Surjective part) (hNS:∀ u,¬SingletonPart part u)
    (color:V→K) (a:K) (J:Graph V) (hT:TriangleFree J) (hC:C4Free J)
    (hcard:Fintype.card I=Fintype.card K+1) :
    free (multipartite part) (joined color a J) := by
  classical
  rintro ⟨g,hg⟩
  let r:I→U:=fun i=>Classical.choose (hp i)
  have hr:∀ i,part (r i)=i:=fun i=>Classical.choose_spec (hp i)
  let f:I→V:=fun i=>g (r i)
  have hcl:∀ i j,i≠j→(joined color a J).adj (f i) (f j):=by
    intro i j h
    exact hg _ _ (by change part (r i)≠part (r j);simpa [hr] using h)
  obtain ⟨i,j,hij,he⟩:=clique_color_collision f color (by omega)
  obtain ⟨hi,hj,hother⟩:=joined_clique_collision color a J hT f hcl i j hij he
  have hinj:=compressedColor_injective color a J hT f hcl i j hij he
  have hsurj:Function.Surjective (compressedColor color f i):=
    ((Fintype.bijective_iff_injective_and_card _).2 ⟨hinj,by simpa only [Fintype.card_option] using hcard⟩).2
  have hstay:∀ u,part u=i∨part u=j→color (g u)=a:=by
    intro u hu
    by_contra hna
    obtain ⟨k,hk⟩:=hsurj (some (color (g u)))
    have hki:k≠i:=by intro hh; simp [compressedColor,hh] at hk
    have hke:color (f k)=color (g u):=by simpa [compressedColor,hki] using hk
    have hkj:k≠j:=by intro hh;rw [hh,hj] at hke;exact hna hke.symm
    have hne:part u≠part (r k):=by rw [hr];rcases hu with hu|hu <;> rw [hu] <;> exact Ne.symm (by assumption)
    obtain ⟨hh,_,_⟩:=joined_same_color color a J _ _ (hg u (r k) hne) hke.symm
    exact hna hh
  obtain ⟨u,hu,hui⟩:=(by unfold SingletonPart at hNS;push Not at hNS;exact hNS (r i):
    ∃ u,part u=part (r i)∧u≠r i)
  obtain ⟨v,hv,hvj⟩:=(by unfold SingletonPart at hNS;push Not at hNS;exact hNS (r j):
    ∃ v,part v=part (r j)∧v≠r j)
  rw [hr] at hu hv
  have hpart:∀ x y,part x=i→part y=j→J.adj (g x) (g y):=by
    intro x y hx hy
    have hne:part x≠part y:=by rw [hx,hy];exact hij
    exact (joined_same_color color a J _ _ (hg x y hne)
      ((hstay x (Or.inl hx)).trans (hstay y (Or.inr hy)).symm)).2.2
  exact hC (g (r i)) (g (r j)) (g u) (g v)
    (fun hh=>hui (g.injective hh.symm)) (fun hh=>hvj (g.injective hh.symm))
    (hpart _ _ (hr i) (hr j)) (J.symm (hpart _ _ hu (hr j))) (hpart _ _ hu hv)
    (J.symm (hpart _ _ (hr i) hv))
noncomputable def mergedPart (part:U→I) (a b:U) (hab:part a≠part b) (u:U) :
    {i:I//i≠part b} := by
  classical
  exact if h:part u=part b then ⟨part a,hab⟩ else ⟨part u,h⟩
theorem mergedPart_eq_iff (part:U→I) (a b:U) (hab:part a≠part b) (u v:U) :
    mergedPart part a b hab u=mergedPart part a b hab v ↔
      part u=part v∨(part u=part a∧part v=part b)∨(part u=part b∧part v=part a) := by
  classical
  by_cases hu:part u=part b <;> by_cases hv:part v=part b <;>
    simp [mergedPart,hu,hv]; aesop
theorem mergedPart_surj (part:U→I) (hp:Function.Surjective part) (a b:U) (hab:part a≠part b) :
    Function.Surjective (mergedPart part a b hab) := by
  classical
  intro i
  obtain ⟨u,hu⟩:=hp i
  refine ⟨u,?_⟩
  apply Subtype.ext
  simp [mergedPart,hu,i.property]
theorem mergedPart_adj (part:U→I) (a b:U) (hab:part a≠part b)
    (ha:SingletonPart part a) (hb:SingletonPart part b) :
    ∀ u v,(del (multipartite part) a b).adj u v↔(multipartite (mergedPart part a b hab)).adj u v := by
  intro u v
  change (part u≠part v∧¬pair a b u v) ↔ _
  change _ ↔ mergedPart part a b hab u≠mergedPart part a b hab v
  change (_ ∧ _) ↔ ¬(mergedPart part a b hab u=mergedPart part a b hab v)
  rw [mergedPart_eq_iff]
  have hh:pair a b u v↔(part u=part a∧part v=part b)∨(part u=part b∧part v=part a):=by
    constructor
    · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩) <;> simp
    · rintro (⟨h1,h2⟩|⟨h1,h2⟩)
      · exact Or.inl ⟨ha _ h1,hb _ h2⟩
      · exact Or.inr ⟨hb _ h1,ha _ h2⟩
  rw [hh]
  tauto
theorem mergedPart_double (part:U→I) (a b:U) (hab:part a≠part b)
    (hNS:∀ u,SingletonPart part u→part u=part a∨part u=part b) :
    ∀ u,¬SingletonPart (mergedPart part a b hab) u := by
  classical
  intro u hu
  by_cases hua:part u=part a
  · have h:=hu b ((mergedPart_eq_iff part a b hab b u).2 (Or.inr (Or.inr ⟨rfl,hua⟩)))
    exact hab (hua.symm.trans (congrArg part h).symm)
  · by_cases hub:part u=part b
    · have h:=hu a ((mergedPart_eq_iff part a b hab a u).2 (Or.inr (Or.inl ⟨rfl,hub⟩)))
      exact hab ((congrArg part h).trans hub)
    · have hh:SingletonPart part u:=fun v hv=>hu v ((mergedPart_eq_iff part a b hab v u).2 (Or.inl hv))
      exact (hNS u hh).elim hua hub
theorem mergedPart_card [Fintype I] (b:U) (part:U→I)
    [Fintype {i:I//i≠part b}] :
    Fintype.card {i:I//i≠part b}=Fintype.card I-1 := by
  classical
  let e: {i:I//i=part b} ≃ Unit :=
    ⟨fun _=>(),fun _=>⟨part b,rfl⟩,fun x=>Subtype.ext x.property.symm,fun _=>rfl⟩
  letI:Fintype {i:I//i=part b}:=Fintype.ofEquiv Unit e.symm
  have hc:Fintype.card {i:I//i=part b}=1:=by rw [Fintype.card_congr e];rfl
  rw [Fintype.card_subtype_compl (fun i=>i=part b),hc]
theorem joined_zero_two_singletons [Fintype I] [Fintype K] (part:U→I) (hp:Function.Surjective part)
    (hE:∃ x y,part x≠part y)
    (hNS:∀ x y,part x≠part y→SingletonPart part x→SingletonPart part y→
      ∀ u,SingletonPart part u→part u=part x∨part u=part y)
    (color:V→K) (a:K) (J:Graph V) (hT:TriangleFree J) (hC:C4Free J)
    (hcard:Fintype.card I=Fintype.card K+2) :
    Zero (multipartite part) (joined color a J) := by
  classical
  apply deleted_to_zero _ _ hE
  intro x y hxy he
  change part x≠part y at hxy
  by_cases hs:SingletonPart part x∧SingletonPart part y
  · let m:=mergedPart part x y hxy
    have hm:=mergedPart_adj part x y hxy hs.1 hs.2
    have hev:embeds (multipartite m) (joined color a J):=
      embeds_mono he (fun u v h=>(hm u v).2 h) (fun u v h=>h)
    have hc:=mergedPart_card y part
    have hmc:Fintype.card {i:I//i≠part y}=Fintype.card K+1:=by omega
    exact joined_no_double_multipartite m (mergedPart_surj part hp x y hxy)
      (mergedPart_double part x y hxy (hNS x y hxy hs.1 hs.2)) color a J hT hC hmc hev
  · obtain ⟨f,hf⟩:=clique_deleted_one_non_single part hp x y hs
    obtain ⟨g,hg⟩:=he
    have hb:=joined_clique_bound color a J hT (fun i=>g (f i)) (fun i j h=>hg _ _ (hf i j h))
    omega
def MatchingGraph (J:Graph V) : Prop := ∀ u v w,J.adj u v→J.adj u w→v=w
theorem matching_triangle_free (J:Graph V) (hm:MatchingGraph J) : TriangleFree J := by
  intro x y z hxy hyz hzx
  have he:=hm y x z (J.symm hxy) hyz
  exact J.loopless x (he ▸ hzx)
theorem joined_no_two_singleton_multipartite [Fintype I] [Fintype K] (part:U→I)
    (hp:Function.Surjective part) (hNS:∀ u v,part u≠part v→¬(SingletonPart part u∧SingletonPart part v))
    (color:V→K) (a:K) (J:Graph V) (hM:MatchingGraph J)
    (hcard:Fintype.card I=Fintype.card K+1) :
    free (multipartite part) (joined color a J) := by
  classical
  have hT:=matching_triangle_free J hM
  rintro ⟨g,hg⟩
  let r:I→U:=fun i=>Classical.choose (hp i)
  have hr:∀ i,part (r i)=i:=fun i=>Classical.choose_spec (hp i)
  let f:I→V:=fun i=>g (r i)
  have hcl:∀ i j,i≠j→(joined color a J).adj (f i) (f j):=by
    intro i j h
    exact hg _ _ (by change part (r i)≠part (r j);simpa [hr] using h)
  obtain ⟨i,j,hij,he⟩:=clique_color_collision f color (by omega)
  obtain ⟨hi,hj,hother⟩:=joined_clique_collision color a J hT f hcl i j hij he
  have hinj:=compressedColor_injective color a J hT f hcl i j hij he
  have hsurj:Function.Surjective (compressedColor color f i):=
    ((Fintype.bijective_iff_injective_and_card _).2 ⟨hinj,by simpa only [Fintype.card_option] using hcard⟩).2
  have hstay:∀ u,part u=i∨part u=j→color (g u)=a:=by
    intro u hu
    by_contra hna
    obtain ⟨k,hk⟩:=hsurj (some (color (g u)))
    have hki:k≠i:=by intro hh; simp [compressedColor,hh] at hk
    have hke:color (f k)=color (g u):=by simpa [compressedColor,hki] using hk
    have hkj:k≠j:=by intro hh;rw [hh,hj] at hke;exact hna hke.symm
    have hne:part u≠part (r k):=by rw [hr];rcases hu with hu|hu <;> rw [hu] <;> exact Ne.symm (by assumption)
    obtain ⟨hh,_,_⟩:=joined_same_color color a J _ _ (hg u (r k) hne) hke.symm
    exact hna hh
  have hpart:∀ x y,part x=i→part y=j→J.adj (g x) (g y):=by
    intro x y hx hy
    have hne:part x≠part y:=by rw [hx,hy];exact hij
    exact (joined_same_color color a J _ _ (hg x y hne)
      ((hstay x (Or.inl hx)).trans (hstay y (Or.inr hy)).symm)).2.2
  apply hNS (r i) (r j) (by simpa [hr] using hij)
  constructor
  · intro u hu
    rw [hr] at hu
    apply g.injective
    exact hM (g (r j)) (g u) (g (r i))
      (J.symm (hpart _ _ hu (hr j))) (J.symm (hpart _ _ (hr i) (hr j)))
  · intro v hv
    rw [hr] at hv
    apply g.injective
    exact hM (g (r i)) (g v) (g (r j))
      (hpart _ _ (hr i) hv) (hpart _ _ (hr i) (hr j))
theorem mergedPart_singleton (part:U→I) (a b:U) (hab:part a≠part b) (u:U)
    (h:SingletonPart (mergedPart part a b hab) u) :
    SingletonPart part u∧part u≠part a∧part u≠part b := by
  refine ⟨fun v hv=>h v ((mergedPart_eq_iff part a b hab v u).2 (Or.inl hv)),?_,?_⟩
  · intro hu
    have he:=h b ((mergedPart_eq_iff part a b hab b u).2 (Or.inr (Or.inr ⟨rfl,hu⟩)))
    exact hab (hu.symm.trans (congrArg part he).symm)
  · intro hu
    have he:=h a ((mergedPart_eq_iff part a b hab a u).2 (Or.inr (Or.inl ⟨rfl,hu⟩)))
    exact hab ((congrArg part he).trans hu)
theorem joined_zero_three_singletons [Fintype I] [Fintype K] (part:U→I) (hp:Function.Surjective part)
    (hE:∃ x y,part x≠part y)
    (hNS:∀ x y u v,part x≠part y→part u≠part v→part u≠part x→part u≠part y→
      part v≠part x→part v≠part y→
      ¬(SingletonPart part x∧SingletonPart part y∧SingletonPart part u∧SingletonPart part v))
    (color:V→K) (a:K) (J:Graph V) (hM:MatchingGraph J)
    (hcard:Fintype.card I=Fintype.card K+2) :
    Zero (multipartite part) (joined color a J) := by
  classical
  have hT:=matching_triangle_free J hM
  apply deleted_to_zero _ _ hE
  intro x y hxy he
  change part x≠part y at hxy
  by_cases hs:SingletonPart part x∧SingletonPart part y
  · let m:=mergedPart part x y hxy
    have hm:=mergedPart_adj part x y hxy hs.1 hs.2
    have hev:embeds (multipartite m) (joined color a J):=
      embeds_mono he (fun u v h=>(hm u v).2 h) (fun u v h=>h)
    have hc:=mergedPart_card y part
    have hmc:Fintype.card {i:I//i≠part y}=Fintype.card K+1:=by omega
    apply joined_no_two_singleton_multipartite m (mergedPart_surj part hp x y hxy) _ color a J hM hmc hev
    intro u v huv huv'
    obtain ⟨hu,hux,huy⟩:=mergedPart_singleton part x y hxy u huv'.1
    obtain ⟨hv,hvx,hvy⟩:=mergedPart_singleton part x y hxy v huv'.2
    have hne:part u≠part v:=fun hh=>huv ((mergedPart_eq_iff part x y hxy u v).2 (Or.inl hh))
    exact hNS x y u v hxy hne hux huy hvx hvy ⟨hs.1,hs.2,hu,hv⟩
  · obtain ⟨f,hf⟩:=clique_deleted_one_non_single part hp x y hs
    obtain ⟨g,hg⟩:=he
    have hb:=joined_clique_bound color a J hT (fun i=>g (f i)) (fun i j h=>hg _ _ (hf i j h))
    omega
end Joined
section Padding
variable {A B:Type*}
def padded (J:Graph A) : Graph (A⊕B) where
  adj u v:=match u,v with
    | Sum.inl x,Sum.inl y=>J.adj x y
    | _,_=>False
  symm:=by intro u v h;cases u <;> cases v <;> first | exact h | exact J.symm h
  loopless:=by intro u;cases u <;> first | exact id | exact J.loopless _
theorem padded_triangle_free (J:Graph A) (h:TriangleFree J) :
    TriangleFree (padded (B:=B) J) := by
  intro u v w huv hvw hwu
  cases u <;> cases v <;> cases w <;> first | exact huv | exact hvw | exact hwu | exact h _ _ _ huv hvw hwu
theorem padded_C4_free (J:Graph A) (h:C4Free J) :
    C4Free (padded (B:=B) J) := by
  intro x y z w hxz hyw hxy hyz hzw hwx
  cases x <;> cases y <;> cases z <;> cases w <;> try first | exact hxy | exact hyz | exact hzw | exact hwx
  exact h _ _ _ _ (fun he=>hxz (congrArg Sum.inl he)) (fun he=>hyw (congrArg Sum.inl he)) hxy hyz hzw hwx
theorem padded_matching (J:Graph A) (h:MatchingGraph J) :
    MatchingGraph (padded (B:=B) J) := by
  intro u v w huv huw
  cases u <;> cases v <;> cases w <;> try first | exact False.elim huv | exact False.elim huw
  exact congrArg Sum.inl (h _ _ _ huv huw)
def hostColor {K:Type*} (a:K) (color:B→K) : A⊕B→K
  | Sum.inl _=>a
  | Sum.inr b=>color b
def pairMatching (D:Type*) : Graph (D×Bool) where
  adj u v:=u.1=v.1∧u.2≠v.2
  symm:=by intro u v h;exact ⟨h.1.symm,h.2.symm⟩
  loopless u:=fun h=>h.2 rfl
theorem pairMatching_is_matching (D:Type*) : MatchingGraph (pairMatching D) := by
  intro u v w hv hw
  apply Prod.ext
  · exact hv.1.symm.trans hw.1
  · rcases u with ⟨u,b⟩;rcases v with ⟨v,c⟩;rcases w with ⟨w,e⟩
    cases b <;> cases c <;> cases e <;> simp_all [pairMatching]
theorem incidence_joined_zero {U I K F:Type*} [Fintype I] [Fintype K] [Field F]
    (part:U→I) (hp:Function.Surjective part)
    (hE:∃ x y,part x≠part y)
    (hNS:∀ x y,part x≠part y→SingletonPart part x→SingletonPart part y→
      ∀ u,SingletonPart part u→part u=part x∨part u=part y)
    (a:K) (color:B→K)
    (hcard:Fintype.card I=Fintype.card K+2) :
    Zero (multipartite part) (joined (hostColor (A:=(F×F)⊕(F×F)) a color) a (padded (incidenceGraph F))) :=
  joined_zero_two_singletons part hp hE hNS _ _ _
    (padded_triangle_free _ (incidence_triangle_free F)) (padded_C4_free _ (incidence_C4_free F)) hcard
theorem matching_joined_zero {U I K D:Type*} [Fintype I] [Fintype K]
    (part:U→I) (hp:Function.Surjective part)
    (hE:∃ x y,part x≠part y)
    (hNS:∀ x y u v,part x≠part y→part u≠part v→part u≠part x→part u≠part y→
      part v≠part x→part v≠part y→
      ¬(SingletonPart part x∧SingletonPart part y∧SingletonPart part u∧SingletonPart part v))
    (a:K) (color:B→K)
    (hcard:Fintype.card I=Fintype.card K+2) :
    Zero (multipartite part) (joined (hostColor (A:=D×Bool) a color) a (padded (pairMatching D))) :=
  joined_zero_three_singletons part hp hE hNS _ _ _
    (padded_matching _ (pairMatching_is_matching D)) hcard
theorem incidence_vertices (F:Type*) [Fintype F] :
    Fintype.card ((F×F)⊕(F×F))=2*(Fintype.card F)^2 := by
  simp [Fintype.card_prod,Fintype.card_sum,pow_two,two_mul]
end Padding
end QiPlateau
#print axioms QiPlateau.pair_symm
#print axioms QiPlateau.pair_loop
#print axioms QiPlateau.embeds_mono
#print axioms QiPlateau.zero_to_deleted
#print axioms QiPlateau.deleted_to_zero
#print axioms QiPlateau.zero_iff_deleted
#print axioms QiPlateau.zero_monotone
#print axioms QiPlateau.clique_deleted_non_single
#print axioms QiPlateau.clique_deleted_one_non_single
#print axioms QiPlateau.multipartite_zero_small_singletons
#print axioms QiPlateau.two_points_one_line
#print axioms QiPlateau.two_lines_one_point
#print axioms QiPlateau.incidence_triangle_free
#print axioms QiPlateau.incidence_C4_free
#print axioms QiPlateau.incidence_count
#print axioms QiPlateau.tripartite_triangle_C4_zero
#print axioms QiPlateau.joined_same_color
#print axioms QiPlateau.clique_color_collision
#print axioms QiPlateau.joined_clique_collision
#print axioms QiPlateau.compressedColor_injective
#print axioms QiPlateau.joined_clique_bound
#print axioms QiPlateau.joined_no_double_multipartite
#print axioms QiPlateau.mergedPart_eq_iff
#print axioms QiPlateau.mergedPart_surj
#print axioms QiPlateau.mergedPart_adj
#print axioms QiPlateau.mergedPart_double
#print axioms QiPlateau.mergedPart_card
#print axioms QiPlateau.joined_zero_two_singletons
#print axioms QiPlateau.matching_triangle_free
#print axioms QiPlateau.joined_no_two_singleton_multipartite
#print axioms QiPlateau.mergedPart_singleton
#print axioms QiPlateau.joined_zero_three_singletons
#print axioms QiPlateau.padded_triangle_free
#print axioms QiPlateau.padded_C4_free
#print axioms QiPlateau.padded_matching
#print axioms QiPlateau.pairMatching_is_matching
#print axioms QiPlateau.incidence_joined_zero
#print axioms QiPlateau.matching_joined_zero
#print axioms QiPlateau.incidence_vertices
