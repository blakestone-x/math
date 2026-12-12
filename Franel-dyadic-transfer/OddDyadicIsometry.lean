import BinaryEqualityTie

/-! A residue-by-residue lift of an isometry on positive odd naturals.
This is a general inverse-limit result, with no analytic hypotheses. -/
namespace WiesnerOddDyadic
open WiesnerCompletion
set_option maxHeartbeats 1000000
set_option maxRecDepth 2000

def OddNat (n : Nat) : Prop := n%2=1
def OddPoint := { x : Z2 // x.res 1=1 }

def Isometry (f : Nat→Z2) : Prop :=
  ∀ a b, OddNat a → OddNat b → ∀ k,
    (f a).res k=(f b).res k ↔ a%2^k=b%2^k

theorem modulus_nat (k : Nat) : modulus k=((2^k:Nat):Int) :=
  (Int.natCast_pow 2 k).symm

theorem ofNat_res (n k : Nat) : (Z2.ofInt n).res k=((n%2^k:Nat):Int) := by
  rw [Z2.ofInt_res,modulus_nat,Int.natCast_emod]

def ofOddNat (n : Nat) (hn : OddNat n) : OddPoint :=
  ⟨Z2.ofInt n,by rw [ofNat_res]; change ((n%2:Nat):Int)=1; rw [hn]; rfl⟩

private theorem repr_nonneg {x : Z2} {k : Nat} : 0≤x.res k := (x.bounds k).1

def oddRep (x : OddPoint) (k : Nat) : Nat := (x.val.res (max 1 k)).toNat

private theorem oddRep_cast (x : OddPoint) (k : Nat) :
    (oddRep x k:Int)=x.val.res (max 1 k) :=
  Int.toNat_of_nonneg repr_nonneg

theorem oddRep_at (x : OddPoint) (k : Nat) :
    ((oddRep x k%2^k:Nat):Int)=x.val.res k := by
  rw [Int.natCast_emod,oddRep_cast,← modulus_nat]
  exact x.val.coherent (by omega)

theorem oddRep_odd (x : OddPoint) (k : Nat) : OddNat (oddRep x k) := by
  unfold OddNat
  apply Int.ofNat_inj.mp
  rw [Int.natCast_emod,oddRep_cast]
  exact (x.val.coherent (show 1≤max 1 k by omega)).trans x.property

theorem oddRep_coherent (x : OddPoint) {k l : Nat} (hkl : k≤l) :
    oddRep x l%2^k=oddRep x k%2^k := by
  apply Int.ofNat_inj.mp
  rw [oddRep_at,Int.natCast_emod,oddRep_cast,← modulus_nat]
  exact x.val.coherent (by omega)

/-- The compatible-residue extension of f to odd dyadic integers. -/
def extend (f : Nat→Z2) (H : Isometry f) (x : OddPoint) : Z2 where
  res k := (f (oddRep x k)).res k
  bounds k := (f (oddRep x k)).bounds k
  coherent {k l} hkl := ((f (oddRep x l)).coherent hkl).trans
    ((H _ _ (oddRep_odd x l) (oddRep_odd x k) k).mpr (oddRep_coherent x hkl))

theorem extend_isometry (f : Nat→Z2) (H : Isometry f) (x y : OddPoint) (k : Nat) :
    (extend f H x).res k=(extend f H y).res k ↔ x.val.res k=y.val.res k := by
  change (f (oddRep x k)).res k=(f (oddRep y k)).res k ↔ _
  rw [H _ _ (oddRep_odd x k) (oddRep_odd y k)]
  constructor
  · intro h
    rw [← oddRep_at x k,← oddRep_at y k,h]
  · intro h
    apply Int.ofNat_inj.mp
    rw [oddRep_at,oddRep_at,h]

theorem extend_on_nat (f : Nat→Z2) (H : Isometry f) (n : Nat) (hn : OddNat n) :
    extend f H (ofOddNat n hn)=f n := by
  apply Z2.ext
  intro k
  change (f (oddRep (ofOddNat n hn) k)).res k=(f n).res k
  apply (H _ _ (oddRep_odd _ _) hn k).mpr
  apply Int.ofNat_inj.mp
  rw [oddRep_at]
  exact ofNat_res n k

private theorem next_bit (x : Z2) (p : Nat) (hx : x.res p=0) :
    x.res (p+1)=0 ∨ x.res (p+1)=modulus p := by
  let z := x.res (p+1)
  let M := modulus p
  have hm : 0<M := modulus_pos p
  have hz : 0≤z := (x.bounds (p+1)).1
  have hlt : z<M*2 := by
    have hh := (x.bounds (p+1)).2
    rw [modulus_add] at hh
    exact hh
  have hzero : z%M=0 := (x.coherent (by omega : p≤p+1)).trans hx
  have he := Int.emod_add_mul_ediv z M
  rw [hzero,Int.zero_add] at he
  have h0 : 0≤z/M := Int.ediv_nonneg hz (Int.le_of_lt hm)
  have h2 : z/M<2 := Int.ediv_lt_of_lt_mul hm (by rwa [Int.mul_comm])
  have h : z/M=0∨z/M=1 := by omega
  change z=0∨z=M
  rcases h with h|h
  · left
    rw [h,Int.mul_zero] at he
    exact he.symm
  · right
    rw [h,Int.mul_one] at he
    exact he.symm

private theorem add_pow_odd (p d : Nat) (hp : 1≤p) (hd : OddNat d) :
    OddNat (d+2^p) := by
  unfold OddNat at *
  have he : 2∣2^p := Nat.pow_dvd_pow 2 hp
  rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd he,Nat.add_zero,hd]

