import RiisCombined49Slab12_13C0
import RiisCombined49Slab12_13C1
import RiisCombined49Slab12_13C2
import RiisCombined49Slab12_13C3
import RiisCombined49Slab12_13C4
import RiisCombined49Slab12_13C5
import RiisCombined49Slab12_13C6
import RiisCombined49Slab12_13C7
import RiisCombined49Slab12_13C8
import RiisCombined49Slab12_13C9
import RiisCombined49Slab12_13C10
import RiisCombined49Slab12_13C11
import RiisCombined49Slab12_13C12
import RiisCombined49Slab12_13C13
import RiisCombined49Slab12_13C14
import RiisCombined49Slab12_13C15
import RiisCombined49Slab12_13C16
import RiisCombined49Slab12_13C17
import RiisCombined49Slab12_13C18
import RiisCombined49Slab12_13C19
import RiisCombined49Slab12_13C20
import RiisCombined49Slab12_13C21
import RiisCombined49Slab12_13C22
import RiisCombined49Slab12_13C23
import RiisCombined49Slab12_13C24
import RiisCombined49Slab12_13C25
import RiisCombined49Slab12_13C26
import RiisCombined49Slab12_13C27
import RiisCombined49Slab12_13C28
import RiisCombined49Slab12_13C29
import RiisCombined49Slab12_13C30
import RiisCombined49Slab12_13C31
import RiisCombined49Slab12_13C32
import RiisCombined49Slab12_13C33
import RiisCombined49Slab12_13C34
import RiisCombined49Slab12_13C35
import RiisCombined49Slab12_13C36
import RiisCombined49Slab12_13C37
import RiisCombined49Slab12_13C38
import RiisCombined49Slab12_13C39
import RiisCombined49Slab12_13C40
import RiisCombined49Slab12_13C41
import RiisCombined49Slab12_13C42
import RiisCombined49Slab12_13C43
import RiisCombined49Slab12_13C44
import RiisCombined49Slab12_13C45
import RiisCombined49Slab12_13C46
import RiisCombined49Slab12_13C47
import RiisCombined49Slab12_13C48
import RiisCombined49Slab12_13C49
import RiisCombined49Slab12_13C50
import RiisCombined49Slab12_13C51
import RiisCombined49Slab12_13C52
import RiisCombined49Slab12_13C53
import RiisCombined49Slab12_13C54
import RiisCombined49Slab12_13C55
import RiisCombined49Slab12_13C56
import RiisCombined49Slab12_13C57
import RiisCombined49Slab12_13C58
import RiisCombined49Slab12_13C59
import RiisCombined49Slab12_13C60
import RiisCombined49Slab12_13C61
import RiisCombined49Slab12_13C62
import RiisCombined49Slab12_13C63
import RiisCombined49Slab12_13C64
import RiisCombined49Slab12_13C65
import RiisCombined49Slab12_13C66
import RiisCombined49Slab12_13C67
import RiisCombined49Slab12_13C68
import RiisCombined49Slab12_13C69
import RiisCombined49Slab12_13C70
import RiisCombined49Slab12_13C71
import RiisCombined49Slab12_13C72
import RiisCombined49Slab12_13C73
import RiisCombined49Slab12_13C74
import RiisCombined49Slab12_13C75
import RiisCombined49Slab12_13C76
import RiisCombined49Slab12_13C77
import RiisCombined49Slab12_13C78
import RiisCombined49Slab12_13C79
import RiisCombined49Slab12_13C80
import RiisCombined49Slab12_13C81
import RiisCombined49Slab12_13C82
import RiisCombined49Slab12_13C83
import RiisCombined49Slab12_13C84
import RiisCombined49Slab12_13C85
import RiisCombined49Slab12_13C86
import RiisCombined49Slab12_13C87
import RiisCombined49Slab12_13C88
import RiisCombined49Slab12_13C89
import RiisCombined49Slab12_13C90
import RiisCombined49Slab12_13C91
import RiisCombined49Slab12_13C92
import RiisCombined49Slab12_13C93
import RiisCombined49Slab12_13C94
open RiisRootStd RiisGap49Std RiisCombined49Std RiisCombined49SlabData12_13
namespace RiisCombined49SlabData12_13
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000
theorem checkTail95:slabPairCheck 12 13 (sweptPairs tail95)=true:=by rfl
theorem checkTail94:slabPairCheck 12 13 (sweptPairs tail94)=true:=by
  apply slab_prefix_chain 12 13 26 tail94 localCheck94
  rw [tailDrop94]
  exact checkTail95
