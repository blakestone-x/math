import Erdos36LowerBound.Defs

/-! Upper bounds for the finite minimum overlap problem. Masks use the least
significant bit for position 1. Each iteration clears at most one set bit,
so reaching zero in t iterations certifies a cardinality bound of t. -/
namespace OverlapBand
open Finset Erdos36

def bits (L m : ℕ) : Finset ℤ :=
  (Icc 1 (L : ℤ)).filter (fun a => m.testBit (a-1).toNat)

theorem lower_bit {m i j : ℕ} (hij : i < j) (hi : m.testBit i)
    (hj : m.testBit j) : (m-1).testBit j := by
  have hn : m % 2^j ≠ 0 := by
    intro h
    have e := Nat.testBit_mod_two_pow m j i
    simp [h, hij, hi] at e
  have e : (m-1)/2^j = m/2^j := by
    have e := Nat.mod_add_div m (2^j)
    have e' := Nat.mod_lt m (Nat.two_pow_pos j)
    apply Nat.div_eq_of_lt_le
    · rw [Nat.mul_comm]
      omega
    · rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (m/2^j)]
      omega
  rw [Nat.testBit_eq_decide_div_mod_eq, e, ← Nat.testBit_eq_decide_div_mod_eq]
  exact hj

def clear (m : ℕ) := m &&& (m-1)
theorem step (L m : ℕ) : (bits L m).card ≤ (bits L (clear m)).card + 1 := by
  have hd : (bits L m \ bits L (clear m)).card ≤ 1 := by
    apply card_le_one.mpr
    intro a ha b hb
    simp only [bits, mem_sdiff, mem_filter, mem_Icc, clear, Nat.testBit_and,
      Bool.and_eq_true] at ha hb
    rcases ha with ⟨⟨hA, ha⟩, na⟩
    rcases hb with ⟨⟨hB, hb⟩, nb⟩
    rcases lt_trichotomy a b with lt|eq|gt
    · exact (nb ⟨hB, hb, lower_bit (by omega) ha hb⟩).elim
    · exact eq
    · exact (na ⟨hA, ha, lower_bit (by omega) hb ha⟩).elim
  have hs : bits L m ⊆ bits L (clear m) ∪ (bits L m \ bits L (clear m)) := by
    intro a ha
    by_cases hb : a ∈ bits L (clear m) <;> simp [ha, hb]
  exact (card_le_card hs).trans ((card_union_le _ _).trans (Nat.add_le_add_left hd _))

def small : ℕ → ℕ → Bool
  | 0, m => m == 0
  | t+1, m => small t (clear m)

theorem small_card (L t m : ℕ) (h : small t m) : (bits L m).card ≤ t := by
  induction t generalizing m with
  | zero =>
    simp [small] at h
    simp [bits, h]
  | succ t ih => exact (step L m).trans (Nat.succ_le_succ (ih _ h))

set_option maxRecDepth 3000
set_option maxHeartbeats 1000000
def scans (L t x y : ℕ) : Bool :=
  (List.range L).all (fun k => small t ((x >>> k) &&& y))

def check (n t x y : ℕ) : Bool :=
  ((x ^^^ y) == 2^(2*n)-1) && small n x && small n y &&
  scans (2*n) t x y && scans (2*n) t y x

theorem positive (L t x y : ℕ) (h : scans L t x y) (k : ℤ) (hk : 0 ≤ k) :
    Overlap (bits L x) (bits L y) k ≤ t := by
  by_cases hh : k.toNat < L
  · have hs := List.all_eq_true.mp h _ (List.mem_range.mpr hh)
    apply le_trans _ (small_card L t ((x >>> k.toNat) &&& y) hs)
    unfold Overlap
    apply card_le_card_of_injOn (fun p => p.2)
    · intro p hp
      simp only [mem_coe, mem_filter, product_eq_sprod, mem_product, bits, mem_Icc] at hp
      obtain ⟨⟨⟨ha, hx⟩, ⟨hb, hy⟩⟩, he⟩ := hp
      simp only [mem_coe, bits, mem_filter, mem_Icc, Nat.testBit_and, Bool.and_eq_true,
        Nat.testBit_shiftRight]
      rw [show k.toNat + (p.2 - 1).toNat = (p.1 - 1).toNat by omega]
      exact ⟨hb, hx, hy⟩
    · intro p hp q hq he
      simp only [mem_coe, mem_filter] at hp hq
      have h₁ := hp.2
      have h₂ := hq.2
      change p.2 = q.2 at he
      exact Prod.ext (by omega) he
  · unfold Overlap
    have he : ((bits L x).product (bits L y)).filter (fun p => p.1 - p.2 = k) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro p hp
      simp only [mem_filter, product_eq_sprod, mem_product, bits, mem_Icc] at hp
      omega
    rw [he, card_empty]
    exact Nat.zero_le _

