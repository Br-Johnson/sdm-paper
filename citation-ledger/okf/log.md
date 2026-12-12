# Log

## 2026-12-12

* Brett accepted two fixes: A1-2.2a now reads 'illustrating how established public data infrastructure can make a dataset discoverable and reused' (supported), and Supplement S1 names ISO 9241-210 in the text (C42) and links the StreamNet DES page (A1-4.2c) instead of citing them. The manuscript now cites 37 references, all in the main text.

## 2026-12-11

* Recorded commit 30dfdde: Brett chose 'formal agency owner' for the current version's governance mark in Figure 1 (U26).

* Recorded commit 2c244af: the governance sentence in the Figure 1 alt text no longer says 'only', so U24 is supported.

* Recorded commits cee939a (blank marks mean not assessed) and f6a7007 (lineage facts for three marks). U24 is now partly supported: 'only in 2015' says more than the marks show.

* Recorded commit 8a6aa17: Figure 1 now has a best-practice panel. Rewrote C56, U17 and U18, and added U24–U26 (DFO owner of the portal copy, the 2011 working-group recommendation, the current GitHub version). All 26 practice marks match the lineage rows; the GitHub and portal records were read again on 2026-12-11.

* Recorded commit 20f84c8: Figure 1 (C56, U17, U18), Figure 2 panel C and its two new sentences (U19–U22), and the Code Availability sentence (U23). U17 is partly supported: its alt text should say that no public copy of the data was found.

* Recorded commit b711ffc: Supplements S1 and S2 now live in `supplements/`. The build reads that folder, and the card descriptions give the new paths. All Supplement S1 quotes still match.

* Recorded commit d0f9277: U16 now cites Conway (1968), with no page numbers, like C53.

* Recorded commits 724618e, 4e1889d and 4c5d66b. The appendix cards are now Supplement S1 and the Appendix. Added C53, C54, C55 and U16 (Conway 1968 and Studer et al. 1998, all supported), removed C52, moved C20 to an in-text link row, and marked T1-18 fixed. Conway was checked against the author's scan of the Datamation pages, and Studer et al. against the authors' copy in the KIT repository.

* Recorded commit f8ed21a, which replaces a8de5d8: the spawner-recruitment repository reference now pins commit 2cacba4 (2026-08-31, the head of main on 2026-12-10). U05 and U07 hold at that commit.

* Recorded commits b9eb393 and ee6aa0a from the appendix review session. Added A1-5.3e (the Yukon Chinook Zenodo archive, supported) and gave A1-6.4b and A2-01 and A2-21 their new links. Problems 15–22 and 25 are closed (22 by commit a8de5d8 too), and 23 is closed in part. Ran the reference check again after the bib changes and added the Open Library record for Groot and Margolis, whose URL is gone.

* Recorded commit ce40088: C51 (Evans 2004, shared language) is supported; C52 (Kleppmann 2017, derived data) is not checked, because the book is closed and O'Reilly blocks scripts; T1-18 (SSSOM link) is partly supported, because the page says "Ontology Mappings". Synced 19 appendix rows with commit b9eb393, which applied the ledger fixes; A1-2.2a stays partly supported. Checked the four proposed sources (Conant and Ashby, Meadows, Gruber, Ostrom) and the four reference-to-link swaps; verdicts are in the README.

## 2026-12-10

* Synced U06 and U09 with commit 7979f80. U06 now says the providers were credited in acknowledgments and a table note, as C45 shows. U09 now says the Big Bar landslide was found in 2019; the BC government incident page gives 23 June 2019 as the report date. Both stay supported.
* Synced the ledger with commits 57fc597 (the accepted drops and adds) and a4fc223 (the five fixes for uncited claims). New rows C47 (Katz et al. 2019), C48 (Michener and Jones 2012), C49 (K. Connors et al. 2026) and C50 (Lin et al. 2020) are supported; C25 adds Cannon et al. 2024. C39 and C41 now cite Peng et al. 2018 and Lin et al. 2020. U01, U02, U03, U05, U06, U07, U08, U09 and U12 are now supported. The 7 dropped references are marked not cited. The paper cites 38 references.
* Brett accepted the drop-and-add proposal (D1–D6, A0, A2–A7); the main session applies it. Proposed a source or new wording for U02, U06, U08, U09 and U12, each from a source already in the bib. Checked the Cannon et al. 2024 author names against the publisher's metadata: they match.
* Added U14 (the Cohen Commission sentence, supported by TR10) and U15 (the RDA working group sentence, supported by the linked pages). Took the word counts from the main session: 4,107 main-text words, abstract 288, Box 1 about 175.
* Synced the ledger with commits 116fb37, 6ce55e0, f87714e and 69d2f01 and with the three dataset-lineage sentences that Brett accepted. C24 is fixed (Carroll et al. 2020). C36, C37 and U10 left the text. C29 and C34 moved. New rows C44, C45 and C46 (Evans 2004) are supported. Carroll et al. 2019 is no longer cited. Checked the new Table 1 and appendix links (T1-16, T1-17, A1-7.1b, A2-22 to A2-25); the workshop page's name differs from the manuscript's.
* Read Volk et al. 2014, Montenegro 2019 and Michener and Jones 2012 in full, from PDFs that Brett saved. Synced the ledger with commits 9419459 and 5d7d9c8, which applied nine fixes: C05, C13, C21, C23, C26, C27, C31, C34 and C40 are now supported, and new row C43 covers the trust sentence that now cites Tattersall et al. Updated the gap rows that quote changed text.
* Read Tattersall et al. 2025 in full, from the open-access PDF that Brett saved. C26 stays partly supported: the source supports "seemingly at odds" but not "an inherent challenge". Read 8 of the top 10 literature-gap candidates in full and added their passages and fit to `literature-gaps.csv`.
* Read 5 more sources: Marmorek et al. 2011 (the Library and Archives Canada copy), Bull et al. 2022, Atkinson et al. 2025 and Peterman and Dorner 2012 (free at the publisher) in full, and NRC 2007 pp. 41–42. C22, C29 and C37 are now supported. C27 stays partly supported and C05 stays not supported, now judged from the full texts. The quotes were checked again against commit 77477c0, which cites Ward et al. 2025 for U11.
* Built the bundle from the first full check of the manuscript at commit d0ab986: 42 cited claims in the main text, 106 claims in Table 1 and the appendices checked against the pages they link, and 13 uncited claims that need a citation.
