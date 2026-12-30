import Mathlib.Tactic
import Mathlib.Data.List.Nodup
namespace SwitchingWalk

abbrev Word := List ℤ

def annotate (h : ℤ) : Word → List (ℤ×ℤ)
  | [] => []
  | x::xs => (h,x)::annotate (h+x) xs

def starts (h : ℤ) (w : Word) : List ℤ := (annotate h w).map Prod.fst

def flipAt (H : List ℤ) (p : ℤ×ℤ) : ℤ :=
  if 0≤p.1 ∧ H.count p.1=1 then -p.2 else p.2

def C (w : Word) : Word := (annotate 0 w).map (flipAt (starts 0 w))

theorem annotate_append (h : ℤ) (p q : Word) :
    annotate h (p++q) = annotate h p ++ annotate (h+p.sum) q := by
  induction p generalizing h with
  | nil => simp [annotate]
  | cons x p ih => simp [annotate,ih,add_assoc]

theorem annotate_shift (h : ℤ) (w : Word) :
    annotate h w=(annotate 0 w).map (fun p => (h+p.1,p.2)) := by
  induction w generalizing h with
  | nil => simp [annotate]
  | cons x w ih =>
    rw [annotate,annotate,List.map_cons,ih (h+x)]
    simp only [zero_add]
    rw [ih x,List.map_map]
    simp [Function.comp_def,add_assoc]

theorem starts_append (h : ℤ) (p q : Word) :
    starts h (p++q)=starts h p++starts (h+p.sum) q := by simp [starts,annotate_append]

theorem starts_shift (h : ℤ) (w : Word) :
    starts h w=(starts 0 w).map (h+·) := by
  rw [starts,annotate_shift,List.map_map]
  simp [starts,List.map_map,Function.comp_def]

theorem count_shift (h z : ℤ) (l : List ℤ) : (l.map (h+·)).count (h+z)=l.count z := by
  induction l with
  | nil => simp
  | cons a l ih => simp [List.count_cons,ih]

theorem annotate_steps (h : ℤ) (l : Word) : (annotate h l).map Prod.snd=l := by
  induction l generalizing h with
  | nil => simp [annotate]
  | cons a l ih => simp [annotate,ih]

theorem prefix_frozen (p q : Word) (hp : ∀ z∈starts 0 p, z<p.sum)
    (hc : ∀ z, 0≤z → z<p.sum → 2≤(starts 0 p).count z) :
    C (p++q)=p++C q := by
  unfold C
  rw [annotate_append,starts_append,zero_add,List.map_append]
  congr 1
  · calc
      _ = (annotate 0 p).map Prod.snd := by
        apply List.map_congr_left
        intro a ha
        have hm : a.1 ∈ starts 0 p := List.mem_map.mpr ⟨a,ha,rfl⟩
        unfold flipAt
        by_cases h : 0≤a.1
        · have hh := hc a.1 h (hp _ hm)
          rw [List.count_append,if_neg (by omega)]
        · rw [if_neg (by omega)]
      _ = p := annotate_steps 0 p
  · rw [annotate_shift p.sum q,List.map_map]
    apply List.map_congr_left
    intro a ha
    simp only [Function.comp_apply,flipAt]
    by_cases hz : 0≤a.1
    · have hsum : 0≤p.sum := by
        by_cases h : p=[]
        · simp [h]
        · obtain ⟨x,xs,rfl⟩ := List.exists_cons_of_ne_nil h
          have hm : (0:ℤ) ∈ starts 0 (x::xs) := by simp [starts,annotate]
          exact (hp _ hm).le
      have hnot : p.sum+a.1 ∉ starts 0 p := fun h => by have := hp _ h; omega
      rw [List.count_append,List.count_eq_zero_of_not_mem hnot,zero_add,starts_shift,count_shift]
      have hnonneg : 0≤p.sum+a.1 := by omega
      simp [hz,hnonneg]
    · by_cases hactual : 0≤p.sum+a.1
      · have hh := hc _ hactual (by omega)
        rw [List.count_append,if_neg (by omega),if_neg (by omega)]
      · rw [if_neg (by omega),if_neg (by omega)]