theorem checkTail93:slabPairCheck 12 13 (sweptPairs tail93)=true:=by
  apply slab_prefix_chain 12 13 32 tail93 localCheck93
  rw [tailDrop93]
  exact checkTail94
theorem checkTail92:slabPairCheck 12 13 (sweptPairs tail92)=true:=by
  apply slab_prefix_chain 12 13 1 tail92 localCheck92
  rw [tailDrop92]
  exact checkTail93
theorem checkTail91:slabPairCheck 12 13 (sweptPairs tail91)=true:=by
  apply slab_prefix_chain 12 13 1 tail91 localCheck91
  rw [tailDrop91]
  exact checkTail92
theorem checkTail90:slabPairCheck 12 13 (sweptPairs tail90)=true:=by
  apply slab_prefix_chain 12 13 2 tail90 localCheck90
  rw [tailDrop90]
  exact checkTail91
theorem checkTail89:slabPairCheck 12 13 (sweptPairs tail89)=true:=by
  apply slab_prefix_chain 12 13 17 tail89 localCheck89
  rw [tailDrop89]
  exact checkTail90
theorem checkTail88:slabPairCheck 12 13 (sweptPairs tail88)=true:=by
  apply slab_prefix_chain 12 13 1 tail88 localCheck88
  rw [tailDrop88]
  exact checkTail89
theorem checkTail87:slabPairCheck 12 13 (sweptPairs tail87)=true:=by
  apply slab_prefix_chain 12 13 1 tail87 localCheck87
  rw [tailDrop87]
  exact checkTail88
theorem checkTail86:slabPairCheck 12 13 (sweptPairs tail86)=true:=by
  apply slab_prefix_chain 12 13 2 tail86 localCheck86
  rw [tailDrop86]
  exact checkTail87
theorem checkTail85:slabPairCheck 12 13 (sweptPairs tail85)=true:=by
  apply slab_prefix_chain 12 13 15 tail85 localCheck85
  rw [tailDrop85]
  exact checkTail86
theorem checkTail84:slabPairCheck 12 13 (sweptPairs tail84)=true:=by
  apply slab_prefix_chain 12 13 1 tail84 localCheck84
  rw [tailDrop84]
  exact checkTail85
theorem checkTail83:slabPairCheck 12 13 (sweptPairs tail83)=true:=by
  apply slab_prefix_chain 12 13 1 tail83 localCheck83
  rw [tailDrop83]
  exact checkTail84
theorem checkTail82:slabPairCheck 12 13 (sweptPairs tail82)=true:=by
  apply slab_prefix_chain 12 13 2 tail82 localCheck82
  rw [tailDrop82]
  exact checkTail83
theorem checkTail81:slabPairCheck 12 13 (sweptPairs tail81)=true:=by
  apply slab_prefix_chain 12 13 15 tail81 localCheck81
  rw [tailDrop81]
  exact checkTail82
theorem checkTail80:slabPairCheck 12 13 (sweptPairs tail80)=true:=by
  apply slab_prefix_chain 12 13 1 tail80 localCheck80
  rw [tailDrop80]
  exact checkTail81
theorem checkTail79:slabPairCheck 12 13 (sweptPairs tail79)=true:=by
  apply slab_prefix_chain 12 13 1 tail79 localCheck79
  rw [tailDrop79]
  exact checkTail80
theorem checkTail78:slabPairCheck 12 13 (sweptPairs tail78)=true:=by
  apply slab_prefix_chain 12 13 2 tail78 localCheck78
  rw [tailDrop78]
  exact checkTail79
theorem checkTail77:slabPairCheck 12 13 (sweptPairs tail77)=true:=by
  apply slab_prefix_chain 12 13 14 tail77 localCheck77
  rw [tailDrop77]
  exact checkTail78
theorem checkTail76:slabPairCheck 12 13 (sweptPairs tail76)=true:=by
  apply slab_prefix_chain 12 13 1 tail76 localCheck76
  rw [tailDrop76]
  exact checkTail77
