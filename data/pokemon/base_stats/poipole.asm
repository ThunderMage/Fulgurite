	bst 420,  67,  73,  67,  73,  67,  73
	;   bst   hp  atk  def  sat  sdf  spe

	db POISON, POISON ; type
	db 45 ; catch rate
	db 189 ; base exp
	db NO_ITEM, POISON_BARB ; held items
	dn GENDER_UNKNOWN, HATCH_UNKNOWN ; gender ratio, step cycles to hatch

if DEF(FAITHFUL)
	abilities_for POIPOLE, POISON_POINT, POISON_POINT, LEVITATE
else
	abilities_for POIPOLE, POISON_POINT, POISON_POINT, LEVITATE
endc
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm DRAGON_CLAW, TOXIC, VENOSHOCK, HIDDEN_POWER, PROTECT, IRON_TAIL, RETURN, DOUBLE_TEAM, SLUDGE_BOMB, REST, DRAGON_PULSE, POISON_JAB, ENDURE, SWAGGER
	; end
