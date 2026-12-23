import Pattern
import SharpBound

/-! The special digit, mixed-pair and ordinary-pair methods are those
of Lewis.Fibers and SharpBound, here with two copies of the same pattern. -/
namespace Twin
open Finset Lewis
noncomputable section
set_option maxHeartbeats 1000000
irreducible_def ordN (p : J → ℕ) := 198 * ∏ j, (p j - 1)
abbrev Block (p : J → ℕ) := ZMod (ordN p) × V p

def project (p : J → ℕ) : Block p →+ ZMod 198 :=
  (ZMod.castHom (show 198 ∣ ordN p by rw [ordN]; exact dvd_mul_right _ _) (ZMod 198)).toAddMonoidHom.comp
    (AddMonoidHom.fst _ _)

theorem read (p : J → ℕ) (z : Block p) (l : ℤ) (hz : project p z = l) :
    ∃ m : ℤ, z.1 = ((l+198*m : ℤ) : ZMod (ordN p)) := by
  obtain ⟨a,ha⟩ := ZMod.intCast_surjective z.1
  change ZMod.castHom (show 198 ∣ ordN p by rw [ordN]; exact dvd_mul_right _ _) (ZMod 198) z.1 = _ at hz
  rw [← ha,map_intCast] at hz
  obtain ⟨m,hm⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp hz.symm
  norm_num at hm
  exact ⟨m, by rw [← ha,show l+198*m = a by omega]⟩

