# Three sources for the same study

[workbook.csv](workbook.csv) is the original workbook exported without the Excel formatting. Its day 6 count is 291. [Table 1](report_table_1.csv) in the submitted report gives 293. Both are 14-day series. The [MATLAB input](../implementation/matlab/QuantDiffForecast/input/flu1978UK.txt) has an additional day zero with one case. Daily counts represent pupils in bed and can include the same person more than once.

[calibration_exports.csv](calibration_exports.csv) collects the twelve unique model and error combinations from the saved performance-calibration CSVs. Repeated exports with identical numbers are represented once. [Table 6](report_table_6.csv) preserves the printed values, including the discrepancies. The entries are calibration metrics over the observation period.
