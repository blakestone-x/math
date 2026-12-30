import DiversityClusters
import DiversityContraction
import DiversityRepresentation
open scoped BigOperators
noncomputable section
open Classical
namespace DiversityHypergraph
universe u v
variable {V:Type u} {E:Type v} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]
section UnweightedFinal
open DiversityCap

def discreteVal (A:Finset V) : ℝ := if 1<A.card then 1 else 0

def singletonCuts (i:V) (x:V) : Bool := decide (i=x)

def discreteWeights : (V→Bool)→ℝ :=
  aggregate (fun _l:Label V=>2/(labelCount V:ℝ))
    (labeledCut singletonCuts (fun _=>true))

theorem discreteWeights_nonneg (c:V→Bool) : 0≤discreteWeights c :=
  aggregate_nonneg _ _ (fun _=>by positivity) _

theorem discreteWeights_eq (A:Finset V) :
    cutSum discreteWeights id A=2*rate singletonCuts (fun _=>true) A := by
  unfold discreteWeights
  rw [aggregate_eq]
  unfold cutSum rate
  rw [←Finset.mul_sum]
  ring

theorem discreteWeights_bounds (A:Finset V) :
    discreteVal A≤cutSum discreteWeights id A ∧ cutSum discreteWeights id A≤2 := by
  rw [discreteWeights_eq]
  constructor
  · unfold discreteVal
    split
    · rename_i h
      obtain ⟨x,y,hx,hy,hne⟩:=Finset.one_lt_card_iff.1 h
      have ha:active (fun i=>crosses (singletonCuts i) A) (fun _=>true):=
        ⟨x,⟨x,hx,y,hy,by simp [singletonCuts,hne]⟩,rfl⟩
      linarith [active_rate_lower singletonCuts (fun _=>true) A ha]
    · linarith [rate_nonneg singletonCuts (fun _=>true) A]
  · linarith [rate_le_one singletonCuts (fun _=>true) A]

omit [Fintype V] [Fintype E] in
theorem diameter_cover_card (edges:E→Finset V) (A:Finset V) (r:ℕ)
    (hdiam:∀ x∈A,∀y∈A,∃F:Finset E,Reach edges F x y ∧ F.card≤r) :
    ∃ F:Finset E,Cover edges F A ∧ F.card≤r*(A.card-1) := by
  by_cases hA:A.Nonempty
  · obtain ⟨a,ha⟩:=hA
    let S:=A.erase a
    have hh (x:↥S):∃F:Finset E,Reach edges F a x.val ∧ F.card≤r:=
      hdiam a ha x.val (Finset.mem_erase.1 x.prop).2
    choose P hP hcard using hh
    let F:Finset E:=(Finset.univ:Finset ↥S).biUnion P
    have hf:∀x∈A,Reach edges F a x:=by
      intro x hx
      by_cases he:x=a
      · subst x
        exact .refl _
      · exact reach_mono (Finset.subset_biUnion_of_mem P (Finset.mem_univ (⟨x,Finset.mem_erase.2 ⟨he,hx⟩⟩:↥S))) (hP _)
    refine ⟨F,fun x hx y hy=>reach_trans (reach_symm (hf x hx)) (hf y hy),?_⟩
    have hsum:∑x:↥S,(P x).card≤∑ _x:↥S,r:=Finset.sum_le_sum (fun x _=>hcard x)
    have hcardS:Fintype.card ↥S=A.card-1:=by rw [Fintype.card_coe,Finset.card_erase_of_mem ha]
    calc
      F.card≤∑x:↥S,(P x).card:=Finset.card_biUnion_le
      _ ≤ _:=hsum
      _ = r*(A.card-1):=by simp [S,Finset.card_erase_of_mem ha,Nat.mul_comm]
  · have he:A=∅:=Finset.not_nonempty_iff_eq_empty.1 hA
    refine ⟨∅,?_,by simp⟩
    intro x hx
    simp [he] at hx

omit [Fintype E] [DecidableEq E] in
theorem unit_cost (F:Finset E) : cost (fun _=>1) F=(F.card:ℝ):=by simp [cost]

