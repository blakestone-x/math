import Full
namespace SwitchingWalk

def transform (sel : ℤ → Bool) (h : ℤ) (w : Word) : Word :=
  (annotate h w).map fun p => if sel p.1 then -p.2 else p.2

theorem transform_append (sel : ℤ → Bool) (h : ℤ) (p q : Word) :
    transform sel h (p++q)=transform sel h p++transform sel (h+p.sum) q := by
  simp [transform,annotate_append]

theorem transform_up_keep (sel : ℤ → Bool) (h : ℤ) (n : ℕ)
    (hs : ∀ z, h≤z → z<h+n → sel z=false) :
    transform sel h (up n)=up n := by
  unfold transform
  calc
    _ = (annotate h (up n)).map Prod.snd := by
      apply List.map_congr_left
      intro p hp
      have hh := up_annotation h n hp
      rw [hs _ hh.2.1 hh.2.2]
      rfl
    _ = _ := annotate_steps _ _

theorem transform_down_keep (sel : ℤ → Bool) (h : ℤ) (n : ℕ)
    (hs : ∀ z, h-(n:ℤ)<z → z≤h → sel z=false) :
    transform sel h (down n)=down n := by
  unfold transform
  calc
    _ = (annotate h (down n)).map Prod.snd := by
      apply List.map_congr_left
      intro p hp
      have hh := down_annotation h n hp
      rw [hs _ hh.2.1 hh.2.2]
      rfl
    _ = _ := annotate_steps _ _

theorem transform_up_flip (sel : ℤ → Bool) (h : ℤ) (n : ℕ)
    (hs : ∀ z, h≤z → z<h+n → sel z=true) :
    transform sel h (up n)=down n := by
  unfold transform
  calc
    _ = (annotate h (up n)).map (fun p => -p.2) := by
      apply List.map_congr_left
      intro p hp
      have hh := up_annotation h n hp
      rw [hs _ hh.2.1 hh.2.2]
      rfl
    _ = _ := by
      have hh : (annotate h (up n)).map (fun p => -p.2)=((annotate h (up n)).map Prod.snd).map Neg.neg := by
        rw [List.map_map]; rfl
      rw [hh,annotate_steps]
      simp [up,down,List.map_replicate]

theorem transform_down_flip (sel : ℤ → Bool) (h : ℤ) (n : ℕ)
    (hs : ∀ z, h-(n:ℤ)<z → z≤h → sel z=true) :
    transform sel h (down n)=up n := by
  unfold transform
  calc
    _ = (annotate h (down n)).map (fun p => -p.2) := by
      apply List.map_congr_left
      intro p hp
      have hh := down_annotation h n hp
      rw [hs _ hh.2.1 hh.2.2]
      rfl
    _ = _ := by
      have hh : (annotate h (down n)).map (fun p => -p.2)=((annotate h (down n)).map Prod.snd).map Neg.neg := by
        rw [List.map_map]; rfl
      rw [hh,annotate_steps]
      simp [up,down,List.map_replicate]

theorem C_as_transform (w : Word) (sel : ℤ → Bool)
    (hs : ∀ z, 0≤z ∧ (starts 0 w).count z=1 ↔ sel z=true) :
    C w=transform sel 0 w := by
  unfold C transform
  apply List.map_congr_left
  intro a ha
  unfold flipAt
  by_cases h : sel a.1=true
  · rw [if_pos ((hs _).2 h),if_pos h]
  · rw [if_neg (fun h' => h ((hs _).1 h')),if_neg h]

theorem up_add (a b : ℕ) : up (a+b)=up a++up b := by simp only [up,List.replicate_add]
theorem down_add (a b : ℕ) : down (a+b)=down a++down b := by simp only [down,List.replicate_add]

def select (a : List ℤ) (z : ℤ) : Bool := a.contains z

theorem select_true (a : List ℤ) (z : ℤ) : select a z=true ↔ z∈a := by simp [select]

theorem even_peak0_select (h : ℕ) (hh : 0<h) (z : ℤ) :
    (0≤z ∧ (starts 0 (up h++down h)).count z=1) ↔ select [0,(h:ℤ)] z=true := by
  rw [starts_append,up_sum,zero_add,List.count_append,up_count,down_count,select_true]
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  split <;> split <;> omega

