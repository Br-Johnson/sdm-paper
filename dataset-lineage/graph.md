# Typed-edge graph

Edges use W3C PROV terms, because the Salmon Knowledge Commons has only three relationship types (`supersedes`, `contradicts`, `depends_on`) and none for lineage. Each edge has a source, locator and evidence level in [edges.csv](edges.csv). Dotted edges are inferred or unverified, or, for KNB and Ogden et al., a comparison that found shared providers but no derivation. The `prov:wasAttributedTo` edges to agencies and people are in edges.csv only, to keep the picture readable. The thick edge is the commons term `supersedes`: PROV has no term for a replacement that was not derived from the older set.

```mermaid
flowchart TB
  agency[("Agency brood tables<br/>PSC, DFO, ADF&G, WDFW")]
  sfu["SFU database<br/>1998–2002"]
  dorner["Dorner et al. 2008<br/>with MALBEC update"]
  psc10["PSC workshop, 2010<br/>18 Fraser stocks"]
  tr10["Cohen TR10, 2011<br/>64 stocks"]
  tr6["Cohen TR6, 2011<br/>cumulative-impacts database"]
  pd12["Peterman and Dorner 2012"]
  ogden["Ogden et al. 2015<br/>DFO, Open Data"]
  rc15["Ruggerone and Connors 2015<br/>36 stocks"]
  pc["Pink–chum database<br/>Zenodo v1.0 2015, v1.1 2022"]
  subgraph KNB["KNB and SASAP, 2017–2021"]
    k17["knb.92102.1<br/>2017-11-21, 48 stocks"]
    k1["F13F4MTK<br/>2018-08-27"]
    k2["F1K64G94<br/>2018-11-16, holds stream<br/>temperature metadata"]
    k3["F1NZ85WR<br/>2018-11-16"]
    k4["F12805WJ<br/>2019-01-04"]
    k5["F18S4N6X<br/>2019-03-19"]
    k6["F1891459<br/>2019-11-12, 51 stocks"]
    k7["CR5RR9<br/>2021-08-12, current"]
  end
  m20["Malick 2020"]
  c20["Connors et al. 2020<br/>47 stocks"]
  z20["Zenodo 3813107<br/>code and data, V1.0.0"]
  gh["DFO GitHub repository<br/>2023–2026, no licence"]

  sfu -.->|"hadPrimarySource (unverified)"| agency
  dorner -->|wasRevisionOf| sfu
  tr10 -->|wasDerivedFrom| dorner
  tr10 -->|hadPrimarySource| agency
  psc10 -->|hadPrimarySource| agency
  tr10 -->|wasDerivedFrom| psc10
  tr6 -->|wasDerivedFrom| tr10
  tr6 -->|wasDerivedFrom| psc10
  pd12 -->|wasDerivedFrom| tr10
  ogden ==>|"supersedes (BC part)"| pd12
  ogden -->|hadPrimarySource| agency
  rc15 -->|wasDerivedFrom| pd12
  rc15 -->|hadPrimarySource| agency
  pc -->|wasDerivedFrom| dorner
  k17 -->|hadPrimarySource| agency
  k17 -.-|"same providers, not derived (data compared)"| ogden
  k1 -->|wasRevisionOf| k17
  k2 -->|wasRevisionOf| k1
  k3 -->|wasRevisionOf| k2
  k4 -->|wasRevisionOf| k3
  k5 -->|wasRevisionOf| k4
  k6 -->|wasRevisionOf| k5
  k7 -->|wasRevisionOf| k6
  k6 -->|wasDerivedFrom| pd12
  m20 -->|wasDerivedFrom| k5
  c20 -->|wasDerivedFrom| k6
  c20 -->|wasDerivedFrom| z20
  gh -->|"wasDerivedFrom (data match)"| k6
  gh -->|hadPrimarySource| agency
```
