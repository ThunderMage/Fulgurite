Route10North_MapScriptHeader:
	def_scene_scripts
	; scene_script Route10NorthNoopScene, SCENE_ROUTE10NORTH_NOOP
	; scene_script Route10NorthLawrenceScene, SCENE_ROUTE10NORTH_LAWRENCE

	def_callbacks
	; callback MAPCALLBACK_NEWMAP, Route10NorthFlyPoint
	; callback MAPCALLBACK_OBJECTS, Route10NorthZapdos

	def_warp_events
	warp_event 27, 12, MAHOGANY_TOWN, 7
	warp_event 27, 13, MAHOGANY_TOWN, 8
	warp_event 22, 25, ROCK_TUNNEL_1F, 1
	warp_event  9, 31, ROUTE_11, 4
	warp_event 10, 31, ROUTE_11, 4
	; warp_event  9, 41, PALLET_TOWN, 1
	; warp_event 16, -6, PALLET_TOWN, 1

	def_coord_events

	def_bg_events
	; bg_event 11, 43, BGEVENT_JUMPTEXT, PowerPlantSignText
	; bg_event 13,  6, BGEVENT_JUMPTEXT, RockTunnelSignText

	def_object_events
	; object_event 13,  7, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, ZAPDOS, -1, PAL_MON_YELLOW_BROWN, OBJECTTYPE_SCRIPT, PLAIN_FORM, Route10Zapdos, EVENT_ROUTE_10_ZAPDOS
	; object_event 12, 42, SPRITE_LAWRENCE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_LAWRENCE_ROUTE_10
	; object_event 20, 42, SPRITE_MON_ICON, SPRITEMOVEDATA_POKEMON, 0, ZAPDOS, -1, PAL_MON_YELLOW_BROWN, OBJECTTYPE_SCRIPT, PLAIN_FORM, ObjectEvent, EVENT_LAWRENCES_ZAPDOS_ROUTE_10
	; object_event 18, 42, SPRITE_CHRIS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_CHRIS_IN_NAVEL_ROCK
	; object_event 18, 42, SPRITE_KRIS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_KRIS_IN_NAVEL_ROCK
	; object_event 18, 42, SPRITE_CRYS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_CRYS_IN_NAVEL_ROCK
	; object_event 18, 42, SPRITE_BETA, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BETA_IN_NAVEL_ROCK
	itemball_event 25,  4, FULL_RESTORE, 1, EVENT_ROUTE_10_FULL_RESTORE
	; cuttree_event 14,  6, EVENT_ROUTE_10_CUT_TREE_1
	; cuttree_event 15,  6, EVENT_ROUTE_10_CUT_TREE_2
	; object_event 14,  7, SPRITE_FLOATING_BALL, SPRITEMOVEDATA_POKEMON, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Route10NorthElectrode, EVENT_ROUTE_10_NORTH_ELECTRODE
	object_event 18, 20, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerCamperGrant, -1
	object_event 14, 14, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoThomandkae1, -1
	object_event 15, 14, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerAceDuoThomandkae2, -1
	object_event  7, 16, SPRITE_COWGIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerCowgirlDaniela, -1
	object_event 20, 26, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerHikerTony, -1
	object_event 14,  2, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 2, GenericTrainerSwimmermThomas, -1
	object_event 21, 14, SPRITE_HIKER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerHikerErik, -1
	object_event 19,  8, SPRITE_ACE_TRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerCooltrainerfKelly, -1
	object_event  8, 21, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 1, GenericTrainerCooltrainermRyan, -1
	tmhmball_event 24, 28, TM_FLASH, EVENT_GOT_TM70_FLASH

	object_const_def
	; const ROUTE10_ZAPDOS
	; const ROUTE10_LAWRENCE
	; const ROUTE10_LAWRENCES_ZAPDOS
	; const ROUTE10_CHRIS
	; const ROUTE10_KRIS
	; const ROUTE10_CRYS
	; const ROUTE10_BETA

