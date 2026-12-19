// Roster: monster-mash-bloodthirster.txt. See rules/monster-mash-bloodthirster.md.
#set page(paper: "a4", margin: 4mm)
#set text(font: ("Arial", "Liberation Sans"), size: 7.1pt, hyphenate: true)
#set par(leading: 0.26em, spacing: 0.16em)

#let ink = rgb("#171717")
#let muted = rgb("#595959")
#let linec = rgb("#bdb6aa")
#let soft = rgb("#f3efe6")
#let teal = rgb("#006b78")
#let red = rgb("#8a2634")
#let blue = rgb("#0078aa")
#let hazard-green = rgb("#08752b")
#let attachment-red = rgb("#d42132")
#let gold = rgb("#9a6500")
#let purple = rgb("#6b3fa0")
#let indigo = rgb("#3749a6")
#let teal-soft = rgb("#e3f2f2")
#let blue-soft = rgb("#e6f0f8")
#let cellpad = (x: 1.25pt, y: 0.76pt)
#let r(body) = text(fill: red, weight: "bold", body)
#let p(owner, name) = text(fill: blue, weight: "bold")[#owner#if name != "" { [ #name] } phase]
#let b(body) = text(fill: blue, weight: "bold", body)
#show "Psychic": b("Psychic")
#show "Psyker": b("Psyker")
#show "GRENADES": r("GRENADES")
#show "Hazardous": body => box(highlight(fill: rgb("#d7f8c8"), text(fill: hazard-green, weight: "bold", body)))

#let head(title, note: none, title-fill: teal) = {
  grid(columns: (1fr, auto), gutter: 2pt, align: horizon,
    text(size: 8pt, weight: "bold", fill: title-fill, upper(title)),
  )
  if note != none { text(size: 5.5pt, fill: muted, note) }
  line(length: 100%, stroke: 0.35pt + ink)
}

#let card(title, body, note: none, stroke: teal, title-fill: teal) = {
  rect(width: 100%, stroke: 0.45pt + stroke, inset: 1.8pt, radius: 0.7pt)[
    #head(title, note: note, title-fill: title-fill)
    #v(0.8pt)
    #body
  ]
}

#let group(body, stroke: blue) = rect(width: 100%, stroke: 1.5pt + stroke, inset: 1.2pt, radius: 1pt)[#body]

#let rule(name, body) = block(stroke: (left: 1pt + teal), inset: (left: 1.7pt), width: 100%)[*#name:* #body]

#let stats(rows) = {
set text(size: 7pt)
table(
  columns: (2.1fr, .65fr, .6fr, .9fr, .6fr, .65fr, .6fr),
  inset: cellpad, stroke: 0.25pt + linec,
  fill: (x, y) => if y == 0 { teal-soft },
  table.header[*Model*][*M*][*T*][*Sv*][*W*][*Ld*][*OC*], ..rows,
)}

#let weapons(rows, widths: (2fr, .7fr, .9fr, .62fr, .55fr, .55fr, .9fr, 2.1fr)) = {
set text(size: 7pt)
table(
  columns: widths,
  inset: cellpad, stroke: 0.25pt + linec,
  fill: (x, y) => if y == 0 { blue-soft },
  table.header[*Weapon*][*Rng*][*A*][*Hit*][*S*][*AP* #linebreak() #text(size: 4.4pt, fill: red, weight: "bold", "Draught*")][*D*][*Key*],
  ..rows,
)}

// Conditional Hit aura marker lives inside each eligible Hit cell.
#let damaged-hit(skill) = [#skill #r("3+**") #linebreak() #text(size: 5pt, fill: red, weight: "bold", "RR1*")]
#let hit(skill) = [#skill #linebreak() #text(size: 5pt, fill: red, weight: "bold", "RR1*")]
#let khit(skill) = [#hit(skill) #linebreak() #text(size: 5.5pt, fill: red, weight: "bold", "+1*")]
#let gap = v(2.8pt)

#grid(columns: (1fr, auto), gutter: 5pt, align: horizon)[
  #text(size: 9pt, weight: "bold")[CHAOS DAEMONS - MONSTER MASH]
  #text(size: 4.6pt, fill: muted)[11TH EDITION | Daemonic Incursion / Warp Rifts | Take and Hold | Bloodthirster & Skarbrand]
]
#line(length: 100%, stroke: 0.8pt + teal)
#v(2pt)

