import OddBlock
namespace OddSwitchGraph
open EvenSwitchGraph SwitchingWalk

def pairNorm (p : ℤ×ℤ) (b : Bool) : ℤ :=
  (if p.2= -1 then -1 else 0)+sign b*p.2*p.1

theorem pairNorm_actual {m : ℕ} (x : Fin m → Bool) (i : Fin m) (b : Bool) :
    degreeO (pal x) (some (i,b))-(m:ℤ)=pairNorm (height x i,sign (x i)) b := by
  rw [degreeO_pair_formula]
  cases hx : x i <;> simp [pairNorm,sign]; ring

theorem annotation_unit {w : Word} (hw : UnitWord w) {p : ℤ×ℤ} {h : ℤ}
    (hp : p∈annotate h w) : p.2=1 ∨ p.2= -1 := by
  apply hw
  rw [← annotate_steps h w]
  exact List.mem_map.mpr ⟨p,hp,rfl⟩

theorem pairNorm_mem (p : ℤ×ℤ) (hp : p.2=1 ∨ p.2= -1) (b : Bool) :
    pairNorm p b∈pairVals p := by
  cases b <;> rcases hp with h|h <;> simp [pairNorm,pairVals,sign,h,sub_eq_add_neg]

theorem VWord_unit (t : ℕ) : UnitWord (VWord t) := unit_neg (W_unit t)

theorem early_prefix_pair (t R : ℕ) (hR : 2*t+1≤R)
    (p : ℤ×ℤ) (hp : p∈annotate 0 (VWord t)) (b : Bool) :
    2≤(degreeTotal (VWord t++up R)).count (pairNorm p b) := by
  apply early_count_small t R hR
  have hu := annotation_unit (VWord_unit t) hp
  have hm : pairNorm p b∈degreeVals 0 (VWord t) := by
    rw [degreeVals_annotate,List.mem_flatMap]
    exact ⟨p,hp,pairNorm_mem p hu b⟩
  have hh := VWord_degree_bound t _ hm
  exact abs_le.mpr ⟨hh.1,by omega⟩

theorem early_tail_pair (t R : ℕ) (hR : 2*t+1≤R)
    (p : ℤ×ℤ) (hp : p∈annotate (-(t:ℤ)) (up R)) (b : Bool) :
    (2≤(degreeTotal (VWord t++up R)).count (pairNorm p b)) ↔ p.1≤t := by
  have hu := up_annotation _ _ hp
  have hnorm : |pairNorm p b| =|p.1| := by cases b <;> simp [pairNorm,sign,hu.1,abs_neg]
  constructor
  · intro hh
    by_contra hn
    have hab : (t:ℤ) < |pairNorm p b| := by rw [hnorm,abs_of_nonneg (by omega)]; omega
    have hab' : |pairNorm p b| < (R:ℤ)-t := by rw [hnorm,abs_of_nonneg (by omega)]; omega
    have hc := early_count_large t R _ hab hab'
    omega
  · intro hh
    apply early_count_small t R hR
    rw [hnorm]
    exact abs_le.mpr ⟨hu.2.1,hh⟩

noncomputable def pairFlip {m : ℕ} (x : Fin m → Bool) (i : Fin m) : Bool := by
  classical
  exact decide (RepeatedO (pal x) (some (i,false)))

theorem early_pair_agreement {m t R : ℕ} (x : Fin m → Bool)
    (hw : word x=VWord t++up R) (hR : 2*t+1≤R) (i : Fin m) :
    ∀ b, RepeatedO (pal x) (some (i,b)) ↔ RepeatedO (pal x) (some (i,false)) := by
  have hm : (height x i,sign (x i))∈annotate 0 (word x) := by
    rw [annotation_word]
    exact List.mem_ofFn.mpr ⟨i,rfl⟩
  rw [hw,annotate_append,VWord_sum,zero_add,List.mem_append] at hm
  intro b
  rw [actual_repeated_iff_count,actual_repeated_iff_count,pairNorm_actual,pairNorm_actual,hw]
  rcases hm with hp|hp
  · exact iff_of_true (early_prefix_pair t R hR _ hp b) (early_prefix_pair t R hR _ hp false)
  · rw [early_tail_pair t R hR _ hp b,early_tail_pair t R hR _ hp false]

theorem early_none_unique {m t R : ℕ} (x : Fin m → Bool)
    (hw : word x=VWord t++up R) (hR : 2*t+1≤R) :
    ¬ RepeatedO (pal x) none := by
  rw [actual_repeated_iff_count,degreeO_universal,hw]
  have hh : (∑ i : Fin m, sign (x i))=(R:ℤ)-t := by
    have he : (word x).sum=∑ i : Fin m, sign (x i) := by simp [word,List.sum_ofFn]
    rw [hw,List.sum_append,VWord_sum,up_sum] at he
    omega
  rw [hh,show (m:ℤ)+((R:ℤ)-t)-(m:ℤ)=(R:ℤ)-t by ring,early_universal_unique t R hR]
  decide

