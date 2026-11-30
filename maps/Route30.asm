Route30_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	; warp_event  9,  7, ROUTE_30_BERRY_SPEECH_HOUSE, 1
	warp_event  7,  5, GOLDENROD_CITY, 7

	def_coord_events

	def_bg_events
	; bg_event  9, 43, BGEVENT_JUMPTEXT, Route30SignText
	; bg_event 13, 29, BGEVENT_JUMPTEXT, MrPokemonsHouseDirectionsSignText
	; bg_event 15,  5, BGEVENT_JUMPTEXT, MrPokemonsHouseSignText
	; bg_event  3, 21, BGEVENT_JUMPTEXT, Route30TrainerTipsText
	; bg_event 11,  8, BGEVENT_JUMPTEXT, Route30AdvancedTipsText
	bg_event 10,  5, BGEVENT_ITEM + POTION, EVENT_ROUTE_30_HIDDEN_POTION
	; bg_event  5, 39, BGEVENT_JUMPTEXT, BerryMastersHouseSignText

	def_object_events
	; object_event  5, 26, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, YoungsterJoey_ImportantBattleScript, EVENT_ROUTE_30_BATTLE
	; pokemon_event 5, 24, PIDGEY, SPRITEMOVEDATA_POKEMON, -1, PAL_MON_BROWN, ClearText, EVENT_ROUTE_30_BATTLE
	; object_event  5, 25, SPRITE_RATTATA_BACK, SPRITEMOVEDATA_POKEMON, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_ROUTE_30_BATTLE
	; object_event  2, 28, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerYoungsterJoey, EVENT_ROUTE_30_YOUNGSTER_JOEY
	object_event 19,  6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerYoungsterMikey, -1
	object_event  8,  9, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBug_catcherDon, -1
	object_event 24, 12, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerHikerBailey, -1
	object_event 14, 14, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCamperTed, -1
	object_event 27,  9, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerPicnickerErin1, -1
	object_event  8, 29, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermCharlie, -1
	object_event 18, 38, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermGeorge, -1
	object_event 15, 32, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermBerke, -1
	object_event 30, 27, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermKirk, -1
	object_event 27, 19, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermMathew, -1
	object_event 33, 34, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmermLewis, -1
	object_event  5, 39, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfKaylee, -1
	object_event 26, 34, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfSusie, -1
	object_event 18, 28, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfDenise, -1
	object_event 19, 22, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerSwimmerfKara, -1
	object_event  7, 20, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSwimmerfWendy, -1
	; object_event  7, 30, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, Route30YoungsterScript, -1
	; object_event  2, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, Route30CooltrainerFText, -1
	; cuttree_event 14,  4, EVENT_ROUTE_30_CUT_TREE
	fruittree_event  6, 12, FRUITTREE_ROUTE_30_1, ORAN_BERRY, PAL_NPC_BLUE
	fruittree_event 18,  6, FRUITTREE_ROUTE_30_2, PECHA_BERRY, PAL_NPC_PINK
	itemball_event 29,  7, ANTIDOTE, 1, EVENT_ROUTE_30_ANTIDOTE

	object_const_def
	; const ROUTE30_YOUNGSTER1
	; const ROUTE30_PIDGEY
	; const ROUTE30_RATTATA

; YoungsterJoey_ImportantBattleScript:
	; waitsfx
	; special SaveMusic
	; playmusic MUSIC_JOHTO_TRAINER_BATTLE
	; opentext
	; writetext Text_UseTackle
	; pause 30
	; closetext
	; playsound SFX_TACKLE
	; applymovement ROUTE30_RATTATA, Route30_JoeysRattataAttacksMovement
	; opentext
	; faceplayer
	; writetext Text_ThisIsABigBattle
	; waitbutton
	; turnobject ROUTE30_YOUNGSTER1, UP
	; closetext
	; playsound SFX_TACKLE
	; applymovement ROUTE30_PIDGEY, Route30_MikeysPidgeyAttacksMovement
	; special RestoreMusic
	; end

; TrainerYoungsterJoey:
	; trainer YOUNGSTER, JOEY1, EVENT_BEAT_YOUNGSTER_JOEY, YoungsterJoey1SeenText, YoungsterJoey1BeatenText, 0, .Script

