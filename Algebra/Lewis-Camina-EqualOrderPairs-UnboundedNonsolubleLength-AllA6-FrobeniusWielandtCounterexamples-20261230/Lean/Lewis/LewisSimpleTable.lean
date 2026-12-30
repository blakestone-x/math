import LewisTable
namespace Lewis
set_option maxRecDepth 10000
set_option maxHeartbeats 0
def witCode (i : Nat) : Nat :=
 match i / 10 with
 | 0 => (#[0,25,358,695,310,745,92,359,1122,102] : Array Nat)[i%10]!
 | 1 => (#[1127,1078,335,1079,1712,255,1623,1306,1636,1233] : Array Nat)[i%10]!
 | 2 => (#[317,1718,50,1238,355,1030,2100,670,2023,2026] : Array Nat)[i%10]!
 | 3 => (#[2145,2065,677,2106,2108,1797,2110,674,2057,2044] : Array Nat)[i%10]!
 | 4 => (#[1730,676,717,2127,2049,770,1774,349,1780,707] : Array Nat)[i%10]!
 | 5 => (#[1736,1158,1631,1166,1665,2148,1783,159,1216,1728] : Array Nat)[i%10]!
 | 6 => (#[250,1437,1230,1748,2068,2147,2120,1427,1721,175] : Array Nat)[i%10]!
 | 7 => (#[2144,1167,336,1640,269,1357,2039,354,1434,1667] : Array Nat)[i%10]!
 | 8 => (#[1075,1069,1965,1414,2104,1634,2154,330,2153,1398] : Array Nat)[i%10]!
 | 9 => (#[1626,344,1390,314,1324,316,1428,1329,1221,1786] : Array Nat)[i%10]!
 | 10 => (#[327,1426,1361,161,1617,2157,1304,164,1961,1787] : Array Nat)[i%10]!
 | 11 => (#[1417,1388,1232,1749,1313,1964,1775,1799,331,1393] : Array Nat)[i%10]!
 | 12 => (#[1051,2159,235,1688,1784,93,2140,237,1423,2128] : Array Nat)[i%10]!
 | 13 => (#[2035,1723,160,1671,1773,719,1433,1713,975,1218] : Array Nat)[i%10]!
 | 14 => (#[1396,1625,2134,1217,2037,1776,2017,2117,1047,1549] : Array Nat)[i%10]!
 | 15 => (#[1790,1794,2055,644,1430,2152,1973,1719,646,633] : Array Nat)[i%10]!
 | 16 => (#[2046,1788,639,1034,2146,700,1397,812,1036,325] : Array Nat)[i%10]!
 | 17 => (#[2156,1779,687,1308,1796,595,2122,657,1766,597] : Array Nat)[i%10]!
 | 18 => (#[985,663,881,660,2126,1439,713,1376,1389,1729] : Array Nat)[i%10]!
 | 19 => (#[971,1415,671,822,884,672,1382,326,2138,1055] : Array Nat)[i%10]!
 | 20 => (#[696,710,1778,1380,1317,697,2008,2155,1424,659] : Array Nat)[i%10]!
 | 21 => (#[813,1763,655,1793,1795,1018,2119,665,955,705] : Array Nat)[i%10]!
 | 22 => (#[880,661,1337,703,2150,1432,647,656,1347,1759] : Array Nat)[i%10]!
 | 23 => (#[1004,2130,1637,1335,1391,251,957,324,1307,1037] : Array Nat)[i%10]!
 | 24 => (#[1407,2056,2158,270,690,1798,1557,298,1425,692] : Array Nat)[i%10]!
 | 25 => (#[1231,1745,2070,1353,1710,1436,1419,1064,1045,2131] : Array Nat)[i%10]!
 | 26 => (#[1359,1771,879,2124,259,1403,1395,265,1056,1322] : Array Nat)[i%10]!
 | 27 => (#[2112,1683,2042,284,1691,1752,2086,1262,1770,329] : Array Nat)[i%10]!
 | 28 => (#[1418,691,2101,2135,1765,1624,2125,1049,1046,1358] : Array Nat)[i%10]!
 | 29 => (#[895,1791,1050,2151,970,2085,1074,1767,2064,2132] : Array Nat)[i%10]!
 | 30 => (#[1654,1725,2137,2121,1772,1727,2041,2114,1438,718] : Array Nat)[i%10]!
 | 31 => (#[715,1777,2062,1275,2139,1297,1755,712,1385,1720] : Array Nat)[i%10]!
 | 32 => (#[1336,2116,979,989,990,1296,1743,2136,2103,1352] : Array Nat)[i%10]!
 | 33 => (#[589,1257,591,592,1731,1431,569,577,1311,1316] : Array Nat)[i%10]!
 | 34 => (#[1323,1378,2091,1309,1351,1044,1245,1266,1291,594] : Array Nat)[i%10]!
 | 35 => (#[1392,1348,1224,1344,1638,1741,1381,1301,1237,1383] : Array Nat)[i%10]!
 | _ => 0
def repCode (i : Nat) : Nat := (#[1,3,5,8,14,26] : Array Nat)[i]!
def repPred (i : Nat) := repCode (witCode i / 360)
def conjPred (i : Nat) := witCode i % 360
def ConjGood (i : Nat) : Prop := i=0 ∨ repPred i < 360 ∧ ∀ x : Fin 10,
  row i (row (conjPred i) x) = row (conjPred i) (row (repPred i) x)
instance (i : Nat) : Decidable (ConjGood i) := by unfold ConjGood; infer_instance
theorem conjCert0 : ∀ i : Fin 10, ConjGood (0*10+i.val) := by decide
theorem conjCert1 : ∀ i : Fin 10, ConjGood (1*10+i.val) := by decide
theorem conjCert2 : ∀ i : Fin 10, ConjGood (2*10+i.val) := by decide
theorem conjCert3 : ∀ i : Fin 10, ConjGood (3*10+i.val) := by decide
theorem conjCert4 : ∀ i : Fin 10, ConjGood (4*10+i.val) := by decide
theorem conjCert5 : ∀ i : Fin 10, ConjGood (5*10+i.val) := by decide
theorem conjCert6 : ∀ i : Fin 10, ConjGood (6*10+i.val) := by decide
theorem conjCert7 : ∀ i : Fin 10, ConjGood (7*10+i.val) := by decide
theorem conjCert8 : ∀ i : Fin 10, ConjGood (8*10+i.val) := by decide
theorem conjCert9 : ∀ i : Fin 10, ConjGood (9*10+i.val) := by decide
theorem conjCert10 : ∀ i : Fin 10, ConjGood (10*10+i.val) := by decide
theorem conjCert11 : ∀ i : Fin 10, ConjGood (11*10+i.val) := by decide
theorem conjCert12 : ∀ i : Fin 10, ConjGood (12*10+i.val) := by decide
theorem conjCert13 : ∀ i : Fin 10, ConjGood (13*10+i.val) := by decide
theorem conjCert14 : ∀ i : Fin 10, ConjGood (14*10+i.val) := by decide
theorem conjCert15 : ∀ i : Fin 10, ConjGood (15*10+i.val) := by decide
theorem conjCert16 : ∀ i : Fin 10, ConjGood (16*10+i.val) := by decide
theorem conjCert17 : ∀ i : Fin 10, ConjGood (17*10+i.val) := by decide
theorem conjCert18 : ∀ i : Fin 10, ConjGood (18*10+i.val) := by decide
theorem conjCert19 : ∀ i : Fin 10, ConjGood (19*10+i.val) := by decide
theorem conjCert20 : ∀ i : Fin 10, ConjGood (20*10+i.val) := by decide
theorem conjCert21 : ∀ i : Fin 10, ConjGood (21*10+i.val) := by decide
theorem conjCert22 : ∀ i : Fin 10, ConjGood (22*10+i.val) := by decide
theorem conjCert23 : ∀ i : Fin 10, ConjGood (23*10+i.val) := by decide
theorem conjCert24 : ∀ i : Fin 10, ConjGood (24*10+i.val) := by decide
theorem conjCert25 : ∀ i : Fin 10, ConjGood (25*10+i.val) := by decide
theorem conjCert26 : ∀ i : Fin 10, ConjGood (26*10+i.val) := by decide
theorem conjCert27 : ∀ i : Fin 10, ConjGood (27*10+i.val) := by decide
theorem conjCert28 : ∀ i : Fin 10, ConjGood (28*10+i.val) := by decide
theorem conjCert29 : ∀ i : Fin 10, ConjGood (29*10+i.val) := by decide
theorem conjCert30 : ∀ i : Fin 10, ConjGood (30*10+i.val) := by decide
theorem conjCert31 : ∀ i : Fin 10, ConjGood (31*10+i.val) := by decide
theorem conjCert32 : ∀ i : Fin 10, ConjGood (32*10+i.val) := by decide
theorem conjCert33 : ∀ i : Fin 10, ConjGood (33*10+i.val) := by decide
theorem conjCert34 : ∀ i : Fin 10, ConjGood (34*10+i.val) := by decide
theorem conjCert35 : ∀ i : Fin 10, ConjGood (35*10+i.val) := by decide
theorem conjRows (i : Fin 360) : ConjGood i.val := by
  let k := i.val / 10
  let r : Fin 10 := ⟨i.val % 10,Nat.mod_lt _ (by decide)⟩
  have hk : k < 36 := by dsimp [k]; omega
  have hi : i.val = k*10+r.val := by dsimp [k,r]; omega
  rw [hi]
  interval_cases k
  · exact conjCert0 r
  · exact conjCert1 r
  · exact conjCert2 r
  · exact conjCert3 r
  · exact conjCert4 r
  · exact conjCert5 r
  · exact conjCert6 r
  · exact conjCert7 r
  · exact conjCert8 r
  · exact conjCert9 r
  · exact conjCert10 r
  · exact conjCert11 r
  · exact conjCert12 r
  · exact conjCert13 r
  · exact conjCert14 r
  · exact conjCert15 r
  · exact conjCert16 r
  · exact conjCert17 r
  · exact conjCert18 r
  · exact conjCert19 r
  · exact conjCert20 r
  · exact conjCert21 r
  · exact conjCert22 r
  · exact conjCert23 r
  · exact conjCert24 r
  · exact conjCert25 r
  · exact conjCert26 r
  · exact conjCert27 r
  · exact conjCert28 r
  · exact conjCert29 r
  · exact conjCert30 r
  · exact conjCert31 r
  · exact conjCert32 r
  · exact conjCert33 r
  · exact conjCert34 r
  · exact conjCert35 r
def pairCode (r j h : Nat) := (#[161,235,270,331,25,317,284,336,284,287,310,317,310,358,310,359,159,269,243,231,153,158,78,308,303,291,109,185,196,308,336,286,164,255,345,308] : Array Nat)[6*r+2*j+h]!
def pairInv (r j h : Nat) := (#[151,264,299,222,5,317,297,336,297,215,310,317,310,347,310,356,159,106,273,129,153,158,96,185,286,178,245,308,75,185,336,303,155,225,180,185] : Array Nat)[6*r+2*j+h]!
theorem rep_bound : ∀ r : Fin 6, repCode r < 360 := by decide
theorem conjRep_bounds : ∀ i : Fin 360, i.val=0 ∨ witCode i / 360 < 6 := by
  decide
theorem pair_bounds : ∀ r : Fin 6, ∀ j : Fin 3, ∀ h : Fin 2,
    pairCode r j h < 360 ∧ pairInv r j h < 360 := by decide
theorem pair_inv_cert : ∀ r : Fin 6, ∀ j : Fin 3, ∀ h : Fin 2, ∀ x : Fin 10,
    row (pairCode r j h) (row (pairInv r j h) x) = x := by decide
def pairConj (r j h : Nat) (x : Fin 10) :=
  row (pairCode r j h) (row (repCode r) (row (pairInv r j h) x))
theorem pair_prod_cert : ∀ r : Fin 6, ∀ j : Fin 3, ∀ x : Fin 10,
    pairConj r j 0 (pairConj r j 1 x) = gen j x := by decide
end Lewis
#print axioms Lewis.conjCert0
#print axioms Lewis.conjCert1
#print axioms Lewis.conjCert2
#print axioms Lewis.conjCert3
#print axioms Lewis.conjCert4
#print axioms Lewis.conjCert5
#print axioms Lewis.conjCert6
#print axioms Lewis.conjCert7
#print axioms Lewis.conjCert8
#print axioms Lewis.conjCert9
#print axioms Lewis.conjCert10
#print axioms Lewis.conjCert11
#print axioms Lewis.conjCert12
#print axioms Lewis.conjCert13
#print axioms Lewis.conjCert14
#print axioms Lewis.conjCert15
#print axioms Lewis.conjCert16
#print axioms Lewis.conjCert17
#print axioms Lewis.conjCert18
#print axioms Lewis.conjCert19
#print axioms Lewis.conjCert20
#print axioms Lewis.conjCert21
#print axioms Lewis.conjCert22
#print axioms Lewis.conjCert23
#print axioms Lewis.conjCert24
#print axioms Lewis.conjCert25
#print axioms Lewis.conjCert26
#print axioms Lewis.conjCert27
#print axioms Lewis.conjCert28
#print axioms Lewis.conjCert29
#print axioms Lewis.conjCert30
#print axioms Lewis.conjCert31
#print axioms Lewis.conjCert32
#print axioms Lewis.conjCert33
#print axioms Lewis.conjCert34
#print axioms Lewis.conjCert35
#print axioms Lewis.conjRows
#print axioms Lewis.rep_bound
#print axioms Lewis.conjRep_bounds
#print axioms Lewis.pair_bounds
#print axioms Lewis.pair_inv_cert
#print axioms Lewis.pair_prod_cert
