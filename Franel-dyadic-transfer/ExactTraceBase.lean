import TraceBaseMoments

/-! The complete q=4 trace base on arbitrary completed weighted series,
with all exponents handled by the verified shifted jet. -/
namespace WiesnerTraceBase
open WiesnerCompletion WiesnerReciprocalSums WiesnerScalarBlock WiesnerCompletedTrace
    WiesnerPairPropagation WiesnerConditionalOrder WiesnerRankOne
set_option maxHeartbeats 1000000
local notation "ev" => WSeries.evaluate

private theorem sum_congr (f g : Nat→Z2) (n : Nat) (h : ∀ j<n,f j=g j) :
    zsum f n=zsum g n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zsum,zsum,ih (fun j hj=>h j (by omega)),h n (by omega)]

private theorem sum_res_congr (f g : Nat→Z2) (n p : Nat) (h : ∀ j<n,(f j).res p=(g j).res p) :
    (zsum f n).res p=(zsum g n).res p := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zsum,zsum,Z2.add_res,Z2.add_res,ih (fun j hj=>h j (by omega)),h n (by omega)]

private theorem sum_sub (f g : Nat→Z2) (n : Nat) :
    zsum (fun j=>f j-g j) n=zsum f n-zsum g n := by
  induction n with
  | zero => change (0:Z2)=0-0; grind only
  | succ n ih =>
    change zsum (fun j=>f j-g j) n+(f n-g n)=(zsum f n+f n)-(zsum g n+g n)
    rw [ih]
    grind only

private theorem sum_add (f g : Nat→Z2) (n : Nat) :
    zsum (fun j=>f j+g j) n=zsum f n+zsum g n := by
  induction n with
  | zero => change (0:Z2)=0+0; grind only
  | succ n ih =>
    change zsum (fun j=>f j+g j) n+(f n+g n)=(zsum f n+f n)+(zsum g n+g n)
    rw [ih]
    grind only

private theorem sum_scale (f : Nat→Z2) (a : Z2) (n : Nat) :
    zsum (fun j=>a*f j) n=a*zsum f n := by
  induction n with
  | zero => change (0:Z2)=a*0; grind only
  | succ n ih =>
    change zsum (fun j=>a*f j) n+a*f n=a*(zsum f n+f n)
    rw [ih]
    grind only

private theorem rowZ_add (f g : Nat→Int) (a : Int→Z2) :
    rowZ (fun j=>f j+g j) a=rowZ f a+rowZ g a := by
  unfold rowZ
  rw [← sum_add]
  apply sum_congr
  intro j _
  rw [Int.mul_add,Z2.cast_add,Z2.cast_mul,Z2.cast_mul]
  grind only

private theorem rowZ_scale (f : Nat→Int) (a : Int→Z2) (c : Int) :
    rowZ (fun j=>c*f j) a=Z2.ofInt c*rowZ f a := by
  unfold rowZ
  rw [← sum_scale]
  apply sum_congr
  intro j _
  simp only [Z2.cast_mul]
  grind only

private theorem row_square (j : Nat) (hj : j<16) :
    rowBin j^2=1+8*WiesnerSmallRows.coord (rowBin j) := by
  have h : ((List.range 16).all (fun j=>decide (rowBin j^2=1+8*WiesnerSmallRows.coord (rowBin j))))=true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp h j (List.mem_range.mpr hj))

private theorem sign_asInt (j : Nat) : (-1:Z2)^j=Z2.ofInt ((-1:Int)^j) := by
  change zpow (Z2.neg (Z2.ofInt 1)) j=_
  rw [← Z2.ofInt_neg]
  exact zpow_ofInt _ _

private theorem trace_row (r : Nat) (g : Int→Z2) :
    traceQ 4 r g = rowZ (fun a=>((a^r:Nat):Int)) g := by
  unfold traceQ trace rowZ
  change zsum (fun j=>(-1:Z2)^j*(Z2.ofInt (rowBin j))^r*g (rowT j)) 16=_
  apply sum_congr
  intro j _
  rw [sign_asInt]
  change Z2.ofInt ((-1:Int)^j)*zpow (Z2.ofInt (rowBin j)) r*g (rowT j)=_
  change _=Z2.ofInt ((-1:Int)^j * (↑(rowBin j^r:Nat):Int))*g (rowT j)
  rw [zpow_ofInt,Int.natCast_pow,Z2.cast_mul]

def shiftedWeight (k n a : Nat) (b : Nat) : Int :=
  ((b * WiesnerSmallRows.shifted k n a (WiesnerSmallRows.coord b) : Nat):Int)

def jetWeight (p : WiesnerSmallRows.Jet) (b : Nat) : Int :=
  (p.c1:Int)*jetTerm 0 b+(p.c2:Int)*jetTerm 1 b+
  (p.c3:Int)*jetTerm 2 b+(p.c4:Int)*jetTerm 3 b

