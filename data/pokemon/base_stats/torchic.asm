	bst 310,  45,  60,  40,  70,  50,  45
	;   bst   hp  atk  def  sat  sdf  spe

	db FIRE, FIRE ; type
	db 45 ; catch rate
	db 62 ; base exp
	db NO_ITEM, CHARCOAL ; held items
	dn GENDER_F12_5, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for TORCHIC, BLAZE, BLAZE, SPEED_BOOST
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FIELD, EGG_FIELD ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, RETURN, DIG, ROCK_SMASH, FLAMETHROWER, SFIRE_BLAST, SWIFT, AERIAL_ACE, SUBSTITUTE, FACADE, FLAME_CHARGE, REST, ATTRACT, WILL_O_WISP, SHADOW_CLAW, FLASH, SWORDS_DANCE, CUT, AGILITY, BODY_SLAM, CHARM, COUNTER, DOUBLE_EDGE, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER
	; end