private theorem add_pow_lower (p d : Nat) (hd : d<2^p) :
    (d+2^p)%2^p=d := by
  rw [Nat.add_mod,Nat.mod_self,Nat.add_zero,Nat.mod_mod,Nat.mod_eq_of_lt hd]

private theorem add_pow_upper (p d : Nat) (hd : d<2^p) : d+2^p<2^(p+1) := by
  rw [Nat.pow_succ]
  omega

def rootApprox (f : Nat→Z2) : Nat→Nat
  | 0=>1
  | k+1=>
    let a := rootApprox f k
    if (f a).res (k+2)=0 then a else a+2^(k+1)

/-- Each one-bit lift chooses the unique odd root representative at its
precision. -/
theorem rootApprox_invariant (f : Nat→Z2) (H : Isometry f) (h0 : (f 1).res 1=0) (k : Nat) :
    OddNat (rootApprox f k) ∧ rootApprox f k<2^(k+1) ∧
    (f (rootApprox f k)).res (k+1)=0 := by
  induction k with
  | zero =>
    change OddNat 1 ∧ 1<2 ∧ (f 1).res 1=0
    exact ⟨by unfold OddNat; decide,by decide,h0⟩
  | succ k ih =>
    obtain ⟨ho,hb,hz⟩ := ih
    let a := rootApprox f k
    let p := k+1
    change OddNat a at ho
    change a<2^p at hb
    change (f a).res p=0 at hz
    rw [rootApprox]
    change OddNat (if (f a).res (p+1)=0 then a else a+2^p) ∧ _ ∧ _
    by_cases he : (f a).res (p+1)=0
    · rw [if_pos he]
      have hpow : 2^p<2^(p+1) := by rw [Nat.pow_succ 2 p]; have h := Nat.two_pow_pos p; omega
      exact ⟨ho,Nat.lt_trans hb hpow,he⟩
    · rw [if_neg he]
      have hOdd := add_pow_odd p a (by unfold p; omega) ho
      have hBound := add_pow_upper p a hb
      have hEq : (f a).res p=(f (a+2^p)).res p := (H _ _ ho hOdd _).mpr (by
        rw [add_pow_lower p a hb,Nat.mod_eq_of_lt hb])
      have hNe : (f a).res (p+1)≠(f (a+2^p)).res (p+1) := by
        intro h
        have hh := (H _ _ ho hOdd _).mp h
        have hA : a<2^(p+1) := by omega
        rw [Nat.mod_eq_of_lt hA,Nat.mod_eq_of_lt hBound] at hh
        have hPos := Nat.two_pow_pos p
        omega
      have hA := (next_bit (f a) p hz).resolve_left he
      have hB := next_bit (f (a+2^p)) p (hEq.symm.trans hz)
      exact ⟨hOdd,hBound,hB.resolve_right (fun h=>hNe (hA.trans h.symm))⟩

private theorem rootApprox_next (f : Nat→Z2) (H : Isometry f) (h0 : (f 1).res 1=0) (k : Nat) :
    rootApprox f (k+1)%2^(k+1)=rootApprox f k := by
  have hb := (rootApprox_invariant f H h0 k).2.1
  rw [rootApprox]
  split
  · exact Nat.mod_eq_of_lt hb
  · exact add_pow_lower _ _ hb