theorem checkTail75:slabPairCheck 12 13 (sweptPairs tail75)=true:=by
  apply slab_prefix_chain 12 13 1 tail75 localCheck75
  rw [tailDrop75]
  exact checkTail76
theorem checkTail74:slabPairCheck 12 13 (sweptPairs tail74)=true:=by
  apply slab_prefix_chain 12 13 2 tail74 localCheck74
  rw [tailDrop74]
  exact checkTail75
theorem checkTail73:slabPairCheck 12 13 (sweptPairs tail73)=true:=by
  apply slab_prefix_chain 12 13 15 tail73 localCheck73
  rw [tailDrop73]
  exact checkTail74
theorem checkTail72:slabPairCheck 12 13 (sweptPairs tail72)=true:=by
  apply slab_prefix_chain 12 13 1 tail72 localCheck72
  rw [tailDrop72]
  exact checkTail73
theorem checkTail71:slabPairCheck 12 13 (sweptPairs tail71)=true:=by
  apply slab_prefix_chain 12 13 1 tail71 localCheck71
  rw [tailDrop71]
  exact checkTail72
theorem checkTail70:slabPairCheck 12 13 (sweptPairs tail70)=true:=by
  apply slab_prefix_chain 12 13 2 tail70 localCheck70
  rw [tailDrop70]
  exact checkTail71
theorem checkTail69:slabPairCheck 12 13 (sweptPairs tail69)=true:=by
  apply slab_prefix_chain 12 13 13 tail69 localCheck69
  rw [tailDrop69]
  exact checkTail70
theorem checkTail68:slabPairCheck 12 13 (sweptPairs tail68)=true:=by
  apply slab_prefix_chain 12 13 1 tail68 localCheck68
  rw [tailDrop68]
  exact checkTail69
theorem checkTail67:slabPairCheck 12 13 (sweptPairs tail67)=true:=by
  apply slab_prefix_chain 12 13 1 tail67 localCheck67
  rw [tailDrop67]
  exact checkTail68
theorem checkTail66:slabPairCheck 12 13 (sweptPairs tail66)=true:=by
  apply slab_prefix_chain 12 13 2 tail66 localCheck66
  rw [tailDrop66]
  exact checkTail67
theorem checkTail65:slabPairCheck 12 13 (sweptPairs tail65)=true:=by
  apply slab_prefix_chain 12 13 14 tail65 localCheck65
  rw [tailDrop65]
  exact checkTail66
theorem checkTail64:slabPairCheck 12 13 (sweptPairs tail64)=true:=by
  apply slab_prefix_chain 12 13 1 tail64 localCheck64
  rw [tailDrop64]
  exact checkTail65
theorem checkTail63:slabPairCheck 12 13 (sweptPairs tail63)=true:=by
  apply slab_prefix_chain 12 13 1 tail63 localCheck63
  rw [tailDrop63]
  exact checkTail64
theorem checkTail62:slabPairCheck 12 13 (sweptPairs tail62)=true:=by
  apply slab_prefix_chain 12 13 2 tail62 localCheck62
  rw [tailDrop62]
  exact checkTail63
theorem checkTail61:slabPairCheck 12 13 (sweptPairs tail61)=true:=by
  apply slab_prefix_chain 12 13 12 tail61 localCheck61
  rw [tailDrop61]
  exact checkTail62
theorem checkTail60:slabPairCheck 12 13 (sweptPairs tail60)=true:=by
  apply slab_prefix_chain 12 13 1 tail60 localCheck60
  rw [tailDrop60]
  exact checkTail61
theorem checkTail59:slabPairCheck 12 13 (sweptPairs tail59)=true:=by
  apply slab_prefix_chain 12 13 1 tail59 localCheck59
  rw [tailDrop59]
  exact checkTail60
theorem checkTail58:slabPairCheck 12 13 (sweptPairs tail58)=true:=by
  apply slab_prefix_chain 12 13 2 tail58 localCheck58
  rw [tailDrop58]
  exact checkTail59
theorem checkTail57:slabPairCheck 12 13 (sweptPairs tail57)=true:=by
  apply slab_prefix_chain 12 13 13 tail57 localCheck57
  rw [tailDrop57]
  exact checkTail58
