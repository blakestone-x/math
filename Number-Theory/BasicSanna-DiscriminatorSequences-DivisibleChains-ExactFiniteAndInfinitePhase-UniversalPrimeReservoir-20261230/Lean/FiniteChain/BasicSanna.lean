import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Factorization.PrimePow
import Mathlib.Data.Nat.Factorization.LCM
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic

namespace BasicSanna

def gap (a : ℕ→ℤ) (i j : ℕ) : ℕ := (a j-a i).natAbs

def good (a : ℕ→ℤ) (n d : ℕ) : Prop :=
  ∀ i j, i<j → j≤n → ¬d∣gap a i j

def disc (a : ℕ→ℤ) (n d : ℕ) : Prop :=
  0<d ∧ good a n d ∧ ∀ m,0<m → m<d → ¬good a n m

theorem dvd_gap_iff (a : ℕ→ℤ) (i j d : ℕ) :
    d∣gap a i j ↔ (d:ℤ)∣a j-a i := by
  unfold gap
  simpa using (Int.natAbs_dvd_natAbs (a:=(d:ℤ)) (b:=a j-a i))

theorem dvd_gap_iff_cast (a : ℕ→ℤ) (i j d : ℕ) :
    d∣gap a i j ↔ (a i:ZMod d)=(a j:ZMod d) := by
  rw [dvd_gap_iff,ZMod.intCast_eq_intCast_iff_dvd_sub]

theorem good_mono_mod {a : ℕ→ℤ} {n d e : ℕ} (h : good a n d) (hd : d∣e) :
    good a n e := by
  intro i j hij hj he
  exact h i j hij hj (hd.trans he)

theorem good_mono_prefix {a : ℕ→ℤ} {n m d : ℕ} (h : good a n d) (hm : m≤n) :
    good a m d := fun i j hij hj=>h i j hij (hj.trans hm)

theorem failure_new_pair {a : ℕ→ℤ} {n d m : ℕ}
    (hg : good a n d) (hd : d∣m) (hf : ¬good a (n+1) m) :
    ∃ i≤n, m∣gap a i (n+1) := by
  classical
  by_contra! h
  apply hf
  intro i j hij hj hj'
  by_cases he : j=n+1
  · subst j
    exact h i (by omega) hj'
  · exact hg i j hij (by omega) (hd.trans hj')

theorem new_endpoint_unique {a : ℕ→ℤ} {n d i j : ℕ}
    (hg : good a n d) (hi : i≤n) (hj : j≤n)
    (h1 : d∣gap a i (n+1)) (h2 : d∣gap a j (n+1)) : i=j := by
  rw [dvd_gap_iff_cast] at h1 h2
  have hh := h1.trans h2.symm
  rcases lt_trichotomy i j with hij|hij|hij
  · exact (hg i j hij hj ((dvd_gap_iff_cast a i j d).2 hh)).elim
  · exact hij
  · exact (hg j i hij hi ((dvd_gap_iff_cast a j i d).2 hh.symm)).elim

-- A jump has one common old endpoint witnessing all smaller multiples
-- of the old modulus; its difference is not divisible by the new one.
theorem jump_witness {a : ℕ→ℤ} {n d e : ℕ}
    (hd : disc a n d) (he : disc a (n+1) e) (hlt : d<e) :
    ∃ i≤n, (∀ m,0<m→d∣m→m<e→m∣gap a i (n+1)) ∧ ¬e∣gap a i (n+1) := by
  obtain ⟨i,hi,hi'⟩ := failure_new_pair hd.2.1 (dvd_refl d) (he.2.2 d hd.1 hlt)
  refine ⟨i,hi,?_,he.2.1 i (n+1) (by omega) (le_refl _)⟩
  intro m hm hdm hme
  obtain ⟨j,hj,hj'⟩ := failure_new_pair hd.2.1 hdm (he.2.2 m hm hme)
  have h := new_endpoint_unique hd.2.1 hi hj hi' (hdm.trans hj')
  rwa [h]

-- A positive integer greater than one which is not a prime power has
-- every maximal prime-power factor strictly smaller than itself.
theorem proper_prime_power_of_not_power {q p : ℕ} (hq : 1<q) (hp : p.Prime)
    (h : ¬∃ r e : ℕ, r.Prime ∧ 0<e ∧ q=r^e) (hpos : 0<q.factorization p) :
    p^q.factorization p<q := by
  have hd : p^q.factorization p∣q := Nat.ordProj_dvd q p
  have hle := Nat.le_of_dvd (by omega : 0<q) hd
  by_contra! he
  have hh : q=p^q.factorization p := le_antisymm he hle
  exact h ⟨p,q.factorization p,hp,hpos,hh⟩

