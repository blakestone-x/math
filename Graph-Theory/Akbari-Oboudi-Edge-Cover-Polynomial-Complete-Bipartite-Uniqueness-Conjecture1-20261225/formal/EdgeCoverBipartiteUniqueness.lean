import Mathlib.Analysis.MeanInequalities
import Mathlib.RingTheory.Polynomial.Vieta
open Finset Polynomial
open scoped BigOperators
namespace EdgeCoverUnique
noncomputable section

abbrev Edges (q p : ℕ) := Fin q × Fin p
variable {q p r : ℕ}

def coversA (T : Finset (Edges q p)) : Prop := ∀ a : Fin q, ∃ i : Fin p, (a,i)∈T

def coversB (N : Fin q → Fin p → Fin r) (T : Finset (Edges q p)) : Prop :=
  ∀ b : Fin r, ∃ e ∈ T, N e.1 e.2=b

def onlyAsets (q p : ℕ) : Finset (Finset (Edges q p)) := by
  classical exact univ.filter coversA

def coverSets (N : Fin q → Fin p → Fin r) : Finset (Finset (Edges q p)) := by
  classical exact univ.filter (fun T => coversA T ∧ coversB N T)

def deficitSets (N : Fin q → Fin p → Fin r) : Finset (Finset (Edges q p)) := by
  classical exact univ.filter (fun T => coversA T ∧ ¬ coversB N T)

def poly (S : Finset (Finset (Edges q p))) : Polynomial ℝ := ∑ T ∈ S, X^T.card

def edgeCoverPoly (N : Fin q → Fin p → Fin r) : Polynomial ℝ := poly (coverSets N)
def APoly (q p : ℕ) : Polynomial ℝ := poly (onlyAsets q p)
def deficitPoly (N : Fin q → Fin p → Fin r) : Polynomial ℝ := poly (deficitSets N)

@[simp] theorem mem_onlyA {T : Finset (Edges q p)} :
    T ∈ onlyAsets q p ↔ coversA T := by classical simp [onlyAsets]
@[simp] theorem mem_cover {N : Fin q → Fin p → Fin r} {T : Finset (Edges q p)} :
    T ∈ coverSets N ↔ coversA T ∧ coversB N T := by classical simp [coverSets]
@[simp] theorem mem_deficit {N : Fin q → Fin p → Fin r} {T : Finset (Edges q p)} :
    T ∈ deficitSets N ↔ coversA T ∧ ¬coversB N T := by classical simp [deficitSets]

theorem deficit_identity (N : Fin q → Fin p → Fin r) :
    deficitPoly N = APoly q p-edgeCoverPoly N := by
  classical
  have he : coverSets N ∪ deficitSets N = onlyAsets q p := by
    ext T
    simp only [mem_union,mem_cover,mem_deficit,mem_onlyA]
    tauto
  have hd : Disjoint (coverSets N) (deficitSets N) := by
    rw [disjoint_left]
    intro T hT hD
    exact (mem_deficit.mp hD).2 (mem_cover.mp hT).2
  unfold deficitPoly APoly edgeCoverPoly poly
  rw [← he,sum_union hd]
  ring

theorem poly_coeff (S : Finset (Finset (Edges q p))) (k : ℕ) :
    (poly S).coeff k = ((S.filter (fun T => T.card=k)).card : ℝ) := by
  classical
  unfold poly
  rw [Polynomial.finset_sum_coeff,Finset.card_filter,Nat.cast_sum]
  apply sum_congr rfl
  intro T hT
  rw [Polynomial.coeff_X_pow]
  by_cases h : T.card=k
  · simp [h]
  · simp [h,Ne.symm h]

theorem poly_coeff_nonzero {S : Finset (Finset (Edges q p))} {T : Finset (Edges q p)}
    (hT : T ∈ S) : (poly S).coeff T.card ≠ 0 := by
  classical
  rw [poly_coeff]
  have hc : 0<(S.filter (fun U => U.card=T.card)).card :=
    card_pos.mpr ⟨T,mem_filter.mpr ⟨hT,rfl⟩⟩
  exact_mod_cast hc.ne'