GenericTrainerCamperGrant:
	generictrainer CAMPER, GRANT, EVENT_BEAT_CAMPER_GRANT, CamperGrantSeenText, CamperGrantBeatenText
	
	text "See ya!"
	done

GenericTrainerAceDuoThomandkae1:
	generictrainer ACE_DUO, THOMANDKAE1, EVENT_BEAT_ACE_DUO_THOM_AND_KAE, AceDuoThomandkae1SeenText, AceDuoThomandkae1BeatenText

	text "Thom: Your power"
	line "is impossible to"
	cont "predict!"
	done

GenericTrainerAceDuoThomandkae2:
	generictrainer ACE_DUO, THOMANDKAE2, EVENT_BEAT_ACE_DUO_THOM_AND_KAE, AceDuoThomandkae2SeenText, AceDuoThomandkae2BeatenText

	text "Kae: I figured you"
	line "were an ordinary"

	para "lone trainer."
	line "Boy, was I wrong!"
	done
	
GenericTrainerCowgirlDaniela:
	generictrainer COWGIRL, DANIELA, EVENT_BEAT_COWGIRL_DANIELA, CowgirlDanielaSeenText, CowgirlDanielaBeatenText

	text "Have you ever"
	line "tried to ride a"
	cont "Tauros?"
	done

GenericTrainerHikerTony:
	generictrainer HIKER, TONY, EVENT_BEAT_HIKER_TONY, .SeenText, .BeatenText

	text "After a long hike,"
	line "I saw what looked"

	para "like a big bird"
	line "flying this way!"

	para "Where was it head-"
	line "ing to and why?"
	done

.SeenText:
	text "I hiked through"
	line "miles of woods"

	para "just to see the"
	line "legendary bird"
	cont "#mon!"
	done

.BeatenText:
	text "I'm exhausted…"
	done

GenericTrainerSwimmermThomas:
	generictrainer SWIMMERM, THOMAS, EVENT_BEAT_SWIMMERM_THOMAS, .SeenText, .BeatenText

	text "My #mon knows"
	line "how to Surf, but"
	cont "I prefer swimming."
	done

.SeenText:
	text "Do you know how to"
	line "swim? I can teach"
	cont "you, if you want."
	done

.BeatenText:
	text "Glub, glub, glub…"
	done

GenericTrainerHikerErik:
	generictrainer HIKER, ERIK, EVENT_BEAT_HIKER_ERIK, HikerErikSeenText, HikerErikBeatenText

	text "I'll head back to"
	line "Blackthorn's Ice"

	para "Path and train"
	line "some more."
	done

GenericTrainerCooltrainerfKelly:
	generictrainer COOLTRAINERF, KELLY, EVENT_BEAT_COOLTRAINERF_KELLY, CooltrainerfKellySeenText, CooltrainerfKellyBeatenText

	text "I'm not in favor"
	line "of overly power-"
	cont "ful moves."

	para "I want to win, but"
	line "I also don't want"
	cont "to harm #mon."
	done
	
GenericTrainerCooltrainermRyan:
	generictrainer COOLTRAINERM, RYAN, EVENT_BEAT_COOLTRAINERM_RYAN, CooltrainermRyanSeenText, CooltrainermRyanBeatenText

	text "I see you're rais-"
	line "ing your #mon"
	cont "with care."

	para "The bond you build"
	line "will save you in"
	cont "tough situations."
	done
	
	

CamperGrantSeenText:
	text "I'm not good with"
	line "crowds, so I'm"
	cont "camping out here"
	cont "with my #mon!"
	done

CamperGrantBeatenText:
	text "I should head"
	line "deeper into the"
	cont "mountain…"
	done
	
AceDuoThomandkae1SeenText:
	text "Thom: One plus one"
	line "is two. But the"

	para "two of us together"
	line "is much stronger!"
	done

AceDuoThomandkae1BeatenText:
	text "Thom: That wasn't"
	line "what I expected…"
	done

AceDuoThomandkae2SeenText:
	text "Kae: The two of us"
	line "aren't just some"
	cont "boring pair!"
	done

AceDuoThomandkae2BeatenText:
	text "Kae: You're"
	line "unusual, too!"
	done
	