; .Script:
	; loadvar VAR_CALLERID, PHONE_YOUNGSTER_JOEY
	; opentext
	; checkflag ENGINE_JOEY_READY_FOR_REMATCH
	; iftruefwd .Rematch
	; checkcellnum PHONE_YOUNGSTER_JOEY
	; iftruefwd .NumberAccepted
	; checkevent EVENT_JOEY_ASKED_FOR_PHONE_NUMBER
	; iftruefwd .AskAgain
	; writetext YoungsterJoey1AfterText
	; promptbutton
	; setevent EVENT_JOEY_ASKED_FOR_PHONE_NUMBER
	; callstd asknumber1m
	; sjumpfwd .RequestNumber

; .AskAgain:
	; callstd asknumber2m
; .RequestNumber:
	; askforphonenumber PHONE_YOUNGSTER_JOEY
	; ifequalfwd $1, .PhoneFull
	; ifequalfwd $2, .NumberDeclined
	; gettrainername YOUNGSTER, JOEY1, STRING_BUFFER_3
	; callstd registerednumberm
	; jumpstd numberacceptedm

; .Rematch:
	; callstd rematchm
	; winlosstext YoungsterJoey1BeatenText, 0
	; readmem wJoeyFightCount
	; ifequalfwd 4, .Fight4
	; ifequalfwd 3, .Fight3
	; ifequalfwd 2, .Fight2
	; ifequalfwd 1, .Fight1
	; ifequalfwd 0, .LoadFight0
; .Fight4:
	; checkevent EVENT_BEAT_ELITE_FOUR
	; iftruefwd .LoadFight4
; .Fight3:
	; checkevent EVENT_CLEARED_RADIO_TOWER
	; iftruefwd .LoadFight3
; .Fight2:
	; checkflag ENGINE_FLYPOINT_OLIVINE
	; iftruefwd .LoadFight2
; .Fight1:
	; checkflag ENGINE_FLYPOINT_GOLDENROD
	; iftruefwd .LoadFight1
; .LoadFight0:
	; loadtrainer YOUNGSTER, JOEY1
	; startbattle
	; reloadmapafterbattle
	; loadmem wJoeyFightCount, 1
	; clearflag ENGINE_JOEY_READY_FOR_REMATCH
	; end

; .LoadFight1:
	; loadtrainer YOUNGSTER, JOEY2
	; startbattle
	; reloadmapafterbattle
	; loadmem wJoeyFightCount, 2
	; clearflag ENGINE_JOEY_READY_FOR_REMATCH
	; end

; .LoadFight2:
	; loadtrainer YOUNGSTER, JOEY3
	; startbattle
	; reloadmapafterbattle
	; loadmem wJoeyFightCount, 3
	; clearflag ENGINE_JOEY_READY_FOR_REMATCH
	; end

; .LoadFight3:
	; loadtrainer YOUNGSTER, JOEY4
	; startbattle
	; reloadmapafterbattle
	; loadmem wJoeyFightCount, 4
	; clearflag ENGINE_JOEY_READY_FOR_REMATCH
	; end

; .LoadFight4:
	; loadtrainer YOUNGSTER, JOEY5
	; startbattle
	; reloadmapafterbattle
	; clearflag ENGINE_JOEY_READY_FOR_REMATCH
	; checkevent EVENT_JOEY_HP_UP
	; iftruefwd .GiveHPUp
	; checkevent EVENT_GOT_HP_UP_FROM_JOEY
	; iftruefwd .done
	; callstd rematchgiftm
	; verbosegiveitem HP_UP
	; iffalsefwd .PackFull
	; setevent EVENT_GOT_HP_UP_FROM_JOEY
	; jumpstd numberacceptedm

; .done
	; end

; .GiveHPUp:
	; opentext
	; writetext YoungsterJoeyText_GiveHPUpAfterBattle
	; waitbutton
	; verbosegiveitem HP_UP
	; iffalsefwd .PackFull
	; clearevent EVENT_JOEY_HP_UP
	; setevent EVENT_GOT_HP_UP_FROM_JOEY
	; jumpstd numberacceptedm

