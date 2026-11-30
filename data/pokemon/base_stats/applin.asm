	bst 260,  40,  40,  80,  40,  40,  20
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, DRAGON ; type
	db 255 ; catch rate
	db 52 ; base exp
	db NO_ITEM, MIRACLE_SEED ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for APPLIN, GLUTTONY, BULLETPROOF, REGENERATOR
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_GRASS, EGG_DRAGON ; egg groups

	ev_yield 1 Def

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, GIGA_DRAIN, SOLAR_BEAM, RETURN, SUBSTITUTE, FACADE, REST, ATTRACT, ENERGY_BALL, DRAGON_PULSE, FLASH, CHARM, DEFENSE_CURL, DOUBLE_EDGE, ENDURE, ROLLOUT, SEED_BOMB, SLEEP_TALK, SWAGGER
	; end
