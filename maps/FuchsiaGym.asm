FuchsiaGym_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4,  7, BLACKTHORN_CITY, 1
	warp_event  5,  7, BLACKTHORN_CITY, 1

	def_coord_events

	def_bg_events
	; bg_event  3, 15, BGEVENT_READ, FuchsiaGymStatue
	; bg_event  6, 15, BGEVENT_READ, FuchsiaGymStatue
	bg_event  3,  5, BGEVENT_READ, MahoganyGymStatue
	bg_event  6,  5, BGEVENT_READ, MahoganyGymStatue

	def_object_events
	; object_event  5,  7, SPRITE_JANINE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, FuchsiaGymJanineScript, -1
	object_event 17,  1, SPRITE_PRYCE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, MahoganyGymPryceScript, -1
	object_event 13,  6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_GENERICTRAINER, 1, LassAmandaScript, -1
	object_event 10,  3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_GENERICTRAINER, 1, LassLindaScript, -1
	object_event  9,  6, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_GENERICTRAINER, 1, PicnickerCindyScript, -1
	object_event 14,  3, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_GENERICTRAINER, 1, CamperBarryScript, -1
	object_event  4,  5, SPRITE_GYM_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 1, FuchsiaGymGuyScript, -1

; FuchsiaGymJanineScript:
	; checkflag ENGINE_MARSHBADGE
	; iftruefwd .FightDone
	; applymovement FUCHSIAGYM_JANINE, Movement_NinjaSpin
	; showtextfaceplayer JanineText_DisappointYou
	; winlosstext JanineText_ToughOne, 0
	; loadtrainer JANINE, 1
	; startbattle
	; reloadmapafterbattle
	; setevent EVENT_BEAT_JANINE
	; setevent EVENT_BEAT_LASS_AMANDA
	; setevent EVENT_BEAT_LASS_LINDA
	; setevent EVENT_BEAT_PICNICKER_CINDY
	; setevent EVENT_BEAT_CAMPER_BARRY
	; variablesprite SPRITE_FUCHSIA_GYM_1, SPRITE_CUTE_GIRL
	; variablesprite SPRITE_FUCHSIA_GYM_2, SPRITE_CUTE_GIRL
	; variablesprite SPRITE_FUCHSIA_GYM_3, SPRITE_CUTE_GIRL
	; variablesprite SPRITE_FUCHSIA_GYM_4, SPRITE_SCHOOLBOY
	; special RefreshSprites
	; opentext
	; givebadge MARSHBADGE, KANTO_REGION
	; callstd kantopostgymevents
	; sjumpfwd .AfterBattle
; .FightDone:
	; faceplayer
	; opentext
; .AfterBattle:
	; checkevent EVENT_GOT_TM66_POISON_JAB
	; iftrue_jumpopenedtext JanineText_ApplyMyself
	; writetext JanineText_ToxicSpeech
	; promptbutton
	; verbosegivetmhm TM_POISON_JAB
	; setevent EVENT_GOT_TM66_POISON_JAB
	; jumpthisopenedtext

	; text "It's Poison Jab,"
	; line "a powerful Poison-"

	; para "type move that"
	; line "may poison its"
	; cont "victim."
	; done
	
MahoganyGymPryceScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_PRYCE
	iftruefwd .FightDone
	writetext PryceText_Intro
	waitbutton
	closetext
	winlosstext PryceText_Impressed, 0
	loadtrainer PRYCE, 1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_PRYCE
	setevent EVENT_BEAT_LASS_AMANDA
	setevent EVENT_BEAT_LASS_LINDA
	setevent EVENT_BEAT_PICNICKER_CINDY
	setevent EVENT_BEAT_CAMPER_BARRY
	opentext
	givebadge GLACIERBADGE, JOHTO_REGION
	; Begin Team Rocket takeover of Radio Tower
	setflag ENGINE_ROCKETS_IN_RADIO_TOWER
	setevent EVENT_GOLDENROD_CITY_CIVILIANS
	setevent EVENT_RADIO_TOWER_BLACKBELT_BLOCKS_STAIRS
	clearevent EVENT_GOLDENROD_CITY_ROCKET_SCOUT
	clearevent EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	clearevent EVENT_USED_THE_CARD_KEY_IN_THE_RADIO_TOWER
	specialphonecall SPECIALCALL_WEIRDBROADCAST
	; setevent EVENT_MAHOGANY_TOWN_POKEFAN_M_BLOCKS_EAST
	; setmapscene MAHOGANY_TOWN, SCENE_MAHOGANYTOWN_NOOP
.FightDone:
	checkevent EVENT_GOT_TM67_AVALANCHE
	iftrue_jumpopenedtext PryceText_CherishYourPokemon
	; setevent EVENT_BEAT_SKIER_ROXANNE
	; setevent EVENT_BEAT_SKIER_CLARISSA
	; setevent EVENT_BEAT_BOARDER_RONALD
	; setevent EVENT_BEAT_BOARDER_BRAD
	; setevent EVENT_BEAT_BOARDER_DOUGLAS
	writetext PryceText_GlacierBadgeSpeech
	promptbutton
	verbosegivetmhm TM_POISON_JAB
	setevent EVENT_GOT_TM66_POISON_JAB
	jumpthisopenedtext

	text "That TM contains"
	line "Avalanche."

	para "It deals more"
	line "damage if the user"
	cont "was hurt first."

	para "It demonstrates"
	line "the harshness of"
	cont "winter."
	done

LassAmandaScript:
	generictrainer LASS, AMANDA, EVENT_BEAT_LASS_AMANDA, LassAmandaBeforeText, LassAmandaBeatenText
	
	text "How will you dis-"
	line "tinguish our real"
	cont "Leader?"
	done

