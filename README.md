# NSPPD Ministry Digital Engagement

An independent portfolio case study by Ezekiel Oga. It compares cumulative video views across five programme categories in a December 9, 2026 snapshot of Pastor Jerry Eze’s YouTube channel.

## Findings

- The 48 eligible uploads had 33,483,535 cumulative views.
- NSPPD prayer generated about 79% of cumulative views across 32 uploads and averaged 826,895 views per upload.
- The single conference upload had 1,286,801 views, the highest views per upload among the five categories.

## Workflow

1. Validate records and aggregate programme metrics in SQLite using DBeaver.
2. Import the programme summary into Excel and compare average cumulative views per upload.
3. Use the programme slicer in the Excel dashboard to filter the chart. Headline totals cover all programmes.

## Source and scope

The [Digital Creators snapshot](https://digitalcreators.jp/en/channel/en/UCLg4NCAJxhIvD4IRV__LOFg/videos/) contained 50 records. Two zero-duration entries were excluded. Videos had different amounts of time to accrue views. Counts represent cumulative video views.


## Explore the dashboard

- [Download the one-page PDF dashboard](https://github.com/iamikiaonose-cell/nsppd-ministry-analytics/raw/refs/heads/main/NSPPD_Dashboard_Preview.pdf) (opens or downloads directly, without GitHub’s embedded viewer)
- [Download the interactive Excel dashboard](NSPPD_Ministry_Dashboard.xlsx)
- [View the SQLite queries](analysis.sql)

Open the workbook in desktop Excel to use the programme slicer with the saved snapshot. Refreshing the query requires the original source CSV.
