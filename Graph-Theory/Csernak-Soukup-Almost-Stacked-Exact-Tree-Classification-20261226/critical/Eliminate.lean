import Std

/- Arithmetic of the last restricted obstruction. The notation follows
   restricted.md. B here counts departures from vertex 2. -/
namespace TwoDiamond

theorem splitBudget (B E R U V T w q0 q1 p1 x y s : Int)
    (base : 3*(q0+q1)+6*E+12*B+4*R+2*T+8*w+4*U+2*V = x+y+12)
    (right : y = 2*p1-q1) (slack : s = 16-x-2*y) :
    ∃ k : Int, 2*k = s+3*q0 ∧
      k + q1 + 3*E + 6*B + 2*R + T + 4*w + 2*U + V + p1 = 14 := by
  refine ⟨14 - (q1 + 3*E + 6*B + 2*R + T + 4*w + 2*U + V + p1), ?_⟩
  omega

theorem slackOffPath (k q0 s : Int) (eq : 2*k = s+3*q0)
    (hq : 0 ≤ q0) (hs : 0 < s) (residue : s % 3 = 0) :
    3 ≤ k ∧ k % 3 = 0 := by omega

theorem slackOnPath (k q0 s m : Int) (eq : 2*k = s+3*q0)
    (hq : 0 ≤ q0) (hm : 1 ≤ m)
    (exit : (0 < q0 ∧ m < s ∧ (s-m) % 3 = 0) ∨
      (2*m < s ∧ (s-2*m) % 3 = 0)) : 4 ≤ k := by omega

theorem needInput (B E R p1 : Int)
    (nn : 0 ≤ E ∧ 0 ≤ R ∧ 0 ≤ p1)
    (cap : 3*E + 2*R + p1 ≤ 3) (small : B ≤ 1)
    (first : p1 = 0 → 0 < E ∧ 2 ≤ B+R) : 0 < p1 := by omega

theorem twinOrPath (k B E R T V q1 p1 : Int)
    (nn : 0 ≤ R ∧ 0 ≤ T ∧ 0 ≤ V ∧ 0 ≤ q1 ∧ 0 ≤ p1)
    (cost : k + q1 + 3*E + 6*B + 2*R + T + V + p1 = 14)
    (center : 1 ≤ B) (escape : 1 ≤ E)
    (low : 3 ≤ k ∧ 4 ≤ k+V)
    (first : p1 = 0 → 0 < E ∧ 2 ≤ B+R) :
    B = 1 ∧ E = 1 ∧ R = 0 ∧ T = 0 ∧ V ≤ 1 ∧ q1 = 0 ∧ p1 = 1 := by
  have narrow : 3*E + 2*R + p1 ≤ 4 := by omega
  have small : B = 1 := by omega
  have r : R = 0 := by omega
  have e : E = 1 := by omega
  have inp : 0 < p1 := by omega
  omega

theorem twinOrPathImpossible (a1 e1 b1 v1 d1 : Int)
    (nn : 0 ≤ a1 ∧ 0 ≤ e1 ∧ 0 ≤ b1 ∧ 0 ≤ v1)
    (cap : e1 ≤ 1 ∧ b1 ≤ 1 ∧ v1 ≤ 1)
    (exit0 : 0 < (1-e1)+b1) (exit1 : 0 < e1+(1-b1))
    (hub : d1 = 2*e1 + 2*a1 - b1)
    (twin : 1 = 2*d1-e1+v1-2) : False := by omega