theorem write (p : J → ℕ) (pos : ∀ j, 0 < p j) (l m t : ℤ)
    (h : R (base p) ∣ m - t) :
    ((l+198*t : ℤ) : ZMod (ordN p)) = ((l+198*m : ℤ) : ZMod (ordN p)) := by
  apply (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mpr
  have hn : (ordN p : ℤ) = 198*R (base p) := by
    rw [ordN]; unfold R base
    push_cast
    congr 1
    refine prod_congr rfl ?_
    intro j _
    rw [Nat.cast_sub (pos j),Nat.cast_one]
  rw [hn, show l+198*m-(l+198*t) = 198*(m-t) by ring]
  exact mul_dvd_mul_left _ h


def dir (i : Ix) : I := ⟨i.val,by omega⟩

def pt (e : ZMod 2) (p : J → ℕ) (i : Ix) (y : J → ℤ) : Block p :=
  (↑(lab e i + 198*hor (base p) y), high p (dir i) y)
def normal (e : ZMod 2) (p : J → ℕ) (H : ℤ) (i : Ix) : Finset (Block p) :=
  (Fintype.piFinset (fun _ => Icc (-H) H)).image (pt e p i)
def extra (e : ZMod 2) (p : J → ℕ) (a : W p) : Block p :=
  (↑(sp e + 198*hor (base p) (fun j => (a j).1)),fun j => (a j).2)
def bonus (e : ZMod 2) (p : J → ℕ) (S : ArrayS p) : Finset (Block p) :=
  (Fintype.piFinset S).image (extra e p)

theorem color (p : J → ℕ) (a b : ℤ) (f : V p) :
    project p (↑(a + 198*b),f) = ↑a := by
  change ZMod.castHom (show 198 ∣ ordN p by rw [ordN]; exact dvd_mul_right _ _)
    (ZMod 198) ((↑(a+198*b): ZMod (ordN p))) = _
  rw [map_intCast]
  push_cast
  rw [show (198:ZMod 198) = 0 by decide,zero_mul,add_zero]

variable (e : ZMod 2)
theorem memY (p : J → ℕ) (H : ℤ) (i : Ix) (y : J → ℤ) (h : ∀ j, |y j| ≤ H) :
    pt e p i y ∈ normal e p H i :=
  mem_image_of_mem _ (Fintype.mem_piFinset.mpr (fun j => mem_Icc.mpr (abs_le.mp (h j))))

theorem memB (p : J → ℕ) (S : ArrayS p) (a : W p) (h : ∀ j, a j ∈ S j) :
    extra e p a ∈ bonus e p S :=
  mem_image_of_mem _ (Fintype.mem_piFinset.mpr h)

theorem reflected (p : J → ℕ) (H : ℤ) (i : Ix) :
    ∃ u : Block p, project p u = 2*(lab e i : ZMod 198) ∧
      ∀ a ∈ normal e p H i, u-a ∈ normal e p H i := by
  refine ⟨(↑(2*lab e i+198*(0:ℤ)),0),by rw [color];push_cast;rfl,?_⟩
  intro x hx
  obtain ⟨y,h,rfl⟩ := mem_image.mp hx
  have g := memY e p H i (fun j => -y j) (fun j => by
    rw [abs_neg]; exact abs_le.mpr (mem_Icc.mp (Fintype.mem_piFinset.mp h j)))
  suffices ((↑(2*lab e i+198*(0:ℤ)):ZMod (ordN p)),(0 : V p))-pt e p i y =
      pt e p i (fun j => -y j) by rwa [this]
  apply Prod.ext
  · have hu : hor (base p) (fun j => -y j) = -hor (base p) y := by
      simp [hor]
    simp [pt,hu]
    ring
  · funext j
    simp [pt,high]
private theorem sharpNodeCoprime (i k : I) (h : i ≠ k) (j : J)
    (p : ℕ) (hp : Nat.Prime p) (hl : 2000000000 < p) :
    IsCoprime (node i j - node k j) (p : ℤ) := by
  rw [Int.isCoprime_iff_nat_coprime, Int.natAbs_natCast]
  apply Nat.coprime_comm.mpr
  apply hp.coprime_iff_not_dvd.mpr
  intro hd
  have he := Nat.le_of_dvd (Int.natAbs_pos.mpr (sub_ne_zero.mpr (nodes i k j h).1)) hd
  have hi := abs_le.mp (nodeBound i j)
  have hk := abs_le.mp (nodeBound k j)
  omega

private theorem sharpDigit (L x : ℕ) (hx : 10^25 ≤ x) (hL : x ≤ L) (p : J → ℕ)
    (hp : ∀ j, Nat.Prime (p j) ∧ L < p j ∧ p j ≤ L+x)
    (H : ℤ) (hh : (L : ℤ) + 10^11*(x : ℤ) ≤ 2*H)
    (i k : I) (h : i ≠ k) (j : J) (s : ℤ) (z : ZMod (p (nextJ j))) :
    ∃ a b e : ℤ, |a| ≤ H ∧ |b| ≤ H ∧ s = a + b + ((p j : ℤ)-1)*e ∧
      ((node i j*a + node k j*b : ℤ) : ZMod (p (nextJ j))) = z := by
  obtain ⟨hz,hl,hu⟩ := hp (nextJ j)
  obtain ⟨_,hl',hu'⟩ := hp j
  obtain ⟨hne,hd⟩ := nodes i k j h
  have hc := sharpNodeCoprime i k h j _ hz (by omega)
  have hs : ((p j : ℤ)-1) + 10000000000 * |(p (nextJ j) : ℤ)-((p j : ℤ)-1)| + 10 ≤ 2*H := by
    rw [abs_eq_max_neg]
    omega
  obtain ⟨z,rfl⟩ := ZMod.intCast_surjective z
  obtain ⟨a,b,ha,hb,h₁,h₂⟩ := pairDigit (p (nextJ j)) ((p j : ℤ)-1)
    (node i j) (node k j) H (by omega) (by omega)
    (nodeBound i j) (nodeBound k j) hne hd hc hs s z
  obtain ⟨u,hu⟩ := Int.dvd_iff_emod_eq_zero.mpr h₁
  refine ⟨a,b,-u,ha,hb,?_,?_⟩
  · linear_combination -hu
  · apply (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mpr
    rw [← neg_sub]
    exact dvd_neg.mpr (Int.dvd_iff_emod_eq_zero.mpr h₂)

private theorem sharpOrdinary (L x : ℕ) (hx : 10^25 ≤ x) (hL : x ≤ L) (p : J → ℕ)
    (hp : ∀ j, Nat.Prime (p j) ∧ L < p j ∧ p j ≤ L+x)
    (H : ℤ) (hh : (L : ℤ) + 10^11*(x : ℤ) ≤ 2*H)
    (i k : I) (h : i ≠ k) (m : ℤ) (z : V p) :
    ∃ a b : J → ℤ, (∀ j, |a j| ≤ H) ∧ (∀ j, |b j| ≤ H) ∧
      R (base p) ∣ m - (hor (base p) a + hor (base p) b) ∧
      high p i a + high p k b = z := by
  choose A B E hsol using fun j s => sharpDigit L x hx hL p hp H hh i k h j s (z (nextJ j))
  obtain ⟨e,he⟩ := closeCycle 0 (fun j u => E j (inc m j u)) (E 0 m) (by intro; rfl)
  let s := fun j => inc m j (e (prev j))
  let a := fun j => A j (s j)
  let b := fun j => B j (s j)
  refine ⟨a,b,fun j => (hsol j _).1,fun j => (hsol j _).2.1,?_,?_⟩
  · have ht := telescope (base p) (fun j => a j + b j) e m (by
      intro j
      rw [he j]
      exact (hsol j (s j)).2.2.1)
    simpa only [hor,mul_add,sum_add_distrib] using ht
  · funext j
    obtain ⟨l,rfl⟩ : ∃ l, j = nextJ l := ⟨prev j,(np j).symm⟩
    simp only [Pi.add_apply,high,pn]
    rw [← Int.cast_add]
    exact (hsol l (s l)).2.2.2

theorem build (L x : ℕ) (hx : 10^25 ≤ x) (hL : x ≤ L) (hsq : L+x ≤ x^2)
    (p : J → ℕ)
    (hp : ∀ j, Nat.Prime (p j) ∧ L < p j ∧ p j ≤ L+x) :
    ∃ S : Finset (Block p), S.card ≤ 16 * (L + 10^12*x)^19 ∧
      (∀ a ∈ S, -a ∈ S) ∧ (∀ a ∈ S, par (project p a)=e) ∧ ∀ z : Block p, par (project p z)=0 → ∃ a ∈ S, ∃ b ∈ S, a+b=z := by
  let M := L + 10^12*x
  let H := (L : ℤ)/2 + 10^11*(x : ℤ)
  have hh : (L : ℤ) + 10^11*(x : ℤ) ≤ 2*H := by unfold H; omega
  have hr (j : J) : 10 ≤ base p j := by have := (hp j).2.1; unfold base; omega
  have pos (j : J) : 0 < p j := (hp j).1.pos
  have hH (j : J) : base p j + 8 ≤ 2*H := by have := (hp j).2.2; unfold base; omega
  have axes (j : J) : ∃ T : Finset (ℤ × ZMod (p j)), T.card ≤ M ∧
      (∀ z : ZMod (p j), ∃ a : ℤ, (0 ≤ a ∧ a < base p j) ∧ (a,z) ∈ T) ∧
      (∀ u : ℤ, ∀ z : ZMod (p j), ∃ a ∈ T, ∃ b ∈ T,
        (a.1-b.1-u) % base p j = 0 ∧ a.2-b.2 = z) := by
    let : Fact (Nat.Prime (p j)) := ⟨(hp j).1⟩
    have hlo := (hp j).2.1
    have hhi := (hp j).2.2
    have hj : p j ≤ x^2 := hhi.trans hsq
    obtain ⟨f,T,hT,h0,hm,hs,hd⟩ := special (p j) x (by omega) hj
    refine ⟨T, by unfold M; omega, ?_,hd⟩
    intro z
    by_cases hz : z = 0
    · subst z; exact ⟨0,⟨le_rfl,by have := hr j; omega⟩,h0⟩
    obtain ⟨a,ha,ha',rfl⟩ := hs z hz
    exact ⟨a,⟨ha,ha'⟩,hm a ha ha'⟩
  choose T hT using axes
  refine Twin.assemble e (project p) (bonus e p T) (normal e p H) (M^19) ?_ ?_ ?_ ?_ ?_ ?_ ?_ (reflected e p H)
  · apply card_image_le.trans
    rw [Fintype.card_piFinset]
    simpa only [card_univ,Fintype.card_fin,J] using
      prod_le_pow_card univ (fun j => (T j).card) M (fun j _ => (hT j).1)
  · intro i
    apply card_image_le.trans
    rw [Fintype.card_piFinset]
    have hb : ∀ _j ∈ (univ : Finset J), (Icc (-H) H).card ≤ M := by
      intro j _
      unfold H M
      rw [Int.card_Icc]
      omega
    simpa only [card_univ,Fintype.card_fin,J] using
      prod_le_pow_card univ (fun _ : J => (Icc (-H) H).card) M hb
  · intro x hx
    obtain ⟨y,_,rfl⟩ := mem_image.mp hx
    unfold extra
    rw [color,sp_par]
  · intro i x hx
    obtain ⟨y,_,rfl⟩ := mem_image.mp hx
    unfold pt
    rw [color,lab_par]
  · intro z hz
    obtain ⟨m,hm⟩ := read p z 0 (by simpa using hz)
    obtain ⟨a,b,ha,hb,h,h'⟩ := same p T (fun j => (hT j).2.2) m z.2
    refine ⟨_,memB e p T a ha,_,memB e p T b hb,Prod.ext ?_ (funext h')⟩
    simp only [extra,Prod.fst_sub,hm,← Int.cast_sub]
    refine Eq.trans ?_ (write p pos 0 _ _ h)
    congr 1
    ring
  · intro i z hz
    obtain ⟨m,hm⟩ := read p z (sp e+lab e i) (by simpa using hz)
    obtain ⟨a,b,ha,hb,h,h'⟩ := mixed p H hr hH T (fun j => (hT j).2.1)
      (node (dir i)) (nodeBreak (dir i)) m z.2
    refine ⟨_,memB e p T a ha,_,memY e p H i b hb,Prod.ext ?_ (funext h')⟩
    simp only [extra,pt,Prod.fst_add,hm,← Int.cast_add]
    refine Eq.trans ?_ (write p pos (sp e+lab e i) _ _ h)
    congr 1
    ring
  · intro i k hik z hz
    obtain ⟨m,hm⟩ := read p z (lab e i+lab e k) (by simpa using hz)
    obtain ⟨a,b,ha,hb,h,h'⟩ := sharpOrdinary L x hx hL p hp H hh (dir i) (dir k) (fun eq => hik (Fin.ext (congrArg (fun j : I => j.val) eq))) m z.2
    refine ⟨_,memY e p H i a ha,_,memY e p H k b hb,Prod.ext ?_ h'⟩
    simp only [pt,Prod.fst_add,hm,← Int.cast_add]
    refine Eq.trans ?_ (write p pos (lab e i+lab e k) _ _ h)
    congr 1
    ring

#print axioms build
end
end Twin