def Pe : Word := [-1,1,1,-1,-1,1,1,1]
def Po : Word := [-1,-1,1,1,1,-1,1,1]

theorem Pe_data : Pe.sum=2 ∧ starts 0 Pe=[0,-1,0,1,0,-1,0,1] := by decide
theorem Po_data : Po.sum=2 ∧ starts 0 Po=[0,-1,-2,-1,0,1,0,1] := by decide

theorem Pe_freeze (q : Word) : C (Pe++q)=Pe++C q := by
  apply prefix_frozen
  · rw [Pe_data.1,Pe_data.2]
    intro z hz
    simp at hz
    omega
  · rw [Pe_data.1,Pe_data.2]
    intro z h0 h2
    have hh : z=0 ∨ z=1 := by omega
    rcases hh with rfl|rfl <;> decide

theorem Po_freeze (q : Word) : C (Po++q)=Po++C q := by
  apply prefix_frozen
  · rw [Po_data.1,Po_data.2]
    intro z hz
    simp at hz
    omega
  · rw [Po_data.1,Po_data.2]
    intro z h0 h2
    have hh : z=0 ∨ z=1 := by omega
    rcases hh with rfl|rfl <;> decide

def orbit : ℕ → Word → Word
  | 0,w => w
  | n+1,w => C (orbit n w)

theorem orbit_prefix (p : Word) (hp : ∀ q, C (p++q)=p++C q) (n : ℕ) (q : Word) :
    orbit n (p++q)=p++orbit n q := by
  induction n with
  | zero => rfl
  | succ n ih => rw [orbit,orbit,ih,hp]

theorem orbit_Pe (n : ℕ) (q : Word) : orbit n (Pe++q)=Pe++orbit n q :=
  orbit_prefix Pe Pe_freeze n q

theorem orbit_Po (n : ℕ) (q : Word) : orbit n (Po++q)=Po++orbit n q :=
  orbit_prefix Po Po_freeze n q

theorem prefix_orbit_inj (p : Word) (hp : ∀ q, C (p++q)=p++C q) (q : Word) (i j : ℕ) :
    orbit i (p++q)=orbit j (p++q) ↔ orbit i q=orbit j q := by
  rw [orbit_prefix p hp,orbit_prefix p hp]
  simp

def transient (r : ℕ) : ℕ :=
  if r<4 then 0 else if r%8=2 ∨ r%8=3 ∨ r%8=6 ∨ r%8=7 then r-1 else r

def period (r : ℕ) : ℕ :=
  match r%8 with
  | 0 => 1 | 1 => 2 | 2 => 4 | 3 => 6 | 4 => 2 | 5 => 1 | 6 => 6 | _ => 4

theorem transient_recurrence (r : ℕ) (hr : 9≤r) :
    transient r=8+max (transient (r-8)) ((r-7)/2) := by
  by_cases hsmall : r<12
  · interval_cases r <;> decide
  · have hm : (r-8)%8=r%8 := by omega
    unfold transient
    simp only [show ¬ r<4 by omega,show ¬ r-8<4 by omega,if_false,hm]
    by_cases h : r%8=2 ∨ r%8=3 ∨ r%8=6 ∨ r%8=7 <;> simp only [h,if_true,if_false] <;> omega

theorem period_recurrence (r : ℕ) (hr : 8≤r) : period r=period (r-8) := by
  have hm : (r-8)%8=r%8 := by omega
  unfold period
  rw [hm]

def flipLast : Word → Word
  | [] => []
  | [x] => [-x]
  | x::y::ys => x::flipLast (y::ys)

theorem flipLast_append (p q : Word) (hq : q≠[]) :
    flipLast (p++q)=p++flipLast q := by
  induction p with
  | nil => rfl
  | cons x p ih =>
    have hh : p++q≠[] := by simp [hq]
    obtain ⟨a,as,he⟩ := List.exists_cons_of_ne_nil hh
    rw [List.cons_append,he,flipLast,← he,ih,List.cons_append]


