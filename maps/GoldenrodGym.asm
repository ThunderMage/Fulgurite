GoldenrodGym_MapScriptHeader:
	def_scene_scripts
	; scene_const SCENE_GOLDENRODGYM_NOOP
	; scene_const SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING

	def_callbacks

	def_warp_events
	warp_event  4, 19, GOLDENROD_CITY, 1
	warp_event  5, 19, GOLDENROD_CITY, 1

	def_coord_events
	; coord_event  8,  5, SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING, WhitneyCriesScript

	def_bg_events
	bg_event  2, 17, BGEVENT_READ, GoldenrodGymStatue
	bg_event  6, 17, BGEVENT_READ, GoldenrodGymStatue

	def_object_events
	; object_event  7, 10, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSrandjrJoandcath1, -1
	object_event  3,  4, SPRITE_WHITNEY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodGymWhitneyScript, -1
	; object_event  2,  8, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_DARK_BLUE, OBJECTTYPE_TRAINER, 3, TrainerLassCathy, -1
	; object_event  7, 11, SPRITE_CUTE_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSrandjrJoandcath2, -1
	; object_event  7,  6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBeautyVictoria, -1
	; object_event  2, 12, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerBeautySamantha, -1
	object_event  2, 12, SPRITE_BEACH_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfDiana, -1
	object_event  7, 10, SPRITE_BEACH_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfBriana, -1
	object_event  7,  6, SPRITE_BEACH_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSwimmerfViola, -1
	object_event  2,  8, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_GENERICTRAINER, 3, GenericTrainerSailorParker, -1
	object_event  7, 17, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodGymGuyScript, -1

	object_const_def
	; const GOLDENRODGYM_LASS2

GoldenrodGymWhitneyScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_WHITNEY
	iftruefwd .FightDone
	showtext WhitneyBeforeText
	; waitbutton
	closetext
	winlosstext WhitneyShouldntBeSoSeriousText, 0
	loadtrainer WHITNEY, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_WHITNEY
	opentext 
	givebadge PLAINBADGE, JOHTO_REGION
	; setevent EVENT_MADE_WHITNEY_CRY
	; setscene SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING
	setevent EVENT_BEAT_BEAUTY_VICTORIA
	setevent EVENT_BEAT_BEAUTY_SAMANTHA
	setevent EVENT_BEAT_LASS_CATHY
	setevent EVENT_BEAT_SR_AND_JR_JO_AND_CATH
.FightDone:
	checkevent EVENT_GOT_TM45_ATTRACT
	iftrue_jumpopenedtext WhitneyGoodCryText
	setevent EVENT_BEAT_BEAUTY_VICTORIA
	setevent EVENT_BEAT_BEAUTY_SAMANTHA
	setevent EVENT_BEAT_LASS_CATHY
	setevent EVENT_BEAT_SR_AND_JR_JO_AND_CATH
	writetext WhitneyPlainBadgeText
	promptbutton
	verbosegivetmhm TM_WATER_PULSE
	setevent EVENT_GOT_TM63_WATER_PULSE
	jumpthisopenedtext

	text "It's Attract!"
	line "It makes full use"

	para "of a #mon's"
	line "charm."

	para "Isn't it just per-"
	line "fect for a cutie"
	cont "like me? ♥"
	done
	; opentext
	; checkevent EVENT_MADE_WHITNEY_CRY
	; iffalsefwd .StoppedCrying
	; jumpthisopenedtext

	; text "Waaaaah!"

	; para "Waaaaah!"

	; para "…Snivel, hic…"
	; text "…You meanie!"
	; done

; .StoppedCrying:
	; checkevent EVENT_GOT_TM45_ATTRACT
	; iftrue_jumpopenedtext WhitneyGoodCryText
	; checkflag ENGINE_PLAINBADGE
	; iftruefwd .GotPlainBadge
	; writetext WhitneyWhatDoYouWantText
	; promptbutton
	; waitsfx
	; givebadge PLAINBADGE, JOHTO_REGION
; .GotPlainBadge:
	; writetext WhitneyPlainBadgeText
	; promptbutton
	; verbosegivetmhm TM_ATTRACT
	; setevent EVENT_GOT_TM45_ATTRACT
	; jumpthisopenedtext

	; text "It's Attract!"
	; line "It makes full use"

	; para "of a #mon's"
	; line "charm."

	; para "Isn't it just per-"
	; line "fect for a cutie"
	; cont "like me? ♥"
	; done