CowgirlDanielaSeenText:
	text "Hiya, cutie!"
	done

CowgirlDanielaBeatenText:
	text "Well aren't you a"
	line "feisty one?"
	done
	
HikerErikSeenText:
	text "Be prepared for"
	line "anything!"

	para "Let me see if your"
	line "#mon have been"
	cont "raised properly!"
	done

HikerErikBeatenText:
	text "Oh, I lost that!"
	done

CooltrainerfKellySeenText:
	text "What is your"
	line "battle strategy?"

	para "It is foolish to"
	line "use strong moves"
	cont "indiscriminately."
	done

CooltrainerfKellyBeatenText:
	text "Fine. I lost."
	done
	
CooltrainermRyanSeenText:
	text "What are your"
	line "thoughts on rais-"
	cont "ing #mon?"
	done

CooltrainermRyanBeatenText:
	text "You've won my"
	line "respect."
	done

; Route10NorthLawrenceScene:
	; sdefer Route10NorthLawrenceEncounter1Script
; Route10NorthNoopScene:
	; end

; Route10NorthFlyPoint:
	; setflag ENGINE_FLYPOINT_ROCK_TUNNEL
	; endcallback

; Route10NorthElectrode:
	; cry ELECTRODE
	; loadwildmon ELECTRODE, 50
	; startbattle
	; disappear LAST_TALKED
	; reloadmapafterbattle
	; end

; Route10NorthZapdos:
	; checkevent EVENT_RESTORED_POWER_TO_KANTO
	; iffalsefwd .NoAppear
	; checkevent EVENT_ZAPDOS_GONE
	; iffalsefwd .Appear
; .NoAppear
	; disappear ROUTE10_ZAPDOS
	; endcallback
; .Appear:
	; appear ROUTE10_ZAPDOS
	; endcallback

; Route10NorthLawrenceEncounter1Script:
	; applyonemovement PLAYER, step_down
	; showemote EMOTE_SHOCK, ROUTE10_LAWRENCE, 15
	; special Special_FadeOutMusic
	; pause 15
	; applymovement ROUTE10_LAWRENCE, Route10NorthMovementData_LawrenceApproach1
	; turnobject PLAYER, RIGHT
	; playmusic MUSIC_ZINNIA_ENCOUNTER_ORAS
	; showtext Route10NorthLawrenceGreetingText
	; follow ROUTE10_LAWRENCE, PLAYER
	; applymovement ROUTE10_LAWRENCE, Route10NorthMovementData_LawrenceShowZapdos
	; stopfollow
	; turnobject ROUTE10_LAWRENCE, UP
	; turnobject PLAYER, UP
	; readvar VAR_PLAYERGENDER
	; scalltable Route10NorthPanTable
	; turnobject ROUTE10_LAWRENCE, LEFT
	; turnobject PLAYER, RIGHT
	; showtext Route10NorthLawrenceZapdosText
	; appear ROUTE10_LAWRENCES_ZAPDOS
	; playsound SFX_BALL_POOF
	; turnobject ROUTE10_LAWRENCE, RIGHT
	; waitsfx
	; pause 15
	; cry ZAPDOS
	; waitsfx
	; turnobject ROUTE10_LAWRENCE, DOWN
	; showtext Route10NorthLawrenceFlyText
	; playsound SFX_FLY
	; special Special_FadeBlackQuickly
	; special Special_ReloadSpritesNoPalettes
	; disappear ROUTE10_LAWRENCE
	; disappear ROUTE10_LAWRENCES_ZAPDOS
	; waitsfx
	; pause 15
	; special Special_FadeInQuickly
	; setscene SCENE_ROUTE10NORTH_NOOP
	; special RestartMapMusic
	; end

; Route10NorthPanTable:
	; table_width 2
	; dw .Male
	; dw .Female
	; dw .Enby
	; dw .Beta
	; assert_table_length NUM_PLAYER_GENDERS

; .Male:
	; appear ROUTE10_CHRIS
	; scall .PanUpAndDown
	; disappear ROUTE10_CHRIS
	; end