theorem poly_natDegree_le (S : Finset (Finset (Edges q p))) (d : ℕ)
    (h : ∀ T ∈ S, T.card≤d) : (poly S).natDegree≤d := by
  classical
  rw [Polynomial.natDegree_le_iff_coeff_eq_zero]
  intro k hk
  rw [poly_coeff]
  have he : S.filter (fun T => T.card=k)=∅ := by
    ext T
    simp only [mem_filter,not_mem_empty,iff_false]
    rintro ⟨hT,he⟩
    have hh := h T hT
    omega
  simp [he]

def starB (N : Fin q → Fin p → Fin r) (b : Fin r) : Finset (Edges q p) := by
  classical exact univ.filter (fun e => N e.1 e.2=b)

@[simp] theorem mem_starB {N : Fin q → Fin p → Fin r} {b : Fin r} {e : Edges q p} :
    e∈starB N b ↔ N e.1 e.2=b := by classical simp [starB]

theorem starB_card_le (N : Fin q → Fin p → Fin r)
    (hN : ∀ a, Function.Injective (N a)) (b : Fin r) :
    (starB N b).card≤q := by
  classical
  have hc : ((starB N b).image Prod.fst).card = (starB N b).card := by
    apply card_image_of_injOn
    intro x hx y hy hxy
    apply Prod.ext hxy
    apply hN x.1
    have hx' := mem_starB.mp hx
    have hy' := mem_starB.mp hy
    rw [hx',hxy,hy']
  rw [← hc]
  simpa using card_le_univ ((starB N b).image Prod.fst)

theorem complement_star_coversA (N : Fin q → Fin p → Fin r)
    (hN : ∀ a, Function.Injective (N a)) (hp : 2≤p) (b : Fin r) :
    coversA ((starB N b)ᶜ) := by
  classical
  intro a
  let i : Fin p := ⟨0,by omega⟩
  let j : Fin p := ⟨1,by omega⟩
  have hij : i≠j := by intro h; have hh := congrArg Fin.val h; simp [i,j] at hh
  by_cases hi : N a i=b
  · refine ⟨j,?_⟩
    rw [mem_compl,mem_starB]
    intro hj
    exact hij (hN a (hi.trans hj.symm))
  · exact ⟨i,by simpa using hi⟩

theorem complement_star_deficit (N : Fin q → Fin p → Fin r)
    (hN : ∀ a, Function.Injective (N a)) (hp : 2≤p) (b : Fin r) :
    (starB N b)ᶜ ∈ deficitSets N := by
  classical
  rw [mem_deficit]
  refine ⟨complement_star_coversA N hN hp b,?_⟩
  intro h
  obtain ⟨e,he,heq⟩ := h b
  exact (mem_compl.mp he) (mem_starB.mpr heq)

theorem complement_star_card (N : Fin q → Fin p → Fin r) (b : Fin r) :
    ((starB N b)ᶜ).card=q*p-(starB N b).card := by
  classical
  rw [card_compl,Fintype.card_prod,Fintype.card_fin,Fintype.card_fin]

def completeN (q p : ℕ) : Fin q → Fin p → Fin p := fun _ i => i

theorem complete_star_card (b : Fin p) : (starB (completeN q p) b).card=q := by
  classical
  have he : starB (completeN q p) b = univ.image (fun a : Fin q => (a,b)) := by
    ext e
    rcases e with ⟨a,i⟩
    simp [completeN,eq_comm]
  rw [he,card_image_of_injective _ (fun x y h => congrArg Prod.fst h),card_univ,Fintype.card_fin]

theorem complete_deficit_degree_le (q p : ℕ) :
    (deficitPoly (completeN q p)).natDegree≤q*p-q := by
  classical
  apply poly_natDegree_le
  intro T hT
  obtain ⟨ha,hb⟩ := mem_deficit.mp hT
  have hh : ∃ b : Fin p, ∀ e∈T, completeN q p e.1 e.2≠b := by
    simpa [coversB,not_forall,not_exists,not_and] using hb
  obtain ⟨b,hb⟩ := hh
  have hsub : T ⊆ (starB (completeN q p) b)ᶜ := by
    intro e he
    rw [mem_compl,mem_starB]
    exact hb e he
  have hc := card_le_card hsub
  rw [complement_star_card,complete_star_card] at hc
  exact hc