; TrainerLassCathy:
	; trainer LASS, CATHY, EVENT_BEAT_LASS_CATHY, LassCathySeenText, LassCathyBeatenText, 0, .Script, TRAINERPAL_DARK_LASS

; .Script:
	; endifjustbattled
	; jumpthistextfaceplayer

	; text "Do my #mon"
	; line "think I'm cute?"
	; done

; WhitneyCriesScript:
	; showemote EMOTE_SHOCK, GOLDENRODGYM_LASS2, 15
	; applymovement GOLDENRODGYM_LASS2, JoWalksUpMovement
	; turnobject PLAYER, DOWN
	; showtext JoWhitneyCriesText
	; applymovement GOLDENRODGYM_LASS2, JoWalksAwayMovement
	; setscene SCENE_GOLDENRODGYM_NOOP
	; clearevent EVENT_MADE_WHITNEY_CRY
	; end

; GenericTrainerSrandjrJoandcath1:
	; generictrainer SR_AND_JR, JOANDCATH1, EVENT_BEAT_SR_AND_JR_JO_AND_CATH, SrandjrJoandcath1SeenText, SrandjrJoandcath1BeatenText

	; text "Jo: I'm helping my"
	; line "junior Cath to"

	; para "earn a Badge"
	; line "from Whitney."

	; para "She's improving"
	; line "gradually."
	; done

; GenericTrainerSrandjrJoandcath2:
	; generictrainer SR_AND_JR, JOANDCATH2, EVENT_BEAT_SR_AND_JR_JO_AND_CATH, SrandjrJoandcath2SeenText, SrandjrJoandcath2BeatenText

	; text "Cath: I keep on"
	; line "losing to Whitney."
	; cont "It's depressing."

	; para "I'm OK! If I lose,"
	; line "I'll just try"
	; cont "harder next time!"
	; done

; GenericTrainerBeautyVictoria:
	; generictrainer BEAUTY, VICTORIA, EVENT_BEAT_BEAUTY_VICTORIA, BeautyVictoriaSeenText, BeautyVictoriaBeatenText

	; text "Wow, you must be"
	; line "good to beat me!"
	; cont "Keep it up!"
	; done

; GenericTrainerBeautySamantha:
	; generictrainer BEAUTY, SAMANTHA, EVENT_BEAT_BEAUTY_SAMANTHA, BeautySamanthaSeenText, BeautySamanthaBeatenText

	; text "I taught Meowth"
	; line "moves for taking"
	; cont "on any type…"
	; done

GenericTrainerSwimmerfDiana:
	generictrainer SWIMMERF, DIANA, EVENT_BEAT_SWIMMERF_DIANA, SwimmerfDianaSeenText, SwimmerfDianaBeatenText

	text "I'll be swimming"
	line "quietly."
	done

GenericTrainerSwimmerfViola:
	generictrainer SWIMMERF, VIOLA, EVENT_BEAT_SWIMMERF_VIOLA, SwimmerfViolaSeenText, SwimmerfViolaBeatenText

	text "Swimming is good"
	line "for both beauty"
	cont "and health!"

	para "Just look at"
	line "Misty, you'll see."
	done

GenericTrainerSwimmerfBriana:
	generictrainer SWIMMERF, BRIANA, EVENT_BEAT_SWIMMERF_BRIANA, SwimmerfBrianaSeenText, SwimmerfBrianaBeatenText

	text "Don't be too smug"
	line "about beating me."

	para "Misty will destroy"
	line "you if you get"
	cont "complacent."
	done

GenericTrainerSailorParker:
	generictrainer SAILOR, PARKER, EVENT_BEAT_SAILOR_PARKER, SailorParkerSeenText, SailorParkerBeatenText

	text "Misty has gotten"
	line "much better in the"
	cont "past few years."

	para "Don't let your"
	line "guard down, or"
	cont "you'll be crushed!"
	done

GoldenrodGymGuyScript:
	checkevent EVENT_BEAT_WHITNEY
	iftrue_jumptextfaceplayer GoldenrodGymGuyWinText
	jumpthistextfaceplayer

	text "Yo! Champ in"
	line "making!"

	para "This Gym is home"
	line "to Normal-type"
	cont "#mon trainers."

	para "I recommend you"
	line "use Fighting-type"
	cont "#mon."

	para "But be careful--"
	line "Fairy #mon"

	para "resist Fighting-"
	line "type moves,"

	para "and they're used"
	line "here too!"
	done