LassLindaScript:
	generictrainer LASS, LINDA, EVENT_BEAT_LASS_LINDA, LassLindaBeforeText, LassLindaBeatenText
	
	text "Well? Wasn't my"
	line "disguise perfect?"
	done
	
PicnickerCindyScript:
	generictrainer PICNICKER, CINDY, EVENT_BEAT_PICNICKER_CINDY, PicnickerCindyBeforeText, PicnickerCindyBeatenText

	text "You must be"
	line "getting tired."
	done
	
CamperBarryScript:
	generictrainer CAMPER, BARRY, EVENT_BEAT_CAMPER_BARRY, CamperBarryBeforeText, CamperBarryBeatenText

	text "Hey, you. Was my"
	line "disguise cute or"
	cont "what, huh?"
	done

FuchsiaGymGuyScript:
	checkevent EVENT_BEAT_JANINE
	iftrue_jumptextfaceplayer FuchsiaGymGuyWinText
	jumpthistextfaceplayer

	text "Yo, Champ in"
	line "making!"

	para "Whoops! Take a"
	line "good look around"

	para "you. The trainers"
	line "all look like the"
	cont "Leader, Janine."

	para "Which of them is"
	line "the real Janine?"
	done

; FuchsiaGymStatue:
	; gettrainername JANINE, 1, STRING_BUFFER_4
	; checkflag ENGINE_MARSHBADGE
	; iftruefwd .Beaten
	; jumpstd gymstatue1
; .Beaten:
	; jumpstd gymstatue2

MahoganyGymStatue:
	gettrainername PRYCE, 1, STRING_BUFFER_4
	checkflag ENGINE_GLACIERBADGE
	iftruefwd .Beaten
	jumpstd gymstatue1
.Beaten:
	readvar VAR_BADGES
	ifgreater 14, .LyraToo
	jumpstd gymstatue2
.LyraToo
	jumpstd gymstatue3

; Movement_NinjaSpin:
	; turn_head_down
	; turn_head_left
	; turn_head_up
	; turn_head_right
	; turn_head_down
	; turn_head_left
	; turn_head_up
	; turn_head_right
	; turn_head_down
	; turn_head_left
	; turn_head_up
	; turn_head_right
	; turn_head_down
	; step_end

; JanineText_DisappointYou:
	; text "Fufufufu…"

	; para "I'm sorry to dis-"
	; line "appoint you…"

	; para "I'm only joking!"

	; para "I'm the real deal!"

	; para "Janine of Fuchsia"
	; line "Gym, that's me!"
	; done

; JanineText_ToughOne:
	; text "Janine: You're a"
	; line "tough one. You"
	; cont "definitely won…"

; if DEF(FAITHFUL)
	; para "Here's the Soul"
; else
	; para "Here's the Marsh"
; endc
	; line "Badge. Take it."
	; done

; JanineText_ToxicSpeech:
	; text "Janine: You're so"
	; line "tough! I have a"
	; cont "special gift!"
	; done

; JanineText_ApplyMyself:
	; text "Janine: I'm going"
	; line "to really apply"

	; para "myself and improve"
	; line "my skills."

	; para "I want to become"
	; line "better than both"
	; cont "Father and you!"
	; done
	
PryceText_Intro:
	text "#mon have many"
	line "experiences in"

	para "their lives, just"
	line "like we do."

	para "I, too, have seen"
	line "and suffered much"
	cont "in my life."

	para "Since I am your"
	line "elder, let me show"
	cont "you what I mean."

	para "I have been with"
	line "#mon since"

	para "before you were"
	line "born."

	para "I do not lose"
	line "easily."

	para "I, Pryce--the"
	line "winter trainer--"

	para "shall demonstrate"
	line "my power!"
	done

PryceText_Impressed:
	text "Ah, I am impressed"
	line "by your prowess."

	para "With your strong"
	line "will, I know you"

	para "will overcome all"
	line "life's obstacles."

	para "You are worthy of"
	line "this Badge!"
	done

PryceText_GlacierBadgeSpeech:
	text "That Badge will"
	line "let your #mon"

	para "use Whirlpool to"
	line "cross whirlpools."

	para "And this… This is"
	line "a gift from me!"
	done

PryceText_CherishYourPokemon:
	text "When the ice and"
	line "snow melt, spring"
	cont "arrives."

	para "You and your #-"
	line "mon will be to-"

	para "gether for many"
	line "years to come."

	para "Cherish your time"
	line "together!"
	done

LassAmandaBeforeText:
	text "Fufufu!"

	para "I'm Janine, the"
	line "Gym Leader!"

	para "No, I'm not!"
	line "Gotcha, sucker!"
	done

LassAmandaBeatenText:
	text "I had you fooled…"
	done

LassLindaBeforeText:
	text "Fooled you!"
	line "Hahaha!"
	done

LassLindaBeatenText:
	text "Ooh… I lost…"
	line "You're not weak…"
	done

PicnickerCindyBeforeText:
	text "I'm Janine!"

	para "How did you know I"
	line "was real?"

	para "Let's battle!"
	done

PicnickerCindyBeatenText:
	text "Darn it!"
	line "I wanted to win!"
	done

CamperBarryBeforeText:
	text "Wahahaha!"

	para "You betcha!"
	line "I'm Janine!"
	done

CamperBarryBeatenText:
	text "My disguise was"
	line "right on! Dang!"
	done


FuchsiaGymGuyWinText:
	text "That was a great"
	line "battle, trainer"
	cont "from Johto!"
	done
