# Literature review: redundancy, buffering and pair knockouts (2026-12-10)

Purpose: to place `OpenWorldRecursiveViability/Resources/Redundancy.lean` and the draft yeast pair
pre-registration against what is already known. Every claim below comes from a source found by web
search on 2026-12-10. Where only a summary or abstract was read, that is stated. Nothing here was
checked against full texts unless noted.

## 1. What the Lean file says

A capacity is served by n routes, and each route alone covers the demand. Then:

- losing fewer than n routes keeps the capacity viable;
- with two or more routes, a single loss changes nothing;
- losing both routes of a two-route capacity fails it, so the pair costs more than the sum of its
  singles (synergy), while a pair from two different capacities costs exactly the sum;
- under feedback with loop gain G, an open-loop effect d shows only as d/(1+G).

These are elementary facts. The file is useful as a precise statement of the model, not as a
discovery.

## 2. The biology already says most of this

**Buffering by genes in the same process.** Hartman, Garvik and Hartwell (2001, Science 291:1001)
argued that the buffering of variation in one gene is most often due to a small number of other
genes working in the same biochemical process. They also allowed buffering from processes outside
the primary gene's own. This is the redundancy model in words, 25 years ago.

**Paralogs stay redundant.** Dean, Davis, Davis and Petrov (2008, PLoS Genetics 4:e1000113) report
that many yeast duplicate pairs keep substantial redundancy for around 100 million years, and that
the double deletion of a duplicate pair has about the fitness effect expected from deleting the
ancestral single gene. DeLuna et al. (2008, Nature Genetics 40:676) used single and double
deletions to show that whole-genome-duplication paralogs are often dispensable one at a time but
not together. Musso, Costanzo et al. (2008, Genome Research 18:1092) found that some paralog pairs
keep buffering and others have diverged, with more buffering seen under stress.

**Global maps.** Costanzo et al. (2016, Science 353:aaf1420) built about 23 million double mutants,
covering about 90% of yeast genes, and found about 550,000 negative and 350,000 positive
interactions. Negative interactions connect functionally related genes, and genes with similar
interaction profiles cluster into modules. Data are at thecellmap.org. (Read: abstract and summary.)

**Between-pathway versus within-pathway.** Kelley and Ideker (2005, Nature Biotechnology 23:561)
used protein networks to explain genetic interactions. Between-pathway explanations (two parallel,
redundant pathways inside one process) fit better than within-pathway ones. A later summary puts
the ratio at about 3.5 to 1 and concludes that genetic interactions mostly bridge redundant
processes. (Read: abstract and secondary summaries.)

**Condition dependence.** A yeast study found most synthetic interactions show only in some
environments, partly because compensation is absent under some nutrient conditions, and concluded
that functional redundancy may be "more apparent than real". (Read: search snippet only; full
citation to confirm before use.)

**Distributed robustness.** Wagner and colleagues (Felix and Wagner 2008, Heredity) separate two
causes of robustness: redundancy (a backup gene) and distributed robustness (buffering spread
across a network). The Lean file models only the first.

**Robustness and feedback in general.** Kitano (2004, Nature Reviews Genetics 5:826) treats
robustness as a basic property of evolvable systems, with feedback among its mechanisms. The
1/(1+G) result is the standard sensitivity function of classical feedback control. It is textbook
material and needs no new citation.

## 3. Noble's claims

- Noble describes cardiac pacemaking as built from several interlocking mechanisms, any of which can
  generate rhythm, so removing one does not stop it ("The cardiac pacemakers: a paradigm of
  robustness in evolutionary biology").
- The "80% of the current" figure appears in secondary press coverage of his heart-cell models. The
  "about 10% rate change" figure comes from the interview the user pasted. **I found no primary
  source for the 10% figure.** So `gain_of_heart` (G = 7) proves arithmetic on figures from an
  interview. It is not a measured loop gain.
- Noble's Nature piece (a review of Philip Ball's *How Life Works*) argues against the "genes as
  blueprint" view. I did not read it and could not confirm its date from the search.

## 4. Polygenic prediction

Hingorani et al. (2023, BMJ Medicine 2:e000554) analysed 926 polygenic scores for 310 diseases. The
median detection rate at a 5% false-positive rate was 11%. They conclude that polygenic scores
perform poorly for screening and individual prediction. They note that this conclusion is
disputed. This fits Noble's point that single-gene and additive-gene readings predict little, but
the paper does not test redundancy as the cause.

## 5. What this means for our work

1. **The core pair prediction is not new.** "Negative interactions are concentrated in pairs that
   share a function" is already in Hartman 2001, Kelley and Ideker 2005 and Costanzo 2016. A test
   that only checks this would confirm known biology and say nothing about the framework.
2. **What could be new is the framework's specific mapping.** The framework names particular
   capacities (Watcher, Skin). The useful question is whether *those* classes behave like redundant
   capacities more than other GO slim classes of similar size do. That is a test of our mapping,
   not of redundancy in general.
3. **The "invisible single" signature is partly known.** Paralog work already shows mild singles
   with severe doubles. A sharper, framework-specific version: within the named classes, negative
   pairs should have milder singles than negative pairs in other classes.
4. **Our earlier single-knockout failures have a known explanation.** Single-deletion tests cannot
   see a capacity served by redundant routes (Section 2). This explains part of the record in
   `FAILED_PREDICTIONS.md`. It does not rescue those predictions, and it must not be used to
   reinterpret them after the fact.
5. **Feedback masking is a second, separate reason.** Even without a backup route, feedback shrinks
   an observed effect by 1/(1+G). The pair test cannot tell feedback from redundancy, so the prereg
   should not claim to.

## Sources

- Costanzo et al. 2016, PubMed: https://pubmed.ncbi.nlm.nih.gov/27708008/ ; supplement:
  https://boonelab.ccbr.utoronto.ca/supplement/costanzo2016
- Musso, Costanzo et al. 2008, Genome Research: https://pmc.ncbi.nlm.nih.gov/articles/PMC2493398
- Hartman, Garvik and Hartwell 2001: https://scilit.com/publications/73f04b4789ef9fc9c3c90a67ea4caa19
- Kelley and Ideker 2005: https://bioinformatics.ucsd.edu/node/22165 ; secondary summary:
  https://pmc.ncbi.nlm.nih.gov/articles/PMC1865586
- DeLuna et al. 2008: https://www.nature.com/articles/ng.123
- Dean, Davis, Davis and Petrov 2008: https://petrov.stanford.edu/s/53.pdf
- Felix and Wagner 2008: https://www.ieu.uzh.ch/wagner/papers/FelixWagner_Heredity08.pdf
- Kitano 2004: https://pubmed.ncbi.nlm.nih.gov/15520792/
- Noble, cardiac pacemakers and robustness: https://pmc.ncbi.nlm.nih.gov/articles/PMC4048086 (to
  confirm this is the pacemaker paper); press coverage of the 80% figure:
  https://www.taipeitimes.com/News/editorials/archives/2008/01/26/2003398954
- Hingorani et al. 2023: https://pmc.ncbi.nlm.nih.gov/articles/PMC10582890
- Not yet found: Kuzmin et al. 2018 (trigenic interactions, Science); Stelling et al. 2004 (Cell).
