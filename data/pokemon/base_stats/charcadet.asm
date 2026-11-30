	bst 255,  40,  50,  40,  50,  40,  35
	;   bst   hp  atk  def  sat  sdf  spe

	db FIRE, FIRE ; type
	db 90 ; catch rate
	db 51 ; base exp
	db NO_ITEM, CHARCOAL ; held items
	dn GENDER_F50, HATCH_MEDIUM_SLOW ; gender ratio, step cycles to hatch

	abilities_for CHARCADET, FLASH_FIRE, FLASH_FIRE, FLAME_BODY
	db GROWTH_SLOW ; growth rate
	dn EGG_HUMANSHAPE, EGG_HUMANSHAPE ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RETURN, ROCK_SMASH, FLAMETHROWER, FIRE_BLAST, SUBSTITUTE, FACADE, FLAME_CHARGE, REST, ATTRACT, WILL_O_WISP, FLASH, STRENGTH, CHARM, DOUBLE_EDGE, ENDURE, SLEEP_TALK, SWAGGER  
	; end
