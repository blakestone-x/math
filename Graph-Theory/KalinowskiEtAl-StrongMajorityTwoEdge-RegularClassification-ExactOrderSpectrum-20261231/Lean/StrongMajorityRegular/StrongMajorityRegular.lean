import Mathlib.Tactic
import Mathlib.Data.Nat.Choose.Sum
open scoped BigOperators
namespace StrongMajorityRegular
noncomputable section
variable {V:Type*} [Fintype V] [DecidableEq V]
structure Graph (V:Type*) where
  adj : V→V→Bool
  symm : ∀ u v,adj u v=adj v u
  loopless : ∀ v,adj v v=false
def neighbors (G:Graph V) (v:V) : Finset V := Finset.univ.filter (fun w=>G.adj v w=true)
def Regular (G:Graph V) (d:ℕ) : Prop := ∀ v,(neighbors G v).card=d
omit [DecidableEq V] in
theorem mem_neighbors (G:Graph V) (u v:V) : v∈neighbors G u↔G.adj u v=true := by simp [neighbors]
omit [DecidableEq V] in
theorem neighbor_symm (G:Graph V) (u v:V) : v∈neighbors G u↔u∈neighbors G v := by rw [mem_neighbors,mem_neighbors,G.symm]
inductive Reach (G:Graph V) : V→V→Prop
  | refl (v:V) : Reach G v v
  | step {u v w:V} : G.adj u v=true→Reach G v w→Reach G u w
def Connected (G:Graph V) : Prop := ∀ u v,Reach G u v
def score (G:Graph V) (s:V→V→ℤ) (v:V) : ℤ := ∑ w∈neighbors G v,s v w
def signValid (G:Graph V) (s:V→V→ℤ) : Prop :=
    ∀ u v,G.adj u v=true→(s u v=1∨s u v= -1)∧s u v=s v u
def Balanced (G:Graph V) (s:V→V→ℤ) : Prop :=
    signValid G s∧∀ u v,G.adj u v=true→score G s u+score G s v=2*s u v
def positiveCount (G:Graph V) (s:V→V→ℤ) (v:V) : ℕ :=
    ((neighbors G v).filter (fun w=>s v w=1)).card
def negativeCount (G:Graph V) (s:V→V→ℤ) (v:V) : ℕ :=
    ((neighbors G v).filter (fun w=>s v w= -1)).card
def StrongMajority (G:Graph V) (d:ℕ) (s:V→V→ℤ) : Prop :=
    signValid G s∧∀ u v,G.adj u v=true→
      (positiveCount G s u:ℤ)+positiveCount G s v-2*(if s u v=1 then 1 else 0)≤(d:ℤ)-1 ∧
      (negativeCount G s u:ℤ)+negativeCount G s v-2*(if s u v= -1 then 1 else 0)≤(d:ℤ)-1
omit [DecidableEq V] in
theorem count_total (G:Graph V) (d:ℕ) (s:V→V→ℤ) (hd:Regular G d) (hs:signValid G s) (v:V) :
    positiveCount G s v+negativeCount G s v=d := by
  rw [←hd v]
  unfold positiveCount negativeCount
  rw [Finset.card_filter,Finset.card_filter,←Finset.sum_add_distrib]
  calc _=∑ _w∈neighbors G v,1 := Finset.sum_congr rfl (fun w hw=>by
      rcases (hs v w ((mem_neighbors G v w).1 hw)).1 with h|h <;> simp [h])
    _=_ := by simp