/-- Precise external graph-Steiner embedding input (e.g. the classical
    random-tree graph theorem). Only graphs with edges of at most two
    vertices are used by the unweighted proof. -/
def GraphSteinerInput (N:ℕ) (L:ℝ) : Prop :=
  ∀ (W:Type u) [Fintype W] [DecidableEq W] (J:Type v) [Fintype J] [DecidableEq J]
    (edges:J→Finset W) (w:J→ℝ), Fintype.card W≤N →
    (∀ e,(edges e).card≤2) → (∀ e,0≤w e) →
    (∀ x y,Reach edges Finset.univ x y) →
    ∃ Z:(W→Bool)→ℝ,(∀ c,0≤Z c) ∧
      (∀ A:Finset W,∃ F:Finset J,Cover edges F A ∧ cost w F≤cutSum Z id A) ∧
      (∀ A:Finset W,∀ F:Finset J,Cover edges F A→cutSum Z id A≤L*cost w F)

theorem cutSum_add_scaled (X Y Z:(V→Bool)→ℝ) (a b:ℝ) (A:Finset V) :
    cutSum (fun c=>a*X c+b*Y c+Z c) id A=
      a*cutSum X id A+b*cutSum Y id A+cutSum Z id A := by
  unfold cutSum
  simp_rw [add_mul,mul_assoc,Finset.sum_add_distrib,←Finset.mul_sum]

/-- Complete cluster reduction from the ordinary graph-Steiner embedding
    theorem to the source unweighted hypergraph upper bound, with explicit
    coefficient 12Lk+6N/(k+1)+2. The graph theorem is the sole external input. -/