; .NumberAccepted:
	; jumpstd numberacceptedm

; .NumberDeclined:
	; jumpstd numberdeclinedm

; .PhoneFull:
	; jumpstd phonefullm

; .PackFull:
	; setevent EVENT_JOEY_HP_UP
	; jumpstd packfullm

GenericTrainerYoungsterMikey:
	generictrainer YOUNGSTER, MIKEY, EVENT_BEAT_YOUNGSTER_MIKEY, YoungsterMikeySeenText, YoungsterMikeyBeatenText

	text "Becoming a good"
	line "trainer is really"
	cont "tough."

	para "I'm going to bat-"
	line "tle other people"
	cont "to get better."
	done

GenericTrainerBug_catcherDon:
	generictrainer BUG_CATCHER, DON, EVENT_BEAT_BUG_CATCHER_DON, Bug_catcherDonSeenText, Bug_catcherDonBeatenText

	text "I ran out of #"
	line "Balls while I was"
	cont "catching #mon."

	para "I should've bought"
	line "some more…"
	done

; Route30YoungsterScript:
	; checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	; iftrue_jumptextfaceplayer Route30YoungsterText_EveryoneIsBattling
	; jumpthistextfaceplayer

	; text "Mr.#mon's"
	; line "house? It's a bit"
	; cont "farther ahead."
	; done

; Route30_JoeysRattataAttacksMovement:
	; run_step_up
	; run_step_down
	; step_end

; Route30_MikeysPidgeyAttacksMovement:
	; run_step_down
	; run_step_up
	; step_end

; Text_UseTackle:
	; text "Go, Rattata!"

	; para "Tackle!"
	; done

; Text_ThisIsABigBattle:
	; text "What? This is a"
	; line "big battle!"
	; cont "Leave me alone!"
	; done

YoungsterJoey1SeenText:
	text "I just lost, so"
	line "I'm trying to find"
	cont "more #mon."

	para "Wait! You look"
	line "weak! Come on,"
	cont "let's battle!"
	done

YoungsterJoey1BeatenText:
	text "Ack! I lost again!"
	line "Doggone it!"
	done

YoungsterJoey1AfterText:
	text "Do I have to have"
	line "more #mon in"

	para "order to battle"
	line "better?"

	para "No! I'm sticking"
	line "with this one no"
	cont "matter what!"
	done

YoungsterMikeySeenText:
	text "You're a #mon"
	line "trainer, right?"

	para "Then you have to"
	line "battle!"
	done

YoungsterMikeyBeatenText:
	text "That's strange."
	line "I won before."
	done

Bug_catcherDonSeenText:
	text "Instead of a bug"
	line "#mon, I found"
	cont "a trainer!"
	done

Bug_catcherDonBeatenText:
	text "Argh! You're too"
	line "strong!"
	done


; Route30YoungsterText_EveryoneIsBattling:
	; text "Everyone's having"
	; line "fun battling!"
	; cont "You should too!"
	; done

; Route30CooltrainerFText:
	; text "I'm not a trainer."

	; para "But if you look"
	; line "one in the eyes,"
	; cont "prepare to battle."
	; done

; Route30SignText:
	; text "Route 30"

	; para "Cherrygrove City -"
	; line "Violet City"
	; done

; MrPokemonsHouseDirectionsSignText:
	; text "Mr.#mon's House"
	; line "Straight Ahead!"
	; done

; MrPokemonsHouseSignText:
	; text "Mr.#mon's House"
	; done

; BerryMastersHouseSignText:
	; text "Berry Master's"
	; line "House"
	; done

; Route30TrainerTipsText:
	; text "Trainer Tips"

	; para "No stealing other"
	; line "people's #mon!"

	; para "# Balls are to"
	; line "be thrown only at"
	; cont "wild #mon!"
	; done

; Route30AdvancedTipsText:
	; text "Advanced Tips!"

	; para "During a battle,"
	; line "press Select to"
	; cont "switch #mon!"

	; para "Press Start to"
	; line "reuse an item!"

	; para "Or press B to"
	; line "run away or"
	; cont "forfeit!"

	; para "When you're choos-"
	; line "ing a move to use,"

	; para "press Select to"
	; line "swap it with an-"
	; cont "other one, or"

	; para "press Start to see"
	; line "its description!"
	; done