theorem even_peak1_select (h : ℕ) (hh : 2≤h) (z : ℤ) :
    (0≤z ∧ (starts 0 (down 1++up h++down (h-1))).count z=1) ↔ select [(h:ℤ)-1] z=true := by
  rw [starts_append,List.sum_append,down_sum,up_sum,zero_add,starts_append,down_sum,zero_add,
    List.count_append,List.count_append,down_count,up_count,down_count,select_true]
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  split <;> split <;> split <;> omega

theorem even_peak2_select (h : ℕ) (hh : 5≤h) (z : ℤ) :
    (0≤z ∧ (starts 0 (down 1++up (h+1)++down (h-2))).count z=1) ↔ select [1,2,(h:ℤ)] z=true := by
  rw [starts_append,List.sum_append,down_sum,up_sum,zero_add,starts_append,down_sum,zero_add,
    List.count_append,List.count_append,down_count,up_count,down_count,select_true]
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  split <;> split <;> split <;> omega

theorem odd_peak0_select (h : ℕ) (hh : 4≤h) (z : ℤ) :
    (0≤z ∧ (starts 0 (up (h+1)++down h)).count z=1) ↔ select [0,1,(h:ℤ)+1] z=true := by
  rw [starts_append,up_sum,zero_add,List.count_append,up_count,down_count,select_true]
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  split <;> split <;> omega

theorem odd_peak1_select (h : ℕ) (hh : 4≤h) (z : ℤ) :
    (0≤z ∧ (starts 0 (down 2++up h++down (h-1))).count z=1) ↔ select [(h:ℤ)-2] z=true := by
  rw [starts_append,List.sum_append,down_sum,up_sum,zero_add,starts_append,down_sum,zero_add,
    List.count_append,List.count_append,down_count,up_count,down_count,select_true]
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  split <;> split <;> split <;> omega

theorem odd_peak2_select (h : ℕ) (hh : 4≤h) (z : ℤ) :
    (0≤z ∧ (starts 0 (down 2++up (h+1)++down (h-2))).count z=1) ↔ select [1,(h:ℤ)-1] z=true := by
  rw [starts_append,List.sum_append,down_sum,up_sum,zero_add,starts_append,down_sum,zero_add,
    List.count_append,List.count_append,down_count,up_count,down_count,select_true]
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  split <;> split <;> split <;> omega

theorem select_false (a : List ℤ) (z : ℤ) : select a z=false ↔ z∉a := by simp [select]

theorem up_join (a b : ℕ) (q : Word) : up a++(up b++q)=up (a+b)++q := by rw [← List.append_assoc,← up_add]
theorem down_join (a b : ℕ) (q : Word) : down a++(down b++q)=down (a+b)++q := by rw [← List.append_assoc,← down_add]

theorem even_peak0 (h : ℕ) (hh : 5≤h) :
    C (up h++down h)=down 1++up h++down (h-1) := by
  rw [C_as_transform _ _ (even_peak0_select h (by omega))]
  have hsplit : up h++down h=up 1++(up (h-1)++(down 1++down (h-1))) := by
    rw [← down_add,show 1+(h-1)=h by omega,up_join,show 1+(h-1)=h by omega]
  rw [hsplit]
  simp only [transform_append,up_sum,down_sum,zero_add,Nat.cast_one]
  rw [transform_up_flip _ _ _ (by intro z h0 h1; rw [select_true]; simp; omega),
    transform_up_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_down_flip _ _ _ (by intro z h0 h1; rw [select_true]; simp; omega),
    transform_down_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega)]
  simp only [List.append_assoc,up_join,show h-1+1=h by omega]

theorem even_peak1 (h : ℕ) (hh : 5≤h) :
    C (down 1++up h++down (h-1))=down 1++up (h+1)++down (h-2) := by
  rw [C_as_transform _ _ (even_peak1_select h (by omega))]
  have hsplit : down 1++up h++down (h-1)=down 1++(up h++(down 1++down (h-2))) := by
    rw [← down_add,show 1+(h-2)=h-1 by omega]
    simp only [List.append_assoc]
  rw [hsplit]
  simp only [transform_append,up_sum,down_sum,zero_add,Nat.cast_one]
  rw [transform_down_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_up_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_down_flip _ _ _ (by intro z h0 h1; rw [select_true]; simp; omega),
    transform_down_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega)]
  simp only [List.append_assoc,up_join]