theorem unweighted_from_graph (N k:ℕ) (L:ℝ) (hL:0≤L)
    (hGraph:GraphSteinerInput.{u,max u v} N L) :
    UnweightedInput.{u,v} N (12*L*k+6*(N:ℝ)/(k+1)+2) := by
  intro W _ _ J _ _ edges hN hconn
  by_cases hW:Nonempty W
  · obtain ⟨a₀⟩:=hW
    obtain ⟨C,hC,hstop⟩:=cluster_find edges k
    let G:=starEdges edges C a₀
    let Y:=bigBlocks C
    let Q:=contractEdges G Y
    let qw:(J×Block C)→ℝ:=fun _=>1
    have hGconn:=star_connectivity edges C a₀ hconn
    have hQconn:=contract_connected G Y hGconn
    have hQcard:Fintype.card (Contracted G Y)≤N:=
      (contract_card_le G Y).trans ((block_card_le C).trans hN)
    obtain ⟨Z,hZ,hZlo,hZhi⟩:=hGraph (Contracted G Y) (J×Block C)
      Q qw hQcard (fun e=>(contract_edge_card G Y e).trans (star_card edges C a₀ e))
      (by intro e; norm_num [qw]) hQconn
    obtain ⟨dist,hdist⟩:=pairDistance_exists G qw (by intro e; norm_num [qw]) hGconn
    obtain ⟨R,hR,hReq⟩:=ranges_cut_representation dist Y
    let Zp:(W→Bool)→ℝ:=aggregate Z (fun c=>c∘contractMap G Y∘block C)
    let Rp:(W→Bool)→ℝ:=aggregate R (fun c=>c∘block C)
    let Zfinal:(W→Bool)→ℝ:=fun c=>6*Zp c+3*Rp c+discreteWeights c
    have hZp:∀c,0≤Zp c:=aggregate_nonneg _ _ hZ
    have hRp:∀c,0≤Rp c:=aggregate_nonneg _ _ hR
    have hZpeq (A:Finset W) :cutSum Zp id A=
        cutSum Z id ((blockImage C A).image (contractMap G Y)):=by
      rw [show cutSum Zp id A=cutSum Z (fun c=>c∘contractMap G Y∘block C) A from aggregate_eq _ _ _]
      change cutSum Z (fun c=>(c∘contractMap G Y)∘block C) A=_
      rw [cutSum_pullback (block C) Z (fun c=>c∘contractMap G Y) A,
        show (fun c=>c∘contractMap G Y)=(fun c=>id c∘contractMap G Y) by rfl,
        cutSum_pullback (contractMap G Y) Z id (A.image (block C))]
      rfl
    have hRpeq (A:Finset W):cutSum Rp id A=∑y∈Y,distRange dist y (blockImage C A):=by
      rw [show cutSum Rp id A=cutSum R (fun c=>c∘block C) A from aggregate_eq _ _ _]
      change cutSum R (fun c=>id c∘block C) A=_
      rw [cutSum_pullback (block C) R id A]
      exact hReq _
    have hfinal (A:Finset W):cutSum Zfinal id A=
        6*cutSum Z id ((blockImage C A).image (contractMap G Y))+
        3*(∑y∈Y,distRange dist y (blockImage C A))+cutSum discreteWeights id A:=by
      change cutSum (fun c=>6*Zp c+3*Rp c+discreteWeights c) id A=_
      rw [cutSum_add_scaled,hZpeq,hRpeq]
    refine ⟨Zfinal,?_,?_,?_⟩
    · intro c
      exact add_nonneg (add_nonneg (mul_nonneg (by norm_num) (hZp c))
        (mul_nonneg (by norm_num) (hRp c))) (discreteWeights_nonneg c)
    · intro e
      have hdiam:∀ x∈blockImage C (edges e),∀y∈blockImage C (edges e),dist x y≤2:=by
        intro x hx y hy
        have hh:=hdist.lower_path {(e,x),(e,y)} x y (star_path_two edges C a₀ e hx hy)
        have hcard:({(e,x),(e,y)}:Finset (J×Block C)).card≤2:=(Finset.card_insert_le _ _).trans (by simp)
        have hc:cost qw {(e,x),(e,y)}≤2:=by
          change cost (fun _=>1) _≤_
          rw [unit_cost]
          exact_mod_cast hcard
        exact hh.trans hc
      have hs:(∑ y∈Y,distRange dist y (blockImage C (edges e)))≤2*(N:ℝ)/(k+1):=by
        have hsum:(∑ y∈Y,distRange dist y (blockImage C (edges e)))≤
            ∑ _y∈Y,(2:ℝ):=Finset.sum_le_sum (fun y _=>distRange_diameter_le G qw dist hdist _ 2 (by norm_num) hdiam y)
        have hCcard:=clusters_card_bound edges k C hC
        have hYC:Y.card≤C.card:=bigBlocks_card C
        have hYC' : (Y.card:ℝ)≤C.card:=by exact_mod_cast hYC
        have hCcard':(C.card:ℝ)*((k:ℝ)+1)≤Fintype.card W:=by exact_mod_cast hCcard
        have hN':(Fintype.card W:ℝ)≤N:=by exact_mod_cast hN
        have hY : (Y.card:ℝ)≤(N:ℝ)/(k+1):=by
          apply (le_div_iff₀ (by positivity:0<(k:ℝ)+1)).2
          nlinarith only [mul_le_mul_of_nonneg_right hYC' (by positivity:0≤(k:ℝ)+1),hCcard',hN']
        simp only [Finset.sum_const,nsmul_eq_mul] at hsum
        calc
          _ ≤ (Y.card:ℝ)*2:=hsum
          _ ≤ ((N:ℝ)/(k+1))*2:=mul_le_mul_of_nonneg_right hY (by norm_num)
          _ = _:=by ring
      let A:= (blockImage C (edges e)).image (contractMap G Y)
      have hAcard:A.card≤k+1:=(contract_image_card G Y (blockImage C (edges e))).trans
        (Nat.add_le_add_right (blockImage_small_count hC hstop e) 1)
      have hQdiam:∀ x∈A,∀y∈A,∃F:Finset (J×Block C),Reach Q F x y ∧ F.card≤2:=by
        intro x hx y hy
        obtain ⟨a,ha,rfl⟩:=Finset.mem_image.1 hx
        obtain ⟨b,hb,rfl⟩:=Finset.mem_image.1 hy
        exact ⟨{(e,a),(e,b)},reach_contract G Y (star_path_two edges C a₀ e ha hb),
          (Finset.card_insert_le _ _).trans (by simp)⟩
      obtain ⟨F,hF,hFc⟩:=diameter_cover_card Q A 2 hQdiam
      have hFbound:F.card≤2*k:=by omega
      have hcost:cost qw F≤(2:ℝ)*k:=by
        change cost (fun _=>1) F≤_
        rw [unit_cost]
        exact_mod_cast hFbound
      have hZbound:cutSum Z id A≤2*L*k:=by
        have hh:=hZhi A F hF
        have hh':=mul_le_mul_of_nonneg_left hcost hL
        nlinarith only [hh,hh']
      rw [hfinal]
      change 6*cutSum Z id A+3*(∑y∈Y,distRange dist y (blockImage C (edges e)))+
        cutSum discreteWeights id (edges e)≤_
      calc
        _ ≤ 6*(2*L*k)+3*(2*(N:ℝ)/(k+1))+2:=
          add_le_add (add_le_add (mul_le_mul_of_nonneg_left hZbound (by norm_num)) (mul_le_mul_of_nonneg_left hs (by norm_num))) (discreteWeights_bounds (edges e)).2
        _ = _:=by ring
    · intro A
      let T:=(blockImage C A).image (contractMap G Y)
      obtain ⟨F,hF,hFcost⟩:=hZlo T
      obtain ⟨G',hG',hGcost⟩:=additive_contraction G qw (by intro e; norm_num [qw]) dist hdist Y (blockImage C A) F hF
      obtain ⟨H,hH,hHcard⟩:=star_cover_lift edges C a₀ G' k hC A hG'
      refine ⟨H,hH,?_⟩
      have hc:(H.card:ℝ)≤3*(G'.card:ℝ)+discreteVal A:=by
        unfold discreteVal
        by_cases h:A.card≤1
        · rw [if_neg (by omega)]
          rw [if_pos h] at hHcard
          exact_mod_cast hHcard
        · rw [if_pos (by omega)]
          rw [if_neg h] at hHcard
          exact_mod_cast hHcard
      change cost (fun _=>1) G'≤_ at hGcost
      rw [unit_cost] at hGcost
      rw [hfinal]
      change (H.card:ℝ)≤6*cutSum Z id T+3*(∑ y∈Y,distRange dist y (blockImage C A))+cutSum discreteWeights id A
      linarith only [hc,hGcost,hFcost,(discreteWeights_bounds A).1]
  · let W₀:(W→Bool)→ℝ:=fun _=>0
    have he (A:Finset W):cutSum W₀ id A=0:=by simp [W₀,cutSum]
    refine ⟨W₀,by intro c; norm_num [W₀],?_,?_⟩
    · intro e
      rw [he]
      positivity
    · intro A
      refine ⟨∅,?_,by rw [he]; simp⟩
      intro x hx
      exact False.elim (hW ⟨x⟩)

/-- All finite diversities, with the ordinary graph-Steiner theorem as the sole
    external mathematical input: explicit bound for every integer threshold. -/
theorem finite_diversity_from_graph {W:Type u} [Fintype W] [DecidableEq W]
    (δ:FiniteDiversity W) (k:ℕ) (L:ℝ) (hL:0≤L)
    (hn:0<Fintype.card W)
    (hGraph:GraphSteinerInput.{u,u} (Fintype.card W) L) :
    ∃ Z:(W→Bool)→ℝ,(∀c,0≤Z c) ∧
    ∀ A:Finset W, δ.val A≤cutSum Z id A ∧
      cutSum Z id A≤32*capFactor*Real.sqrt ((Fintype.card W:ℝ)*
        (12*L*k+6*(Fintype.card W:ℝ)/(k+1)+2))*δ.val A := by
  exact finite_diversity_transfer δ _ (by positivity) hn
    (unweighted_from_graph (Fintype.card W) k L hL hGraph)

theorem threshold_choice (N:ℕ) (L:ℝ) (hL:0≤L) :
    ∃ k:ℕ,12*L*k+6*(N:ℝ)/(k+1)+2≤18*Real.sqrt ((N:ℝ)*(L+1))+2 := by
  let q:=Real.sqrt ((N:ℝ)/(L+1))
  let k:=⌊q⌋₊
  have hq:0≤q:=Real.sqrt_nonneg _
  have hk:(k:ℝ)≤q:=Nat.floor_le hq
  have hk':q<(k:ℝ)+1:=Nat.lt_floor_add_one q
  have hL':0<L+1:=by linarith
  have hq2:q^2=(N:ℝ)/(L+1):=Real.sq_sqrt (by positivity)
  have hqN:q^2*(L+1)=(N:ℝ):=by
    rw [hq2,div_mul_cancel₀ _ (ne_of_gt hL')]
  have he:q*(L+1)=Real.sqrt ((N:ℝ)*(L+1)):=by
    have hh:(q*(L+1))^2=(N:ℝ)*(L+1):=by rw [mul_pow]; nlinarith only [congrArg (fun t:ℝ=>t*(L+1)) hqN]
    have hh':(Real.sqrt ((N:ℝ)*(L+1)))^2=(N:ℝ)*(L+1):=Real.sq_sqrt (by positivity)
    have hp:0≤q*(L+1):=mul_nonneg hq hL'.le
    have hp':0≤Real.sqrt ((N:ℝ)*(L+1)):=Real.sqrt_nonneg _
    nlinarith only [hh,hh',hp,hp']
  have h1:L*(k:ℝ)≤q*(L+1):=calc
    _ ≤ L*q:=mul_le_mul_of_nonneg_left hk hL
    _ ≤ _:=by nlinarith only [hq]
  have h2:(N:ℝ)/((k:ℝ)+1)≤q*(L+1):=by
    apply (div_le_iff₀ (by positivity:0<(k:ℝ)+1)).2
    have hh:=mul_le_mul_of_nonneg_right hk'.le (mul_nonneg hq hL'.le)
    nlinarith only [hh,hqN]
  refine ⟨k,?_⟩
  calc
    _ = 12*(L*(k:ℝ))+6*((N:ℝ)/(k+1))+2:=by ring
    _ ≤ 12*(q*(L+1))+6*(q*(L+1))+2:=by linarith
    _ = _:=by rw [he]; ring

theorem finite_diversity_optimized_from_graph {W:Type u} [Fintype W] [DecidableEq W]
    (δ:FiniteDiversity W) (L:ℝ) (hL:0≤L) (hn:0<Fintype.card W)
    (hGraph:GraphSteinerInput.{u,u} (Fintype.card W) L) :
    ∃ Z:(W→Bool)→ℝ,(∀c,0≤Z c) ∧
    ∀ A:Finset W, δ.val A≤cutSum Z id A ∧
      cutSum Z id A≤32*capFactor*Real.sqrt ((Fintype.card W:ℝ)*
        (18*Real.sqrt ((Fintype.card W:ℝ)*(L+1))+2))*δ.val A := by
  obtain ⟨k,hk⟩:=threshold_choice (Fintype.card W) L hL
  obtain ⟨Z,hZ,h⟩:=finite_diversity_from_graph δ k L hL hn hGraph
  refine ⟨Z,hZ,fun A=>⟨(h A).1,(h A).2.trans ?_⟩⟩
  apply mul_le_mul_of_nonneg_right _ (δ.nonneg A)
  apply mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left hk (by positivity))) 
  exact mul_nonneg (by norm_num) (by unfold capFactor; apply div_nonneg (by norm_num); have he:Real.exp (-1)<1:=Real.exp_lt_one_iff.2 (by norm_num); linarith)

end UnweightedFinal

end DiversityHypergraph

#print axioms DiversityHypergraph.discreteWeights_nonneg
#print axioms DiversityHypergraph.discreteWeights_eq
#print axioms DiversityHypergraph.discreteWeights_bounds
#print axioms DiversityHypergraph.diameter_cover_card
#print axioms DiversityHypergraph.unit_cost
#print axioms DiversityHypergraph.cutSum_add_scaled
#print axioms DiversityHypergraph.unweighted_from_graph
#print axioms DiversityHypergraph.finite_diversity_from_graph
#print axioms DiversityHypergraph.threshold_choice
#print axioms DiversityHypergraph.finite_diversity_optimized_from_graph