private theorem jetWeight_exact (p : WiesnerSmallRows.Jet) (b : Nat) :
    jetWeight p b=((b*p.eval (WiesnerSmallRows.coord b) : Nat):Int) := by
  simp only [jetWeight,jetTerm,WiesnerSmallRows.Jet.eval,Int.natCast_add,Int.natCast_mul,Int.natCast_pow]
  simp only [show (0:Nat) ≠ 1 by decide,show (1:Nat) ≠ 0 by decide,
    show (2:Nat) ≠ 0 by decide,show (2:Nat) ≠ 1 by decide,
    show (3:Nat) ≠ 0 by decide,show (3:Nat) ≠ 1 by decide,if_true,if_false]
  change (p.c1:Int)*(b*(8* (WiesnerSmallRows.coord b:Int)))+
      (p.c2:Int)*(b*(32*(WiesnerSmallRows.coord b:Int)^2))+
      (p.c3:Int)*(b*(256*(WiesnerSmallRows.coord b:Int)^3))+
      (p.c4:Int)*(b*(1024*(WiesnerSmallRows.coord b:Int)^4)) = _
  grind only

private theorem rowZ_shifted_res (k n a p : Nat) (hp : p≤13) (g : Int→Z2) :
    (rowZ (shiftedWeight k n a) g).res p=
      (rowZ (jetWeight (WiesnerSmallRows.shiftedJet k n a)) g).res p := by
  unfold rowZ
  apply sum_res_congr
  intro j hj
  obtain ⟨c,hc⟩ := WiesnerSmallRows.shifted_jet k n a (WiesnerSmallRows.coord (rowBin j))
  have he := congrArg (fun m : Nat => (m:Int)) hc
  change (WiesnerSmallRows.shifted k n a (WiesnerSmallRows.coord (rowBin j)):Int) =
    ((WiesnerSmallRows.shiftedJet k n a).eval (WiesnerSmallRows.coord (rowBin j)):Int)+8192*(c:Int) at he
  change (Z2.mul (Z2.ofInt ((-1:Int)^j*shiftedWeight k n a (rowBin j))) (g (rowT j))).res p=
    (Z2.mul (Z2.ofInt ((-1:Int)^j*jetWeight (WiesnerSmallRows.shiftedJet k n a) (rowBin j))) (g (rowT j))).res p
  rw [Z2.mul_res,Z2.mul_res,Z2.ofInt_res,Z2.ofInt_res]
  congr 2
  apply congr_residue
  apply Int.dvd_trans (modulus_dvd hp)
  rw [shiftedWeight,jetWeight_exact,Int.natCast_mul,Int.natCast_mul,he]
  refine ⟨(-1:Int)^j*(rowBin j:Int)*c,?_⟩
  change _=8192*_
  grind only

private theorem rowZ_jets (p : WiesnerSmallRows.Jet) (g : Int→Z2) :
    rowZ (jetWeight p) g=
      Z2.ofInt p.c1*rowZ (jetTerm 0) g+Z2.ofInt p.c2*rowZ (jetTerm 1) g+
      Z2.ofInt p.c3*rowZ (jetTerm 2) g+Z2.ofInt p.c4*rowZ (jetTerm 3) g := by
  change rowZ (fun b=>(p.c1:Int)*jetTerm 0 b+(p.c2:Int)*jetTerm 1 b+
    (p.c3:Int)*jetTerm 2 b+(p.c4:Int)*jetTerm 3 b) g=_
  simp only [rowZ_add,rowZ_scale]

private theorem mul_res_zero {x y : Z2} {p : Nat} (hy : y.res p=0) :
    (x*y).res p=0 := by
  change (Z2.mul x y).res p=0
  rw [Z2.mul_res,hy,Int.mul_zero,Int.zero_emod]

private theorem shifted_rows_vanish (k n a : Nat) (g : WSeries 0) :
    (rowZ (shiftedWeight k n a) (ev g)).res 8=0 := by
  rw [rowZ_shifted_res k n a 8 (by decide),rowZ_jets]
  have hz (i : Nat) (hi : i<4) : (rowZ (jetTerm i) (ev g)).res 8=0 :=
    rowZ_from_moments _ _ _ (fun d hd=>jet_moment_zero i d hi hd)
  have hs (i : Nat) (hi : i<4) (x : Z2) : (x*rowZ (jetTerm i) (ev g)).res 8=0 :=
    mul_res_zero (hz i hi)
  rw [res_add_of_zero (hs 3 (by decide) _),res_add_of_zero (hs 2 (by decide) _),
    res_add_of_zero (hs 1 (by decide) _),hs 0 (by decide)]