theorem jump_prime_power_necessary {a : ℕ→ℤ} {n d e : ℕ}
    (hd : disc a n d) (he : disc a (n+1) e) (hlt : d<e) (hde : d∣e) :
    ∃ p k : ℕ, p.Prime ∧ 0<k ∧ e=d*p^k := by
  obtain ⟨u,hu⟩ := hde
  have hu1 : 1<u := by
    by_contra! h
    have h' := Nat.mul_le_mul_left d h
    omega
  obtain ⟨i,hi,hw,hn⟩ := jump_witness hd he hlt
  by_contra! h
  have hnot : ¬∃ p k : ℕ, p.Prime ∧ 0<k ∧ u=p^k := by
    rintro ⟨p,k,hp,hk,rfl⟩
    exact h p k hp hk hu
  have hdvd : d∣gap a i (n+1) := hw d hd.1 (dvd_refl _) hlt
  obtain ⟨v,hv⟩ := hdvd
  have hv0 : v≠0 := by
    intro hz
    rw [hz,mul_zero] at hv
    exact hn (hv ▸ dvd_zero e)
  have huv : u∣v := (Nat.factorization_prime_le_iff_dvd (by omega : u≠0) hv0).1 (by
    intro p hp
    by_cases hp0 : u.factorization p=0
    · simp [hp0]
    have hp1 : p^u.factorization p<u := proper_prime_power_of_not_power hu1 hp hnot (Nat.pos_of_ne_zero hp0)
    let m := d*p^u.factorization p
    have hm : 0<m := Nat.mul_pos hd.1 (Nat.pow_pos hp.pos)
    have hmd : d∣m := dvd_mul_right _ _
    have hme : m<e := by rw [hu]; exact Nat.mul_lt_mul_of_pos_left hp1 hd.1
    have hmdiv := hw m hm hmd hme
    rw [hv] at hmdiv
    have hpower : p^u.factorization p∣v := Nat.dvd_of_mul_dvd_mul_left hd.1 hmdiv
    exact (hp.pow_dvd_iff_le_factorization hv0).1 hpower)
  exact hn (by rw [hu,hv]; exact Nat.mul_dvd_mul_left d huv)

-- A witness increment has p-valuation E−1 and maximal other valuations
-- from a common finite reservoir L.  The source uses an LCM; factorial
-- is a harmless larger finite reservoir with the same needed property.
def increment (L p E : ℕ) : ℕ := (L/p^L.factorization p)*p^(E-1)

theorem increment_pos {L p E : ℕ} (hL : 0<L) (hp : p.Prime) :
    0 < increment L p E := Nat.mul_pos (Nat.ordCompl_pos p (by omega)) (Nat.pow_pos hp.pos)

theorem increment_factorization {L p E q : ℕ} (hL : 0<L) (hp : p.Prime) :
    (increment L p E).factorization q =
      if q=p then E-1 else L.factorization q := by
  unfold increment
  rw [Nat.factorization_mul (ne_of_gt (Nat.ordCompl_pos p (by omega))) (pow_ne_zero _ hp.ne_zero),
    Nat.factorization_ordCompl,hp.factorization_pow,Finsupp.add_apply]
  by_cases hq : q=p
  · subst q
    simp
  · simp [hq]

theorem factorization_jump {d e p k : ℕ} (hd : 0<d) (hp : p.Prime) (he : e=d*p^k) (q : ℕ) :
    e.factorization q=d.factorization q+(if q=p then k else 0) := by
  rw [he,Nat.factorization_mul (by omega) (pow_ne_zero _ hp.ne_zero),hp.factorization_pow,Finsupp.add_apply]
  by_cases hq : q=p
  · subst q; simp
  · simp [hq]

