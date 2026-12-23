import RiisAdaptiveNormalizedRealFormal
import RiisWeightedAdaptive50
import RiisWeightedAdaptive85
namespace RiisAdaptiveActualNormalizedFinite
open RiisAdaptiveNormalizedReal RiisDirectNormalizedRealCore
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem normalized50 : AdaptiveNormalized 14 40 11 18 := by
  apply adaptive_normalized_of_integer 14 40 11 18 RiisTight49Catalog11.R RiisTight49Catalog18.R
    (by decide) RiisWeightedAdaptive50.witness RiisTight49Catalog11.catalog RiisTight49Catalog18.catalog
  · decide
  · norm_num [dyad]

theorem normalized85 : AdaptiveNormalized 23 50 11 19 := by
  apply adaptive_normalized_of_integer 23 50 11 19 RiisTight49Catalog11.R RiisTight49Catalog19.R
    (by decide) RiisWeightedAdaptive85.witness RiisTight49Catalog11.catalog RiisTight49Catalog19.catalog
  · decide
  · norm_num [dyad]

end RiisAdaptiveActualNormalizedFinite
#print axioms RiisAdaptiveActualNormalizedFinite.normalized50
#print axioms RiisAdaptiveActualNormalizedFinite.normalized85
