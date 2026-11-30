	bst 200,  20,  15,  20,  10,  55,  80
	;   bst   hp  atk  def  sat  sdf  spe

	db WATER, WATER ; type
	db 255 ; catch rate
	db  40 ; base exp
	db NO_ITEM, MYSTIC_WATER ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for FEEBAS, SWIFT_SWIM, OBLIVIOUS, ADAPTABILITY
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_WATER_1, EGG_DRAGON ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, ICE_BEAM, BLIZZARD, LIGHT_SCREEN, PROTECT, RAIN_DANCE, RETURN, SWIFT, SUBSTITUTE, FACADE, REST, SCALD, X_SCISSOR, DRAGON_PULSE, WATER_PULSE, SURF, WHIRLPOOL, WATERFALL, AQUA_TAIL, BODY_SLAM, DEFENSE_CURL, DOUBLE_EDGE, ENDURE, HEADBUTT, ICY_WIND, SLEEP_TALK, SWAGGER, AURORA_BEAM
	; end
