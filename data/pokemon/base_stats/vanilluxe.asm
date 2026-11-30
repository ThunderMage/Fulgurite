	bst 600, 125,  90,  85, 120,  85,  95
	;   bst   hp  atk  def  sat  sdf  spe

	db ICE, ICE ; type
	db 45 ; catch rate
	db 260 ; base exp
	db NO_ITEM, NEVERMELTICE ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for VANILLUXE, ICE_BODY, SNOW_WARNING, WEAK_ARMOR
	db GROWTH_SLOW ; growth rate
	dn EGG_MINERAL, EGG_MINERAL ; egg groups

	ev_yield 3 SAt

	; tm/hm learnset
	tmhm TOXIC, HAIL, HIDDEN_POWER, ICE_BEAM, BLIZZARD, LIGHT_SCREEN, PROTECT, RETURN, FLASH_CANNON, SUBSTITUTE, FACADE, REST, ATTRACT, AVALANCHE, CHARM, DEFENSE_CURL, ENDURE, HYPER_VOICE, ICY_WIND, ROLLOUT, SLEEP_TALK, SWAGGER, AURORA_BEAM, EXPLOSION, HYPER_BEAM, GIGA_IMPACT, CALM_MIND, WATER_PULSE
	; end
