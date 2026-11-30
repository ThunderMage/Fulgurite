Route2South_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event 10,  7, ICE_PATH_1F, 1
	warp_event 16, 13, ICE_PATH_1F, 2
	warp_event 15, 17, VIOLET_CITY, 6
	warp_event 16, 17, VIOLET_CITY, 6
	warp_event 25, 12, ROUTE_2_GATE, 3
	warp_event 25, 13, ROUTE_2_GATE, 3
	warp_event  4,  8, CHERRYGROVE_CITY, 7
	warp_event  4,  9, CHERRYGROVE_CITY, 8

	def_coord_events

	def_bg_events
	; bg_event 19,  3, BGEVENT_JUMPTEXT, Route2SignText

	def_object_events
	object_event 13, 16, SPRITE_BUG_MANIAC, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerBug_maniacRob, -1
	object_event 11,  9, SPRITE_BUG_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerBug_maniacDoug, -1
	itemball_event 12, 14, ELIXIR, 1, EVENT_ROUTE_2_ELIXIR
	; cuttree_event 16,  3, EVENT_ROUTE_2_CUT_TREE_3
	; cuttree_event 18,  3, EVENT_ROUTE_2_CUT_TREE_4
	; cuttree_event 17,  3, EVENT_ROUTE_2_CUT_TREE_5

GenericTrainerBug_maniacRob:
	generictrainer BUG_MANIAC, ROB, EVENT_BEAT_BUG_MANIAC_ROB, Bug_maniacRobSeenText, Bug_maniacRobBeatenText

	text "I'm going to look"
	line "for stronger bug"
	cont "#mon."
	done

GenericTrainerBug_maniacDoug:
	generictrainer BUG_MANIAC, DOUG, EVENT_BEAT_BUG_MANIAC_DOUG, Bug_maniacDougSeenText, Bug_maniacDougBeatenText

	text "Bug #mon squish"
	line "like plush toys"

	para "when you squeeze"
	line "their bellies."

	para "I love how they"
	line "feel!"
	done

Bug_maniacRobSeenText:
	text "My bug #mon are"
	line "tough. Prepare to"
	cont "lose!"
	done

Bug_maniacRobBeatenText:
	text "I was whipped…"
	done

Bug_maniacDougSeenText:
	text "Why don't girls"
	line "like bug #mon?"
	done

Bug_maniacDougBeatenText:
	text "No good!"
	done

Route2SignText:
	text "Route 2"

	para "Viridian City -"
	line "Pewter City"
	done