theorem early_Q_pal {m t R : ℕ} (x : Fin m → Bool)
    (hw : word x=VWord t++up R) (hR : 2*t+1≤R) :
    QSignsO (pal x)=pal (fun i => toggle (x i) (pairFlip x i)) := by
  classical
  funext u
  cases u with
  | none => simp [QSignsO,pal,toggle,early_none_unique x hw hR]
  | some u =>
    rcases u with ⟨i,b⟩
    have h := early_pair_agreement x hw hR i b
    simp [QSignsO,pal,pairFlip,h]

def earlySelect (w : Word) (p : ℤ×ℤ) : Bool :=
  decide (2≤(degreeTotal w).count (pairNorm p false))

theorem word_toggle_early {m : ℕ} (x : Fin m → Bool) :
    word (fun i => toggle (x i) (pairFlip x i))=
      (annotate 0 (word x)).map (fun p => if earlySelect (word x) p then -p.2 else p.2) := by
  classical
  rw [annotation_word,List.map_ofFn]
  unfold word
  congr 1
  funext i
  have hh : pairFlip x i=earlySelect (List.ofFn fun i => sign (x i)) (height x i,sign (x i)) := by
    apply Bool.eq_iff_iff.mpr
    simp only [pairFlip,earlySelect,decide_eq_true_eq,actual_repeated_iff_count,pairNorm_actual,word]
  dsimp only [Function.comp_apply]
  rw [hh]
  cases h : earlySelect (List.ofFn fun i => sign (x i)) (height x i,sign (x i)) <;>
    cases hx : x i <;> simp [toggle,sign]

theorem early_word_step {m t R : ℕ} (x : Fin m → Bool)
    (hw : word x=VWord t++up R) (hR : 2*t+1≤R) :
    word (fun i => toggle (x i) (pairFlip x i))=VWord (t+1)++up (R-(2*t+1)) := by
  rw [word_toggle_early,hw,annotate_append,VWord_sum,zero_add,List.map_append,VWord_succ]
  have hp : ((annotate 0 (VWord t)).map (fun p => if earlySelect (VWord t++up R) p then -p.2 else p.2))=W t := by
    calc
      _ = (annotate 0 (VWord t)).map (fun p => -p.2) := by
        apply List.map_congr_left
        intro p hp
        simp [earlySelect,early_prefix_pair t R hR p hp false]
      _ = negWord (VWord t) := by
        unfold negWord
        have hm := congrArg (List.map Neg.neg) (annotate_steps 0 (VWord t))
        simpa only [List.map_map] using hm
      _ = _ := by simp [VWord,negWord_invol]
  rw [hp]
  have ht : ((annotate (-(t:ℤ)) (up R)).map (fun p => if earlySelect (VWord t++up R) p then -p.2 else p.2))=
      down (2*t+1)++up (R-(2*t+1)) := by
    have hh : up R=up (2*t+1)++up (R-(2*t+1)) := by rw [← up_add]; congr 1; omega
    conv_lhs => arg 2; rw [hh,annotate_append,up_sum]
    rw [List.map_append]
    have hleft : ((annotate (-(t:ℤ)) (up (2*t+1))).map (fun p => if earlySelect (VWord t++up R) p then -p.2 else p.2))=
        down (2*t+1) := by
      calc
        _ = (annotate (-(t:ℤ)) (up (2*t+1))).map (fun p => -p.2) := by
          apply List.map_congr_left
          intro p hp
          have hfull : p∈annotate (-(t:ℤ)) (up R) := by rw [hh,annotate_append]; exact List.mem_append_left _ hp
          have hb := up_annotation _ _ hp
          have hs : p.1≤t := by have := hb.2.2; omega
          simp [earlySelect,(early_tail_pair t R hR p hfull false).2 hs]
        _ = negWord (up (2*t+1)) := by
          unfold negWord
          have hm := congrArg (List.map Neg.neg) (annotate_steps (-(t:ℤ)) (up (2*t+1)))
          simpa only [List.map_map] using hm
        _ = _ := neg_up _
    have hright : ((annotate (-(t:ℤ)+(↑(2*t+1):ℤ)) (up (R-(2*t+1)))).map
        (fun p => if earlySelect (VWord t++up R) p then -p.2 else p.2))=up (R-(2*t+1)) := by
      calc
        _ = (annotate (-(t:ℤ)+(↑(2*t+1):ℤ)) (up (R-(2*t+1)))).map Prod.snd := by
          apply List.map_congr_left
          intro p hp
          have hfull : p∈annotate (-(t:ℤ)) (up R) := by
            rw [hh,annotate_append,up_sum]
            exact List.mem_append_right _ hp
          have hb := up_annotation _ _ hp
          have hs : ¬ p.1≤t := by have := hb.2.1; omega
          simp [earlySelect,(not_congr (early_tail_pair t R hR p hfull false)).2 hs]
        _ = _ := annotate_steps _ _
    rw [hleft,hright]
  rw [ht,List.append_assoc]