def base0 : List Word := [[]]

theorem base0_replay :
  (List.range 1).map (fun k => orbit k (List.replicate 0 1))=base0 ∧
  orbit 1 (List.replicate 0 1)=orbit 0 (List.replicate 0 1) ∧ base0.Nodup := by decide

def base1 : List Word := [[1],[-1]]

theorem base1_replay :
  (List.range 2).map (fun k => orbit k (List.replicate 1 1))=base1 ∧
  orbit 2 (List.replicate 1 1)=orbit 0 (List.replicate 1 1) ∧ base1.Nodup := by decide
theorem base1_halfFlip :
    (base1.drop 1)=((base1.drop 0).take 1).map flipLast := by decide

def base2 : List Word := [[1,1],[-1,-1],[1,-1],[-1,1]]

theorem base2_replay :
  (List.range 4).map (fun k => orbit k (List.replicate 2 1))=base2 ∧
  orbit 4 (List.replicate 2 1)=orbit 0 (List.replicate 2 1) ∧ base2.Nodup := by decide
theorem base2_halfFlip :
    (base2.drop 2)=((base2.drop 0).take 2).map flipLast := by decide

def base3 : List Word := [[1,1,1],[-1,-1,-1],[1,-1,-1],[1,1,-1],[-1,-1,1],[1,-1,1]]

theorem base3_replay :
  (List.range 6).map (fun k => orbit k (List.replicate 3 1))=base3 ∧
  orbit 6 (List.replicate 3 1)=orbit 0 (List.replicate 3 1) ∧ base3.Nodup := by decide
theorem base3_halfFlip :
    (base3.drop 3)=((base3.drop 0).take 3).map flipLast := by decide

def base4 : List Word := [[1,1,1,1],[-1,-1,-1,-1],[1,-1,-1,-1],[1,1,-1,-1],[-1,1,1,-1],[-1,1,1,1]]

theorem base4_replay :
  (List.range 6).map (fun k => orbit k (List.replicate 4 1))=base4 ∧
  orbit 6 (List.replicate 4 1)=orbit 4 (List.replicate 4 1) ∧ base4.Nodup := by decide
theorem base4_halfFlip :
    (base4.drop 5)=((base4.drop 4).take 1).map flipLast := by decide

def base5 : List Word := [[1,1,1,1,1],[-1,-1,-1,-1,-1],[1,-1,-1,-1,-1],[1,1,-1,-1,-1],[1,1,1,-1,-1],[-1,-1,1,1,-1]]

theorem base5_replay :
  (List.range 6).map (fun k => orbit k (List.replicate 5 1))=base5 ∧
  orbit 6 (List.replicate 5 1)=orbit 5 (List.replicate 5 1) ∧ base5.Nodup := by decide

def base6 : List Word := [[1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1],[1,-1,-1,-1,-1,-1],[1,1,-1,-1,-1,-1],[1,1,1,-1,-1,-1],[-1,1,1,1,-1,-1],[-1,1,1,1,1,-1],[-1,1,1,-1,-1,1],[-1,1,1,1,-1,1],[-1,1,1,1,1,1],[-1,1,1,-1,-1,-1]]

theorem base6_replay :
  (List.range 11).map (fun k => orbit k (List.replicate 6 1))=base6 ∧
  orbit 11 (List.replicate 6 1)=orbit 5 (List.replicate 6 1) ∧ base6.Nodup := by decide
theorem base6_halfFlip :
    (base6.drop 8)=((base6.drop 5).take 3).map flipLast := by decide

def base7 : List Word := [[1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1],[1,-1,-1,-1,-1,-1,-1],[1,1,-1,-1,-1,-1,-1],[1,1,1,-1,-1,-1,-1],[1,1,1,1,-1,-1,-1],[-1,-1,1,1,1,-1,-1],[-1,-1,1,1,1,1,-1],[-1,-1,1,1,1,-1,1],[-1,-1,1,1,1,1,1]]