theorem even_peak2 (h : ℕ) (hh : 5≤h) :
    C (down 1++up (h+1)++down (h-2))=Pe++(up (h-5)++down (h-3)) := by
  rw [C_as_transform _ _ (even_peak2_select h hh)]
  have hsplit : down 1++up (h+1)++down (h-2)=
      down 1++(up 2++(up 2++(up (h-3)++(down 1++down (h-3))))) := by
    rw [← down_add,show 1+(h-3)=h-2 by omega]
    simp only [List.append_assoc,up_join]
    rw [show 2+(2+(h-3))=h+1 by omega]
  rw [hsplit]
  simp only [transform_append,up_sum,down_sum,zero_add,Nat.cast_one,Nat.cast_ofNat]
  rw [transform_down_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_up_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_up_flip _ _ _ (by intro z h0 h1; rw [select_true]; simp; omega),
    transform_up_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_down_flip _ _ _ (by intro z h0 h1; rw [select_true]; simp; omega),
    transform_down_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega)]
  have hPe : Pe=down 1++up 2++down 2++up 3 := by decide
  rw [hPe]
  simp only [List.append_assoc,up_join]
  rw [show h-3+1=3+(h-5) by omega]

theorem odd_peak0 (h : ℕ) (hh : 4≤h) :
    C (up (h+1)++down h)=down 2++up h++down (h-1) := by
  rw [C_as_transform _ _ (odd_peak0_select h hh)]
  have hsplit : up (h+1)++down h=up 2++(up (h-1)++(down 1++down (h-1))) := by
    rw [← down_add,show 1+(h-1)=h by omega]
    simp only [up_join]
    rw [show 2+(h-1)=h+1 by omega]
  rw [hsplit]
  simp only [transform_append,up_sum,down_sum,zero_add,Nat.cast_one,Nat.cast_ofNat]
  rw [transform_up_flip _ _ _ (by intro z h0 h1; rw [select_true]; simp; omega),
    transform_up_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_down_flip _ _ _ (by intro z h0 h1; rw [select_true]; simp; omega),
    transform_down_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega)]
  simp only [List.append_assoc,up_join]
  rw [show h-1+1=h by omega]

theorem odd_peak1 (h : ℕ) (hh : 4≤h) :
    C (down 2++up h++down (h-1))=down 2++up (h+1)++down (h-2) := by
  rw [C_as_transform _ _ (odd_peak1_select h hh)]
  have hsplit : down 2++up h++down (h-1)=down 2++(up h++(down 1++down (h-2))) := by
    rw [← down_add,show 1+(h-2)=h-1 by omega]
    simp only [List.append_assoc]
  rw [hsplit]
  simp only [transform_append,up_sum,down_sum,zero_add,Nat.cast_one,Nat.cast_ofNat]
  rw [transform_down_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_up_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_down_flip _ _ _ (by intro z h0 h1; rw [select_true]; simp; omega),
    transform_down_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega)]
  simp only [List.append_assoc,up_join]

theorem odd_peak2 (h : ℕ) (hh : 4≤h) :
    C (down 2++up (h+1)++down (h-2))=Po++(up (h-4)++down (h-3)) := by
  rw [C_as_transform _ _ (odd_peak2_select h hh)]
  have hsplit : down 2++up (h+1)++down (h-2)=
      down 2++(up 3++(up 1++(up (h-3)++(down 1++down (h-3))))) := by
    rw [← down_add,show 1+(h-3)=h-2 by omega]
    simp only [List.append_assoc,up_join]
    rw [show 3+(1+(h-3))=h+1 by omega]
  rw [hsplit]
  simp only [transform_append,up_sum,down_sum,zero_add,Nat.cast_one,Nat.cast_ofNat]
  rw [transform_down_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_up_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_up_flip _ _ _ (by intro z h0 h1; rw [select_true]; simp; omega),
    transform_up_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega),
    transform_down_flip _ _ _ (by intro z h0 h1; rw [select_true]; simp; omega),
    transform_down_keep _ _ _ (by intro z h0 h1; rw [select_false]; simp; omega)]
  have hPo : Po=down 2++up 3++down 1++up 2 := by decide
  rw [hPo]
  simp only [List.append_assoc,up_join]
  rw [show h-3+1=2+(h-4) by omega]

theorem monotone_orbit_all (r a : ℕ) (hr : 2*a≤r+1) :
    orbit (a+1) (up r)=up a++down (r-a) := by
  by_cases h : a=0
  · subst a; rw [Nat.zero_add,orbit,orbit,up_to_down,Nat.sub_zero]; rfl
  · exact monotone_orbit r a (by omega) hr

