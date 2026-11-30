EcruteakCity_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, EcruteakCityFlyPoint

	def_warp_events
	warp_event  8, 11, VIRIDIAN_GYM, 1
	warp_event  7, 23, ROUTE_6, 3
	warp_event  8, 23, ROUTE_6, 3
	; warp_event  7, 23, GOLDENROD_CITY, 9
	; warp_event  8, 23, GOLDENROD_CITY, 9
	warp_event 29, 20, ROUTE_4, 4
	warp_event 29, 21, ROUTE_4, 5
	warp_event 17,  5, ROUTE_3, 3
	warp_event 16, 15, GOLDENROD_POKECOM_CENTER_1F, 2
	warp_event 26, 15, GOLDENROD_DEPT_STORE_1F, 1
	warp_event 27, 15, GOLDENROD_DEPT_STORE_1F, 2
	warp_event 13,  7, GOLDENROD_UNDERGROUND, 1
	warp_event 13, 19, GOLDENROD_UNDERGROUND, 2
	warp_event 21, 19, GOLDENROD_UNDERGROUND, 7
	warp_event  4, 16, ROUTE_7, 1
	warp_event  4, 17, ROUTE_7, 2
	; warp_event 29, 20, ROUTE_42_ECRUTEAK_GATE, 1
	; warp_event 29, 21, ROUTE_42_ECRUTEAK_GATE, 2
	; warp_event 23,  9, ECRUTEAK_HOUSE, 1
	; warp_event 17,  7, ECRUTEAK_SHRINE_OUTSIDE, 3
	; warp_event 18,  7, ECRUTEAK_SHRINE_OUTSIDE, 4
	; warp_event 23, 25, ECRUTEAK_POKECENTER_1F, 1
	; warp_event  5, 19, ECRUTEAK_LUGIA_SPEECH_HOUSE, 1
	; warp_event 23, 19, DANCE_THEATRE, 1
	; warp_event 29, 19, ECRUTEAK_MART, 2
	; warp_event 13, 25, ECRUTEAK_ITEMFINDER_HOUSE, 1
	; warp_event  5, 15, VALERIES_HOUSE, 1
	; warp_event  5,  3, BURNED_TOWER_1F, 1
	
	; warp_event 29, 25, ECRUTEAK_CHERISH_BALL_HOUSE, 1
	; warp_event 13, 15, ECRUTEAK_DESTINY_KNOT_HOUSE, 1

	def_coord_events

	def_bg_events
	; bg_event 15, 19, BGEVENT_JUMPTEXT, EcruteakCitySign
	; bg_event  8, 26, BGEVENT_JUMPTEXT, EcruteakGymSign
	; bg_event 21, 19, BGEVENT_JUMPTEXT, EcruteakDanceTheaterSign
	; bg_event  7,  7, BGEVENT_JUMPTEXT, BurnedTowerSign
	; bg_event 15,  9, BGEVENT_JUMPTEXT, EcruteakShrineSign
	; bg_event 21,  9, BGEVENT_JUMPTEXT, EcruteakBarrierStationSign
	; bg_event 21, 24, BGEVENT_JUMPTEXT, EcruteakCityAdvancedTips
	; bg_event 25, 12, BGEVENT_ITEM + HYPER_POTION, EVENT_ECRUTEAK_CITY_HIDDEN_HYPER_POTION
	; bg_event 33, 14, BGEVENT_ITEM + RARE_CANDY, EVENT_ECRUTEAK_CITY_HIDDEN_RARE_CANDY
	; bg_event  1, 15, BGEVENT_ITEM + ULTRA_BALL, EVENT_ECRUTEAK_CITY_HIDDEN_ULTRA_BALL
	; bg_event  6,  4, BGEVENT_ITEM + ETHER, EVENT_ECRUTEAK_CITY_HIDDEN_ETHER

	def_object_events
	object_event 8, 12, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianCityGrampsNearGym, EVENT_BLUE_IN_CINNABAR
	object_event 9, 12, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianCityGrampsNearGym, EVENT_VIRIDIAN_GYM_BLUE
	; object_event 20, 13, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityGramps1Text, -1
	; object_event 20, 19, SPRITE_GRAMPS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityGramps2Text, -1
	; object_event 19, 24, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityLass1Text, -1
	; object_event  8,  8, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EcruteakCityLass2Script, -1
	; object_event  9, 20, SPRITE_FISHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityFisherScript, -1
	; object_event 11, 14, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityYoungsterText, -1
	; object_event  3,  8, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityGramps3Text, EVENT_ECRUTEAK_CITY_GRAMPS
	; object_event 11,  9, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, (1 << EVE) | (1 << NITE), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCityHexManiacText, -1
	; object_event 11,  9, SPRITE_SIGHTSEER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, (1 << MORN) | (1 << DAY), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, EcruteakCitySightseerMText, -1
	; pokemon_event 12,  9, SMEARGLE, SPRITEMOVEDATA_POKEMON, (1 << MORN) | (1 << DAY), PAL_MON_BROWN, EcruteakCitySmeargleText, -1
	; object_event 16,  7, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_ARCH_TREE_LEFT, 0, 0, -1, PAL_NPC_COPY_BG_GREEN, OBJECTTYPE_COMMAND, end, NULL, -1
	; object_event 19,  7, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_ARCH_TREE_RIGHT, 0, 0, -1, PAL_NPC_COPY_BG_GREEN, OBJECTTYPE_COMMAND, end, NULL, -1