theorem hubOrCenter (k B E R T w U q1 p1 d1 t1 e1 : Int)
    (nn : 0 ≤ B ∧ 0 ≤ E ∧ 0 ≤ R ∧ 0 ≤ T ∧ 0 ≤ w ∧ 0 ≤ U ∧ 0 ≤ q1 ∧ 0 ≤ p1)
    (parts : 0 ≤ t1 ∧ t1 ≤ T ∧ 0 ≤ e1 ∧ e1 ≤ E)
    (cost : k + q1 + 3*E + 6*B + 2*R + T + 4*w + 2*U + p1 = 14)
    (dest : 0 < w+U) (center : 2 ≤ 2*B+w)
    (low : 3 ≤ k ∧ k % 3 = 0)
    (first : p1 = 0 → 0 < E ∧ 2 ≤ B+R)
    (twin : p1 = 2*q1+2*d1+t1-e1-2) :
    k = 3 ∧ E = 0 ∧ R = 0 ∧ q1+T+p1 = 3 ∧
    ((w = 2 ∧ B = 0 ∧ U = 0) ∨ (w = 0 ∧ B = 1 ∧ U = 1)) := by
  have base : 8 ≤ 6*B+4*w+2*U := by omega
  have inp := needInput B E R p1 (by omega) (by omega) (by omega) first
  have e : E = 0 := by omega
  have even : 2 ≤ q1+T+p1 := by omega
  clear twin first parts
  have top : 6*B+4*w+2*U ≤ 9 := by omega
  have tight : 6*B+4*w+2*U = 8 := by omega
  have two : w = 0 ∨ w = 2 := by omega
  omega

theorem hubsMatch (b1 u1 : Int)
    (exit0 : 0 < b1+(1-u1)) (exit1 : 0 < (1-b1)+u1) : b1 = u1 := by omega

theorem hubOrCenterImpossible (s q0 q1 t0 t1 p1 a0 a1 d0 d1 : Int)
    (nn : 0 ≤ q0 ∧ 0 ≤ q1 ∧ 0 ≤ t0 ∧ 0 ≤ t1 ∧ 0 ≤ a0 ∧ 0 ≤ a1)
    (slack : s+3*q0 = 6)
    (hubs : a0+a1 = 1 ∧ d0 = 2*a0 ∧ d1 = 2*a1)
    (cost : q1+t0+t1+p1 = 3)
    (twin : p1 = 2*q1+2*d1+t1-2)
    (exit1 : 0 < d1 ∨ 6 < s)
    (leave : 0 < t0 → 0 < d0+q0)
    (exit0 : 0 < q0 → 0 < d0 ∨ 3 < s) : False := by omega

#print axioms splitBudget
#print axioms slackOffPath
#print axioms slackOnPath
#print axioms needInput
#print axioms twinOrPath
#print axioms twinOrPathImpossible
#print axioms hubOrCenter
#print axioms hubsMatch
#print axioms hubOrCenterImpossible

/- A single theorem from balances, the slack bounds and six cuts.
   Each pair of subscripts refers to the two sides. We need the
   balance of the right twins only. The manuscript derives
   all hypotheses from a hypothetical successful sequence. -/