theorem bipartite_edge_cover_unique (N : Fin q → Fin p → Fin r)
    (hp : 2≤p) (hq : 0<q) (hN : ∀ a, Function.Injective (N a))
    (heq : edgeCoverPoly N=edgeCoverPoly (completeN q p)) :
    r=p ∧ ∀ a, Function.Bijective (N a) := by
  classical
  have hdef : deficitPoly N=deficitPoly (completeN q p) := by rw [deficit_identity,deficit_identity,heq]
  have hdeg : (deficitPoly N).natDegree≤q*p-q := hdef ▸ complete_deficit_degree_le q p
  have hall : ∀ b : Fin r, (starB N b).card=q := by
    intro b
    have hcb := complement_star_deficit N hN hp b
    have hne := poly_coeff_nonzero hcb
    have hle := Polynomial.le_natDegree_of_ne_zero hne
    have hstar := starB_card_le N hN b
    rw [complement_star_card] at hle
    change q*p-(starB N b).card ≤ (deficitPoly N).natDegree at hle
    have hq' : q≤q*p := by simpa using Nat.mul_le_mul_left q (show 1≤p by omega)
    omega
  have hsurj : ∀ a, Function.Surjective (N a) := by
    intro a b
    have hcard : ((starB N b).image Prod.fst).card=q := by
      rw [card_image_of_injOn, hall b]
      intro x hx y hy hxy
      apply Prod.ext hxy
      apply hN x.1
      have hx' := mem_starB.mp hx
      have hy' := mem_starB.mp hy
      rw [hx',hxy,hy']
    have he : (starB N b).image Prod.fst = univ := (card_eq_iff_eq_univ _).mp (by simpa using hcard)
    have ha : a ∈ (starB N b).image Prod.fst := by rw [he]; simp
    obtain ⟨e,he,hfst⟩ := mem_image.mp ha
    exact ⟨e.2,by rw [← hfst]; exact mem_starB.mp he⟩
  have hbij : ∀ a, Function.Bijective (N a) := fun a => ⟨hN a,hsurj a⟩
  let a : Fin q := ⟨0,hq⟩
  have hc := Fintype.card_congr (Equiv.ofBijective (N a) (hbij a))
  simp only [Fintype.card_fin] at hc
  exact ⟨hc.symm,hbij⟩


theorem central_step (h : ℕ) (hh : 0<h) :
    (2*(h+1)).choose (h+1) ≤ 4*(2*h).choose h := by
  have h1 := Nat.choose_succ_succ (2*h+1) h
  have h2 := Nat.choose_succ_left (2*h) h hh
  have h3 := Nat.choose_succ_succ (2*h) h
  have he1 := Nat.choose_le_middle (h-1) (2*h)
  have he2 := Nat.choose_le_middle (h+1) (2*h)
  rw [show 2*h/2=h by omega] at he1 he2
  simp only [Nat.succ_eq_add_one] at h1 h2 h3
  rw [show 2*(h+1)=2*h+1+1 by omega]
  omega

theorem central_bound (h : ℕ) (hh : 5≤h) :
    (2*h).choose h+4≤2^(2*h-2) := by
  have hshift : h=5+(h-5) := by omega
  rw [hshift]
  induction (h-5) with
  | zero => decide
  | succ j ih =>
    have H : 5+j.succ = (5+j)+1 := by omega
    rw [H]
    have hs := central_step (5+j) (by omega)
    have hp : 2*(5+j+1)-2=(2*(5+j)-2)+2 := by omega
    rw [hp,pow_add]
    norm_num
    omega

theorem forbidden_pair_bound {β : Type*} [DecidableEq β] (E P : Finset β)
    (S : Finset (Finset β)) (k : ℕ) (hP : P⊆E) (hP2 : P.card=2)
    (hS : S⊆E.powersetCard k) (hh : ∀ T∈S, (T∩P).Nonempty) :
    S.card+(E.card-2).choose k≤E.card.choose k := by
  classical
  let bad := (E\P).powersetCard k
  have hb : bad⊆E.powersetCard k := powersetCard_mono sdiff_subset
  have hd : Disjoint S bad := by
    rw [disjoint_left]
    intro T hT hTb
    obtain ⟨e,he⟩ := hh T hT
    have heT := (mem_inter.mp he).1
    have heP := (mem_inter.mp he).2
    have hsub := (mem_powersetCard.mp hTb).1
    exact (mem_sdiff.mp (hsub heT)).2 heP
  have hc := card_le_card (union_subset hS hb)
  rw [card_union_of_disjoint hd] at hc
  change S.card+((E\P).powersetCard k).card≤(E.powersetCard k).card at hc
  rw [card_powersetCard,card_powersetCard,card_sdiff hP,hP2] at hc
  exact hc

