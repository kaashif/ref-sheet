// Roster: monster-mash-flamers.json. See rules/monster-mash-flamers.md.
#set document(title: "Monster Mash | Daemonic Incursion | Flamers and Flesh Hounds")
#set page(paper: "a4", margin: 4mm)
#let roster = json("monster-mash-flamers.json")
#let packs = roster.units.filter(u => u.name.starts-with("Flesh Hounds"))
#assert(packs.len() == 2 and packs.all(p => p.models == 5))
#assert(roster.units.map(u => u.points).sum() == roster.pointsLimit)
#set text(font: "Arial", size: 7.1pt, hyphenate: false)
#set par(leading: 0.29em, spacing: 0.16em)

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
set text(size: 6.9pt)
table(
  columns: (1fr, 18pt, 17pt, 34pt, 15pt, 20pt, 14pt),
  inset: cellpad, stroke: 0.25pt + linec,
  fill: (x, y) => if y == 0 { teal-soft },
  table.header[*Model*][*M*][*T*][*Sv*][*W*][*Ld*][*OC*], ..rows,
)}

#let weapons(rows, widths: (39pt, 16pt, 19pt, 16pt, 15pt, 20pt, 20pt, 1fr)) = {
set text(size: 6.8pt)
table(
  columns: widths,
  align: (x, y) => if x == 0 or x == 7 { left } else { center },
  inset: cellpad, stroke: 0.25pt + linec,
  fill: (x, y) => if y == 0 { blue-soft },
  table.header[*Weapon*][*Rng*][*A*][*Hit*][*S*][*AP* #linebreak() #text(size: 4.3pt, fill: red, weight: "bold", "Draught*")][*D*][*Key*],
  ..rows,
)}

// Conditional Hit aura marker lives inside each eligible Hit cell.
#let damaged-hit(skill) = [#skill #r("3+**") #linebreak() #text(size: 5pt, fill: red, weight: "bold", "RR1*")]
#let hit(skill) = [#skill #linebreak() #text(size: 5pt, fill: red, weight: "bold", "RR1*")]
#let khit(skill) = [#hit(skill) #linebreak() #text(size: 5.5pt, fill: red, weight: "bold", "+1*")]
#let gap = v(2.8pt)

#grid(columns: (1fr, auto), gutter: 5pt, align: horizon)[
  #text(size: 9pt, weight: "bold")[CHAOS DAEMONS - MONSTER MASH] #h(1fr)
  #text(size: 6.7pt, weight: "bold", fill: teal)[11TH EDITION   /   DAEMONIC INCURSION   /   TAKE AND HOLD   /   FLAMERS + FLESH HOUNDS]
]
#line(length: 100%, stroke: 0.8pt + teal)
#v(2pt)

