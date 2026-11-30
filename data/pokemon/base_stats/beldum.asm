	bst 300,  40,  55,  80,  35,  60,  30
	;   bst   hp  atk  def  sat  sdf  spe

	db STEEL, PSYCHIC ; type
	db 45 ; catch rate
	db 60 ; base exp
	db NO_ITEM, METAL_COAT ; held items
	dn GENDER_NONE, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for BELDUM, CLEAR_BODY, CLEAR_BODY, ROCK_HEAD
	db GROWTH_SLOW ; growth rate
	dn EGG_MINERAL, EGG_MINERAL ; egg groups

	ev_yield 1 Def

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, PROTECT, RETURN, PSYCHIC, FLASH_CANNON, SUBSTITUTE, FACADE, REST, EXPLOSION, FLASH, GYRO_BALL, FLY, BODY_SLAM, CHARM, DOUBLE_EDGE, ENDURE, HEADBUTT, IRON_HEAD, SLEEP_TALK, SWAGGER, ZEN_HEADBUTT
	; end