theorem base7_replay :
  (List.range 10).map (fun k => orbit k (List.replicate 7 1))=base7 ∧
  orbit 10 (List.replicate 7 1)=orbit 6 (List.replicate 7 1) ∧ base7.Nodup := by decide
theorem base7_halfFlip :
    (base7.drop 8)=((base7.drop 6).take 2).map flipLast := by decide

def base8 : List Word := [[1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1],[1,-1,-1,-1,-1,-1,-1,-1],[1,1,-1,-1,-1,-1,-1,-1],[1,1,1,-1,-1,-1,-1,-1],[1,1,1,1,-1,-1,-1,-1],[-1,1,1,1,1,-1,-1,-1],[-1,1,1,1,1,1,-1,-1],[-1,1,1,-1,-1,1,1,-1]]

theorem base8_replay :
  (List.range 9).map (fun k => orbit k (List.replicate 8 1))=base8 ∧
  orbit 9 (List.replicate 8 1)=orbit 8 (List.replicate 8 1) ∧ base8.Nodup := by decide
def up (a : ℕ) : Word := List.replicate a 1
def down (b : ℕ) : Word := List.replicate b (-1)

theorem up_sum (a : ℕ) : (up a).sum=(a:ℤ) := by simp [up,List.sum_replicate]
theorem down_sum (b : ℕ) : (down b).sum=-(b:ℤ) := by simp [down,List.sum_replicate]

theorem starts_cons (h x : ℤ) (l : Word) : starts h (x::l)=h::starts (h+x) l := rfl

theorem up_count (h z : ℤ) (a : ℕ) :
    (starts h (up a)).count z=if h≤z ∧ z<h+a then 1 else 0 := by
  induction a generalizing h with
  | zero => simp [up,starts,annotate]
  | succ a ih =>
    rw [up,List.replicate_succ,starts_cons,List.count_cons]
    change (starts (h+1) (up a)).count z+(if (h==z) then 1 else 0) = _
    rw [ih]
    simp only [beq_iff_eq]
    split <;> split <;> split <;> omega

theorem down_count (h z : ℤ) (b : ℕ) :
    (starts h (down b)).count z=if h-(b:ℤ)<z ∧ z≤h then 1 else 0 := by
  induction b generalizing h with
  | zero => simp [down,starts,annotate]
  | succ b ih =>
    rw [down,List.replicate_succ,starts_cons,List.count_cons]
    change (starts (h+(-1)) (down b)).count z+(if (h==z) then 1 else 0) = _
    rw [ih]
    simp only [beq_iff_eq]
    split <;> split <;> split <;> omega

theorem up_annotation (h : ℤ) (a : ℕ) {p : ℤ×ℤ} (hp : p ∈ annotate h (up a)) :
    p.2=1 ∧ h≤p.1 ∧ p.1<h+a := by
  have hc : 0<(starts h (up a)).count p.1 :=
    List.count_pos_iff.mpr (List.mem_map.mpr ⟨p,hp,rfl⟩)
  rw [up_count] at hc
  have hh : h≤p.1 ∧ p.1<h+a := by split at hc <;> omega
  have hmem : p.2 ∈ up a := by rw [← annotate_steps h (up a)]; exact List.mem_map.mpr ⟨p,hp,rfl⟩
  exact ⟨(List.eq_of_mem_replicate hmem),hh⟩

theorem down_annotation (h : ℤ) (b : ℕ) {p : ℤ×ℤ} (hp : p ∈ annotate h (down b)) :
    p.2=-1 ∧ h-(b:ℤ)<p.1 ∧ p.1≤h := by
  have hc : 0<(starts h (down b)).count p.1 :=
    List.count_pos_iff.mpr (List.mem_map.mpr ⟨p,hp,rfl⟩)
  rw [down_count] at hc
  have hh : h-(b:ℤ)<p.1 ∧ p.1≤h := by split at hc <;> omega
  have hmem : p.2 ∈ down b := by rw [← annotate_steps h (down b)]; exact List.mem_map.mpr ⟨p,hp,rfl⟩
  exact ⟨(List.eq_of_mem_replicate hmem),hh⟩