theorem increment_old_and_new {L d e p k : ℕ}
    (hL : 0<L) (hd : 0<d) (he : 0<e) (hp : p.Prime) (hk : 0<k)
    (hjump : e=d*p^k) (hreserv : e∣L) :
    d∣increment L p (e.factorization p) ∧ ¬e∣increment L p (e.factorization p) := by
  have hb := increment_pos (E:=e.factorization p) hL hp
  have hfac := (Nat.factorization_le_iff_dvd (by omega : e≠0) (by omega : L≠0)).2 hreserv
  have hE := factorization_jump hd hp hjump p
  simp only [ite_true] at hE
  constructor
  · apply (Nat.factorization_le_iff_dvd (by omega : d≠0) (by omega : increment L p (e.factorization p)≠0)).1
    intro q
    rw [increment_factorization hL hp]
    by_cases hq : q=p
    · subst q
      simp only [ite_true]
      omega
    · rw [if_neg hq]
      have hh := factorization_jump hd hp hjump q
      rw [if_neg hq,add_zero] at hh
      exact hh ▸ hfac q
  · intro h
    have h' := (Nat.factorization_le_iff_dvd (by omega : e≠0) (by omega : increment L p (e.factorization p)≠0)).2 h p
    rw [increment_factorization hL hp,if_pos rfl] at h'
    omega

def append (a : ℕ→ℤ) (n : ℕ) (x : ℤ) (k : ℕ) : ℤ :=
  if k=n+1 then x else a k

theorem append_old (a : ℕ→ℤ) (n k : ℕ) (x : ℤ) (hk : k≤n) :
    append a n x k=a k := by simp [append,show k≠n+1 by omega]

theorem append_new (a : ℕ→ℤ) (n : ℕ) (x : ℤ) : append a n x (n+1)=x := by simp [append]

theorem append_gap_old (a : ℕ→ℤ) (n i j : ℕ) (x : ℤ) (hi : i≤n) (hj : j≤n) :
    gap (append a n x) i j=gap a i j := by rw [gap,append_old _ _ _ _ hi,append_old _ _ _ _ hj]; rfl

theorem append_good_old (a : ℕ→ℤ) (n k d : ℕ) (x : ℤ) (hk : k≤n) :
    good (append a n x) k d ↔ good a k d := by
  unfold good
  constructor <;> intro h i j hij hj <;> first
    | rw [←append_gap_old a n i j x (by omega) (by omega)]; exact h i j hij hj
    | rw [append_gap_old a n i j x (by omega) (by omega)]; exact h i j hij hj

theorem append_disc_old (a : ℕ→ℤ) (n k d : ℕ) (x : ℤ) (hk : k≤n) :
    disc (append a n x) k d ↔ disc a k d := by
  unfold disc
  simp_rw [append_good_old a n k _ x hk]

def increasing (a : ℕ→ℤ) (n : ℕ) : Prop := ∀ i j,i<j→j≤n→a i<a j

theorem append_increasing {a : ℕ→ℤ} {n : ℕ} {x : ℤ}
    (ha : increasing a n) (hx : a n<x) : increasing (append a n x) (n+1) := by
  intro i j hij hj
  by_cases he : j=n+1
  · subst j
    rw [append_new,append_old _ _ _ _ (by omega)]
    by_cases hi : i=n
    · rwa [hi]
    · exact (ha i n (by omega) (le_refl _)).trans hx
  · rw [append_old _ _ _ _ (by omega),append_old _ _ _ _ (by omega)]
    exact ha i j hij (by omega)

-- Plateau: choose an unused residue and a positive displacement to it.
theorem plateau_extension (a : ℕ→ℤ) (n d : ℕ) (hd : n+1<d) (hg : good a n d) :
    ∃ x : ℤ, a n<x ∧ good (append a n x) (n+1) d := by
  classical
  letI : NeZero d := ⟨by omega⟩
  let S : Finset (ZMod d) := (Finset.range (n+1)).image (fun i => (a i:ZMod d))
  have hcard : S.card<(Finset.univ : Finset (ZMod d)).card := by
    have hh := Finset.card_image_le (s:=Finset.range (n+1)) (f:=fun i=>(a i:ZMod d))
    rw [Finset.card_range] at hh
    rw [Finset.card_univ,ZMod.card]
    exact hh.trans_lt hd
  obtain ⟨z,_,hz⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
  let x : ℤ := a n+d+(z-(a n:ZMod d)).val
  have hcast : (x:ZMod d)=z := by
    unfold x
    push_cast
    rw [ZMod.natCast_self,add_zero,ZMod.natCast_zmod_val,add_sub_cancel]
  refine ⟨x,by dsimp [x]; omega,?_⟩
  intro i j hij hj hdiv
  by_cases he : j=n+1
  · subst j
    rw [dvd_gap_iff_cast,append_new,append_old _ _ _ _ (by omega),hcast] at hdiv
    apply hz
    exact Finset.mem_image.mpr ⟨i,Finset.mem_range.mpr (by omega),hdiv⟩
  · rw [append_gap_old _ _ _ _ _ (by omega) (by omega)] at hdiv
    exact hg i j hij (by omega) hdiv