private theorem rootApprox_coherent (f : Nat→Z2) (H : Isometry f) (h0 : (f 1).res 1=0)
    (k l : Nat) (hkl : k≤l) : rootApprox f l%2^(k+1)=rootApprox f k := by
  induction l with
  | zero =>
    have h : k=0 := by omega
    subst k
    exact Nat.mod_eq_of_lt (rootApprox_invariant f H h0 0).2.1
  | succ l ih =>
    by_cases he : k=l+1
    · subst k
      exact Nat.mod_eq_of_lt (rootApprox_invariant f H h0 (l+1)).2.1
    · have hh : 2^(k+1)∣2^(l+1) := Nat.pow_dvd_pow 2 (by omega)
      rw [← Nat.mod_mod_of_dvd _ hh,rootApprox_next f H h0 l]
      exact ih (by omega)

/-- The exact compatible root point, not a choice from an assumed existence
theorem. Each digit was obtained by testing the two available lifts. -/
def rootPoint (f : Nat→Z2) (H : Isometry f) (h0 : (f 1).res 1=0) : OddPoint :=
  ⟨{
    res := fun k => match k with | 0=>0 | k+1 => (rootApprox f k:Int)
    bounds := by
      intro k
      cases k with
      | zero => change (0:Int)≤0 ∧ (0:Int)<1; decide
      | succ k =>
        have h := (rootApprox_invariant f H h0 k).2.1
        change 0≤(rootApprox f k:Int) ∧ (rootApprox f k:Int)<modulus (k+1)
        rw [modulus_nat]
        exact ⟨Int.natCast_nonneg _,by exact_mod_cast h⟩
    coherent := by
      intro k l hh
      cases k with
      | zero => exact Int.emod_one _
      | succ k =>
        cases l with
        | zero => omega
        | succ l =>
          change (rootApprox f l:Int)%modulus (k+1)=rootApprox f k
          rw [modulus_nat,← Int.natCast_emod,rootApprox_coherent f H h0 k l (by omega)]
  },rfl⟩

theorem rootPoint_res (f : Nat→Z2) (H : Isometry f) (h0 : (f 1).res 1=0) (k : Nat) :
    (rootPoint f H h0).val.res (k+1)=rootApprox f k := rfl

theorem f_root_congruence (f : Nat→Z2) (H : Isometry f) (h0 : (f 1).res 1=0)
    (d : Nat) (hd : OddNat d) (k : Nat) :
    (f d).res k=0 ↔ ((d%2^k:Nat):Int)=(rootPoint f H h0).val.res k := by
  cases k with
  | zero =>
    change (f d).res 0=0 ↔ ((d%1:Nat):Int)=0
    rw [Z2.res_zero_precision,Nat.mod_one]
    rfl
  | succ k =>
    obtain ⟨ho,hb,hz⟩ := rootApprox_invariant f H h0 k
    rw [rootPoint_res,← hz,H _ _ hd ho,Nat.mod_eq_of_lt hb]
    exact ⟨congrArg (fun x : Nat=>(x:Int)),Int.ofNat_inj.mp⟩

theorem extend_root (f : Nat→Z2) (H : Isometry f) (h0 : (f 1).res 1=0) :
    extend f H (rootPoint f H h0)=Z2.ofInt 0 := by
  apply Z2.ext
  intro k
  change (f (oddRep (rootPoint f H h0) k)).res k=0%modulus k
  rw [Int.zero_emod]
  exact (f_root_congruence f H h0 _ (oddRep_odd _ _) k).mpr (oddRep_at _ _)

theorem extend_distance_to_root (f : Nat→Z2) (H : Isometry f) (h0 : (f 1).res 1=0)
    (x : OddPoint) (k : Nat) :
    (extend f H x).res k=0 ↔ x.val.res k=(rootPoint f H h0).val.res k := by
  have h := extend_isometry f H x (rootPoint f H h0) k
  rw [extend_root,Z2.ofInt_res,Int.zero_emod] at h
  exact h

theorem extend_unique_root (f : Nat→Z2) (H : Isometry f) (h0 : (f 1).res 1=0)
    (x : OddPoint) (hx : extend f H x=Z2.ofInt 0) : x=rootPoint f H h0 := by
  apply Subtype.ext
  apply Z2.ext
  intro k
  exact (extend_distance_to_root f H h0 x k).mp (by rw [hx,Z2.ofInt_res,Int.zero_emod])

#print axioms extend_isometry
#print axioms extend_distance_to_root
#print axioms extend_unique_root

end WiesnerOddDyadic