theorem up_to_down (a : ℕ) : C (up a)=down a := by
  unfold C
  calc
    _ = (annotate 0 (up a)).map (fun p => -p.2) := by
      apply List.map_congr_left
      intro p hp
      have hh := up_annotation 0 a hp
      unfold flipAt
      rw [up_count,if_pos hh.2,if_pos ⟨hh.2.1,rfl⟩]
    _ = _ := by
      have hh : (annotate 0 (up a)).map (fun p => -p.2)=((annotate 0 (up a)).map Prod.snd).map Neg.neg := by
        rw [List.map_map]; rfl
      rw [hh,annotate_steps]
      simp [up,down,List.map_replicate]

theorem down_to_up (b : ℕ) : C (down (b+1))=1::down b := by
  unfold C
  rw [down,List.replicate_succ,annotate,List.map_cons]
  have h0 : flipAt (starts 0 (down (b+1))) (0,-1)=1 := by
    unfold flipAt
    change (if 0≤(0:ℤ) ∧ (starts 0 (down (b+1))).count 0=1 then -(-1:ℤ) else -1)=1
    rw [down_count]
    have h : (0:ℤ)-(b+1:ℕ)<0 ∧ (0:ℤ)≤0 := by constructor <;> omega
    rw [if_pos h]
    norm_num
  change flipAt (starts 0 (down (b+1))) (0,-1) ::
    (annotate (-1) (down b)).map (flipAt (starts 0 (down (b+1)))) = _
  rw [h0]
  congr 1
  calc
    _ = (annotate (-1) (down b)).map Prod.snd := by
      apply List.map_congr_left
      intro p hp
      have hh := down_annotation (-1) b hp
      unfold flipAt
      rw [if_neg (by omega)]
    _ = down b := annotate_steps _ _

theorem monotone_run_transition (a b : ℕ) (_ha : 0<a) (hb : a<b+1) :
    C (up a++down (b+1))=up (a+1)++down b := by
  unfold C
  rw [annotate_append,starts_append,up_sum,zero_add,List.map_append]
  have hp : (annotate 0 (up a)).map (flipAt (starts 0 (up a)++starts (a:ℤ) (down (b+1))))=up a := by
    calc
      _ = (annotate 0 (up a)).map Prod.snd := by
        apply List.map_congr_left
        intro p hp
        have hh := up_annotation 0 a hp
        unfold flipAt
        rw [List.count_append,up_count,down_count,if_pos hh.2]
        have h2 : (a:ℤ)-(b+1:ℕ)<p.1 ∧ p.1≤a := by push_cast; omega
        rw [if_pos h2,if_neg (by omega)]
      _ = _ := annotate_steps _ _
  rw [hp]
  rw [down,List.replicate_succ,annotate,List.map_cons]
  have hpeak : flipAt (starts 0 (up a)++starts (a:ℤ) (down (b+1))) ((a:ℤ),-1)=1 := by
    unfold flipAt
    change (if 0≤(a:ℤ) ∧ (starts 0 (up a)++starts (a:ℤ) (down (b+1))).count (a:ℤ)=1 then -(-1:ℤ) else -1)=1
    rw [List.count_append,up_count,down_count]
    have hu : ¬(0≤(a:ℤ) ∧ (a:ℤ)<0+a) := by omega
    have hd : (a:ℤ)-(b+1:ℕ)<a ∧ (a:ℤ)≤a := by push_cast; omega
    rw [if_neg hu,if_pos hd]
    simp
  change up a ++ (flipAt (starts 0 (up a)++starts (a:ℤ) (down (b+1))) ((a:ℤ),-1) ::
    (annotate ((a:ℤ)-1) (down b)).map (flipAt (starts 0 (up a)++starts (a:ℤ) (down (b+1))))) = _
  rw [hpeak]
  have hh : (annotate ((a:ℤ)-1) (down b)).map (flipAt (starts 0 (up a)++starts (a:ℤ) (down (b+1))))=down b := by
    calc
      _ = (annotate ((a:ℤ)-1) (down b)).map Prod.snd := by
        apply List.map_congr_left
        intro p hp
        have hz := down_annotation ((a:ℤ)-1) b hp
        unfold flipAt
        by_cases hn : 0≤p.1
        · rw [List.count_append,up_count,down_count]
          have hu : 0≤p.1 ∧ p.1<0+(a:ℤ) := by omega
          have hd : (a:ℤ)-(b+1:ℕ)<p.1 ∧ p.1≤a := by push_cast; omega
          rw [if_pos hu,if_pos hd,if_neg (by omega)]
        · rw [if_neg (by omega)]
      _ = _ := annotate_steps _ _
  rw [hh]
  change List.replicate a (1:ℤ) ++ 1::down b = List.replicate (a+1) 1 ++ down b
  rw [List.replicate_add,List.append_assoc]
  rfl

