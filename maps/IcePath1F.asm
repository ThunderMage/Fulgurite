IcePath1F_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  9, ROUTE_2_SOUTH, 1
	warp_event 18, 15, ROUTE_2_SOUTH, 2
	warp_event  9, 11, ICE_PATH_B1F, 1
	warp_event 23,  5, ICE_PATH_B1F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  5, SPRITE_SKIER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSkierMaria, -1
	object_event 16,  6, SPRITE_BOARDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerBoarderStefan, -1
	tmhmball_event 16, 14, TM_FALSE_SWIPE, EVENT_GOT_TM54_FALSE_SWIPE
	;itemball_event  7,  6, ELIXIR, 1, EVENT_ICE_PATH_1F_ELIXIR
	itemball_event 16, 11, HEAT_ROCK, 1, EVENT_ICE_PATH_1F_HEAT_ROCK

GenericTrainerSkierMaria:
	generictrainer SKIER, MARIA, EVENT_BEAT_SKIER_MARIA, SkierMariaSeenText, SkierMariaBeatenText

	text "It took me a while"
	line "to get comfortable"
	cont "on skis."
	done

GenericTrainerBoarderStefan:
	generictrainer BOARDER, STEFAN, EVENT_BEAT_BOARDER_STEFAN, BoarderStefanSeenText, BoarderStefanBeatenText

	text "I'll keep warm by"
	line "snowboarding!"
	done

SkierMariaSeenText:
	text "Were you admiring"
	line "my ski technique?"
	done

SkierMariaBeatenText:
	text "Your battling"
	line "technique is"
	cont "admirable!"
	done

BoarderStefanSeenText:
	text "Brrr… It's so"
	line "cold!"

	para "Let's warm up with"
	line "a #mon battle!"
	done

BoarderStefanBeatenText:
	text "This cold is the"
	line "shame of defeat…"
	done