theorem checkTail56:slabPairCheck 12 13 (sweptPairs tail56)=true:=by
  apply slab_prefix_chain 12 13 1 tail56 localCheck56
  rw [tailDrop56]
  exact checkTail57
theorem checkTail55:slabPairCheck 12 13 (sweptPairs tail55)=true:=by
  apply slab_prefix_chain 12 13 1 tail55 localCheck55
  rw [tailDrop55]
  exact checkTail56
theorem checkTail54:slabPairCheck 12 13 (sweptPairs tail54)=true:=by
  apply slab_prefix_chain 12 13 2 tail54 localCheck54
  rw [tailDrop54]
  exact checkTail55
theorem checkTail53:slabPairCheck 12 13 (sweptPairs tail53)=true:=by
  apply slab_prefix_chain 12 13 12 tail53 localCheck53
  rw [tailDrop53]
  exact checkTail54
theorem checkTail52:slabPairCheck 12 13 (sweptPairs tail52)=true:=by
  apply slab_prefix_chain 12 13 1 tail52 localCheck52
  rw [tailDrop52]
  exact checkTail53
theorem checkTail51:slabPairCheck 12 13 (sweptPairs tail51)=true:=by
  apply slab_prefix_chain 12 13 1 tail51 localCheck51
  rw [tailDrop51]
  exact checkTail52
theorem checkTail50:slabPairCheck 12 13 (sweptPairs tail50)=true:=by
  apply slab_prefix_chain 12 13 2 tail50 localCheck50
  rw [tailDrop50]
  exact checkTail51
theorem checkTail49:slabPairCheck 12 13 (sweptPairs tail49)=true:=by
  apply slab_prefix_chain 12 13 12 tail49 localCheck49
  rw [tailDrop49]
  exact checkTail50
theorem checkTail48:slabPairCheck 12 13 (sweptPairs tail48)=true:=by
  apply slab_prefix_chain 12 13 1 tail48 localCheck48
  rw [tailDrop48]
  exact checkTail49
theorem checkTail47:slabPairCheck 12 13 (sweptPairs tail47)=true:=by
  apply slab_prefix_chain 12 13 1 tail47 localCheck47
  rw [tailDrop47]
  exact checkTail48
theorem checkTail46:slabPairCheck 12 13 (sweptPairs tail46)=true:=by
  apply slab_prefix_chain 12 13 2 tail46 localCheck46
  rw [tailDrop46]
  exact checkTail47
theorem checkTail45:slabPairCheck 12 13 (sweptPairs tail45)=true:=by
  apply slab_prefix_chain 12 13 10 tail45 localCheck45
  rw [tailDrop45]
  exact checkTail46
theorem checkTail44:slabPairCheck 12 13 (sweptPairs tail44)=true:=by
  apply slab_prefix_chain 12 13 1 tail44 localCheck44
  rw [tailDrop44]
  exact checkTail45
theorem checkTail43:slabPairCheck 12 13 (sweptPairs tail43)=true:=by
  apply slab_prefix_chain 12 13 1 tail43 localCheck43
  rw [tailDrop43]
  exact checkTail44
theorem checkTail42:slabPairCheck 12 13 (sweptPairs tail42)=true:=by
  apply slab_prefix_chain 12 13 2 tail42 localCheck42
  rw [tailDrop42]
  exact checkTail43
theorem checkTail41:slabPairCheck 12 13 (sweptPairs tail41)=true:=by
  apply slab_prefix_chain 12 13 12 tail41 localCheck41
  rw [tailDrop41]
  exact checkTail42
theorem checkTail40:slabPairCheck 12 13 (sweptPairs tail40)=true:=by
  apply slab_prefix_chain 12 13 1 tail40 localCheck40
  rw [tailDrop40]
  exact checkTail41
theorem checkTail39:slabPairCheck 12 13 (sweptPairs tail39)=true:=by
  apply slab_prefix_chain 12 13 1 tail39 localCheck39
  rw [tailDrop39]
  exact checkTail40
theorem checkTail38:slabPairCheck 12 13 (sweptPairs tail38)=true:=by
  apply slab_prefix_chain 12 13 2 tail38 localCheck38
  rw [tailDrop38]
  exact checkTail39