theorem even_entry (h : ℕ) (hh : 5≤h) :
    orbit (h+4) (up (2*h))=Pe++orbit (h-4) (up (2*(h-4))) := by
  have h0 := monotone_orbit_all (2*h) h (by omega)
  rw [show 2*h-h=h by omega] at h0
  have hs := monotone_orbit_all (2*(h-4)) (h-5) (by omega)
  rw [show h-5+1=h-4 by omega,show 2*(h-4)-(h-5)=h-3 by omega] at hs
  change C (C (C (orbit (h+1) (up (2*h)))))=Pe++orbit (h-4) (up (2*(h-4)))
  rw [h0,even_peak0 h hh,even_peak1 h hh,even_peak2 h hh,← hs]

theorem odd_entry (h : ℕ) (hh : 4≤h) :
    orbit (h+5) (up (2*h+1))=Po++orbit (h-3) (up (2*(h-4)+1)) := by
  have h0 := monotone_orbit_all (2*h+1) (h+1) (by omega)
  rw [show 2*h+1-(h+1)=h by omega] at h0
  have hs := monotone_orbit_all (2*(h-4)+1) (h-4) (by omega)
  rw [show h-4+1=h-3 by omega,show 2*(h-4)+1-(h-4)=h-3 by omega] at hs
  change C (C (C (orbit (h+2) (up (2*h+1)))))=Po++orbit (h-3) (up (2*(h-4)+1))
  rw [h0,odd_peak0 h hh,odd_peak1 h hh,odd_peak2 h hh,← hs]

theorem even_after_entry (h k : ℕ) (hh : 5≤h) :
    orbit (h+4+k) (up (2*h))=Pe++orbit (h-4+k) (up (2*(h-4))) := by
  calc
    orbit (h+4+k) (up (2*h))=orbit k (orbit (h+4) (up (2*h))) := by rw [← orbit_add]; congr 1; omega
    _=Pe++orbit k (orbit (h-4) (up (2*(h-4)))) := by rw [even_entry h hh,orbit_Pe]
    _=_ := by rw [← orbit_add]; congr 2; omega

theorem odd_after_entry (h k : ℕ) (hh : 4≤h) :
    orbit (h+5+k) (up (2*h+1))=Po++orbit (h-3+k) (up (2*(h-4)+1)) := by
  calc
    orbit (h+5+k) (up (2*h+1))=orbit k (orbit (h+5) (up (2*h+1))) := by rw [← orbit_add]; congr 1; omega
    _=Po++orbit k (orbit (h-3) (up (2*(h-4)+1))) := by rw [odd_entry h hh,orbit_Po]
    _=_ := by rw [← orbit_add]; congr 2; omega

theorem Pe_no_up (a : ℕ) (ha : 0<a) (v q : Word) : up a++v≠Pe++q := by
  intro h
  have hh := congrArg List.head? h
  obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : a≠0)
  simp [up,Pe,List.replicate_succ] at hh

theorem Po_no_up (a : ℕ) (ha : 0<a) (v q : Word) : up a++v≠Po++q := by
  intro h
  have hh := congrArg List.head? h
  obtain ⟨n,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : a≠0)
  simp [up,Po,List.replicate_succ] at hh

theorem Pe_no_down (a : ℕ) (ha : 2≤a) (q : Word) : down a≠Pe++q := by
  intro h
  have hh := congrArg (List.take 2) h
  rw [List.take_append_of_le_length (by decide : 2≤Pe.length)] at hh
  simp [down,Pe,List.take_replicate,min_eq_left ha] at hh

theorem Po_no_down (a : ℕ) (ha : 3≤a) (q : Word) : down a≠Po++q := by
  intro h
  have hh := congrArg (List.take 3) h
  rw [List.take_append_of_le_length (by decide : 3≤Po.length)] at hh
  simp [down,Po,List.take_replicate,min_eq_left ha] at hh

theorem Pe_no_minus_up (a : ℕ) (ha : 3≤a) (v q : Word) :
    down 1++up a++v≠Pe++q := by
  intro h
  have hh := congrArg (List.take 4) h
  rw [List.take_append_of_le_length (by decide : 4≤Pe.length)] at hh
  have hl : 4≤(down 1++up a).length := by simp [down,up]; omega
  rw [List.take_append_of_le_length hl,List.take_append] at hh
  simp [down,up,Pe,List.take_replicate,min_eq_left ha] at hh

theorem Po_no_minus_up (a : ℕ) (ha : 4≤a) (v q : Word) :
    down 2++up a++v≠Po++q := by
  intro h
  have hh := congrArg (List.take 6) h
  rw [List.take_append_of_le_length (by decide : 6≤Po.length)] at hh
  have hl : 6≤(down 2++up a).length := by simp [down,up]; omega
  rw [List.take_append_of_le_length hl,List.take_append] at hh
  simp [down,up,Po,List.take_replicate,min_eq_left ha] at hh