#grid(columns: (1fr, 1fr, 1fr), gutter: 4pt, align: top)[
  #card("Be'lakor", note: "WARLORD | MONSTER | FLY | PSYKER | Deep Strike | Deadly Demise D6")[
    #stats(([Be'lakor], [12"], [11], [3+/4++], [20], [6+], [5]))
    #v(1pt)
    #weapons((
      [Shades #linebreak() safe], [18"], [9], [#hit([2+])], [5], [-2 #linebreak() #r("-3*")], [1], [Devs, Ignores Cover, Psychic],
      [Shades #linebreak() focused], [18"], [12], [#hit([2+])], [6], [-3 #linebreak() #r("-4*")], [1], [Devs, Ignores Cover, Hazardous, Psychic],
      [Blade - strike], [M], [7], [#damaged-hit([2+])], [14], [-4 #linebreak() #r("-5*")], [D6+1], [Devs],
      [Blade - sweep], [M], [14], [#damaged-hit([2+])], [8], [-3 #linebreak() #r("-4*")], [1], [Sustained 1],
    ))
    - *Strategic Commander:* #r("+1 CP") at round start if alive. Only the Warlord grants this. Both players also gain 1 core CP each turn.
    - *Stealth:* cover against ranged attacks.
    - *Dark Master:* #r("Shadow*") area within 6" is your Shadow of Chaos.
    - *Shadow Form (Psychic):* pick ONE at round start for the round.
      #linebreak() *Wreathed:* #r("18\"*") friendly Daemon units within 6" can only be shot by models within 18".
      #linebreak() #r("Pall*:") #p("THEIR", "Command") Battle-shock step: enemies within 9" below Starting Strength test (single models: any lost W). One roll per unit in this step. Each enemy failed test within 9" heals Be'lakor D3.
      #linebreak() *Shadow Lord:* #r("RR1*") friendly Daemon units within 6" re-roll Hit 1s.
    - *Damaged 1-7W:* #r("Hit**") -1 to Hit. Psychic weapons can ignore Hit and BS/WS modifiers.
    - *Focused Shades:* after shooting, one hazard roll. On 1-2 suffer 3 mortal wounds.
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
    - #r("Nurgle auras* 6\":") friendly Nurgle Daemons gain Shadow and +1 T, including self (#r("T13*")).
    - #r("Enemy T-1* = Nurgle's Rot (Psychic):") end of #p("YOUR", "Movement"), choose enemy within 12": #r("-1 T to that selected enemy") until start of #p("YOUR NEXT", "Movement").
    - *Endless Gift:* #r("5+++*") = FNP 5+, replaces native 6+. No extra Shadow bonus.
    - *Damaged 1-7W:* #r("Hit**") -1 to Hit. Vomit auto-hits.
  ]
  #gap
  #card("Nurglings", note: "SWARM | BATTLELINE | NURGLE | Infiltrators | Deep Strike")[
    #stats(([Nurgling], [5"], [3 #linebreak() #r("4*")], [7+/5++], [4], [8+], [0]))
    #v(1pt)
    #weapons(([Claws and teeth], [M], [4], [#hit([5+])], [2], [0 #linebreak() #r("-1*")], [1], [Lethal]))
    - *Infiltrators:* deploy >8" horizontally from enemy deployment zone and enemy units.
    - *Screening:* OC 0. Denies standard Deep Strike within 8" of any base.
    - *Mischief Makers:* when a non-Titanic enemy in Engagement Range is picked to fight, it suffers #r("-1 to all melee Hit rolls") until end of #p("EITHER PLAYER'S", "Fight"), even against other targets.
    - #r("GUO within 6\": T4* and Shadow.")
  ]
][
  #card("Bloodthirster", note: "MONSTER | FLY | KHORNE | Deep Strike | Deadly Demise D6")[
    #stats(([Bloodthirster], [12"], [11], [3+/4++], [18], [6+], [5]))
    #v(1pt)
    #weapons((
      [Hellfire breath], [12"], [D6], [-], [5], [-1 #linebreak() #r("-2*")], [1], [Ignores Cover, Torrent],
      [Great axe #linebreak() strike], [M], [7 #linebreak() #r("9*") #linebreak() #r("10**")], [#khit("2+")], [16 #linebreak() #r("18*")], [-4 #linebreak() #r("-5*")], [D6+2], [-],
      [Great axe #linebreak() sweep], [M], [14 #linebreak() #r("16*") #linebreak() #r("17**")], [#khit("2+")], [10 #linebreak() #r("12*")], [-2 #linebreak() #r("-3*")], [2], [-],
    ))
    - #r("Khorne auras*") within 6" including self: friendly Khorne Daemons are in Shadow and gain #r("+1 to melee Hit rolls*"). Unmodified 1 still fails.
    - *A’rgath, the King of Blades:* own Shadow gives #r("+2 A and S*") on axe (outside Shadow +1 each instead). Within 6" of Skarbrand add 1 A for #r("10 / 17**").
    - *Damaged 1-6W:* -1 Hit cancels own +1 in melee (still 2+). Breath auto-hits.
    - *Advance and charge:* spend 1 CP on Warp Surge in #p("YOUR", "Charge") while in Shadow.
    - *Relentless Carnage:* end of #p("EITHER PLAYER'S", "Fight"), pick one engaged enemy. Roll #r("8D6"), each 4+ deals 1 mortal wound.
  ]
  #gap
  #card("Plaguebearers", note: "INFANTRY | BATTLELINE | NURGLE | Deep Strike")[
    #stats(([Plaguebearer], [5"], [5 #linebreak() #r("6*")], [7+/5++], [2], [7+ #linebreak() #r("6+*")], [2]))
    #v(1pt)
    #weapons(([#text(size: 6.2pt)[Plaguesword]], [M], [2], [#hit([3+])], [4], [-1 #linebreak() #r("-2*")], [1], [Lethal]))
    - *Infected Outbreak:* end of #p("YOUR", "Command"), a controlled objective in range stays yours until the enemy has higher control at the end of #p("EITHER PLAYER'S", "").
    - *Icon* gives #r("Ld6+*"). *Instrument* adds #r("+1 to Charge rolls"). Each needs its bearer alive.
    - #r("GUO within 6\": T6* and Shadow.")
  ]
  #gap
  #card("Flamers", note: "INFANTRY | FLY | TZEENTCH | Deep Strike | Includes Pyrocaster")[
    #stats(([All models], [9"], [4], [7+/4++], [3], [7+], [1]))
    #v(1pt)
    #weapons((
      [Flickering Flames], [12"], [D6], [-], [4], [-1 #linebreak() #r("-2*")], [1], [Ignores Cover, Psychic, Torrent],
      [Flamer mouths], [M], [3], [#hit([4+])], [4], [0 #linebreak() #r("-1*")], [1], [-],
    ))
    - *Bounding Leaps:* can shoot after Falling Back.
    - *Fire Overwatch - 1 CP:* end of #p("THEIR", "Movement"), if unengaged, shoot one visible eligible enemy. Each model with line of sight and range (12") gets #r("D6 automatic hits").
  ]
  #gap
  #card("Flesh Hounds", note: "BEAST | KHORNE | Deep Strike | Home and mobile packs")[
    #stats(([All models], [12"], [4], [7+/5++ #linebreak() #r("3+++*")], [2], [7+], [1]))
    #v(1pt)
    #weapons((
      [Burning roar #linebreak() (x1)], [12"], [D6], [-], [4], [0 #linebreak() #r("-1*")], [1], [Ignores Cover, Torrent],
      [Gore-#linebreak()drenched fangs (x5)], [M], [3 #linebreak() #r("4*")], [#khit("3+")], [5], [-1 #linebreak() #r("-2*")], [1], [-],
    ))
    - *Per pack:* only the Gore Hound fires the roar.
    - *Collar of Khorne:* #r("3+++*") = FNP 3+ vs *Psychic Attacks only*.
    - #r("Skarbrand*") within 6" gives +1 melee A and Shadow. #r("Bloodthirster*") within 6" gives +1 melee Hit and Shadow.
    - *Hunters from the Warp:* end of #text(fill: blue, weight: "bold")[THEIR turn], if unengaged, may place this unit into Strategic Reserves. No CP or Shadow required.
  ]
][
  #card("Skarbrand", note: "MONSTER | KHORNE | Deep Strike | Deadly Demise D6")[
    #stats(([Skarbrand], [10"], [11], [3+/4++], [20], [6+], [5]))
    #v(1pt)
    #weapons((
      [Bellow of fury], [12"], [2D6], [-], [8], [-1 #linebreak() #r("-2*")], [1], [Ignores Cover, Torrent],
      [Slaughter - strike], [M], [8 #linebreak() #r("9*") #linebreak() #text(size: 5pt, fill: red, weight: "bold", "11**")], [#khit("2+")], [16], [-4 #linebreak() #r("-5*")], [6], [-],
      [Slaughter - sweep], [M], [16 #linebreak() #r("17*") #linebreak() #text(size: 5pt, fill: red, weight: "bold", "19**")], [#khit("2+")], [8], [-2 #linebreak() #r("-3*")], [2], [-],
    ))
    - #r("Khorne auras* 6\":") friendly Khorne Daemons gain Shadow and +1 melee A, including self (#r("9* / 17*")).
    - *Murderlust:* can charge after Advancing for free, even outside Shadow.
    - *Damaged 1-7W:* #r("A**") = +2 A to Slaughter and Carnage: #r("11 strike / 19 sweep") with aura. No damaged Hit penalty.
    - *Rapid Ingress - 1 CP:* end of #p("THEIR", "Movement"), round 2 onwards. Set up from reserves behind cover for the next charge.
    - Cannot Fly. #r("Bloodthirster*") within 6" gives +1 melee Hit and Shadow.
  ]
  #gap
  #rect(width: 100%, stroke: 2pt + attachment-red, inset: 2pt, radius: 1pt)[
    #card("Skullmaster", note: "MOUNTED | CHARACTER | KHORNE | Leader | Deep Strike")[
      #stats(([Skullmaster], [10"], [7], [3+/4++], [6], [7+ #linebreak() #r("6+*")], [2]))
      #v(1pt)
      #weapons((
        [Blade of blood], [M], [5 #linebreak() #r("6*")], [#khit("2+")], [6], [-2 #linebreak() #r("-3*")], [3], [-],
        [Juggernaut horn], [M], [4 #linebreak() #r("5*")], [#khit("4+")], [6], [-1 #linebreak() #r("-2*")], [1], [Extra Attacks, Lance, #r("Devs*")],
      ))
      - *Skullmaster's Fury:* while leading, after unit charges, all its horns gain #r("Devs*") until end of that turn. Keeps this after bodyguards die.
      - *Devastating Charge:* after unit charges, every enemy in its Engagement Range takes a Battle-shock test.
      - #r("Bodyguard buffs*:") icon #r("Ld6+*") and instrument +1 Charge while bearers live. Skullmaster counts for Brass Stampede.
      - #r("Skarbrand* within 6\":") +1 melee A and Shadow. Horns: Extra Attacks alongside blade. Lance +1 Wound after charge. #r("Bloodthirster*") within 6" gives +1 melee Hit and Shadow.
    ]
    #v(2.8pt)
    #card("Bloodcrushers", note: "MOUNTED | KHORNE | Skullmaster attached | Deep Strike")[
      #stats(([Bloodcrusher], [10"], [7], [3+/5++], [4], [7+ #linebreak() #r("6+*")], [2]))
      #v(1pt)
      #weapons((
        [Hellblade], [M], [2 #linebreak() #r("3*")], [#khit("3+")], [5], [-2 #linebreak() #r("-3*")], [2], [-],
        [Juggernaut horn], [M], [4 #linebreak() #r("5*")], [#khit("4+")], [6], [-1 #linebreak() #r("-2*")], [1], [Extra Attacks, Lance, #r("Devs*")],
      ))
      - *Brass Stampede:* after charging, pick one engaged enemy. Roll 1D6 per model in this unit, #r("including the Skullmaster"). Each 4+ deals D3 mortal wounds.
      - #r("Skullmaster*:") while leading, charge gives horns #r("Devs*") until end of that turn. All engaged enemies test Battle-shock.
      - *Icon / instrument:* #r("Ld6+*") and +1 Charge while respective bearers live, including the leader.
      - *Drop and charge:* with instrument, aim for #r("6+") from just over 6" or #r("8+") from just over 8". Allow for terrain.
      - *Horns:* attack alongside hellblades. Lance adds 1 to Wound rolls on the charge.
      - #r("Skarbrand* within 6\":") +1 melee A and Shadow. #r("Bloodthirster*") within 6" gives +1 melee Hit and Shadow.
    ]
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
    #rule("Shadow areas")[Your deployment zone always. At the start of #p("EITHER PLAYER'S", ""), check No Man's Land and the enemy zone separately. Control at least half the objectives in an area to add it for that duration. Requires at least one objective.]
    #rule("Manifestation")[Friendly Daemons in Shadow: +1 Battle-shock roll. Success heals one model D3 W, or return up to D3 destroyed Plaguebearers or Nurglings to that unit instead. Never return Characters.]
    #rule("Terror")[Enemy in Shadow or within 6" of GUO, Bloodthirster or Skarbrand takes -1 to Battle-shock rolls. On failure it suffers D3 mortal wounds.]
    #rule("Warp Rifts")[Deep Strike #r(">6\" horizontally") from enemies if set up *wholly* in Shadow and/or wholly within 6" of a matching-god Greater Daemon. Otherwise >8". No self-aura on arrival.]
  ]
][
  #grid(columns: (1fr, 1fr), gutter: 6pt, align: top)[
    #strat("1. THE REALM OF CHAOS - 1CP")[End of #text(fill: blue, weight: "bold")[THEIR turn]: up to 2 Daemon units in Shadow, or 1 elsewhere. All unengaged. Place in Strategic Reserves. #r("MUST ingress") in #p("YOUR NEXT", "Movement"), even turn 1.]
  ][
    #strat("2. WARP SURGE - 1CP")[#p("YOUR", "Charge"): one Daemon unit *in Shadow* can charge after Advancing this turn. Lasts until end of #p("YOUR", "Charge").]
  ][
    #strat("3. DRAUGHT OF TERROR - 1CP")[#p("YOUR", "Shooting") / #p("EITHER PLAYER'S", "Fight"). Pick #r("one Daemon unit before it shoots or fights"). Improve weapon AP by 1 (#r("AP -1 becomes -2")). Re-roll Wound rolls against Battle-shocked targets. Lasts until end of #p("YOUR", "Shooting") or #p("EITHER PLAYER'S", "Fight"), respectively.]
  ][
    #strat("4. DAEMONIC INVULNERABILITY - 1CP")[#p("THEIR", "Shooting"), just after targets selected: one targeted Daemon unit re-rolls invulnerable saves of 1 until end of #p("THEIR", "Shooting").]
  ][
    #strat("5. DENIZENS OF THE WARP - 1CP")[#p("YOUR", "Movement"): one arriving Deep Strike Daemon unit may set up >6" horizontally from enemies anywhere, without Shadow requirement.]
  ][
    #strat("6. CORRUPT REALSPACE - 1CP")[Start of #p("EITHER PLAYER'S", "Command"). One Daemon unit on controlled objective: sticky until opponent controls it at start/end of any turn. While yours, area within 6" is Shadow.]

  ]
]