#grid(columns: (1fr, 1fr, 1fr), gutter: 4pt, align: top)[
  #card("Be'lakor", note: "WARLORD | MONSTER | FLY | PSYKER | Stealth | Deep Strike | Deadly Demise D6")[
    #stats(([Be'lakor], [12"], [11], [3+/4++], [20], [6+], [5]))
    #v(1pt)
    #weapons((
      [Shades - safe], [18"], [9], [#hit([2+])], [5], [-2 #linebreak() #r("-3*")], [1], [Devs, Ignores Cover, Psychic],
      [Shades - focused], [18"], [12], [#hit([2+])], [6], [-3 #linebreak() #r("-4*")], [1], [Devs, Ignores Cover, Hazardous, Psychic],
      [Blade - strike], [M], [7], [#damaged-hit([2+])], [14], [-4 #linebreak() #r("-5*")], [D6+1], [Devs],
      [Blade - sweep], [M], [14], [#damaged-hit([2+])], [8], [-3 #linebreak() #r("-4*")], [1], [Sustained 1],
    ))
    - *Strategic Commander:* #r("+1 CP") at the start of each battle round unless destroyed. Only your mandatory Warlord triggers it. Separately, gain 1 core CP each player’s turn.
    - *Dark Master:* #r("Shadow*") area within 6" is your Shadow of Chaos.
    - *Shadow Form (Psychic):* choose at start of each battle round for that round:
      #linebreak() *Wreathed:* #r("18\"*") friendly Daemon units within 6" can only be shot by models within 18".
      #linebreak() #r("Pall* (enemy aura):") #p("THEIR", "Command") Battle-shock step: enemies within 9" below Starting Strength test (single models: any lost W). One test per unit in this step. Each enemy failed Battle-shock within 9" heals Be'lakor D3.
      #linebreak() *Shadow Lord:* #r("RR1*") friendly Daemon units within 6" re-roll Hit 1s.
    - *Damaged 1-7W:* #r("Hit**") -1 to Hit. Psychic weapons can ignore Hit and BS/WS modifiers.
  ]
  #gap
  #card("Great Unclean One", note: [MONSTER | NURGLE | PSYKER | Deep Strike | Deadly Demise D6])[
    #stats(([GUO], [7"], [12 #linebreak() #r("13*")], [5+/4++ #linebreak() #r("5+++*")], [20], [6+], [5]))
    #v(1pt)
    #weapons((
      [Plague flail], [6"], [D6+1], [#hit([3+ #r("4+**")])], [7], [-2 #linebreak() #r("-3*")], [2], [#r("Enemy T-1*")],
      [Putrid vomit], [12"], [D6+3], [-], [5], [-2 #linebreak() #r("-3*")], [1], [Ignores Cover, Torrent, #r("Enemy T-1*")],
      [Bilesword - strike], [M], [6], [#damaged-hit([2+])], [10], [-2 #linebreak() #r("-3*")], [D6+1], [Lethal, #r("Enemy T-1*")],
      [Bilesword - sweep], [M], [12], [#damaged-hit([2+])], [7], [-1 #linebreak() #r("-2*")], [1], [Lethal, #r("Enemy T-1*")],
    ))
    - #r("Nurgle auras* 6\":") friendly Nurgle Daemons are in Shadow and have +1 T (self included; T12 / #r("13*") above).
    - #r("Enemy T-1* = Nurgle's Rot (Psychic):") end of #p("YOUR", "Movement"), choose enemy within 12": #r("-1 T to that selected enemy") until start of #p("YOUR NEXT", "Movement").
    - *Endless Gift:* #r("5+++*") = FNP 5+, replaces native 6+; no extra Shadow bonus.
    - *Damaged 1-7W:* #r("Hit**") -1 to Hit. Vomit auto-hits.
  ]
  #gap
  #card("Flesh Hounds", note: "BEAST | KHORNE | Deep Strike")[
    #stats(([All models], [12"], [4], [7+/5++ #linebreak() #r("3+++*")], [2], [7+], [1]))
    #v(1pt)
    #weapons((
      [Burning roar (x1)], [12"], [D6], [-], [4], [0 #linebreak() #r("-1*")], [1], [Ignores Cover, Torrent],
      [Gore-drenched fangs (x5)], [M], [3 #linebreak() #r("4*")], [#khit("3+")], [5], [-1 #linebreak() #r("-2*")], [1], [-],
    ))
    - *Collar of Khorne:* #r("3+++*") = FNP 3+ vs *Psychic Attacks only*.
    - #r("4* / Shadow*:") Skarbrand within 6": +1 melee A and unit in Shadow. Roar unaffected. #r("Bloodthirster*") within 6" gives +1 melee Hit and Shadow.
    - *Hunters from the Warp:* end of #text(fill: blue, weight: "bold")[THEIR turn], if unengaged, may place this unit into Strategic Reserves; no CP or Shadow required.
  ]
][
  #card("Bloodthirster", note: "MONSTER | FLY | KHORNE | Deep Strike | Deadly Demise D6")[
    #stats(([Bloodthirster], [12"], [11], [3+/4++], [18], [6+], [5]))
    #v(1pt)
    #weapons((
      [Hellfire breath], [12"], [D6], [-], [5], [-1 #linebreak() #r("-2*")], [1], [Ignores Cover, Torrent],
      [Great axe of Khorne - strike], [M], [7 #linebreak() #r("9*") #linebreak() #r("10**")], [#khit("2+")], [16 #linebreak() #r("18*")], [-4 #linebreak() #r("-5*")], [D6+2], [-],
      [Great axe of Khorne - sweep], [M], [14 #linebreak() #r("16*") #linebreak() #r("17**")], [#khit("2+")], [10 #linebreak() #r("12*")], [-2 #linebreak() #r("-3*")], [2], [-],
    ))
    - #r("Khorne auras*") within 6" including self: friendly Khorne Daemons are in Shadow and gain #r("+1 to melee Hit rolls*"). Unmodified 1 still fails.
    - *A’rgath, the King of Blades:* in own Shadow #r("+2 A and S*") on axe (outside Shadow +1 each instead). Within 6" of Skarbrand add 1 A for #r("10 / 17**").
    - *Damaged 1–6W:* −1 Hit cancels own +1 in melee (still 2+). Breath auto-hits.
    - *Relentless Carnage:* end of #p("EITHER PLAYER'S", "Fight"), pick one engaged enemy. Roll #r("8D6"), each 4+ deals 1 mortal wound.
  ]
  #gap
  #rect(width: 100%, stroke: 2pt + attachment-red, inset: 2pt, radius: 1pt)[
    #card("Sloppity Bilepiper", note: "INFANTRY | CHARACTER | NURGLE | Leading Plaguebearers | Deep Strike")[
      #stats(([Bilepiper], [5" #linebreak() #r("6*")], [5 #linebreak() #r("6*")], [7+/5++], [5], [7+ #linebreak() #r("6+*")], [1]))
      #v(1pt)
      #weapons(([Marotter], [M], [4], [#hit([3+])], [5], [0 #linebreak() #r("-1*")], [1], [Lethal]))
      - *Disease of Mirth:* start of #p("EITHER PLAYER'S", "Fight"), each enemy unit within 6" of the Bilepiper tests Battle-shock except Monsters and Vehicles.
      - *Jolly Gutpipes:* while leading, #r("+1 Move (M6*)") and re-roll Advances. Keeps both if bodyguards die. Icon #r("Ld6+*"), instrument +1 Charge while bearers live.
      - #r("GUO within 6\": T6* and Shadow.")
    ]
    #gap
    #card("Plaguebearers", note: "INFANTRY | BATTLELINE | NURGLE | Bilepiper attached | Deep Strike")[
      #stats(([Plaguebearer], [5" #linebreak() #r("6*")], [5 #linebreak() #r("6*")], [7+/5++], [2], [7+ #linebreak() #r("6+*")], [2]))
      #v(1pt)
      #weapons(([Plaguesword], [M], [2], [#hit([3+])], [4], [-1 #linebreak() #r("-2*")], [1], [Lethal]))
      - *Infected Outbreak:* end of #p("YOUR", "Command"), a controlled objective in range stays yours until enemy control exceeds yours at end of #p("EITHER PLAYER'S", "").
      - #r("Bilepiper*: M6*") and re-roll Advances while led. Icon #r("Ld6+*"), instrument +1 Charge while bearers live.
      - #r("GUO within 6\": T6* and Shadow.")
    ]
  ]
  #gap
  #card("Nurglings", note: "SWARM | BATTLELINE | NURGLE | Infiltrators | Deep Strike")[
    #stats(([Nurgling], [5"], [3 #linebreak() #r("4*")], [7+/5++], [4], [8+], [0]))
    #v(1pt)
    #weapons(([Claws and teeth], [M], [4], [#hit([5+])], [2], [0 #linebreak() #r("-1*")], [1], [Lethal]))
    - *Infiltrators:* deploy >8" horizontally from both enemy deployment zone and all enemy units.
    - *Mischief Makers:* when a non-Titanic enemy in Engagement Range is picked to fight, it suffers #r("-1 to all melee Hit rolls") until end of #p("EITHER PLAYER'S", "Fight"), even against other targets.
    - #r("GUO within 6\": T4* and Shadow.")
  ]
][
  #card("Skarbrand", note: "MONSTER | KHORNE | ADVANCE AND CHARGE | Deep Strike | Deadly Demise D6")[
    #stats(([Skarbrand], [10"], [11], [3+/4++], [20], [6+], [5]))
    #v(1pt)
    #weapons((
      [Bellow of fury], [12"], [2D6], [-], [8], [-1 #linebreak() #r("-2*")], [1], [Ignores Cover, Torrent],
      [Slaughter - strike], [M], [8 #linebreak() #r("9*") #linebreak() #text(size: 5pt, fill: red, weight: "bold", "11**")], [#khit("2+")], [16], [-4 #linebreak() #r("-5*")], [6], [-],
      [Slaughter - sweep], [M], [16 #linebreak() #r("17*") #linebreak() #text(size: 5pt, fill: red, weight: "bold", "19**")], [#khit("2+")], [8], [-2 #linebreak() #r("-3*")], [2], [-],
    ))
    - #r("Khorne auras* 6\":") friendly Khorne Daemons are in Shadow; +1 A to melee weapons (self included: base 8/16 to #r("9* / 17*") above).
    - *Murderlust:* can charge after Advancing, even outside Shadow; no stratagem needed.
    - *Damaged 1-7W:* #r("A**") = +2 A to Slaughter and Carnage: #r("11 strike / 19 sweep") with aura. No damaged Hit penalty.
    - No FLY keyword. #r("Bloodthirster*") within 6" gives +1 melee Hit and Shadow.
  ]
  #gap
  #rect(width: 100%, stroke: 2pt + attachment-red, inset: 2pt, radius: 1pt)[
    #card("Skullmaster", note: "MOUNTED | CHARACTER | KHORNE | Leading Bloodcrushers | Deep Strike")[
      #stats(([Skullmaster], [10"], [7], [3+/4++], [6], [7+ #linebreak() #r("6+*")], [2]))
      #v(1pt)
      #weapons((
        [Blade of blood], [M], [5 #linebreak() #r("6*")], [#khit("2+")], [6], [-2 #linebreak() #r("-3*")], [3], [-],
        [Juggernaut horn], [M], [4 #linebreak() #r("5*")], [#khit("4+")], [6], [-1 #linebreak() #r("-2*")], [1], [Extra Attacks, Lance, #r("Devs*")],
      ))
      - *Skullmaster's Fury:* while leading, after unit charges, all its horns gain #r("Devs*") until end of that turn; self keeps this after bodyguards die.
      - *Devastating Charge:* after unit charges, every enemy in its Engagement Range takes a Battle-shock test.
      - #r("Bodyguard buffs*:") icon #r("Ld6+*"); instrument +1 Charge while bearers live. Skullmaster counts for Brass Stampede.
      - #r("Skarbrand* within 6\":") +1 melee A and Shadow. Horns: Extra Attacks alongside blade; Lance +1 Wound after charge. #r("Bloodthirster*") within 6" gives +1 melee Hit and Shadow.
    ]
    #v(2.8pt)
    #card("Bloodcrushers", note: "MOUNTED | KHORNE | Skullmaster attached | Deep Strike")[
      #stats(([Bloodcrusher], [10"], [7], [3+/5++], [4], [7+ #linebreak() #r("6+*")], [2]))
      #v(1pt)
      #weapons((
        [Hellblade], [M], [2 #linebreak() #r("3*")], [#khit("3+")], [5], [-2 #linebreak() #r("-3*")], [2], [-],
        [Juggernaut horn], [M], [4 #linebreak() #r("5*")], [#khit("4+")], [6], [-1 #linebreak() #r("-2*")], [1], [Extra Attacks, Lance, #r("Devs*")],
      ))
      - *Brass Stampede:* after charge, pick one engaged enemy; roll D6 per model in this unit, #r("including attached Skullmaster"): each 4+ = D3 mortals.
      - #r("Skullmaster*:") while leading, charge gives horns #r("Devs*") until end of that turn; all engaged enemies test Battle-shock.
      - *Icon / instrument:* #r("Ld6+*") and +1 Charge while respective bearers live; includes leader.
      - #r("Skarbrand* within 6\":") +1 melee A and Shadow. #r("Bloodthirster*") within 6" gives +1 melee Hit and Shadow.
    ]
  ]

  #gap
  #card("Screamers", note: "BEAST | FLY | TZEENTCH | Deep Strike")[
    #stats(([Screamer], [14"], [4], [6+/4++], [3], [7+], [1]))
    #v(1pt)
    #weapons(([Lamprey bite], [M], [3], [#hit([3+])], [6], [-2 #linebreak() #r("-3*")], [2], [Anti-Monster 4+, Anti-Vehicle 4+]))
    - *Slashing Dive:* #p("YOUR", "Movement"), after a Normal move: select one enemy moved over; roll 1D6 per Screamer in unit, each 4+ = 1 mortal wound.
    - No dive after Advance, Fall Back or arrival. No native Devs: unmodified Wound rolls of 4+ score critical wounds against Monsters and Vehicles, dealing normal damage.
  ]


]