EcruteakCityFlyPoint:
	setflag ENGINE_FLYPOINT_ECRUTEAK
	endcallback

ViridianCityGrampsNearGym:
	checkevent EVENT_BLUE_IN_CINNABAR
	iftrue_jumptextfaceplayer ViridianCityGrampsNearGymBlueReturnedText
	jumpthistextfaceplayer

	text "This Gym didn't"
	line "have a Leader"
	cont "until recently."

	para "A young man from"
	line "Pallet became the"

	para "Leader, but he's"
	line "often away."
	done

ViridianCityGrampsNearGymBlueReturnedText:
	text "Are you going to"
	line "battle the Leader?"

	para "Good luck to you."
	line "You'll need it."
	done
	
; EcruteakCityLass2Script:
	; checkevent EVENT_RELEASED_THE_BEASTS
	; iftrue_jumptextfaceplayer EcruteakCityLass2Text_ReleasedBeasts
	; jumpthistextfaceplayer

	; text "The tower that"
	; line "used to be here…"

	; para "My grandma told me"
	; line "it used to be much"
	; cont "taller."
	; done

; EcruteakCityFisherScript:
	; checkevent EVENT_JASMINE_RETURNED_TO_GYM
	; iftrue_jumptextfaceplayer EcruteakCityFisherText_JasmineReturned
	; jumpthistextfaceplayer

	; text "I heard a rumor"
	; line "about Olivine"
	; cont "Lighthouse."

	; para "The #mon that"
	; line "serves as the"

	; para "beacon fell ill."
	; line "Sounds like they"
	; cont "are in trouble."
	; done

; EcruteakCityGramps1Text:
	; text "Ecruteak used to"
	; line "have two towers:"

	; para "one each in the"
	; line "east and west."
	; done

; EcruteakCityGramps2Text:
	; text "Ah, child."
	; line "Have you learned"

	; para "to dance like the"
	; line "Kimono Girls?"

	; para "If you go to their"
	; line "Dance Theater, an"

	; para "odd old man will"
	; line "give you something"
	; cont "nice, I hear."
	; done

; EcruteakCityLass1Text:
	; text "I'm going to get"
	; line "my #mon blessed"

	; para "at the shrine."
	; line "Care to join me?"
	; done

; EcruteakCityHexManiacText:
	; text "Spirits of #mon"
	; line "haunt this place…"
	; done

; EcruteakCitySightseerMText:
	; text "Ecruteak has such"
	; line "an incredible"
	; cont "history."

	; para "Smeargle and I"
	; line "traveled here to"
	; cont "draw it."
	; done

; EcruteakCitySmeargleText:
	; text "Smeargle: Smeer!"
	; done


; EcruteakCityLass2Text_ReleasedBeasts:
	; text "Three big #mon"
	; line "ran off in differ-"
	; cont "ent directions."
	; cont "What were they?"
	; done


; EcruteakCityFisherText_JasmineReturned:
	; text "The #mon at"
	; line "Olivine Lighthouse"
	; cont "has been cured."

	; para "Boats can safely"
	; line "sail out to sea at"
	; cont "night again."
	; done

; EcruteakCityYoungsterText:
	; text "I hear #mon are"
	; line "rampaging at the"

	; para "Lake of Rage. I'd"
	; line "like to see that."
	; done

; EcruteakCityGramps3Text:
	; text "In the distant"
	; line "past…"

	; para "This tower burned"
	; line "in a fire. Three"

	; para "nameless #mon"
	; line "perished in it."

	; para "A rainbow-colored"
	; line "#mon descended"

	; para "from the sky and"
	; line "resurrected them…"

	; para "It's a legend that"
	; line "has been passed"

	; para "down by Ecruteak"
	; line "Gym Leaders."

	; para "Me?"

	; para "I was a trainer"
	; line "way back when."
	; cont "Hohoho!"
	; done

; EcruteakCitySign:
	; text "Ecruteak City"
	; line "A Historical City"

	; para "Where the Past"
	; line "Meets the Present"
	; done

; EcruteakGymSign:
	; text "Ecruteak City"
	; line "#mon Gym"
	; cont "Leader: Morty"

	; para "The Mystic Seer of"
	; line "the Future"
	; done

; EcruteakCityAdvancedTips:
	; text "Advanced Tips!"

	; para "Some #mon you"
	; line "encounter may"

	; para "have a rare"
	; line "ability, also"

	; para "known as a"
	; line "hidden Ability!"

	; para "A hatched #mon"
	; line "also has a low"

	; para "chance to have"
	; line "a hidden Ability."
	; done

; EcruteakDanceTheaterSign:
	; text "Ecruteak Dance"
	; line "Theater"
	; done

; BurnedTowerSign:
	; text "Burned Tower"

	; para "It was destroyed"
	; line "by a mysterious"
	; cont "fire."

	; para "Please stay away,"
	; line "as it is unsafe."
	; done

; EcruteakShrineSign:
	; text "Ecruteak Shrine"

	; para "“Life is a lamp-"
	; line "flame before a"
	; cont "wind.”"
	; done

; EcruteakBarrierStationSign:
	; text "Barrier Station"
	; line "to Bell Tower"

	; para "No Trespassing by"
	; line "the Unworthy"
	; done