noncomputable def GaugeStep {m : ℕ} (x : OV m → Bool) : OV m → Bool := by
  classical
  exact if RepeatedO x none then QUniqueSignsO x else QSignsO x

theorem gaugeStep_actual {m : ℕ} (x : OV m → Bool) (u v : OV m) :
    QAdjO x u v=adjO (GaugeStep x) u v := by
  classical
  unfold GaugeStep
  split
  · exact odd_unique_complement x u v
  · exact QActualO x u v

theorem gaugeStep_none {m : ℕ} (x : OV m → Bool) (hx : x none=true) :
    GaugeStep x none=true := by
  classical
  unfold GaugeStep
  by_cases h : RepeatedO x none <;> simp [h,QSignsO,QUniqueSignsO,toggle,hx]

noncomputable def OddOrbit (m : ℕ) : ℕ → (OV m → Bool)
  | 0 => fun _ => true
  | n+1 => GaugeStep (OddOrbit m n)

theorem OddOrbit_step (m n : ℕ) (u v : Fin (2*m+1)) :
    graphQ (canonicalX (OddOrbit m n)) u v=canonicalX (OddOrbit m (n+1)) u v :=
  by
    rw [canonicalX_step]
    change adjO (QSignsO (OddOrbit m n)) _ _=adjO (GaugeStep (OddOrbit m n)) _ _
    rw [← QActualO, gaugeStep_actual]

theorem odd_square_stages (m t : ℕ) (ht : t*t≤m) :
    ∃ x : Fin m → Bool, OddOrbit m t=pal x ∧ word x=VWord t++up (m-t*t) := by
  induction t with
  | zero =>
    refine ⟨fun _ => true,?_,?_⟩
    · rw [OddOrbit,pal_const_true]
    · simp [word,VWord,W,negWord,up,List.ofFn_const,sign]
  | succ t ih =>
    have ht' : t*t≤m := by nlinarith
    obtain ⟨x,hx,hw⟩ := ih ht'
    have hR : 2*t+1≤m-t*t := by
      have h1 : (t+1)*(t+1)=t*t+2*t+1 := by ring
      omega
    refine ⟨fun i => toggle (x i) (pairFlip x i),?_,?_⟩
    · rw [OddOrbit,hx,GaugeStep,if_neg (early_none_unique x hw hR),early_Q_pal x hw hR]
    · rw [early_word_step x hw hR]
      have h1 : (t+1)*(t+1)=t*t+2*t+1 := by ring
      congr 2
      omega

theorem odd_square_distinct (m i j : ℕ) (hij : i<j) (hj : j*j≤m) :
    ¬ ∀ u v, adjO (OddOrbit m i) u v=adjO (OddOrbit m j) u v := by
  intro he
  have hi : i*i≤m := by nlinarith
  obtain ⟨x,hx,hw⟩ := odd_square_stages m i hi
  obtain ⟨y,hy,hwy⟩ := odd_square_stages m j hj
  rw [hx,hy] at he
  have hs := odd_gauge_injective (pal x) (pal y) rfl rfl he
  have hxy : x=y := by funext a; exact congrFun hs (some (a,false))
  rw [hxy,hwy] at hw
  have hh := congrArg List.sum hw
  rw [List.sum_append,List.sum_append,VWord_sum,VWord_sum,up_sum,up_sum] at hh
  have hmi : ((m-i*i:ℕ):ℤ)=(m:ℤ)-(i:ℤ)*(i:ℤ) := by omega
  have hmj : ((m-j*j:ℕ):ℤ)=(m:ℤ)-(j:ℤ)*(j:ℤ) := by omega
  rw [hmi,hmj] at hh
  nlinarith

#print axioms pairNorm_actual
#print axioms annotation_unit
#print axioms pairNorm_mem
#print axioms VWord_unit
#print axioms early_prefix_pair
#print axioms early_tail_pair
#print axioms early_pair_agreement
#print axioms early_none_unique
#print axioms early_Q_pal
#print axioms word_toggle_early
#print axioms early_word_step
#print axioms gaugeStep_actual
#print axioms gaugeStep_none
#print axioms OddOrbit_step
#print axioms odd_square_stages
#print axioms odd_square_distinct

end OddSwitchGraph