private theorem shifted_line_exact (k n a : Nat) (hn : isOdd n) :
    (rowZ (shiftedWeight k n a) (ev line)).res 9=256 := by
  rw [rowZ_shifted_res k n a 9 (by decide),rowZ_jets,WiesnerSmallRows.shifted_linear]
  have hh := line_certificates
  simp only [List.cons.injEq] at hh
  rw [res_add_of_zero (mul_res_zero hh.2.2.2.1),
    res_add_of_zero (mul_res_zero hh.2.2.1),res_add_of_zero (mul_res_zero hh.2.1)]
  change (Z2.mul (Z2.ofInt n) (rowZ (jetTerm 0) (ev line))).res 9=256
  rw [Z2.mul_res,Z2.ofInt_res,hh.1]
  change ((n:Int)%512*256)%512=256
  unfold isOdd at hn
  have he : (n:Int)%512 % 2=1 := by
    rw [Int.emod_emod_of_dvd _ (by decide : (2:Int)∣512)]
    omega
  have h2 := Int.emod_add_mul_ediv ((n:Int)%512) 2
  have h3 : (n:Int)%512 = 1+2*((n:Int)%512/2) := by omega
  conv => lhs; rw [h3]
  rw [Int.add_mul,Int.one_mul]
  have h4 : (2:Int)*((n:Int)%512/2)*256 = 512*((n:Int)%512/2) := by grind only
  rw [h4,Int.add_mul_emod_self_left]
  decide

private theorem pair_shifted_jet (k n a : Nat) (g : Int→Z2) :
    pairQ 4 (2*(a+2^k*n)+1) (2*a+1) g =
      Z2.ofInt (modulus k)*rowZ (shiftedWeight k n a) g := by
  rw [pairQ,trace_row,trace_row]
  unfold rowZ
  rw [← sum_sub,← sum_scale]
  apply sum_congr
  intro j hj
  have hp := WiesnerSmallRows.each_power k n a (rowBin j) (row_square j hj)
  have hc := congrArg (fun m : Nat=>(m:Int)) hp
  simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_pow] at hc
  have hd :
      ((rowBin j^(2*(a+2^k*n)+1):Nat):Int)=
        ((rowBin j^(2*a+1):Nat):Int)+modulus k*shiftedWeight k n a (rowBin j) := by
    simpa only [modulus,shiftedWeight,Int.natCast_mul,Int.natCast_pow] using hc
  change Z2.ofInt ((-1:Int)^j*((rowBin j^(2*(a+2^k*n)+1):Nat):Int))*g (rowT j)-
      Z2.ofInt ((-1:Int)^j*((rowBin j^(2*a+1):Nat):Int))*g (rowT j)=_
  rw [hd]
  simp only [Z2.cast_mul,Z2.cast_add]
  clear hp hc hd hj
  grind only

theorem exact_pair_base : PairBase := by
  intro s e n hs he hn
  unfold isOdd at hs
  obtain ⟨a,rfl⟩ : ∃ a, s=2*a+1 := ⟨s/2,by omega⟩
  obtain ⟨k,rfl⟩ : ∃ k, e=k+1 := ⟨e-1,by omega⟩
  have hef : 2*a+1+2^(k+1)*n=2*(a+2^k*n)+1 := by rw [Nat.pow_succ]; grind only
  constructor
  · intro g _
    rw [hef,pair_shifted_jet,show 8+(k+1)-1=k+8 by omega]
    change (Z2.mul (Z2.ofInt (modulus k)) _).res (k+8)=0
    rw [Z2.mul_power_res,shifted_rows_vanish,Int.mul_zero]
  · rw [hef,pair_shifted_jet,show 8+(k+1)=k+9 by omega]
    change (Z2.mul (Z2.ofInt (modulus k)) _).res (k+9)=_
    rw [Z2.mul_power_res,shifted_line_exact k n a hn,show (256:Int)=modulus 8 by decide,← modulus_add]
    congr 1

private theorem exact_trace_base_one (g : WSeries 0) : (traceQ 4 1 (ev g)).res 8=0 := by
  rw [trace_row]
  change (rowZ (fun a=>((a^1:Nat):Int)) (ev g)).res 8=0
  simp only [Nat.pow_one]
  exact rowZ_from_moments _ _ _ base_moment_zero

theorem exact_trace_base : TraceBase := by
  intro r hr g hg
  by_cases h : r=1
  · rw [h]
    exact exact_trace_base_one g
  have hpos : 0<r-1 := by unfold isOdd at hr; omega
  obtain ⟨e,n,hn,hN⟩ := WiesnerSmallRows.odd_part (r-1) hpos
  have he : 1≤e := by
    by_cases hz : e=0
    · rw [hz,Nat.pow_zero,Nat.one_mul] at hN
      unfold isOdd at hr
      omega
    · omega
  have hs : r=1+2^e*n := by omega
  have hh := (exact_pair_base 1 e n (by unfold isOdd; decide) he hn).1 g hg
  rw [← hs] at hh
  have hd := Z2.vanishes_lower (by omega : 8≤8+e-1) hh
  have hz := exact_trace_base_one g
  have hx : traceQ 4 r (ev g)=pairQ 4 r 1 (ev g)+traceQ 4 1 (ev g) := by
    rw [pairQ]
    grind only
  rw [hx,res_add_of_zero hz,hd]

#print axioms exact_pair_base
#print axioms exact_trace_base

end WiesnerTraceBase
