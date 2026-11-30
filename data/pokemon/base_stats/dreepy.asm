	bst 510,  70,  50,  97, 105,  97,  91
	;   bst   hp  atk  def  sat  sdf  spe

	db ELECTRIC, GHOST ; type
	db 45 ; catch rate
	db 54 ; base exp
	db NO_ITEM, SPELL_TAG ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for DREEPY, CLEAR_BODY, INFILTRATOR, CURSED_BODY
	db GROWTH_SLOW ; growth rate
	dn EGG_INDETERMINATE, EGG_DRAGON ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, LIGHT_SCREEN, PROTECT, SAFEGUARD, RETURN, DOUBLE_TEAM, REFLECT, SUBSTITUTE, REST, ATTRACT, THUNDER_WAVE, ENDURE, SLEEP_TALK, SWAGGER, SWIFT, SHADOW_BALL, WILL_O_WISP, CURSE
	; end     
