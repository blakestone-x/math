module
public import LX9Leaves0
public import LX9Leaves1
public import LX9Leaves2
public import LX9Leaves3
public import LX9Leaves4
public import LX9Leaves5
public import LX9Leaves6
public import LX9Leaves7
@[expose] public section
namespace LX9

theorem node0 (x : Point) (hx : Sat ([⟨20,200,100,230⟩,⟨0,20,-100,10⟩,⟨-1880,-4100,-3940,-3460⟩,⟨-3580,-6700,-6100,-6035⟩,⟨1220,3380,-1040,3215⟩,⟨-1480,-700,-940,-1460⟩,⟨-4180,-1800,-1700,-3310⟩,⟨0,20,0,15⟩,⟨-20,0,0,-5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨620,1400,1100,2470⟩) hx
  · exact leaf0 x
  · exact leaf1 x

theorem node1 (x : Point) (hx : Sat ([⟨0,20,-100,10⟩,⟨-1880,-4100,-3940,-3460⟩,⟨-3580,-6700,-6100,-6035⟩,⟨1220,3380,-1040,3215⟩,⟨-1480,-700,-940,-1460⟩,⟨-4180,-1800,-1700,-3310⟩,⟨0,20,0,15⟩,⟨-20,0,0,-5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨20,200,100,230⟩) hx
  · exact node0 x
  · exact leaf2 x

theorem node2 (x : Point) (hx : Sat ([⟨-1880,-4100,-3940,-3460⟩,⟨-3580,-6700,-6100,-6035⟩,⟨1220,3380,-1040,3215⟩,⟨-1480,-700,-940,-1460⟩,⟨-4180,-1800,-1700,-3310⟩,⟨0,20,0,15⟩,⟨-20,0,0,-5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨0,20,-100,10⟩) hx
  · exact node1 x
  · exact leaf3 x

theorem node3 (x : Point) (hx : Sat ([⟨-3580,-6700,-6100,-6035⟩,⟨1220,3380,-1040,3215⟩,⟨-1480,-700,-940,-1460⟩,⟨-4180,-1800,-1700,-3310⟩,⟨0,20,0,15⟩,⟨-20,0,0,-5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-1880,-4100,-3940,-3460⟩) hx
  · exact node2 x
  · exact leaf4 x

theorem node4 (x : Point) (hx : Sat ([⟨1220,3380,-1040,3215⟩,⟨-1480,-700,-940,-1460⟩,⟨-4180,-1800,-1700,-3310⟩,⟨0,20,0,15⟩,⟨-20,0,0,-5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-3580,-6700,-6100,-6035⟩) hx
  · exact node3 x
  · exact leaf5 x

theorem node5 (x : Point) (hx : Sat ([⟨-1480,-700,-940,-1460⟩,⟨-4180,-1800,-1700,-3310⟩,⟨0,20,0,15⟩,⟨-20,0,0,-5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨1220,3380,-1040,3215⟩) hx
  · exact node4 x
  · exact leaf6 x

theorem node6 (x : Point) (hx : Sat ([⟨-4180,-1800,-1700,-3310⟩,⟨0,20,0,15⟩,⟨-20,0,0,-5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-1480,-700,-940,-1460⟩) hx
  · exact node5 x
  · exact leaf7 x

theorem node7 (x : Point) (hx : Sat ([⟨0,20,0,15⟩,⟨-20,0,0,-5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-4180,-1800,-1700,-3310⟩) hx
  · exact node6 x
  · exact leaf8 x

theorem node8 (x : Point) (hx : Sat ([⟨-20,0,0,-5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨0,20,0,15⟩) hx
  · exact node7 x
  · exact leaf9 x

theorem node9 (x : Point) (hx : Sat ([⟨-340,3100,800,2095⟩,⟨-20,-200,-100,-190⟩,⟨-620,-1400,-1100,-1750⟩,⟨-3580,-6700,-6100,-9155⟩,⟨20,0,0,5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨0,20,-100,-90⟩) hx
  · exact leaf11 x
  · exact leaf12 x

theorem node10 (x : Point) (hx : Sat ([⟨-20,-200,-100,-190⟩,⟨-620,-1400,-1100,-1750⟩,⟨-3580,-6700,-6100,-9155⟩,⟨20,0,0,5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨340,-3100,-800,-2095⟩) hx
  · exact leaf10 x
  · exact node9 x

theorem node11 (x : Point) (hx : Sat ([⟨-3580,-6700,-6100,-9745⟩,⟨20,200,100,190⟩,⟨-620,-1400,-1100,-1750⟩,⟨-3580,-6700,-6100,-9155⟩,⟨20,0,0,5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨0,-20,100,90⟩) hx
  · exact leaf14 x
  · exact leaf15 x

theorem node12 (x : Point) (hx : Sat ([⟨20,200,100,190⟩,⟨-620,-1400,-1100,-1750⟩,⟨-3580,-6700,-6100,-9155⟩,⟨20,0,0,5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨3580,6700,6100,9745⟩) hx
  · exact leaf13 x
  · exact node11 x

theorem node13 (x : Point) (hx : Sat ([⟨-620,-1400,-1100,-1750⟩,⟨-3580,-6700,-6100,-9155⟩,⟨20,0,0,5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-20,-200,-100,-190⟩) hx
  · exact node10 x
  · exact node12 x

theorem node14 (x : Point) (hx : Sat ([⟨-3580,-6700,-6100,-9155⟩,⟨20,0,0,5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-620,-1400,-1100,-1750⟩) hx
  · exact node13 x
  · exact leaf16 x

theorem node15 (x : Point) (hx : Sat ([⟨20,0,0,5⟩,⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-3580,-6700,-6100,-9155⟩) hx
  · exact node14 x
  · exact leaf17 x

theorem node16 (x : Point) (hx : Sat ([⟨-120,700,140,460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-20,0,0,-5⟩) hx
  · exact node8 x
  · exact node15 x

theorem node17 (x : Point) (hx : Sat ([⟨120,-700,-140,-460⟩,⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨0,-20,100,90⟩) hx
  · exact leaf18 x
  · exact leaf19 x

theorem node18 (x : Point) (hx : Sat ([⟨-340,3100,800,2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-120,700,140,460⟩) hx
  · exact node16 x
  · exact node17 x

theorem node19 (x : Point) (hx : Sat ([⟨-1220,-3380,1040,-1565⟩,⟨340,-3100,-800,-2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-780,-620,760,-135⟩) hx
  · exact leaf20 x
  · exact leaf21 x

theorem node20 (x : Point) (hx : Sat ([⟨340,-3100,-800,-2265⟩,⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-1220,-3380,1040,-1565⟩) hx
  · exact node19 x
  · exact leaf22 x

theorem node21 (x : Point) (hx : Sat ([⟨-820,6620,1440,4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-340,3100,800,2265⟩) hx
  · exact node18 x
  · exact node20 x

theorem node22 (x : Point) (hx : Sat ([⟨1880,4100,3940,8340⟩,⟨620,1400,1100,2770⟩,⟨40,220,200,399⟩,⟨-260,-400,100,-280⟩,⟨-340,-500,200,-305⟩,⟨-4180,-1800,-1700,-3410⟩,⟨-20,0,0,-5⟩,⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨3580,6700,6100,13925⟩) hx
  · exact leaf23 x
  · exact leaf24 x

theorem node23 (x : Point) (hx : Sat ([⟨620,1400,1100,2770⟩,⟨40,220,200,399⟩,⟨-260,-400,100,-280⟩,⟨-340,-500,200,-305⟩,⟨-4180,-1800,-1700,-3410⟩,⟨-20,0,0,-5⟩,⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨1880,4100,3940,8340⟩) hx
  · exact node22 x
  · exact leaf25 x

theorem node24 (x : Point) (hx : Sat ([⟨40,220,200,399⟩,⟨-260,-400,100,-280⟩,⟨-340,-500,200,-305⟩,⟨-4180,-1800,-1700,-3410⟩,⟨-20,0,0,-5⟩,⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨620,1400,1100,2770⟩) hx
  · exact node23 x
  · exact leaf26 x

theorem node25 (x : Point) (hx : Sat ([⟨-260,-400,100,-280⟩,⟨-340,-500,200,-305⟩,⟨-4180,-1800,-1700,-3410⟩,⟨-20,0,0,-5⟩,⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨40,220,200,399⟩) hx
  · exact node24 x
  · exact leaf27 x

theorem node26 (x : Point) (hx : Sat ([⟨-340,-500,200,-305⟩,⟨-4180,-1800,-1700,-3410⟩,⟨-20,0,0,-5⟩,⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-260,-400,100,-280⟩) hx
  · exact node25 x
  · exact leaf28 x

theorem node27 (x : Point) (hx : Sat ([⟨260,400,-100,280⟩,⟨20,200,100,210⟩,⟨340,500,-200,305⟩,⟨-4180,-1800,-1700,-3410⟩,⟨-20,0,0,-5⟩,⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨620,1400,1100,1850⟩) hx
  · exact leaf29 x
  · exact leaf30 x

theorem node28 (x : Point) (hx : Sat ([⟨20,200,100,210⟩,⟨340,500,-200,305⟩,⟨-4180,-1800,-1700,-3410⟩,⟨-20,0,0,-5⟩,⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨260,400,-100,280⟩) hx
  · exact node27 x
  · exact leaf31 x

theorem node29 (x : Point) (hx : Sat ([⟨340,500,-200,305⟩,⟨-4180,-1800,-1700,-3410⟩,⟨-20,0,0,-5⟩,⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨20,200,100,210⟩) hx
  · exact node28 x
  · exact leaf32 x

theorem node30 (x : Point) (hx : Sat ([⟨-4180,-1800,-1700,-3410⟩,⟨-20,0,0,-5⟩,⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-340,-500,200,-305⟩) hx
  · exact node26 x
  · exact node29 x

theorem node31 (x : Point) (hx : Sat ([⟨-20,0,0,-5⟩,⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-4180,-1800,-1700,-3410⟩) hx
  · exact node30 x
  · exact leaf33 x

theorem node32 (x : Point) (hx : Sat ([⟨-780,-620,760,-135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-20,0,0,-5⟩) hx
  · exact node31 x
  · exact leaf34 x

theorem node33 (x : Point) (hx : Sat ([⟨-1880,-4100,-3940,-5680⟩,⟨-3580,-6700,-6100,-9155⟩,⟨780,620,-760,135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-40,-220,-200,-281⟩) hx
  · exact leaf35 x
  · exact leaf36 x

theorem node34 (x : Point) (hx : Sat ([⟨-3580,-6700,-6100,-9155⟩,⟨780,620,-760,135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-1880,-4100,-3940,-5680⟩) hx
  · exact node33 x
  · exact leaf37 x

theorem node35 (x : Point) (hx : Sat ([⟨780,620,-760,135⟩,⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-3580,-6700,-6100,-9155⟩) hx
  · exact node34 x
  · exact leaf38 x

theorem node36 (x : Point) (hx : Sat ([⟨-1380,1260,1360,1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-780,-620,760,-135⟩) hx
  · exact node32 x
  · exact node35 x

theorem node37 (x : Point) (hx : Sat ([⟨1380,-1260,-1360,-1545⟩,⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-6820,-3700,-4300,-10665⟩) hx
  · exact leaf39 x
  · exact leaf40 x

theorem node38 (x : Point) (hx : Sat ([⟨-2820,1820,2240,2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-1380,1260,1360,1545⟩) hx
  · exact node36 x
  · exact node37 x

theorem node39 (x : Point) (hx : Sat ([⟨4180,1800,1700,6070⟩,⟨2820,-1820,-2240,-2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨6820,3700,4300,12155⟩) hx
  · exact leaf41 x
  · exact leaf42 x

theorem node40 (x : Point) (hx : Sat ([⟨2820,-1820,-2240,-2025⟩,⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨4180,1800,1700,6070⟩) hx
  · exact node39 x
  · exact leaf43 x

theorem node41 (x : Point) (hx : Sat ([⟨820,-6620,-1440,-4545⟩,⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-2820,1820,2240,2025⟩) hx
  · exact node38 x
  · exact node40 x

theorem node42 (x : Point) (hx : Sat ([⟨-6820,-3700,-4300,-6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-820,6620,1440,4545⟩) hx
  · exact node21 x
  · exact node41 x

theorem node43 (x : Point) (hx : Sat ([⟨-6820,-3700,-4300,-2665⟩,⟨20,200,100,130⟩,⟨-340,3100,800,1465⟩,⟨-820,6620,1440,3105⟩,⟨-20,0,0,-5⟩,⟨40,220,200,179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-4180,-1800,-1700,-1610⟩) hx
  · exact leaf44 x
  · exact leaf45 x

theorem node44 (x : Point) (hx : Sat ([⟨20,200,100,130⟩,⟨-340,3100,800,1465⟩,⟨-820,6620,1440,3105⟩,⟨-20,0,0,-5⟩,⟨40,220,200,179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-6820,-3700,-4300,-2665⟩) hx
  · exact node43 x
  · exact leaf46 x

theorem node45 (x : Point) (hx : Sat ([⟨-340,3100,800,1465⟩,⟨-820,6620,1440,3105⟩,⟨-20,0,0,-5⟩,⟨40,220,200,179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨20,200,100,130⟩) hx
  · exact node44 x
  · exact leaf47 x

theorem node46 (x : Point) (hx : Sat ([⟨-820,6620,1440,3105⟩,⟨-20,0,0,-5⟩,⟨40,220,200,179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-340,3100,800,1465⟩) hx
  · exact node45 x
  · exact leaf48 x

theorem node47 (x : Point) (hx : Sat ([⟨-20,0,0,-5⟩,⟨40,220,200,179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-820,6620,1440,3105⟩) hx
  · exact node46 x
  · exact leaf49 x

theorem node48 (x : Point) (hx : Sat ([⟨620,1400,1100,750⟩,⟨20,0,0,5⟩,⟨40,220,200,179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨3580,6700,6100,3645⟩) hx
  · exact leaf50 x
  · exact leaf51 x

theorem node49 (x : Point) (hx : Sat ([⟨20,0,0,5⟩,⟨40,220,200,179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨620,1400,1100,750⟩) hx
  · exact node48 x
  · exact leaf52 x

theorem node50 (x : Point) (hx : Sat ([⟨40,220,200,179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-20,0,0,-5⟩) hx
  · exact node47 x
  · exact node49 x

theorem node51 (x : Point) (hx : Sat ([⟨-820,6620,1440,2695⟩,⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨-40,-220,-200,-179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨260,400,-100,280⟩) hx
  · exact leaf54 x
  · exact leaf55 x

theorem node52 (x : Point) (hx : Sat ([⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨-40,-220,-200,-179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨820,-6620,-1440,-2695⟩) hx
  · exact leaf53 x
  · exact node51 x

theorem node53 (x : Point) (hx : Sat ([⟨-120,700,140,260⟩,⟨0,-20,0,-5⟩,⟨-40,-220,-200,-179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨260,400,-100,280⟩) hx
  · exact leaf56 x
  · exact leaf57 x

theorem node54 (x : Point) (hx : Sat ([⟨0,-20,0,-5⟩,⟨-40,-220,-200,-179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨120,-700,-140,-260⟩) hx
  · exact node52 x
  · exact node53 x

theorem node55 (x : Point) (hx : Sat ([⟨-40,-220,-200,-179⟩,⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨0,-20,0,-5⟩) hx
  · exact node54 x
  · exact leaf58 x

theorem node56 (x : Point) (hx : Sat ([⟨-1380,1260,1360,285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨40,220,200,179⟩) hx
  · exact node50 x
  · exact node55 x

theorem node57 (x : Point) (hx : Sat ([⟨340,-3100,-800,-1295⟩,⟨120,-700,-140,-260⟩,⟨1380,-1260,-1360,-285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨820,-6620,-1440,-2695⟩) hx
  · exact leaf59 x
  · exact leaf60 x

theorem node58 (x : Point) (hx : Sat ([⟨120,-700,-140,-260⟩,⟨1380,-1260,-1360,-285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨340,-3100,-800,-1295⟩) hx
  · exact node57 x
  · exact leaf61 x

theorem node59 (x : Point) (hx : Sat ([⟨1380,-1260,-1360,-285⟩,⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨120,-700,-140,-260⟩) hx
  · exact node58 x
  · exact leaf62 x

theorem node60 (x : Point) (hx : Sat ([⟨-2820,1820,2240,205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-1380,1260,1360,285⟩) hx
  · exact node56 x
  · exact node59 x

theorem node61 (x : Point) (hx : Sat ([⟨1880,4100,3940,6460⟩,⟨0,-20,100,90⟩,⟨-620,-1400,-1100,-650⟩,⟨-3580,-6700,-6100,-3055⟩,⟨-20,-200,-100,-90⟩,⟨-1220,-3380,1040,-345⟩,⟨820,-6620,-1440,-2695⟩,⟨340,-3100,-800,-1295⟩,⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨3580,6700,6100,10345⟩) hx
  · exact leaf63 x
  · exact leaf64 x

theorem node62 (x : Point) (hx : Sat ([⟨0,-20,100,90⟩,⟨-620,-1400,-1100,-650⟩,⟨-3580,-6700,-6100,-3055⟩,⟨-20,-200,-100,-90⟩,⟨-1220,-3380,1040,-345⟩,⟨820,-6620,-1440,-2695⟩,⟨340,-3100,-800,-1295⟩,⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨1880,4100,3940,6460⟩) hx
  · exact node61 x
  · exact leaf65 x

theorem node63 (x : Point) (hx : Sat ([⟨-620,-1400,-1100,-650⟩,⟨-3580,-6700,-6100,-3055⟩,⟨-20,-200,-100,-90⟩,⟨-1220,-3380,1040,-345⟩,⟨820,-6620,-1440,-2695⟩,⟨340,-3100,-800,-1295⟩,⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨0,-20,100,90⟩) hx
  · exact node62 x
  · exact leaf66 x

theorem node64 (x : Point) (hx : Sat ([⟨-3580,-6700,-6100,-3055⟩,⟨-20,-200,-100,-90⟩,⟨-1220,-3380,1040,-345⟩,⟨820,-6620,-1440,-2695⟩,⟨340,-3100,-800,-1295⟩,⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-620,-1400,-1100,-650⟩) hx
  · exact node63 x
  · exact leaf67 x

theorem node65 (x : Point) (hx : Sat ([⟨-20,-200,-100,-90⟩,⟨-1220,-3380,1040,-345⟩,⟨820,-6620,-1440,-2695⟩,⟨340,-3100,-800,-1295⟩,⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-3580,-6700,-6100,-3055⟩) hx
  · exact node64 x
  · exact leaf68 x

theorem node66 (x : Point) (hx : Sat ([⟨-1220,-3380,1040,-345⟩,⟨820,-6620,-1440,-2695⟩,⟨340,-3100,-800,-1295⟩,⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-20,-200,-100,-90⟩) hx
  · exact node65 x
  · exact leaf69 x

theorem node67 (x : Point) (hx : Sat ([⟨820,-6620,-1440,-2695⟩,⟨340,-3100,-800,-1295⟩,⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-1220,-3380,1040,-345⟩) hx
  · exact node66 x
  · exact leaf70 x

theorem node68 (x : Point) (hx : Sat ([⟨340,-3100,-800,-1295⟩,⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨820,-6620,-1440,-2695⟩) hx
  · exact node67 x
  · exact leaf71 x

theorem node69 (x : Point) (hx : Sat ([⟨-340,3100,800,1295⟩,⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-1880,-4100,-3940,-1580⟩) hx
  · exact leaf72 x
  · exact leaf73 x

theorem node70 (x : Point) (hx : Sat ([⟨120,-700,-140,-260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨340,-3100,-800,-1295⟩) hx
  · exact node68 x
  · exact node69 x

theorem node71 (x : Point) (hx : Sat ([⟨-120,700,140,260⟩,⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-1880,-4100,-3940,-1580⟩) hx
  · exact leaf74 x
  · exact leaf75 x

theorem node72 (x : Point) (hx : Sat ([⟨0,-20,0,-5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨120,-700,-140,-260⟩) hx
  · exact node70 x
  · exact node71 x

theorem node73 (x : Point) (hx : Sat ([⟨-3580,-6700,-6100,-2455⟩,⟨0,20,0,5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-1880,-4100,-3940,-1580⟩) hx
  · exact leaf76 x
  · exact leaf77 x

theorem node74 (x : Point) (hx : Sat ([⟨0,20,0,5⟩,⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-3580,-6700,-6100,-2455⟩) hx
  · exact node73 x
  · exact leaf78 x

theorem node75 (x : Point) (hx : Sat ([⟨2820,-1820,-2240,-205⟩,⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨0,-20,0,-5⟩) hx
  · exact node72 x
  · exact node74 x

theorem node76 (x : Point) (hx : Sat ([⟨6820,3700,4300,6965⟩] ++ cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-2820,1820,2240,205⟩) hx
  · exact node60 x
  · exact node75 x

theorem node77 (x : Point) (hx : Sat (cubeRows) x) : CoverResult baseRows x := by
  apply cover_node (r:=⟨-6820,-3700,-4300,-6965⟩) hx
  · exact node42 x
  · exact node76 x

theorem cover_cube (x : Point) (hx : Sat cubeRows x) : CoverResult baseRows x := node77 x hx
#print axioms cover_cube
end LX9
