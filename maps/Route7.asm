Route7_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 31, 14, ECRUTEAK_CITY, 13
	warp_event 31, 15, ECRUTEAK_CITY, 14
	warp_event  4, 12, OLIVINE_CITY, 8
	warp_event  4, 13, OLIVINE_CITY, 9

	def_coord_events

	def_bg_events
	; bg_event 21,  7, BGEVENT_JUMPTEXT, Route7UndergroundPathSignText
	; bg_event 22,  7, BGEVENT_JUMPTEXT, Route7LockedDoorText

	def_object_events
	; object_event 23,  7, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_SNORLAX, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route7Snorlax, EVENT_ROUTE_7_SNORLAX
	object_event 12, 12, SPRITE_BREEDER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerBreederCarlene, -1
	object_event 25,  8, SPRITE_ROCKER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerGuitaristmGeddy, -1
	object_event  8,  5, SPRITE_TAMER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerTamerJordan, -1
	object_event 18,  7, SPRITE_AROMA_LADY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerAromaLadyPeony, -1
	object_event 23, 12, SPRITE_SIGHTSEER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSightseermHari, -1
	itemball_event 24,  3, MENTAL_HERB, 1, EVENT_ROUTE_7_MENTAL_HERB
	cuttree_event 28, 14, EVENT_ILEX_FOREST_CUT_TREE

	object_const_def
	; const ROUTE7_BIG_SNORLAX

GenericTrainerBreederCarlene:
	generictrainer BREEDER, CARLENE, EVENT_BEAT_BREEDER_CARLENE, .SeenText, .BeatenText

	text "I make my Smeargle"
	line "Sketch a move,"

	para "then breed it"
	line "to pass the move"
	cont "down!"

	para "Isn't that smart?"
	done

.SeenText:
	text "My team is bred"
	line "to handle any"
	cont "situation!"
	done

.BeatenText:
	text "We couldn't"
	line "handle you!"
	done

; Route7Snorlax:
	; opentext
	; special SpecialSnorlaxAwake
	; iftruefwd .Awake
	; jumpthisopenedtext

	; text "Snorlax is snoring"
	; line "peacefully…"
	; done

; .Awake:
	; writetext .AwakeText
	; pause 15
	; cry SNORLAX
	; closetext
	; loadvar VAR_BATTLETYPE, BATTLETYPE_FORCEITEM
	; loadwildmon SNORLAX, 60
	; startbattle
	; disappear ROUTE7_BIG_SNORLAX
	; setevent EVENT_FOUGHT_SNORLAX
	; reloadmapafterbattle
	; end


; .AwakeText:
	; text "The #gear was"
	; line "placed near the"
	; cont "sleeping Snorlax…"

	; para "…"

	; para "Snorlax woke up!"
	; done

; Route7UndergroundPathSignText:
	; text "What's this flyer?"

	; para "“Uncouth trainers"
	; line "have been holding"

	; para "battles in the"
	; line "Underground Path."

	; para "Because of rising"
	; line "complaints by lo-"
	; cont "cal residents, the"
	; cont "Underground Path"
	; cont "has been sealed"
	; cont "indefinitely.”"

	; para "-- Celadon Police"
	; done

; Route7LockedDoorText:
	; text "It's locked…"
	; done

GenericTrainerGuitaristmGeddy:
	generictrainer GUITARISTM, GEDDY, EVENT_BEAT_GUITARISTM_GEDDY, .SeenText, .BeatenText

	text "You think that I'm"
	line "playing a guitar?"
	cont "Wrong!"

	para "It's a 6-string"
	line "bass."
	done

.SeenText:
	text "It seems to me I"
	line "could live my life"

	para "a lot better than"
	line "I think I am…"

	para "I guess that's why"
	line "they call me…"

	para "They call me the"
	line "working man!"
	done

.BeatenText:
	text "Good battle!"
	line "I may write a"
	cont "song about it."
	done
	
GenericTrainerTamerJordan:
	generictrainer TAMER, JORDAN, EVENT_BEAT_TAMER_JORDAN, .SeenText, .BeatenText

	text "How did you tame"
	line "your #mon so"
	cont "well?"

	para "They're strong,"
	line "but calm at the"
	cont "same time."
	done

.SeenText:
	text "Be careful! #-"
	line "mon here can be"
	cont "really wild!"
	done

.BeatenText:
	text "Whoa! Looks like"
	line "yours are wilder."
	done

GenericTrainerAromaLadyPeony:
	generictrainer AROMA_LADY, PEONY, EVENT_BEAT_AROMA_LADY_PEONY, .SeenText, .BeatenText

	text "My Bellossom loves"
	line "living on this"

	para "peaceful little"
	line "island."
	done

.SeenText:
	text "Do you want to see"
	line "my Bellossom?"
	done

.BeatenText:
	text "Aww… Bellossom"
	line "didn't want to"
	cont "battle…"
	done
	
GenericTrainerSightseermHari:
	generictrainer SIGHTSEERM, HARI, EVENT_BEAT_SIGHTSEERM_HARI, .SeenText, .BeatenText

	text "I've been traveling"
	line "a lot just to meet"

	para "every #mon"
	line "Prof."

	para "Wanna see the pho-"
	line "tos I took?"
	done

.SeenText:
	text "Hey! I came here"
	line "to meet Prof.Ivy!"
	done

.BeatenText:
	text "What? You already"
	line "know her?"
	done