; YoungsterJoeyText_GiveHPUpAfterBattle:
	; text "I lost again…"
	; line "Gee, you're tough!"

	; para "Oh yeah, I almost"
	; line "forgot that I had"
	; cont "to give you this."

	; para "Use it to get even"
	; line "tougher, OK?"

	; para "I'm going to get"
	; line "tougher too."
	; done
	
GenericTrainerCamperTed:
	generictrainer CAMPER, TED, EVENT_BEAT_CAMPER_TED, CamperTedSeenText, CamperTedBeatenText

	text "I did my best but"
	line "came up short."

	para "No excuses--I"
	line "admit I lost."
	done

TrainerPicnickerErin1:
	trainer PICNICKER, ERIN1, EVENT_BEAT_PICNICKER_ERIN, PicnickerErin1SeenText, PicnickerErin1BeatenText, 0, PicnickerErin1Script

PicnickerErin1Script:
	loadvar VAR_CALLERID, PHONE_PICNICKER_ERIN
	opentext
	checkflag ENGINE_ERIN_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	checkcellnum PHONE_PICNICKER_ERIN
	iftruefwd Route46NumberAcceptedF
	checkevent EVENT_ERIN_ASKED_FOR_PHONE_NUMBER
	iftruefwd .AskedAlready
	writetext PicnickerErinAfterBattleText
	promptbutton
	setevent EVENT_ERIN_ASKED_FOR_PHONE_NUMBER
	scall Route46AskNumber1F
	sjumpfwd .AskForNumber

.AskedAlready:
	scall Route46AskNumber2F
.AskForNumber:
	askforphonenumber PHONE_PICNICKER_ERIN
	ifequalfwd $1, Route46PhoneFullF
	ifequalfwd $2, Route46NumberDeclinedF
	gettrainername PICNICKER, ERIN1, STRING_BUFFER_3
	scall Route46RegisteredNumberF
	sjumpfwd Route46NumberAcceptedF

.WantsBattle:
	scall Route46RematchF
	winlosstext PicnickerErin1BeatenText, 0
	readmem wErinFightCount
	ifequalfwd 2, .Fight2
	ifequalfwd 1, .Fight1
	ifequalfwd 0, .LoadFight0
.Fight2:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftruefwd .LoadFight2
.Fight1:
	checkevent EVENT_BEAT_ELITE_FOUR
	iftruefwd .LoadFight1
.LoadFight0:
	loadtrainer PICNICKER, ERIN1
	startbattle
	reloadmapafterbattle
	loadmem wErinFightCount, 1
	clearflag ENGINE_ERIN_READY_FOR_REMATCH
	end

.LoadFight1:
	loadtrainer PICNICKER, ERIN2
	startbattle
	reloadmapafterbattle
	loadmem wErinFightCount, 2
	clearflag ENGINE_ERIN_READY_FOR_REMATCH
	end

.LoadFight2:
	loadtrainer PICNICKER, ERIN3
	startbattle
	reloadmapafterbattle
	clearflag ENGINE_ERIN_READY_FOR_REMATCH
	checkevent EVENT_ERIN_CALCIUM
	iftruefwd .HasCalcium
	checkevent EVENT_GOT_CALCIUM_FROM_ERIN
	iftruefwd .GotCalciumAlready
	scall Route46RematchGiftF
	verbosegiveitem CALCIUM
	iffalsefwd ErinNoRoomForCalcium
	setevent EVENT_GOT_CALCIUM_FROM_ERIN
	sjumpfwd Route46NumberAcceptedF

.GotCalciumAlready:
	end

.HasCalcium:
	opentext
	writetext PicnickerErin2BeatenText
	waitbutton
	verbosegiveitem CALCIUM
	iffalsefwd ErinNoRoomForCalcium
	clearevent EVENT_ERIN_CALCIUM
	setevent EVENT_GOT_CALCIUM_FROM_ERIN
	sjumpfwd Route46NumberAcceptedF

Route46AskNumber1F:
	jumpstd asknumber1f

Route46AskNumber2F:
	jumpstd asknumber2f

Route46RegisteredNumberF:
	jumpstd registerednumberf