theorem checkTail37:slabPairCheck 12 13 (sweptPairs tail37)=true:=by
  apply slab_prefix_chain 12 13 10 tail37 localCheck37
  rw [tailDrop37]
  exact checkTail38
theorem checkTail36:slabPairCheck 12 13 (sweptPairs tail36)=true:=by
  apply slab_prefix_chain 12 13 1 tail36 localCheck36
  rw [tailDrop36]
  exact checkTail37
theorem checkTail35:slabPairCheck 12 13 (sweptPairs tail35)=true:=by
  apply slab_prefix_chain 12 13 1 tail35 localCheck35
  rw [tailDrop35]
  exact checkTail36
theorem checkTail34:slabPairCheck 12 13 (sweptPairs tail34)=true:=by
  apply slab_prefix_chain 12 13 2 tail34 localCheck34
  rw [tailDrop34]
  exact checkTail35
theorem checkTail33:slabPairCheck 12 13 (sweptPairs tail33)=true:=by
  apply slab_prefix_chain 12 13 10 tail33 localCheck33
  rw [tailDrop33]
  exact checkTail34
theorem checkTail32:slabPairCheck 12 13 (sweptPairs tail32)=true:=by
  apply slab_prefix_chain 12 13 1 tail32 localCheck32
  rw [tailDrop32]
  exact checkTail33
theorem checkTail31:slabPairCheck 12 13 (sweptPairs tail31)=true:=by
  apply slab_prefix_chain 12 13 3 tail31 localCheck31
  rw [tailDrop31]
  exact checkTail32
theorem checkTail30:slabPairCheck 12 13 (sweptPairs tail30)=true:=by
  apply slab_prefix_chain 12 13 9 tail30 localCheck30
  rw [tailDrop30]
  exact checkTail31
theorem checkTail29:slabPairCheck 12 13 (sweptPairs tail29)=true:=by
  apply slab_prefix_chain 12 13 2 tail29 localCheck29
  rw [tailDrop29]
  exact checkTail30
theorem checkTail28:slabPairCheck 12 13 (sweptPairs tail28)=true:=by
  apply slab_prefix_chain 12 13 1 tail28 localCheck28
  rw [tailDrop28]
  exact checkTail29
theorem checkTail27:slabPairCheck 12 13 (sweptPairs tail27)=true:=by
  apply slab_prefix_chain 12 13 1 tail27 localCheck27
  rw [tailDrop27]
  exact checkTail28
theorem checkTail26:slabPairCheck 12 13 (sweptPairs tail26)=true:=by
  apply slab_prefix_chain 12 13 10 tail26 localCheck26
  rw [tailDrop26]
  exact checkTail27
theorem checkTail25:slabPairCheck 12 13 (sweptPairs tail25)=true:=by
  apply slab_prefix_chain 12 13 2 tail25 localCheck25
  rw [tailDrop25]
  exact checkTail26
theorem checkTail24:slabPairCheck 12 13 (sweptPairs tail24)=true:=by
  apply slab_prefix_chain 12 13 1 tail24 localCheck24
  rw [tailDrop24]
  exact checkTail25
theorem checkTail23:slabPairCheck 12 13 (sweptPairs tail23)=true:=by
  apply slab_prefix_chain 12 13 1 tail23 localCheck23
  rw [tailDrop23]
  exact checkTail24
theorem checkTail22:slabPairCheck 12 13 (sweptPairs tail22)=true:=by
  apply slab_prefix_chain 12 13 8 tail22 localCheck22
  rw [tailDrop22]
  exact checkTail23
theorem checkTail21:slabPairCheck 12 13 (sweptPairs tail21)=true:=by
  apply slab_prefix_chain 12 13 2 tail21 localCheck21
  rw [tailDrop21]
  exact checkTail22
theorem checkTail20:slabPairCheck 12 13 (sweptPairs tail20)=true:=by
  apply slab_prefix_chain 12 13 1 tail20 localCheck20
  rw [tailDrop20]
  exact checkTail21
theorem checkTail19:slabPairCheck 12 13 (sweptPairs tail19)=true:=by
  apply slab_prefix_chain 12 13 1 tail19 localCheck19
  rw [tailDrop19]
  exact checkTail20
theorem checkTail18:slabPairCheck 12 13 (sweptPairs tail18)=true:=by
  apply slab_prefix_chain 12 13 9 tail18 localCheck18
  rw [tailDrop18]
  exact checkTail19