; .Female:
	; appear ROUTE10_KRIS
	; scall .PanUpAndDown
	; disappear ROUTE10_KRIS
	; end

; .Enby:
	; appear ROUTE10_CRYS
	; scall .PanUpAndDown
	; disappear ROUTE10_CRYS
	; end

; .Beta:
	; appear ROUTE10_BETA
	; scall .PanUpAndDown
	; disappear ROUTE10_BETA
	; end

; .PanUpAndDown:
	; applyonemovement PLAYER, hide_object
	; applymovement PLAYER, Route10NorthMovementData_PanUp
	; pause 40
	; disappear ROUTE10_LAWRENCE
	; moveobject ROUTE10_LAWRENCE, 13, 52
	; appear ROUTE10_LAWRENCE
	; applymovement PLAYER, Route10NorthMovementData_PanDown
	; applyonemovement PLAYER, show_object
	; end

; Route10NorthLawrenceEncounter2Script:
	; showemote EMOTE_SHOCK, PLAYER, 15
	; special Special_FadeOutMusic
	; pause 15
	; readvar VAR_FACING
	; ifequalfwd UP, .up
	; ifequalfwd DOWN, .down
	; ifequalfwd LEFT, .left
; .right
	; moveobject ROUTE10_LAWRENCE, 7, 44
	; moveobject ROUTE10_LAWRENCES_ZAPDOS, 10, 44
	; appear ROUTE10_LAWRENCE
	; applymovement ROUTE10_LAWRENCE, Route10NorthMovementData_LawrenceApproach2LeftRight
	; turnobject PLAYER, LEFT
	; sjumpfwd .continue
; .up
	; moveobject ROUTE10_LAWRENCE, 8, 44
	; moveobject ROUTE10_LAWRENCES_ZAPDOS, 12, 44
	; appear ROUTE10_LAWRENCE
	; applymovement ROUTE10_LAWRENCE, Route10NorthMovementData_LawrenceApproach2UpDown
	; turnobject ROUTE10_LAWRENCE, DOWN
	; sjumpfwd .continue
; .down
	; moveobject ROUTE10_LAWRENCE, 8, 44
	; moveobject ROUTE10_LAWRENCES_ZAPDOS, 12, 44
	; appear ROUTE10_LAWRENCE
	; applymovement ROUTE10_LAWRENCE, Route10NorthMovementData_LawrenceApproach2UpDown
	; turnobject ROUTE10_LAWRENCE, UP
	; sjumpfwd .continue
; .left
	; moveobject ROUTE10_LAWRENCE, 9, 44
	; moveobject ROUTE10_LAWRENCES_ZAPDOS, 12, 44
	; appear ROUTE10_LAWRENCE
	; applymovement ROUTE10_LAWRENCE, Route10NorthMovementData_LawrenceApproach2LeftRight
; .continue
	; playmusic MUSIC_ZINNIA_ENCOUNTER_ORAS
	; showtext Route10NorthLawrenceSpeechText
	; pause 15
	; appear ROUTE10_LAWRENCES_ZAPDOS
	; playsound SFX_BALL_POOF
	; turnobject ROUTE10_LAWRENCE, LEFT
	; waitsfx
	; pause 15
	; cry ZAPDOS
	; waitsfx
	; turnobject ROUTE10_LAWRENCE, DOWN
	; showtext Route10NorthLawrenceFlyText
	; playsound SFX_FLY
	; special Special_FadeBlackQuickly
	; special Special_ReloadSpritesNoPalettes
	; disappear ROUTE10_LAWRENCE
	; disappear ROUTE10_LAWRENCES_ZAPDOS
	; waitsfx
	; pause 15
	; special Special_FadeInQuickly
	; setevent EVENT_HEARD_LAWRENCES_FINAL_SPEECH
	; clearevent EVENT_LAWRENCE_SHAMOUTI_SHRINE_RUINS
	; special RestartMapMusic
	; end

