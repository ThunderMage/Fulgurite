	bst 305,  36,  50,  50,  65,  60,  44
	;   bst   hp  atk  def  sat  sdf  spe

	db ICE, ICE ; type
	db 255 ; catch rate
	db 61 ; base exp
	db NO_ITEM, NEVERMELTICE ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for VANILLITE, ICE_BODY, SNOW_CLOAK, WEAK_ARMOR
	db GROWTH_SLOW ; growth rate
	dn EGG_MINERAL, EGG_MINERAL ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm TOXIC, HAIL, HIDDEN_POWER, ICE_BEAM, BLIZZARD, LIGHT_SCREEN, PROTECT, RETURN, FLASH_CANNON, SUBSTITUTE, FACADE, REST, ATTRACT, AVALANCHE, CHARM, DEFENSE_CURL, ENDURE, HYPER_VOICE, ICY_WIND, ROLLOUT, SLEEP_TALK, SWAGGER, AURORA_BEAM, EXPLOSION, CALM_MIND, WATER_PULSE
	; end
