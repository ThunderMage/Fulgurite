	bst 290,  45, 100,  45,  45,  45,  10
	;   bst   hp  atk  def  sat  sdf  spe

	db GROUND, GROUND ; type
	db 255 ; catch rate
	db 58 ; base exp
	db NO_ITEM, SOFT_SAND ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for TRAPINCH, HYPER_CUTTER, ARENA_TRAP, SHEER_FORCE
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_BUG, EGG_DRAGON ; egg groups

	ev_yield 1 Atk

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, BULLDOZE, EARTHQUAKE, RETURN, DIG, ROCK_SMASH, SANDSTORM, SUBSTITUTE, FACADE, REST, ATTRACT, ROCK_SLIDE, LEECH_LIFE, STONE_EDGE, CUT, STRENGTH, BODY_SLAM, CHARM, DOUBLE_EDGE, EARTH_POWER, ENDURE, HEADBUTT, SWAGGER
