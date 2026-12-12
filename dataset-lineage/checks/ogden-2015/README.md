# Ogden et al. 2015 database (copy)

These two files are copies of the Pacific salmon spawner and recruitment database that DFO published with Ogden et al. (2015), *Canadian Technical Report of Fisheries and Aquatic Sciences* 3130, on the Government of Canada Open Government Portal (record `3d659575-4125-44b4-8d8f-c050d6624758`).

- `Salmon_RS_Database.csv`: the database (sha256 `e5ea38b0…2fc3`)
- `Salmon_RS_Data_Dictionary_EN.csv`: its data dictionary (sha256 `93667d64…fbd8`)

Brett Johnson downloaded them from the portal on 2026-12-12. The portal README says the record was updated in 2024, but the newest sockeye brood year is 2013 and every source in the `Source` column is dated 2013 or 2014.

Contains information licensed under the Open Government Licence – Canada (https://open.canada.ca/en/open-government-licence-canada).

`../compare-ogden-knb-brood-tables.R` reads the database to test whether the KNB brood tables were built from it (edge E20).
