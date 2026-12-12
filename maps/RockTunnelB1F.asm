RockTunnelB1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  3, ROCK_TUNNEL_1F, 3
	warp_event 17,  9, ROCK_TUNNEL_1F, 4
	warp_event 23,  3, ROCK_TUNNEL_1F, 5
	warp_event 25, 23, ROCK_TUNNEL_1F, 6
	; warp_event  3, 13, ROCK_TUNNEL_1F, 7

	def_coord_events

	def_bg_events
	bg_event  4, 14, BGEVENT_ITEM + MAX_POTION, EVENT_ROCK_TUNNEL_B1F_HIDDEN_MAX_POTION

	def_object_events
	object_event 27, 14, SPRITE_FIREBREATHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerFirebreatherCyd, -1
	object_event 23, 24, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerHexManiacVivian, -1
	object_event 10, 10, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerHikerTimothy, -1
	itemball_event 15, 17, NUGGET, 1, EVENT_ROCK_TUNNEL_B1F_IRON
	itemball_event  8, 24, PP_UP, 1, EVENT_ROCK_TUNNEL_B1F_PP_UP
	itemball_event 15,  2, REVIVE, 1, EVENT_ROCK_TUNNEL_B1F_REVIVE
	; strengthboulder_event 10, 25
	tmhmball_event  7, 17, TM_DIG, EVENT_NATIONAL_PARK_TM_DIG

GenericTrainerFirebreatherCyd:
	generictrainer FIREBREATHER, CYD, EVENT_BEAT_FIREBREATHER_CYD, FirebreatherCydSeenText, FirebreatherCydBeatenText

	text "A #mon that"
	line "knows Flash is"

	para "helpful in dark"
	line "caves like this."
	done

GenericTrainerHexManiacVivian:
	generictrainer HEX_MANIAC, VIVIAN, EVENT_BEAT_HEX_MANIAC_VIVIAN, HexManiacVivianSeenText, HexManiacVivianBeatenText

	text "This spooky hex"
	line "maniac persona"

	para "actually takes"
	line "effort."
	done

GenericTrainerHikerTimothy:
	generictrainer HIKER, TIMOTHY, EVENT_BEAT_HIKER_TIMOTHY, HikerTimothySeenText, HikerTimothyBeatenText

	text "The best thing to"
	line "ever happen to me"

	para "was discovering"
	line "#mon."
	done

FirebreatherCydSeenText:
	text "I'm using fire to"
	line "to see my way out!"
	done

FirebreatherCydBeatenText:
	text "Help! The fire"
	line "went out!"
	done

HexManiacVivianSeenText:
	text "Do you hear the"
	line "voices calling?"
	done

HexManiacVivianBeatenText:
	text "It was only an"
	line "echo?!"
	done

HikerTimothySeenText:
	text "Why do I climb"
	line "mountains?"

	para "Because they're"
	line "there."

	para "Why do I train"
	line "#mon?"

	para "Because they're"
	line "there!"
	done

HikerTimothyBeatenText:
	text "Losses…"
	line "They're there too!"
	done