Route46NumberAcceptedF:
	jumpstd numberacceptedf

Route46NumberDeclinedF:
	jumpstd numberdeclinedf

Route46PhoneFullF:
	jumpstd phonefullf

Route46RematchF:
	jumpstd rematchf

ErinNoRoomForCalcium:
	setevent EVENT_ERIN_CALCIUM
	jumpstd packfullf
	end

Route46RematchGiftF:
	jumpstd rematchgiftf

GenericTrainerHikerBailey:
	generictrainer HIKER, BAILEY, EVENT_BEAT_HIKER_BAILEY, HikerBaileySeenText, HikerBaileyBeatenText

	text "It's over. I don't"
	line "mind. We Hikers"
	cont "are like that."
	done
	
HikerBaileySeenText:
	text "Awright! I'll show"
	line "you the power of"
	cont "mountain #mon!"
	done

HikerBaileyBeatenText:
	text "Mercy! You showed"
	line "me your power!"
	done

CamperTedSeenText:
	text "I'm raising #-"
	line "mon too!"

	para "Will you battle"
	line "with me?"
	done

CamperTedBeatenText: ; text > text
	text "Wha…?"
	done

PicnickerErin1SeenText:
	text "I raise #mon"
	line "too!"

	para "Will you battle"
	line "with me?"
	done

PicnickerErin1BeatenText:
	text "Oh, rats!"
	done

PicnickerErinAfterBattleText:
	text "I've been to many"
	line "Gyms, but the Gym"

	para "in Goldenrod is my"
	line "favorite."

	para "It's filled with"
	line "pretty flowers!"
	done

PicnickerErin2BeatenText:
	text "Aww… I keep losing"
	line "all the time!"

	para "I'll just have to"
	line "try harder!"

	para "Anyway, thanks for"
	line "battling me again"

	para "and again. Here's"
	line "that present from"
	cont "the other time."
	done


GenericTrainerSwimmerfKaylee:
	generictrainer SWIMMERF, KAYLEE, EVENT_BEAT_SWIMMERF_KAYLEE, SwimmerfKayleeSeenText, SwimmerfKayleeBeatenText

	text "There's supposed"
	line "to be a big #-"
	cont "mon deep beneath"
	cont "Whirl Islands."

	para "I wonder what it"
	line "could be?"
	done

GenericTrainerSwimmerfSusie:
	generictrainer SWIMMERF, SUSIE, EVENT_BEAT_SWIMMERF_SUSIE, SwimmerfSusieSeenText, SwimmerfSusieBeatenText

	text "Wasn't there a hit"
	line "song about a boy"
	cont "riding a Lapras?"
	done

GenericTrainerSwimmerfDenise:
	generictrainer SWIMMERF, DENISE, EVENT_BEAT_SWIMMERF_DENISE, SwimmerfDeniseSeenText, SwimmerfDeniseBeatenText

	text "A sunburn is the"
	line "worst for skin."

	para "But I don't use a"
	line "sunblock."

	para "I won't pollute"
	line "the water."
	done

GenericTrainerSwimmerfKara:
	generictrainer SWIMMERF, KARA, EVENT_BEAT_SWIMMERF_KARA, SwimmerfKaraSeenText, SwimmerfKaraBeatenText

	text "I heard roars from"
	line "deep inside the"
	cont "Islands."
	done

GenericTrainerSwimmerfWendy:
	generictrainer SWIMMERF, WENDY, EVENT_BEAT_SWIMMERF_WENDY, SwimmerfWendySeenText, SwimmerfWendyBeatenText

	text "The clusters of"
	line "Staryu light up"
	cont "at the same time."

	para "It's so beautiful,"
	line "it's scary."
	done

GenericTrainerSwimmermCharlie:
	generictrainer SWIMMERM, CHARLIE, EVENT_BEAT_SWIMMERM_CHARLIE, SwimmermCharlieSeenText, SwimmermCharlieBeatenText

	text "Isn't it relaxing"
	line "just floating like"
	cont "this?"
	done

