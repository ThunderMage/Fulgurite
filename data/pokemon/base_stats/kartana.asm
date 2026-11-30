	bst 540,  59, 139, 131,  59,  43, 109
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, STEEL ; type
	db 45 ; catch rate
	db 257 ; base exp
	db NO_ITEM, METAL_COAT ; held items
	dn GENDER_UNKNOWN, HATCH_UNKNOWN ; gender ratio, step cycles to hatch

if DEF(FAITHFUL)
	abilities_for KARTANA, SHARPNESS, SHARPNESS, MOXIE
else
	abilities_for KARTANA, SHARPNESS, SHARPNESS, MOXIE
endc
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	ev_yield 3 Atk

	; tm/hm learnset
	tmhm CALM_MIND, CURSE, TOXIC, HIDDEN_POWER, PROTECT, GIGA_DRAIN, SAFEGUARD, RETURN, ROCK_SMASH, DOUBLE_TEAM, SWIFT, AERIAL_ACE, SUBSTITUTE, FACADE, REST, FALSE_SWIPE, X_SCISSOR, ACROBATICS, GIGA_IMPACT, SWORDS_DANCE, CUT, FLY, COUNTER, DOUBLE_EDGE, ENDURE, IRON_HEAD, SLEEP_TALK
	; end
