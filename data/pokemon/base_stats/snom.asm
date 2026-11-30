	bst 185,  30,  25,  35,  45,  30,  20
	;   bst   hp  atk  def  sat  sdf  spe

	db ICE, BUG ; type
	db 190 ; catch rate
	db 37 ; base exp
	db NO_ITEM, NEVERMELTICE ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for SNOM, SHIELD_DUST, SHIELD_DUST, FILTER
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm TOXIC, HAIL, HIDDEN_POWER, ICE_BEAM, BLIZZARD, PROTECT, RETURN, SUBSTITUTE, FACADE, REST, ATTRACT, LEECH_LIFE, AVALANCHE, CHARM, ENDURE, HEADBUTT, ICY_WIND, AURORA_BEAM
	; end