set_option maxHeartbeats 600000 in
theorem noRestrictedFlow
    (s k B E R T U V w q0 q1 p1 a0 a1 b0 b1 e0 e1 r0 r1 t0 t1
      u0 u1 v0 v1 d0 d1 : Int)
    (nn : 0 ≤ w ∧ 0 ≤ q0 ∧ 0 ≤ q1 ∧ 0 ≤ p1 ∧ 0 ≤ a0 ∧ 0 ≤ a1 ∧
          0 ≤ b0 ∧ 0 ≤ b1 ∧ 0 ≤ e0 ∧ 0 ≤ e1 ∧ 0 ≤ r0 ∧ 0 ≤ r1 ∧
          0 ≤ t0 ∧ 0 ≤ t1 ∧ 0 ≤ u0 ∧ 0 ≤ u1 ∧ 0 ≤ v0 ∧ 0 ≤ v1)
    (sums : B = b0+b1 ∧ E = e0+e1 ∧ R = r0+r1 ∧ T = t0+t1 ∧ U = u0+u1 ∧ V = v0+v1)
    (slack : s+3*q0 = 2*k)
    (cost : k + q1 + 3*E + 6*B + 2*R + T + 4*w + 2*U + V + p1 = 14)
    (bal : a0+a1+1 = 2*B+w) (last : 1 ≤ a0+a1)
    (hubs : d0 = 2*(e0+a0+r0)-b0-r1+u0 ∧ d1 = 2*(e1+a1+r1)-b1-r0+u1)
    (twin : p1 = 2*(q1+d1)+t1-e1+v1-2)
    (first : p1 = 0 → 0 < E ∧ 2 ≤ B+R)
    (destination : 0 < w+U → V = 0)
    (onPath : w+U+V = 0 → 4 ≤ k)
    (offPath : 0 < w+U+V → 3 ≤ k ∧ k % 3 = 0)
    (triangle : 0 < E+w+U)
    (left : 0 < e0+r0+b1+w+u0) (right : 0 < e1+r1+b0+w+u1)
    (leave : 0 < t0 → 0 < d0+q0+v0)
    (port0 : 0 < w+U → 0 < q0 → 0 < d0 ∨ 3 < s)
    (port1 : 0 < w+U → 0 < d1 ∨ 6 < s) : False := by
  have bounds : 0 ≤ B ∧ 0 ≤ E ∧ 0 ≤ R ∧ 0 ≤ T ∧ 0 ≤ U ∧ 0 ≤ V ∧ t1 ≤ T ∧ e1 ≤ E := by
    clear slack cost bal last hubs twin first destination onPath offPath triangle left right leave port0 port1
    omega
  have core : (0 < w+U ∧ V = 0 ∧ 3 ≤ k ∧ k % 3 = 0) ∨
      (w = 0 ∧ U = 0 ∧ 3 ≤ k ∧ 4 ≤ k+V) := by
    clear sums slack cost bal last hubs twin first triangle left right leave port0 port1
    by_cases h : 0 < w+U
    · exact .inl ⟨h, destination h, offPath (by omega)⟩
    · right
      by_cases path : w+U+V = 0
      · have := onPath path
        omega
      · have := offPath (by omega)
        omega
  clear destination onPath offPath
  rcases core with ⟨dest,hv,low⟩ | ⟨hw,hu,low⟩
  · have vv : v0 = 0 ∧ v1 = 0 := by
      clear cost bal last hubs twin first left right triangle leave port0 port1
      omega
    obtain ⟨hv0,hv1⟩ := vv
    have tc : p1 = 2*q1+2*d1+t1-e1-2 := by simpa [hv1, Int.mul_add] using twin
    have main := hubOrCenter k B E R T w U q1 p1 d1 t1 e1
      ⟨bounds.1,bounds.2.1,bounds.2.2.1,bounds.2.2.2.1,nn.1,bounds.2.2.2.2.1,nn.2.2.1,nn.2.2.2.1⟩
      (by clear cost sums bal last hubs twin first left right triangle leave port0 port1 tc; omega)
      (by simpa [hv] using cost) dest (by rw [← bal]; exact Int.add_le_add_right last 1) low first tc
    clear cost first twin triangle
    obtain ⟨hk, he, hr, total, options⟩ := main
    have bits : e0 = 0 ∧ e1 = 0 ∧ r0 = 0 ∧ r1 = 0 := by
      clear hubs bal left right leave port0 port1 tc
      omega
    have match1 : b1 = u1 := by
      clear hubs bal leave port0 port1 tc
      rcases options with h | h
      · omega
      · apply hubsMatch <;> omega
    have out0 := port0 dest
    have out1 := port1 dest
    clear port0 port1 left right
    have leave0 : 0 < t0 → 0 < d0+q0 := by simpa [hv0] using leave
    exact hubOrCenterImpossible s q0 q1 t0 t1 p1 a0 a1 d0 d1
      (by clear hubs bal tc; omega) (by rw [slack,hk]; decide) (by clear tc; omega)
      (by clear hubs bal tc; omega) (by simpa [bits.2.1] using tc) out1 leave0 out0
  · clear leave port0 port1
    have main := twinOrPath k B E R T V q1 p1
      (by clear cost sums bal last hubs twin first left right triangle; omega)
      (by simpa [hw, hu] using cost)
      (by clear cost sums hubs twin first left right triangle; omega)
      (by simpa [hw, hu] using triangle) low first
    clear cost first triangle
    obtain ⟨hb,he,hr,ht,hv,hq,hp⟩ := main
    exact twinOrPathImpossible a1 e1 b1 v1 d1
      (by clear hubs bal twin left right; omega) (by clear hubs bal twin left right; omega)
      (by clear hubs bal twin; omega) (by clear hubs bal twin; omega)
      (by clear bal twin left right; omega) (by clear hubs bal left right; omega)
#print axioms noRestrictedFlow
end TwoDiamond