theorem even_before_entry (h i : ℕ) (hh : 5≤h) (hi : i<h+4) :
    ∀ q, orbit i (up (2*h))≠Pe++q := by
  intro q
  by_cases hz : i=0
  · subst i; rw [orbit]; simpa using Pe_no_up (2*h) (by omega) [] q
  by_cases h1 : i=1
  · subst i; rw [orbit,orbit,up_to_down]; exact Pe_no_down _ (by omega) _
  by_cases hm : i≤h+1
  · have h0 := monotone_orbit_all (2*h) (i-1) (by omega)
    rw [show i-1+1=i by omega] at h0
    rw [h0]
    exact Pe_no_up _ (by omega) _ _
  have h0 := monotone_orbit_all (2*h) h (by omega)
  rw [show 2*h-h=h by omega] at h0
  have h2 : orbit (h+2) (up (2*h))=down 1++up h++down (h-1) := by
    change C (orbit (h+1) (up (2*h)))=_
    rw [h0,even_peak0 h hh]
  by_cases hi2 : i=h+2
  · rw [hi2,h2]; exact Pe_no_minus_up _ (by omega) _ _
  have hi3 : i=h+3 := by omega
  rw [hi3]
  change C (orbit (h+2) (up (2*h)))≠_
  rw [h2,even_peak1 h hh]
  exact Pe_no_minus_up _ (by omega) _ _

theorem odd_before_entry (h i : ℕ) (hh : 4≤h) (hi : i<h+5) :
    ∀ q, orbit i (up (2*h+1))≠Po++q := by
  intro q
  by_cases hz : i=0
  · subst i; rw [orbit]; simpa using Po_no_up (2*h+1) (by omega) [] q
  by_cases h1 : i=1
  · subst i; rw [orbit,orbit,up_to_down]; exact Po_no_down _ (by omega) _
  by_cases hm : i≤h+2
  · have h0 := monotone_orbit_all (2*h+1) (i-1) (by omega)
    rw [show i-1+1=i by omega] at h0
    rw [h0]
    exact Po_no_up _ (by omega) _ _
  have h0 := monotone_orbit_all (2*h+1) (h+1) (by omega)
  rw [show 2*h+1-(h+1)=h by omega] at h0
  have h3 : orbit (h+3) (up (2*h+1))=down 2++up h++down (h-1) := by
    change C (orbit (h+2) (up (2*h+1)))=_
    rw [h0,odd_peak0 h hh]
  by_cases hi3 : i=h+3
  · rw [hi3,h3]; exact Po_no_minus_up _ (by omega) _ _
  have hi4 : i=h+4 := by omega
  rw [hi4]
  change C (orbit (h+3) (up (2*h+1)))≠_
  rw [h3,odd_peak1 h hh]
  exact Po_no_minus_up _ (by omega) _ _

/-- Strong exact cycle certificate; every repeat is at or beyond t
    and its time difference is a multiple of p. -/
def ExactCycle (w : Word) (t p : ℕ) : Prop :=
  0<p ∧ orbit (t+p) w=orbit t w ∧
  ∀ (i j : ℕ), i < j → orbit i w = orbit j w → t ≤ i ∧ p ∣ j-i