-- A strict divisible jump is realized by adding the designated increment
-- to the most recent term.  Old residues remain distinct; the new term
-- shares exactly the old residue of the previous last term.
theorem strict_extension (a : ℕ→ℤ) (n d e b : ℕ)
    (hg : good a n d) (hde : d∣e) (hdb : d∣b) (heb : ¬e∣b) :
    good (append a n (a n+b)) (n+1) e := by
  intro i j hij hj hdiv
  by_cases he : j=n+1
  · subst j
    rw [dvd_gap_iff_cast,append_new,append_old _ _ _ _ (by omega)] at hdiv
    by_cases hin : i=n
    · subst i
      have hb0 : (↑b:ZMod e)=0 := by
        push_cast at hdiv
        exact add_left_cancel (hdiv.symm.trans (add_zero _).symm)
      exact heb (ZMod.natCast_eq_zero_iff b e |>.1 hb0)
    · have h' : d∣gap (append a n (a n+b)) i (n+1) :=
        hde.trans ((dvd_gap_iff_cast _ _ _ _).2 (by rw [append_new,append_old _ _ _ _ (by omega)]; exact hdiv))
      rw [dvd_gap_iff_cast,append_new,append_old _ _ _ _ (by omega)] at h'
      push_cast at h'
      rw [(ZMod.natCast_eq_zero_iff b d).2 hdb,add_zero] at h'
      exact hg i n (by omega) (le_refl _) ((dvd_gap_iff_cast a i n d).2 h')
  · rw [append_gap_old _ _ _ _ _ (by omega) (by omega)] at hdiv
    exact hg i j hij (by omega) (hde.trans hdiv)

def cert (a : ℕ→ℤ) (n d L : ℕ) : Prop :=
  ∀ p, p.Prime → 0<d.factorization p →
    ∃ i j, i<j ∧ j≤n ∧ gap a i j≠0 ∧
      (gap a i j).factorization p=d.factorization p-1 ∧
      ∀ q, q≠p → L.factorization q≤(gap a i j).factorization q

theorem cert_minimal {a : ℕ→ℤ} {n d L : ℕ}
    (hd : 0<d) (hL : 0<L) (hg : good a n d) (hcert : cert a n d L)
    (hreserv : ∀ m,0<m→m<d→m∣L) : disc a n d := by
  refine ⟨hd,hg,?_⟩
  intro m hm hmd hgood
  have hmnot : ¬d∣m := fun h=>not_le_of_gt hmd (Nat.le_of_dvd hm h)
  have hdef : ∃ p, p.Prime ∧ m.factorization p<d.factorization p := by
    by_contra! h
    exact hmnot ((Nat.factorization_prime_le_iff_dvd (by omega : d≠0) (by omega : m≠0)).1 h)
  obtain ⟨p,hp,hpdef⟩ := hdef
  obtain ⟨i,j,hij,hj,hgap,hpval,hrest⟩ := hcert p hp (by omega)
  apply hgood i j hij hj
  apply (Nat.factorization_le_iff_dvd (by omega : m≠0) hgap).1
  intro q
  by_cases hq : q=p
  · subst q
    rw [hpval]
    omega
  · exact ((Nat.factorization_le_iff_dvd (by omega : m≠0) (by omega : L≠0)).2 (hreserv m hm hmd) q).trans (hrest q hq)

theorem cert_append_plateau (a : ℕ→ℤ) (n d L : ℕ) (x : ℤ)
    (h : cert a n d L) : cert (append a n x) (n+1) d L := by
  intro p hp hp'
  obtain ⟨i,j,hij,hj,hgap,hval,hrest⟩ := h p hp hp'
  refine ⟨i,j,hij,by omega,?_⟩
  rw [append_gap_old _ _ _ _ _ (by omega) hj]
  exact ⟨hgap,hval,hrest⟩

theorem cert_append_jump (a : ℕ→ℤ) (n d e L p k : ℕ)
    (hd : 0<d) (hL : 0<L) (hp : p.Prime) (hjump : e=d*p^k)
    (h : cert a n d L) :
    cert (append a n (a n+increment L p (e.factorization p))) (n+1) e L := by
  intro q hq hq'
  by_cases heq : q=p
  · subst q
    let b := increment L p (e.factorization p)
    have hgap : gap (append a n (a n+b)) n (n+1)=b := by
      rw [gap,append_new,append_old _ _ _ _ (le_refl _)]
      simp
    refine ⟨n,n+1,by omega,le_refl _,?_⟩
    rw [show gap (append a n (a n+increment L p (e.factorization p))) n (n+1)=b from hgap]
    refine ⟨ne_of_gt (increment_pos hL hp),?_,?_⟩
    · exact by unfold b; rw [increment_factorization hL hp,if_pos rfl]
    · intro z hz
      unfold b
      rw [increment_factorization hL hp,if_neg hz]
  · have hh := factorization_jump hd hp hjump q
    rw [if_neg heq,add_zero] at hh
    obtain ⟨i,j,hij,hj,hgap,hval,hrest⟩ := h q hq (hh ▸ hq')
    refine ⟨i,j,hij,by omega,?_⟩
    rw [append_gap_old _ _ _ _ _ (by omega) hj,hh]
    exact ⟨hgap,hval,hrest⟩

theorem chain_dvd (d : ℕ→ℕ) (N : ℕ)
    (hchain : ∀ n<N,d n∣d (n+1)) {i j : ℕ} (hij : i≤j) (hj : j≤N) :
    d i∣d j := by
  induction j with
  | zero =>
    have hi : i=0 := by omega
    rw [hi]
  | succ j ih =>
    by_cases he : i=j+1
    · rw [he]
    · exact (ih (by omega) (by omega)).trans (hchain j (by omega))

def primePowerJumps (d : ℕ→ℕ) (N : ℕ) : Prop :=
  ∀ n<N,d n≠d (n+1) → ∃ p k : ℕ,p.Prime ∧ 0<k ∧ d (n+1)=d n*p^k

def realizes (d : ℕ→ℕ) (N : ℕ) : Prop :=
  ∃ a : ℕ→ℤ, increasing a N ∧ ∀ n≤N, disc a n (d n)

theorem finite_chain_construct (d : ℕ→ℕ) (N : ℕ)
    (h0 : d 0=1) (hchain : ∀ n<N,d n∣d (n+1)) (hcapacity : ∀ n≤N,n+1≤d n)
    (hjumps : primePowerJumps d N) : realizes d N := by
  let L : ℕ := (d N).factorial
  have hL : 0<L := Nat.factorial_pos _
  have hreserv (n : ℕ) (hn : n≤N) (m : ℕ) (hm : 0<m) (hm' : m≤d n) : m∣L := by
    have hdn := hcapacity N (le_refl _)
    have hle := Nat.le_of_dvd (by omega : 0<d N) (chain_dvd d N hchain hn (le_refl _))
    exact Nat.dvd_factorial hm (hm'.trans hle)
  have hbuild : ∀ n≤N, ∃ a : ℕ→ℤ, increasing a n ∧
      (∀ j≤n, disc a j (d j)) ∧ cert a n (d n) L := by
    intro n hn
    induction n with
    | zero =>
      refine ⟨fun _=>0,?_,?_,?_⟩
      · intro i j hij hj; omega
      · intro j hj
        have he : j=0 := by omega
        subst j
        rw [h0]
        refine ⟨by decide,?_,?_⟩
        · intro i j hij hj; omega
        · intro m hm hmlt; omega
      · rw [h0]
        intro p hp hp'
        rw [Nat.factorization_one,Finsupp.zero_apply] at hp'
        omega
    | succ n ih =>
      obtain ⟨a,hinc,hdisc,hcert⟩ := ih (by omega)
      have hgood := (hdisc n (le_refl _)).2.1
      have hd : 0<d n := by have := hcapacity n (by omega); omega
      have he : 0<d (n+1) := by have := hcapacity (n+1) hn; omega
      have hde := hchain n (by omega)
      have hres : ∀ m,0<m→m<d (n+1)→m∣L := fun m hm hmlt=>hreserv (n+1) hn m hm (le_of_lt hmlt)
      have hnew (x : ℤ) (hx : a n<x)
          (hg : good (append a n x) (n+1) (d (n+1)))
          (hc : cert (append a n x) (n+1) (d (n+1)) L) :
          ∃ a' : ℕ→ℤ, increasing a' (n+1) ∧ (∀ j≤n+1,disc a' j (d j)) ∧ cert a' (n+1) (d (n+1)) L := by
        refine ⟨append a n x,append_increasing hinc hx,?_,hc⟩
        intro j hj
        by_cases hj' : j=n+1
        · subst j; exact cert_minimal he hL hg hc hres
        · exact (append_disc_old a n j (d j) x (by omega)).2 (hdisc j (by omega))
      by_cases hplateau : d n=d (n+1)
      · have hcap := hcapacity (n+1) hn
        obtain ⟨x,hx,hg⟩ := plateau_extension a n (d n) (by omega) hgood
        have hc := cert_append_plateau a n (d n) L x hcert
        rw [hplateau] at hg hc
        exact hnew x hx hg hc
      · obtain ⟨p,k,hp,hk,hjump⟩ := hjumps n (by omega) hplateau
        let b := increment L p ((d (n+1)).factorization p)
        have hpair := increment_old_and_new hL hd he hp hk hjump (hreserv (n+1) hn _ he (le_refl _))
        have hb : 0<b := increment_pos hL hp
        have hg := strict_extension a n (d n) (d (n+1)) b hgood hde hpair.1 hpair.2
        have hc := cert_append_jump a n (d n) (d (n+1)) L p k hd hL hp hjump hcert
        exact hnew (a n+b) (by omega) hg hc
  obtain ⟨a,hinc,hdisc,_⟩ := hbuild N (le_refl _)
  exact ⟨a,hinc,hdisc⟩

theorem finite_chain_iff (d : ℕ→ℕ) (N : ℕ)
    (h0 : d 0=1) (hchain : ∀ n<N,d n∣d (n+1)) (hcapacity : ∀ n≤N,n+1≤d n) :
    realizes d N ↔ primePowerJumps d N := by
  constructor
  · rintro ⟨a,_,hdisc⟩ n hn hne
    have hde := hchain n hn
    have hd := hcapacity n (by omega)
    have he := hcapacity (n+1) (by omega)
    have hle := Nat.le_of_dvd (by omega : 0<d (n+1)) hde
    exact jump_prime_power_necessary (hdisc n (by omega)) (hdisc (n+1) (by omega)) (by omega) hde
  · exact finite_chain_construct d N h0 hchain hcapacity

-- Necessity also holds for arbitrary integer realizations, with no order
-- hypothesis, and sufficiency returns a strictly increasing realization.
theorem finite_chain_unordered_iff (d : ℕ→ℕ) (N : ℕ)
    (h0 : d 0=1) (hchain : ∀ n<N,d n∣d (n+1)) (hcapacity : ∀ n≤N,n+1≤d n) :
    (∃ a : ℕ→ℤ,∀ n≤N,disc a n (d n)) ↔ primePowerJumps d N := by
  constructor
  · rintro ⟨a,hdisc⟩ n hn hne
    have hde := hchain n hn
    have he := hcapacity (n+1) (by omega)
    have hle := Nat.le_of_dvd (by omega : 0<d (n+1)) hde
    exact jump_prime_power_necessary (hdisc n (by omega)) (hdisc (n+1) (by omega)) (by omega) hde
  · intro h
    obtain ⟨a,_,ha⟩ := finite_chain_construct d N h0 hchain hcapacity h
    exact ⟨a,ha⟩

end BasicSanna

#print axioms BasicSanna.dvd_gap_iff
#print axioms BasicSanna.dvd_gap_iff_cast
#print axioms BasicSanna.good_mono_mod
#print axioms BasicSanna.good_mono_prefix
#print axioms BasicSanna.failure_new_pair
#print axioms BasicSanna.new_endpoint_unique
#print axioms BasicSanna.jump_witness
#print axioms BasicSanna.proper_prime_power_of_not_power
#print axioms BasicSanna.jump_prime_power_necessary
#print axioms BasicSanna.increment_pos
#print axioms BasicSanna.increment_factorization
#print axioms BasicSanna.factorization_jump
#print axioms BasicSanna.increment_old_and_new
#print axioms BasicSanna.append_old
#print axioms BasicSanna.append_new
#print axioms BasicSanna.append_gap_old
#print axioms BasicSanna.append_good_old
#print axioms BasicSanna.append_disc_old
#print axioms BasicSanna.append_increasing
#print axioms BasicSanna.plateau_extension
#print axioms BasicSanna.strict_extension
#print axioms BasicSanna.cert_minimal
#print axioms BasicSanna.cert_append_plateau
#print axioms BasicSanna.cert_append_jump
#print axioms BasicSanna.chain_dvd
#print axioms BasicSanna.finite_chain_construct
#print axioms BasicSanna.finite_chain_iff
#print axioms BasicSanna.finite_chain_unordered_iff
