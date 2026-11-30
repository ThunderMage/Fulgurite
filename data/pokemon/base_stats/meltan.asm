	bst 300,  46,  65,  65,  55,  35,  34
	;   bst   hp  atk  def  sat  sdf  spe

	db STEEL, STEEL ; type
	db 45 ; catch rate
	db 135 ; base exp
	db NO_ITEM, METAL_COAT ; held items
	dn GENDER_UNKNOWN, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for MELTAN, MAGNET_PULL, MAGNET_PULL, MAGNET_PULL
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	ev_yield 3 HP

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, PROTECT, THUNDERBOLT, RETURN, FLASH_CANNON, SUBSTITUTE, FACADE, REST, WILD_CHARGE, FLASH, THUNDER_WAVE, GYRO_BALL, BODY_SLAM, CHARM, DEFENSE_CURL, DOUBLE_EDGE, ENDURE, HEADBUTT, IRON_HEAD, SLEEP_TALK, SWAGGER
	; end