theorem base_exact_strong (r : ℕ) (hr : r≤8) :
    ExactCycle (up r) (transient r) (period r) := by
  let w := up r
  let t := transient r
  let p := period r
  have hp : 0<p := by dsimp [p]; interval_cases r <;> decide
  have hret : orbit (t+p) w=orbit t w := by dsimp [t,p,w]; interval_cases r <;> decide
  have hn : ((List.range (t+p)).map (fun k => orbit k w)).Nodup := by
    dsimp [t,p,w]; interval_cases r <;> decide
  refine ⟨hp,hret,?_⟩
  intro i j hij he
  have hi := certified_preperiod w t p hp hret hn i j hij he
  have hj : t≤j := by omega
  have hi' := orbit_reduce w t p hp hret (i-t)
  have hj' := orbit_reduce w t p hp hret (j-t)
  rw [show t+(i-t)=i by omega] at hi'
  rw [show t+(j-t)=j by omega] at hj'
  have hi'' : t+(i-t)%p<t+p := by have := Nat.mod_lt (i-t) hp; omega
  have hj'' : t+(j-t)%p<t+p := by have := Nat.mod_lt (j-t) hp; omega
  have heq := orbit_nodup_inj w (t+p) hn _ _ hi'' hj'' (hi'.symm.trans (he.trans hj'))
  have hmod : (i-t) ≡ (j-t) [MOD p] := by unfold Nat.ModEq; omega
  have hd := (Nat.modEq_iff_dvd' (by omega : i-t≤j-t)).mp hmod
  rw [show j-t-(i-t)=j-i by omega] at hd
  exact ⟨hi,hd⟩

theorem no_repeat_before_entry (w pre : Word) (entry i j : ℕ)
    (hbefore : ∀ (k : ℕ), k < entry → ∀ q, orbit k w ≠ pre++q)
    (hafter : ∀ (k : ℕ), entry ≤ k → ∃ q, orbit k w=pre++q)
    (hij : i < j) (he : orbit i w=orbit j w) : entry ≤ i := by
  by_contra hn
  have hi : i<entry := by omega
  let d := j-i
  have hd : 0<d := by dsimp [d]; omega
  have hret : orbit (i+d) w=orbit i w := by rw [show i+d=j by dsimp [d]; omega]; exact he.symm
  have hper (k : ℕ) : orbit (i+k*d) w=orbit i w := by
    induction k with
    | zero => simp
    | succ k ih =>
      have h := orbit_period w i d hret (k*d)
      rw [show i+d+k*d=i+(k+1)*d by ring] at h
      exact h.trans ih
  have hge : entry ≤ i+entry*d := by
    have hh := Nat.mul_le_mul_left entry (show 1≤d by omega)
    omega
  obtain ⟨q,hq⟩ := hafter (i+entry*d) hge
  exact hbefore i hi q ((hper entry).symm.trans hq)

theorem exact_transfer (w v pre : Word) (entry offset t p : ℕ)
    (hv : ExactCycle v t p)
    (hbefore : ∀ (k : ℕ), k < entry → ∀ q, orbit k w ≠ pre++q)
    (hafter : ∀ k, orbit (entry+k) w=pre++orbit (offset+k) v) :
    ExactCycle w (entry+ (t-offset)) p := by
  refine ⟨hv.1,?_,?_⟩
  · rw [show entry+(t-offset)+p=entry+(t-offset+p) by omega,hafter,hafter]
    congr 1
    have hge : t≤offset+(t-offset) := by omega
    have h := orbit_period v t p hv.2.1 (offset+(t-offset)-t)
    rw [show t+p+(offset+(t-offset)-t)=offset+(t-offset+p) by omega,
      show t+(offset+(t-offset)-t)=offset+(t-offset) by omega] at h
    exact h
  · intro i j hij he
    have hafter' : ∀ k≥entry, ∃ q, orbit k w=pre++q := by
      intro k hk
      refine ⟨orbit (offset+(k-entry)) v,?_⟩
      have h := hafter (k-entry)
      rwa [show entry+(k-entry)=k by omega] at h
    have hi := no_repeat_before_entry w pre entry i j hbefore hafter' hij he
    have hj : entry ≤ j := by omega
    have he1 := hafter (i-entry)
    have he2 := hafter (j-entry)
    rw [show entry+(i-entry)=i by omega] at he1
    rw [show entry+(j-entry)=j by omega] at he2
    rw [he1,he2] at he
    have he' : orbit (offset+(i-entry)) v=orbit (offset+(j-entry)) v := by simpa using he
    have hh := hv.2.2 _ _ (by omega) he'
    constructor
    · omega
    · have hd := hh.2
      rwa [show offset+(j-entry)-(offset+(i-entry))=j-i by omega] at hd

theorem all_residual_exact (r : ℕ) : ExactCycle (up r) (transient r) (period r) := by
  induction r using Nat.strong_induction_on with
  | h r ih =>
    by_cases hb : r≤8
    · exact base_exact_strong r hb
    · have hr : 9≤r := by omega
      have hsm := ih (r-8) (by omega)
      by_cases he : r%2=0
      · let h := r/2
        have hh : 5≤h := by dsimp [h]; omega
        have hr' : r=2*h := by dsimp [h]; omega
        have hs' : r-8=2*(h-4) := by omega
        rw [hs'] at hsm
        have hc := exact_transfer (up (2*h)) (up (2*(h-4))) Pe (h+4) (h-4)
          (transient (2*(h-4))) (period (2*(h-4))) hsm
          (fun k hk => even_before_entry h k hh hk)
          (fun k => even_after_entry h k hh)
        rw [transient_recurrence r hr,period_recurrence r (by omega),hs',hr']
        have htime : 8+max (transient (2*(h-4))) ((2*h-7)/2)=h+4+(transient (2*(h-4))-(h-4)) := by omega
        rw [htime]
        exact hc
      · let h := r/2
        have hh : 4≤h := by dsimp [h]; omega
        have hr' : r=2*h+1 := by dsimp [h]; omega
        have hs' : r-8=2*(h-4)+1 := by omega
        rw [hs'] at hsm
        have hc := exact_transfer (up (2*h+1)) (up (2*(h-4)+1)) Po (h+5) (h-3)
          (transient (2*(h-4)+1)) (period (2*(h-4)+1)) hsm
          (fun k hk => odd_before_entry h k hh hk)
          (fun k => odd_after_entry h k hh)
        rw [transient_recurrence r hr,period_recurrence r (by omega),hs',hr']
        have htime : 8+max (transient (2*(h-4)+1)) ((2*h+1-7)/2)=
            h+5+(transient (2*(h-4)+1)-(h-3)) := by omega
        rw [htime]
        exact hc

theorem all_residual_preperiod (r i j : ℕ) (hij : i < j) (he : orbit i (up r) = orbit j (up r)) :
    transient r ≤ i := ((all_residual_exact r).2.2 i j hij he).1

theorem all_residual_period (r q : ℕ) (hq : 0<q)
    (he : orbit (transient r+q) (up r)=orbit (transient r) (up r)) :
    period r≤q := by
  have h := ((all_residual_exact r).2.2 (transient r) (transient r+q) (by omega) he.symm).2
  rw [Nat.add_sub_cancel_left] at h
  exact Nat.le_of_dvd hq h

theorem annotate_length (h : ℤ) (w : Word) : (annotate h w).length=w.length := by
  induction w generalizing h with
  | nil => rfl
  | cons a l ih => simp [annotate,ih]

theorem C_length (w : Word) : (C w).length=w.length := by simp [C,annotate_length]

theorem orbit_length (n : ℕ) (w : Word) : (orbit n w).length=w.length := by
  induction n with
  | zero => rfl
  | succ n ih => rw [orbit,C_length,ih]

theorem up_length (r : ℕ) : (up r).length=r := by simp [up]

theorem base_half_mod (r j : ℕ) (hr : r≤8) (hp : 1<period r) (hj : j<period r) :
    orbit (transient r+(j+period r/2)%period r) (up r)=flipLast (orbit (transient r+j) (up r)) := by
  interval_cases r <;> try norm_num [period] at hp
  all_goals norm_num [period,transient] at hj ⊢
  all_goals interval_cases j <;> decide

theorem base_half_all (r : ℕ) (hr : r≤8) (hp : 1<period r) (k : ℕ) :
    orbit (transient r+k+period r/2) (up r)=flipLast (orbit (transient r+k) (up r)) := by
  let t := transient r
  let p := period r
  let w := up r
  have h := all_residual_exact r
  have h1 := orbit_reduce w t p h.1 h.2.1 (k+p/2)
  have h2 := orbit_reduce w t p h.1 h.2.1 k
  change orbit (t+k+p/2) w=flipLast (orbit (t+k) w)
  rw [show t+k+p/2=t+(k+p/2) by omega,h1,h2]
  have hm : (k+p/2)%p=(k%p+p/2)%p := by
    rw [Nat.add_mod k (p/2) p,Nat.add_mod (k%p) (p/2) p,Nat.mod_mod]
  rw [hm]
  exact base_half_mod r (k%p) hr hp (Nat.mod_lt _ h.1)

theorem half_shift_transfer (w v pre : Word) (entry offset t p : ℕ)
    (hafter : ∀ k, orbit (entry+k) w=pre++orbit (offset+k) v)
    (hne : v≠[])
    (hh : ∀ k, orbit (t+k+p/2) v=flipLast (orbit (t+k) v))
    (k : ℕ) :
    orbit (entry+(t-offset)+k+p/2) w=flipLast (orbit (entry+(t-offset)+k) w) := by
  rw [show entry+(t-offset)+k+p/2=entry+((t-offset)+k+p/2) by omega,
    show entry+(t-offset)+k=entry+((t-offset)+k) by omega,hafter,hafter]
  have hlen : orbit (offset+(t-offset+k)) v≠[] := by
    intro hnil
    have hl := orbit_length (offset+(t-offset+k)) v
    rw [hnil] at hl
    exact hne (List.length_eq_zero_iff.mp hl.symm)
  rw [flipLast_append pre _ hlen]
  congr 1
  have hb : t≤offset+(t-offset)+k := by omega
  have hh' := hh (offset+(t-offset)+k-t)
  rw [show t+(offset+(t-offset)+k-t)+p/2=offset+(t-offset+k+p/2) by omega,
    show t+(offset+(t-offset)+k-t)=offset+(t-offset+k) by omega] at hh'
  exact hh'

theorem all_residual_half (r : ℕ) (hp : 1<period r) (k : ℕ) :
    orbit (transient r+k+period r/2) (up r)=flipLast (orbit (transient r+k) (up r)) := by
  induction r using Nat.strong_induction_on generalizing k with
  | h r ih =>
    by_cases hb : r≤8
    · exact base_half_all r hb hp k
    · have hr : 9≤r := by omega
      have hp' : 1<period (r-8) := by rwa [← period_recurrence r (by omega)]
      have hsm := ih (r-8) (by omega) hp'
      by_cases he : r%2=0
      · let h := r/2
        have hh : 5≤h := by dsimp [h]; omega
        have hr' : r=2*h := by dsimp [h]; omega
        have hs' : r-8=2*(h-4) := by omega
        rw [hs'] at hsm
        have hv : up (2*(h-4))≠[] := by
          intro hnil; have hl := up_length (2*(h-4)); rw [hnil] at hl; simp at hl; omega
        have hc := half_shift_transfer (up (2*h)) (up (2*(h-4))) Pe (h+4) (h-4)
          (transient (2*(h-4))) (period (2*(h-4)))
          (fun k => even_after_entry h k hh) hv hsm k
        rw [transient_recurrence r hr,period_recurrence r (by omega),hs',hr']
        have htime : 8+max (transient (2*(h-4))) ((2*h-7)/2)=h+4+(transient (2*(h-4))-(h-4)) := by omega
        rw [htime]
        exact hc
      · let h := r/2
        have hh : 4≤h := by dsimp [h]; omega
        have hr' : r=2*h+1 := by dsimp [h]; omega
        have hs' : r-8=2*(h-4)+1 := by omega
        rw [hs'] at hsm
        have hv : up (2*(h-4)+1)≠[] := by
          intro hnil; have hl := up_length (2*(h-4)+1); rw [hnil] at hl; simp at hl
        have hc := half_shift_transfer (up (2*h+1)) (up (2*(h-4)+1)) Po (h+5) (h-3)
          (transient (2*(h-4)+1)) (period (2*(h-4)+1))
          (fun k => odd_after_entry h k hh) hv hsm k
        rw [transient_recurrence r hr,period_recurrence r (by omega),hs',hr']
        have htime : 8+max (transient (2*(h-4)+1)) ((2*h+1-7)/2)=
            h+5+(transient (2*(h-4)+1)-(h-3)) := by omega
        rw [htime]
        exact hc

#print axioms transform_append
#print axioms transform_up_keep
#print axioms transform_down_keep
#print axioms transform_up_flip
#print axioms transform_down_flip
#print axioms C_as_transform
#print axioms up_add
#print axioms down_add
#print axioms select_true
#print axioms even_peak0_select
#print axioms even_peak1_select
#print axioms even_peak2_select
#print axioms odd_peak0_select
#print axioms odd_peak1_select
#print axioms odd_peak2_select
#print axioms select_false
#print axioms up_join
#print axioms down_join
#print axioms even_peak0
#print axioms even_peak1
#print axioms even_peak2
#print axioms odd_peak0
#print axioms odd_peak1
#print axioms odd_peak2
#print axioms monotone_orbit_all
#print axioms even_entry
#print axioms odd_entry
#print axioms even_after_entry
#print axioms odd_after_entry
#print axioms Pe_no_up
#print axioms Po_no_up
#print axioms Pe_no_down
#print axioms Po_no_down
#print axioms Pe_no_minus_up
#print axioms Po_no_minus_up
#print axioms even_before_entry
#print axioms odd_before_entry
#print axioms base_exact_strong
#print axioms no_repeat_before_entry
#print axioms exact_transfer
#print axioms all_residual_exact
#print axioms all_residual_preperiod
#print axioms all_residual_period
#print axioms annotate_length
#print axioms C_length
#print axioms orbit_length
#print axioms up_length
#print axioms base_half_mod
#print axioms base_half_all
#print axioms half_shift_transfer
#print axioms all_residual_half
end SwitchingWalk