#v(5pt)
#line(length: 100%, stroke: 1.2pt + gold)
#text(size: 7pt, weight: "bold", fill: gold)[ARMY RULES & DAEMONIC INCURSION STRATAGEMS]
#v(3pt)
#set text(size: 7pt)
#let strat(title, body) = rect(width: 100%, stroke: 0.8pt + red, inset: 3.2pt, radius: 1pt)[
  #head(title, title-fill: red)
  #v(2.2pt)
  #body
]
#grid(columns: (1fr, 2fr), gutter: 5pt, align: top)[
  #card("Shadow of Chaos & Warp Rifts")[
    #rule("Shadow areas")[Own deployment zone always. At start of ANY #p("EITHER PLAYER'S", ""), control at least half the objectives in No Man's Land / enemy zone: that area is Shadow until end of the SAME #p("EITHER PLAYER'S", ""). No objectives there = no Shadow this way.]
    #rule("Manifestation")[Friendly Daemons in Shadow: +1 Battle-shock roll; success heals one model D3 W, or return up to D3 destroyed Plaguebearers or Nurglings to that unit instead. Never return Characters.]
    #rule("Terror")[Enemy in Shadow and/or within 6" of GUO, Bloodthirster or Skarbrand: -1 Battle-shock; failure causes D3 mortals.]
    #rule("Warp Rifts")[Arriving Monsters cannot use their own newly arriving aura for closer placement. Deep Strike #r(">6\" horizontally") from enemies if set up *wholly* in Shadow and/or wholly within 6" of a matching-god Greater Daemon; otherwise >8". These are strict distances.]
  ]
][
  #grid(columns: (1fr, 1fr), gutter: 6pt, align: top)[
    #strat("1. THE REALM OF CHAOS - 1CP")[End of #text(fill: blue, weight: "bold")[THEIR turn]: up to 2 Daemon units in Shadow, or 1 elsewhere; all unengaged. Place in Strategic Reserves; #r("MUST ingress") in #p("YOUR NEXT", "Movement"), even turn 1.]
  ][
    #strat("2. WARP SURGE - 1CP")[#p("YOUR", "Charge"): one Daemon unit *in Shadow* can charge after Advancing this turn. Lasts until end of #p("YOUR", "Charge").]
  ][
    #strat("3. DRAUGHT OF TERROR - 1CP")[#p("YOUR", "Shooting") / #p("EITHER PLAYER'S", "Fight"). Target #r("ONE Daemon unit not yet selected to shoot/fight"). Until end of #p("YOUR", "Shooting") / #p("EITHER PLAYER'S", "Fight"), respectively: improve AP of weapons equipped by models in that unit by 1 (#r("AP -1 becomes -2")). Against Battle-shocked targets, re-roll Wound rolls.]
  ][
    #strat("4. DAEMONIC INVULNERABILITY - 1CP")[#p("THEIR", "Shooting"), just after targets selected: one targeted Daemon unit re-rolls invulnerable saves of 1 until end of #p("THEIR", "Shooting").]
  ][
    #strat("5. DENIZENS OF THE WARP - 1CP")[#p("YOUR", "Movement"): one arriving Deep Strike Daemon unit may set up >6" horizontally from enemies anywhere, without Shadow requirement.]
  ][
    #strat("6. CORRUPT REALSPACE - 1CP")[Start of #p("EITHER PLAYER'S", "Command"). One Daemon unit on controlled objective: sticky until opponent controls it at start/end of any turn; while yours, area within 6" is Shadow.]

  ]
]
