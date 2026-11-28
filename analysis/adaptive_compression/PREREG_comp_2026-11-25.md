# Pre-registration: adaptive compression

Date 2026-11-25; frozen (chmod 444, SHA-256) before any confirm seed was run. Local timestamp only, no third party.
Dev seeds 100-101 (v2) and 200-201 (v3) are disclosed in DEVLOG.md; K1-K7 were set after the v3 dev run, so they
replicate dev findings on fresh seeds (5000-5009, 400 lanes each) and are low risk. K8 and K9 use cells never run on dev.

Every agent acts on a one-feature (1-bit) code out of nine binary features. Features 0-4 are predictable and
irrelevant; one hidden feature of 5-8, with hidden sign, decides whether approaching pays. It is redrawn at rate
lambda. Agents: A (keeps the most predictive feature), B (keeps the most value-relevant feature, fixed after one
search), C (B + reopens the search when its energy trend falls), Cmeta (C + chooses among three learning rates,
pays for three learners), Cmetafree (same, charged for one), full (tracks all nine features always, no
reorganisation), and controls Bsearch0 (reorganises to a random feature) and Cblindrev (reorganises without
information). Survival at T = 800 is the primary outcome. "wins" = higher survival in at least 9 of 10 seeds.

| ID | Prediction | Rule |
|---|---|---|
| K1 | Predictive compression alone does not sustain viability (by construction) | A survival <= .01 in every non-late cell |
| K2 | Same code rate, revising beats not revising | C wins over B: lambda .002, upkeep <= .005; lambda .01, upkeep <= .003 |
| K3 | Revision needs information | C wins over Bsearch0 and Cblindrev, same cells |
| K4 | AGAINST the hypothesis: keeping everything is at least as good | mean full >= mean C, lambda <= .01, upkeep <= .005 |
| K5 | Extra learning rates do not pay for themselves, but help if free under fast change | C wins over Cmeta (lambda .002, upkeep .0015-.005); Cmetafree - C >= .05 at lambda .01, upkeep 0 |
| K6 | Misleading signal | B <= .01, C >= .25, full > C (means), both cells |
| K7 | Revision is slow | C accuracy >= .88 60-119 steps after a change, <= .6 in the first 20 (lambda .002, upkeep .0015) |
| K8 | PROSPECTIVE: when upkeep rises after learning (.008 from t = 100) revising beats keeping everything | C wins over full at lambda 0 and .002 |
| K9 | PROSPECTIVE: interpolated cell lambda .005, upkeep .003 | full wins over C, C wins over B |

Limits stated in advance: one toy task; accuracy and code measures use living lanes only (survivorship); the energy
numbers are chosen by hand and decide K4 and K8 (a perfect full tracker breaks even at upkeep (.1-.04)/9 = .0067);
"improves its own learning" is only a choice among three fixed rates; A fails because its feature carries no value
information, so K1 says nothing about compression in general. No claim about real animals, models or experience.