theorem two_pairs_six_bound {β : Type*} [DecidableEq β] (E P Q : Finset β)
    (S : Finset (Finset β)) (hE : E.card=6) (hP : P⊆E) (hQ : Q⊆E)
    (hP2 : P.card=2) (hQ2 : Q.card=2) (hPQ : Disjoint P Q)
    (hS : S⊆E.powersetCard 3)
    (hp : ∀ T∈S, (T∩P).Nonempty) (hq : ∀ T∈S, (T∩Q).Nonempty) : S.card≤12 := by
  classical
  let BP := (E\P).powersetCard 3
  let BQ := (E\Q).powersetCard 3
  have hp4 : BP.card=4 := by dsimp [BP]; rw [card_powersetCard,card_sdiff hP,hP2,hE]; decide
  have hq4 : BQ.card=4 := by dsimp [BQ]; rw [card_powersetCard,card_sdiff hQ,hQ2,hE]; decide
  have hpq : Disjoint BP BQ := by
    rw [disjoint_left]
    intro T hT hT'
    have hsub : T⊆E\(P∪Q) := by
      intro e he
      have h1 := mem_sdiff.mp ((mem_powersetCard.mp hT).1 he)
      have h2 := mem_sdiff.mp ((mem_powersetCard.mp hT').1 he)
      exact mem_sdiff.mpr ⟨h1.1,by simp [h1.2,h2.2]⟩
    have hc := card_le_card hsub
    rw [(mem_powersetCard.mp hT).2,card_sdiff (union_subset hP hQ),hE,
      card_union_of_disjoint hPQ,hP2,hQ2] at hc
    omega
  have hsp : Disjoint S BP := by
    rw [disjoint_left]
    intro T hT hB
    obtain ⟨e,he⟩ := hp T hT
    exact (mem_sdiff.mp ((mem_powersetCard.mp hB).1 (mem_inter.mp he).1)).2 (mem_inter.mp he).2
  have hsq : Disjoint S BQ := by
    rw [disjoint_left]
    intro T hT hB
    obtain ⟨e,he⟩ := hq T hT
    exact (mem_sdiff.mp ((mem_powersetCard.mp hB).1 (mem_inter.mp he).1)).2 (mem_inter.mp he).2
  have hdis : Disjoint S (BP∪BQ) := disjoint_union_right.mpr ⟨hsp,hsq⟩
  have hbP : BP⊆E.powersetCard 3 := powersetCard_mono sdiff_subset
  have hbQ : BQ⊆E.powersetCard 3 := powersetCard_mono sdiff_subset
  have hc := card_le_card (union_subset hS (union_subset hbP hbQ))
  rw [card_union_of_disjoint hdis,card_union_of_disjoint hpq,hp4,hq4,card_powersetCard,hE] at hc
  rw [show Nat.choose 6 3=20 by decide] at hc
  omega

theorem one_pair_eight_bound {β : Type*} [DecidableEq β] (E P : Finset β)
    (S : Finset (Finset β)) (hE : E.card=8) (hP : P⊆E) (hP2 : P.card=2)
    (hS : S⊆E.powersetCard 4) (hp : ∀ T∈S, (T∩P).Nonempty) : S.card≤55 := by
  have h := forbidden_pair_bound E P S 4 hP hP2 hS hp
  rw [hE] at h
  rw [show 8-2=6 by decide,show Nat.choose 6 4=15 by decide,show Nat.choose 8 4=70 by decide] at h
  omega


section ProductBounds
variable {I : Type*} [Fintype I] [DecidableEq I]

omit [DecidableEq I] in
theorem product_le_pow_sum (a c : I → ℕ) (h : ∀ i, c i≤2^a i) :
    (∏ i, c i) ≤ 2^(∑ i, a i) := by
  rw [← prod_pow_eq_pow_sum]
  exact prod_le_prod' (fun i hi => h i)

theorem product_loss_four (a c : I → ℕ) (h : ∀ i, c i≤2^a i)
    (i : I) (hi : c i+4≤2^a i) : (∏ j, c j)+4≤2^(∑ j, a j) := by
  classical
  let rest := ∏ j ∈ univ.erase i, 2^a j
  have hr : 1≤rest := by
    unfold rest
    rw [prod_pow_eq_pow_sum]
    exact Nat.one_le_pow _ _ (by decide)
  have hprod : (∏ j ∈ univ.erase i, c j) ≤ rest :=
    prod_le_prod' (fun j hj => h j)
  calc
    (∏ j, c j)+4 = (c i)*(∏ j ∈ univ.erase i, c j)+4 := by
      rw [mul_prod_erase _ _ (mem_univ i)]
    _ ≤ c i*rest+4 := by
      exact Nat.add_le_add_right (Nat.mul_le_mul_left _ hprod) _
    _ ≤ (c i+4)*rest := by
      rw [Nat.add_mul]
      exact Nat.add_le_add_left (by simpa using Nat.mul_le_mul_left 4 hr) _
    _ ≤ (2^a i)*rest := Nat.mul_le_mul_right _ hi
    _ = 2^(∑ j, a j) := by
      unfold rest
      rw [mul_prod_erase univ (fun j => (2:ℕ)^a j) (mem_univ i),prod_pow_eq_pow_sum]

/-- Exact global arithmetic obstruction: the path and unicyclic losses of at
least four cannot occur when the target has 2^q−2 minimum covers. -/
theorem no_component_loss (q : ℕ) (hq : 5≤q) (a c : I → ℕ)
    (hS : (∑ i, a i)≤q) (h : ∀ i, c i≤2^a i)
    (hcount : 2^q-2≤∏ i, c i) :
    (∑ i, a i)=q ∧ ∀ i, c i+4>2^a i := by
  have hp := product_le_pow_sum a c h
  have hqpow : 4≤2^q := by
    exact Nat.pow_le_pow_right (show 0<(2:ℕ) by decide) (show 2≤q by omega)
  refine ⟨?_,?_⟩
  · by_contra hne
    have hh : (∑ i, a i)≤q-1 := by omega
    have hlt := Nat.pow_le_pow_right (by decide : 0<2) hh
    have he : 2^q=2^(q-1)*2 := by
      rw [← pow_succ,show q-1+1=q by omega]
    have h2 : 4≤2^(q-1) := Nat.pow_le_pow_right (show 0<(2:ℕ) by decide) (show 2≤q-1 by omega)
    omega
  · intro i
    by_contra hi
    have hbad : c i+4≤2^a i := by omega
    have hh := product_loss_four a c h i hbad
    have hpq := Nat.pow_le_pow_right (by decide : 0<2) hS
    omega

/-- Choosing one of three distinct local choices while fixing the other components
injects three missed tuples into the complement of the globally covering tuples. -/
theorem missing_three {α : I → Type*} [(i : I) → Fintype (α i)] [DecidableEq (∀ i, α i)]
    (G : Finset (∀ i, α i)) (i : I) (fixed : ∀ j, α j)
    (three : Fin 3 ↪ α i) (hbad : ∀ k : Fin 3, Function.update fixed i (three k)∉G) :
    G.card+3≤Fintype.card (∀ i, α i) := by
  classical
  let miss := (univ : Finset (Fin 3)).image (fun k => Function.update fixed i (three k))
  have hi : Function.Injective (fun k : Fin 3 => Function.update fixed i (three k)) := by
    intro k l h
    apply three.injective
    have hh := congrFun h i
    simpa using hh
  have hc : miss.card=3 := by
    unfold miss
    rw [card_image_of_injective _ hi,card_univ,Fintype.card_fin]
  have hd : Disjoint G miss := by
    rw [disjoint_left]
    intro f hf hm
    obtain ⟨k,hk,rfl⟩ := mem_image.mp hm
    exact hbad k hf
  have h := card_le_univ (G∪miss)
  rw [card_union_of_disjoint hd,hc] at h
  exact h

theorem no_triangle_when_two_missing {α : I → Type*} [(i : I) → Fintype (α i)] [DecidableEq (∀ i, α i)]
    (q : ℕ) (hq : 5≤q) (G : Finset (∀ i, α i)) (i : I) (fixed : ∀ j, α j)
    (three : Fin 3 ↪ α i)
    (hbad : ∀ k : Fin 3, Function.update fixed i (three k)∉G)
    (hG : G.card=2^q-2) (htotal : Fintype.card (∀ i, α i)=2^q) : False := by
  have hh := missing_three G i fixed three hbad
  rw [hG,htotal] at hh
  have hpow : 2≤2^q := Nat.pow_le_pow_right (show 0<(2:ℕ) by decide) (show 1≤q by omega)
  omega

end ProductBounds
end
end EdgeCoverUnique
