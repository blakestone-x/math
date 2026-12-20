# Analysis plan for archive 13264931.v2, Figures 2 and 3

Recorded before quantitative exploration by this analyst, after inspecting coordinates, header, supplied plotting script and example rows. This local record is neither preregistered nor independently blinded.

1. Sort 308 gate voltages in increasing order. Keep back entire blocks 1, 4, 7, 10 and 13 using zero-based groups of 22 gates. Develop only on the remaining nine blocks. Report all 110 withheld gates, including low signals. Adjacent gates can be correlated.
2. Predict signed DC current contrasts from the separately recorded bias derivative channel. Use the sign and units from the supplied plotting convention as a baseline. Test alternatives on the development blocks, then lock transformations and any fitted global parameters. Include a zero-change comparator and a training-mean comparator. Use each trace's upper and lower edges averaged over the outermost ten bias settings at each end as the primary contrast. Primary error is mean absolute error in pA. Report root mean square error and block summaries as well.
3. Evaluate bias subranges and known sign, scale and registration errors as diagnostics. Report whether any apparent gain problem also appears under physically plausible alternate phase or background corrections. Keep results conditional on the archive, sign conventions and measurement assumptions.
4. This is a noncommercial cross-channel consistency experiment. The primary target is an observed DC current difference. No heat endpoint, time fluctuation or independent ground-truth gain is available.