GenericTrainerSwimmermGeorge:
	generictrainer SWIMMERM, GEORGE, EVENT_BEAT_SWIMMERM_GEORGE, SwimmermGeorgeSeenText, SwimmermGeorgeBeatenText

	text "It's so far to"
	line "Cianwood."

	para "But it's no easy"
	line "return trip to"
	cont "Olivine either."

	para "What should I do?"
	done

GenericTrainerSwimmermBerke:
	generictrainer SWIMMERM, BERKE, EVENT_BEAT_SWIMMERM_BERKE, SwimmermBerkeSeenText, SwimmermBerkeBeatenText

	text "It was a dark and"
	line "stormy night…"

	para "I saw this giant"
	line "#mon flying"
	cont "from the islands."

	para "It was scattering"
	line "feathers from its"
	cont "silver wings."
	done

GenericTrainerSwimmermKirk:
	generictrainer SWIMMERM, KIRK, EVENT_BEAT_SWIMMERM_KIRK, SwimmermKirkSeenText, SwimmermKirkBeatenText

	text "The currents keep"
	line "me from reaching"
	cont "that island."
	done

GenericTrainerSwimmermMathew:
	generictrainer SWIMMERM, MATHEW, EVENT_BEAT_SWIMMERM_MATHEW, SwimmermMathewSeenText, SwimmermMathewBeatenText

	text "A secret about"
	line "Whirl Islands…"

	para "It's pitch-black"
	line "inside!"
	done

GenericTrainerSwimmermLewis:
	generictrainer SWIMMERM, LEWIS, EVENT_BEAT_SWIMMERM_LEWIS, SwimmermLewisSeenText, SwimmermLewisBeatenText

	text "It takes knowledge"
	line "and experience"

	para "to not get lost"
	line "in the water."
	done

SwimmermCharlieSeenText:
	text "The water's warm"
	line "here. I'm loose"
	cont "and limber."

	para "Sure, I'll take"
	line "you on!"
	done

SwimmermCharlieBeatenText:
	text "Yikes! I've got"
	line "prune skin!"
	done

SwimmermGeorgeSeenText:
	text "I'm a bit tired."
	line "If I win, lend me"
	cont "your #mon."
	done

SwimmermGeorgeBeatenText:
	text "Pant, pant…"
	done

SwimmermBerkeSeenText:
	text "See those islands"
	line "that are blocked"
	cont "by whirlpools?"

	para "There just has to"
	line "be a secret!"
	done

SwimmermBerkeBeatenText:
	text "What's the secret"
	line "to your strength?"
	done

SwimmermKirkSeenText:
	text "The waves are wild"
	line "here."

	para "They tire you out"
	line "while you swim."
	done

SwimmermKirkBeatenText:
	text "I'm beat!"
	done

SwimmermMathewSeenText:
	text "Are you seeking"
	line "the secrets of"
	cont "Whirl Islands?"
	done

SwimmermMathewBeatenText:
	text "Ooh, you've got"
	line "great endurance!"
	done

SwimmermLewisSeenText:
	text "I feel right at"
	line "home in the sea!"
	done

SwimmermLewisBeatenText:
	text "Beaten in my own"
	line "home?"
	done

SwimmerfKayleeSeenText:
	text "I'm on my way to"
	line "Whirl Islands."

	para "I'm going explor-"
	line "ing with friends."
	done

SwimmerfKayleeBeatenText:
	text "Is that how you do"
	line "it?"
	done

SwimmerfSusieSeenText:
	text "You look so ele-"
	line "gant, riding your"
	cont "#mon."
	done

SwimmerfSusieBeatenText:
	text "I'm crushed…"
	done

SwimmerfDeniseSeenText:
	text "The weather is so"
	line "beautiful, I'm in"
	cont "a daze!"
	done

SwimmerfDeniseBeatenText:
	text "Ohhh!"
	done

SwimmerfKaraSeenText:
	text "If you need to"
	line "rest, just tread"
	cont "water."

	para "You'll get your"
	line "wind back, so you"

	para "can keep on going"
	line "strong."
	done

SwimmerfKaraBeatenText:
	text "Oh! You have more"
	line "energy than I do."
	done

SwimmerfWendySeenText:
	text "At night, Staryu"
	line "gather near the"
	cont "water's surface."
	done

SwimmerfWendyBeatenText:
	text "Oh, dear…"
	done