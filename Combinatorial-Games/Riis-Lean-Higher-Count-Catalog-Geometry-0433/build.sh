#!/usr/bin/env bash
set -euo pipefail
# Run with pwd at the pinned research project containing all prior Riis modules.
export LEAN_PATH=.:$(lake env printenv LEAN_PATH)
for f in RiisProfileListsFormal RiisResidualStrippingFormal RiisImmediateParentFormal RiisZeroMaxFormal RiisCommonExtensionFormal RiisOneTopParentFormal RiisCatalogParentBoundsFormal RiisCatalogExtensionBoundFormal RiisAllLengthParentBoundFormal RiisCatalogParentAllLengthFormal RiisCatalogResidualScaleFormal RiisListedResidualActualFormal RiisLowCountFullActualFormal; do
  lean -s 131072 -o "$f.olean" "$f.lean"
done