theorem orbit_add (m n : ℕ) (w : Word) : orbit (m+n) w=orbit m (orbit n w) := by
  induction m with
  | zero => simp [orbit]
  | succ m ih => rw [show m+1+n=m+n+1 by omega,orbit,orbit,ih]

theorem monotone_orbit (r a : ℕ) (ha : 0<a) (hr : 2*a≤r+1) :
    orbit (a+1) (up r)=up a++down (r-a) := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases hz : a=0
    · subst a
      have hr' : 0<r := by omega
      have h : r-1+1=r := by omega
      rw [show 0+1+1=2 by decide,orbit,orbit,orbit,up_to_down,← h,down_to_up]
      rfl
    · have hh := ih (by omega) (by omega)
      have hr' : r-a-1+1=r-a := by omega
      rw [show a+1+1=(a+1)+1 by omega,orbit,hh,← hr',
        monotone_run_transition a (r-a-1) (by omega) (by omega)]
      rw [show r-a-1=r-(a+1) by omega]

/-- Periodicity propagates from an exact repeated state, without a finite-state assumption. -/
theorem orbit_period (w : Word) (t p : ℕ) (h : orbit (t+p) w=orbit t w) (k : ℕ) :
    orbit (t+p+k) w=orbit (t+k) w := by
  calc
    orbit (t+p+k) w = orbit k (orbit (t+p) w) := by rw [← orbit_add]; congr 1; omega
    _ = orbit k (orbit t w) := by rw [h]
    _ = orbit (t+k) w := by rw [← orbit_add]; congr 1; omega

theorem orbit_reduce (w : Word) (t p : ℕ) (hp : 0<p) (h : orbit (t+p) w=orbit t w)
    (n : ℕ) : orbit (t+n) w=orbit (t+n%p) w := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n<p
    · rw [Nat.mod_eq_of_lt hn]
    · have hlt : n-p<n := by omega
      have h1 := ih (n-p) hlt
      have h2 := orbit_period w t p h (n-p)
      have h3 : t+p+(n-p)=t+n := by omega
      rw [h3] at h2
      rw [h2,h1]
      have hmod : (n-p)%p=n%p := by
        calc
          (n-p)%p = ((n-p)+p)%p := by rw [Nat.add_mod, Nat.mod_self,add_zero,Nat.mod_mod]
          _ = n%p := by rw [Nat.sub_add_cancel (by omega)]
      rw [hmod]

theorem orbit_nodup_inj (w : Word) (N : ℕ)
    (hn : ((List.range N).map (fun k => orbit k w)).Nodup)
    (i j : ℕ) (hi : i<N) (hj : j<N) (he : orbit i w=orbit j w) : i=j := by
  exact List.inj_on_of_nodup_map hn (List.mem_range.mpr hi) (List.mem_range.mpr hj) he

