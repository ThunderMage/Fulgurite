Route6_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  9, 25, GOLDENROD_CITY, 9
	warp_event 10, 25, GOLDENROD_CITY, 9
	warp_event 13,  5, ECRUTEAK_CITY, 2
	warp_event 19, 11, DAYCARE, 2
	; warp_event 28, 17, DAYCARE, 3
	; warp_event 28, 16, DAYCARE, 4
	
	
	def_coord_events

	def_bg_events
	; bg_event 30, 13, BGEVENT_JUMPTEXT, Route9SignText
	bg_event 16,  5, BGEVENT_ITEM + ETHER, EVENT_ROUTE_9_HIDDEN_ETHER
	bg_event  7, 24, BGEVENT_ITEM + SOFT_SAND, EVENT_ROUTE_9_HIDDEN_SOFT_SAND
	; bg_event 29, 13, BGEVENT_JUMPTEXT, Route9AdvancedTipsSignText

	def_object_events
	object_event 15, 21, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerCamperDean, -1
	object_event 15,  8, SPRITE_PICNICKER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerPicnickerHeidi, -1
	object_event 11, 15, SPRITE_CAMPER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 5, GenericTrainerCamperSid, -1
	object_event  7, 22, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerPicnickerEdna, -1
	object_event 16, 15, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerHikerTim, -1
	object_event  4, 13, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 4, GenericTrainerHikerSidney, -1
	itemball_event 21, 19, MAX_POTION, 1, EVENT_ROUTE_9_MAX_POTION
	tmhmball_event  6,  6, TM_FLASH_CANNON, EVENT_ROUTE_9_TM_FLASH_CANNON
	; cuttree_event  4, 16, EVENT_ROUTE_9_CUT_TREE

GenericTrainerCamperDean:
	generictrainer CAMPER, DEAN, EVENT_BEAT_CAMPER_DEAN, CamperDeanSeenText, CamperDeanBeatenText

	text "My #mon were"
	line "hurt before even"

	para "entering Rock"
	line "Tunnel."

	para "I'd better take"
	line "them to a #mon"
	cont "Center right away."
	done

GenericTrainerPicnickerHeidi:
	generictrainer PICNICKER, HEIDI, EVENT_BEAT_PICNICKER_HEIDI, PicnickerHeidiSeenText, PicnickerHeidiBeatenText

	text "We bake lots of"
	line "goodies and share"

	para "them all around."
	line "They're delicious!"
	done

GenericTrainerCamperSid:
	generictrainer CAMPER, SID, EVENT_BEAT_CAMPER_SID, CamperSidSeenText, CamperSidBeatenText

	text "Sorry. You weren't"
	line "littering. It was"
	cont "my mistake."
	done

GenericTrainerPicnickerEdna:
	generictrainer PICNICKER, EDNA, EVENT_BEAT_PICNICKER_EDNA, PicnickerEdnaSeenText, PicnickerEdnaBeatenText

	text "Conserving energy"
	line "is important, but"

	para "the environment is"
	line "even more vital."
	done

GenericTrainerHikerTim:
	generictrainer HIKER, TIM, EVENT_BEAT_HIKER_TIM, HikerTimSeenText, HikerTimBeatenText

	text "Battles are about"
	line "concentration."
	done

GenericTrainerHikerSidney:
	generictrainer HIKER, SIDNEY, EVENT_BEAT_HIKER_SIDNEY, HikerSidneySeenText, HikerSidneyBeatenText

	text "The Power Plant is"
	line "across a small"
	cont "river."
	done

CamperDeanSeenText:
	text "I came to explore"
	line "Rock Tunnel."
	done

CamperDeanBeatenText:
	text "Whoa! Danger, man."
	done

PicnickerHeidiSeenText:
	text "Have you ever been"
	line "to a picnic?"

	para "They're so much"
	line "fun!"
	done

PicnickerHeidiBeatenText:
	text "Ohhhh!"
	done

CamperSidSeenText:
	text "Hey, you!"
	line "Don't litter!"
	done

CamperSidBeatenText:
	text "I was just point-"
	line "ing out…"
	done

PicnickerEdnaSeenText:
	text "People shouldn't"
	line "leave any litter"
	cont "behind."
	done

PicnickerEdnaBeatenText:
	text "Ohh… I lost…"
	done

HikerTimSeenText:
	text "♪ She'll be coming"
	line "'round Mt.Silver"
	cont "when she comes… ♪"

	para "Mt.Silver is in"
	line "Johto, right?"
	done

HikerTimBeatenText:
	text "I was too busy"
	line "singing…"
	done

HikerSidneySeenText:
	text "I'll tell you a"
	line "secret."

	para "But first, we"
	line "battle!"
	done

HikerSidneyBeatenText:
	text "Oh, dang!"
	line "I lost that…"
	done

Route9SignText:
	text "Route 9"

	para "Cerulean City -"
	line "Rock Tunnel"
	done

Route9AdvancedTipsSignText:
	text "Advanced Tips!"

	para "A #mon holding"
	line "a Toxic Orb will"
	cont "be poisoned, and"

	para "one holding a"
	line "Flame Orb will"
	cont "be burned."

	para "But the Ability"
	line "Guts makes this"

	para "an advantage by"
	line "boosting Attack!"
	done
