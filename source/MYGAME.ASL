'MYGAME.ASL

!resource <CHLOE.JPG>
!resource <ALSTUNE.WAV>
!resource <STOPWAV.WAV>

define game <The Ring>
	asl-version <210>
	game version <0.9.2.wav alpha>
	game author <Al Bampton>
	game copyright <© Da MaDbRiT 2000>
	game info <A Quest ASL Tutorial (transcribed by KV 2025)>
	start <storeroom>
  items <wire cutters; bouquet; lantern>
  startitems <bouquet>
  collectables <score p=0 []; moves n=0 []; huff-factor p=10 []>
  
  afterturn {
    if not is <#quest.command#;score> then {
      set <moves; +1>
    }
    if here <Chloe> then {
      set <huff-factor; -1>
      ' NOTE: When dealing with collectables,
      '        `-1` means "less than 1"!
      if has <huff-factor;-1> then {
        say <|n|crHuh! if you're going to ignore me - I'm off.>
        msg <|nChloe turns on her heel and marches off...>
        hidechar <Chloe>
        playerlose
      }
      if has <huff-factor;-4> and has <huff-factor;+0> then {
        msg <|nChloe seems very bored.>
      }
    }
    if is <%gameover%;1> then {
      do <bad_move>
    }
    if is <%gameover%;2> then {
      do <good_move>
    }
  }
  default fontname <arial>
  default fontsize <10>
  
  startscript {
    ' Not necessary unless using QCompiler that includes files
    extract <CHLOE.JPG>
    ' Instructions don't say to extract WAV or MIDI files
    nointro
	  'extract <alstune.mid>
    'playmidi <alstune.mid>
    extract <ALSTUNE.WAV>
    playwav <ALSTUNE>
    font <times new roman>
    msg <|jc|s60|cr"The Ring">
    'pause <3000>
    font <arial>
    msg <|s20|clA Quest tutorial by>
    'pause <3000>
    msg <|i|cgAl Bampton.|xi|n>
    'pause <5000>
    wait <|n|cr|s12Press any key to proceed...|n|cb|s00>
    msg <Please type in your first name..>
    enter <player_name>
    setstring <player_name;$lcase(#player_name#)$>
    setstring <player_name;$capfirst(#player_name#)$>
    'QCompiler that includes files fails when using next line from tutorial
    ' :- It did not include any media files until Quest 3, to my knowledge
    'playmidi <>
    ' include a 'blank' WAV that is .5 secs to stop the MIDI
	  extract <STOPWAV.WAV>
    playwav <STOPWAV>
    clear
    'had to put this next line after clear, else text remained centered
    msg <|jl|xn>
    setvar <gameover;0>
    setvar <bouquet_given;0>
    setvar <lantern_cut;0>
  }
  
  use <wire cutters> msg <There's nothing to use those on here.>
  
  command <drop #item_to_drop#> do <drop_item>
  command <score> do <showscore>
end define

define synonyms
  the = 
  bouquet of flowers;flowers = bouquet
  x;examine = look at
end define

define room <storeroom>
	look <This room is small, dingy and __
  stacked to the ceiling with piles __
  and piles of dust covered files.>
  prefix <a>
  south <Ticket Office>
  
  define object <wire cutters>
    look <They're very sturdy, with rubber covered handles.>
    take {
      give <wire cutters>
      hideobject <wire cutters>
      msg <You take the wire cutters.>
    }
    prefix <a pair of>
  end define
  
  define object <bouquet>
    look <a beautiful bouquet of spring flowers>
    take {
          give <bouquet>
          hideobject <bouquet>
          msg <You take the bouquet.>
    }
    hidden
  end define
  
end define

define room <Ticket Office>
  look <This room has very high vaulted ceilings and, in its heyday, was __
  illuminated by four magnificent pendant lanterns.>
  prefix <the>
  north <storeroom>
  out <platform>
  use <wire cutters> do <use_wire_cutters>
  script {
    msg <Once a grand place, it's now very badly neglected and __
    a rather sad sight, |xn>
    if is <%lantern_cut%;0> then {
      msg <only one lantern remains in place |xn>
    }
    else {
      msg <all the lanterns are missing |xn>
    }
    msg <and every single window in the room has been broken.>
  }
  
  define object <lantern>
    look <it's a beautiful example of a 19th Century __
    railway lantern, worth a small fortune to a collector.>
    prefix <an oil>
    invisible
    take msg <You can't do that, the lantern is securely fastened __
    to its suspension bracket with strong wires.>
    use <wire cutters> do <use_wire_cutters>
  end define
  
  define character <Chloe>
    look do <look_at_chloe>
    gender <she>
    speak do <speak_to_chloe>
    give <bouquet> do <give_chloe_bouquet>
  end define
end define

define room <platform>
  look <The centre of the deserted railway platform. __
  Amazingly some of the old advertising boards are still __
  legible, the promotional material outliving the products __
  themselves which have all long since ceased to exist.>
  alias <the railway station platform>
  indescription <You are on:>
  place <the; Ticket Office> {
    movechar <Chloe;Ticket Office>
    msg <Chloe follows you inside.>
    goto <Ticket Office>
  }
  place <Casey's; Antique Shop>
  script {
    movechar <Chloe;platform>
    msg <(Chloe eventually joins you, clearly reluctant to __
    be outside on such a cold day.)>
  }
  
  define object <vending machine>
    look <The cigarette vending machine is utterly wrecked, __
    it's casing having been prised open with something __
    like a wrecking bar in order to steal its contents. The rusty, __
    torn metal indicates the theft occurred many years ago.>
    prefix <a vandalised>
  end define
  
end define

define room <Antique Shop>
  look <Casey's Antique Shop is full of vaguely interesting artefacts..>
  place <the railway station; platform>
  alias <Casey's Antique Shop>
  
  define character <Casey>
    look <He's small, sharp featured and wiry, but __
    looks scrupulously honest,>
    gender <he>
    speak <Well? what ya got for me then #player_name#>
    give <lantern> choose <caseys_offer>
  end define
  
  define object <ring>
    look <A beautiful antique ring, its pure gold and __
    set with a cluster of diamonds and sapphires.>
    prefix <an antique>
    take msg <You can't afford it.. unfortunately.>
  end define
end define

define selection <caseys_offer>
  info <Having examined the lantern carefully..Casey __
  offers you a deal...>
  choice <2,500 Dollars in cold, hard, cash.> setvar <gameover;1>
  choice <The (tasteful?) painting "Reclining __
  Nude", by Van Klumpff> setvar <gameover;1>
  choice <The antique ring.> setvar <gameover;2>
  choice <You decide to keep the lantern yourself.> setvar <gameover;1>
end define

define procedure <use_wire_cutters>
  if is <%lantern_cut%;0> then {
    msg <( |iassuming you meant to use them on the lantern.|xi )>
    msg <The sharp cutters make short work of the securing __
    wires, and the valuable lantern drops into your hands.>
    give <lantern>
    hideobject <lantern>
    set <score; +10>
    set <moves; +1>
    setvar <lantern_cut; 1>
    exec <score>
  }
  else {
    msg <You've already done that!>
  }
end define

define procedure <speak_to_chloe>
  set <huff-factor;=10>
  if is <%bouquet_given%;0> then {
    if here <vending machine> then {
      say <|crFor goodness sake hurry up, it's freezing __
      out here.|cb>
    }
    else {
      say <|crI seem to spend hours waiting about for you.|cb>
    }
  }
  else {
    if here <vending machine> then {
      say <|crCould we go back inside soon please? I'm getting __
      very cold.|cb>
    }
    else {
      say <|crTell me honestly, does my bum __
      look big in this skirt?|cb>
    }
  }
end define

define procedure <look_at_chloe>
  msg <It's Chloe, your |ivery|xi pretty girlfriend|xn>
  if is <%bouquet_given%;=1> then {
    msg <, carrying the beautiful bouquet you gave her|xn>
  }
  msg <. |n( Who's a lucky boy then? )>
  show <CHLOE.JPG>
end define

define procedure <give_chloe_bouquet>
  setvar <bouquet_given;1>
  set <huff-factor;=10>
  say <|crFlowers for me? how sweet! thank you #player_name#.|cb>
  lose <bouquet>
  set <score;+3>
  set <moves;+1>
  exec <score>
end define

define procedure <bad_move>
  msg <Chloe looks furious...|n|cr"You had your chance __
  and you blew it.. #player_name#, you're a loser!!|cb>
  do <showscore>
  playerlose
end define

define procedure <good_move>
  msg <Chloe looks delighted.. |n|cr"You're a big romantic fool __
  #player_name#, buying me such a beautiful engagement ring!"|cb>
  set <score; +10>
  do <showscore>
  playerwin
end define

define procedure <drop_item>
  if is <#item_to_drop#;cutters> then {
    setstring <item_to_drop;wire cutters>
  }
  if got <#item_to_drop#> then {
    moveobject <#item_to_drop#;#quest.currentroom#>
    showobject <#item_to_drop#>
    lose <#item_to_drop#>
    msg <You drop the #item_to_drop#.>
  }
  else {
    msg <You aren't carrying the #item_to_drop#.>
  }
end define

define procedure <showscore>
  msg <|n( In ~moves~ moves, you __
  have now scored ~score~ out of 25. )>
end define

define text <intro>
  Welcome to my game.
end define

define text <win>
  Chloe has finally said Yes, so you WIN!
end define

define text <lose>
  You've lost Chloe, so you've lost this game!
end define