theorem certified (n t x y : ℕ) (h : check n t x y) : M n ≤ t := by
  simp only [check, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨⟨hxor, hx⟩, hy⟩, hp⟩, hn⟩ := h
  have partition (a : ℤ) (ha : 1 ≤ a ∧ a ≤ ((2*n : ℕ) : ℤ)) :
      (x.testBit (a-1).toNat ^^ y.testBit (a-1).toNat) = true := by
    rw [← Nat.testBit_xor, hxor, Nat.testBit_two_pow_sub_one]
    exact decide_eq_true (by omega)
  have hd : Disjoint (bits (2*n) x) (bits (2*n) y) := by
    apply disjoint_left.mpr
    intro a ha hb
    simp only [bits, mem_filter, mem_Icc] at ha hb
    have h := partition a ha.1
    rw [ha.2, hb.2] at h
    contradiction
  have hu : bits (2*n) x ∪ bits (2*n) y = Icc (1 : ℤ) (2*n) := by
    ext a
    simp only [mem_union, bits, mem_filter, mem_Icc, Nat.cast_mul, Nat.cast_ofNat]
    constructor
    · rintro (⟨h, _⟩|⟨h, _⟩) <;> exact h
    · intro ha
      have h := partition a (by simpa using ha)
      cases he : x.testBit (a-1).toNat
      · right
        exact ⟨ha, by simpa only [he, Bool.false_xor] using h⟩
      · left
        exact ⟨ha, rfl⟩
  have hc : (bits (2*n) x).card = (bits (2*n) y).card := by
    have h := card_union_of_disjoint hd
    rw [hu, Int.card_Icc] at h
    have h₁ := small_card (2*n) _ _ hx
    have h₂ := small_card (2*n) _ _ hy
    omega
  unfold M
  refine le_trans (Nat.sInf_le ⟨_, _, hd, hu, hc, rfl⟩) ?_
  unfold MaxOverlap
  apply ciSup_le
  intro k
  rcases le_total 0 k with hk|hk
  · exact positive _ _ _ _ hp k hk
  apply le_trans _ (positive _ _ _ _ hn (-k) (by omega))
  unfold Overlap
  apply card_le_card_of_injOn Prod.swap
  · intro p h
    simp only [mem_coe, mem_filter, product_eq_sprod, mem_product, Prod.fst_swap, Prod.snd_swap] at h ⊢
    exact ⟨⟨h.1.2, h.1.1⟩, by have := h.2; omega⟩
  · exact Prod.swap_injective.injOn

def cap (n : ℕ) := (38058*n + 99999)/100000 + 1

/-- Bit masks recording the upper-bound witnesses. -/
def mask : ℕ → ℕ
  | 1 => 1
  | 2 => 3
  | 3 => 7
  | 4 => 23
  | 5 => 79
  | 6 => 159
  | 7 => 8479
  | 8 => 1343
  | 9 => 67135
  | 10 => 427103
  | 11 => 531583
  | 12 => 2686768
  | 13 => 9363120
  | 14 => 20889128
  | 15 => 181386500
  | 16 => 576339916
  | 17 => 1178598048
  | 18 => 515828960
  | 19 => 7324295008
  | 20 => 72368514832
  | 21 => 149643844480
  | 22 => 656055854272
  | 23 => 1491286873184
  | 24 => 2656435686560
  | 25 => 18647135023488
  | 26 => 84361738796288
  | 27 => 289162427747904
  | 28 => 1209273805425184
  | 29 => 4895781680588128
  | 30 => 11599504060632448
  | 31 => 41446760810205312
  | 32 => 181950757532920128
  | 33 => 52327406422323456
  | 34 => 2337011818773988608
  | 35 => 9632422246949269632
  | 36 => 23770797077083612416
  | 37 => 78933728649100211328
  | 38 => 52665004966972467712
  | 39 => 45485503011652013056
  | 40 => 5179748946931835415040
  | 41 => 40606110439109331196160
  | 42 => 6598048138385436043264
  | 43 => 64406046950908538151680
  | 44 => 64689838466409229111296
  | 45 => 2063740986427485490205056
  | 46 => 216693325605419860512768
  | 47 => 20421575097629439325521920
  | 48 => 80360242745013025822016256
  | 49 => 237772035352198478460194816
  | 50 => 726434403494726463182507008
  | 51 => 6248482392789670797474138624
  | 52 => 5505050092563121988313451008
  | 53 => 11517689815230516715568990208
  | 54 => 69467781167913937626615865344
  | 55 => 351723276924256719001887092736
  | 56 => 5311938892021541051110020129792
  | 57 => 42022321300881856410638975117312
  | 58 => 25407113370461623523964986605824
  | 59 => 55190102901430968987850480893952
  | 60 => 24625943614839931284831664480256
  | 61 => 142801305331833738850841932105728
  | 62 => 5316351581209567699758115640680448
  | 63 => 6108051183211791280864123633893376
  | 64 => 43426761793921175170096781809238016
  | 65 => 250810407395171640358410131481378816
  | 66 => 768841793660840055981167091792257024
  | 67 => 875895098597971745041436158042963968
  | 68 => 3351688404980167202000402329199755264
  | 69 => 32198232171734262669693709924748500992
  | 70 => 8580988950141732323753154589412982784
  | 71 => 3078914525649204509786152379897257411584
  | 72 => 1669805929662731395380626328529891852288
  | 73 => 2913110506486860538193532012752002910208
  | 74 => 28330149958404792785064490073168788193280
  | 75 => 88351393800944224276145131132189050675200
  | 76 => 33927446353005376325940538149798089457664
  | 77 => 50592472660000690670003159898242018443264
  | 78 => 1439919193619250800754867247291431147601920
  | 79 => 231226829145278560167496923126516811120640
  | 80 => 4621910440178776801142975272291059229917184
  | 81 => 13348274262440927956691746693090667662409728
  | 82 => 157547868884626654636567183973820616670314496
  | 83 => 139701533325848071178953977923543924133068800
  | 84 => 9993177841953044590731081616713115417161465856
  | 85 => 410274997699783700515653905807202014761910272
  | 86 => 10887087922379554208417264910252772897111244800
  | 87 => 853592595521770499086939884105586979298654552064
  | 88 => 190131038246090083092563365868715906003727548416
  | 89 => 1130857687757383683204533910470016804944284483584
  | 90 => 9526456695687134591249056707222510107246019084288
  | 91 => 4688205297164863368413017648107606656861745446912
  | 92 => 188007616573227828485009931643222330114469909495808
  | 93 => 1687696322591530833290959810409340906832600521637888
  | 94 => 1564196733761546511640390758700691437762793536487424
  | 95 => 212538198001505011305793681773619659634594585509888
  | 96 => 553962764224148972072521447680756665714988028002304
  | 98 => 28296881028214562374401618253263700934671267774201856
  | 99 => 333211133692989064609833567154226935799008947339264
  | 100 => 724421496954762937379010836038520798421963724451479552
  | 101 => 851710030793276256734617978513012805086929273896828928
  | 102 => 8274792289355343971540874858054610939274734625015988224
  | 103 => 147805948319083835807097914748762074408644307020765200384
  | 104 => 180848444451100240362518377144858439336508646106012319744
  | 106 => 25539522002398791583543739739822943449247372565775814623232
  | 107 => 14234527100601713223614772991877320008384520579620984061952
  | 108 => 26939320739309152623742231718152598932423820702932235452416
  | 109 => 18200331910221100805219026947274808599189726672534523346944
  | 111 => 268422434765150608340791732278510099629685746134286747041792
  | 112 => 3297564962742955350969892538386769577877933930203506968363008
  | 113 => 772202022917776198409683329786801529796081505038349700694016
  | 114 => 15444048003022940095064450579686644619608682378364798239768576
  | 116 => 1443477365976924100887276996676340473362497949626102663157383168
  | 117 => 722673834844302542245034594232747861091309628284850667301896192
  | 119 => 14856610249869467405686442136656148648388853196278662878520672256
  | 121 => 233903241722837832919507526809196132281460051879193714184750628864
  | _ => 0

def gaps : List ℕ := [97, 105, 110, 115, 118, 120]

def passes (n : ℕ) : Bool :=
  gaps.contains n || check n (cap n) (mask n) (2^(2*n)-1-mask n)

def batch (lo len : ℕ) := (List.range len).all fun i => passes (lo+i)

private theorem verify_121 : batch 121 1 := by decide +kernel
private theorem verify_113 : batch 113 8 := by decide +kernel
private theorem verify_105 : batch 105 8 := by decide +kernel
private theorem verify_97 : batch 97 8 := by decide +kernel
private theorem verify_89 : batch 89 8 := by decide +kernel
private theorem verify_81 : batch 81 8 := by decide +kernel
private theorem verify_73 : batch 73 8 := by decide +kernel
private theorem verify_65 : batch 65 8 := by decide +kernel
private theorem verify_57 : batch 57 8 := by decide +kernel
private theorem verify_49 : batch 49 8 := by decide +kernel
private theorem verify_41 : batch 41 8 := by decide +kernel
private theorem verify_33 : batch 33 8 := by decide +kernel
private theorem verify_25 : batch 25 8 := by decide +kernel
private theorem verify_17 : batch 17 8 := by decide +kernel
private theorem verify_9 : batch 9 8 := by decide +kernel
private theorem verify_1 : batch 1 8 := by decide +kernel

private theorem in_batch (n lo len : ℕ) (hb : batch lo len)
    (h : lo ≤ n ∧ n < lo + len) : passes n := by
  have hp := List.all_eq_true.mp hb (n-lo) (List.mem_range.mpr (by omega))
  change passes (lo + (n-lo)) = true at hp
  rwa [show lo + (n-lo) = n by omega] at hp

theorem upper (n : ℕ) (hn : 1 ≤ n) (hm : n ≤ 121) (hg : n ∉ gaps) : M n ≤ cap n := by
  have hp : passes n := by
    by_cases h1 : n < 9
    · exact in_batch n 1 8 verify_1 (by omega)
    by_cases h9 : n < 17
    · exact in_batch n 9 8 verify_9 (by omega)
    by_cases h17 : n < 25
    · exact in_batch n 17 8 verify_17 (by omega)
    by_cases h25 : n < 33
    · exact in_batch n 25 8 verify_25 (by omega)
    by_cases h33 : n < 41
    · exact in_batch n 33 8 verify_33 (by omega)
    by_cases h41 : n < 49
    · exact in_batch n 41 8 verify_41 (by omega)
    by_cases h49 : n < 57
    · exact in_batch n 49 8 verify_49 (by omega)
    by_cases h57 : n < 65
    · exact in_batch n 57 8 verify_57 (by omega)
    by_cases h65 : n < 73
    · exact in_batch n 65 8 verify_65 (by omega)
    by_cases h73 : n < 81
    · exact in_batch n 73 8 verify_73 (by omega)
    by_cases h81 : n < 89
    · exact in_batch n 81 8 verify_81 (by omega)
    by_cases h89 : n < 97
    · exact in_batch n 89 8 verify_89 (by omega)
    by_cases h97 : n < 105
    · exact in_batch n 97 8 verify_97 (by omega)
    by_cases h105 : n < 113
    · exact in_batch n 105 8 verify_105 (by omega)
    by_cases h113 : n < 121
    · exact in_batch n 113 8 verify_113 (by omega)
    exact in_batch n 121 1 verify_121 (by omega)
  simp [passes, hg] at hp
  exact certified _ _ _ _ hp

theorem continuous_upper (n : ℕ) (hn : 1 ≤ n) (hm : n ≤ 96) : M n ≤ cap n := by
  apply upper n hn (by omega)
  simp [gaps]
  omega

#print axioms upper
#print axioms continuous_upper

end OverlapBand
