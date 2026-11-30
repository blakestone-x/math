import Affine16Fast
import Affine16Witnesses
import Affine16Block000
import Affine16Block001
import Affine16Block002
import Affine16Block003
import Affine16Block004
import Affine16Block005
import Affine16Block006
import Affine16Block007
import Affine16Block008
import Affine16Block009
import Affine16Block010
import Affine16Block011
import Affine16Block012
import Affine16Block013
import Affine16Block014
import Affine16Block015
import Affine16Block016
import Affine16Block017
import Affine16Block018
import Affine16Block019
import Affine16Block020
import Affine16Block021
import Affine16Block022
import Affine16Block023
import Affine16Block024
import Affine16Block025
import Affine16Block026
import Affine16Block027
import Affine16Block028
import Affine16Block029
import Affine16Block030
import Affine16Block031
import Affine16Block032
import Affine16Block033
import Affine16Block034
import Affine16Block035
import Affine16Block036
import Affine16Block037
import Affine16Block038
import Affine16Block039
import Affine16Block040
import Affine16Block041
import Affine16Block042
import Affine16Block043
import Affine16Block044
import Affine16Block045
import Affine16Block046
import Affine16Block047
import Affine16Block048
import Affine16Block049
import Affine16Block050
import Affine16Block051
import Affine16Block052
import Affine16Block053
import Affine16Block054
import Affine16Block055
import Affine16Block056
import Affine16Block057
import Affine16Block058
import Affine16Block059
import Affine16Block060
import Affine16Block061
import Affine16Block062
import Affine16Block063
import Affine16Block064
import Affine16Block065
import Affine16Block066
import Affine16Block067
import Affine16Block068
import Affine16Block069
import Affine16Block070
import Affine16Block071
import Affine16Block072
import Affine16Block073
import Affine16Block074
import Affine16Block075
import Affine16Block076
import Affine16Block077
import Affine16Block078
import Affine16Block079
import Affine16Block080
import Affine16Block081
import Affine16Block082
import Affine16Block083
import Affine16Block084
import Affine16Block085
import Affine16Block086
import Affine16Block087
import Affine16Block088
import Affine16Block089
import Affine16Block090
import Affine16Block091
import Affine16Block092
import Affine16Block093
import Affine16Block094
import Affine16Block095
import Affine16Block096
import Affine16Block097
import Affine16Block098
import Affine16Block099
import Affine16Block100
import Affine16Block101
import Affine16Block102
import Affine16Block103
import Affine16Block104
import Affine16Block105
import Affine16Block106
import Affine16Block107
import Affine16Block108
import Affine16Block109
import Affine16Block110
import Affine16Block111
import Affine16Block112
import Affine16Block113
import Affine16Block114
import Affine16Block115
import Affine16Block116
import Affine16Block117
import Affine16Block118
import Affine16Block119
import Affine16Block120
import Affine16Block121
import Affine16Block122
import Affine16Block123
import Affine16Block124
import Affine16Block125
import Affine16Block126
import Affine16Block127

/-!
Every one of the 65,536 four-column binary matrices is covered below.
The interval splits are exhaustive arithmetic facts; each leaf invokes a
kernel-checked certificate block and the mathematical soundness theorem.
-/

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace Affine16
open CoverageBlocks

private theorem good_from_block (start size : ℕ) (cs : List Certificate)
    (hcheck : fastChunkCheck repMatrix start cs = true)
    (hlen : cs.length = size) (m : ℕ)
    (hlo : start ≤ m) (hhi : m < start + size) (hne : m ≠ 33825) :
    GoodCircle (decode m) := by
  have hi : m - start < cs.length := by omega
  have he : start + (m - start) = m := by omega
  have hn : start + (m - start) ≠ 33825 := by omega
  simpa only [he] using
    fastChunkCheck_sound repMatrix rep_good start cs hcheck (m - start) hi hn