theorem checkTail17:slabPairCheck 12 13 (sweptPairs tail17)=true:=by
  apply slab_prefix_chain 12 13 2 tail17 localCheck17
  rw [tailDrop17]
  exact checkTail18
theorem checkTail16:slabPairCheck 12 13 (sweptPairs tail16)=true:=by
  apply slab_prefix_chain 12 13 1 tail16 localCheck16
  rw [tailDrop16]
  exact checkTail17
theorem checkTail15:slabPairCheck 12 13 (sweptPairs tail15)=true:=by
  apply slab_prefix_chain 12 13 1 tail15 localCheck15
  rw [tailDrop15]
  exact checkTail16
theorem checkTail14:slabPairCheck 12 13 (sweptPairs tail14)=true:=by
  apply slab_prefix_chain 12 13 7 tail14 localCheck14
  rw [tailDrop14]
  exact checkTail15
theorem checkTail13:slabPairCheck 12 13 (sweptPairs tail13)=true:=by
  apply slab_prefix_chain 12 13 2 tail13 localCheck13
  rw [tailDrop13]
  exact checkTail14
theorem checkTail12:slabPairCheck 12 13 (sweptPairs tail12)=true:=by
  apply slab_prefix_chain 12 13 1 tail12 localCheck12
  rw [tailDrop12]
  exact checkTail13
theorem checkTail11:slabPairCheck 12 13 (sweptPairs tail11)=true:=by
  apply slab_prefix_chain 12 13 1 tail11 localCheck11
  rw [tailDrop11]
  exact checkTail12
theorem checkTail10:slabPairCheck 12 13 (sweptPairs tail10)=true:=by
  apply slab_prefix_chain 12 13 8 tail10 localCheck10
  rw [tailDrop10]
  exact checkTail11
theorem checkTail9:slabPairCheck 12 13 (sweptPairs tail9)=true:=by
  apply slab_prefix_chain 12 13 2 tail9 localCheck9
  rw [tailDrop9]
  exact checkTail10
theorem checkTail8:slabPairCheck 12 13 (sweptPairs tail8)=true:=by
  apply slab_prefix_chain 12 13 20 tail8 localCheck8
  rw [tailDrop8]
  exact checkTail9
theorem checkTail7:slabPairCheck 12 13 (sweptPairs tail7)=true:=by
  apply slab_prefix_chain 12 13 32 tail7 localCheck7
  rw [tailDrop7]
  exact checkTail8
theorem checkTail6:slabPairCheck 12 13 (sweptPairs tail6)=true:=by
  apply slab_prefix_chain 12 13 32 tail6 localCheck6
  rw [tailDrop6]
  exact checkTail7
theorem checkTail5:slabPairCheck 12 13 (sweptPairs tail5)=true:=by
  apply slab_prefix_chain 12 13 32 tail5 localCheck5
  rw [tailDrop5]
  exact checkTail6
theorem checkTail4:slabPairCheck 12 13 (sweptPairs tail4)=true:=by
  apply slab_prefix_chain 12 13 32 tail4 localCheck4
  rw [tailDrop4]
  exact checkTail5
theorem checkTail3:slabPairCheck 12 13 (sweptPairs tail3)=true:=by
  apply slab_prefix_chain 12 13 32 tail3 localCheck3
  rw [tailDrop3]
  exact checkTail4
theorem checkTail2:slabPairCheck 12 13 (sweptPairs tail2)=true:=by
  apply slab_prefix_chain 12 13 32 tail2 localCheck2
  rw [tailDrop2]
  exact checkTail3
theorem checkTail1:slabPairCheck 12 13 (sweptPairs tail1)=true:=by
  apply slab_prefix_chain 12 13 32 tail1 localCheck1
  rw [tailDrop1]
  exact checkTail2
theorem checkTail0:slabPairCheck 12 13 (sweptPairs tail0)=true:=by
  apply slab_prefix_chain 12 13 32 tail0 localCheck0
  rw [tailDrop0]
  exact checkTail1
def certificate:SlabCertificate 12 13:=⟨data,tags,rows,coversData,masks,rows_decode,rows_ordered,checkTail0⟩
#print axioms certificate
end RiisCombined49SlabData12_13