GoldenrodGymStatue:
	gettrainername WHITNEY, 1, STRING_BUFFER_4
	checkflag ENGINE_PLAINBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	readvar VAR_BADGES
	ifgreater 10, .LyraToo
	jumpstd gymstatue2
.LyraToo
	jumpstd gymstatue3

JoWalksUpMovement:
	step_left
	turn_head_up
	step_end

JoWalksAwayMovement:
	step_right
	turn_head_left
	step_end

WhitneyBeforeText:
	text "Hi! I'm Whitney!"

	para "Everyone was into"
	line "#mon, so I got"
	cont "into it too!"

	para "#mon are"
	line "super cute!"

	para "You want to bat-"
	line "tle? I'm warning"
	cont "you--I'm good!"
	done

WhitneyShouldntBeSoSeriousText:
	text "Sob…"

	para "…Waaaaaaah!"
	line "You're mean!"

	para "You shouldn't be"
	line "so serious! You…"
	cont "you child, you!"
	done


; WhitneyWhatDoYouWantText:
	; text "…Sniff…"

	; para "What? What do you"
	; line "want? A Badge?"

	; para "Oh, right."
	; line "I forgot. Here's"
	; cont "the Plain Badge."
	; done

WhitneyPlainBadgeText:
	text "The Plain Badge"
	line "lets your #mon"

	para "use Strength out-"
	line "side of battle."

	para "Oh, you can have"
	line "this too!"
	done

WhitneyGoodCryText:
	text "Ah, that was a"
	line "good cry!"

	para "Come for a visit"
	line "again! Bye-bye!"
	done

; LassCathySeenText:
	; text "Don't let my"
	; line "#mon's cute"

	; para "looks fool you."
	; line "They can whip you!"
	; done

; LassCathyBeatenText:
	; text "Darn… I thought"
	; line "you were weak…"
	; done

; SrandjrJoandcath1SeenText:
	; text "Jo: If you want to"
	; line "face Whitney,"

	; para "you'll have to go"
	; line "through me!"

	; para "Cath, did that"
	; line "sound cool?"
	; done

; SrandjrJoandcath1BeatenText:
	; text "Jo: Losing isn't"
	; line "cool at all!"
	; done

; SrandjrJoandcath2SeenText:
	; text "Cath: I'm trying"
	; line "to beat Whitney,"
	; cont "but my senior and"

	; para "I can beat you"
	; line "first!"
	; done

; SrandjrJoandcath2BeatenText:
	; text "Cath: Oh, no,"
	; line "no, no!"
	; done

; JoWhitneyCriesText:
	; text "Oh, no. You made"
	; line "Whitney cry."

	; para "It's OK. She'll"
	; line "stop soon. She"

	; para "always cries when"
	; line "she loses."
	; done

; BeautyVictoriaSeenText:
	; text "Oh, you are a cute"
	; line "little trainer! ♥"

	; para "I like you, but I"
	; line "won't hold back!"
	; done

; BeautyVictoriaBeatenText:
	; text "Let's see… Oops,"
	; line "it's over?"
	; done

; BeautySamanthaSeenText:
	; text "Give it your best"
	; line "shot, or I'll take"
	; cont "you down!"
	; done

; BeautySamanthaBeatenText:
	; text "No! Oh, Meowth,"
	; line "I'm so sorry!"
	; done

SwimmerfDianaSeenText:
	text "Sorry about being"
	line "away. Let's get on"
	cont "with it!"
	done

SwimmerfDianaBeatenText:
	text "I give up! You're"
	line "the winner!"
	done

SwimmerfViolaSeenText:
	text "Swimming isn't"
	line "just about speed!"

	para "It's also about"
	line "beauty and grace!"
	done

SwimmerfViolaBeatenText:
	text "I lost"
	line "beautifully…"
	done

SwimmerfBrianaSeenText:
	text "Don't let my ele-"
	line "gant swimming un-"
	cont "nerve you."
	done

SwimmerfBrianaBeatenText:
	text "Ooh, you calmly"
	line "disposed of me…"
	done

SailorParkerSeenText:
	text "Alright! Come"
	line "and get me!"
	done

SailorParkerBeatenText:
	text "This can't be…"
	done

GoldenrodGymGuyWinText:
	text "You won? Great! I"
	line "was busy admiring"
	cont "the ladies here."
	done
