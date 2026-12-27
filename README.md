# Thousand Sons Reference Sheet

Printable Warhammer 40,000 10th edition reference sheet for a 2000 point Thousand Sons Grand Coven list.

The canonical printable artifact is `thousand-sons-reference.pdf`, generated from `sheet.typ`.

To rebuild it:

```sh
typst compile sheet.typ thousand-sons-reference.pdf
```

`index.html` is kept as the earlier browser-print version.

GitHub Pages now opens the [Chaos Daemons Warp Rifts PDF](https://kaashif.github.io/ref-sheet/output/pdf/chaos-daemons-skullmaster-reference.pdf) by default. Other PDFs remain available at their existing paths.

The [Chaos Daemons Anki deck](https://kaashif.github.io/ref-sheet/output/anki/chaos-daemons-skullmaster.apkg) contains 116 cards covering this roster's abilities, army/detachment rules, six stratagems, both selected enhancements, both players' primary scoring across all five Take and Hold matchups, and a buff/support checklist for each unit. See [deck coverage and rebuilding instructions](anki/README.md). Import or re-import the `.apkg` in Anki using **File > Import**.

## Monster Mash with Flamers and two Flesh Hound packs

[Print the one-page A4 sheet](output/pdf/monster-mash-flamers.pdf) · [Planner roster](monster-mash-flamers.json) · [Typst source](monster-mash-flamers.typ) · [Rules and build notes](rules/monster-mash-flamers.md)

## Additional reference sheets

- [Monster Mash v39.17](output/pdf/monster-mash-39.pdf) covers the [1,995-point roster](monster_mash_39_list) on one A4 page. Rebuild with `typst compile monster-mash-39.typ output/pdf/monster-mash-39.pdf`. It uses the [Skullmaster sheet and audit](rules/chaos-daemons-skullmaster-audit-2026-11-01.md) with Flamers removed. The [Chaos Daemons faction pack](https://assets.warhammer-community.com/eng_22-07_warhammer_40%2C000_faction_pack_chaos_daemons-lycqqrymwe-qogh4b5yly.pdf) supplies the Bilepiper and Nurgling profiles, Jolly Gutpipes, Disease of Mirth, Mischief Makers and the Battleline return option for Plaguebearers and Nurglings. [December rules check](rules/monster-mash-39-audit.md) covers Be’lakor’s mandatory Warlord role and CP income.
- `output/pdf/chaos-daemons-skullmaster-reference.pdf` is the one-page A4 portrait Daemonic Incursion / Warp Rifts sheet for the supplied New Recruit v37.8 roster, saved verbatim in `chaos_daemons_skullmaster_list`. Includes Skullmaster leading Bloodcrushers, Flesh Hounds, and the equipped Plaguebearer/Bloodcrusher icons and instruments. Rebuild with `typst compile chaos-daemons-skullmaster-reference.typ output/pdf/chaos-daemons-skullmaster-reference.pdf`. Sources and interactions are in `rules/chaos-daemons-skullmaster-audit-2026-11-01.md`.
- `output/pdf/chaos-daemons-monster-mash-reference.pdf` is the one-page A4 portrait Monster Mash Daemonic Incursion sheet for the 1,990-point New Recruit v36.49 / Data v2 roster, saved verbatim in `monster_mash_list`. Rebuild with `typst compile chaos-daemons-monster-mash-reference.typ output/pdf/chaos-daemons-monster-mash-reference.pdf`. Rules sources, applied buffs and loadout assumptions are in `rules/monster-mash-audit-2026-10-16.md`.
- `output/pdf/2026-09-17.pdf` is the dated A4 portrait Thousand Sons sheet for New Recruit v36.2 / Data v13: the original one-page reference plus a second page of Priority Assets mirror deployment examples against big Knights. Rebuild with `typst compile 2026-09-17.typ output/pdf/2026-09-17.pdf`. Deployment notes live in `deployment-examples.typ`; attributed map artwork is in `assets/deployments/`. Unspecified weapons retain the previously requested Rubric warpflamers/Soulreaper and Terminator Soulreapers.
- `output/pdf/tsons-grand-coven-2000-reference.pdf` is the one-page A4 portrait Grand Coven sheet for the New Recruit v35.82 roster.
- `necrons-reference.pdf` is the Triple C'tan Awakened Dynasty sheet built from `necrons_list`.
- `necrons-nekrosor-reference.pdf` is the Nekrosor Awakened Dynasty sheet built from `necrons_nekrosor_list`.

## Monster Mash with a Bloodthirster

[Print the one-page reference](output/pdf/monster-mash-bloodthirster.pdf) · [Army list](monster-mash-bloodthirster.txt) · [Typst source](monster-mash-bloodthirster.typ) · [Rules and build notes](rules/monster-mash-bloodthirster.md)
