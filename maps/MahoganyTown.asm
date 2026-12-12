MahoganyTown_MapScriptHeader:
	def_scene_scripts
	; scene_const SCENE_MAHOGANYTOWN_TRY_RAGECANDYBAR
	; scene_const SCENE_MAHOGANYTOWN_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, MahoganyTownFlyPoint

	def_warp_events
	warp_event  7, 17, MAHOGANY_MART_1F, 1
	warp_event 13,  7, MAHOGANY_RED_GYARADOS_SPEECH_HOUSE, 1
	warp_event 18, 19, OLIVINE_GYM, 1
	warp_event 19,  9, MAHOGANY_POKECENTER_1F, 1
	warp_event 23, 14, ROUTE_9, 2
	warp_event 23, 15, ROUTE_9, 3
	warp_event  4, 12, ROUTE_10_NORTH, 1
	warp_event  4, 13, ROUTE_10_NORTH, 2
	warp_event  9, 11, GOLDENROD_NAME_RATER, 1
	
	def_coord_events
	; coord_event  5,  5, SCENE_MAHOGANYTOWN_TRY_RAGECANDYBAR, MahoganyTownTryARageCandyBarScript
	; coord_event  4,  5, SCENE_MAHOGANYTOWN_TRY_RAGECANDYBAR, MahoganyTownTryARageCandyBarScript

	def_bg_events
	; bg_event  5,  6, BGEVENT_JUMPTEXT, MahoganyTownSignText
	; bg_event  7,  6, BGEVENT_READ, MahoganyTownSouvenirShopSign
	; bg_event  6,  6, BGEVENT_JUMPTEXT, MahoganyGymSignText

	def_object_events
	; object_event  4,  6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, MahoganyTownPokefanMScript, EVENT_MAHOGANY_TOWN_POKEFAN_M_BLOCKS_EAST
	object_event 11, 19, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MahoganyTownGrampsText, -1
	object_event 11, 13, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, MahoganyTownFisherText, -1 ;EVENT_MAHOGANY_TOWN_POKEFAN_M_BLOCKS_GYM
	object_event 19, 13, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, MahoganyTownLassText, -1 ;EVENT_MAHOGANY_MART_OWNERS

	object_const_def
	; const MAHOGANYTOWN_POKEFAN_M

MahoganyTownFlyPoint:
	setflag ENGINE_FLYPOINT_MAHOGANY
	endcallback

; MahoganyTownTryARageCandyBarScript:
	; showemote EMOTE_SHOCK, MAHOGANYTOWN_POKEFAN_M, 15
	; applymovement MAHOGANYTOWN_POKEFAN_M, MahoganyTownRageCandyBarMerchantBlocksYouMovement
	; follow PLAYER, MAHOGANYTOWN_POKEFAN_M
	; applyonemovement PLAYER, step_left
	; stopfollow
	; turnobject PLAYER, RIGHT
	; scall RageCandyBarMerchantScript
	; applymovement MAHOGANYTOWN_POKEFAN_M, MahoganyTownRageCandyBarMerchantReturnsMovement
	; end

; MahoganyTownPokefanMScript:
	; faceplayer
; RageCandyBarMerchantScript:
	; checkevent EVENT_CLEARED_ROCKET_HIDEOUT
	; iftrue_jumptext RageCandyBarMerchantSoldOutText
	; opentext
	; writetext RageCandyBarMerchantTryOneText
	; special PlaceMoneyTopRight
	; yesorno
	; iffalse_jumpopenedtext RageCandyBarMerchantRefusedText
	; checkmoney YOUR_MONEY, 300
	; ifequalfwd HAVE_LESS, .NotEnoughMoney
	; giveitem RAGECANDYBAR
	; iffalse_jumpopenedtext RageCandyBarMerchantNoRoomText
	; waitsfx
	; playsound SFX_TRANSACTION
	; takemoney YOUR_MONEY, 300
	; special PlaceMoneyTopRight
	; jumpthisopenedtext

	; text "Good! Savor it!"
	; done

; .NotEnoughMoney:
	; jumpthisopenedtext

	; text "You don't have"
	; line "enough money."
	; done

MahoganyTownGrampsText:
	text "Are you off to see"
	line "the Gyarados ram-"
	
	para "page at the lake?"
	done

; MahoganyTownSouvenirShopSign:
	; checkevent EVENT_MAHOGANY_MART_OWNERS
	; iftrue_jumptext MahoganyTownSouvenirShopSignText1
	; jumpthistext

	; text "Grandma's"
	; line "Souvenir Shop"
	; done

; MahoganyTownRageCandyBarMerchantBlocksYouMovement:
	; step_right
	; step_down
	; turn_head_left
	; step_end

; MahoganyTownRageCandyBarMerchantReturnsMovement:
	; step_up
	; turn_head_down
	; step_end

; RageCandyBarMerchantTryOneText:
	; text "Hiya, kid!"

	; para "I see you're new"
	; line "in Mahogany Town."

	; para "Since you're new,"
	; line "you should try a"

; if DEF(FAITHFUL)
	; para "yummy RageCandy-"
	; line "Bar!"
; else
	; para "yummy Cake of"
	; line "Rage!"
; endc

	; para "Right now, it can"
	; line "be yours for just"
	; cont "¥300! Want one?"
	; done

; RageCandyBarMerchantRefusedText:
	; text "Oh, fine then…"
	; done

; RageCandyBarMerchantNoRoomText:
	; text "You don't have"
	; line "room for this."
	; done

; RageCandyBarMerchantSoldOutText:
; if DEF(FAITHFUL)
	; text "RageCandyBars are"
; else
	; text "Cakes of Rage are"
; endc
	; line "sold out."

	; para "I'm packing up."
	; line "Don't bother me,"
	; cont "kiddo."
	; done


; MahoganyTownGrampsText_ClearedRocketHideout:
	; text "Magikarp have"
	; line "returned to Lake"
	; cont "of Rage."

	; para "That should be"
	; line "good news for the"
	; cont "anglers there."
	; done

MahoganyTownFisherText:
	text "Since you came"
	line "this far, take the"

	para "time to do some"
	line "sightseeing."

	para "You should head"
	line "north and check"

	para "out Lake of Rage"
	line "right now."
	done

MahoganyTownLassText:
	text "Visit Grandma's"
	line "shop. She sells"

	para "stuff that nobody"
	line "else has."
	done

; MahoganyTownSignText:
	; text "Mahogany Town"

	; para "Welcome to the"
	; line "Home of the Ninja"
	; done

; MahoganyTownSouvenirShopSignText1:
	; text "Just a Souvenir"
	; line "Shop"

	; para "Nothing Suspicious"
	; line "About It"

	; para "No Need to Be"
	; line "Alarmed"
	; done

; MahoganyGymSignText:
	; text "Mahogany Town"
	; line "#mon Gym"
	; cont "Leader: Pryce"

	; para "The Teacher of"
	; line "Winter's Harshness"
	; done