; Route10Zapdos:
	; faceplayer
	; opentext
	; writetext ZapdosText
	; cry ZAPDOS
	; pause 15
	; closetext
	; loadwildmon ZAPDOS, 65
	; loadvar VAR_BATTLETYPE, BATTLETYPE_LEGENDARY
	; startbattle
	; disappear ROUTE10_ZAPDOS
	; setevent EVENT_ZAPDOS_GONE
	; setevent EVENT_ROUTE_10_ZAPDOS
	; reloadmapafterbattle
	; special CheckBattleCaughtResult
	; iffalsefwd .NoCatch
	; setflag ENGINE_PLAYER_CAUGHT_ZAPDOS
; .NoCatch
	; checkevent EVENT_SEAFOAM_ISLANDS_ARTICUNO
	; iffalsefwd .end
	; checkevent EVENT_CINNABAR_VOLCANO_MOLTRES
	; iffalsefwd .end
	; special SpecialBirdsCheck
	; iffalsefwd .end
	; sjump Route10NorthLawrenceEncounter2Script
; .end
	; end

; ZapdosText:
	; text "Gyaoo!"
	; done

; Route10NorthLawrenceGreetingText:
	; text "Lawrence: We meet"
	; line "again, <PLAYER>."

	; para "I came here in"
	; line "search of the"

	; para "legendary bird of"
	; line "fire, but found"
	; cont "the wrong one."

	; para "Can you see up"
	; line "there?"
	; done

; Route10NorthLawrenceZapdosText:
	; text "Lawrence: That's"
	; line "a Zapdos."

	; para "It must have been"
	; line "attracted by the"
	; cont "generator."

	; para "…So that was your"
	; line "doing?"

	; para "In that case, I'll"
	; line "leave this legen-"

	; para "dary #mon for"
	; line "you to catch."

	; para "You see, I have"
	; line "no interest in"
	; cont "duplicates."
	; done

; Route10NorthLawrenceFlyText:
	; text "Lawrence: Zapdos,"
	; line "Fly!"
	; done

; Route10NorthLawrenceSpeechText:
	; text "Lawrence: Hello"
	; line "again, <PLAYER>."

	; para "So you wanted that"
	; line "Zapdos after all."

	; para "I was starting"
	; line "to think you"

	; para "didn't care about"
	; line "the legends."

	; para "…What?! You caught"
	; line "all three birds?"
	; cont "Impossible."

	; para "Even I, with my"
	; line "knowledge and"

	; para "resources, have"
	; line "not found Moltres…"

	; para "Why have you"
	; line "succeeded where I"
	; cont "failed?"

	; para "Can you appreciate"
	; line "the majesty of the"
	; cont "winged mirages?"

	; para "Have you even"
	; line "heard of the"

	; para "guardian of the"
	; line "sea before?"

	; para "This is unaccept-"
	; line "able."

	; para "Meet me at the"
	; line "ruined shrine on"
	; cont "Shamouti Island."

	; para "I'll show you that"
	; line "I deserve to own"
	; cont "those #mon."
	; done

; RockTunnelSignText:
	; text "Rock Tunnel"
	; done

; PowerPlantSignText:
	; text "Kanto Power Plant"
	; done

; Route10NorthMovementData_LawrenceApproach1:
	; step_left
	; step_left
	; step_end

; Route10NorthMovementData_LawrenceShowZapdos:
	; step_right
	; step_right
	; step_right
	; step_right
; Route10NorthMovementData_LawrenceApproach2UpDown:
	; step_right
; Route10NorthMovementData_LawrenceApproach2LeftRight:
	; step_right
	; step_right
	; step_right
	; step_right
	; step_end

; Route10NorthMovementData_PanUp:
	; fix_facing
	; step_up
	; step_up
	; step_up
	; step_up
	; step_up
	; step_up
	; step_up
	; step_up
	; remove_fixed_facing
	; step_end

; Route10NorthMovementData_PanDown:
	; fix_facing
	; step_down
	; step_down
	; step_down
	; step_down
	; step_down
	; step_down
	; step_down
	; step_down
	; remove_fixed_facing
	; step_end