omit [DecidableEq V] in
theorem score_counts (G:Graph V) (s:V→V→ℤ) (hs:signValid G s) (v:V) :
    score G s v=(positiveCount G s v:ℤ)-negativeCount G s v := by
  unfold score positiveCount negativeCount
  rw [Finset.card_filter,Finset.card_filter]
  push_cast
  rw [←Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl (fun w hw=>by
    rcases (hs v w ((mem_neighbors G v w).1 hw)).1 with h|h <;> simp [h])
omit [DecidableEq V] in
theorem majority_iff_balance (G:Graph V) (d:ℕ) (s:V→V→ℤ) (hd:Regular G d) :
    StrongMajority G d s↔Balanced G s := by
  constructor
  · rintro ⟨hs,hm⟩
    refine ⟨hs,?_⟩
    intro u v huv
    have hu:=count_total G d s hd hs u
    have hv:=count_total G d s hd hs v
    have hu': (positiveCount G s u:ℤ)+negativeCount G s u=d:=by exact_mod_cast hu
    have hv': (positiveCount G s v:ℤ)+negativeCount G s v=d:=by exact_mod_cast hv
    obtain ⟨hpos,hneg⟩:=hm u v huv
    rw [score_counts G s hs,score_counts G s hs]
    rcases (hs u v huv).1 with h|h <;> simp [h] at hpos hneg ⊢ <;> linarith
  · rintro ⟨hs,hb⟩
    refine ⟨hs,?_⟩
    intro u v huv
    have hu:=count_total G d s hd hs u
    have hv:=count_total G d s hd hs v
    have hu':(positiveCount G s u:ℤ)+negativeCount G s u=d:=by exact_mod_cast hu
    have hv':(positiveCount G s v:ℤ)+negativeCount G s v=d:=by exact_mod_cast hv
    have he:=hb u v huv
    rw [score_counts G s hs,score_counts G s hs] at he
    rcases (hs u v huv).1 with h|h <;> simp [h] at he ⊢ <;> constructor <;> linarith
omit [DecidableEq V] in
theorem score_abs_le (G:Graph V) (d:ℕ) (s:V→V→ℤ) (hd:Regular G d) (hs:signValid G s) (v:V) :
    |score G s v|≤(d:ℤ) := by
  have hh:=count_total G d s hd hs v
  have hh':(positiveCount G s v:ℤ)+negativeCount G s v=d:=by exact_mod_cast hh
  rw [score_counts G s hs,abs_le]
  constructor <;> omega
omit [DecidableEq V] in
theorem score_neg (G:Graph V) (s:V→V→ℤ) (v:V) :
    score G (fun u w=> -s u w) v= -score G s v := by simp [score,Finset.sum_neg_distrib]
omit [DecidableEq V] in
theorem balanced_neg (G:Graph V) (s:V→V→ℤ) (h:Balanced G s) :
    Balanced G (fun u v=> -s u v) := by
  refine ⟨?_,?_⟩
  · intro u v huv
    obtain ⟨hs,he⟩:=h.1 u v huv
    refine ⟨?_,by change -s u v= -s v u;rw [he]⟩
    rcases hs with h|h <;> simp [h]
  · intro u v huv
    rw [score_neg,score_neg]
    have hh:=h.2 u v huv
    linarith
omit [DecidableEq V] in
theorem max_abs_vertex [Nonempty V] (G:Graph V) (s:V→V→ℤ) :
    ∃ v:V,∀ w,|score G s w|≤|score G s v| := by
  classical
  let S:=Finset.univ.image (fun v=>|score G s v|)
  have hS:S.Nonempty:=by obtain ⟨v⟩:=‹Nonempty V›;exact ⟨_,Finset.mem_image_of_mem _ (Finset.mem_univ v)⟩
  obtain ⟨v,hv,hval⟩:=Finset.mem_image.1 (Finset.max'_mem S hS)
  refine ⟨v,fun w=>?_⟩
  rw [hval]
  exact Finset.le_max' S _ (Finset.mem_image_of_mem _ (Finset.mem_univ w))
omit [DecidableEq V] in
theorem positive_max_pure (G:Graph V) (d:ℕ) (s:V→V→ℤ) (hd:Regular G d) (h:Balanced G s)
    (v:V) (hv:0≤score G s v) (hm:∀ w,|score G s w|≤|score G s v|) :
    score G s v=d := by
  have hp:∀ w∈neighbors G v,s v w=1 := by
    intro w hw
    have ha: G.adj v w=true := (mem_neighbors G v w).1 hw
    rcases (h.1 v w ha).1 with h1|h1
    · exact h1
    · have he:=h.2 v w ha
      rw [h1] at he
      have hn:score G s w≤0:=by linarith
      have hh:=hm w
      rw [abs_of_nonpos hn,abs_of_nonneg hv] at hh
      linarith
  unfold score
  rw [Finset.sum_congr rfl hp,Finset.sum_const,nsmul_eq_mul,mul_one,hd]
omit [DecidableEq V] in
theorem normalized_balanced [Nonempty V] (G:Graph V) (d:ℕ) (hd:Regular G d)
    (s:V→V→ℤ) (h:Balanced G s) :
    ∃ τ:V→V→ℤ,Balanced G τ∧∃ v,score G τ v=d := by
  obtain ⟨v,hv⟩:=max_abs_vertex G s
  by_cases hp:0≤score G s v
  · exact ⟨s,h,v,positive_max_pure G d s hd h v hp hv⟩
  · let τ:V→V→ℤ:=fun u w=> -s u w
    have hτ:=balanced_neg G s h
    have hpτ:0≤score G τ v:=by dsimp [τ];rw [score_neg];linarith
    have hvτ:∀ w,|score G τ w|≤|score G τ v|:=by intro w;dsimp [τ];rw [score_neg,score_neg,abs_neg,abs_neg];exact hv w
    exact ⟨τ,hτ,v,positive_max_pure G d τ hd hτ v hpτ hvτ⟩

def last (d:ℕ) : ℕ := if d%2=0 then d else d/2
def chainSign (i:ℕ) : ℤ := if i%2=0 then 1 else -1
def chainVal (d i:ℕ) : ℤ := chainSign i*((d:ℤ)-2*i)
theorem chain_sign_cases (i:ℕ) : chainSign i=1∨chainSign i= -1 := by
  unfold chainSign;split_ifs <;> simp
theorem chain_sign_sq (i:ℕ) : chainSign i*chainSign i=1 := by
  rcases chain_sign_cases i with h|h <;> rw [h] <;> decide
theorem chain_sign_nonzero (i:ℕ) : chainSign i≠0 := by
  rcases chain_sign_cases i with h|h <;> rw [h] <;> decide
theorem chain_sign_succ (i:ℕ) : chainSign (i+1)= -chainSign i := by
  unfold chainSign;split_ifs <;> omega
theorem chain_val_zero (d:ℕ) : chainVal d 0=d := by simp [chainVal,chainSign]
theorem chain_val_step (d i:ℕ) : chainVal d i+chainVal d (i+1)=2*chainSign i := by
  unfold chainVal
  rw [chain_sign_succ]
  push_cast
  ring
theorem chain_val_injective (d i j:ℕ) (hi:i ≤ last d) (hj:j ≤ last d)
    (he:chainVal d i=chainVal d j) : i=j := by
  unfold chainVal chainSign at he
  split_ifs at he with h1 h2
  · omega
  · by_cases hd:d%2=0
    · omega
    · simp [last,hd] at hi hj
      omega
  · by_cases hd:d%2=0
    · omega
    · simp [last,hd] at hi hj
      omega
  · omega
theorem signs_relative (i:ℕ) (s:ℤ) (hs:s=1∨s= -1) : s=chainSign i∨s= -chainSign i := by
  rcases chain_sign_cases i with h|h <;> rcases hs with hs|hs <;> simp [h,hs]
theorem chain_neighbor (d i:ℕ) (y s:ℤ) (hi:i ≤ last d) (hy:|y|≤(d:ℤ))
    (hs:s=1∨s= -1) (he:chainVal d i+y=2*s) :
    (0 < i ∧y=chainVal d (i-1)∧s= -chainSign i)∨
    (i < last d ∧y=chainVal d (i+1)∧s=chainSign i)∨
    (d%2≠0∧i=last d ∧y=chainVal d i ∧s=chainSign i) := by
  rcases signs_relative i s hs with h|h
  · by_cases hlt:i < last d
    · exact Or.inr (Or.inl ⟨hlt,by linarith [chain_val_step d i],h⟩)
    · have hie:i=last d:=by omega
      by_cases hd:d%2=0
      · have hid:i=d:=by simpa [last,hd] using hie
        rw [hid] at he h
        have hsign:chainSign d=1:=by simp [chainSign,hd]
        have hval:chainVal d d= -(d:ℤ):=by unfold chainVal;rw [hsign];ring
        rw [hval,h,hsign] at he
        have hh:=abs_le.1 hy
        omega
      · have hid:i=d/2:=by simpa [last,hd] using hie
        have hh:(d:ℤ)-2*i=1:=by omega
        have hval:chainVal d i=chainSign i:=by simp [chainVal,hh]
        exact Or.inr (Or.inr ⟨hd,hie,by rw [hval] at he ⊢;linarith,h⟩)
  · by_cases hi0:i=0
    · subst i
      rw [chain_val_zero,h] at he
      have hh:chainSign 0=1:=by decide
      rw [hh] at he
      have hbound:=abs_le.1 hy
      omega
    · have hpos:0 < i:=by omega
      have hi':i-1+1=i:=by omega
      have hstep:=chain_val_step d (i-1)
      rw [hi'] at hstep
      have hsign:chainSign (i-1)= -chainSign i:=by
        have hs:=chain_sign_succ (i-1)
        rw [hi'] at hs
        linarith
      rw [hsign] at hstep
      exact Or.inl ⟨hpos,by linarith,h⟩
theorem chain_closed (d i:ℕ) (y s:ℤ) (hi:i ≤ last d) (hy:|y|≤(d:ℤ))
    (hs:s=1∨s= -1) (he:chainVal d i+y=2*s) : ∃ j ≤ last d,y=chainVal d j := by
  rcases chain_neighbor d i y s hi hy hs he with h|h|h
  · exact ⟨i-1,by omega,h.2.1⟩
  · exact ⟨i+1,by omega,h.2.1⟩
  · exact ⟨i,hi,h.2.2.1⟩
omit [DecidableEq V] in
theorem all_scores_chain (G:Graph V) (d:ℕ) (s:V→V→ℤ) (hd:Regular G d) (h:Balanced G s)
    {u v:V} (hr:Reach G u v) (hu:∃ i ≤ last d,score G s u=chainVal d i) :
    ∃ i ≤ last d,score G s v=chainVal d i := by
  induction hr with
  | refl => exact hu
  | @step u v w hadj hpath ih =>
    obtain ⟨i,hi,he⟩:=hu
    have hb:=h.2 u v hadj
    rw [he] at hb
    exact ih (chain_closed d i (score G s v) (s u v) hi (score_abs_le G d s hd h.1 v) (h.1 u v hadj).1 hb)

def Allowed (d i j:ℕ) : Prop :=
    (0 < i ∧ j+1=i)∨(i < last d ∧ j=i+1)∨(d%2≠0∧i=last d ∧j=i)
def back (G:Graph V) (lev:V→ℕ) (v:V) : Finset V :=
    (neighbors G v).filter (fun w=>lev w+1=lev v)
def layer (lev:V→ℕ) (i:ℕ) : Finset V := Finset.univ.filter (fun v=>lev v=i)
def Equitable (G:Graph V) (d:ℕ) (lev:V→ℕ) : Prop :=
    (∀ v,lev v≤last d)∧(∀ u v,G.adj u v=true→Allowed d (lev u) (lev v))∧
    (∀ v,(back G lev v).card=lev v)∧(∀ i ≤ last d,∃ v,lev v=i)
theorem last_le (d:ℕ) : last d≤d := by unfold last;split_ifs <;> omega
omit [DecidableEq V] in
theorem score_from_back (G:Graph V) (d:ℕ) (s:V→V→ℤ) (lev:V→ℕ) (v:V)
    (hd:Regular G d)
    (h:∀ w∈neighbors G v,s v w=if lev w+1=lev v then -chainSign (lev v) else chainSign (lev v)) :
    score G s v=chainSign (lev v)*((d:ℤ)-2*(back G lev v).card) := by
  have hback:∑ w∈neighbors G v,(if lev w+1=lev v then (1:ℤ) else 0)=(back G lev v).card := by
    unfold back
    rw [←Finset.sum_filter]
    simp
  unfold score
  calc
    _=∑ w∈neighbors G v,(chainSign (lev v)-2*chainSign (lev v)*(if lev w+1=lev v then 1 else 0)) :=
      Finset.sum_congr rfl (fun w hw=>by rw [h w hw];split_ifs <;> ring)
    _=(d:ℤ)*chainSign (lev v)-2*chainSign (lev v)*(back G lev v).card := by
      rw [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,hd,←Finset.mul_sum,hback]
    _=_ := by ring
omit [DecidableEq V] in
theorem chain_levels [Nonempty V] (G:Graph V) (d:ℕ) (s:V→V→ℤ)
    (hd:Regular G d) (hc:Connected G) (hs:Balanced G s) :
    ∃ τ:V→V→ℤ,∃ lev:V→ℕ,Balanced G τ ∧
      (∀ v,lev v≤last d ∧score G τ v=chainVal d (lev v))∧∃ v,lev v=0 := by
  obtain ⟨τ,hτ,v,hv⟩:=normalized_balanced G d hd s hs
  have hall:∀ w:V,∃ i ≤ last d,score G τ w=chainVal d i :=
    fun w=>all_scores_chain G d τ hd hτ (hc v w) ⟨0,Nat.zero_le _,hv.trans (chain_val_zero d).symm⟩
  choose lev hl hscore using hall
  refine ⟨τ,lev,hτ,fun w=>⟨hl w,hscore w⟩,v,?_⟩
  exact chain_val_injective d (lev v) 0 (hl v) (Nat.zero_le _) ((hscore v).symm.trans (hv.trans (chain_val_zero d).symm))
omit [DecidableEq V] in
theorem level_neighbors (G:Graph V) (d:ℕ) (s:V→V→ℤ) (lev:V→ℕ)
    (hd:Regular G d) (hs:Balanced G s) (hlev:∀ v,lev v≤last d ∧score G s v=chainVal d (lev v))
    (u v:V) (huv:G.adj u v=true) :
    Allowed d (lev u) (lev v)∧s u v=(if lev v+1=lev u then -chainSign (lev u) else chainSign (lev u)) := by
  have he:=hs.2 u v huv
  rw [(hlev u).2] at he
  rcases chain_neighbor d (lev u) (score G s v) (s u v) (hlev u).1
      (score_abs_le G d s hd hs.1 v) (hs.1 u v huv).1 he with h|h|h
  · obtain ⟨hi,hv,hsign⟩:=h
    have heq:lev v=lev u-1 := chain_val_injective d (lev v) (lev u-1) (hlev v).1 (by have :=(hlev u).1;omega) ((hlev v).2.symm.trans hv)
    have hback:lev v+1=lev u:=by omega
    exact ⟨Or.inl ⟨hi,hback⟩,by rw [if_pos hback];exact hsign⟩
  · obtain ⟨hi,hv,hsign⟩:=h
    have heq:lev v=lev u+1 := chain_val_injective d (lev v) (lev u+1) (hlev v).1 (by omega) ((hlev v).2.symm.trans hv)
    exact ⟨Or.inr (Or.inl ⟨hi,heq⟩),by rw [if_neg (by omega)];exact hsign⟩
  · obtain ⟨hd',hi,hv,hsign⟩:=h
    have heq:lev v=lev u := chain_val_injective d (lev v) (lev u) (hlev v).1 (hlev u).1 ((hlev v).2.symm.trans hv)
    exact ⟨Or.inr (Or.inr ⟨hd',hi,heq⟩),by rw [if_neg (by omega)];exact hsign⟩
omit [DecidableEq V] in
theorem level_back_count (G:Graph V) (d:ℕ) (s:V→V→ℤ) (lev:V→ℕ)
    (hd:Regular G d) (hs:Balanced G s) (hlev:∀ v,lev v≤last d ∧score G s v=chainVal d (lev v)) (v:V) :
    (back G lev v).card=lev v := by
  have he:=score_from_back G d s lev v hd (fun w hw=>(level_neighbors G d s lev hd hs hlev v w ((mem_neighbors G v w).1 hw)).2)
  rw [(hlev v).2,chainVal] at he
  have hh:=mul_left_cancel₀ (chain_sign_nonzero (lev v)) he
  omega
omit [DecidableEq V] in
theorem all_layers_nonempty (G:Graph V) (d:ℕ) (lev:V→ℕ) (hd:Regular G d)
    (ha:∀ u v,G.adj u v=true→Allowed d (lev u) (lev v)) (hb:∀ v,(back G lev v).card=lev v)
    (h0:∃ v,lev v=0) : ∀ i ≤ last d,∃ v,lev v=i := by
  intro i
  induction i with
  | zero => intro _;exact h0
  | succ i ih =>
    intro hi
    obtain ⟨v,hv⟩:=ih (by omega)
    have hne:∃ w∈neighbors G v,lev w+1≠lev v := by
      by_contra hn
      push Not at hn
      have he:back G lev v=neighbors G v:=Finset.filter_true_of_mem hn
      have hh:=hb v
      rw [he,hd,hv] at hh
      have hlast:=last_le d
      omega
    obtain ⟨w,hw,hwb⟩:=hne
    have hh:=ha v w ((mem_neighbors G v w).1 hw)
    unfold Allowed at hh
    rcases hh with h|h|h
    · exact (hwb h.2).elim
    · exact ⟨w,h.2.trans (by rw [hv])⟩
    · omega
omit [DecidableEq V] in
theorem majority_to_equitable [Nonempty V] (G:Graph V) (d:ℕ) (hd:Regular G d) (hc:Connected G)
    (h:∃ s,StrongMajority G d s) : ∃ lev,Equitable G d lev := by
  obtain ⟨s,hs⟩:=h
  obtain ⟨τ,lev,hτ,hlev,h0⟩:=chain_levels G d s hd hc ((majority_iff_balance G d s hd).1 hs)
  have ha:∀ u v,G.adj u v=true→Allowed d (lev u) (lev v) :=
    fun u v huv=>(level_neighbors G d τ lev hd hτ hlev u v huv).1
  have hb:=level_back_count G d τ lev hd hτ hlev
  exact ⟨lev,fun v=>(hlev v).1,ha,hb,all_layers_nonempty G d lev hd ha hb h0⟩
def layerSign (lev:V→ℕ) (u v:V) : ℤ := chainSign (min (lev u) (lev v))
omit [DecidableEq V] in
omit [Fintype V] in
theorem layer_sign_valid (G:Graph V) (lev:V→ℕ) : signValid G (layerSign lev) :=
  fun u v _=>⟨chain_sign_cases _,by rw [layerSign,layerSign,min_comm]⟩
theorem allowed_sign (d i j:ℕ) (h:Allowed d i j) :
    chainSign (min i j)=(if j+1=i then -chainSign i else chainSign i) := by
  rcases h with ⟨hi,hj⟩|⟨hi,hj⟩|⟨hd,hi,hj⟩
  · have hsign:=chain_sign_succ j
    rw [hj] at hsign
    rw [min_eq_right (by omega),if_pos hj]
    linarith
  · rw [hj,min_eq_left (by omega),if_neg (by omega)]
  · rw [hj,min_self,if_neg (by omega)]
theorem allowed_sum (d i j:ℕ) (h:Allowed d i j) : chainVal d i+chainVal d j=2*chainSign (min i j) := by
  rcases h with ⟨hi,hj⟩|⟨hi,hj⟩|⟨hd,hi,hj⟩
  · rw [min_eq_right (by omega),←hj,add_comm]
    exact chain_val_step d j
  · rw [hj,min_eq_left (by omega)]
    exact chain_val_step d i
  · have hid:i=d/2:=by simpa [last,hd] using hi
    have he:(d:ℤ)-2*i=1:=by omega
    rw [hj,min_self]
    simp [chainVal,he]
    ring
omit [DecidableEq V] in
theorem equitable_to_majority (G:Graph V) (d:ℕ) (hd:Regular G d) (lev:V→ℕ) (h:Equitable G d lev) :
    StrongMajority G d (layerSign lev) := by
  apply (majority_iff_balance G d _ hd).2
  have hscore:∀ v,score G (layerSign lev) v=chainVal d (lev v) := by
    intro v
    rw [score_from_back G d _ lev v hd
      (fun w hw=>allowed_sign d _ _ (h.2.1 v w ((mem_neighbors G v w).1 hw))),h.2.2.1]
    rfl
  exact ⟨layer_sign_valid G lev,fun u v huv=>by rw [hscore,hscore];exact allowed_sum d _ _ (h.2.1 u v huv)⟩
omit [DecidableEq V] in
theorem regular_majority_iff [Nonempty V] (G:Graph V) (d:ℕ) (hd:Regular G d) (hc:Connected G) :
    (∃ s,StrongMajority G d s)↔∃ lev,Equitable G d lev :=
  ⟨majority_to_equitable G d hd hc,fun ⟨lev,h⟩=>⟨layerSign lev,equitable_to_majority G d hd lev h⟩⟩

def neighborLayer (G:Graph V) (lev:V→ℕ) (v:V) (i:ℕ) : Finset V :=
    (neighbors G v).filter (fun w=>lev w=i)
omit [DecidableEq V] in
theorem neighbor_layer_eq (G:Graph V) (lev:V→ℕ) (v:V) (i:ℕ) :
    neighborLayer G lev v i=(layer lev i).filter (fun w=>G.adj v w=true) := by
  ext w
  simp [neighborLayer,neighbors,layer,and_comm]
theorem forward_count (G:Graph V) (d:ℕ) (lev:V→ℕ) (hd:Regular G d) (h:Equitable G d lev) (v:V)
    (hi:lev v < last d) : (neighborLayer G lev v (lev v+1)).card=d-lev v := by
  classical
  have he:back G lev v∪neighborLayer G lev v (lev v+1)=neighbors G v := by
    ext w
    simp only [Finset.mem_union,back,neighborLayer,Finset.mem_filter]
    constructor
    · intro h;exact h.elim And.left And.left
    · intro hw
      have hh:=h.2.1 v w ((mem_neighbors G v w).1 hw)
      rcases hh with h1|h1|h1
      · exact Or.inl ⟨hw,h1.2⟩
      · exact Or.inr ⟨hw,h1.2⟩
      · omega
  have hdis:Disjoint (back G lev v) (neighborLayer G lev v (lev v+1)) := by
    rw [Finset.disjoint_left]
    intro w hw hw'
    have h1:lev w+1=lev v:=(Finset.mem_filter.1 hw).2
    have h2:lev w=lev v+1:=(Finset.mem_filter.1 hw').2
    omega
  have hh:=Finset.card_union_of_disjoint hdis
  rw [he,hd,h.2.2.1] at hh
  omega
theorem terminal_count (G:Graph V) (d:ℕ) (lev:V→ℕ) (hd:Regular G d) (h:Equitable G d lev)
    (v:V) (hi:lev v=last d) :
    (neighborLayer G lev v (lev v)).card=d-lev v := by
  classical
  have he:back G lev v∪neighborLayer G lev v (lev v)=neighbors G v := by
    ext w
    simp only [Finset.mem_union,back,neighborLayer,Finset.mem_filter]
    constructor
    · intro h;exact h.elim And.left And.left
    · intro hw
      have hh:=h.2.1 v w ((mem_neighbors G v w).1 hw)
      rcases hh with h1|h1|h1
      · exact Or.inl ⟨hw,h1.2⟩
      · omega
      · exact Or.inr ⟨hw,h1.2.2⟩
  have hdis:Disjoint (back G lev v) (neighborLayer G lev v (lev v)) := by
    rw [Finset.disjoint_left]
    intro w hw hw'
    have h1:lev w+1=lev v:=(Finset.mem_filter.1 hw).2
    have h2:lev w=lev v:=(Finset.mem_filter.1 hw').2
    omega
  have hh:=Finset.card_union_of_disjoint hdis
  rw [he,hd,h.2.2.1] at hh
  omega
omit [DecidableEq V] in
theorem layer_cross_count (G:Graph V) (lev:V→ℕ) (i j:ℕ) :
    ∑ u∈layer lev i,(neighborLayer G lev u j).card =
      ∑ v∈layer lev j,(neighborLayer G lev v i).card := by
  simp only [neighbor_layer_eq,Finset.card_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro v hv
  exact Finset.sum_congr rfl (fun u hu=>by rw [G.symm u v])
omit [DecidableEq V] in
theorem back_eq_layer (G:Graph V) (lev:V→ℕ) (i:ℕ) (v:V) (hv:lev v=i+1) :
    back G lev v=neighborLayer G lev v i := by
  ext w
  simp [back,neighborLayer,hv]
theorem layer_recurrence (G:Graph V) (d:ℕ) (lev:V→ℕ) (hd:Regular G d) (h:Equitable G d lev)
    (i:ℕ) (hi:i < last d) :
    (layer lev i).card*(d-i)=(layer lev (i+1)).card*(i+1) := by
  have hl:∑ u∈layer lev i,(neighborLayer G lev u (i+1)).card=(layer lev i).card*(d-i) := by
    apply Finset.sum_const_nat
    intro u hu
    have hv:lev u=i:=(Finset.mem_filter.1 hu).2
    have hh:=forward_count G d lev hd h u (by rw [hv];exact hi)
    simpa [hv] using hh
  have hr:∑ v∈layer lev (i+1),(neighborLayer G lev v i).card=(layer lev (i+1)).card*(i+1) := by
    apply Finset.sum_const_nat
    intro v hv
    have hv':lev v=i+1:=(Finset.mem_filter.1 hv).2
    rw [←back_eq_layer G lev i v hv',h.2.2.1,hv']
  rw [←hl,←hr,layer_cross_count]
theorem layer_binomial (G:Graph V) (d:ℕ) (lev:V→ℕ) (hd:Regular G d) (h:Equitable G d lev)
    (i:ℕ) (hi:i≤last d) :
    (layer lev i).card=Nat.choose d i*(layer lev 0).card := by
  induction i with
  | zero => simp
  | succ i ih =>
    have hi':i≤last d:=by omega
    have hr:=layer_recurrence G d lev hd h i (by omega)
    rw [ih hi'] at hr
    apply Nat.mul_left_cancel (show 0 < i+1 by omega)
    calc (i+1)*(layer lev (i+1)).card=(layer lev (i+1)).card*(i+1):=Nat.mul_comm ..
      _=(Nat.choose d i*(layer lev 0).card)*(d-i):=hr.symm
      _=(Nat.choose d i*(d-i))*(layer lev 0).card:=by ac_rfl
      _=(i+1)*(Nat.choose d (i+1)*(layer lev 0).card):=by rw [←Nat.choose_succ_right_eq];ac_rfl
theorem layer_total (lev:V→ℕ) (m:ℕ) (h:∀ v,lev v≤m) :
    ∑ i∈Finset.range (m+1),(layer lev i).card=Fintype.card V := by
  classical
  have hU:(Finset.range (m+1)).biUnion (layer lev)=Finset.univ := by
    ext v
    simp only [Finset.mem_biUnion,Finset.mem_univ,iff_true]
    exact ⟨lev v,Finset.mem_range.2 (by have hh:=h v;omega),Finset.mem_filter.2 ⟨Finset.mem_univ _,rfl⟩⟩
  have hd:(↑(Finset.range (m+1)):Set ℕ).PairwiseDisjoint (layer lev) := by
    intro i hi j hj hne
    change Disjoint (layer lev i) (layer lev j)
    rw [Finset.disjoint_left]
    intro v hv hv'
    exact hne ((Finset.mem_filter.1 hv).2.symm.trans (Finset.mem_filter.1 hv').2)
  rw [←Finset.card_biUnion hd,hU,Finset.card_univ]
theorem total_binomial (G:Graph V) (d:ℕ) (lev:V→ℕ) (hd:Regular G d) (h:Equitable G d lev) :
    Fintype.card V=(∑ i∈Finset.range (last d+1),Nat.choose d i)*(layer lev 0).card := by
  rw [←layer_total lev (last d) h.1,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  exact layer_binomial G d lev hd h i (by have hh:=Finset.mem_range.1 hi;omega)
omit [Fintype V] [DecidableEq V] in
theorem odd_half_choose (d:ℕ) (hd:d%2≠0) :
    (∑ i∈Finset.range (d/2+1),Nat.choose d i)=2^(d-1) := by
  let h:=d/2
  have he:d=2*h+1:=by dsimp [h];omega
  have htotal:=Nat.sum_range_choose d
  have hlen:d+1=(h+1)+(h+1):=by omega
  rw [hlen,Finset.sum_range_add] at htotal
  have hupper:(∑ i∈Finset.range (h+1),d.choose (h+1+i))=(∑ i∈Finset.range (h+1),d.choose i) := by
    calc
      _=(∑ i∈Finset.range (h+1),d.choose (h-i)):=by
        apply Finset.sum_congr rfl
        intro i hi
        have hil:=Finset.mem_range.1 hi
        have hh:d-(h+1+i)=h-i:=by omega
        rw [←hh,Nat.choose_symm (by omega : h+1+i≤d)]
      _=_:=by
        apply Finset.sum_bij (fun i _=>h-i)
        · intro i hi; have hh:=Finset.mem_range.1 hi; exact Finset.mem_range.2 (by omega)
        · intro i hi j hj hij; have hi':=Finset.mem_range.1 hi;have hj':=Finset.mem_range.1 hj;omega
        · intro j hj
          have hh:=Finset.mem_range.1 hj
          exact ⟨h-j,Finset.mem_range.2 (by omega),by omega⟩
        · intros; rfl
  rw [hupper] at htotal
  have hpow:2^d=2^(d-1)*2:=by rw [←pow_succ];congr 1;omega
  rw [hpow] at htotal
  change (∑ i∈Finset.range (h+1),d.choose i)=_
  omega
theorem order_formula (G:Graph V) (d:ℕ) (lev:V→ℕ) (hd:Regular G d) (h:Equitable G d lev) :
    Fintype.card V=(if d%2=0 then 2^d else 2^(d-1))*(layer lev 0).card := by
  rw [total_binomial G d lev hd h]
  by_cases he:d%2=0
  · simp [last,he,Nat.sum_range_choose]
  · simp [last,he,odd_half_choose d he]
omit [DecidableEq V] in
theorem order_divisibility [Nonempty V] (G:Graph V) (d:ℕ) (hd:Regular G d) (hc:Connected G)
    (hs:∃ s,StrongMajority G d s) :
    (if d%2=0 then 2^d else 2^(d-1)) ∣ Fintype.card V := by
  classical
  obtain ⟨lev,hlev⟩:=(regular_majority_iff G d hd hc).1 hs
  exact ⟨(layer lev 0).card,order_formula G d lev hd hlev⟩
def PerfectCode (G:Graph V) (S:Finset V) : Prop :=
    (∀ u∈S,∀ v∈S,G.adj u v=false)∧
    ∀ u∉S,((neighbors G u).filter (fun v=>v∈S)).card=1
theorem cubic_equitable_code (G:Graph V) (lev:V→ℕ) (h:Equitable G 3 lev) :
    PerfectCode G (layer lev 0) := by
  have hb:∀ v,lev v≤1:=by intro v;have hh:=h.1 v; norm_num [last] at hh;exact hh
  refine ⟨?_,?_⟩
  · intro u hu v hv
    have hu':lev u=0:=(Finset.mem_filter.1 hu).2
    have hv':lev v=0:=(Finset.mem_filter.1 hv).2
    cases he:G.adj u v
    · rfl
    · have hh:=h.2.1 u v he
      simp [Allowed,last,hu',hv'] at hh
  · intro u hu
    have hu':lev u=1:=by
      simp [layer] at hu
      have hh:=hb u;omega
    have he:((neighbors G u).filter (fun v=>v∈layer lev 0))=back G lev u := by
      ext v
      simp [back,layer,hu']
    rw [he,h.2.2.1,hu']
theorem code_cubic_equitable [Nonempty V] (G:Graph V) (hd:Regular G 3) (S:Finset V) (h:PerfectCode G S) :
    ∃ lev,Equitable G 3 lev := by
  classical
  let lev : V→ℕ := fun v=>if v∈S then 0 else 1
  have hlast:last 3=1:=by decide
  have hbound:∀ v,lev v≤last 3:=by intro v; rw [hlast]; by_cases hv:v∈S <;> simp [lev,hv]
  have ha:∀ u v,G.adj u v=true→Allowed 3 (lev u) (lev v):=by
    intro u v huv
    by_cases hu:u∈S <;> by_cases hv:v∈S
    · have hh:=h.1 u hu v hv;rw [hh] at huv;contradiction
    · simp [lev,hu,hv,Allowed,hlast]
    · simp [lev,hu,hv,Allowed,hlast]
    · simp [lev,hu,hv,Allowed,hlast]
  have hb:∀ v,(back G lev v).card=lev v:=by
    intro v;by_cases hv:v∈S
    · simp [back,lev,hv]
    · have he:back G lev v=(neighbors G v).filter (fun w=>w∈S):=by
        ext w
        simp [back,lev,hv]
      rw [he,h.2 v hv]
      simp [lev,hv]
  have hS:S.Nonempty:=by
    by_contra hn
    have hS0:S=∅:=Finset.not_nonempty_iff_eq_empty.1 hn
    obtain ⟨v⟩:=‹Nonempty V›
    have hh:=h.2 v (by simp [hS0])
    simp [hS0] at hh
  obtain ⟨v,hv⟩:=hS
  exact ⟨lev,hbound,ha,hb,all_layers_nonempty G 3 lev hd ha hb ⟨v,by simp [lev,hv]⟩⟩
theorem cubic_majority_iff_code [Nonempty V] (G:Graph V) (hd:Regular G 3) (hc:Connected G) :
    (∃ s,StrongMajority G 3 s)↔∃ S,PerfectCode G S := by
  rw [regular_majority_iff G 3 hd hc]
  exact ⟨fun ⟨lev,h⟩=>⟨layer lev 0,cubic_equitable_code G lev h⟩,
    fun ⟨S,h⟩=>code_cubic_equitable G hd S h⟩
def K4 : Graph (Fin 4) where
  adj u v:=decide (u≠v)
  symm u v:=by
    by_cases h:u=v
    · subst v; rfl
    · simp [h,Ne.symm h]
  loopless v:=by simp
theorem K4_regular : Regular K4 3 := by
  unfold Regular
  intro v
  fin_cases v <;> decide
theorem K4_connected : Connected K4 := by
  intro u v
  by_cases he:u=v
  · subst v;exact Reach.refl _
  · exact Reach.step (by simp [K4,he]) (Reach.refl _)
theorem K4_code : PerfectCode K4 ({0}:Finset (Fin 4)) := by
  unfold PerfectCode
  constructor
  · intro u hu v hv
    simp at hu hv
    subst u;subst v;rfl
  · intro u hu
    fin_cases u <;> try decide
    · exfalso; exact hu (by decide)
theorem K4_majority : ∃ s,StrongMajority K4 3 s :=
  (cubic_majority_iff_code K4 K4_regular K4_connected).2 ⟨{0},K4_code⟩
end
end StrongMajorityRegular

#print axioms StrongMajorityRegular.mem_neighbors
#print axioms StrongMajorityRegular.neighbor_symm
#print axioms StrongMajorityRegular.count_total
#print axioms StrongMajorityRegular.score_counts
#print axioms StrongMajorityRegular.majority_iff_balance
#print axioms StrongMajorityRegular.score_abs_le
#print axioms StrongMajorityRegular.score_neg
#print axioms StrongMajorityRegular.balanced_neg
#print axioms StrongMajorityRegular.max_abs_vertex
#print axioms StrongMajorityRegular.positive_max_pure
#print axioms StrongMajorityRegular.normalized_balanced
#print axioms StrongMajorityRegular.chain_sign_cases
#print axioms StrongMajorityRegular.chain_sign_sq
#print axioms StrongMajorityRegular.chain_sign_nonzero
#print axioms StrongMajorityRegular.chain_sign_succ
#print axioms StrongMajorityRegular.chain_val_zero
#print axioms StrongMajorityRegular.chain_val_step
#print axioms StrongMajorityRegular.chain_val_injective
#print axioms StrongMajorityRegular.signs_relative
#print axioms StrongMajorityRegular.chain_neighbor
#print axioms StrongMajorityRegular.chain_closed
#print axioms StrongMajorityRegular.all_scores_chain
#print axioms StrongMajorityRegular.last_le
#print axioms StrongMajorityRegular.score_from_back
#print axioms StrongMajorityRegular.chain_levels
#print axioms StrongMajorityRegular.level_neighbors
#print axioms StrongMajorityRegular.level_back_count
#print axioms StrongMajorityRegular.all_layers_nonempty
#print axioms StrongMajorityRegular.majority_to_equitable
#print axioms StrongMajorityRegular.layer_sign_valid
#print axioms StrongMajorityRegular.allowed_sign
#print axioms StrongMajorityRegular.allowed_sum
#print axioms StrongMajorityRegular.equitable_to_majority
#print axioms StrongMajorityRegular.regular_majority_iff
#print axioms StrongMajorityRegular.neighbor_layer_eq
#print axioms StrongMajorityRegular.forward_count
#print axioms StrongMajorityRegular.terminal_count
#print axioms StrongMajorityRegular.layer_cross_count
#print axioms StrongMajorityRegular.back_eq_layer
#print axioms StrongMajorityRegular.layer_recurrence
#print axioms StrongMajorityRegular.layer_binomial
#print axioms StrongMajorityRegular.layer_total
#print axioms StrongMajorityRegular.total_binomial
#print axioms StrongMajorityRegular.odd_half_choose
#print axioms StrongMajorityRegular.order_formula
#print axioms StrongMajorityRegular.order_divisibility
#print axioms StrongMajorityRegular.cubic_equitable_code
#print axioms StrongMajorityRegular.code_cubic_equitable
#print axioms StrongMajorityRegular.cubic_majority_iff_code
#print axioms StrongMajorityRegular.K4_regular
#print axioms StrongMajorityRegular.K4_connected
#print axioms StrongMajorityRegular.K4_code
#print axioms StrongMajorityRegular.K4_majority