theorem certified_preperiod (w : Word) (t p : ℕ) (hp : 0<p)
    (hreturn : orbit (t+p) w=orbit t w)
    (hn : ((List.range (t+p)).map (fun k => orbit k w)).Nodup) :
    ∀ (i j : ℕ), i < j → orbit i w = orbit j w → t ≤ i := by
  intro i j hij he
  by_contra hi
  have hi' : i<t := by omega
  by_cases hj : j<t+p
  · have hh := orbit_nodup_inj w (t+p) hn i j (by omega) hj he
    omega
  · have hred := orbit_reduce w t p hp hreturn (j-t)
    rw [show t+(j-t)=j by omega] at hred
    have hlt : t+(j-t)%p<t+p := by have := Nat.mod_lt (j-t) hp; omega
    have hh := orbit_nodup_inj w (t+p) hn i (t+(j-t)%p) (by omega) hlt (he.trans hred)
    omega

theorem certified_period (w : Word) (t p : ℕ) (_hp : 0<p)
    (_hreturn : orbit (t+p) w=orbit t w)
    (hn : ((List.range (t+p)).map (fun k => orbit k w)).Nodup) :
    ∀ q, 0<q → orbit (t+q) w=orbit t w → p≤q := by
  intro q hq he
  by_contra h
  have hh := orbit_nodup_inj w (t+p) hn t (t+q) (by omega) (by omega) he.symm
  omega

theorem base_exact (r : ℕ) (hr : r≤8) :
    let t := transient r
    let p := period r
    0<p ∧ orbit (t+p) (up r)=orbit t (up r) ∧
    (∀ (i j : ℕ), i < j → orbit i (up r) = orbit j (up r) → t ≤ i) ∧
    (∀ (q : ℕ), 0 < q → orbit (t+q) (up r) = orbit t (up r) → p ≤ q) := by
  dsimp
  have hp : 0<period r := by interval_cases r <;> decide
  have hret : orbit (transient r+period r) (up r)=orbit (transient r) (up r) := by
    interval_cases r <;> decide
  have hn : ((List.range (transient r+period r)).map (fun k => orbit k (up r))).Nodup := by
    interval_cases r <;> decide
  exact ⟨hp,hret,certified_preperiod _ _ _ hp hret hn,certified_period _ _ _ hp hret hn⟩

#print axioms annotate_append
#print axioms annotate_shift
#print axioms starts_append
#print axioms starts_shift
#print axioms count_shift
#print axioms annotate_steps
#print axioms prefix_frozen
#print axioms Pe_data
#print axioms Po_data
#print axioms Pe_freeze
#print axioms Po_freeze
#print axioms orbit_prefix
#print axioms orbit_Pe
#print axioms orbit_Po
#print axioms prefix_orbit_inj
#print axioms transient_recurrence
#print axioms period_recurrence
#print axioms flipLast_append
#print axioms base0_replay
#print axioms base1_replay
#print axioms base1_halfFlip
#print axioms base2_replay
#print axioms base2_halfFlip
#print axioms base3_replay
#print axioms base3_halfFlip
#print axioms base4_replay
#print axioms base4_halfFlip
#print axioms base5_replay
#print axioms base6_replay
#print axioms base6_halfFlip
#print axioms base7_replay
#print axioms base7_halfFlip
#print axioms base8_replay
#print axioms up_sum
#print axioms down_sum
#print axioms starts_cons
#print axioms up_count
#print axioms down_count
#print axioms up_annotation
#print axioms down_annotation
#print axioms up_to_down
#print axioms down_to_up
#print axioms monotone_run_transition
#print axioms orbit_add
#print axioms monotone_orbit
#print axioms orbit_period
#print axioms orbit_reduce
#print axioms orbit_nodup_inj
#print axioms certified_preperiod
#print axioms certified_period
#print axioms base_exact
end SwitchingWalk
