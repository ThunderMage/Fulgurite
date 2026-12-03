	bst 269,  38,  40,  52,  40,  72,  27
	;   bst   hp  atk  def  sat  sdf  spe

	db WATER, BUG ; type
	db 200 ; catch rate
	db 54 ; base exp
	db NO_ITEM, MYSTIC_WATER ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for DEWPIDER, WATER_ABSORB, WATER_ABSORB, DRIZZLE
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_1, EGG_BUG ; egg groups

	ev_yield 1 SDf

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, ICE_BEAM, BLIZZARD, HYPER_BEAM, PROTECT, RAIN_DANCE, GIGA_DRAIN, RETURN, SUBSTITUTE, FACADE, REST, ATTRACT, LEECH_LIFE, SCALD, X_SCISSOR, WATER_PULSE, POISON_JAB, CUT, SURF, WHIRLPOOL, WATERFALL, CHARM, ENDURE, ICY_WIND, AURORA_BEAM, U_TURN
	; end