/-- Complete, unconditional coverage of every nonidentity matrix code. -/
theorem encoded_good (m : ℕ) (hm : m < 65536) (hne : m ≠ 33825) :
    GoodCircle (decode m) := by
  by_cases h0 : m < 32768
  · by_cases h1 : m < 16384
    · by_cases h2 : m < 8192
      · by_cases h3 : m < 4096
        · by_cases h4 : m < 2048
          · by_cases h5 : m < 1024
            · by_cases h6 : m < 512
              · exact good_from_block 0 512 block000
                  block000_checked block000_length m (by omega) (by omega) hne
              · exact good_from_block 512 512 block001
                  block001_checked block001_length m (by omega) (by omega) hne
            · by_cases h6 : m < 1536
              · exact good_from_block 1024 512 block002
                  block002_checked block002_length m (by omega) (by omega) hne
              · exact good_from_block 1536 512 block003
                  block003_checked block003_length m (by omega) (by omega) hne
          · by_cases h5 : m < 3072
            · by_cases h6 : m < 2560
              · exact good_from_block 2048 512 block004
                  block004_checked block004_length m (by omega) (by omega) hne
              · exact good_from_block 2560 512 block005
                  block005_checked block005_length m (by omega) (by omega) hne
            · by_cases h6 : m < 3584
              · exact good_from_block 3072 512 block006
                  block006_checked block006_length m (by omega) (by omega) hne
              · exact good_from_block 3584 512 block007
                  block007_checked block007_length m (by omega) (by omega) hne
        · by_cases h4 : m < 6144
          · by_cases h5 : m < 5120
            · by_cases h6 : m < 4608
              · exact good_from_block 4096 512 block008
                  block008_checked block008_length m (by omega) (by omega) hne
              · exact good_from_block 4608 512 block009
                  block009_checked block009_length m (by omega) (by omega) hne
            · by_cases h6 : m < 5632
              · exact good_from_block 5120 512 block010
                  block010_checked block010_length m (by omega) (by omega) hne
              · exact good_from_block 5632 512 block011
                  block011_checked block011_length m (by omega) (by omega) hne
          · by_cases h5 : m < 7168
            · by_cases h6 : m < 6656
              · exact good_from_block 6144 512 block012
                  block012_checked block012_length m (by omega) (by omega) hne
              · exact good_from_block 6656 512 block013
                  block013_checked block013_length m (by omega) (by omega) hne
            · by_cases h6 : m < 7680
              · exact good_from_block 7168 512 block014
                  block014_checked block014_length m (by omega) (by omega) hne
              · exact good_from_block 7680 512 block015
                  block015_checked block015_length m (by omega) (by omega) hne
      · by_cases h3 : m < 12288
        · by_cases h4 : m < 10240
          · by_cases h5 : m < 9216
            · by_cases h6 : m < 8704
              · exact good_from_block 8192 512 block016
                  block016_checked block016_length m (by omega) (by omega) hne
              · exact good_from_block 8704 512 block017
                  block017_checked block017_length m (by omega) (by omega) hne
            · by_cases h6 : m < 9728
              · exact good_from_block 9216 512 block018
                  block018_checked block018_length m (by omega) (by omega) hne
              · exact good_from_block 9728 512 block019
                  block019_checked block019_length m (by omega) (by omega) hne
          · by_cases h5 : m < 11264
            · by_cases h6 : m < 10752
              · exact good_from_block 10240 512 block020
                  block020_checked block020_length m (by omega) (by omega) hne
              · exact good_from_block 10752 512 block021
                  block021_checked block021_length m (by omega) (by omega) hne
            · by_cases h6 : m < 11776
              · exact good_from_block 11264 512 block022
                  block022_checked block022_length m (by omega) (by omega) hne
              · exact good_from_block 11776 512 block023
                  block023_checked block023_length m (by omega) (by omega) hne
        · by_cases h4 : m < 14336
          · by_cases h5 : m < 13312
            · by_cases h6 : m < 12800
              · exact good_from_block 12288 512 block024
                  block024_checked block024_length m (by omega) (by omega) hne
              · exact good_from_block 12800 512 block025
                  block025_checked block025_length m (by omega) (by omega) hne
            · by_cases h6 : m < 13824
              · exact good_from_block 13312 512 block026
                  block026_checked block026_length m (by omega) (by omega) hne
              · exact good_from_block 13824 512 block027
                  block027_checked block027_length m (by omega) (by omega) hne
          · by_cases h5 : m < 15360
            · by_cases h6 : m < 14848
              · exact good_from_block 14336 512 block028
                  block028_checked block028_length m (by omega) (by omega) hne
              · exact good_from_block 14848 512 block029
                  block029_checked block029_length m (by omega) (by omega) hne
            · by_cases h6 : m < 15872
              · exact good_from_block 15360 512 block030
                  block030_checked block030_length m (by omega) (by omega) hne
              · exact good_from_block 15872 512 block031
                  block031_checked block031_length m (by omega) (by omega) hne
    · by_cases h2 : m < 24576
      · by_cases h3 : m < 20480
        · by_cases h4 : m < 18432
          · by_cases h5 : m < 17408
            · by_cases h6 : m < 16896
              · exact good_from_block 16384 512 block032
                  block032_checked block032_length m (by omega) (by omega) hne
              · exact good_from_block 16896 512 block033
                  block033_checked block033_length m (by omega) (by omega) hne
            · by_cases h6 : m < 17920
              · exact good_from_block 17408 512 block034
                  block034_checked block034_length m (by omega) (by omega) hne
              · exact good_from_block 17920 512 block035
                  block035_checked block035_length m (by omega) (by omega) hne
          · by_cases h5 : m < 19456
            · by_cases h6 : m < 18944
              · exact good_from_block 18432 512 block036
                  block036_checked block036_length m (by omega) (by omega) hne
              · exact good_from_block 18944 512 block037
                  block037_checked block037_length m (by omega) (by omega) hne
            · by_cases h6 : m < 19968
              · exact good_from_block 19456 512 block038
                  block038_checked block038_length m (by omega) (by omega) hne
              · exact good_from_block 19968 512 block039
                  block039_checked block039_length m (by omega) (by omega) hne
        · by_cases h4 : m < 22528
          · by_cases h5 : m < 21504
            · by_cases h6 : m < 20992
              · exact good_from_block 20480 512 block040
                  block040_checked block040_length m (by omega) (by omega) hne
              · exact good_from_block 20992 512 block041
                  block041_checked block041_length m (by omega) (by omega) hne
            · by_cases h6 : m < 22016
              · exact good_from_block 21504 512 block042
                  block042_checked block042_length m (by omega) (by omega) hne
              · exact good_from_block 22016 512 block043
                  block043_checked block043_length m (by omega) (by omega) hne
          · by_cases h5 : m < 23552
            · by_cases h6 : m < 23040
              · exact good_from_block 22528 512 block044
                  block044_checked block044_length m (by omega) (by omega) hne
              · exact good_from_block 23040 512 block045
                  block045_checked block045_length m (by omega) (by omega) hne
            · by_cases h6 : m < 24064
              · exact good_from_block 23552 512 block046
                  block046_checked block046_length m (by omega) (by omega) hne
              · exact good_from_block 24064 512 block047
                  block047_checked block047_length m (by omega) (by omega) hne
      · by_cases h3 : m < 28672
        · by_cases h4 : m < 26624
          · by_cases h5 : m < 25600
            · by_cases h6 : m < 25088
              · exact good_from_block 24576 512 block048
                  block048_checked block048_length m (by omega) (by omega) hne
              · exact good_from_block 25088 512 block049
                  block049_checked block049_length m (by omega) (by omega) hne
            · by_cases h6 : m < 26112
              · exact good_from_block 25600 512 block050
                  block050_checked block050_length m (by omega) (by omega) hne
              · exact good_from_block 26112 512 block051
                  block051_checked block051_length m (by omega) (by omega) hne
          · by_cases h5 : m < 27648
            · by_cases h6 : m < 27136
              · exact good_from_block 26624 512 block052
                  block052_checked block052_length m (by omega) (by omega) hne
              · exact good_from_block 27136 512 block053
                  block053_checked block053_length m (by omega) (by omega) hne
            · by_cases h6 : m < 28160
              · exact good_from_block 27648 512 block054
                  block054_checked block054_length m (by omega) (by omega) hne
              · exact good_from_block 28160 512 block055
                  block055_checked block055_length m (by omega) (by omega) hne
        · by_cases h4 : m < 30720
          · by_cases h5 : m < 29696
            · by_cases h6 : m < 29184
              · exact good_from_block 28672 512 block056
                  block056_checked block056_length m (by omega) (by omega) hne
              · exact good_from_block 29184 512 block057
                  block057_checked block057_length m (by omega) (by omega) hne
            · by_cases h6 : m < 30208
              · exact good_from_block 29696 512 block058
                  block058_checked block058_length m (by omega) (by omega) hne
              · exact good_from_block 30208 512 block059
                  block059_checked block059_length m (by omega) (by omega) hne
          · by_cases h5 : m < 31744
            · by_cases h6 : m < 31232
              · exact good_from_block 30720 512 block060
                  block060_checked block060_length m (by omega) (by omega) hne
              · exact good_from_block 31232 512 block061
                  block061_checked block061_length m (by omega) (by omega) hne
            · by_cases h6 : m < 32256
              · exact good_from_block 31744 512 block062
                  block062_checked block062_length m (by omega) (by omega) hne
              · exact good_from_block 32256 512 block063
                  block063_checked block063_length m (by omega) (by omega) hne
  · by_cases h1 : m < 49152
    · by_cases h2 : m < 40960
      · by_cases h3 : m < 36864
        · by_cases h4 : m < 34816
          · by_cases h5 : m < 33792
            · by_cases h6 : m < 33280
              · exact good_from_block 32768 512 block064
                  block064_checked block064_length m (by omega) (by omega) hne
              · exact good_from_block 33280 512 block065
                  block065_checked block065_length m (by omega) (by omega) hne
            · by_cases h6 : m < 34304
              · exact good_from_block 33792 512 block066
                  block066_checked block066_length m (by omega) (by omega) hne
              · exact good_from_block 34304 512 block067
                  block067_checked block067_length m (by omega) (by omega) hne
          · by_cases h5 : m < 35840
            · by_cases h6 : m < 35328
              · exact good_from_block 34816 512 block068
                  block068_checked block068_length m (by omega) (by omega) hne
              · exact good_from_block 35328 512 block069
                  block069_checked block069_length m (by omega) (by omega) hne
            · by_cases h6 : m < 36352
              · exact good_from_block 35840 512 block070
                  block070_checked block070_length m (by omega) (by omega) hne
              · exact good_from_block 36352 512 block071
                  block071_checked block071_length m (by omega) (by omega) hne
        · by_cases h4 : m < 38912
          · by_cases h5 : m < 37888
            · by_cases h6 : m < 37376
              · exact good_from_block 36864 512 block072
                  block072_checked block072_length m (by omega) (by omega) hne
              · exact good_from_block 37376 512 block073
                  block073_checked block073_length m (by omega) (by omega) hne
            · by_cases h6 : m < 38400
              · exact good_from_block 37888 512 block074
                  block074_checked block074_length m (by omega) (by omega) hne
              · exact good_from_block 38400 512 block075
                  block075_checked block075_length m (by omega) (by omega) hne
          · by_cases h5 : m < 39936
            · by_cases h6 : m < 39424
              · exact good_from_block 38912 512 block076
                  block076_checked block076_length m (by omega) (by omega) hne
              · exact good_from_block 39424 512 block077
                  block077_checked block077_length m (by omega) (by omega) hne
            · by_cases h6 : m < 40448
              · exact good_from_block 39936 512 block078
                  block078_checked block078_length m (by omega) (by omega) hne
              · exact good_from_block 40448 512 block079
                  block079_checked block079_length m (by omega) (by omega) hne
      · by_cases h3 : m < 45056
        · by_cases h4 : m < 43008
          · by_cases h5 : m < 41984
            · by_cases h6 : m < 41472
              · exact good_from_block 40960 512 block080
                  block080_checked block080_length m (by omega) (by omega) hne
              · exact good_from_block 41472 512 block081
                  block081_checked block081_length m (by omega) (by omega) hne
            · by_cases h6 : m < 42496
              · exact good_from_block 41984 512 block082
                  block082_checked block082_length m (by omega) (by omega) hne
              · exact good_from_block 42496 512 block083
                  block083_checked block083_length m (by omega) (by omega) hne
          · by_cases h5 : m < 44032
            · by_cases h6 : m < 43520
              · exact good_from_block 43008 512 block084
                  block084_checked block084_length m (by omega) (by omega) hne
              · exact good_from_block 43520 512 block085
                  block085_checked block085_length m (by omega) (by omega) hne
            · by_cases h6 : m < 44544
              · exact good_from_block 44032 512 block086
                  block086_checked block086_length m (by omega) (by omega) hne
              · exact good_from_block 44544 512 block087
                  block087_checked block087_length m (by omega) (by omega) hne
        · by_cases h4 : m < 47104
          · by_cases h5 : m < 46080
            · by_cases h6 : m < 45568
              · exact good_from_block 45056 512 block088
                  block088_checked block088_length m (by omega) (by omega) hne
              · exact good_from_block 45568 512 block089
                  block089_checked block089_length m (by omega) (by omega) hne
            · by_cases h6 : m < 46592
              · exact good_from_block 46080 512 block090
                  block090_checked block090_length m (by omega) (by omega) hne
              · exact good_from_block 46592 512 block091
                  block091_checked block091_length m (by omega) (by omega) hne
          · by_cases h5 : m < 48128
            · by_cases h6 : m < 47616
              · exact good_from_block 47104 512 block092
                  block092_checked block092_length m (by omega) (by omega) hne
              · exact good_from_block 47616 512 block093
                  block093_checked block093_length m (by omega) (by omega) hne
            · by_cases h6 : m < 48640
              · exact good_from_block 48128 512 block094
                  block094_checked block094_length m (by omega) (by omega) hne
              · exact good_from_block 48640 512 block095
                  block095_checked block095_length m (by omega) (by omega) hne
    · by_cases h2 : m < 57344
      · by_cases h3 : m < 53248
        · by_cases h4 : m < 51200
          · by_cases h5 : m < 50176
            · by_cases h6 : m < 49664
              · exact good_from_block 49152 512 block096
                  block096_checked block096_length m (by omega) (by omega) hne
              · exact good_from_block 49664 512 block097
                  block097_checked block097_length m (by omega) (by omega) hne
            · by_cases h6 : m < 50688
              · exact good_from_block 50176 512 block098
                  block098_checked block098_length m (by omega) (by omega) hne
              · exact good_from_block 50688 512 block099
                  block099_checked block099_length m (by omega) (by omega) hne
          · by_cases h5 : m < 52224
            · by_cases h6 : m < 51712
              · exact good_from_block 51200 512 block100
                  block100_checked block100_length m (by omega) (by omega) hne
              · exact good_from_block 51712 512 block101
                  block101_checked block101_length m (by omega) (by omega) hne
            · by_cases h6 : m < 52736
              · exact good_from_block 52224 512 block102
                  block102_checked block102_length m (by omega) (by omega) hne
              · exact good_from_block 52736 512 block103
                  block103_checked block103_length m (by omega) (by omega) hne
        · by_cases h4 : m < 55296
          · by_cases h5 : m < 54272
            · by_cases h6 : m < 53760
              · exact good_from_block 53248 512 block104
                  block104_checked block104_length m (by omega) (by omega) hne
              · exact good_from_block 53760 512 block105
                  block105_checked block105_length m (by omega) (by omega) hne
            · by_cases h6 : m < 54784
              · exact good_from_block 54272 512 block106
                  block106_checked block106_length m (by omega) (by omega) hne
              · exact good_from_block 54784 512 block107
                  block107_checked block107_length m (by omega) (by omega) hne
          · by_cases h5 : m < 56320
            · by_cases h6 : m < 55808
              · exact good_from_block 55296 512 block108
                  block108_checked block108_length m (by omega) (by omega) hne
              · exact good_from_block 55808 512 block109
                  block109_checked block109_length m (by omega) (by omega) hne
            · by_cases h6 : m < 56832
              · exact good_from_block 56320 512 block110
                  block110_checked block110_length m (by omega) (by omega) hne
              · exact good_from_block 56832 512 block111
                  block111_checked block111_length m (by omega) (by omega) hne
      · by_cases h3 : m < 61440
        · by_cases h4 : m < 59392
          · by_cases h5 : m < 58368
            · by_cases h6 : m < 57856
              · exact good_from_block 57344 512 block112
                  block112_checked block112_length m (by omega) (by omega) hne
              · exact good_from_block 57856 512 block113
                  block113_checked block113_length m (by omega) (by omega) hne
            · by_cases h6 : m < 58880
              · exact good_from_block 58368 512 block114
                  block114_checked block114_length m (by omega) (by omega) hne
              · exact good_from_block 58880 512 block115
                  block115_checked block115_length m (by omega) (by omega) hne
          · by_cases h5 : m < 60416
            · by_cases h6 : m < 59904
              · exact good_from_block 59392 512 block116
                  block116_checked block116_length m (by omega) (by omega) hne
              · exact good_from_block 59904 512 block117
                  block117_checked block117_length m (by omega) (by omega) hne
            · by_cases h6 : m < 60928
              · exact good_from_block 60416 512 block118
                  block118_checked block118_length m (by omega) (by omega) hne
              · exact good_from_block 60928 512 block119
                  block119_checked block119_length m (by omega) (by omega) hne
        · by_cases h4 : m < 63488
          · by_cases h5 : m < 62464
            · by_cases h6 : m < 61952
              · exact good_from_block 61440 512 block120
                  block120_checked block120_length m (by omega) (by omega) hne
              · exact good_from_block 61952 512 block121
                  block121_checked block121_length m (by omega) (by omega) hne
            · by_cases h6 : m < 62976
              · exact good_from_block 62464 512 block122
                  block122_checked block122_length m (by omega) (by omega) hne
              · exact good_from_block 62976 512 block123
                  block123_checked block123_length m (by omega) (by omega) hne
          · by_cases h5 : m < 64512
            · by_cases h6 : m < 64000
              · exact good_from_block 63488 512 block124
                  block124_checked block124_length m (by omega) (by omega) hne
              · exact good_from_block 64000 512 block125
                  block125_checked block125_length m (by omega) (by omega) hne
            · by_cases h6 : m < 65024
              · exact good_from_block 64512 512 block126
                  block126_checked block126_length m (by omega) (by omega) hne
              · exact good_from_block 65024 512 block127
                  block127_checked block127_length m (by omega) (by omega) hne

end Affine16

#print axioms Affine16.encoded_good
