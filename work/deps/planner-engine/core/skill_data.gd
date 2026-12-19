class_name SkillData
extends RefCounted



const FAMILY_WEAPONS: = {"knight": ["sword", "greatsword", "mace", "spear"], "assassin": ["dagger", "sword"], "monk": ["knuckle", "mace"], "ranger": ["bow"], "mage": ["staff", "wand"], "elementalist": ["staff", "wand"], "doomcaller": ["mace"]}
const START: = {"knight": "k_hew", "ranger": "r_quick", "mage": "m_cinder", "assassin": "a_fang", "monk": "mk_fist", "elementalist": "el_spark", "doomcaller": "wb_cleave"}
const ORDER: Array = ["k_hew", "k_rivet", "k_arc", "k_kindle", "k_split", "k_tremor", "k_tempest", "k_oath", "k_banner", "k_aegis", "k_leash", "k_leap", "k_stand", "k_exec", "k_squire", "k_legion", "k_guard", "k_windup", "k_knell", "k_skewer", "r_quick", "r_split", "r_thorn", "r_gale", "r_dead", "r_keg", "r_hail", "r_sting", "r_snare", "r_hawk", "r_flip", "r_rain", "r_decoy", "r_kill", "r_ballista", "r_bear", "m_cinder", "m_rime", "m_arc", "m_prism", "m_pyre", "m_lance", "m_clap", "m_conv", "m_ring", "m_storm", "m_blink", "m_meteor", "m_ward", "m_cata", "m_imps", "m_colossus", "a_fang", "a_open", "a_venom", "a_flurry", "a_evis", "a_fan", "a_rupture", "a_coup", "a_smoke", "a_step", "a_cuts", "a_echo", "a_slip", "a_reap", "a_shades", "a_ravens", "mk_fist", "mk_stomp", "mk_hurl", "mk_break", "mk_shatter", "mk_fissure", "mk_pillar", "mk_mountain", "mk_skin", "mk_charge", "mk_spikes", "mk_golem", "mk_echo", "mk_titan", "mk_spirits", "el_spark", "el_frostfire", "el_venomarc", "el_orbs", "el_erupt", "el_spire", "el_plague", "el_conflux", "el_ring", "el_ward", "el_flame", "el_shift", "el_hail", "el_avatar", "el_wisps", "r_quarry", "a_hemo", "a_dance", "mk_rising", "mk_pendulum", "m_surge", "m_sling", "el_release", "el_twin", "k_hew_fir", "k_hew_lig", "k_hew_col", "k_rivet_col", "k_rivet_poi", "k_rivet_fir", "k_arc_fir", "k_arc_lig", "k_arc_col", "k_kindle_lig", "k_kindle_phy", "k_kindle_col", "k_split_fir", "k_split_lig", "k_split_col", "k_tempest_fir", "k_tempest_lig", "k_tempest_col", "k_oath_lig", "k_oath_phy", "k_oath_col", "k_leash_fir", "k_leash_lig", "k_leap_col", "k_leap_poi", "k_exec_col", "k_exec_poi", "k_squire_fir", "k_squire_lig", "k_squire_col", "k_legion_col", "k_legion_poi", "r_quick_fir", "r_quick_lig", "r_quick_col", "r_split_col", "r_split_poi", "r_split_fir", "r_thorn_phy", "r_thorn_col", "r_thorn_fir", "r_gale_col", "r_gale_poi", "r_gale_fir", "r_dead_fir", "r_dead_lig", "r_dead_col", "r_keg_lig", "r_keg_phy", "r_keg_col", "r_sting_fir", "r_sting_lig", "r_sting_phy", "r_hawk_col", "r_hawk_poi", "r_rain_fir", "r_rain_lig", "r_kill_col", "r_kill_poi", "r_ballista_fir", "r_ballista_lig", "r_ballista_col", "r_ballista_poi", "r_bear_col", "r_bear_poi", "m_cinder_col", "m_cinder_poi", "m_cinder_lig", "m_rime_poi", "m_rime_fir", "m_rime_lig", "m_arc_poi", "m_arc_fir", "m_arc_phy", "m_pyre_col", "m_pyre_poi", "m_pyre_lig", "m_clap_poi", "m_clap_fir", "m_clap_phy", "m_storm_phy", "m_storm_col", "m_blink_poi", "m_blink_fir", "m_meteor_lig", "m_meteor_phy", "m_imps_col", "m_imps_poi", "m_imps_lig", "m_colossus_lig", "m_colossus_phy", "a_fang_fir", "a_fang_lig", "a_fang_col", "a_open_col", "a_open_poi", "a_open_fir", "a_venom_phy", "a_venom_col", "a_venom_fir", "a_flurry_col", "a_flurry_poi", "a_flurry_fir", "a_evis_fir", "a_evis_lig", "a_evis_col", "a_fan_fir", "a_fan_lig", "a_fan_phy", "a_rupture_fir", "a_rupture_lig", "a_rupture_col", "a_coup_col", "a_coup_poi", "a_coup_fir", "a_smoke_phy", "a_smoke_col", "a_step_col", "a_step_poi", "a_cuts_fir", "a_cuts_lig", "a_shades_fir", "a_shades_lig", "a_shades_col", "a_ravens_col", "a_ravens_poi", "mk_fist_fir", "mk_fist_lig", "mk_fist_col", "mk_stomp_col", "mk_stomp_poi", "mk_stomp_fir", "mk_hurl_fir", "mk_hurl_lig", "mk_hurl_col", "mk_break_col", "mk_break_poi", "mk_break_fir", "mk_shatter_fir", "mk_shatter_lig", "mk_shatter_col", "mk_fissure_col", "mk_fissure_poi", "mk_fissure_fir", "mk_pillar_fir", "mk_pillar_lig", "mk_pillar_col", "mk_mountain_col", "mk_mountain_poi", "mk_mountain_fir", "mk_charge_col", "mk_charge_poi", "mk_spikes_fir", "mk_spikes_lig", "mk_golem_col", "mk_golem_poi", "mk_spirits_fir", "mk_spirits_lig", "mk_spirits_col", "el_erupt_col", "el_erupt_poi", "el_erupt_lig", "el_flame_col", "el_flame_poi", "el_wisps_poi", "el_wisps_fir", "el_wisps_phy", "wb_cleave", "wb_talon", "wb_crack", "wb_swing", "wb_thrust", "wb_bite", "wb_bash", "wb_sweep", "wb_claw", "wb_fang", "wb_phoenix", "wb_spiral", "wb_wing", "wb_sky", "wb_rift", "wb_breath", "wb_charge", "wb_cata", "wb_roar", "wb_ward", "wb_brand", "wb_ash", "wb_gale", "wb_form", "wb_bell", "wb_vow"]

const ULT_SUPS: Array[String] = ["sp_k_hew_ultruin", "sp_k_split_ultruin", "sp_k_tremor_ultruin", "sp_k_tempest_ultruin", "sp_k_windup_ultruin", "sp_k_knell_ultruin", "sp_r_quick_ultruin", "sp_r_thorn_ultruin", "sp_r_gale_ultruin", "sp_r_hail_ultruin", "sp_m_cinder_ultruin", "sp_m_arc_ultruin", "sp_m_blink_ultruin", "sp_a_fang_ultruin", "sp_a_venom_ultruin", "sp_a_coup_ultruin", "sp_a_step_ultruin", "sp_mk_hurl_ultruin", "sp_mk_shatter_ultruin", "sp_mk_mountain_ultruin", "sp_mk_golem_ultruin", "sp_mk_spirits_ultruin", "sp_el_spark_ultruin", "sp_el_plague_ultruin", "sp_el_ring_ultruin", "sp_el_flame_ultruin", "sp_el_wisps_ultruin", "sp_r_quarry_ultruin", "sp_a_hemo_ultruin", "sp_mk_rising_ultruin", "sp_mk_pendulum_ultruin", "sp_m_surge_ultruin", "sp_m_sling_ultruin", "sp_el_release_ultruin", "sp_el_twin_ultruin", "sp_wb_cleave_ultruin", "sp_wb_talon_ultruin", "sp_wb_crack_ultruin", "sp_wb_swing_ultruin", "sp_wb_thrust_ultruin", "sp_wb_bite_ultruin", "sp_wb_bash_ultruin", "sp_wb_sweep_ultruin", "sp_wb_claw_ultruin", "sp_wb_fang_ultruin", "sp_wb_spiral_ultruin", "sp_wb_wing_ultruin", "sp_wb_rift_ultruin", "sp_wb_charge_ultruin", "sp_wb_cata_ultruin", "sp_wb_phoenix_ultruin"]

const SUP_ORDER: Array = ["sp_k_hew_twin", "sp_k_hew_affliction", "sp_k_hew_ruin", "sp_k_rivet_affliction", "sp_k_rivet_twin", "sp_k_rivet_deadly", "sp_k_arc_twin", "sp_k_arc_wide", "sp_k_arc_deadly", "sp_k_kindle_twin", "sp_k_kindle_affliction", "sp_k_kindle_deadly", "sp_k_split_wide", "sp_k_split_twin", "sp_k_split_ruin", "sp_k_tremor_twin", "sp_k_tremor_affliction", "sp_k_tremor_ruin", "sp_k_tempest_long_chan", "sp_k_tempest_wide", "sp_k_tempest_ruin", "sp_k_oath_wide", "sp_k_oath_twin", "sp_k_oath_thrift", "sp_k_banner_lasting", "sp_k_banner_renewal", "sp_k_banner_haste", "sp_k_aegis_lasting", "sp_k_aegis_fortify", "sp_k_aegis_renewal", "sp_k_leash_twin", "sp_k_leash_wide", "sp_k_leash_haste", "sp_k_leap_twin", "sp_k_leap_affliction", "sp_k_leap_deadly", "sp_k_stand_lasting", "sp_k_stand_haste", "sp_k_stand_renewal", "sp_k_exec_twin", "sp_k_exec_deadly", "sp_k_exec_haste", "sp_k_squire_pack", "sp_k_squire_horde", "sp_k_squire_thrift", "sp_k_legion_feral", "sp_k_legion_enduring", "sp_k_legion_haste", "sp_k_guard_lasting", "sp_k_guard_haste", "sp_k_guard_renewal", "sp_k_windup_wide", "sp_k_windup_ruin", "sp_k_windup_thrift", "sp_k_knell_twin", "sp_k_knell_deadly", "sp_k_knell_ruin", "sp_k_skewer_wide", "sp_k_skewer_deadly", "sp_k_skewer_thrift", "sp_r_quick_twin", "sp_r_quick_affliction", "sp_r_quick_ruin", "sp_r_split_arc", "sp_r_split_twin", "sp_r_split_deadly", "sp_r_thorn_affliction", "sp_r_thorn_twin", "sp_r_thorn_ruin", "sp_r_gale_twin", "sp_r_gale_wide", "sp_r_gale_ruin", "sp_r_dead_twin", "sp_r_dead_devour", "sp_r_dead_deadly", "sp_r_keg_second_field", "sp_r_keg_linger", "sp_r_keg_haste", "sp_r_hail_twin", "sp_r_hail_thrift", "sp_r_hail_ruin", "sp_r_sting_affliction", "sp_r_sting_twin", "sp_r_sting_deadly", "sp_r_snare_affliction", "sp_r_snare_twin", "sp_r_snare_deadly", "sp_r_hawk_pack", "sp_r_hawk_enduring", "sp_r_hawk_deadly", "sp_r_flip_lasting", "sp_r_flip_haste", "sp_r_flip_renewal", "sp_r_rain_second_field", "sp_r_rain_linger", "sp_r_rain_deadly", "sp_r_decoy_lasting", "sp_r_decoy_renewal", "sp_r_decoy_haste", "sp_r_kill_affliction", "sp_r_kill_twin", "sp_r_kill_deadly", "sp_r_ballista_pack", "sp_r_ballista_feral", "sp_r_ballista_thrift", "sp_r_bear_enduring", "sp_r_bear_pack", "sp_r_bear_deadly", "sp_m_cinder_affliction", "sp_m_cinder_twin", "sp_m_cinder_ruin", "sp_m_rime_affliction", "sp_m_rime_twin", "sp_m_rime_deadly", "sp_m_arc_arc", "sp_m_arc_affliction", "sp_m_arc_ruin", "sp_m_prism_twin", "sp_m_prism_surge", "sp_m_prism_deadly", "sp_m_pyre_affliction", "sp_m_pyre_wide", "sp_m_pyre_deadly", "sp_m_lance_affliction", "sp_m_lance_twin", "sp_m_lance_haste", "sp_m_clap_wide", "sp_m_clap_affliction", "sp_m_clap_thrift", "sp_m_conv_long_chan", "sp_m_conv_wide", "sp_m_conv_haste", "sp_m_ring_linger", "sp_m_ring_second_field", "sp_m_ring_haste", "sp_m_storm_feral", "sp_m_storm_pack", "sp_m_storm_deadly", "sp_m_blink_wide", "sp_m_blink_twin", "sp_m_blink_ruin", "sp_m_meteor_second_field", "sp_m_meteor_linger", "sp_m_meteor_deadly", "sp_m_ward_lasting", "sp_m_ward_fortify", "sp_m_ward_renewal", "sp_m_cata_affliction", "sp_m_cata_wide", "sp_m_cata_deadly", "sp_m_imps_pack", "sp_m_imps_horde", "sp_m_imps_deadly", "sp_m_colossus_enduring", "sp_m_colossus_pack", "sp_m_colossus_haste", "sp_a_fang_twin", "sp_a_fang_affliction", "sp_a_fang_ruin", "sp_a_open_twin", "sp_a_open_lasting", "sp_a_open_deadly", "sp_a_venom_affliction", "sp_a_venom_twin", "sp_a_venom_ruin", "sp_a_flurry_twin", "sp_a_flurry_gather", "sp_a_flurry_deadly", "sp_a_evis_wide", "sp_a_evis_twin", "sp_a_evis_overload", "sp_a_fan_affliction", "sp_a_fan_twin", "sp_a_fan_overload", "sp_a_rupture_twin", "sp_a_rupture_affliction", "sp_a_rupture_deadly", "sp_a_coup_twin", "sp_a_coup_overload", "sp_a_coup_ruin", "sp_a_smoke_affliction", "sp_a_smoke_wide", "sp_a_smoke_deadly", "sp_a_step_twin", "sp_a_step_gather", "sp_a_step_ruin", "sp_a_cuts_long_chan", "sp_a_cuts_affliction", "sp_a_cuts_deadly", "sp_a_echo_lasting", "sp_a_echo_renewal", "sp_a_echo_haste", "sp_a_slip_lasting", "sp_a_slip_renewal", "sp_a_slip_haste", "sp_a_reap_lasting", "sp_a_reap_haste", "sp_a_reap_renewal", "sp_a_shades_horde", "sp_a_shades_pack", "sp_a_shades_overload", "sp_a_ravens_pack", "sp_a_ravens_feral", "sp_a_ravens_deadly", "sp_mk_fist_wide", "sp_mk_fist_affliction", "sp_mk_fist_deadly", "sp_mk_stomp_affliction", "sp_mk_stomp_twin", "sp_mk_stomp_deadly", "sp_mk_hurl_wide", "sp_mk_hurl_twin", "sp_mk_hurl_ruin", "sp_mk_break_twin", "sp_mk_break_affliction", "sp_mk_break_deadly", "sp_mk_shatter_affliction", "sp_mk_shatter_twin", "sp_mk_shatter_ruin", "sp_mk_fissure_devour", "sp_mk_fissure_wide", "sp_mk_fissure_deadly", "sp_mk_pillar_linger", "sp_mk_pillar_second_field", "sp_mk_pillar_thrift", "sp_mk_mountain_second_field", "sp_mk_mountain_linger", "sp_mk_mountain_ruin", "sp_mk_skin_lasting", "sp_mk_skin_fortify", "sp_mk_skin_renewal", "sp_mk_charge_affliction", "sp_mk_charge_wide", "sp_mk_charge_deadly", "sp_mk_spikes_linger", "sp_mk_spikes_second_field", "sp_mk_spikes_deadly", "sp_mk_golem_enduring", "sp_mk_golem_pack", "sp_mk_golem_ruin", "sp_mk_echo_lasting", "sp_mk_echo_renewal", "sp_mk_echo_haste", "sp_mk_titan_affliction", "sp_mk_titan_lasting", "sp_mk_titan_haste", "sp_mk_spirits_horde", "sp_mk_spirits_feral", "sp_mk_spirits_ruin", "sp_el_spark_twin", "sp_el_spark_surge", "sp_el_spark_ruin", "sp_el_frostfire_affliction", "sp_el_frostfire_twin", "sp_el_frostfire_deadly", "sp_el_venomarc_arc", "sp_el_venomarc_affliction", "sp_el_venomarc_deadly", "sp_el_orbs_twin", "sp_el_orbs_affliction", "sp_el_orbs_deadly", "sp_el_erupt_wide", "sp_el_erupt_twin", "sp_el_erupt_haste", "sp_el_spire_affliction", "sp_el_spire_twin", "sp_el_spire_deadly", "sp_el_plague_affliction", "sp_el_plague_wide", "sp_el_plague_ruin", "sp_el_conflux_affliction", "sp_el_conflux_twin", "sp_el_conflux_deadly", "sp_el_ring_second_field", "sp_el_ring_linger", "sp_el_ring_ruin", "sp_el_ward_fortify", "sp_el_ward_lasting", "sp_el_ward_haste", "sp_el_flame_pack", "sp_el_flame_enduring", "sp_el_flame_ruin", "sp_el_shift_lasting", "sp_el_shift_renewal", "sp_el_shift_haste", "sp_el_hail_linger", "sp_el_hail_second_field", "sp_el_hail_deadly", "sp_el_avatar_lasting", "sp_el_avatar_renewal", "sp_el_avatar_haste", "sp_el_wisps_horde", "sp_el_wisps_pack", "sp_el_wisps_ruin", "sp_r_quarry_haste", "sp_r_quarry_deadly", "sp_r_quarry_ruin", "sp_a_hemo_ruin", "sp_a_hemo_deadly", "sp_a_hemo_thrift", "sp_a_dance_lasting", "sp_a_dance_haste", "sp_a_dance_renewal", "sp_mk_rising_twin", "sp_mk_rising_deadly", "sp_mk_rising_ruin", "sp_mk_pendulum_wide", "sp_mk_pendulum_ruin", "sp_mk_pendulum_thrift", "sp_m_surge_wide", "sp_m_surge_ruin", "sp_m_surge_deadly", "sp_m_sling_twin", "sp_m_sling_deadly", "sp_m_sling_ruin", "sp_el_release_wide", "sp_el_release_ruin", "sp_el_release_thrift", "sp_el_twin_twin", "sp_el_twin_deadly", "sp_el_twin_ruin", "sp_wb_cleave_twin", "sp_wb_cleave_affliction", "sp_wb_cleave_ruin", "sp_wb_talon_deadly", "sp_wb_talon_twin", "sp_wb_talon_ruin", "sp_wb_crack_twin", "sp_wb_crack_deadly", "sp_wb_crack_ruin", "sp_wb_swing_wide", "sp_wb_swing_twin", "sp_wb_swing_ruin", "sp_wb_thrust_affliction", "sp_wb_thrust_twin", "sp_wb_thrust_ruin", "sp_wb_bite_deadly", "sp_wb_bite_twin", "sp_wb_bite_ruin", "sp_wb_bash_twin", "sp_wb_bash_scaleskin", "sp_wb_bash_ruin", "sp_wb_sweep_wide", "sp_wb_sweep_affliction", "sp_wb_sweep_ruin", "sp_wb_claw_deadly", "sp_wb_claw_twin", "sp_wb_claw_ruin", "sp_wb_fang_twin", "sp_wb_fang_glowforged", "sp_wb_fang_ruin", "sp_wb_spiral_wide", "sp_wb_spiral_twin", "sp_wb_spiral_ruin", "sp_wb_wing_wide", "sp_wb_wing_glowforged", "sp_wb_wing_ruin", "sp_wb_sky_wide", "sp_wb_sky_deadly", "sp_wb_sky_thrift", "sp_wb_rift_linger", "sp_wb_rift_second_field", "sp_wb_rift_ruin", "sp_wb_breath_wide", "sp_wb_breath_affliction", "sp_wb_breath_glowforged", "sp_wb_charge_twin", "sp_wb_charge_glowforged", "sp_wb_charge_ruin", "sp_wb_cata_deadly", "sp_wb_cata_wide", "sp_wb_cata_ruin", "sp_wb_roar_wide", "sp_wb_roar_haste", "sp_wb_roar_affliction", "sp_wb_ward_lasting", "sp_wb_ward_fortify", "sp_wb_ward_renewal", "sp_wb_brand_second_field", "sp_wb_brand_haste", "sp_wb_brand_deadly", "sp_wb_ash_linger", "sp_wb_ash_second_field", "sp_wb_ash_deadly", "sp_wb_gale_haste", "sp_wb_gale_twin", "sp_wb_gale_scaleskin", "sp_wb_form_lasting", "sp_wb_form_haste", "sp_wb_form_scaleskin", "sp_wb_phoenix_twin", "sp_wb_phoenix_glowforged", "sp_wb_phoenix_ruin", "sp_wb_bell_linger", "sp_wb_bell_glowforged", "sp_wb_bell_wide", "sp_wb_vow_lasting", "sp_wb_vow_haste", "sp_wb_vow_scaleskin"]
const SKILLS: = {
	"r_quarry": {
		"cls": "ranger", 
		"fam": "ranger", 
		"kind": "special", 
		"lvl": 16, 
		"tags": [
			"special", 
			"physical", 
			"attack", 
			"projectile"
		], 
		"type": "physical", 
		"reach": 110, 
		"icon": "S_Bow10", 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 0, 
		"name": "Quarry", 
		"cast": 110, 
		"desc": "Call your target as your Quarry for {duration}: {weaponDamage} weapon damage and two Marks, and it takes {value} more damage from you. If the Quarry dies, Quarry is ready again right away and you get {mana} Mana back. Bow only.", 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 30, 
				"st": [
					[
						"quarry", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"mark", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"rules": [
			{
				"on": "kill", 
				"if": [
					"e:st:quarry"
				], 
				"do": [
					[
						"cd", 
						"ab:r_quarry", 
						999990
					], 
					[
						"mana", 
						"$mana"
					]
				]
			}
		], 
		"tok": {
			"duration": [
				100000, 
				0, 
				"s"
			], 
			"weaponDamage": [
				8000, 
				300, 
				"%"
			], 
			"value": [
				2500, 
				0, 
				"%"
			], 
			"mana": [
				200000, 
				0, 
				"n"
			]
		}, 
		"wt": [
			"bow"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_quarry_haste", 
			"sp_r_quarry_deadly", 
			"sp_r_quarry_ruin"
		]
	}, 
	"a_hemo": {
		"cls": "assassin", 
		"fam": "assassin", 
		"kind": "strong", 
		"lvl": 20, 
		"tags": [
			"strong", 
			"finisher", 
			"bleed", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "S_Sword21", 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 250, 
		"name": "Hemorrhage", 
		"cast": 12, 
		"desc": "Finisher. Open the wound for {weaponDamage} weapon damage, {bonus} more per Combo point spent, then the target's Bleeding bursts at once for {burst} of all the damage it had left. Dagger only.", 
		"hits": [
			{
				"a": "t", 
				"pm": 1000, 
				"lv": 38, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			2500, 
			1
		], 
		"rules": [
			{
				"on": "cast", 
				"sel": "ab:a_hemo", 
				"do": [
					[
						"dot_burst", 
						"$burst", 
						"bleed", 
						"eat"
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				10000, 
				380, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			], 
			"burst": [
				18000, 
				0, 
				"%"
			]
		}, 
		"wt": [
			"dagger"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"spend", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_hemo_ruin", 
			"sp_a_hemo_deadly", 
			"sp_a_hemo_thrift"
		]
	}, 
	"a_dance": {
		"cls": "assassin", 
		"fam": "assassin", 
		"kind": "special", 
		"lvl": 16, 
		"tags": [
			"special", 
			"physical", 
			"duration", 
			"melee"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Magic08", 
		"gain": 0, 
		"cost": 0, 
		"cd": 15000, 
		"stand": 0, 
		"name": "Blade Dance", 
		"cast": 15, 
		"desc": "Dance with the blade for {duration}: every Strike also cuts another enemy for {damage} weapon damage and grants 1 more Combo. Sword only.", 
		"buffs": [
			"dance"
		], 
		"rules": [
			{
				"on": "cast", 
				"sel": "kind:basic", 
				"if": [
					"h:buff:dance"
				], 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"other"
					], 
					[
						"buff", 
						"combo", 
						1
					]
				]
			}
		], 
		"tok": {
			"duration": [
				60000, 
				0, 
				"s"
			], 
			"damage": [
				12000, 
				450, 
				"%"
			]
		}, 
		"wt": [
			"sword"
		], 
		"ft": [
			"buff", 
			"damage", 
			"duration", 
			"physical", 
			"special"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_dance_lasting", 
			"sp_a_dance_haste", 
			"sp_a_dance_renewal"
		]
	}, 
	"mk_rising": {
		"cls": "monk", 
		"fam": "monk", 
		"kind": "basic", 
		"lvl": 16, 
		"tags": [
			"basic", 
			"physical", 
			"earth", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "W_Fist002", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Rising Fist", 
		"cast": 10, 
		"desc": "A quick punch for {weaponDamage} weapon damage that makes the target tremble and builds Momentum: {speed} Attack Speed per stack, up to 6. At full Momentum every punch also bursts for {burst} around the target. Knuckles only.", 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 28, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			[
				"momentum", 
				1
			]
		], 
		"rules": [
			{
				"on": "cast", 
				"sel": "ab:mk_rising", 
				"if": [
					"h:stacks:momentum:6"
				], 
				"do": [
					[
						"dmg", 
						"$burst", 
						"physical", 
						"splash", 
						25
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				280, 
				"%"
			], 
			"speed": [
				500, 
				0, 
				"%"
			], 
			"burst": [
				4500, 
				170, 
				"%"
			]
		}, 
		"wt": [
			"knuckle"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_mk_rising_twin", 
			"sp_mk_rising_deadly", 
			"sp_mk_rising_ruin"
		]
	}, 
	"mk_pendulum": {
		"cls": "monk", 
		"fam": "monk", 
		"kind": "strong", 
		"lvl": 20, 
		"tags": [
			"strong", 
			"quake", 
			"physical", 
			"earth", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_Axe03", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 300, 
		"name": "Pendulum", 
		"cast": 10, 
		"nth": 2, 
		"desc": "Swing back and forth. The first swing crushes the target for {weaponDamage} weapon damage and Staggers it. The next sweeps everything within 5 m for {damage2} and leaves two stacks of Trembling. Mace only.", 
		"hits": [
			{
				"a": "t", 
				"pm": 3200, 
				"lv": 115, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "else"
			}, 
			{
				"a": "near", 
				"pm": 2100, 
				"lv": 78, 
				"r": 50, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				32000, 
				1150, 
				"%"
			], 
			"damage2": [
				21000, 
				780, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_pendulum_wide", 
			"sp_mk_pendulum_ruin", 
			"sp_mk_pendulum_thrift"
		]
	}, 
	"m_surge": {
		"cls": "mage", 
		"fam": "mage", 
		"kind": "strong", 
		"lvl": 20, 
		"tags": [
			"strong", 
			"lightning", 
			"aoe", 
			"spell"
		], 
		"type": "lightning", 
		"reach": 80, 
		"icon": "S_Thunder02", 
		"gain": 0, 
		"cost": 20, 
		"cd": 4000, 
		"stand": 250, 
		"name": "Mana Surge", 
		"cast": 80, 
		"drain": [
			3000, 
			400
		], 
		"desc": "Pour your Mana into one blast: {weaponDamage} weapon damage as lightning within 2.5 m. It burns all Mana above {floor} of your Max Mana, and every 1% burned adds {bonus} damage. Staff only.", 
		"hits": [
			{
				"a": "splash", 
				"pm": 1200, 
				"lv": 44, 
				"r": 25, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				12000, 
				440, 
				"%"
			], 
			"floor": [
				3000, 
				0, 
				"%"
			], 
			"bonus": [
				400, 
				0, 
				"%"
			]
		}, 
		"wt": [
			"staff"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_surge_wide", 
			"sp_m_surge_ruin", 
			"sp_m_surge_deadly"
		]
	}, 
	"m_sling": {
		"cls": "mage", 
		"fam": "mage", 
		"kind": "basic", 
		"lvl": 16, 
		"tags": [
			"basic", 
			"lightning", 
			"spell", 
			"projectile"
		], 
		"type": "lightning", 
		"reach": 85, 
		"icon": "S_Thunder05", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Spellsling", 
		"cast": 85, 
		"nth": 4, 
		"desc": "Flick a bolt at the target for {weaponDamage} weapon damage as lightning. Every fourth flick lets loose four bolts at once, each at a random enemy. Wand only.", 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 28, 
				"when": "else"
			}, 
			{
				"a": "rand", 
				"n": 4, 
				"pm": 800, 
				"lv": 28, 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				280, 
				"%"
			]
		}, 
		"wt": [
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"lightning"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_m_sling_twin", 
			"sp_m_sling_deadly", 
			"sp_m_sling_ruin"
		]
	}, 
	"el_release": {
		"cls": "elementalist", 
		"fam": "elementalist", 
		"kind": "strong", 
		"lvl": 20, 
		"tags": [
			"strong", 
			"prism", 
			"spell", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 80, 
		"icon": "S_Thunder06", 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 250, 
		"name": "Elemental Release", 
		"cast": 80, 
		"desc": "Strike the target for {weaponDamage} weapon damage within 2.5 m and every Attunement you hold bursts in its element for {burst} around the target. Staff only.", 
		"hits": [
			{
				"a": "splash", 
				"pm": 1100, 
				"lv": 40, 
				"r": 25
			}
		], 
		"rules": [
			{
				"on": "cast", 
				"sel": "ab:el_release", 
				"if": [
					"h:buff:att_fire"
				], 
				"do": [
					[
						"dmg", 
						"$burst", 
						"fire", 
						"splash", 
						25
					]
				]
			}, 
			{
				"on": "cast", 
				"sel": "ab:el_release", 
				"if": [
					"h:buff:att_cold"
				], 
				"do": [
					[
						"dmg", 
						"$burst", 
						"cold", 
						"splash", 
						25
					]
				]
			}, 
			{
				"on": "cast", 
				"sel": "ab:el_release", 
				"if": [
					"h:buff:att_storm"
				], 
				"do": [
					[
						"dmg", 
						"$burst", 
						"lightning", 
						"splash", 
						25
					]
				]
			}, 
			{
				"on": "cast", 
				"sel": "ab:el_release", 
				"if": [
					"h:buff:att_venom"
				], 
				"do": [
					[
						"dmg", 
						"$burst", 
						"poison", 
						"splash", 
						25
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				11000, 
				400, 
				"%"
			], 
			"burst": [
				9000, 
				330, 
				"%"
			]
		}, 
		"wt": [
			"staff"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"fire", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_el_release_wide", 
			"sp_el_release_ruin", 
			"sp_el_release_thrift"
		]
	}, 
	"el_twin": {
		"cls": "elementalist", 
		"fam": "elementalist", 
		"kind": "basic", 
		"lvl": 16, 
		"tags": [
			"basic", 
			"prism", 
			"spell", 
			"projectile"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "S_Shadow12", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Twin Sparks", 
		"cast": 85, 
		"nth": 2, 
		"desc": "Two sparks at once, each for {weaponDamage} weapon damage: fire at the target and frost at a random enemy, then lightning and poison on the next cast. Each one leaves its element's mark. Wand only.", 
		"hits": [
			{
				"a": "t", 
				"pm": 440, 
				"lv": 16, 
				"type": "fire", 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "else"
			}, 
			{
				"a": "other", 
				"pm": 440, 
				"lv": 16, 
				"type": "cold", 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "else"
			}, 
			{
				"a": "t", 
				"pm": 440, 
				"lv": 16, 
				"type": "lightning", 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}, 
			{
				"a": "other", 
				"pm": 440, 
				"lv": 16, 
				"type": "poison", 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				4400, 
				160, 
				"%"
			]
		}, 
		"wt": [
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_el_twin_twin", 
			"sp_el_twin_deadly", 
			"sp_el_twin_ruin"
		]
	}, 
	"k_guard": {
		"cls": "knight", 
		"fam": "knight", 
		"gain": 0, 
		"cost": 0, 
		"cd": 12000, 
		"stand": 0, 
		"sups": ["sp_k_guard_lasting", "sp_k_guard_haste", "sp_k_guard_renewal"], 
		"kind": "special", 
		"lvl": 14, 
		"tags": [
			"special", 
			"physical", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "n_k_guard", 
		"cast": 15, 
		"name": "Counterguard", 
		"desc": "Raise your guard for {duration}: you take {value} less damage, and every blow against you is answered with a counter for {damage} weapon damage. Each counter grants a stack of Resolve. Sword only.", 
		"buffs": [
			"guard"
		], 
		"rules": [
			{
				"on": "hurt", 
				"if": [
					"h:buff:guard"
				], 
				"do": [
					[
						"counter", 
						"$damage", 
						"physical", 
						"t", 
						0
					], 
					[
						"buff", 
						"resolve", 
						1
					]
				]
			}
		], 
		"tok": {
			"duration": [
				30000, 
				0, 
				"s"
			], 
			"value": [
				2000, 
				0, 
				"%"
			], 
			"damage": [
				10000, 
				400, 
				"%"
			]
		}, 
		"wt": [
			"sword"
		], 
		"ft": [
			"special", 
			"damage", 
			"duration", 
			"physical"
		], 
		"props": [
			"attack", 
			"melee"
		]
	}, 
	"k_windup": {
		"cls": "knight", 
		"fam": "knight", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 450, 
		"sups": ["sp_k_windup_wide", "sp_k_windup_ruin", "sp_k_windup_thrift"], 
		"kind": "strong", 
		"lvl": 20, 
		"tags": [
			"strong", 
			"physical", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 40, 
		"icon": "S_Sword16", 
		"cast": 40, 
		"name": "Wind-Up", 
		"desc": "Every second in a fight builds a stack of Wind-Up (up to 5). At 5 stacks you unleash a colossal swing: {weaponDamage} weapon damage to everything within 4 m, and they are Staggered. Each stack adds {bonus}. Greatsword only.", 
		"hits": [
			{
				"a": "near", 
				"pm": 1800, 
				"lv": 60, 
				"r": 40, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"spend": [
			"windup", 
			4000, 
			5
		], 
		"rules": [
			{
				"on": "sec", 
				"if": [
					"fight"
				], 
				"do": [
					[
						"buff", 
						"windup", 
						1
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				18000, 
				600, 
				"%"
			], 
			"bonus": [
				4000, 
				0, 
				"%"
			]
		}, 
		"wt": [
			"greatsword"
		], 
		"ft": [
			"strong", 
			"damage", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		]
	}, 
	"k_knell": {
		"cls": "knight", 
		"fam": "knight", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"sups": ["sp_k_knell_twin", "sp_k_knell_deadly", "sp_k_knell_ruin"], 
		"kind": "basic", 
		"lvl": 16, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_Light02", 
		"cast": 10, 
		"name": "Death Knell", 
		"desc": "Strike the target for {weaponDamage} weapon damage and ring it like a bell. On the third ring it tolls for {toll} weapon damage to it and everything within 2.8 m, and each of them rings once too. Packed enemies set each other off. Mace only.", 
		"hits": [
			{
				"a": "t", 
				"pm": 1000, 
				"lv": 35, 
				"st": [
					[
						"knell", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				10000, 
				350, 
				"%"
			], 
			"toll": [
				6500, 
				0, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		]
	}, 
	"k_skewer": {
		"cls": "knight", 
		"fam": "knight", 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 350, 
		"sups": ["sp_k_skewer_wide", "sp_k_skewer_deadly", "sp_k_skewer_thrift"], 
		"kind": "strong", 
		"lvl": 28, 
		"tags": [
			"strong", 
			"physical", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 50, 
		"icon": "S_Sword19", 
		"cast": 50, 
		"name": "Skewer", 
		"desc": "Drive the spear through every enemy within 8 m for {weaponDamage} weapon damage and pin them: Impaled. Your next skill yanks every Impaled enemy onto its target and hits each of them for {burst}. Spear only.", 
		"hits": [
			{
				"a": "near", 
				"pm": 1400, 
				"lv": 50, 
				"r": 80, 
				"st": [
					[
						"impale", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"skewer", 
						"$burst", 
						"physical"
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				14000, 
				500, 
				"%"
			], 
			"burst": [
				20000, 
				700, 
				"%"
			]
		}, 
		"wt": [
			"spear"
		], 
		"ft": [
			"strong", 
			"damage", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		]
	}, 
	"k_hew": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_Sword10", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Hew", 
		"desc": "Chop the target for {weaponDamage} weapon damage. Every fourth Hew comes down overhead for {damage2} and leaves the target Bleeding.", 
		"cast": 10, 
		"nth": 4, 
		"hits": [
			{
				"a": "t", 
				"pm": 850, 
				"lv": 30, 
				"when": "else"
			}, 
			{
				"a": "t", 
				"pm": 1900, 
				"lv": 70, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				8500, 
				300, 
				"%"
			], 
			"damage2": [
				19000, 
				700, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_hew_twin", 
			"sp_k_hew_affliction", 
			"sp_k_hew_ruin"
		]
	}, 
	"k_rivet": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_Sword07", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Rivet", 
		"desc": "Drive the edge into a seam of the armor: {weaponDamage} weapon damage and one stack of Sundered.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 700, 
				"lv": 25, 
				"st": [
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				250, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_rivet_affliction", 
			"sp_k_rivet_twin", 
			"sp_k_rivet_deadly"
		]
	}, 
	"k_arc": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"aoe", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_Sword06", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Wide Arc", 
		"desc": "Sweep through every enemy within 3 m for {weaponDamage} weapon damage. Each enemy beyond the first adds {bonus} to the whole sweep (up to five).", 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 500, 
				"lv": 20, 
				"r": 30, 
				"per_t": [
					1200, 
					5
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5000, 
				200, 
				"%"
			], 
			"bonus": [
				1200, 
				0, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_arc_twin", 
			"sp_k_arc_wide", 
			"sp_k_arc_deadly"
		]
	}, 
	"k_kindle": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"fire", 
			"attack", 
			"melee"
		], 
		"type": "fire", 
		"reach": 10, 
		"icon": "S_Sword01", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Kindle", 
		"desc": "A glowing cut for {weaponDamage} weapon damage as fire, with a {chance} chance to set the target Burning. Each Kindle adds a stack of Heat. At 6 stacks your next Power erupts: {eruption} fire damage to everything within 2.5 m of the target.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 30, 
				"st": [
					[
						"burn", 
						3500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			"heat"
		], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"unbuff", 
						"heat"
					], 
					[
						"dmg", 
						"$eruption", 
						"fire", 
						"splash", 
						25
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:stacks:heat:6"
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				300, 
				"%"
			], 
			"eruption": [
				18000, 
				600, 
				"%"
			], 
			"chance": [
				3500, 
				0, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_kindle_twin", 
			"sp_k_kindle_affliction", 
			"sp_k_kindle_deadly"
		]
	}, 
	"k_split": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"physical", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_Sword05", 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 300, 
		"name": "Skullsplitter", 
		"desc": "A two-handed blow for {weaponDamage} weapon damage to the target and every enemy within 1.5 m. Spends all Resolve: each stack adds {bonus} damage.", 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2200, 
				"lv": 80, 
				"r": 15
			}
		], 
		"spend": [
			"resolve", 
			2000, 
			0
		], 
		"tok": {
			"weaponDamage": [
				22000, 
				800, 
				"%"
			], 
			"bonus": [
				2000, 
				0, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_split_wide", 
			"sp_k_split_twin", 
			"sp_k_split_ruin"
		]
	}, 
	"k_tremor": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"aoe", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 35, 
		"icon": "S_Earth04", 
		"gain": 0, 
		"cost": 50, 
		"cd": 0, 
		"stand": 300, 
		"name": "Tremor", 
		"desc": "Slam the ground: {weaponDamage} weapon damage to everything within 3.5 m and they are Staggered. Sundered enemies take {bonus} more.", 
		"cast": 25, 
		"hits": [
			{
				"a": "near", 
				"pm": 1700, 
				"lv": 65, 
				"r": 35, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"vs": [
					[
						"e:st:sunder", 
						4000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				17000, 
				650, 
				"%"
			], 
			"bonus": [
				4000, 
				0, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_tremor_twin", 
			"sp_k_tremor_affliction", 
			"sp_k_tremor_ruin"
		]
	}, 
	"k_tempest": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"aoe", 
			"physical", 
			"channel", 
			"attack", 
			"melee", 
			"duration"
		], 
		"type": "physical", 
		"reach": 35, 
		"icon": "S_Wind01", 
		"gain": 0, 
		"cost": 80, 
		"cd": 0, 
		"stand": 0, 
		"name": "Iron Gyre", 
		"desc": "Spin for {duration}, hitting everything within 4 m for {weaponDamage} weapon damage - faster with every turn. The last turn ends in a slam for {damage2} that Staggers.", 
		"cast": 35, 
		"chan": [
			6000, 
			420
		], 
		"ramp": [
			5, 
			240
		], 
		"keep": true, 
		"move": true, 
		"hits": [
			{
				"a": "near", 
				"pm": 850, 
				"lv": 40, 
				"r": 40
			}
		], 
		"end": [
			{
				"a": "near", 
				"pm": 2400, 
				"lv": 100, 
				"r": 45, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8500, 
				400, 
				"%"
			], 
			"damage2": [
				24000, 
				1000, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"chan", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"duration", 
			"channel"
		], 
		"sups": [
			"sp_k_tempest_long_chan", 
			"sp_k_tempest_wide", 
			"sp_k_tempest_ruin"
		]
	}, 
	"k_oath": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"fire", 
			"aoe", 
			"attack"
		], 
		"type": "fire", 
		"reach": 70, 
		"icon": "S_Fire07", 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 350, 
		"name": "Oathfire", 
		"desc": "Pour everything into a wave of flame: {weaponDamage} weapon damage as fire to every enemy within 7 m. It spends all your Fury - each point beyond the cost adds {bonus} damage.", 
		"cast": 50, 
		"dump": 120, 
		"hits": [
			{
				"a": "all", 
				"pm": 1500, 
				"lv": 60
			}
		], 
		"tok": {
			"weaponDamage": [
				15000, 
				600, 
				"%"
			], 
			"bonus": [
				120, 
				0, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"strong"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_k_oath_wide", 
			"sp_k_oath_twin", 
			"sp_k_oath_thrift"
		]
	}, 
	"k_banner": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"shout", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Buff09", 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"name": "War Banner", 
		"desc": "Plant your banner for {duration}: Attack Speed increased by {attackSpeed} and you heal {heal} of Max HP every second.", 
		"cast": 60, 
		"buffs": [
			"banner"
		], 
		"tok": {
			"duration": [
				100000, 
				0, 
				"s"
			], 
			"attackSpeed": [
				2000, 
				100, 
				"%"
			], 
			"heal": [
				150, 
				5, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"buff", 
			"cd", 
			"physical", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_k_banner_lasting", 
			"sp_k_banner_renewal", 
			"sp_k_banner_haste"
		]
	}, 
	"k_aegis": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 10, 
		"tags": [
			"special", 
			"guard", 
			"fire", 
			"duration"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "S_Holy09", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Aegis", 
		"desc": "Raise a barrier that absorbs {shield} of Max HP for {duration}. When it breaks or fades it detonates in flame: {damage} weapon damage as fire to everything within 3 m, and they are Burning.", 
		"cast": 25, 
		"buffs": [
			"aegis"
		], 
		"tok": {
			"shield": [
				3500, 
				120, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			], 
			"damage": [
				20000, 
				800, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"buff", 
			"cd", 
			"fire", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_k_aegis_lasting", 
			"sp_k_aegis_fortify", 
			"sp_k_aegis_renewal"
		]
	}, 
	"k_leash": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"physical", 
			"attack", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 80, 
		"icon": "S_Light04", 
		"gain": 0, 
		"cost": 0, 
		"cd": 12000, 
		"stand": 0, 
		"name": "Reeling Chain", 
		"desc": "Hurl a barbed chain through every enemy within 8 m and wrench them to you: {weaponDamage} weapon damage, Shackled, Vulnerable and Bleeding.", 
		"cast": 80, 
		"pull": true, 
		"hits": [
			{
				"a": "all", 
				"pm": 700, 
				"lv": 20, 
				"st": [
					[
						"shackle", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"vulnerable", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				200, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_k_leash_twin", 
			"sp_k_leash_wide", 
			"sp_k_leash_haste"
		]
	}, 
	"k_leap": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"aoe", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 90, 
		"icon": "S_Earth05", 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 400, 
		"name": "Skyfall", 
		"desc": "Leap onto the farthest enemy within 9 m, sweeping everything in your path along, and crash down: {weaponDamage} weapon damage to everything within 3.5 m and they are Stunned.", 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "near", 
				"pm": 3000, 
				"lv": 120, 
				"r": 35, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				30000, 
				1200, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_leap_twin", 
			"sp_k_leap_affliction", 
			"sp_k_leap_deadly"
		]
	}, 
	"k_stand": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"guard", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Buff14", 
		"gain": 0, 
		"cost": 0, 
		"cd": 45000, 
		"stand": 0, 
		"name": "Last Stand", 
		"desc": "Used below 45% Life. For {duration} your Life cannot fall below 1 and you take {value} less damage. When it ends you heal {heal} of Max HP.", 
		"cast": 990, 
		"hp_below": 45, 
		"buffs": [
			"last_stand"
		], 
		"tok": {
			"duration": [
				50000, 
				1000, 
				"s"
			], 
			"value": [
				2000, 
				0, 
				"%"
			], 
			"heal": [
				1500, 
				50, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"buff", 
			"cd", 
			"physical", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_k_stand_lasting", 
			"sp_k_stand_haste", 
			"sp_k_stand_renewal"
		]
	}, 
	"k_exec": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 20, 
		"icon": "S_Shadow13", 
		"gain": 0, 
		"cost": 0, 
		"cd": 14000, 
		"stand": 350, 
		"name": "Headsman", 
		"desc": "Pick out the weakest enemy within reach: {weaponDamage} weapon damage, {bonus} more if it is below 30% Life. If it dies, {refund} of the cooldown is returned.", 
		"cast": 20, 
		"aim": "low", 
		"kill_cd": 6000, 
		"hits": [
			{
				"a": "t", 
				"pm": 3400, 
				"lv": 120, 
				"vs": [
					[
						"e:hp<:30", 
						15000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				34000, 
				1200, 
				"%"
			], 
			"bonus": [
				15000, 
				0, 
				"%"
			], 
			"refund": [
				6000, 
				0, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_exec_twin", 
			"sp_k_exec_deadly", 
			"sp_k_exec_haste"
		]
	}, 
	"k_squire": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 5, 
		"tags": [
			"strong", 
			"summon", 
			"physical"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Buff03", 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"name": "Spectral Squire", 
		"desc": "A spectral squire appears, charges your target and strikes it for {weaponDamage} weapon damage - and {areaDamage} to enemies around it. Then it fades.", 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2400, 
				"lv": 80
			}, 
			{
				"a": "others", 
				"pm": 800, 
				"lv": 25, 
				"r": 15
			}
		], 
		"tok": {
			"weaponDamage": [
				24000, 
				800, 
				"%"
			], 
			"areaDamage": [
				8000, 
				250, 
				"%"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_k_squire_pack", 
			"sp_k_squire_horde", 
			"sp_k_squire_thrift"
		], 
		"flash": true
	}, 
	"k_legion": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 24, 
		"tags": [
			"special", 
			"summon", 
			"physical", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Sword09", 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"name": "Phantom Legion", 
		"desc": "A legion of phantom blades fights beside you for {duration}. Every 1.2 seconds three of them strike random enemies for {weaponDamage} weapon damage each.", 
		"cast": 990, 
		"summon": [
			10000, 
			1200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 400, 
				"lv": 14, 
				"n": 3
			}
		], 
		"tok": {
			"weaponDamage": [
				4000, 
				140, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}, 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_k_legion_feral", 
			"sp_k_legion_enduring", 
			"sp_k_legion_haste"
		]
	}, 
	"r_quick": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"projectile"
		], 
		"type": "physical", 
		"reach": 100, 
		"icon": "n_r_quick", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Quickshot", 
		"desc": "Loose an arrow for {weaponDamage} weapon damage. {chance} chance to Mark the target.", 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 900, 
				"lv": 30, 
				"st": [
					[
						"mark", 
						3000, 
						100, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9000, 
				300, 
				"%"
			], 
			"chance": [
				3000, 
				100, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_quick_twin", 
			"sp_r_quick_affliction", 
			"sp_r_quick_ruin"
		]
	}, 
	"r_split": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 5, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"projectile", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 100, 
		"icon": "S_Bow01", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Splinter Shot", 
		"desc": "The arrow hits for {weaponDamage} weapon damage, splinters, and leaps to up to two more enemies - each leap hits for 60% of the last.", 
		"cast": 100, 
		"hits": [
			{
				"a": "chain", 
				"pm": 700, 
				"lv": 25, 
				"r": 30, 
				"n": 3, 
				"fall": 60
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				250, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"basic", 
			"chain", 
			"damage", 
			"gain", 
			"hits", 
			"physical"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_split_arc", 
			"sp_r_split_twin", 
			"sp_r_split_deadly"
		]
	}, 
	"r_thorn": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"poison", 
			"attack", 
			"projectile"
		], 
		"type": "poison", 
		"reach": 100, 
		"icon": "S_Bow12", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Thornhead", 
		"desc": "A barbed arrow for {weaponDamage} weapon damage as poison that leaves two stacks of Poison.", 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 1000, 
				"lv": 35, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				10000, 
				350, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"poison", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_thorn_affliction", 
			"sp_r_thorn_twin", 
			"sp_r_thorn_ruin"
		]
	}, 
	"r_gale": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"aoe", 
			"physical", 
			"attack", 
			"projectile"
		], 
		"type": "physical", 
		"reach": 100, 
		"icon": "S_Bow05", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Gale Arrow", 
		"desc": "A shot that tears through every enemy in its path for {weaponDamage} weapon damage and shoves them back. Enemies farther than 6 m take {bonus} more.", 
		"cast": 100, 
		"knock": [
			60, 
			2
		], 
		"hits": [
			{
				"a": "all", 
				"pm": 550, 
				"lv": 20, 
				"vs": [
					[
						"e:far", 
						2500
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5500, 
				200, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"knock", 
			"physical"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_gale_twin", 
			"sp_r_gale_wide", 
			"sp_r_gale_ruin"
		]
	}, 
	"r_dead": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"physical", 
			"attack", 
			"projectile"
		], 
		"type": "physical", 
		"reach": 110, 
		"icon": "S_r_deadeye", 
		"gain": 0, 
		"cost": 50, 
		"cd": 500, 
		"stand": 400, 
		"name": "Deadeye", 
		"desc": "Take aim and release: {weaponDamage} weapon damage. Consumes the target's Marks - each adds {bonus} damage.", 
		"cast": 110, 
		"hits": [
			{
				"a": "t", 
				"pm": 3200, 
				"lv": 100, 
				"eat": [
					"mark", 
					3500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				32000, 
				1000, 
				"%"
			], 
			"bonus": [
				3500, 
				0, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"cd", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"physical", 
			"strong"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_dead_twin", 
			"sp_r_dead_devour", 
			"sp_r_dead_deadly"
		]
	}, 
	"r_keg": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"fire", 
			"aoe", 
			"attack", 
			"projectile", 
			"duration"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "n_r_keg", 
		"gain": 0, 
		"cost": 60, 
		"cd": 1000, 
		"stand": 0, 
		"name": "Powder Keg", 
		"desc": "Lob a keg at the target. After {delay} it blows: {weaponDamage} weapon damage as fire to everything within 3 m, and it all burns.", 
		"cast": 100, 
		"zone": [
			1200, 
			1200
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 2400, 
				"lv": 80, 
				"r": 30, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				24000, 
				800, 
				"%"
			], 
			"delay": [
				12000, 
				0, 
				"s"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_r_keg_second_field", 
			"sp_r_keg_linger", 
			"sp_r_keg_haste"
		]
	}, 
	"r_hail": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"physical", 
			"attack", 
			"projectile"
		], 
		"type": "physical", 
		"reach": 100, 
		"icon": "S_Bow04", 
		"gain": 0, 
		"cost": 70, 
		"cd": 1000, 
		"stand": 0, 
		"name": "Eightfold Volley", 
		"desc": "Eight arrows in a breath, each at a random enemy for {weaponDamage} weapon damage. Every arrow that finds a Marked enemy returns {focus} Focus.", 
		"cast": 100, 
		"hits": [
			{
				"a": "rand", 
				"pm": 620, 
				"lv": 21, 
				"n": 8, 
				"mana": [
					3, 
					"e:st:mark"
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6200, 
				210, 
				"%"
			], 
			"focus": [
				30000, 
				0, 
				"n"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"cd", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"strong"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_hail_twin", 
			"sp_r_hail_thrift", 
			"sp_r_hail_ruin"
		]
	}, 
	"r_sting": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"poison", 
			"attack", 
			"projectile"
		], 
		"type": "poison", 
		"reach": 100, 
		"icon": "S_Poison08", 
		"gain": 0, 
		"cost": 65, 
		"cd": 750, 
		"stand": 0, 
		"name": "Serpent's Kiss", 
		"desc": "A bolt for {weaponDamage} weapon damage as poison that makes the venom strike at once: the target's Poison is used up, and everything it still had to deal lands immediately, {bonus} stronger. Then the bolt leaves three fresh stacks.", 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 3000, 
				"lv": 95, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						3, 
						""
					]
				], 
				"burst": [
					"poison", 
					16000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				30000, 
				950, 
				"%"
			], 
			"bonus": [
				6000, 
				0, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"burst", 
			"cd", 
			"cost", 
			"damage", 
			"hits", 
			"poison", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_sting_affliction", 
			"sp_r_sting_twin", 
			"sp_r_sting_deadly"
		]
	}, 
	"r_snare": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"trap", 
			"attack", 
			"projectile", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 120, 
		"icon": "S_Poison04", 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"name": "Snare", 
		"desc": "Throw a venom-coated trap at the target: {weaponDamage} weapon damage to everything within 2.5 m; they are Snared, Poisoned and gain two Marks.", 
		"cast": 120, 
		"hits": [
			{
				"a": "splash", 
				"pm": 600, 
				"lv": 15, 
				"r": 25, 
				"st": [
					[
						"snare", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"mark", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6000, 
				150, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_snare_affliction", 
			"sp_r_snare_twin", 
			"sp_r_snare_deadly"
		]
	}, 
	"r_hawk": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 10, 
		"tags": [
			"special", 
			"summon", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "I_Feather01", 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"name": "Skyhunter", 
		"desc": "Call your sky hunter, a great dusk bat, for {duration}. It dives at a random enemy every 1.4 seconds for {weaponDamage} weapon damage and Marks it.", 
		"cast": 990, 
		"summon": [
			12000, 
			1400
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 700, 
				"lv": 25, 
				"st": [
					[
						"mark", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				250, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_r_hawk_pack", 
			"sp_r_hawk_enduring", 
			"sp_r_hawk_deadly"
		]
	}, 
	"r_flip": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "n_r_flip", 
		"gain": 0, 
		"cost": 0, 
		"cd": 14000, 
		"stand": 0, 
		"name": "Backflip", 
		"desc": "Used when an enemy comes within 3 m. Vault 4 m back and gain Vantage for {duration}: Attack Speed increased by {attackSpeed}, Critical Hit Chance by {critChance}.", 
		"cast": 30, 
		"back": 40, 
		"buffs": [
			"vantage"
		], 
		"tok": {
			"duration": [
				50000, 
				0, 
				"s"
			], 
			"attackSpeed": [
				2500, 
				100, 
				"%"
			], 
			"critChance": [
				1000, 
				0, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"buff", 
			"cd", 
			"physical", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_r_flip_lasting", 
			"sp_r_flip_haste", 
			"sp_r_flip_renewal"
		]
	}, 
	"r_rain": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"poison", 
			"aoe", 
			"trap", 
			"attack", 
			"projectile", 
			"duration"
		], 
		"type": "poison", 
		"reach": 115, 
		"icon": "S_Poison07", 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"name": "Thornfall", 
		"desc": "Barbs rain on the target area for {duration}: every half second {weaponDamage} weapon damage as poison within 3 m, and everything there is Poisoned.", 
		"cast": 115, 
		"zone": [
			5000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 700, 
				"lv": 22, 
				"r": 30, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				220, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_r_rain_second_field", 
			"sp_r_rain_linger", 
			"sp_r_rain_deadly"
		]
	}, 
	"r_decoy": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"trap", 
			"duration"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "S_Buff06", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Decoy", 
		"desc": "Set up a straw decoy for {duration}. Enemies waste their blows on it: you take {value} less damage. When it falls it blows up for {damage} weapon damage as fire within 3 m.", 
		"cast": 60, 
		"buffs": [
			"decoy"
		], 
		"tok": {
			"duration": [
				50000, 
				0, 
				"s"
			], 
			"value": [
				5000, 
				0, 
				"%"
			], 
			"damage": [
				20000, 
				700, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"buff", 
			"cd", 
			"fire", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_r_decoy_lasting", 
			"sp_r_decoy_renewal", 
			"sp_r_decoy_haste"
		]
	}, 
	"r_kill": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"aoe", 
			"physical", 
			"attack", 
			"projectile"
		], 
		"type": "physical", 
		"reach": 120, 
		"icon": "S_Bow13", 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"name": "Killzone", 
		"desc": "Call the shot: every enemy within 12 m takes {weaponDamage} weapon damage, gains three Marks and is Dazed.", 
		"cast": 120, 
		"hits": [
			{
				"a": "all", 
				"pm": 1000, 
				"lv": 30, 
				"st": [
					[
						"mark", 
						10000, 
						0, 
						3, 
						""
					], 
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				10000, 
				300, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_kill_affliction", 
			"sp_r_kill_twin", 
			"sp_r_kill_deadly"
		]
	}, 
	"r_ballista": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 5, 
		"tags": [
			"strong", 
			"summon", 
			"physical", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Bow02", 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"name": "Ballista", 
		"desc": "A ballista rolls out beside you and fires one heavy bolt: {weaponDamage} weapon damage to your target and {areaDamage} to enemies behind it. Then it is gone.", 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2800, 
				"lv": 95
			}, 
			{
				"a": "others", 
				"pm": 600, 
				"lv": 20, 
				"r": 20
			}
		], 
		"tok": {
			"weaponDamage": [
				28000, 
				950, 
				"%"
			], 
			"areaDamage": [
				6000, 
				200, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"strong", 
			"summon"
		], 
		"props": [
			"aoe", 
			"summon"
		], 
		"sups": [
			"sp_r_ballista_pack", 
			"sp_r_ballista_feral", 
			"sp_r_ballista_thrift"
		], 
		"flash": true
	}, 
	"r_bear": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 24, 
		"tags": [
			"special", 
			"summon", 
			"physical", 
			"aoe", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "I_Fang", 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"name": "Treant Guardian", 
		"desc": "An ancient treant walks beside you for {duration}. Every 2 seconds it smashes your target and everything within 2 m for {weaponDamage} weapon damage, with a {chance} chance to Stun.", 
		"cast": 990, 
		"summon": [
			15000, 
			2000
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 1300, 
				"lv": 45, 
				"r": 20, 
				"st": [
					[
						"stun", 
						2500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				13000, 
				450, 
				"%"
			], 
			"duration": [
				150000, 
				0, 
				"s"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}, 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"aoe", 
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_r_bear_enduring", 
			"sp_r_bear_pack", 
			"sp_r_bear_deadly"
		]
	}, 
	"m_cinder": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"fire", 
			"spell", 
			"projectile"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "S_Fire01", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Cinder", 
		"desc": "Flick a cinder at the target for {weaponDamage} weapon damage as fire. {chance} chance to set it Burning.", 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 27, 
				"st": [
					[
						"burn", 
						4000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				270, 
				"%"
			], 
			"chance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_m_cinder_affliction", 
			"sp_m_cinder_twin", 
			"sp_m_cinder_ruin"
		]
	}, 
	"m_rime": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"cold", 
			"spell", 
			"projectile"
		], 
		"type": "cold", 
		"reach": 85, 
		"icon": "S_Ice03", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Rimeshard", 
		"desc": "A shard of rime for {weaponDamage} weapon damage as cold. {chance} chance to leave the target Chilled.", 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 850, 
				"lv": 30, 
				"st": [
					[
						"chill", 
						5000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8500, 
				300, 
				"%"
			], 
			"chance": [
				5000, 
				0, 
				"%"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_m_rime_affliction", 
			"sp_m_rime_twin", 
			"sp_m_rime_deadly"
		]
	}, 
	"m_arc": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"lightning", 
			"spell", 
			"projectile", 
			"aoe"
		], 
		"type": "lightning", 
		"reach": 80, 
		"icon": "S_Thunder01", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Arc", 
		"desc": "Lightning strikes the target for {weaponDamage} weapon damage and arcs to up to two more enemies - each arc at 70% of the last. Everything it touches is Charged.", 
		"cast": 80, 
		"hits": [
			{
				"a": "chain", 
				"pm": 650, 
				"lv": 22, 
				"r": 35, 
				"n": 3, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"fall": 70
			}
		], 
		"tok": {
			"weaponDamage": [
				6500, 
				220, 
				"%"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"basic", 
			"chain", 
			"damage", 
			"gain", 
			"hits", 
			"lightning", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_m_arc_arc", 
			"sp_m_arc_affliction", 
			"sp_m_arc_ruin"
		]
	}, 
	"m_prism": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"fire", 
			"cold", 
			"lightning", 
			"spell", 
			"projectile"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "S_Light01", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Prism Bolt", 
		"desc": "A bolt for {weaponDamage} weapon damage that turns with every cast: fire, then cold, then lightning - and leaves that element's mark (Burning, Chilled, Charged).", 
		"cast": 85, 
		"cycle": [
			"fire", 
			"cold", 
			"lightning"
		], 
		"hits": [
			{
				"a": "t", 
				"pm": 950, 
				"lv": 32, 
				"st_type": {
					"fire": "burn", 
					"cold": "chill", 
					"lightning": "static"
				}
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				320, 
				"%"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_m_prism_twin", 
			"sp_m_prism_surge", 
			"sp_m_prism_deadly"
		]
	}, 
	"m_pyre": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"fire", 
			"aoe", 
			"spell"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "S_Fire04", 
		"gain": 0, 
		"cost": 70, 
		"cd": 1500, 
		"stand": 300, 
		"name": "Pyre", 
		"desc": "A pillar of fire under the target: {weaponDamage} weapon damage as fire within 2.5 m, and everything it touches is Burning.", 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2500, 
				"lv": 84, 
				"r": 25, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				25000, 
				837, 
				"%"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_pyre_affliction", 
			"sp_m_pyre_wide", 
			"sp_m_pyre_deadly"
		]
	}, 
	"m_lance": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"cold", 
			"spell", 
			"aoe"
		], 
		"type": "cold", 
		"reach": 100, 
		"icon": "S_Ice09", 
		"gain": 0, 
		"cost": 55, 
		"cd": 1000, 
		"stand": 300, 
		"name": "Glacier Lance", 
		"desc": "A lance of ice through every enemy in a line for {weaponDamage} weapon damage as cold. It Chills - and enemies that were already Chilled are Frozen.", 
		"cast": 100, 
		"hits": [
			{
				"a": "all", 
				"pm": 2000, 
				"lv": 67, 
				"st": [
					[
						"frozen", 
						10000, 
						0, 
						1, 
						"e:st:chill"
					], 
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				20000, 
				670, 
				"%"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_lance_affliction", 
			"sp_m_lance_twin", 
			"sp_m_lance_haste"
		]
	}, 
	"m_clap": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"lightning", 
			"aoe", 
			"spell"
		], 
		"type": "lightning", 
		"reach": 80, 
		"icon": "S_Thunder03", 
		"gain": 0, 
		"cost": 50, 
		"cd": 0, 
		"stand": 250, 
		"name": "Stormbreak", 
		"desc": "Thunder breaks over the target: {weaponDamage} weapon damage as lightning within 3 m. Everything is Charged, with a {chance} chance to be Staggered.", 
		"cast": 80, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2100, 
				"lv": 77, 
				"r": 30, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"stagger", 
						2500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				21000, 
				770, 
				"%"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_clap_wide", 
			"sp_m_clap_affliction", 
			"sp_m_clap_thrift"
		]
	}, 
	"m_conv": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"fire", 
			"cold", 
			"lightning", 
			"channel", 
			"spell", 
			"aoe", 
			"duration"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "S_Magic02", 
		"gain": 0, 
		"cost": 70, 
		"cd": 3000, 
		"stand": 0, 
		"name": "Convergence", 
		"desc": "Channel a beam for {duration} that turns with every pulse - fire, cold, lightning - hitting every enemy in its line for {weaponDamage} weapon damage and leaving that element's mark.", 
		"cast": 100, 
		"chan": [
			2400, 
			300
		], 
		"cycle": [
			"fire", 
			"cold", 
			"lightning"
		], 
		"hits": [
			{
				"a": "all", 
				"pm": 420, 
				"lv": 14, 
				"st_type": {
					"fire": "burn", 
					"cold": "chill", 
					"lightning": "static"
				}
			}
		], 
		"tok": {
			"weaponDamage": [
				4200, 
				140, 
				"%"
			], 
			"duration": [
				24000, 
				0, 
				"s"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"chan", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe", 
			"duration", 
			"channel"
		], 
		"sups": [
			"sp_m_conv_long_chan", 
			"sp_m_conv_wide", 
			"sp_m_conv_haste"
		]
	}, 
	"m_ring": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"cold", 
			"aoe", 
			"spell", 
			"duration"
		], 
		"type": "cold", 
		"reach": 100, 
		"icon": "S_Ice02", 
		"gain": 0, 
		"cost": 0, 
		"cd": 22000, 
		"stand": 0, 
		"name": "Rime Field", 
		"desc": "Frost creeps over the ground at the target for {duration}: every half second {weaponDamage} weapon damage as cold within 3.5 m and Chilled. When the field closes, everything still inside takes {damage2} and is Frozen.", 
		"cast": 100, 
		"zone": [
			4000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 250, 
				"lv": 8, 
				"r": 35, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"zend": [
			{
				"a": "splash", 
				"pm": 600, 
				"lv": 20, 
				"r": 35, 
				"st": [
					[
						"frozen", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				2500, 
				80, 
				"%"
			], 
			"damage2": [
				6000, 
				200, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"spell", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_m_ring_linger", 
			"sp_m_ring_second_field", 
			"sp_m_ring_haste"
		]
	}, 
	"m_storm": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 10, 
		"tags": [
			"special", 
			"lightning", 
			"summon", 
			"duration"
		], 
		"type": "lightning", 
		"reach": 990, 
		"icon": "S_Water01", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Stormcell", 
		"desc": "A thundercloud follows you for {duration}. Every second it strikes a random enemy for {weaponDamage} weapon damage as lightning and leaves it Charged.", 
		"cast": 990, 
		"summon": [
			10000, 
			1000
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 500, 
				"lv": 18, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5000, 
				180, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"lightning", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_m_storm_feral", 
			"sp_m_storm_pack", 
			"sp_m_storm_deadly"
		]
	}, 
	"m_blink": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"lightning", 
			"aoe", 
			"spell", 
			"duration"
		], 
		"type": "lightning", 
		"reach": 30, 
		"icon": "S_Magic05", 
		"gain": 0, 
		"cost": 0, 
		"cd": 16000, 
		"stand": 0, 
		"name": "Blink", 
		"desc": "Used when an enemy comes within 2.5 m. The spot you leave discharges for {weaponDamage} weapon damage as lightning within 3 m; you reappear 5 m back and nothing can hurt you for 1.5 seconds.", 
		"cast": 25, 
		"back": 50, 
		"buffs": [
			"phase"
		], 
		"hits": [
			{
				"a": "near", 
				"pm": 1600, 
				"lv": 50, 
				"r": 30
			}
		], 
		"tok": {
			"weaponDamage": [
				16000, 
				500, 
				"%"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"buff", 
			"cd", 
			"damage", 
			"hits", 
			"lightning", 
			"special"
		], 
		"props": [
			"spell", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_m_blink_wide", 
			"sp_m_blink_twin", 
			"sp_m_blink_ruin"
		]
	}, 
	"m_meteor": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"fire", 
			"aoe", 
			"spell", 
			"duration"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "S_Fire05", 
		"gain": 0, 
		"cost": 0, 
		"cd": 22000, 
		"stand": 0, 
		"name": "Skybreaker", 
		"desc": "Call a burning rock from the sky. After {delay} it lands on the target: {weaponDamage} weapon damage as fire within 3.5 m, and everything burns.", 
		"cast": 100, 
		"zone": [
			1400, 
			1400
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 4200, 
				"lv": 120, 
				"r": 35, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				42000, 
				1200, 
				"%"
			], 
			"delay": [
				14000, 
				0, 
				"s"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"spell", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_m_meteor_second_field", 
			"sp_m_meteor_linger", 
			"sp_m_meteor_deadly"
		]
	}, 
	"m_ward": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"arcane", 
			"guard", 
			"duration"
		], 
		"type": "arcane", 
		"reach": 990, 
		"icon": "S_Magic04", 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"name": "Spellward", 
		"desc": "Used below 75% Life. A barrier absorbs {shield} of Max HP for {duration}; while it holds you regain {mana} Mana every second.", 
		"cast": 990, 
		"hp_below": 75, 
		"buffs": [
			"spellward"
		], 
		"tok": {
			"shield": [
				3000, 
				120, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			], 
			"mana": [
				60000, 
				0, 
				"n"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"arcane", 
			"buff", 
			"cd", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_m_ward_lasting", 
			"sp_m_ward_fortify", 
			"sp_m_ward_renewal"
		]
	}, 
	"m_cata": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"fire", 
			"cold", 
			"lightning", 
			"aoe", 
			"spell"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "S_Fire08", 
		"gain": 0, 
		"cost": 0, 
		"cd": 34000, 
		"stand": 500, 
		"name": "Trinity Tide", 
		"desc": "Three waves roll over every enemy within 10 m - fire, then cold, then lightning - each for {weaponDamage} weapon damage, each leaving its mark and setting off the one before.", 
		"cast": 100, 
		"hits": [
			{
				"a": "all", 
				"pm": 1100, 
				"lv": 35, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "fire"
			}, 
			{
				"a": "all", 
				"pm": 1100, 
				"lv": 35, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "cold"
			}, 
			{
				"a": "all", 
				"pm": 1100, 
				"lv": 35, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "lightning"
			}
		], 
		"tok": {
			"weaponDamage": [
				11000, 
				350, 
				"%"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"status"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_cata_affliction", 
			"sp_m_cata_wide", 
			"sp_m_cata_deadly"
		]
	}, 
	"m_imps": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 5, 
		"tags": [
			"strong", 
			"summon", 
			"fire"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "S_Fire03", 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 0, 
		"name": "Ember Imp", 
		"desc": "An ember imp leaps out, flies at your target and bursts: {weaponDamage} weapon damage to it and every enemy within 2.5 m.", 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2300, 
				"lv": 80, 
				"r": 25, 
				"st": [
					[
						"burn", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				23000, 
				800, 
				"%"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_m_imps_pack", 
			"sp_m_imps_horde", 
			"sp_m_imps_deadly"
		], 
		"flash": true
	}, 
	"m_colossus": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 26, 
		"tags": [
			"special", 
			"summon", 
			"fire", 
			"aoe", 
			"duration"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "S_Fire06", 
		"gain": 0, 
		"cost": 0, 
		"cd": 32000, 
		"stand": 0, 
		"name": "Ember Colossus", 
		"desc": "Raise a colossus of living stone and flame for {duration}. Every 1.8 seconds it slams your target and everything within 2.5 m for {weaponDamage} weapon damage as fire and sets them Burning.", 
		"cast": 990, 
		"summon": [
			15000, 
			1800
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 1100, 
				"lv": 40, 
				"r": 25, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				11000, 
				400, 
				"%"
			], 
			"duration": [
				150000, 
				0, 
				"s"
			]
		}, 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"aoe", 
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_m_colossus_enduring", 
			"sp_m_colossus_pack", 
			"sp_m_colossus_haste"
		]
	}, 
	"a_fang": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"physical", 
			"bleed", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "S_Dagger04", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Twin Fang", 
		"desc": "Two quick cuts for {weaponDamage} weapon damage each, each with a {chance} chance to open a Bleeding wound. Grants 1 Combo.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 450, 
				"lv": 15, 
				"n": 2, 
				"st": [
					[
						"bleed", 
						2000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				4500, 
				150, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_fang_twin", 
			"sp_a_fang_affliction", 
			"sp_a_fang_ruin"
		]
	}, 
	"a_open": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "S_Dagger02", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Opener", 
		"desc": "A thrust for {weaponDamage} weapon damage - {bonus} more against enemies above 80% Life. Grants 1 Combo.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 28, 
				"vs": [
					[
						"e:hp>:80", 
						8000
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				280, 
				"%"
			], 
			"bonus": [
				8000, 
				0, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"physical"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_open_twin", 
			"sp_a_open_lasting", 
			"sp_a_open_deadly"
		]
	}, 
	"a_venom": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"poison", 
			"attack", 
			"melee"
		], 
		"type": "poison", 
		"reach": 12, 
		"icon": "S_Poison02", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Venom Fang", 
		"desc": "A coated blade for {weaponDamage} weapon damage as poison that leaves one stack of Poison. Grants 1 Combo - 2 on a critical hit.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 600, 
				"lv": 20, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"gen": [
					"combo", 
					1, 
					"crit"
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				6000, 
				200, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"poison", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_venom_affliction", 
			"sp_a_venom_twin", 
			"sp_a_venom_ruin"
		]
	}, 
	"a_flurry": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"aoe", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 40, 
		"icon": "S_Shadow08", 
		"gain": 5, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Shade Flurry", 
		"desc": "Three cuts out of the dark, each at a random enemy within 4 m for {weaponDamage} weapon damage. Grants 1 Combo.", 
		"cast": 15, 
		"hits": [
			{
				"a": "rand", 
				"pm": 420, 
				"lv": 14, 
				"n": 3
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				4200, 
				140, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"physical"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_flurry_twin", 
			"sp_a_flurry_gather", 
			"sp_a_flurry_deadly"
		]
	}, 
	"a_evis": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"finisher", 
			"physical", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "S_Dagger05", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 250, 
		"name": "Eviscerate", 
		"desc": "Finisher. {weaponDamage} weapon damage, and {bonus} more for each Combo point spent. Enemies within 1.5 m of the target take {splash} of it.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 1250, 
				"lv": 44
			}, 
			{
				"a": "others", 
				"pm": 500, 
				"lv": 18, 
				"r": 15
			}
		], 
		"spend": [
			"combo", 
			5000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				12500, 
				440, 
				"%"
			], 
			"bonus": [
				5000, 
				0, 
				"%"
			], 
			"splash": [
				4000, 
				0, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_evis_wide", 
			"sp_a_evis_twin", 
			"sp_a_evis_overload"
		]
	}, 
	"a_fan": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"finisher", 
			"aoe", 
			"poison", 
			"attack", 
			"melee"
		], 
		"type": "poison", 
		"reach": 40, 
		"icon": "S_Dagger06", 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 250, 
		"name": "Fan of Knives", 
		"desc": "Finisher. Venom-coated knives in every direction: {weaponDamage} weapon damage as poison within 4 m, {bonus} more per Combo point spent. Everything hit is Poisoned.", 
		"cast": 20, 
		"hits": [
			{
				"a": "near", 
				"pm": 700, 
				"lv": 25, 
				"r": 40, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			2800, 
			1
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				250, 
				"%"
			], 
			"bonus": [
				2800, 
				0, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"poison", 
			"spend", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_fan_affliction", 
			"sp_a_fan_twin", 
			"sp_a_fan_overload"
		]
	}, 
	"a_rupture": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"finisher", 
			"bleed", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "S_Sword15", 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 250, 
		"name": "Rupture", 
		"desc": "Finisher. Tear the wound open: {weaponDamage} weapon damage, {bonus} more per Combo point spent, and one stack of Ruptured for each point - {damage} weapon damage per stack every second.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 600, 
				"lv": 24, 
				"st": [
					[
						"rupture", 
						10000, 
						0, 
						-1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			1000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				6000, 
				240, 
				"%"
			], 
			"damage": [
				3200, 
				120, 
				"%"
			], 
			"bonus": [
				1000, 
				0, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"spend", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_rupture_twin", 
			"sp_a_rupture_affliction", 
			"sp_a_rupture_deadly"
		]
	}, 
	"a_coup": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"finisher", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 12, 
		"icon": "S_Shadow14", 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 250, 
		"name": "Coup de Grace", 
		"desc": "Finisher. {weaponDamage} weapon damage, {bonus} more per Combo point spent. Afterwards the target dies if it is below 6% Life - 2% more per point (not bosses).", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 1400, 
				"lv": 50, 
				"exec": [
					6, 
					2
				]
			}
		], 
		"spend": [
			"combo", 
			4000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				14000, 
				500, 
				"%"
			], 
			"bonus": [
				4000, 
				0, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_coup_twin", 
			"sp_a_coup_overload", 
			"sp_a_coup_ruin"
		]
	}, 
	"a_smoke": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"shadow", 
			"aoe", 
			"poison", 
			"attack", 
			"melee", 
			"duration"
		], 
		"type": "poison", 
		"reach": 40, 
		"icon": "S_Shadow09", 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"name": "Smoke Bomb", 
		"desc": "Poisoned smoke bursts around you: {weaponDamage} weapon damage as poison within 4 m; they are Blinded and Poisoned. You are Veiled - your next Strike is an Ambush.", 
		"cast": 20, 
		"hits": [
			{
				"a": "near", 
				"pm": 300, 
				"lv": 10, 
				"r": 40, 
				"st": [
					[
						"blind", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			"veil"
		], 
		"tok": {
			"weaponDamage": [
				3000, 
				100, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"buff", 
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_a_smoke_affliction", 
			"sp_a_smoke_wide", 
			"sp_a_smoke_deadly"
		]
	}, 
	"a_step": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 10, 
		"tags": [
			"special", 
			"shadow", 
			"physical", 
			"attack", 
			"melee", 
			"duration"
		], 
		"type": "physical", 
		"reach": 90, 
		"icon": "S_Shadow16", 
		"gain": 0, 
		"cost": 0, 
		"cd": 8000, 
		"stand": 0, 
		"name": "Shadowstep", 
		"desc": "Step through the dark to the farthest enemy within 9 m, sweeping everything in your path along, and strike it for {weaponDamage} weapon damage. Grants 2 Combo; you arrive Veiled.", 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "t", 
				"pm": 1600, 
				"lv": 55
			}
		], 
		"buffs": [
			"veil", 
			[
				"combo", 
				2
			]
		], 
		"tok": {
			"weaponDamage": [
				16000, 
				550, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"buff", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special"
		], 
		"props": [
			"attack", 
			"melee", 
			"duration"
		], 
		"sups": [
			"sp_a_step_twin", 
			"sp_a_step_gather", 
			"sp_a_step_ruin"
		]
	}, 
	"a_cuts": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"aoe", 
			"physical", 
			"bleed", 
			"channel", 
			"attack", 
			"melee", 
			"duration"
		], 
		"type": "physical", 
		"reach": 40, 
		"icon": "S_Dagger03", 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 0, 
		"name": "Thousand Cuts", 
		"desc": "A blur of blades for {duration}: ten cuts, each at a random enemy within 4 m for {weaponDamage} weapon damage, each with a {chance} chance to leave it Bleeding. Grants 3 Combo.", 
		"cast": 20, 
		"chan": [
			2000, 
			200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 380, 
				"lv": 12, 
				"st": [
					[
						"bleed", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				3
			]
		], 
		"tok": {
			"weaponDamage": [
				3800, 
				120, 
				"%"
			], 
			"duration": [
				20000, 
				0, 
				"s"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"buff", 
			"cd", 
			"chan", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"duration", 
			"channel"
		], 
		"sups": [
			"sp_a_cuts_long_chan", 
			"sp_a_cuts_affliction", 
			"sp_a_cuts_deadly"
		]
	}, 
	"a_echo": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"shadow", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "n_a_echo", 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"name": "Umbral Echo", 
		"desc": "For {duration} a shadow stands beside you and repeats every Finisher at {echo} strength.", 
		"cast": 30, 
		"buffs": [
			"umbral"
		], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						"$echo"
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:buff:umbral"
				]
			}
		], 
		"tok": {
			"duration": [
				80000, 
				2000, 
				"s"
			], 
			"echo": [
				6000, 
				200, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"buff", 
			"cd", 
			"physical", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_a_echo_lasting", 
			"sp_a_echo_renewal", 
			"sp_a_echo_haste"
		]
	}, 
	"a_slip": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"shadow", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Wind07", 
		"gain": 0, 
		"cost": 0, 
		"cd": 16000, 
		"stand": 0, 
		"name": "Riposte", 
		"desc": "For 3 seconds your Dodge Chance is increased by {dodge}. Every dodge is answered: {damage} weapon damage to the attacker and 1 Combo.", 
		"cast": 20, 
		"buffs": [
			"riposte"
		], 
		"rules": [
			{
				"on": "dodge", 
				"do": [
					[
						"dmg", 
						"$damage", 
						"physical", 
						"t", 
						0
					], 
					[
						"buff", 
						"combo", 
						1
					]
				], 
				"if": [
					"h:buff:riposte"
				]
			}
		], 
		"tok": {
			"dodge": [
				6000, 
				0, 
				"%"
			], 
			"damage": [
				14000, 
				500, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"buff", 
			"cd", 
			"physical", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_a_slip_lasting", 
			"sp_a_slip_renewal", 
			"sp_a_slip_haste"
		]
	}, 
	"a_reap": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"shadow", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Shadow05", 
		"gain": 0, 
		"cost": 0, 
		"cd": 40000, 
		"stand": 0, 
		"name": "Reaper's Hour", 
		"desc": "For 8 seconds Critical Hit Damage is increased by {critDamage}. Every kill restores {energy} Energy and grants 1 Combo.", 
		"cast": 30, 
		"buffs": [
			"reaper"
		], 
		"rules": [
			{
				"on": "kill", 
				"do": [
					[
						"mana", 
						"$energy"
					], 
					[
						"buff", 
						"combo", 
						1
					]
				], 
				"if": [
					"h:buff:reaper"
				]
			}
		], 
		"tok": {
			"critDamage": [
				5000, 
				200, 
				"%"
			], 
			"energy": [
				150000, 
				0, 
				"n"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"buff", 
			"cd", 
			"physical", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_a_reap_lasting", 
			"sp_a_reap_haste", 
			"sp_a_reap_renewal"
		]
	}, 
	"a_shades": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 5, 
		"tags": [
			"strong", 
			"summon", 
			"shadow", 
			"physical"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Shadow10", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 0, 
		"name": "Shade Blade", 
		"desc": "A shade steps out of the dark behind your target and cuts it twice for {weaponDamage} weapon damage each. Then it melts away.", 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 1300, 
				"lv": 45, 
				"n": 2
			}
		], 
		"tok": {
			"weaponDamage": [
				13000, 
				450, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_a_shades_horde", 
			"sp_a_shades_pack", 
			"sp_a_shades_overload"
		], 
		"flash": true
	}, 
	"a_ravens": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 20, 
		"tags": [
			"special", 
			"summon", 
			"shadow", 
			"physical", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "I_Feather02", 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"name": "Blood Bats", 
		"desc": "A swarm of blood bats circles you for {duration}. Every 0.8 seconds one dives at a random enemy for {weaponDamage} weapon damage, with a {chance} chance to make it Bleed.", 
		"cast": 990, 
		"summon": [
			10000, 
			800
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 350, 
				"lv": 12, 
				"st": [
					[
						"bleed", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				3500, 
				120, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}, 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_a_ravens_pack", 
			"sp_a_ravens_feral", 
			"sp_a_ravens_deadly"
		]
	}, 
	"mk_fist": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"physical", 
			"earth", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "W_Fist003", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Stone Fist", 
		"desc": "A punch like a falling rock for {weaponDamage} weapon damage, and the target trembles. Every third Stone Fist cracks the ground: {damage2} to up to three enemies within 2.5 m, and they tremble.", 
		"cast": 10, 
		"nth": 3, 
		"hits": [
			{
				"a": "t", 
				"pm": 960, 
				"lv": 32, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "else"
			}, 
			{
				"a": "near", 
				"pm": 1360, 
				"lv": 52, 
				"max": 3, 
				"r": 25, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				9600, 
				320, 
				"%"
			], 
			"damage2": [
				13600, 
				520, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_fist_wide", 
			"sp_mk_fist_affliction", 
			"sp_mk_fist_deadly"
		]
	}, 
	"mk_stomp": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"aoe", 
			"physical", 
			"earth", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_Earth06", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Stomp", 
		"desc": "Stamp the ground: {weaponDamage} weapon damage to everything within 2.5 m. All of it trembles, with a {chance} chance to be Staggered.", 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 650, 
				"lv": 24, 
				"r": 25, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"stagger", 
						2000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6500, 
				240, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_stomp_affliction", 
			"sp_mk_stomp_twin", 
			"sp_mk_stomp_deadly"
		]
	}, 
	"mk_hurl": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"physical", 
			"earth", 
			"attack", 
			"projectile", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 70, 
		"icon": "I_Rock01", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Boulder Toss", 
		"desc": "Tear a boulder from the ground and hurl it at an enemy up to 7 m away: {weaponDamage} weapon damage and two stacks of Trembling. It shatters on impact - the shards hit everything within 2 m for {damage2}, and it trembles.", 
		"cast": 70, 
		"hits": [
			{
				"a": "t", 
				"pm": 1200, 
				"lv": 42, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}, 
			{
				"a": "others", 
				"pm": 500, 
				"lv": 18, 
				"r": 20, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				12000, 
				420, 
				"%"
			], 
			"damage2": [
				5000, 
				180, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_mk_hurl_wide", 
			"sp_mk_hurl_twin", 
			"sp_mk_hurl_ruin"
		]
	}, 
	"mk_break": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"physical", 
			"earth", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "W_Fist004", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Bonebreaker", 
		"desc": "A crushing blow for {weaponDamage} weapon damage - {bonus} more against an enemy that is Dazed, Staggered or Stunned. It trembles and is Sundered.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 1350, 
				"lv": 48, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"vs": [
					[
						"e:ctl", 
						6000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				13500, 
				480, 
				"%"
			], 
			"bonus": [
				6000, 
				0, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_mk_break_twin", 
			"sp_mk_break_affliction", 
			"sp_mk_break_deadly"
		]
	}, 
	"mk_shatter": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"quake", 
			"physical", 
			"earth", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "I_Rock02", 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 300, 
		"name": "Earthshatter", 
		"desc": "Drive both fists into the ground at the target: {weaponDamage} weapon damage to it and every enemy within 1.5 m, and they are Staggered. Shatters their Trembling: each stack adds {bonus} damage.", 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2500, 
				"lv": 90, 
				"r": 15, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				25000, 
				900, 
				"%"
			], 
			"bonus": [
				3000, 
				0, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"physical", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_shatter_affliction", 
			"sp_mk_shatter_twin", 
			"sp_mk_shatter_ruin"
		]
	}, 
	"mk_fissure": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"physical", 
			"earth", 
			"attack"
		], 
		"type": "physical", 
		"reach": 60, 
		"icon": "S_Earth07", 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 300, 
		"name": "Fissure", 
		"desc": "Split the earth open: {weaponDamage} weapon damage to every enemy within 6 m, and they are Dazed. Shatters their Trembling: each stack adds {bonus} damage.", 
		"cast": 60, 
		"hits": [
			{
				"a": "all", 
				"pm": 1700, 
				"lv": 65, 
				"st": [
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					2500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				17000, 
				650, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"physical", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_mk_fissure_devour", 
			"sp_mk_fissure_wide", 
			"sp_mk_fissure_deadly"
		]
	}, 
	"mk_pillar": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"physical", 
			"earth", 
			"attack", 
			"duration"
		], 
		"type": "physical", 
		"reach": 70, 
		"icon": "n_mk_pillar", 
		"gain": 0, 
		"cost": 55, 
		"cd": 0, 
		"stand": 0, 
		"name": "Stone Pillar", 
		"desc": "A pillar of rock bursts out under the target: {weaponDamage} weapon damage within 3 m, and everything there is Stunned. Shatters their Trembling: each stack adds {bonus} damage.", 
		"cast": 70, 
		"zone": [
			700, 
			700
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 3000, 
				"lv": 110, 
				"r": 30, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				30000, 
				1100, 
				"%"
			], 
			"bonus": [
				3000, 
				0, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"physical", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_pillar_linger", 
			"sp_mk_pillar_second_field", 
			"sp_mk_pillar_thrift"
		]
	}, 
	"mk_mountain": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"physical", 
			"earth", 
			"attack", 
			"duration"
		], 
		"type": "physical", 
		"reach": 80, 
		"icon": "S_Earth02", 
		"gain": 0, 
		"cost": 70, 
		"cd": 0, 
		"stand": 400, 
		"name": "Mountainfall", 
		"desc": "Rip a peak from the earth and bring it down on the target. After {delay} it lands: {weaponDamage} weapon damage within 4.5 m, and everything is Stunned. Shatters their Trembling: each stack adds {bonus} damage.", 
		"cast": 80, 
		"zone": [
			1100, 
			1100
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 4200, 
				"lv": 150, 
				"r": 45, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				42000, 
				1500, 
				"%"
			], 
			"bonus": [
				3500, 
				0, 
				"%"
			], 
			"delay": [
				11000, 
				0, 
				"s"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"physical", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_mountain_second_field", 
			"sp_mk_mountain_linger", 
			"sp_mk_mountain_ruin"
		]
	}, 
	"mk_skin": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"guard", 
			"earth", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "E_Metal05", 
		"gain": 0, 
		"cost": 0, 
		"cd": 22000, 
		"stand": 0, 
		"name": "Granite Skin", 
		"desc": "Your skin turns to stone: a barrier of {shield} of Max HP for {duration}. When it breaks or fades it bursts into shards: {damage} weapon damage within 3 m, and everything there trembles.", 
		"cast": 30, 
		"buffs": [
			"granite"
		], 
		"tok": {
			"shield": [
				3200, 
				120, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			], 
			"damage": [
				18000, 
				700, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"buff", 
			"cd", 
			"physical", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_mk_skin_lasting", 
			"sp_mk_skin_fortify", 
			"sp_mk_skin_renewal"
		]
	}, 
	"mk_charge": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 10, 
		"tags": [
			"special", 
			"aoe", 
			"physical", 
			"earth", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 90, 
		"icon": "S_Physic02", 
		"gain": 0, 
		"cost": 0, 
		"cd": 15000, 
		"stand": 300, 
		"name": "Avalanche Charge", 
		"desc": "Charge the farthest enemy within 9 m like a landslide, sweeping everything in your path along: {weaponDamage} weapon damage within 3 m where you stop. Everything there is Stunned and gains two stacks of Trembling.", 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "near", 
				"pm": 2000, 
				"lv": 75, 
				"r": 30, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				20000, 
				750, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_charge_affliction", 
			"sp_mk_charge_wide", 
			"sp_mk_charge_deadly"
		]
	}, 
	"mk_spikes": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"aoe", 
			"physical", 
			"earth", 
			"attack", 
			"duration"
		], 
		"type": "physical", 
		"reach": 80, 
		"icon": "n_mk_spikes", 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 0, 
		"name": "Earthspikes", 
		"desc": "Spikes of stone break through the ground at the target for {duration}: every half second {weaponDamage} weapon damage within 3 m and a stack of Trembling. Then the field erupts for {damage2} and Staggers.", 
		"cast": 80, 
		"zone": [
			3000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 500, 
				"lv": 18, 
				"r": 30, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"zend": [
			{
				"a": "splash", 
				"pm": 1600, 
				"lv": 60, 
				"r": 30, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5000, 
				180, 
				"%"
			], 
			"damage2": [
				16000, 
				600, 
				"%"
			], 
			"duration": [
				30000, 
				0, 
				"s"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_spikes_linger", 
			"sp_mk_spikes_second_field", 
			"sp_mk_spikes_deadly"
		]
	}, 
	"mk_golem": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"summon", 
			"earth", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "n_mk_golem", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Stone Sentinel", 
		"desc": "Raise a sentinel of rock beside you for {duration}. Every 1.5 seconds it slams a random enemy for {weaponDamage} weapon damage and leaves two stacks of Trembling.", 
		"cast": 990, 
		"summon": [
			12000, 
			1500
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 1000, 
				"lv": 35, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				10000, 
				350, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_mk_golem_enduring", 
			"sp_mk_golem_pack", 
			"sp_mk_golem_ruin"
		]
	}, 
	"mk_echo": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"earth", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Physic01", 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"name": "Echoing Earth", 
		"desc": "For {duration} the earth answers you: every Quake strikes a second time at {echo} strength.", 
		"cast": 30, 
		"buffs": [
			"echo_earth"
		], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"recast", 
						"$echo"
					]
				], 
				"sel": "tag:quake", 
				"if": [
					"h:buff:echo_earth"
				]
			}
		], 
		"tok": {
			"duration": [
				80000, 
				2000, 
				"s"
			], 
			"echo": [
				5000, 
				200, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"buff", 
			"cd", 
			"physical", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_mk_echo_lasting", 
			"sp_mk_echo_renewal", 
			"sp_mk_echo_haste"
		]
	}, 
	"mk_titan": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"earth", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_Buff10", 
		"gain": 0, 
		"cost": 0, 
		"cd": 40000, 
		"stand": 0, 
		"name": "Titan Form", 
		"desc": "Become a titan of stone for {duration}: you deal {value} more damage, move {move} faster, and every Strike adds another stack of Trembling.", 
		"cast": 30, 
		"buffs": [
			"titan"
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"st", 
						"tremor", 
						1
					]
				], 
				"sel": "kind:basic", 
				"if": [
					"h:buff:titan"
				]
			}
		], 
		"tok": {
			"duration": [
				100000, 
				2000, 
				"s"
			], 
			"value": [
				2500, 
				100, 
				"%"
			], 
			"move": [
				2500, 
				0, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"buff", 
			"cd", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_mk_titan_affliction", 
			"sp_mk_titan_lasting", 
			"sp_mk_titan_haste"
		]
	}, 
	"mk_spirits": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 5, 
		"tags": [
			"strong", 
			"summon", 
			"earth", 
			"physical"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "n_mk_spirits", 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"name": "Stone Spirit", 
		"desc": "A stone spirit rises, hurls itself at your target and crashes down: {weaponDamage} weapon damage to it and every enemy within 2 m.", 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2400, 
				"lv": 85, 
				"r": 20, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				24000, 
				850, 
				"%"
			]
		}, 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_mk_spirits_horde", 
			"sp_mk_spirits_feral", 
			"sp_mk_spirits_ruin"
		], 
		"flash": true
	}, 
	"el_spark": {
		"cls": "elementalist", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"prism", 
			"spell", 
			"projectile"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "v_el_spark", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Prism Spark", 
		"desc": "A spark for {weaponDamage} weapon damage that turns with every cast - fire, cold, lightning, poison - and leaves that element's mark.", 
		"cast": 85, 
		"cycle": [
			"fire", 
			"cold", 
			"lightning", 
			"poison"
		], 
		"hits": [
			{
				"a": "t", 
				"pm": 800, 
				"lv": 27, 
				"st_type": {
					"fire": "burn", 
					"cold": "chill", 
					"lightning": "static", 
					"poison": "poison"
				}
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				270, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_el_spark_twin", 
			"sp_el_spark_surge", 
			"sp_el_spark_ruin"
		]
	}, 
	"el_frostfire": {
		"cls": "elementalist", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"fire", 
			"cold", 
			"spell", 
			"projectile"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "n_el_frostfire", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Frostfire Bolt", 
		"desc": "A bolt of fire wrapped in frost: {weaponDamage} weapon damage as fire, then {weaponDamage} as cold. Each half has a {chance} chance to leave its mark - and the cold sets off a Burning target's Thermal Shock.", 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 450, 
				"lv": 15, 
				"st": [
					[
						"burn", 
						5000, 
						0, 
						1, 
						""
					]
				], 
				"type": "fire"
			}, 
			{
				"a": "t", 
				"pm": 450, 
				"lv": 15, 
				"st": [
					[
						"chill", 
						5000, 
						0, 
						1, 
						""
					]
				], 
				"type": "cold"
			}
		], 
		"tok": {
			"weaponDamage": [
				4500, 
				150, 
				"%"
			], 
			"chance": [
				5000, 
				0, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_el_frostfire_affliction", 
			"sp_el_frostfire_twin", 
			"sp_el_frostfire_deadly"
		]
	}, 
	"el_venomarc": {
		"cls": "elementalist", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"lightning", 
			"poison", 
			"spell", 
			"projectile", 
			"aoe"
		], 
		"type": "lightning", 
		"reach": 80, 
		"icon": "n_el_venomarc", 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Venom Arc", 
		"desc": "Green lightning strikes the target for {weaponDamage} weapon damage and arcs to up to two more - each arc at 70% of the last. Everything it touches is Charged and Poisoned.", 
		"cast": 80, 
		"hits": [
			{
				"a": "chain", 
				"pm": 600, 
				"lv": 20, 
				"r": 35, 
				"n": 3, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"fall": 70
			}
		], 
		"tok": {
			"weaponDamage": [
				6000, 
				200, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"basic", 
			"chain", 
			"damage", 
			"gain", 
			"hits", 
			"lightning", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_el_venomarc_arc", 
			"sp_el_venomarc_affliction", 
			"sp_el_venomarc_deadly"
		]
	}, 
	"el_orbs": {
		"strikes_all": true, 
		"cls": "elementalist", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"fire", 
			"cold", 
			"lightning", 
			"poison", 
			"spell", 
			"projectile"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "S_Magic06", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Orbit of Elements", 
		"desc": "The four orbs leave your ring and strike random enemies: fire, cold, lightning and poison, each for {weaponDamage} weapon damage and each with its mark.", 
		"cast": 85, 
		"hits": [
			{
				"a": "rand", 
				"pm": 300, 
				"lv": 10, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "fire"
			}, 
			{
				"a": "rand", 
				"pm": 300, 
				"lv": 10, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "cold"
			}, 
			{
				"a": "rand", 
				"pm": 300, 
				"lv": 10, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "lightning"
			}, 
			{
				"a": "rand", 
				"pm": 300, 
				"lv": 10, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "poison"
			}
		], 
		"tok": {
			"weaponDamage": [
				3000, 
				100, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_el_orbs_twin", 
			"sp_el_orbs_affliction", 
			"sp_el_orbs_deadly"
		]
	}, 
	"el_erupt": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"fire", 
			"aoe", 
			"spell"
		], 
		"type": "fire", 
		"reach": 85, 
		"icon": "n_el_erupt", 
		"gain": 0, 
		"cost": 60, 
		"cd": 1500, 
		"stand": 300, 
		"name": "Magma Burst", 
		"desc": "The ground under the target bursts open: {weaponDamage} weapon damage as fire within 2.5 m, and everything there is Burning.", 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2400, 
				"lv": 81, 
				"r": 25, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				24000, 
				806, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_el_erupt_wide", 
			"sp_el_erupt_twin", 
			"sp_el_erupt_haste"
		]
	}, 
	"el_spire": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"cold", 
			"aoe", 
			"spell"
		], 
		"type": "cold", 
		"reach": 90, 
		"icon": "S_Ice06", 
		"gain": 0, 
		"cost": 55, 
		"cd": 1200, 
		"stand": 300, 
		"name": "Frost Spire", 
		"desc": "A spire of ice erupts beneath the target: {weaponDamage} weapon damage as cold within 2.5 m. Everything is Chilled - and what already was is Frozen.", 
		"cast": 90, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2200, 
				"lv": 74, 
				"r": 25, 
				"st": [
					[
						"frozen", 
						10000, 
						0, 
						1, 
						"e:st:chill"
					], 
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22000, 
				740, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_el_spire_affliction", 
			"sp_el_spire_twin", 
			"sp_el_spire_deadly"
		]
	}, 
	"el_plague": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"poison", 
			"lightning", 
			"aoe", 
			"spell"
		], 
		"type": "poison", 
		"reach": 85, 
		"icon": "S_Poison05", 
		"gain": 0, 
		"cost": 60, 
		"cd": 0, 
		"stand": 300, 
		"name": "Plaguestorm", 
		"desc": "A poisonous storm breaks over the target: {weaponDamage} weapon damage as poison within 3 m with two stacks of Poison, then {weaponDamage} as lightning that leaves everything Charged.", 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 1100, 
				"lv": 38, 
				"r": 30, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						2, 
						""
					]
				], 
				"type": "poison"
			}, 
			{
				"a": "splash", 
				"pm": 1100, 
				"lv": 38, 
				"r": 30, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "lightning"
			}
		], 
		"tok": {
			"weaponDamage": [
				11000, 
				380, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"poison", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_el_plague_affliction", 
			"sp_el_plague_wide", 
			"sp_el_plague_ruin"
		]
	}, 
	"el_conflux": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"fire", 
			"cold", 
			"lightning", 
			"poison", 
			"aoe", 
			"spell"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "S_Magic01", 
		"gain": 0, 
		"cost": 75, 
		"cd": 3000, 
		"stand": 500, 
		"name": "Elemental Conflux", 
		"desc": "All four elements crash into every enemy within 10 m, one after the other - fire, cold, lightning, poison - each for {weaponDamage} weapon damage and each leaving its mark, setting off every reaction on the way.", 
		"cast": 100, 
		"hits": [
			{
				"a": "all", 
				"pm": 800, 
				"lv": 26, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "fire"
			}, 
			{
				"a": "all", 
				"pm": 800, 
				"lv": 26, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "cold"
			}, 
			{
				"a": "all", 
				"pm": 800, 
				"lv": 26, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "lightning"
			}, 
			{
				"a": "all", 
				"pm": 800, 
				"lv": 26, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "poison"
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				260, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_el_conflux_affliction", 
			"sp_el_conflux_twin", 
			"sp_el_conflux_deadly"
		]
	}, 
	"el_ring": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 8, 
		"tags": [
			"special", 
			"prism", 
			"aoe", 
			"spell", 
			"duration"
		], 
		"type": "fire", 
		"reach": 90, 
		"icon": "S_Wind04", 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"name": "Ring of Seasons", 
		"desc": "A ring of the seasons turns on the ground at the target for {duration}: every half second {weaponDamage} weapon damage within 3 m, turning with every pulse - fire, cold, lightning, poison - and leaving that element's mark.", 
		"cast": 90, 
		"zone": [
			4000, 
			500
		], 
		"cycle": [
			"fire", 
			"cold", 
			"lightning", 
			"poison"
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 300, 
				"lv": 10, 
				"r": 30, 
				"st_type": {
					"fire": "burn", 
					"cold": "chill", 
					"lightning": "static", 
					"poison": "poison"
				}
			}
		], 
		"tok": {
			"weaponDamage": [
				3000, 
				100, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"zone"
		], 
		"props": [
			"spell", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_el_ring_second_field", 
			"sp_el_ring_linger", 
			"sp_el_ring_ruin"
		]
	}, 
	"el_ward": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 10, 
		"tags": [
			"special", 
			"lightning", 
			"guard", 
			"duration"
		], 
		"type": "lightning", 
		"reach": 990, 
		"icon": "S_Holy07", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Prismatic Ward", 
		"desc": "Used below 75% Life. A barrier absorbs {shield} of Max HP for {duration}. When it breaks or fades it discharges for {damage} weapon damage as lightning within 3 m and Charges everything there.", 
		"cast": 990, 
		"hp_below": 75, 
		"buffs": [
			"prism_ward"
		], 
		"tok": {
			"shield": [
				3000, 
				120, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			], 
			"damage": [
				18000, 
				700, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"buff", 
			"cd", 
			"lightning", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_el_ward_fortify", 
			"sp_el_ward_lasting", 
			"sp_el_ward_haste"
		]
	}, 
	"el_flame": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 22, 
		"tags": [
			"special", 
			"fire", 
			"summon", 
			"duration"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "S_Fire02", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Living Flame", 
		"desc": "A flame spirit dances around you for {duration}. Every 1.2 seconds it lashes a random enemy for {weaponDamage} weapon damage as fire and sets it Burning.", 
		"cast": 990, 
		"summon": [
			12000, 
			1200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 750, 
				"lv": 28, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7500, 
				275, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_el_flame_pack", 
			"sp_el_flame_enduring", 
			"sp_el_flame_ruin"
		]
	}, 
	"el_shift": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"prism", 
			"duration"
		], 
		"type": "cold", 
		"reach": 990, 
		"icon": "S_Wind05", 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"name": "Elemental Shift", 
		"desc": "Used when an enemy comes within 3 m. Become wind and reappear 4 m back - tuned to all four elements at once, you turn Prismatic on the spot.", 
		"cast": 30, 
		"back": 40, 
		"buffs": [
			"att_fire", 
			"att_cold", 
			"att_storm", 
			"att_venom"
		], 
		"tok": {}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"buff", 
			"cd", 
			"cold", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_el_shift_lasting", 
			"sp_el_shift_renewal", 
			"sp_el_shift_haste"
		]
	}, 
	"el_hail": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"cold", 
			"lightning", 
			"aoe", 
			"spell", 
			"duration"
		], 
		"type": "cold", 
		"reach": 100, 
		"icon": "S_Water03", 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"name": "Thunderhail", 
		"desc": "Hail and lightning lash the target area for {duration}: every half second {weaponDamage} weapon damage as cold and {weaponDamage} as lightning within 3.5 m. Everything there is Chilled and Charged - and Shatters.", 
		"cast": 100, 
		"zone": [
			4000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 220, 
				"lv": 8, 
				"r": 35, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "cold"
			}, 
			{
				"a": "splash", 
				"pm": 220, 
				"lv": 8, 
				"r": 35, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"type": "lightning"
			}
		], 
		"tok": {
			"weaponDamage": [
				2200, 
				80, 
				"%"
			], 
			"duration": [
				40000, 
				0, 
				"s"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"spell", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_el_hail_linger", 
			"sp_el_hail_second_field", 
			"sp_el_hail_deadly"
		]
	}, 
	"el_avatar": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"prism", 
			"duration"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "n_el_avatar", 
		"gain": 0, 
		"cost": 0, 
		"cd": 40000, 
		"stand": 0, 
		"name": "Avatar of the Elements", 
		"desc": "Become the storm itself for {duration}: you deal {value} more damage, and every second cast tunes you to all four elements.", 
		"cast": 85, 
		"buffs": [
			"avatar"
		], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"att_fire", 
						1
					], 
					[
						"buff", 
						"att_cold", 
						1
					], 
					[
						"buff", 
						"att_storm", 
						1
					], 
					[
						"buff", 
						"att_venom", 
						1
					]
				], 
				"if": [
					"h:buff:avatar"
				], 
				"nth": 20000
			}
		], 
		"tok": {
			"duration": [
				100000, 
				2000, 
				"s"
			], 
			"value": [
				2500, 
				100, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"buff", 
			"cd", 
			"fire", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_el_avatar_lasting", 
			"sp_el_avatar_renewal", 
			"sp_el_avatar_haste"
		]
	}, 
	"el_wisps": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 5, 
		"tags": [
			"strong", 
			"summon", 
			"lightning"
		], 
		"type": "lightning", 
		"reach": 990, 
		"icon": "n_el_wisps", 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 0, 
		"name": "Aether Ooze", 
		"desc": "An aether ooze springs onto your target and bursts: {weaponDamage} weapon damage to it and every enemy within 2.5 m.", 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2300, 
				"lv": 80, 
				"r": 25, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				23000, 
				800, 
				"%"
			]
		}, 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_el_wisps_horde", 
			"sp_el_wisps_pack", 
			"sp_el_wisps_ruin"
		], 
		"flash": true
	}, 
	"k_hew_fir": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "fire", 
		"reach": 10, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"nth": 4, 
		"hits": [
			{
				"a": "t", 
				"pm": 807, 
				"lv": 28, 
				"when": "else"
			}, 
			{
				"a": "t", 
				"pm": 1805, 
				"lv": 66, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				8075, 
				285, 
				"%"
			], 
			"damage2": [
				19000, 
				700, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Hew", 
		"desc": "Chop the target for {weaponDamage} weapon damage as fire. Every fourth Hew comes down overhead for {damage2} and leaves the target Burning.", 
		"icon": "v_k_hew_fir", 
		"src": "k_hew", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_hew_twin", 
			"sp_k_hew_affliction", 
			"sp_k_hew_ruin"
		]
	}, 
	"k_hew_lig": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "lightning", 
		"reach": 10, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"nth": 4, 
		"hits": [
			{
				"a": "t", 
				"pm": 807, 
				"lv": 28, 
				"when": "else"
			}, 
			{
				"a": "t", 
				"pm": 1805, 
				"lv": 66, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				8075, 
				285, 
				"%"
			], 
			"damage2": [
				19000, 
				700, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"lightning", 
			"attack", 
			"melee"
		], 
		"name": "Galvanic Hew", 
		"desc": "Chop the target for {weaponDamage} weapon damage as lightning. Every fourth Hew comes down overhead for {damage2} and leaves the target Charged.", 
		"icon": "v_k_hew_lig", 
		"src": "k_hew", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"lightning", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_hew_twin", 
			"sp_k_hew_affliction", 
			"sp_k_hew_ruin"
		]
	}, 
	"k_hew_col": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "cold", 
		"reach": 10, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"nth": 4, 
		"hits": [
			{
				"a": "t", 
				"pm": 807, 
				"lv": 28, 
				"when": "else"
			}, 
			{
				"a": "t", 
				"pm": 1805, 
				"lv": 66, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				8075, 
				285, 
				"%"
			], 
			"damage2": [
				19000, 
				700, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Hew", 
		"desc": "Chop the target for {weaponDamage} weapon damage as cold. Every fourth Hew comes down overhead for {damage2} and leaves the target Chilled.", 
		"icon": "v_k_hew_col", 
		"src": "k_hew", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_hew_twin", 
			"sp_k_hew_affliction", 
			"sp_k_hew_ruin"
		]
	}, 
	"k_rivet_col": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "cold", 
		"reach": 10, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 665, 
				"lv": 23, 
				"st": [
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Rivet", 
		"desc": "Drive the edge into a seam of the armor: {weaponDamage} weapon damage as cold and one stack of Sundered.", 
		"icon": "v_k_rivet_col", 
		"src": "k_rivet", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_rivet_affliction", 
			"sp_k_rivet_twin", 
			"sp_k_rivet_deadly"
		]
	}, 
	"k_rivet_poi": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "poison", 
		"reach": 10, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 665, 
				"lv": 23, 
				"st": [
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"poison", 
			"attack", 
			"melee"
		], 
		"name": "Blighted Rivet", 
		"desc": "Drive the edge into a seam of the armor: {weaponDamage} weapon damage as poison and one stack of Sundered.", 
		"icon": "v_k_rivet_poi", 
		"src": "k_rivet", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"poison", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_rivet_affliction", 
			"sp_k_rivet_twin", 
			"sp_k_rivet_deadly"
		]
	}, 
	"k_rivet_fir": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "fire", 
		"reach": 10, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 665, 
				"lv": 23, 
				"st": [
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Rivet", 
		"desc": "Drive the edge into a seam of the armor: {weaponDamage} weapon damage as fire and one stack of Sundered.", 
		"icon": "v_k_rivet_fir", 
		"src": "k_rivet", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_rivet_affliction", 
			"sp_k_rivet_twin", 
			"sp_k_rivet_deadly"
		]
	}, 
	"k_arc_fir": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "fire", 
		"reach": 10, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 475, 
				"lv": 19, 
				"r": 30, 
				"per_t": [
					1200, 
					5
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				4750, 
				190, 
				"%"
			], 
			"bonus": [
				1200, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"fire", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Wide Arc", 
		"desc": "Sweep through every enemy within 3 m for {weaponDamage} weapon damage as fire. Each enemy beyond the first adds {bonus} to the whole sweep (up to five).", 
		"icon": "v_k_arc_fir", 
		"src": "k_arc", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_arc_twin", 
			"sp_k_arc_wide", 
			"sp_k_arc_deadly"
		]
	}, 
	"k_arc_lig": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "lightning", 
		"reach": 10, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 475, 
				"lv": 19, 
				"r": 30, 
				"per_t": [
					1200, 
					5
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				4750, 
				190, 
				"%"
			], 
			"bonus": [
				1200, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"lightning", 
			"attack", 
			"melee"
		], 
		"name": "Galvanic Wide Arc", 
		"desc": "Sweep through every enemy within 3 m for {weaponDamage} weapon damage as lightning. Each enemy beyond the first adds {bonus} to the whole sweep (up to five).", 
		"icon": "v_k_arc_lig", 
		"src": "k_arc", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"lightning"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_arc_twin", 
			"sp_k_arc_wide", 
			"sp_k_arc_deadly"
		]
	}, 
	"k_arc_col": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "cold", 
		"reach": 10, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 475, 
				"lv": 19, 
				"r": 30, 
				"per_t": [
					1200, 
					5
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				4750, 
				190, 
				"%"
			], 
			"bonus": [
				1200, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Wide Arc", 
		"desc": "Sweep through every enemy within 3 m for {weaponDamage} weapon damage as cold. Each enemy beyond the first adds {bonus} to the whole sweep (up to five).", 
		"icon": "v_k_arc_col", 
		"src": "k_arc", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_arc_twin", 
			"sp_k_arc_wide", 
			"sp_k_arc_deadly"
		]
	}, 
	"k_kindle_lig": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "lightning", 
		"reach": 10, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 760, 
				"lv": 28, 
				"st": [
					[
						"static", 
						3500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			"heat"
		], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"unbuff", 
						"heat"
					], 
					[
						"dmg", 
						"$eruption", 
						"lightning", 
						"splash", 
						25
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:stacks:heat:6"
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7600, 
				285, 
				"%"
			], 
			"eruption": [
				18000, 
				600, 
				"%"
			], 
			"chance": [
				3500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"lightning", 
			"attack", 
			"melee"
		], 
		"name": "Galvanic Kindle", 
		"desc": "A glowing cut for {weaponDamage} weapon damage as lightning, with a {chance} chance to set the target Charged. Each Kindle adds a stack of Heat. At 6 stacks your next Power erupts: {eruption} lightning damage to everything within 2.5 m of the target.", 
		"icon": "v_k_kindle_lig", 
		"src": "k_kindle", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"lightning", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_kindle_twin", 
			"sp_k_kindle_affliction", 
			"sp_k_kindle_deadly"
		]
	}, 
	"k_kindle_phy": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "physical", 
		"reach": 10, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 760, 
				"lv": 28, 
				"st": [
					[
						"bleed", 
						3500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			"heat"
		], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"unbuff", 
						"heat"
					], 
					[
						"dmg", 
						"$eruption", 
						"physical", 
						"splash", 
						25
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:stacks:heat:6"
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7600, 
				285, 
				"%"
			], 
			"eruption": [
				18000, 
				600, 
				"%"
			], 
			"chance": [
				3500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"name": "Iron Kindle", 
		"desc": "A glowing cut for {weaponDamage} weapon damage, with a {chance} chance to set the target Bleeding. Each Kindle adds a stack of Heat. At 6 stacks your next Power erupts: {eruption} physical damage to everything within 2.5 m of the target.", 
		"icon": "v_k_kindle_phy", 
		"src": "k_kindle", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_kindle_twin", 
			"sp_k_kindle_affliction", 
			"sp_k_kindle_deadly"
		]
	}, 
	"k_kindle_col": {
		"cls": "knight", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "cold", 
		"reach": 10, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 760, 
				"lv": 28, 
				"st": [
					[
						"chill", 
						3500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			"heat"
		], 
		"rules": [
			{
				"on": "pre", 
				"do": [
					[
						"unbuff", 
						"heat"
					], 
					[
						"dmg", 
						"$eruption", 
						"cold", 
						"splash", 
						25
					]
				], 
				"sel": "kind:strong", 
				"if": [
					"h:stacks:heat:6"
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7600, 
				285, 
				"%"
			], 
			"eruption": [
				18000, 
				600, 
				"%"
			], 
			"chance": [
				3500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Kindle", 
		"desc": "A glowing cut for {weaponDamage} weapon damage as cold, with a {chance} chance to set the target Chilled. Each Kindle adds a stack of Heat. At 6 stacks your next Power erupts: {eruption} cold damage to everything within 2.5 m of the target.", 
		"icon": "v_k_kindle_col", 
		"src": "k_kindle", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"basic", 
			"buff", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_kindle_twin", 
			"sp_k_kindle_affliction", 
			"sp_k_kindle_deadly"
		]
	}, 
	"k_split_fir": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "fire", 
		"reach": 10, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 300, 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2090, 
				"lv": 76, 
				"r": 15
			}
		], 
		"spend": [
			"resolve", 
			2000, 
			0
		], 
		"tok": {
			"weaponDamage": [
				20900, 
				760, 
				"%"
			], 
			"bonus": [
				2000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"fire", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Blazing Skullsplitter", 
		"desc": "A two-handed blow for {weaponDamage} weapon damage as fire to the target and every enemy within 1.5 m. Spends all Resolve: each stack adds {bonus} damage.", 
		"icon": "v_k_split_fir", 
		"src": "k_split", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_split_wide", 
			"sp_k_split_twin", 
			"sp_k_split_ruin"
		]
	}, 
	"k_split_lig": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "lightning", 
		"reach": 10, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 300, 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2090, 
				"lv": 76, 
				"r": 15
			}
		], 
		"spend": [
			"resolve", 
			2000, 
			0
		], 
		"tok": {
			"weaponDamage": [
				20900, 
				760, 
				"%"
			], 
			"bonus": [
				2000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"lightning", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Galvanic Skullsplitter", 
		"desc": "A two-handed blow for {weaponDamage} weapon damage as lightning to the target and every enemy within 1.5 m. Spends all Resolve: each stack adds {bonus} damage.", 
		"icon": "v_k_split_lig", 
		"src": "k_split", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_split_wide", 
			"sp_k_split_twin", 
			"sp_k_split_ruin"
		]
	}, 
	"k_split_col": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "cold", 
		"reach": 10, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 300, 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2090, 
				"lv": 76, 
				"r": 15
			}
		], 
		"spend": [
			"resolve", 
			2000, 
			0
		], 
		"tok": {
			"weaponDamage": [
				20900, 
				760, 
				"%"
			], 
			"bonus": [
				2000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"cold", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Glacial Skullsplitter", 
		"desc": "A two-handed blow for {weaponDamage} weapon damage as cold to the target and every enemy within 1.5 m. Spends all Resolve: each stack adds {bonus} damage.", 
		"icon": "v_k_split_col", 
		"src": "k_split", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_split_wide", 
			"sp_k_split_twin", 
			"sp_k_split_ruin"
		]
	}, 
	"k_tempest_fir": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "fire", 
		"reach": 35, 
		"gain": 0, 
		"cost": 80, 
		"cd": 0, 
		"stand": 0, 
		"cast": 35, 
		"chan": [
			6000, 
			420
		], 
		"ramp": [
			5, 
			240
		], 
		"keep": true, 
		"move": true, 
		"hits": [
			{
				"a": "near", 
				"pm": 807, 
				"lv": 38, 
				"r": 40
			}
		], 
		"end": [
			{
				"a": "near", 
				"pm": 2400, 
				"lv": 100, 
				"r": 45, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8075, 
				380, 
				"%"
			], 
			"damage2": [
				24000, 
				1000, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"strong", 
			"aoe", 
			"fire", 
			"channel", 
			"attack", 
			"melee", 
			"duration"
		], 
		"name": "Blazing Iron Gyre", 
		"desc": "Spin for {duration}, hitting everything within 4 m for {weaponDamage} weapon damage as fire - faster with every turn. The last turn ends in a slam for {damage2} that Staggers.", 
		"icon": "v_k_tempest_fir", 
		"src": "k_tempest", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"chan", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"duration", 
			"channel"
		], 
		"sups": [
			"sp_k_tempest_long_chan", 
			"sp_k_tempest_wide", 
			"sp_k_tempest_ruin"
		]
	}, 
	"k_tempest_lig": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "lightning", 
		"reach": 35, 
		"gain": 0, 
		"cost": 80, 
		"cd": 0, 
		"stand": 0, 
		"cast": 35, 
		"chan": [
			6000, 
			420
		], 
		"ramp": [
			5, 
			240
		], 
		"keep": true, 
		"move": true, 
		"hits": [
			{
				"a": "near", 
				"pm": 807, 
				"lv": 38, 
				"r": 40
			}
		], 
		"end": [
			{
				"a": "near", 
				"pm": 2400, 
				"lv": 100, 
				"r": 45, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8075, 
				380, 
				"%"
			], 
			"damage2": [
				24000, 
				1000, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"strong", 
			"aoe", 
			"lightning", 
			"channel", 
			"attack", 
			"melee", 
			"duration"
		], 
		"name": "Galvanic Iron Gyre", 
		"desc": "Spin for {duration}, hitting everything within 4 m for {weaponDamage} weapon damage as lightning - faster with every turn. The last turn ends in a slam for {damage2} that Staggers.", 
		"icon": "v_k_tempest_lig", 
		"src": "k_tempest", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"chan", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"duration", 
			"channel"
		], 
		"sups": [
			"sp_k_tempest_long_chan", 
			"sp_k_tempest_wide", 
			"sp_k_tempest_ruin"
		]
	}, 
	"k_tempest_col": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "cold", 
		"reach": 35, 
		"gain": 0, 
		"cost": 80, 
		"cd": 0, 
		"stand": 0, 
		"cast": 35, 
		"chan": [
			6000, 
			420
		], 
		"ramp": [
			5, 
			240
		], 
		"keep": true, 
		"move": true, 
		"hits": [
			{
				"a": "near", 
				"pm": 807, 
				"lv": 38, 
				"r": 40
			}
		], 
		"end": [
			{
				"a": "near", 
				"pm": 2400, 
				"lv": 100, 
				"r": 45, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8075, 
				380, 
				"%"
			], 
			"damage2": [
				24000, 
				1000, 
				"%"
			], 
			"duration": [
				60000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"strong", 
			"aoe", 
			"cold", 
			"channel", 
			"attack", 
			"melee", 
			"duration"
		], 
		"name": "Glacial Iron Gyre", 
		"desc": "Spin for {duration}, hitting everything within 4 m for {weaponDamage} weapon damage as cold - faster with every turn. The last turn ends in a slam for {damage2} that Staggers.", 
		"icon": "v_k_tempest_col", 
		"src": "k_tempest", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"chan", 
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"duration", 
			"channel"
		], 
		"sups": [
			"sp_k_tempest_long_chan", 
			"sp_k_tempest_wide", 
			"sp_k_tempest_ruin"
		]
	}, 
	"k_oath_lig": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "lightning", 
		"reach": 70, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 350, 
		"cast": 50, 
		"dump": 120, 
		"hits": [
			{
				"a": "all", 
				"pm": 1425, 
				"lv": 57
			}
		], 
		"tok": {
			"weaponDamage": [
				14250, 
				570, 
				"%"
			], 
			"bonus": [
				120, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"lightning", 
			"aoe", 
			"attack"
		], 
		"name": "Galvanic Oathfire", 
		"desc": "Pour everything into a wave of flame: {weaponDamage} weapon damage as lightning to every enemy within 7 m. It spends all your Fury - each point beyond the cost adds {bonus} damage.", 
		"icon": "v_k_oath_lig", 
		"src": "k_oath", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"strong"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_k_oath_wide", 
			"sp_k_oath_twin", 
			"sp_k_oath_thrift"
		]
	}, 
	"k_oath_phy": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "physical", 
		"reach": 70, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 350, 
		"cast": 50, 
		"dump": 120, 
		"hits": [
			{
				"a": "all", 
				"pm": 1425, 
				"lv": 57
			}
		], 
		"tok": {
			"weaponDamage": [
				14250, 
				570, 
				"%"
			], 
			"bonus": [
				120, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"physical", 
			"aoe", 
			"attack"
		], 
		"name": "Iron Oathfire", 
		"desc": "Pour everything into a wave of flame: {weaponDamage} weapon damage to every enemy within 7 m. It spends all your Fury - each point beyond the cost adds {bonus} damage.", 
		"icon": "v_k_oath_phy", 
		"src": "k_oath", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"strong"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_k_oath_wide", 
			"sp_k_oath_twin", 
			"sp_k_oath_thrift"
		]
	}, 
	"k_oath_col": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "cold", 
		"reach": 70, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 350, 
		"cast": 50, 
		"dump": 120, 
		"hits": [
			{
				"a": "all", 
				"pm": 1425, 
				"lv": 57
			}
		], 
		"tok": {
			"weaponDamage": [
				14250, 
				570, 
				"%"
			], 
			"bonus": [
				120, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"cold", 
			"aoe", 
			"attack"
		], 
		"name": "Glacial Oathfire", 
		"desc": "Pour everything into a wave of flame: {weaponDamage} weapon damage as cold to every enemy within 7 m. It spends all your Fury - each point beyond the cost adds {bonus} damage.", 
		"icon": "v_k_oath_col", 
		"src": "k_oath", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"strong"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_k_oath_wide", 
			"sp_k_oath_twin", 
			"sp_k_oath_thrift"
		]
	}, 
	"k_leash_fir": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 26, 
		"type": "fire", 
		"reach": 80, 
		"gain": 0, 
		"cost": 0, 
		"cd": 12000, 
		"stand": 0, 
		"cast": 80, 
		"pull": true, 
		"hits": [
			{
				"a": "all", 
				"pm": 665, 
				"lv": 19, 
				"st": [
					[
						"shackle", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"vulnerable", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				190, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"fire", 
			"attack", 
			"aoe"
		], 
		"name": "Blazing Reeling Chain", 
		"desc": "Hurl a barbed chain through every enemy within 8 m and wrench them to you: {weaponDamage} weapon damage as fire, Shackled, Vulnerable and Burning.", 
		"icon": "v_k_leash_fir", 
		"src": "k_leash", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_k_leash_twin", 
			"sp_k_leash_wide", 
			"sp_k_leash_haste"
		]
	}, 
	"k_leash_lig": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 26, 
		"type": "lightning", 
		"reach": 80, 
		"gain": 0, 
		"cost": 0, 
		"cd": 12000, 
		"stand": 0, 
		"cast": 80, 
		"pull": true, 
		"hits": [
			{
				"a": "all", 
				"pm": 665, 
				"lv": 19, 
				"st": [
					[
						"shackle", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"vulnerable", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				190, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"lightning", 
			"attack", 
			"aoe"
		], 
		"name": "Galvanic Reeling Chain", 
		"desc": "Hurl a barbed chain through every enemy within 8 m and wrench them to you: {weaponDamage} weapon damage as lightning, Shackled, Vulnerable and Charged.", 
		"icon": "v_k_leash_lig", 
		"src": "k_leash", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"lightning", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_k_leash_twin", 
			"sp_k_leash_wide", 
			"sp_k_leash_haste"
		]
	}, 
	"k_leap_col": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 34, 
		"type": "cold", 
		"reach": 90, 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 400, 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "near", 
				"pm": 2850, 
				"lv": 114, 
				"r": 35, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				28500, 
				1140, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"aoe", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Skyfall", 
		"desc": "Leap onto the farthest enemy within 9 m, sweeping everything in your path along, and crash down: {weaponDamage} weapon damage as cold to everything within 3.5 m and they are Stunned.", 
		"icon": "v_k_leap_col", 
		"src": "k_leap", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_leap_twin", 
			"sp_k_leap_affliction", 
			"sp_k_leap_deadly"
		]
	}, 
	"k_leap_poi": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 34, 
		"type": "poison", 
		"reach": 90, 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 400, 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "near", 
				"pm": 2850, 
				"lv": 114, 
				"r": 35, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				28500, 
				1140, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"aoe", 
			"poison", 
			"attack", 
			"melee"
		], 
		"name": "Blighted Skyfall", 
		"desc": "Leap onto the farthest enemy within 9 m, sweeping everything in your path along, and crash down: {weaponDamage} weapon damage as poison to everything within 3.5 m and they are Stunned.", 
		"icon": "v_k_leap_poi", 
		"src": "k_leap", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_k_leap_twin", 
			"sp_k_leap_affliction", 
			"sp_k_leap_deadly"
		]
	}, 
	"k_exec_col": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 50, 
		"type": "cold", 
		"reach": 20, 
		"gain": 0, 
		"cost": 0, 
		"cd": 14000, 
		"stand": 350, 
		"cast": 20, 
		"aim": "low", 
		"kill_cd": 6000, 
		"hits": [
			{
				"a": "t", 
				"pm": 3230, 
				"lv": 114, 
				"vs": [
					[
						"e:hp<:30", 
						15000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				32300, 
				1140, 
				"%"
			], 
			"bonus": [
				15000, 
				0, 
				"%"
			], 
			"refund": [
				6000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Headsman", 
		"desc": "Pick out the weakest enemy within reach: {weaponDamage} weapon damage as cold, {bonus} more if it is below 30% Life. If it dies, {refund} of the cooldown is returned.", 
		"icon": "v_k_exec_col", 
		"src": "k_exec", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_exec_twin", 
			"sp_k_exec_deadly", 
			"sp_k_exec_haste"
		]
	}, 
	"k_exec_poi": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 50, 
		"type": "poison", 
		"reach": 20, 
		"gain": 0, 
		"cost": 0, 
		"cd": 14000, 
		"stand": 350, 
		"cast": 20, 
		"aim": "low", 
		"kill_cd": 6000, 
		"hits": [
			{
				"a": "t", 
				"pm": 3230, 
				"lv": 114, 
				"vs": [
					[
						"e:hp<:30", 
						15000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				32300, 
				1140, 
				"%"
			], 
			"bonus": [
				15000, 
				0, 
				"%"
			], 
			"refund": [
				6000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"poison", 
			"attack", 
			"melee"
		], 
		"name": "Blighted Headsman", 
		"desc": "Pick out the weakest enemy within reach: {weaponDamage} weapon damage as poison, {bonus} more if it is below 30% Life. If it dies, {refund} of the cooldown is returned.", 
		"icon": "v_k_exec_poi", 
		"src": "k_exec", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_k_exec_twin", 
			"sp_k_exec_deadly", 
			"sp_k_exec_haste"
		]
	}, 
	"k_squire_fir": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "fire", 
		"reach": 990, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2277, 
				"lv": 76
			}, 
			{
				"a": "others", 
				"pm": 759, 
				"lv": 24, 
				"r": 15
			}
		], 
		"tok": {
			"weaponDamage": [
				22770, 
				760, 
				"%"
			], 
			"areaDamage": [
				7590, 
				240, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"fire"
		], 
		"name": "Blazing Spectral Squire", 
		"desc": "A spectral squire appears, charges your target and strikes it for {weaponDamage} weapon damage - and {areaDamage} to enemies around it. Then it fades.", 
		"icon": "v_k_squire_fir", 
		"src": "k_squire", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_k_squire_pack", 
			"sp_k_squire_horde", 
			"sp_k_squire_thrift"
		], 
		"flash": true
	}, 
	"k_squire_lig": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "lightning", 
		"reach": 990, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2277, 
				"lv": 76
			}, 
			{
				"a": "others", 
				"pm": 759, 
				"lv": 24, 
				"r": 15
			}
		], 
		"tok": {
			"weaponDamage": [
				22770, 
				760, 
				"%"
			], 
			"areaDamage": [
				7590, 
				240, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"lightning"
		], 
		"name": "Galvanic Spectral Squire", 
		"desc": "A spectral squire appears, charges your target and strikes it for {weaponDamage} weapon damage - and {areaDamage} to enemies around it. Then it fades.", 
		"icon": "v_k_squire_lig", 
		"src": "k_squire", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_k_squire_pack", 
			"sp_k_squire_horde", 
			"sp_k_squire_thrift"
		], 
		"flash": true
	}, 
	"k_squire_col": {
		"cls": "knight", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2277, 
				"lv": 76
			}, 
			{
				"a": "others", 
				"pm": 759, 
				"lv": 24, 
				"r": 15
			}
		], 
		"tok": {
			"weaponDamage": [
				22770, 
				760, 
				"%"
			], 
			"areaDamage": [
				7590, 
				240, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"cold"
		], 
		"name": "Glacial Spectral Squire", 
		"desc": "A spectral squire appears, charges your target and strikes it for {weaponDamage} weapon damage - and {areaDamage} to enemies around it. Then it fades.", 
		"icon": "v_k_squire_col", 
		"src": "k_squire", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_k_squire_pack", 
			"sp_k_squire_horde", 
			"sp_k_squire_thrift"
		], 
		"flash": true
	}, 
	"k_legion_col": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 28, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			10000, 
			1200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 380, 
				"lv": 13, 
				"n": 3
			}
		], 
		"tok": {
			"weaponDamage": [
				3800, 
				133, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"cold", 
			"duration"
		], 
		"name": "Glacial Phantom Legion", 
		"desc": "A legion of phantom blades fights beside you for {duration}. Every 1.2 seconds three of them strike random enemies for {weaponDamage} weapon damage as cold each.", 
		"icon": "v_k_legion_col", 
		"src": "k_legion", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_k_legion_feral", 
			"sp_k_legion_enduring", 
			"sp_k_legion_haste"
		]
	}, 
	"k_legion_poi": {
		"cls": "knight", 
		"kind": "special", 
		"lvl": 28, 
		"type": "poison", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			10000, 
			1200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 380, 
				"lv": 13, 
				"n": 3
			}
		], 
		"tok": {
			"weaponDamage": [
				3800, 
				133, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"poison", 
			"duration"
		], 
		"name": "Blighted Phantom Legion", 
		"desc": "A legion of phantom blades fights beside you for {duration}. Every 1.2 seconds three of them strike random enemies for {weaponDamage} weapon damage as poison each.", 
		"icon": "v_k_legion_poi", 
		"src": "k_legion", 
		"fam": "knight", 
		"wt": [
			"sword", 
			"greatsword", 
			"mace", 
			"spear"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_k_legion_feral", 
			"sp_k_legion_enduring", 
			"sp_k_legion_haste"
		]
	}, 
	"r_quick_fir": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "fire", 
		"reach": 100, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 855, 
				"lv": 28, 
				"st": [
					[
						"mark", 
						3000, 
						100, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8550, 
				285, 
				"%"
			], 
			"chance": [
				3000, 
				100, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"attack", 
			"projectile"
		], 
		"name": "Blazing Quickshot", 
		"desc": "Loose an arrow for {weaponDamage} weapon damage as fire. {chance} chance to Mark the target.", 
		"icon": "v_r_quick_fir", 
		"src": "r_quick", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_quick_twin", 
			"sp_r_quick_affliction", 
			"sp_r_quick_ruin"
		]
	}, 
	"r_quick_lig": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "lightning", 
		"reach": 100, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 855, 
				"lv": 28, 
				"st": [
					[
						"mark", 
						3000, 
						100, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8550, 
				285, 
				"%"
			], 
			"chance": [
				3000, 
				100, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"lightning", 
			"attack", 
			"projectile"
		], 
		"name": "Galvanic Quickshot", 
		"desc": "Loose an arrow for {weaponDamage} weapon damage as lightning. {chance} chance to Mark the target.", 
		"icon": "v_r_quick_lig", 
		"src": "r_quick", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"lightning", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_quick_twin", 
			"sp_r_quick_affliction", 
			"sp_r_quick_ruin"
		]
	}, 
	"r_quick_col": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "cold", 
		"reach": 100, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 855, 
				"lv": 28, 
				"st": [
					[
						"mark", 
						3000, 
						100, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8550, 
				285, 
				"%"
			], 
			"chance": [
				3000, 
				100, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"attack", 
			"projectile"
		], 
		"name": "Glacial Quickshot", 
		"desc": "Loose an arrow for {weaponDamage} weapon damage as cold. {chance} chance to Mark the target.", 
		"icon": "v_r_quick_col", 
		"src": "r_quick", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_quick_twin", 
			"sp_r_quick_affliction", 
			"sp_r_quick_ruin"
		]
	}, 
	"r_split_col": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 9, 
		"type": "cold", 
		"reach": 100, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "chain", 
				"pm": 665, 
				"lv": 23, 
				"r": 30, 
				"n": 3, 
				"fall": 60
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"attack", 
			"projectile", 
			"aoe"
		], 
		"name": "Glacial Splinter Shot", 
		"desc": "The arrow hits for {weaponDamage} weapon damage as cold, splinters, and leaps to up to two more enemies - each leap hits for 60% of the last.", 
		"icon": "v_r_split_col", 
		"src": "r_split", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"basic", 
			"chain", 
			"cold", 
			"damage", 
			"gain", 
			"hits"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_split_arc", 
			"sp_r_split_twin", 
			"sp_r_split_deadly"
		]
	}, 
	"r_split_poi": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 9, 
		"type": "poison", 
		"reach": 100, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "chain", 
				"pm": 665, 
				"lv": 23, 
				"r": 30, 
				"n": 3, 
				"fall": 60
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"poison", 
			"attack", 
			"projectile", 
			"aoe"
		], 
		"name": "Blighted Splinter Shot", 
		"desc": "The arrow hits for {weaponDamage} weapon damage as poison, splinters, and leaps to up to two more enemies - each leap hits for 60% of the last.", 
		"icon": "v_r_split_poi", 
		"src": "r_split", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"basic", 
			"chain", 
			"damage", 
			"gain", 
			"hits", 
			"poison"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_split_arc", 
			"sp_r_split_twin", 
			"sp_r_split_deadly"
		]
	}, 
	"r_split_fir": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 9, 
		"type": "fire", 
		"reach": 100, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "chain", 
				"pm": 665, 
				"lv": 23, 
				"r": 30, 
				"n": 3, 
				"fall": 60
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"attack", 
			"projectile", 
			"aoe"
		], 
		"name": "Blazing Splinter Shot", 
		"desc": "The arrow hits for {weaponDamage} weapon damage as fire, splinters, and leaps to up to two more enemies - each leap hits for 60% of the last.", 
		"icon": "v_r_split_fir", 
		"src": "r_split", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"basic", 
			"chain", 
			"damage", 
			"fire", 
			"gain", 
			"hits"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_split_arc", 
			"sp_r_split_twin", 
			"sp_r_split_deadly"
		]
	}, 
	"r_thorn_phy": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "physical", 
		"reach": 100, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 950, 
				"lv": 33, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				332, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"projectile"
		], 
		"name": "Iron Thornhead", 
		"desc": "A barbed arrow for {weaponDamage} weapon damage that leaves two stacks of Bleeding.", 
		"icon": "v_r_thorn_phy", 
		"src": "r_thorn", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_thorn_affliction", 
			"sp_r_thorn_twin", 
			"sp_r_thorn_ruin"
		]
	}, 
	"r_thorn_col": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "cold", 
		"reach": 100, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 950, 
				"lv": 33, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				332, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"attack", 
			"projectile"
		], 
		"name": "Glacial Thornhead", 
		"desc": "A barbed arrow for {weaponDamage} weapon damage as cold that leaves two stacks of Chilled.", 
		"icon": "v_r_thorn_col", 
		"src": "r_thorn", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_thorn_affliction", 
			"sp_r_thorn_twin", 
			"sp_r_thorn_ruin"
		]
	}, 
	"r_thorn_fir": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "fire", 
		"reach": 100, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 950, 
				"lv": 33, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				332, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"attack", 
			"projectile"
		], 
		"name": "Blazing Thornhead", 
		"desc": "A barbed arrow for {weaponDamage} weapon damage as fire that leaves two stacks of Burning.", 
		"icon": "v_r_thorn_fir", 
		"src": "r_thorn", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_thorn_affliction", 
			"sp_r_thorn_twin", 
			"sp_r_thorn_ruin"
		]
	}, 
	"r_gale_col": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "cold", 
		"reach": 100, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"knock": [
			60, 
			2
		], 
		"hits": [
			{
				"a": "all", 
				"pm": 522, 
				"lv": 19, 
				"vs": [
					[
						"e:far", 
						2500
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5225, 
				190, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"cold", 
			"attack", 
			"projectile"
		], 
		"name": "Glacial Gale Arrow", 
		"desc": "A shot that tears through every enemy in its path for {weaponDamage} weapon damage as cold and shoves them back. Enemies farther than 6 m take {bonus} more.", 
		"icon": "v_r_gale_col", 
		"src": "r_gale", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"knock"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_gale_twin", 
			"sp_r_gale_wide", 
			"sp_r_gale_ruin"
		]
	}, 
	"r_gale_poi": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "poison", 
		"reach": 100, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"knock": [
			60, 
			2
		], 
		"hits": [
			{
				"a": "all", 
				"pm": 522, 
				"lv": 19, 
				"vs": [
					[
						"e:far", 
						2500
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5225, 
				190, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"poison", 
			"attack", 
			"projectile"
		], 
		"name": "Blighted Gale Arrow", 
		"desc": "A shot that tears through every enemy in its path for {weaponDamage} weapon damage as poison and shoves them back. Enemies farther than 6 m take {bonus} more.", 
		"icon": "v_r_gale_poi", 
		"src": "r_gale", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"knock", 
			"poison"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_gale_twin", 
			"sp_r_gale_wide", 
			"sp_r_gale_ruin"
		]
	}, 
	"r_gale_fir": {
		"cls": "ranger", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "fire", 
		"reach": 100, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"knock": [
			60, 
			2
		], 
		"hits": [
			{
				"a": "all", 
				"pm": 522, 
				"lv": 19, 
				"vs": [
					[
						"e:far", 
						2500
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				5225, 
				190, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"fire", 
			"attack", 
			"projectile"
		], 
		"name": "Blazing Gale Arrow", 
		"desc": "A shot that tears through every enemy in its path for {weaponDamage} weapon damage as fire and shoves them back. Enemies farther than 6 m take {bonus} more.", 
		"icon": "v_r_gale_fir", 
		"src": "r_gale", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"knock"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_gale_twin", 
			"sp_r_gale_wide", 
			"sp_r_gale_ruin"
		]
	}, 
	"r_dead_fir": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "fire", 
		"reach": 110, 
		"gain": 0, 
		"cost": 50, 
		"cd": 500, 
		"stand": 400, 
		"cast": 110, 
		"hits": [
			{
				"a": "t", 
				"pm": 3040, 
				"lv": 95, 
				"eat": [
					"mark", 
					3500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				30400, 
				950, 
				"%"
			], 
			"bonus": [
				3500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"fire", 
			"attack", 
			"projectile"
		], 
		"name": "Blazing Deadeye", 
		"desc": "Take aim and release: {weaponDamage} weapon damage as fire. Consumes the target's Marks - each adds {bonus} damage.", 
		"icon": "v_r_dead_fir", 
		"src": "r_dead", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"cd", 
			"cost", 
			"damage", 
			"eat", 
			"fire", 
			"hits", 
			"strong"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_dead_twin", 
			"sp_r_dead_devour", 
			"sp_r_dead_deadly"
		]
	}, 
	"r_dead_lig": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "lightning", 
		"reach": 110, 
		"gain": 0, 
		"cost": 50, 
		"cd": 500, 
		"stand": 400, 
		"cast": 110, 
		"hits": [
			{
				"a": "t", 
				"pm": 3040, 
				"lv": 95, 
				"eat": [
					"mark", 
					3500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				30400, 
				950, 
				"%"
			], 
			"bonus": [
				3500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"lightning", 
			"attack", 
			"projectile"
		], 
		"name": "Galvanic Deadeye", 
		"desc": "Take aim and release: {weaponDamage} weapon damage as lightning. Consumes the target's Marks - each adds {bonus} damage.", 
		"icon": "v_r_dead_lig", 
		"src": "r_dead", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"cd", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"lightning", 
			"strong"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_dead_twin", 
			"sp_r_dead_devour", 
			"sp_r_dead_deadly"
		]
	}, 
	"r_dead_col": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "cold", 
		"reach": 110, 
		"gain": 0, 
		"cost": 50, 
		"cd": 500, 
		"stand": 400, 
		"cast": 110, 
		"hits": [
			{
				"a": "t", 
				"pm": 3040, 
				"lv": 95, 
				"eat": [
					"mark", 
					3500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				30400, 
				950, 
				"%"
			], 
			"bonus": [
				3500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"cold", 
			"attack", 
			"projectile"
		], 
		"name": "Glacial Deadeye", 
		"desc": "Take aim and release: {weaponDamage} weapon damage as cold. Consumes the target's Marks - each adds {bonus} damage.", 
		"icon": "v_r_dead_col", 
		"src": "r_dead", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"cd", 
			"cold", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"strong"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_dead_twin", 
			"sp_r_dead_devour", 
			"sp_r_dead_deadly"
		]
	}, 
	"r_keg_lig": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 22, 
		"type": "lightning", 
		"reach": 100, 
		"gain": 0, 
		"cost": 60, 
		"cd": 1000, 
		"stand": 0, 
		"cast": 100, 
		"zone": [
			1200, 
			1200
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 2280, 
				"lv": 76, 
				"r": 30, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22800, 
				760, 
				"%"
			], 
			"delay": [
				12000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"strong", 
			"lightning", 
			"aoe", 
			"attack", 
			"projectile", 
			"duration"
		], 
		"name": "Galvanic Powder Keg", 
		"desc": "Lob a keg at the target. After {delay} it blows: {weaponDamage} weapon damage as lightning to everything within 3 m, and it all burns.", 
		"icon": "v_r_keg_lig", 
		"src": "r_keg", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_r_keg_second_field", 
			"sp_r_keg_linger", 
			"sp_r_keg_haste"
		]
	}, 
	"r_keg_phy": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 22, 
		"type": "physical", 
		"reach": 100, 
		"gain": 0, 
		"cost": 60, 
		"cd": 1000, 
		"stand": 0, 
		"cast": 100, 
		"zone": [
			1200, 
			1200
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 2280, 
				"lv": 76, 
				"r": 30, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22800, 
				760, 
				"%"
			], 
			"delay": [
				12000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"strong", 
			"physical", 
			"aoe", 
			"attack", 
			"projectile", 
			"duration"
		], 
		"name": "Iron Powder Keg", 
		"desc": "Lob a keg at the target. After {delay} it blows: {weaponDamage} weapon damage to everything within 3 m, and it all burns.", 
		"icon": "v_r_keg_phy", 
		"src": "r_keg", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_r_keg_second_field", 
			"sp_r_keg_linger", 
			"sp_r_keg_haste"
		]
	}, 
	"r_keg_col": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 22, 
		"type": "cold", 
		"reach": 100, 
		"gain": 0, 
		"cost": 60, 
		"cd": 1000, 
		"stand": 0, 
		"cast": 100, 
		"zone": [
			1200, 
			1200
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 2280, 
				"lv": 76, 
				"r": 30, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22800, 
				760, 
				"%"
			], 
			"delay": [
				12000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"strong", 
			"cold", 
			"aoe", 
			"attack", 
			"projectile", 
			"duration"
		], 
		"name": "Glacial Powder Keg", 
		"desc": "Lob a keg at the target. After {delay} it blows: {weaponDamage} weapon damage as cold to everything within 3 m, and it all burns.", 
		"icon": "v_r_keg_col", 
		"src": "r_keg", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_r_keg_second_field", 
			"sp_r_keg_linger", 
			"sp_r_keg_haste"
		]
	}, 
	"r_sting_fir": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "fire", 
		"reach": 100, 
		"gain": 0, 
		"cost": 65, 
		"cd": 750, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2850, 
				"lv": 90, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						3, 
						""
					]
				], 
				"burst": [
					"burn", 
					16000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				28500, 
				902, 
				"%"
			], 
			"bonus": [
				6000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"fire", 
			"attack", 
			"projectile"
		], 
		"name": "Blazing Kiss", 
		"desc": "A bolt for {weaponDamage} weapon damage as fire that makes the venom strike at once: the target's Burning is used up, and everything it still had to deal lands immediately, {bonus} stronger. Then the bolt leaves three fresh stacks.", 
		"icon": "v_r_sting_fir", 
		"src": "r_sting", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"burst", 
			"cd", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_sting_affliction", 
			"sp_r_sting_twin", 
			"sp_r_sting_deadly"
		]
	}, 
	"r_sting_lig": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "lightning", 
		"reach": 100, 
		"gain": 0, 
		"cost": 65, 
		"cd": 750, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2850, 
				"lv": 90, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						3, 
						""
					]
				], 
				"burst": [
					"static", 
					16000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				28500, 
				902, 
				"%"
			], 
			"bonus": [
				6000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"lightning", 
			"attack", 
			"projectile"
		], 
		"name": "Galvanic Kiss", 
		"desc": "A bolt for {weaponDamage} weapon damage as lightning that makes the venom strike at once: the target's Charged is used up, and everything it still had to deal lands immediately, {bonus} stronger. Then the bolt leaves three fresh stacks.", 
		"icon": "v_r_sting_lig", 
		"src": "r_sting", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"burst", 
			"cd", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_sting_affliction", 
			"sp_r_sting_twin", 
			"sp_r_sting_deadly"
		]
	}, 
	"r_sting_phy": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "physical", 
		"reach": 100, 
		"gain": 0, 
		"cost": 65, 
		"cd": 750, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2850, 
				"lv": 90, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						3, 
						""
					]
				], 
				"burst": [
					"bleed", 
					16000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				28500, 
				902, 
				"%"
			], 
			"bonus": [
				6000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"physical", 
			"attack", 
			"projectile"
		], 
		"name": "Iron Kiss", 
		"desc": "A bolt for {weaponDamage} weapon damage that makes the venom strike at once: the target's Bleeding is used up, and everything it still had to deal lands immediately, {bonus} stronger. Then the bolt leaves three fresh stacks.", 
		"icon": "v_r_sting_phy", 
		"src": "r_sting", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"burst", 
			"cd", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"projectile"
		], 
		"sups": [
			"sp_r_sting_affliction", 
			"sp_r_sting_twin", 
			"sp_r_sting_deadly"
		]
	}, 
	"r_hawk_col": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 18, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			12000, 
			1400
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 665, 
				"lv": 23, 
				"st": [
					[
						"mark", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"duration"
		], 
		"name": "Glacial Skyhunter", 
		"desc": "Call your sky hunter, a great dusk bat, for {duration}. It dives at a random enemy every 1.4 seconds for {weaponDamage} weapon damage as cold and Marks it.", 
		"icon": "v_r_hawk_col", 
		"src": "r_hawk", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_r_hawk_pack", 
			"sp_r_hawk_enduring", 
			"sp_r_hawk_deadly"
		]
	}, 
	"r_hawk_poi": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 18, 
		"type": "poison", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			12000, 
			1400
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 665, 
				"lv": 23, 
				"st": [
					[
						"mark", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"duration"
		], 
		"name": "Blighted Skyhunter", 
		"desc": "Call your sky hunter, a great dusk bat, for {duration}. It dives at a random enemy every 1.4 seconds for {weaponDamage} weapon damage as poison and Marks it.", 
		"icon": "v_r_hawk_poi", 
		"src": "r_hawk", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_r_hawk_pack", 
			"sp_r_hawk_enduring", 
			"sp_r_hawk_deadly"
		]
	}, 
	"r_rain_fir": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 34, 
		"type": "fire", 
		"reach": 115, 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"cast": 115, 
		"zone": [
			5000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 665, 
				"lv": 20, 
				"r": 30, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				209, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"fire", 
			"aoe", 
			"trap", 
			"attack", 
			"projectile", 
			"duration"
		], 
		"name": "Blazing Thornfall", 
		"desc": "Barbs rain on the target area for {duration}: every half second {weaponDamage} weapon damage as fire within 3 m, and everything there is Burning.", 
		"icon": "v_r_rain_fir", 
		"src": "r_rain", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_r_rain_second_field", 
			"sp_r_rain_linger", 
			"sp_r_rain_deadly"
		]
	}, 
	"r_rain_lig": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 34, 
		"type": "lightning", 
		"reach": 115, 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"cast": 115, 
		"zone": [
			5000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 665, 
				"lv": 20, 
				"r": 30, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				209, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"lightning", 
			"aoe", 
			"trap", 
			"attack", 
			"projectile", 
			"duration"
		], 
		"name": "Galvanic Thornfall", 
		"desc": "Barbs rain on the target area for {duration}: every half second {weaponDamage} weapon damage as lightning within 3 m, and everything there is Charged.", 
		"icon": "v_r_rain_lig", 
		"src": "r_rain", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"lightning", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_r_rain_second_field", 
			"sp_r_rain_linger", 
			"sp_r_rain_deadly"
		]
	}, 
	"r_kill_col": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 50, 
		"type": "cold", 
		"reach": 120, 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"cast": 120, 
		"hits": [
			{
				"a": "all", 
				"pm": 950, 
				"lv": 28, 
				"st": [
					[
						"mark", 
						10000, 
						0, 
						3, 
						""
					], 
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				285, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"aoe", 
			"cold", 
			"attack", 
			"projectile"
		], 
		"name": "Glacial Killzone", 
		"desc": "Call the shot: every enemy within 12 m takes {weaponDamage} weapon damage as cold, gains three Marks and is Dazed.", 
		"icon": "v_r_kill_col", 
		"src": "r_kill", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_kill_affliction", 
			"sp_r_kill_twin", 
			"sp_r_kill_deadly"
		]
	}, 
	"r_kill_poi": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 50, 
		"type": "poison", 
		"reach": 120, 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"cast": 120, 
		"hits": [
			{
				"a": "all", 
				"pm": 950, 
				"lv": 28, 
				"st": [
					[
						"mark", 
						10000, 
						0, 
						3, 
						""
					], 
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				285, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"aoe", 
			"poison", 
			"attack", 
			"projectile"
		], 
		"name": "Blighted Killzone", 
		"desc": "Call the shot: every enemy within 12 m takes {weaponDamage} weapon damage as poison, gains three Marks and is Dazed.", 
		"icon": "v_r_kill_poi", 
		"src": "r_kill", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_r_kill_affliction", 
			"sp_r_kill_twin", 
			"sp_r_kill_deadly"
		]
	}, 
	"r_ballista_fir": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "fire", 
		"reach": 990, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2658, 
				"lv": 90
			}, 
			{
				"a": "others", 
				"pm": 570, 
				"lv": 19, 
				"r": 20
			}
		], 
		"tok": {
			"weaponDamage": [
				26580, 
				900, 
				"%"
			], 
			"areaDamage": [
				5700, 
				190, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"fire", 
			"aoe"
		], 
		"name": "Blazing Ballista", 
		"desc": "A ballista rolls out beside you and fires one heavy bolt: {weaponDamage} weapon damage to your target and {areaDamage} to enemies behind it. Then it is gone.", 
		"icon": "v_r_ballista_fir", 
		"src": "r_ballista", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"strong", 
			"summon"
		], 
		"props": [
			"aoe", 
			"summon"
		], 
		"sups": [
			"sp_r_ballista_pack", 
			"sp_r_ballista_feral", 
			"sp_r_ballista_thrift"
		], 
		"flash": true
	}, 
	"r_ballista_lig": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "lightning", 
		"reach": 990, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2658, 
				"lv": 90
			}, 
			{
				"a": "others", 
				"pm": 570, 
				"lv": 19, 
				"r": 20
			}
		], 
		"tok": {
			"weaponDamage": [
				26580, 
				900, 
				"%"
			], 
			"areaDamage": [
				5700, 
				190, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"lightning", 
			"aoe"
		], 
		"name": "Galvanic Ballista", 
		"desc": "A ballista rolls out beside you and fires one heavy bolt: {weaponDamage} weapon damage to your target and {areaDamage} to enemies behind it. Then it is gone.", 
		"icon": "v_r_ballista_lig", 
		"src": "r_ballista", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"strong", 
			"summon"
		], 
		"props": [
			"aoe", 
			"summon"
		], 
		"sups": [
			"sp_r_ballista_pack", 
			"sp_r_ballista_feral", 
			"sp_r_ballista_thrift"
		], 
		"flash": true
	}, 
	"r_ballista_col": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2658, 
				"lv": 90
			}, 
			{
				"a": "others", 
				"pm": 570, 
				"lv": 19, 
				"r": 20
			}
		], 
		"tok": {
			"weaponDamage": [
				26580, 
				900, 
				"%"
			], 
			"areaDamage": [
				5700, 
				190, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"cold", 
			"aoe"
		], 
		"name": "Glacial Ballista", 
		"desc": "A ballista rolls out beside you and fires one heavy bolt: {weaponDamage} weapon damage to your target and {areaDamage} to enemies behind it. Then it is gone.", 
		"icon": "v_r_ballista_col", 
		"src": "r_ballista", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"strong", 
			"summon"
		], 
		"props": [
			"aoe", 
			"summon"
		], 
		"sups": [
			"sp_r_ballista_pack", 
			"sp_r_ballista_feral", 
			"sp_r_ballista_thrift"
		], 
		"flash": true
	}, 
	"r_ballista_poi": {
		"cls": "ranger", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "poison", 
		"reach": 990, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 2658, 
				"lv": 90
			}, 
			{
				"a": "others", 
				"pm": 570, 
				"lv": 19, 
				"r": 20
			}
		], 
		"tok": {
			"weaponDamage": [
				26580, 
				900, 
				"%"
			], 
			"areaDamage": [
				5700, 
				190, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"poison", 
			"aoe"
		], 
		"name": "Blighted Ballista", 
		"desc": "A ballista rolls out beside you and fires one heavy bolt: {weaponDamage} weapon damage to your target and {areaDamage} to enemies behind it. Then it is gone.", 
		"icon": "v_r_ballista_poi", 
		"src": "r_ballista", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"poison", 
			"cost", 
			"damage", 
			"hits", 
			"strong", 
			"summon"
		], 
		"props": [
			"aoe", 
			"summon"
		], 
		"sups": [
			"sp_r_ballista_pack", 
			"sp_r_ballista_feral", 
			"sp_r_ballista_thrift"
		], 
		"flash": true
	}, 
	"r_bear_col": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 28, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			15000, 
			2000
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 1235, 
				"lv": 42, 
				"r": 20, 
				"st": [
					[
						"stun", 
						2500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				12350, 
				427, 
				"%"
			], 
			"duration": [
				150000, 
				0, 
				"s"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"cold", 
			"aoe", 
			"duration"
		], 
		"name": "Glacial Treant Guardian", 
		"desc": "An ancient treant walks beside you for {duration}. Every 2 seconds it smashes your target and everything within 2 m for {weaponDamage} weapon damage as cold, with a {chance} chance to Stun.", 
		"icon": "v_r_bear_col", 
		"src": "r_bear", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"aoe", 
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_r_bear_enduring", 
			"sp_r_bear_pack", 
			"sp_r_bear_deadly"
		]
	}, 
	"r_bear_poi": {
		"cls": "ranger", 
		"kind": "special", 
		"lvl": 28, 
		"type": "poison", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 30000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			15000, 
			2000
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 1235, 
				"lv": 42, 
				"r": 20, 
				"st": [
					[
						"stun", 
						2500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				12350, 
				427, 
				"%"
			], 
			"duration": [
				150000, 
				0, 
				"s"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"poison", 
			"aoe", 
			"duration"
		], 
		"name": "Blighted Treant Guardian", 
		"desc": "An ancient treant walks beside you for {duration}. Every 2 seconds it smashes your target and everything within 2 m for {weaponDamage} weapon damage as poison, with a {chance} chance to Stun.", 
		"icon": "v_r_bear_poi", 
		"src": "r_bear", 
		"fam": "ranger", 
		"wt": [
			"bow"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"aoe", 
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_r_bear_enduring", 
			"sp_r_bear_pack", 
			"sp_r_bear_deadly"
		]
	}, 
	"m_cinder_col": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "cold", 
		"reach": 85, 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 760, 
				"lv": 25, 
				"st": [
					[
						"chill", 
						4000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7600, 
				256, 
				"%"
			], 
			"chance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"spell", 
			"projectile"
		], 
		"name": "Glacial Cinder", 
		"desc": "Flick a cinder at the target for {weaponDamage} weapon damage as cold. {chance} chance to set it Chilled.", 
		"icon": "v_m_cinder_col", 
		"src": "m_cinder", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_m_cinder_affliction", 
			"sp_m_cinder_twin", 
			"sp_m_cinder_ruin"
		]
	}, 
	"m_cinder_poi": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "poison", 
		"reach": 85, 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 760, 
				"lv": 25, 
				"st": [
					[
						"poison", 
						4000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7600, 
				256, 
				"%"
			], 
			"chance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"poison", 
			"spell", 
			"projectile"
		], 
		"name": "Blighted Cinder", 
		"desc": "Flick a cinder at the target for {weaponDamage} weapon damage as poison. {chance} chance to set it Poisoned.", 
		"icon": "v_m_cinder_poi", 
		"src": "m_cinder", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"poison", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_m_cinder_affliction", 
			"sp_m_cinder_twin", 
			"sp_m_cinder_ruin"
		]
	}, 
	"m_cinder_lig": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "lightning", 
		"reach": 85, 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 760, 
				"lv": 25, 
				"st": [
					[
						"static", 
						4000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7600, 
				256, 
				"%"
			], 
			"chance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"lightning", 
			"spell", 
			"projectile"
		], 
		"name": "Galvanic Cinder", 
		"desc": "Flick a cinder at the target for {weaponDamage} weapon damage as lightning. {chance} chance to set it Charged.", 
		"icon": "v_m_cinder_lig", 
		"src": "m_cinder", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"lightning", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_m_cinder_affliction", 
			"sp_m_cinder_twin", 
			"sp_m_cinder_ruin"
		]
	}, 
	"m_rime_poi": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "poison", 
		"reach": 85, 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 807, 
				"lv": 28, 
				"st": [
					[
						"poison", 
						5000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8075, 
				285, 
				"%"
			], 
			"chance": [
				5000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"poison", 
			"spell", 
			"projectile"
		], 
		"name": "Blighted Rimeshard", 
		"desc": "A shard of rime for {weaponDamage} weapon damage as poison. {chance} chance to leave the target Poisoned.", 
		"icon": "v_m_rime_poi", 
		"src": "m_rime", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"poison", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_m_rime_affliction", 
			"sp_m_rime_twin", 
			"sp_m_rime_deadly"
		]
	}, 
	"m_rime_fir": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "fire", 
		"reach": 85, 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 807, 
				"lv": 28, 
				"st": [
					[
						"burn", 
						5000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8075, 
				285, 
				"%"
			], 
			"chance": [
				5000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"spell", 
			"projectile"
		], 
		"name": "Blazing Rimeshard", 
		"desc": "A shard of rime for {weaponDamage} weapon damage as fire. {chance} chance to leave the target Burning.", 
		"icon": "v_m_rime_fir", 
		"src": "m_rime", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_m_rime_affliction", 
			"sp_m_rime_twin", 
			"sp_m_rime_deadly"
		]
	}, 
	"m_rime_lig": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "lightning", 
		"reach": 85, 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 85, 
		"hits": [
			{
				"a": "t", 
				"pm": 807, 
				"lv": 28, 
				"st": [
					[
						"static", 
						5000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8075, 
				285, 
				"%"
			], 
			"chance": [
				5000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"lightning", 
			"spell", 
			"projectile"
		], 
		"name": "Galvanic Rimeshard", 
		"desc": "A shard of rime for {weaponDamage} weapon damage as lightning. {chance} chance to leave the target Charged.", 
		"icon": "v_m_rime_lig", 
		"src": "m_rime", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"lightning", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile"
		], 
		"sups": [
			"sp_m_rime_affliction", 
			"sp_m_rime_twin", 
			"sp_m_rime_deadly"
		]
	}, 
	"m_arc_poi": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "poison", 
		"reach": 80, 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 80, 
		"hits": [
			{
				"a": "chain", 
				"pm": 617, 
				"lv": 20, 
				"r": 35, 
				"n": 3, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"fall": 70
			}
		], 
		"tok": {
			"weaponDamage": [
				6175, 
				209, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"poison", 
			"spell", 
			"projectile", 
			"aoe"
		], 
		"name": "Blighted Arc", 
		"desc": "Lightning strikes the target for {weaponDamage} weapon damage and arcs to up to two more enemies - each arc at 70% of the last. Everything it touches is Poisoned.", 
		"icon": "v_m_arc_poi", 
		"src": "m_arc", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"basic", 
			"chain", 
			"damage", 
			"gain", 
			"hits", 
			"poison", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_m_arc_arc", 
			"sp_m_arc_affliction", 
			"sp_m_arc_ruin"
		]
	}, 
	"m_arc_fir": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "fire", 
		"reach": 80, 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 80, 
		"hits": [
			{
				"a": "chain", 
				"pm": 617, 
				"lv": 20, 
				"r": 35, 
				"n": 3, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"fall": 70
			}
		], 
		"tok": {
			"weaponDamage": [
				6175, 
				209, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"spell", 
			"projectile", 
			"aoe"
		], 
		"name": "Blazing Arc", 
		"desc": "Lightning strikes the target for {weaponDamage} weapon damage and arcs to up to two more enemies - each arc at 70% of the last. Everything it touches is Burning.", 
		"icon": "v_m_arc_fir", 
		"src": "m_arc", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"basic", 
			"chain", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_m_arc_arc", 
			"sp_m_arc_affliction", 
			"sp_m_arc_ruin"
		]
	}, 
	"m_arc_phy": {
		"cls": "mage", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "physical", 
		"reach": 80, 
		"gain": 9, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 80, 
		"hits": [
			{
				"a": "chain", 
				"pm": 617, 
				"lv": 20, 
				"r": 35, 
				"n": 3, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"fall": 70
			}
		], 
		"tok": {
			"weaponDamage": [
				6175, 
				209, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"physical", 
			"spell", 
			"projectile", 
			"aoe"
		], 
		"name": "Iron Arc", 
		"desc": "Lightning strikes the target for {weaponDamage} weapon damage and arcs to up to two more enemies - each arc at 70% of the last. Everything it touches is Bleeding.", 
		"icon": "v_m_arc_phy", 
		"src": "m_arc", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"basic", 
			"chain", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"spell", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_m_arc_arc", 
			"sp_m_arc_affliction", 
			"sp_m_arc_ruin"
		]
	}, 
	"m_pyre_col": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "cold", 
		"reach": 85, 
		"gain": 0, 
		"cost": 70, 
		"cd": 1500, 
		"stand": 300, 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2375, 
				"lv": 79, 
				"r": 25, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				23750, 
				794, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"cold", 
			"aoe", 
			"spell"
		], 
		"name": "Glacial Pyre", 
		"desc": "A pillar of cold under the target: {weaponDamage} weapon damage as cold within 2.5 m, and everything it touches is Chilled.", 
		"icon": "v_m_pyre_col", 
		"src": "m_pyre", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_pyre_affliction", 
			"sp_m_pyre_wide", 
			"sp_m_pyre_deadly"
		]
	}, 
	"m_pyre_poi": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "poison", 
		"reach": 85, 
		"gain": 0, 
		"cost": 70, 
		"cd": 1500, 
		"stand": 300, 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2375, 
				"lv": 79, 
				"r": 25, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				23750, 
				794, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"poison", 
			"aoe", 
			"spell"
		], 
		"name": "Blighted Pyre", 
		"desc": "A pillar of poison under the target: {weaponDamage} weapon damage as poison within 2.5 m, and everything it touches is Poisoned.", 
		"icon": "v_m_pyre_poi", 
		"src": "m_pyre", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cost", 
			"damage", 
			"hits", 
			"poison", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_pyre_affliction", 
			"sp_m_pyre_wide", 
			"sp_m_pyre_deadly"
		]
	}, 
	"m_pyre_lig": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "lightning", 
		"reach": 85, 
		"gain": 0, 
		"cost": 70, 
		"cd": 1500, 
		"stand": 300, 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2375, 
				"lv": 79, 
				"r": 25, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				23750, 
				794, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"lightning", 
			"aoe", 
			"spell"
		], 
		"name": "Galvanic Pyre", 
		"desc": "A pillar of lightning under the target: {weaponDamage} weapon damage as lightning within 2.5 m, and everything it touches is Charged.", 
		"icon": "v_m_pyre_lig", 
		"src": "m_pyre", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_pyre_affliction", 
			"sp_m_pyre_wide", 
			"sp_m_pyre_deadly"
		]
	}, 
	"m_clap_poi": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "poison", 
		"reach": 80, 
		"gain": 0, 
		"cost": 50, 
		"cd": 0, 
		"stand": 250, 
		"cast": 80, 
		"hits": [
			{
				"a": "splash", 
				"pm": 1995, 
				"lv": 73, 
				"r": 30, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"stagger", 
						2500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				19950, 
				731, 
				"%"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"poison", 
			"aoe", 
			"spell"
		], 
		"name": "Blighted Stormbreak", 
		"desc": "Thunder breaks over the target: {weaponDamage} weapon damage as poison within 3 m. Everything is Poisoned, with a {chance} chance to be Staggered.", 
		"icon": "v_m_clap_poi", 
		"src": "m_clap", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"poison", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_clap_wide", 
			"sp_m_clap_affliction", 
			"sp_m_clap_thrift"
		]
	}, 
	"m_clap_fir": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "fire", 
		"reach": 80, 
		"gain": 0, 
		"cost": 50, 
		"cd": 0, 
		"stand": 250, 
		"cast": 80, 
		"hits": [
			{
				"a": "splash", 
				"pm": 1995, 
				"lv": 73, 
				"r": 30, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"stagger", 
						2500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				19950, 
				731, 
				"%"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"fire", 
			"aoe", 
			"spell"
		], 
		"name": "Blazing Stormbreak", 
		"desc": "Thunder breaks over the target: {weaponDamage} weapon damage as fire within 3 m. Everything is Burning, with a {chance} chance to be Staggered.", 
		"icon": "v_m_clap_fir", 
		"src": "m_clap", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_clap_wide", 
			"sp_m_clap_affliction", 
			"sp_m_clap_thrift"
		]
	}, 
	"m_clap_phy": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "physical", 
		"reach": 80, 
		"gain": 0, 
		"cost": 50, 
		"cd": 0, 
		"stand": 250, 
		"cast": 80, 
		"hits": [
			{
				"a": "splash", 
				"pm": 1995, 
				"lv": 73, 
				"r": 30, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"stagger", 
						2500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				19950, 
				731, 
				"%"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"physical", 
			"aoe", 
			"spell"
		], 
		"name": "Iron Stormbreak", 
		"desc": "Thunder breaks over the target: {weaponDamage} weapon damage within 3 m. Everything is Bleeding, with a {chance} chance to be Staggered.", 
		"icon": "v_m_clap_phy", 
		"src": "m_clap", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_m_clap_wide", 
			"sp_m_clap_affliction", 
			"sp_m_clap_thrift"
		]
	}, 
	"m_storm_phy": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 18, 
		"type": "physical", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			10000, 
			1000
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 475, 
				"lv": 17, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				4750, 
				171, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"physical", 
			"summon", 
			"duration"
		], 
		"name": "Iron Stormcell", 
		"desc": "A thundercloud follows you for {duration}. Every second it strikes a random enemy for {weaponDamage} weapon damage and leaves it Bleeding.", 
		"icon": "v_m_storm_phy", 
		"src": "m_storm", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_m_storm_feral", 
			"sp_m_storm_pack", 
			"sp_m_storm_deadly"
		]
	}, 
	"m_storm_col": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 18, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			10000, 
			1000
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 475, 
				"lv": 17, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				4750, 
				171, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"cold", 
			"summon", 
			"duration"
		], 
		"name": "Glacial Stormcell", 
		"desc": "A thundercloud follows you for {duration}. Every second it strikes a random enemy for {weaponDamage} weapon damage as cold and leaves it Chilled.", 
		"icon": "v_m_storm_col", 
		"src": "m_storm", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_m_storm_feral", 
			"sp_m_storm_pack", 
			"sp_m_storm_deadly"
		]
	}, 
	"m_blink_poi": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 26, 
		"type": "poison", 
		"reach": 30, 
		"gain": 0, 
		"cost": 0, 
		"cd": 16000, 
		"stand": 0, 
		"cast": 25, 
		"back": 50, 
		"buffs": [
			"phase"
		], 
		"hits": [
			{
				"a": "near", 
				"pm": 1520, 
				"lv": 47, 
				"r": 30
			}
		], 
		"tok": {
			"weaponDamage": [
				15200, 
				475, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"poison", 
			"aoe", 
			"spell", 
			"duration"
		], 
		"name": "Blighted Blink", 
		"desc": "Used when an enemy comes within 2.5 m. The spot you leave discharges for {weaponDamage} weapon damage as poison within 3 m; you reappear 5 m back and nothing can hurt you for 1.5 seconds.", 
		"icon": "v_m_blink_poi", 
		"src": "m_blink", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"buff", 
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special"
		], 
		"props": [
			"spell", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_m_blink_wide", 
			"sp_m_blink_twin", 
			"sp_m_blink_ruin"
		]
	}, 
	"m_blink_fir": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 26, 
		"type": "fire", 
		"reach": 30, 
		"gain": 0, 
		"cost": 0, 
		"cd": 16000, 
		"stand": 0, 
		"cast": 25, 
		"back": 50, 
		"buffs": [
			"phase"
		], 
		"hits": [
			{
				"a": "near", 
				"pm": 1520, 
				"lv": 47, 
				"r": 30
			}
		], 
		"tok": {
			"weaponDamage": [
				15200, 
				475, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"fire", 
			"aoe", 
			"spell", 
			"duration"
		], 
		"name": "Blazing Blink", 
		"desc": "Used when an enemy comes within 2.5 m. The spot you leave discharges for {weaponDamage} weapon damage as fire within 3 m; you reappear 5 m back and nothing can hurt you for 1.5 seconds.", 
		"icon": "v_m_blink_fir", 
		"src": "m_blink", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"buff", 
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special"
		], 
		"props": [
			"spell", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_m_blink_wide", 
			"sp_m_blink_twin", 
			"sp_m_blink_ruin"
		]
	}, 
	"m_meteor_lig": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 34, 
		"type": "lightning", 
		"reach": 100, 
		"gain": 0, 
		"cost": 0, 
		"cd": 22000, 
		"stand": 0, 
		"cast": 100, 
		"zone": [
			1400, 
			1400
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 3990, 
				"lv": 114, 
				"r": 35, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				39900, 
				1140, 
				"%"
			], 
			"delay": [
				14000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"lightning", 
			"aoe", 
			"spell", 
			"duration"
		], 
		"name": "Galvanic Skybreaker", 
		"desc": "Call a burning rock from the sky. After {delay} it lands on the target: {weaponDamage} weapon damage as lightning within 3.5 m, and everything burns.", 
		"icon": "v_m_meteor_lig", 
		"src": "m_meteor", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"lightning", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"spell", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_m_meteor_second_field", 
			"sp_m_meteor_linger", 
			"sp_m_meteor_deadly"
		]
	}, 
	"m_meteor_phy": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 34, 
		"type": "physical", 
		"reach": 100, 
		"gain": 0, 
		"cost": 0, 
		"cd": 22000, 
		"stand": 0, 
		"cast": 100, 
		"zone": [
			1400, 
			1400
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 3990, 
				"lv": 114, 
				"r": 35, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				39900, 
				1140, 
				"%"
			], 
			"delay": [
				14000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"physical", 
			"aoe", 
			"spell", 
			"duration"
		], 
		"name": "Iron Skybreaker", 
		"desc": "Call a burning rock from the sky. After {delay} it lands on the target: {weaponDamage} weapon damage within 3.5 m, and everything burns.", 
		"icon": "v_m_meteor_phy", 
		"src": "m_meteor", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"spell", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_m_meteor_second_field", 
			"sp_m_meteor_linger", 
			"sp_m_meteor_deadly"
		]
	}, 
	"m_imps_col": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2185, 
				"lv": 76, 
				"r": 25, 
				"st": [
					[
						"chill", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				21850, 
				760, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"cold"
		], 
		"name": "Glacial Imp", 
		"desc": "An ember imp leaps out, flies at your target and bursts: {weaponDamage} weapon damage to it and every enemy within 2.5 m.", 
		"icon": "v_m_imps_col", 
		"src": "m_imps", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_m_imps_pack", 
			"sp_m_imps_horde", 
			"sp_m_imps_deadly"
		], 
		"flash": true
	}, 
	"m_imps_poi": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "poison", 
		"reach": 990, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2185, 
				"lv": 76, 
				"r": 25, 
				"st": [
					[
						"poison", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				21850, 
				760, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"poison"
		], 
		"name": "Blighted Imp", 
		"desc": "An ember imp leaps out, flies at your target and bursts: {weaponDamage} weapon damage to it and every enemy within 2.5 m.", 
		"icon": "v_m_imps_poi", 
		"src": "m_imps", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"poison", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_m_imps_pack", 
			"sp_m_imps_horde", 
			"sp_m_imps_deadly"
		], 
		"flash": true
	}, 
	"m_imps_lig": {
		"cls": "mage", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "lightning", 
		"reach": 990, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2185, 
				"lv": 76, 
				"r": 25, 
				"st": [
					[
						"static", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				21850, 
				760, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"lightning"
		], 
		"name": "Galvanic Imp", 
		"desc": "An ember imp leaps out, flies at your target and bursts: {weaponDamage} weapon damage to it and every enemy within 2.5 m.", 
		"icon": "v_m_imps_lig", 
		"src": "m_imps", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_m_imps_pack", 
			"sp_m_imps_horde", 
			"sp_m_imps_deadly"
		], 
		"flash": true
	}, 
	"m_colossus_lig": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 30, 
		"type": "lightning", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 32000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			15000, 
			1800
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 1045, 
				"lv": 38, 
				"r": 25, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				10450, 
				380, 
				"%"
			], 
			"duration": [
				150000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"lightning", 
			"aoe", 
			"duration"
		], 
		"name": "Galvanic Colossus", 
		"desc": "Raise a colossus of living stone and flame for {duration}. Every 1.8 seconds it slams your target and everything within 2.5 m for {weaponDamage} weapon damage as lightning and sets them Charged.", 
		"icon": "v_m_colossus_lig", 
		"src": "m_colossus", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"lightning", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"aoe", 
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_m_colossus_enduring", 
			"sp_m_colossus_pack", 
			"sp_m_colossus_haste"
		]
	}, 
	"m_colossus_phy": {
		"cls": "mage", 
		"kind": "special", 
		"lvl": 30, 
		"type": "physical", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 32000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			15000, 
			1800
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 1045, 
				"lv": 38, 
				"r": 25, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				10450, 
				380, 
				"%"
			], 
			"duration": [
				150000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"physical", 
			"aoe", 
			"duration"
		], 
		"name": "Iron Colossus", 
		"desc": "Raise a colossus of living stone and flame for {duration}. Every 1.8 seconds it slams your target and everything within 2.5 m for {weaponDamage} weapon damage and sets them Bleeding.", 
		"icon": "v_m_colossus_phy", 
		"src": "m_colossus", 
		"fam": "mage", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"aoe", 
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_m_colossus_enduring", 
			"sp_m_colossus_pack", 
			"sp_m_colossus_haste"
		]
	}, 
	"a_fang_fir": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "fire", 
		"reach": 12, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 427, 
				"lv": 14, 
				"n": 2, 
				"st": [
					[
						"burn", 
						2000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				4275, 
				142, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"bleed", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Twin Fang", 
		"desc": "Two quick cuts for {weaponDamage} weapon damage as fire each, each with a {chance} chance to open a Burning wound. Grants 1 Combo.", 
		"icon": "v_a_fang_fir", 
		"src": "a_fang", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_fang_twin", 
			"sp_a_fang_affliction", 
			"sp_a_fang_ruin"
		]
	}, 
	"a_fang_lig": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "lightning", 
		"reach": 12, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 427, 
				"lv": 14, 
				"n": 2, 
				"st": [
					[
						"static", 
						2000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				4275, 
				142, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"lightning", 
			"bleed", 
			"attack", 
			"melee"
		], 
		"name": "Galvanic Twin Fang", 
		"desc": "Two quick cuts for {weaponDamage} weapon damage as lightning each, each with a {chance} chance to open a Charged wound. Grants 1 Combo.", 
		"icon": "v_a_fang_lig", 
		"src": "a_fang", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"lightning", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_fang_twin", 
			"sp_a_fang_affliction", 
			"sp_a_fang_ruin"
		]
	}, 
	"a_fang_col": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "cold", 
		"reach": 12, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 427, 
				"lv": 14, 
				"n": 2, 
				"st": [
					[
						"chill", 
						2000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				4275, 
				142, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"bleed", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Twin Fang", 
		"desc": "Two quick cuts for {weaponDamage} weapon damage as cold each, each with a {chance} chance to open a Chilled wound. Grants 1 Combo.", 
		"icon": "v_a_fang_col", 
		"src": "a_fang", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_fang_twin", 
			"sp_a_fang_affliction", 
			"sp_a_fang_ruin"
		]
	}, 
	"a_open_col": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "cold", 
		"reach": 12, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 760, 
				"lv": 26, 
				"vs": [
					[
						"e:hp>:80", 
						8000
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				7600, 
				266, 
				"%"
			], 
			"bonus": [
				8000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Opener", 
		"desc": "A thrust for {weaponDamage} weapon damage as cold - {bonus} more against enemies above 80% Life. Grants 1 Combo.", 
		"icon": "v_a_open_col", 
		"src": "a_open", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"cold", 
			"damage", 
			"gain", 
			"hits"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_open_twin", 
			"sp_a_open_lasting", 
			"sp_a_open_deadly"
		]
	}, 
	"a_open_poi": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "poison", 
		"reach": 12, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 760, 
				"lv": 26, 
				"vs": [
					[
						"e:hp>:80", 
						8000
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				7600, 
				266, 
				"%"
			], 
			"bonus": [
				8000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"poison", 
			"attack", 
			"melee"
		], 
		"name": "Blighted Opener", 
		"desc": "A thrust for {weaponDamage} weapon damage as poison - {bonus} more against enemies above 80% Life. Grants 1 Combo.", 
		"icon": "v_a_open_poi", 
		"src": "a_open", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"poison"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_open_twin", 
			"sp_a_open_lasting", 
			"sp_a_open_deadly"
		]
	}, 
	"a_open_fir": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "fire", 
		"reach": 12, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 760, 
				"lv": 26, 
				"vs": [
					[
						"e:hp>:80", 
						8000
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				7600, 
				266, 
				"%"
			], 
			"bonus": [
				8000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Opener", 
		"desc": "A thrust for {weaponDamage} weapon damage as fire - {bonus} more against enemies above 80% Life. Grants 1 Combo.", 
		"icon": "v_a_open_fir", 
		"src": "a_open", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"fire", 
			"gain", 
			"hits"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_open_twin", 
			"sp_a_open_lasting", 
			"sp_a_open_deadly"
		]
	}, 
	"a_venom_phy": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "physical", 
		"reach": 12, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 570, 
				"lv": 19, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"gen": [
					"combo", 
					1, 
					"crit"
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				5700, 
				190, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"name": "Iron Fang", 
		"desc": "A coated blade for {weaponDamage} weapon damage that leaves one stack of Bleeding. Grants 1 Combo - 2 on a critical hit.", 
		"icon": "v_a_venom_phy", 
		"src": "a_venom", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_venom_affliction", 
			"sp_a_venom_twin", 
			"sp_a_venom_ruin"
		]
	}, 
	"a_venom_col": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "cold", 
		"reach": 12, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 570, 
				"lv": 19, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"gen": [
					"combo", 
					1, 
					"crit"
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				5700, 
				190, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Fang", 
		"desc": "A coated blade for {weaponDamage} weapon damage as cold that leaves one stack of Chilled. Grants 1 Combo - 2 on a critical hit.", 
		"icon": "v_a_venom_col", 
		"src": "a_venom", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_venom_affliction", 
			"sp_a_venom_twin", 
			"sp_a_venom_ruin"
		]
	}, 
	"a_venom_fir": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "fire", 
		"reach": 12, 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 570, 
				"lv": 19, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"gen": [
					"combo", 
					1, 
					"crit"
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				5700, 
				190, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Fang", 
		"desc": "A coated blade for {weaponDamage} weapon damage as fire that leaves one stack of Burning. Grants 1 Combo - 2 on a critical hit.", 
		"icon": "v_a_venom_fir", 
		"src": "a_venom", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_venom_affliction", 
			"sp_a_venom_twin", 
			"sp_a_venom_ruin"
		]
	}, 
	"a_flurry_col": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "cold", 
		"reach": 40, 
		"gain": 5, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 15, 
		"hits": [
			{
				"a": "rand", 
				"pm": 399, 
				"lv": 13, 
				"n": 3
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				3990, 
				133, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Shade Flurry", 
		"desc": "Three cuts out of the dark, each at a random enemy within 4 m for {weaponDamage} weapon damage as cold. Grants 1 Combo.", 
		"icon": "v_a_flurry_col", 
		"src": "a_flurry", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"cold", 
			"damage", 
			"gain", 
			"hits"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_flurry_twin", 
			"sp_a_flurry_gather", 
			"sp_a_flurry_deadly"
		]
	}, 
	"a_flurry_poi": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "poison", 
		"reach": 40, 
		"gain": 5, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 15, 
		"hits": [
			{
				"a": "rand", 
				"pm": 399, 
				"lv": 13, 
				"n": 3
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				3990, 
				133, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"poison", 
			"attack", 
			"melee"
		], 
		"name": "Blighted Shade Flurry", 
		"desc": "Three cuts out of the dark, each at a random enemy within 4 m for {weaponDamage} weapon damage as poison. Grants 1 Combo.", 
		"icon": "v_a_flurry_poi", 
		"src": "a_flurry", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"poison"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_flurry_twin", 
			"sp_a_flurry_gather", 
			"sp_a_flurry_deadly"
		]
	}, 
	"a_flurry_fir": {
		"cls": "assassin", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "fire", 
		"reach": 40, 
		"gain": 5, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 15, 
		"hits": [
			{
				"a": "rand", 
				"pm": 399, 
				"lv": 13, 
				"n": 3
			}
		], 
		"buffs": [
			[
				"combo", 
				1
			]
		], 
		"tok": {
			"weaponDamage": [
				3990, 
				133, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"fire", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Shade Flurry", 
		"desc": "Three cuts out of the dark, each at a random enemy within 4 m for {weaponDamage} weapon damage as fire. Grants 1 Combo.", 
		"icon": "v_a_flurry_fir", 
		"src": "a_flurry", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"fire", 
			"gain", 
			"hits"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_flurry_twin", 
			"sp_a_flurry_gather", 
			"sp_a_flurry_deadly"
		]
	}, 
	"a_evis_fir": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "fire", 
		"reach": 12, 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 250, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 1187, 
				"lv": 41
			}, 
			{
				"a": "others", 
				"pm": 475, 
				"lv": 17, 
				"r": 15
			}
		], 
		"spend": [
			"combo", 
			5000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				11875, 
				418, 
				"%"
			], 
			"bonus": [
				5000, 
				0, 
				"%"
			], 
			"splash": [
				4000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"fire", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Blazing Eviscerate", 
		"desc": "Finisher. {weaponDamage} weapon damage as fire, and {bonus} more for each Combo point spent. Enemies within 1.5 m of the target take {splash} of it.", 
		"icon": "v_a_evis_fir", 
		"src": "a_evis", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_evis_wide", 
			"sp_a_evis_twin", 
			"sp_a_evis_overload"
		]
	}, 
	"a_evis_lig": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "lightning", 
		"reach": 12, 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 250, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 1187, 
				"lv": 41
			}, 
			{
				"a": "others", 
				"pm": 475, 
				"lv": 17, 
				"r": 15
			}
		], 
		"spend": [
			"combo", 
			5000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				11875, 
				418, 
				"%"
			], 
			"bonus": [
				5000, 
				0, 
				"%"
			], 
			"splash": [
				4000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"lightning", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Galvanic Eviscerate", 
		"desc": "Finisher. {weaponDamage} weapon damage as lightning, and {bonus} more for each Combo point spent. Enemies within 1.5 m of the target take {splash} of it.", 
		"icon": "v_a_evis_lig", 
		"src": "a_evis", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_evis_wide", 
			"sp_a_evis_twin", 
			"sp_a_evis_overload"
		]
	}, 
	"a_evis_col": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "cold", 
		"reach": 12, 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 250, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 1187, 
				"lv": 41
			}, 
			{
				"a": "others", 
				"pm": 475, 
				"lv": 17, 
				"r": 15
			}
		], 
		"spend": [
			"combo", 
			5000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				11875, 
				418, 
				"%"
			], 
			"bonus": [
				5000, 
				0, 
				"%"
			], 
			"splash": [
				4000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"cold", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Glacial Eviscerate", 
		"desc": "Finisher. {weaponDamage} weapon damage as cold, and {bonus} more for each Combo point spent. Enemies within 1.5 m of the target take {splash} of it.", 
		"icon": "v_a_evis_col", 
		"src": "a_evis", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_evis_wide", 
			"sp_a_evis_twin", 
			"sp_a_evis_overload"
		]
	}, 
	"a_fan_fir": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 22, 
		"type": "fire", 
		"reach": 40, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 250, 
		"cast": 20, 
		"hits": [
			{
				"a": "near", 
				"pm": 665, 
				"lv": 23, 
				"r": 40, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			2800, 
			1
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			], 
			"bonus": [
				2800, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"aoe", 
			"fire", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Fan of Knives", 
		"desc": "Finisher. Venom-coated knives in every direction: {weaponDamage} weapon damage as fire within 4 m, {bonus} more per Combo point spent. Everything hit is Burning.", 
		"icon": "v_a_fan_fir", 
		"src": "a_fan", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"spend", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_fan_affliction", 
			"sp_a_fan_twin", 
			"sp_a_fan_overload"
		]
	}, 
	"a_fan_lig": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 22, 
		"type": "lightning", 
		"reach": 40, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 250, 
		"cast": 20, 
		"hits": [
			{
				"a": "near", 
				"pm": 665, 
				"lv": 23, 
				"r": 40, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			2800, 
			1
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			], 
			"bonus": [
				2800, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"aoe", 
			"lightning", 
			"attack", 
			"melee"
		], 
		"name": "Galvanic Fan of Knives", 
		"desc": "Finisher. Venom-coated knives in every direction: {weaponDamage} weapon damage as lightning within 4 m, {bonus} more per Combo point spent. Everything hit is Charged.", 
		"icon": "v_a_fan_lig", 
		"src": "a_fan", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"spend", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_fan_affliction", 
			"sp_a_fan_twin", 
			"sp_a_fan_overload"
		]
	}, 
	"a_fan_phy": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 22, 
		"type": "physical", 
		"reach": 40, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 250, 
		"cast": 20, 
		"hits": [
			{
				"a": "near", 
				"pm": 665, 
				"lv": 23, 
				"r": 40, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			2800, 
			1
		], 
		"tok": {
			"weaponDamage": [
				6650, 
				237, 
				"%"
			], 
			"bonus": [
				2800, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"aoe", 
			"physical", 
			"attack", 
			"melee"
		], 
		"name": "Iron Fan of Knives", 
		"desc": "Finisher. Venom-coated knives in every direction: {weaponDamage} weapon damage within 4 m, {bonus} more per Combo point spent. Everything hit is Bleeding.", 
		"icon": "v_a_fan_phy", 
		"src": "a_fan", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"spend", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_a_fan_affliction", 
			"sp_a_fan_twin", 
			"sp_a_fan_overload"
		]
	}, 
	"a_rupture_fir": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "fire", 
		"reach": 12, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 250, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 570, 
				"lv": 22, 
				"st": [
					[
						"rupture", 
						10000, 
						0, 
						-1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			1000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				5700, 
				228, 
				"%"
			], 
			"damage": [
				3200, 
				120, 
				"%"
			], 
			"bonus": [
				1000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"bleed", 
			"fire", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Rupture", 
		"desc": "Finisher. Tear the wound open: {weaponDamage} weapon damage as fire, {bonus} more per Combo point spent, and one stack of Ruptured for each point - {damage} weapon damage per stack every second.", 
		"icon": "v_a_rupture_fir", 
		"src": "a_rupture", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"spend", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_rupture_twin", 
			"sp_a_rupture_affliction", 
			"sp_a_rupture_deadly"
		]
	}, 
	"a_rupture_lig": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "lightning", 
		"reach": 12, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 250, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 570, 
				"lv": 22, 
				"st": [
					[
						"rupture", 
						10000, 
						0, 
						-1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			1000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				5700, 
				228, 
				"%"
			], 
			"damage": [
				3200, 
				120, 
				"%"
			], 
			"bonus": [
				1000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"bleed", 
			"lightning", 
			"attack", 
			"melee"
		], 
		"name": "Galvanic Rupture", 
		"desc": "Finisher. Tear the wound open: {weaponDamage} weapon damage as lightning, {bonus} more per Combo point spent, and one stack of Ruptured for each point - {damage} weapon damage per stack every second.", 
		"icon": "v_a_rupture_lig", 
		"src": "a_rupture", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"spend", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_rupture_twin", 
			"sp_a_rupture_affliction", 
			"sp_a_rupture_deadly"
		]
	}, 
	"a_rupture_col": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "cold", 
		"reach": 12, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 250, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 570, 
				"lv": 22, 
				"st": [
					[
						"rupture", 
						10000, 
						0, 
						-1, 
						""
					]
				]
			}
		], 
		"spend": [
			"combo", 
			1000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				5700, 
				228, 
				"%"
			], 
			"damage": [
				3200, 
				120, 
				"%"
			], 
			"bonus": [
				1000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"bleed", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Rupture", 
		"desc": "Finisher. Tear the wound open: {weaponDamage} weapon damage as cold, {bonus} more per Combo point spent, and one stack of Ruptured for each point - {damage} weapon damage per stack every second.", 
		"icon": "v_a_rupture_col", 
		"src": "a_rupture", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"spend", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_rupture_twin", 
			"sp_a_rupture_affliction", 
			"sp_a_rupture_deadly"
		]
	}, 
	"a_coup_col": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "cold", 
		"reach": 12, 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 250, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 1330, 
				"lv": 47, 
				"exec": [
					6, 
					2
				]
			}
		], 
		"spend": [
			"combo", 
			4000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				13300, 
				475, 
				"%"
			], 
			"bonus": [
				4000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"cold", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Coup de Grace", 
		"desc": "Finisher. {weaponDamage} weapon damage as cold, {bonus} more per Combo point spent. Afterwards the target dies if it is below 6% Life - 2% more per point (not bosses).", 
		"icon": "v_a_coup_col", 
		"src": "a_coup", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_coup_twin", 
			"sp_a_coup_overload", 
			"sp_a_coup_ruin"
		]
	}, 
	"a_coup_poi": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "poison", 
		"reach": 12, 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 250, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 1330, 
				"lv": 47, 
				"exec": [
					6, 
					2
				]
			}
		], 
		"spend": [
			"combo", 
			4000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				13300, 
				475, 
				"%"
			], 
			"bonus": [
				4000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"poison", 
			"attack", 
			"melee"
		], 
		"name": "Blighted Coup de Grace", 
		"desc": "Finisher. {weaponDamage} weapon damage as poison, {bonus} more per Combo point spent. Afterwards the target dies if it is below 6% Life - 2% more per point (not bosses).", 
		"icon": "v_a_coup_poi", 
		"src": "a_coup", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"poison", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_coup_twin", 
			"sp_a_coup_overload", 
			"sp_a_coup_ruin"
		]
	}, 
	"a_coup_fir": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "fire", 
		"reach": 12, 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 250, 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 1330, 
				"lv": 47, 
				"exec": [
					6, 
					2
				]
			}
		], 
		"spend": [
			"combo", 
			4000, 
			1
		], 
		"tok": {
			"weaponDamage": [
				13300, 
				475, 
				"%"
			], 
			"bonus": [
				4000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"finisher", 
			"fire", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Coup de Grace", 
		"desc": "Finisher. {weaponDamage} weapon damage as fire, {bonus} more per Combo point spent. Afterwards the target dies if it is below 6% Life - 2% more per point (not bosses).", 
		"icon": "v_a_coup_fir", 
		"src": "a_coup", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_a_coup_twin", 
			"sp_a_coup_overload", 
			"sp_a_coup_ruin"
		]
	}, 
	"a_smoke_phy": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 12, 
		"type": "physical", 
		"reach": 40, 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"cast": 20, 
		"hits": [
			{
				"a": "near", 
				"pm": 285, 
				"lv": 9, 
				"r": 40, 
				"st": [
					[
						"blind", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			"veil"
		], 
		"tok": {
			"weaponDamage": [
				2850, 
				95, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"shadow", 
			"aoe", 
			"physical", 
			"attack", 
			"melee", 
			"duration"
		], 
		"name": "Iron Smoke Bomb", 
		"desc": "Bleeding smoke bursts around you: {weaponDamage} weapon damage within 4 m; they are Blinded and Bleeding. You are Veiled - your next Strike is an Ambush.", 
		"icon": "v_a_smoke_phy", 
		"src": "a_smoke", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"buff", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_a_smoke_affliction", 
			"sp_a_smoke_wide", 
			"sp_a_smoke_deadly"
		]
	}, 
	"a_smoke_col": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 12, 
		"type": "cold", 
		"reach": 40, 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"cast": 20, 
		"hits": [
			{
				"a": "near", 
				"pm": 285, 
				"lv": 9, 
				"r": 40, 
				"st": [
					[
						"blind", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			"veil"
		], 
		"tok": {
			"weaponDamage": [
				2850, 
				95, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"shadow", 
			"aoe", 
			"cold", 
			"attack", 
			"melee", 
			"duration"
		], 
		"name": "Glacial Smoke Bomb", 
		"desc": "Chilled smoke bursts around you: {weaponDamage} weapon damage as cold within 4 m; they are Blinded and Chilled. You are Veiled - your next Strike is an Ambush.", 
		"icon": "v_a_smoke_col", 
		"src": "a_smoke", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"area", 
			"buff", 
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_a_smoke_affliction", 
			"sp_a_smoke_wide", 
			"sp_a_smoke_deadly"
		]
	}, 
	"a_step_col": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 18, 
		"type": "cold", 
		"reach": 90, 
		"gain": 0, 
		"cost": 0, 
		"cd": 8000, 
		"stand": 0, 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "t", 
				"pm": 1520, 
				"lv": 52
			}
		], 
		"buffs": [
			"veil", 
			[
				"combo", 
				2
			]
		], 
		"tok": {
			"weaponDamage": [
				15200, 
				522, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"shadow", 
			"cold", 
			"attack", 
			"melee", 
			"duration"
		], 
		"name": "Glacial Shadowstep", 
		"desc": "Step through the dark to the farthest enemy within 9 m, sweeping everything in your path along, and strike it for {weaponDamage} weapon damage as cold. Grants 2 Combo; you arrive Veiled.", 
		"icon": "v_a_step_col", 
		"src": "a_step", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"buff", 
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special"
		], 
		"props": [
			"attack", 
			"melee", 
			"duration"
		], 
		"sups": [
			"sp_a_step_twin", 
			"sp_a_step_gather", 
			"sp_a_step_ruin"
		]
	}, 
	"a_step_poi": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 18, 
		"type": "poison", 
		"reach": 90, 
		"gain": 0, 
		"cost": 0, 
		"cd": 8000, 
		"stand": 0, 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "t", 
				"pm": 1520, 
				"lv": 52
			}
		], 
		"buffs": [
			"veil", 
			[
				"combo", 
				2
			]
		], 
		"tok": {
			"weaponDamage": [
				15200, 
				522, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"shadow", 
			"poison", 
			"attack", 
			"melee", 
			"duration"
		], 
		"name": "Blighted Shadowstep", 
		"desc": "Step through the dark to the farthest enemy within 9 m, sweeping everything in your path along, and strike it for {weaponDamage} weapon damage as poison. Grants 2 Combo; you arrive Veiled.", 
		"icon": "v_a_step_poi", 
		"src": "a_step", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"buff", 
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special"
		], 
		"props": [
			"attack", 
			"melee", 
			"duration"
		], 
		"sups": [
			"sp_a_step_twin", 
			"sp_a_step_gather", 
			"sp_a_step_ruin"
		]
	}, 
	"a_cuts_fir": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 26, 
		"type": "fire", 
		"reach": 40, 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 0, 
		"cast": 20, 
		"chan": [
			2000, 
			200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 361, 
				"lv": 11, 
				"st": [
					[
						"burn", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				3
			]
		], 
		"tok": {
			"weaponDamage": [
				3610, 
				114, 
				"%"
			], 
			"duration": [
				20000, 
				0, 
				"s"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"aoe", 
			"fire", 
			"bleed", 
			"channel", 
			"attack", 
			"melee", 
			"duration"
		], 
		"name": "Blazing Thousand Cuts", 
		"desc": "A blur of blades for {duration}: ten cuts, each at a random enemy within 4 m for {weaponDamage} weapon damage as fire, each with a {chance} chance to leave it Burning. Grants 3 Combo.", 
		"icon": "v_a_cuts_fir", 
		"src": "a_cuts", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"buff", 
			"cd", 
			"chan", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"duration", 
			"channel"
		], 
		"sups": [
			"sp_a_cuts_long_chan", 
			"sp_a_cuts_affliction", 
			"sp_a_cuts_deadly"
		]
	}, 
	"a_cuts_lig": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 26, 
		"type": "lightning", 
		"reach": 40, 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 0, 
		"cast": 20, 
		"chan": [
			2000, 
			200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 361, 
				"lv": 11, 
				"st": [
					[
						"static", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"buffs": [
			[
				"combo", 
				3
			]
		], 
		"tok": {
			"weaponDamage": [
				3610, 
				114, 
				"%"
			], 
			"duration": [
				20000, 
				0, 
				"s"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"aoe", 
			"lightning", 
			"bleed", 
			"channel", 
			"attack", 
			"melee", 
			"duration"
		], 
		"name": "Galvanic Thousand Cuts", 
		"desc": "A blur of blades for {duration}: ten cuts, each at a random enemy within 4 m for {weaponDamage} weapon damage as lightning, each with a {chance} chance to leave it Charged. Grants 3 Combo.", 
		"icon": "v_a_cuts_lig", 
		"src": "a_cuts", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"buff", 
			"cd", 
			"chan", 
			"damage", 
			"hits", 
			"lightning", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"duration", 
			"channel"
		], 
		"sups": [
			"sp_a_cuts_long_chan", 
			"sp_a_cuts_affliction", 
			"sp_a_cuts_deadly"
		]
	}, 
	"a_shades_fir": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "fire", 
		"reach": 990, 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 1235, 
				"lv": 43, 
				"n": 2
			}
		], 
		"tok": {
			"weaponDamage": [
				12350, 
				430, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"shadow", 
			"fire"
		], 
		"name": "Blazing Shade Blade", 
		"desc": "A shade steps out of the dark behind your target and cuts it twice for {weaponDamage} weapon damage each. Then it melts away.", 
		"icon": "v_a_shades_fir", 
		"src": "a_shades", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_a_shades_horde", 
			"sp_a_shades_pack", 
			"sp_a_shades_overload"
		], 
		"flash": true
	}, 
	"a_shades_lig": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "lightning", 
		"reach": 990, 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 1235, 
				"lv": 43, 
				"n": 2
			}
		], 
		"tok": {
			"weaponDamage": [
				12350, 
				430, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"shadow", 
			"lightning"
		], 
		"name": "Galvanic Shade Blade", 
		"desc": "A shade steps out of the dark behind your target and cuts it twice for {weaponDamage} weapon damage each. Then it melts away.", 
		"icon": "v_a_shades_lig", 
		"src": "a_shades", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_a_shades_horde", 
			"sp_a_shades_pack", 
			"sp_a_shades_overload"
		], 
		"flash": true
	}, 
	"a_shades_col": {
		"cls": "assassin", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "t", 
				"pm": 1235, 
				"lv": 43, 
				"n": 2
			}
		], 
		"tok": {
			"weaponDamage": [
				12350, 
				430, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"shadow", 
			"cold"
		], 
		"name": "Glacial Shade Blade", 
		"desc": "A shade steps out of the dark behind your target and cuts it twice for {weaponDamage} weapon damage each. Then it melts away.", 
		"icon": "v_a_shades_col", 
		"src": "a_shades", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_a_shades_horde", 
			"sp_a_shades_pack", 
			"sp_a_shades_overload"
		], 
		"flash": true
	}, 
	"a_ravens_col": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 24, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			10000, 
			800
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 332, 
				"lv": 11, 
				"st": [
					[
						"chill", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				3325, 
				114, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"shadow", 
			"cold", 
			"duration"
		], 
		"name": "Glacial Blood Bats", 
		"desc": "A swarm of blood bats circles you for {duration}. Every 0.8 seconds one dives at a random enemy for {weaponDamage} weapon damage as cold, with a {chance} chance to make it Bleed.", 
		"icon": "v_a_ravens_col", 
		"src": "a_ravens", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_a_ravens_pack", 
			"sp_a_ravens_feral", 
			"sp_a_ravens_deadly"
		]
	}, 
	"a_ravens_poi": {
		"cls": "assassin", 
		"kind": "special", 
		"lvl": 24, 
		"type": "poison", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 28000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			10000, 
			800
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 332, 
				"lv": 11, 
				"st": [
					[
						"poison", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				3325, 
				114, 
				"%"
			], 
			"duration": [
				100000, 
				0, 
				"s"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"shadow", 
			"poison", 
			"duration"
		], 
		"name": "Blighted Blood Bats", 
		"desc": "A swarm of blood bats circles you for {duration}. Every 0.8 seconds one dives at a random enemy for {weaponDamage} weapon damage as poison, with a {chance} chance to make it Bleed.", 
		"icon": "v_a_ravens_poi", 
		"src": "a_ravens", 
		"fam": "assassin", 
		"wt": [
			"dagger", 
			"sword"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_a_ravens_pack", 
			"sp_a_ravens_feral", 
			"sp_a_ravens_deadly"
		]
	}, 
	"mk_fist_fir": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "fire", 
		"reach": 10, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"nth": 3, 
		"hits": [
			{
				"a": "t", 
				"pm": 912, 
				"lv": 30, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "else"
			}, 
			{
				"a": "near", 
				"pm": 1292, 
				"lv": 49, 
				"max": 3, 
				"r": 25, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				9120, 
				304, 
				"%"
			], 
			"damage2": [
				13600, 
				520, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"earth", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Blazing Stone Fist", 
		"desc": "A punch like a falling rock for {weaponDamage} weapon damage as fire, and the target trembles. Every third Stone Fist cracks the ground: {damage2} to up to three enemies within 2.5 m, and they tremble.", 
		"icon": "v_mk_fist_fir", 
		"src": "mk_fist", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_fist_wide", 
			"sp_mk_fist_affliction", 
			"sp_mk_fist_deadly"
		]
	}, 
	"mk_fist_lig": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "lightning", 
		"reach": 10, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"nth": 3, 
		"hits": [
			{
				"a": "t", 
				"pm": 912, 
				"lv": 30, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "else"
			}, 
			{
				"a": "near", 
				"pm": 1292, 
				"lv": 49, 
				"max": 3, 
				"r": 25, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				9120, 
				304, 
				"%"
			], 
			"damage2": [
				13600, 
				520, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"lightning", 
			"earth", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Galvanic Stone Fist", 
		"desc": "A punch like a falling rock for {weaponDamage} weapon damage as lightning, and the target trembles. Every third Stone Fist cracks the ground: {damage2} to up to three enemies within 2.5 m, and they tremble.", 
		"icon": "v_mk_fist_lig", 
		"src": "mk_fist", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"lightning", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_fist_wide", 
			"sp_mk_fist_affliction", 
			"sp_mk_fist_deadly"
		]
	}, 
	"mk_fist_col": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 5, 
		"type": "cold", 
		"reach": 10, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"nth": 3, 
		"hits": [
			{
				"a": "t", 
				"pm": 912, 
				"lv": 30, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "else"
			}, 
			{
				"a": "near", 
				"pm": 1292, 
				"lv": 49, 
				"max": 3, 
				"r": 25, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"tok": {
			"weaponDamage": [
				9120, 
				304, 
				"%"
			], 
			"damage2": [
				13600, 
				520, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"earth", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Glacial Stone Fist", 
		"desc": "A punch like a falling rock for {weaponDamage} weapon damage as cold, and the target trembles. Every third Stone Fist cracks the ground: {damage2} to up to three enemies within 2.5 m, and they tremble.", 
		"icon": "v_mk_fist_col", 
		"src": "mk_fist", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_fist_wide", 
			"sp_mk_fist_affliction", 
			"sp_mk_fist_deadly"
		]
	}, 
	"mk_stomp_col": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "cold", 
		"reach": 10, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 617, 
				"lv": 22, 
				"r": 25, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"stagger", 
						2000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6175, 
				228, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"cold", 
			"earth", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Stomp", 
		"desc": "Stamp the ground: {weaponDamage} weapon damage as cold to everything within 2.5 m. All of it trembles, with a {chance} chance to be Staggered.", 
		"icon": "v_mk_stomp_col", 
		"src": "mk_stomp", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_stomp_affliction", 
			"sp_mk_stomp_twin", 
			"sp_mk_stomp_deadly"
		]
	}, 
	"mk_stomp_poi": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "poison", 
		"reach": 10, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 617, 
				"lv": 22, 
				"r": 25, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"stagger", 
						2000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6175, 
				228, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"poison", 
			"earth", 
			"attack", 
			"melee"
		], 
		"name": "Blighted Stomp", 
		"desc": "Stamp the ground: {weaponDamage} weapon damage as poison to everything within 2.5 m. All of it trembles, with a {chance} chance to be Staggered.", 
		"icon": "v_mk_stomp_poi", 
		"src": "mk_stomp", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"poison", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_stomp_affliction", 
			"sp_mk_stomp_twin", 
			"sp_mk_stomp_deadly"
		]
	}, 
	"mk_stomp_fir": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 16, 
		"type": "fire", 
		"reach": 10, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 617, 
				"lv": 22, 
				"r": 25, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"stagger", 
						2000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				6175, 
				228, 
				"%"
			], 
			"chance": [
				2000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"aoe", 
			"fire", 
			"earth", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Stomp", 
		"desc": "Stamp the ground: {weaponDamage} weapon damage as fire to everything within 2.5 m. All of it trembles, with a {chance} chance to be Staggered.", 
		"icon": "v_mk_stomp_fir", 
		"src": "mk_stomp", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_stomp_affliction", 
			"sp_mk_stomp_twin", 
			"sp_mk_stomp_deadly"
		]
	}, 
	"mk_hurl_fir": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "fire", 
		"reach": 70, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 70, 
		"hits": [
			{
				"a": "t", 
				"pm": 1140, 
				"lv": 39, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}, 
			{
				"a": "others", 
				"pm": 475, 
				"lv": 17, 
				"r": 20, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				11400, 
				399, 
				"%"
			], 
			"damage2": [
				5000, 
				180, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"earth", 
			"attack", 
			"projectile", 
			"aoe"
		], 
		"name": "Blazing Boulder Toss", 
		"desc": "Tear a boulder from the ground and hurl it at an enemy up to 7 m away: {weaponDamage} weapon damage as fire and two stacks of Trembling. It shatters on impact - the shards hit everything within 2 m for {damage2}, and it trembles.", 
		"icon": "v_mk_hurl_fir", 
		"src": "mk_hurl", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_mk_hurl_wide", 
			"sp_mk_hurl_twin", 
			"sp_mk_hurl_ruin"
		]
	}, 
	"mk_hurl_lig": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "lightning", 
		"reach": 70, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 70, 
		"hits": [
			{
				"a": "t", 
				"pm": 1140, 
				"lv": 39, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}, 
			{
				"a": "others", 
				"pm": 475, 
				"lv": 17, 
				"r": 20, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				11400, 
				399, 
				"%"
			], 
			"damage2": [
				5000, 
				180, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"lightning", 
			"earth", 
			"attack", 
			"projectile", 
			"aoe"
		], 
		"name": "Galvanic Boulder Toss", 
		"desc": "Tear a boulder from the ground and hurl it at an enemy up to 7 m away: {weaponDamage} weapon damage as lightning and two stacks of Trembling. It shatters on impact - the shards hit everything within 2 m for {damage2}, and it trembles.", 
		"icon": "v_mk_hurl_lig", 
		"src": "mk_hurl", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"lightning", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_mk_hurl_wide", 
			"sp_mk_hurl_twin", 
			"sp_mk_hurl_ruin"
		]
	}, 
	"mk_hurl_col": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 30, 
		"type": "cold", 
		"reach": 70, 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 70, 
		"hits": [
			{
				"a": "t", 
				"pm": 1140, 
				"lv": 39, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}, 
			{
				"a": "others", 
				"pm": 475, 
				"lv": 17, 
				"r": 20, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				11400, 
				399, 
				"%"
			], 
			"damage2": [
				5000, 
				180, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"earth", 
			"attack", 
			"projectile", 
			"aoe"
		], 
		"name": "Glacial Boulder Toss", 
		"desc": "Tear a boulder from the ground and hurl it at an enemy up to 7 m away: {weaponDamage} weapon damage as cold and two stacks of Trembling. It shatters on impact - the shards hit everything within 2 m for {damage2}, and it trembles.", 
		"icon": "v_mk_hurl_col", 
		"src": "mk_hurl", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_mk_hurl_wide", 
			"sp_mk_hurl_twin", 
			"sp_mk_hurl_ruin"
		]
	}, 
	"mk_break_col": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "cold", 
		"reach": 10, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 1282, 
				"lv": 45, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"vs": [
					[
						"e:ctl", 
						6000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				12825, 
				456, 
				"%"
			], 
			"bonus": [
				6000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"cold", 
			"earth", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Bonebreaker", 
		"desc": "A crushing blow for {weaponDamage} weapon damage as cold - {bonus} more against an enemy that is Dazed, Staggered or Stunned. It trembles and is Sundered.", 
		"icon": "v_mk_break_col", 
		"src": "mk_break", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"basic", 
			"cold", 
			"damage", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_mk_break_twin", 
			"sp_mk_break_affliction", 
			"sp_mk_break_deadly"
		]
	}, 
	"mk_break_poi": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "poison", 
		"reach": 10, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 1282, 
				"lv": 45, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"vs": [
					[
						"e:ctl", 
						6000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				12825, 
				456, 
				"%"
			], 
			"bonus": [
				6000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"poison", 
			"earth", 
			"attack", 
			"melee"
		], 
		"name": "Blighted Bonebreaker", 
		"desc": "A crushing blow for {weaponDamage} weapon damage as poison - {bonus} more against an enemy that is Dazed, Staggered or Stunned. It trembles and is Sundered.", 
		"icon": "v_mk_break_poi", 
		"src": "mk_break", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"poison", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_mk_break_twin", 
			"sp_mk_break_affliction", 
			"sp_mk_break_deadly"
		]
	}, 
	"mk_break_fir": {
		"cls": "monk", 
		"kind": "basic", 
		"lvl": 46, 
		"type": "fire", 
		"reach": 10, 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 1282, 
				"lv": 45, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"vs": [
					[
						"e:ctl", 
						6000
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				12825, 
				456, 
				"%"
			], 
			"bonus": [
				6000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"basic", 
			"fire", 
			"earth", 
			"attack", 
			"melee"
		], 
		"name": "Blazing Bonebreaker", 
		"desc": "A crushing blow for {weaponDamage} weapon damage as fire - {bonus} more against an enemy that is Dazed, Staggered or Stunned. It trembles and is Sundered.", 
		"icon": "v_mk_break_fir", 
		"src": "mk_break", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_mk_break_twin", 
			"sp_mk_break_affliction", 
			"sp_mk_break_deadly"
		]
	}, 
	"mk_shatter_fir": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "fire", 
		"reach": 10, 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 300, 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2375, 
				"lv": 85, 
				"r": 15, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				23750, 
				855, 
				"%"
			], 
			"bonus": [
				3000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"fire", 
			"earth", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Blazing Earthshatter", 
		"desc": "Drive both fists into the ground at the target: {weaponDamage} weapon damage as fire to it and every enemy within 1.5 m, and they are Staggered. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_shatter_fir", 
		"src": "mk_shatter", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_shatter_affliction", 
			"sp_mk_shatter_twin", 
			"sp_mk_shatter_ruin"
		]
	}, 
	"mk_shatter_lig": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "lightning", 
		"reach": 10, 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 300, 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2375, 
				"lv": 85, 
				"r": 15, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				23750, 
				855, 
				"%"
			], 
			"bonus": [
				3000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"lightning", 
			"earth", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Galvanic Earthshatter", 
		"desc": "Drive both fists into the ground at the target: {weaponDamage} weapon damage as lightning to it and every enemy within 1.5 m, and they are Staggered. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_shatter_lig", 
		"src": "mk_shatter", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"lightning", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_shatter_affliction", 
			"sp_mk_shatter_twin", 
			"sp_mk_shatter_ruin"
		]
	}, 
	"mk_shatter_col": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "cold", 
		"reach": 10, 
		"gain": 0, 
		"cost": 30, 
		"cd": 0, 
		"stand": 300, 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2375, 
				"lv": 85, 
				"r": 15, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				23750, 
				855, 
				"%"
			], 
			"bonus": [
				3000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"cold", 
			"earth", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"name": "Glacial Earthshatter", 
		"desc": "Drive both fists into the ground at the target: {weaponDamage} weapon damage as cold to it and every enemy within 1.5 m, and they are Staggered. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_shatter_col", 
		"src": "mk_shatter", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cold", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_shatter_affliction", 
			"sp_mk_shatter_twin", 
			"sp_mk_shatter_ruin"
		]
	}, 
	"mk_fissure_col": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 22, 
		"type": "cold", 
		"reach": 60, 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 300, 
		"cast": 60, 
		"hits": [
			{
				"a": "all", 
				"pm": 1615, 
				"lv": 61, 
				"st": [
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					2500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				16150, 
				617, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"cold", 
			"earth", 
			"attack"
		], 
		"name": "Glacial Fissure", 
		"desc": "Split the earth open: {weaponDamage} weapon damage as cold to every enemy within 6 m, and they are Dazed. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_fissure_col", 
		"src": "mk_fissure", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cold", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_mk_fissure_devour", 
			"sp_mk_fissure_wide", 
			"sp_mk_fissure_deadly"
		]
	}, 
	"mk_fissure_poi": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 22, 
		"type": "poison", 
		"reach": 60, 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 300, 
		"cast": 60, 
		"hits": [
			{
				"a": "all", 
				"pm": 1615, 
				"lv": 61, 
				"st": [
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					2500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				16150, 
				617, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"poison", 
			"earth", 
			"attack"
		], 
		"name": "Blighted Fissure", 
		"desc": "Split the earth open: {weaponDamage} weapon damage as poison to every enemy within 6 m, and they are Dazed. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_fissure_poi", 
		"src": "mk_fissure", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"poison", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_mk_fissure_devour", 
			"sp_mk_fissure_wide", 
			"sp_mk_fissure_deadly"
		]
	}, 
	"mk_fissure_fir": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 22, 
		"type": "fire", 
		"reach": 60, 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 300, 
		"cast": 60, 
		"hits": [
			{
				"a": "all", 
				"pm": 1615, 
				"lv": 61, 
				"st": [
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					2500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				16150, 
				617, 
				"%"
			], 
			"bonus": [
				2500, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"fire", 
			"earth", 
			"attack"
		], 
		"name": "Blazing Fissure", 
		"desc": "Split the earth open: {weaponDamage} weapon damage as fire to every enemy within 6 m, and they are Dazed. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_fissure_fir", 
		"src": "mk_fissure", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"aoe"
		], 
		"sups": [
			"sp_mk_fissure_devour", 
			"sp_mk_fissure_wide", 
			"sp_mk_fissure_deadly"
		]
	}, 
	"mk_pillar_fir": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "fire", 
		"reach": 70, 
		"gain": 0, 
		"cost": 55, 
		"cd": 0, 
		"stand": 0, 
		"cast": 70, 
		"zone": [
			700, 
			700
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 2850, 
				"lv": 104, 
				"r": 30, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				28500, 
				1045, 
				"%"
			], 
			"bonus": [
				3000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"fire", 
			"earth", 
			"attack", 
			"duration"
		], 
		"name": "Blazing Stone Pillar", 
		"desc": "A pillar of rock bursts out under the target: {weaponDamage} weapon damage as fire within 3 m, and everything there is Stunned. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_pillar_fir", 
		"src": "mk_pillar", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"fire", 
			"hits", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_pillar_linger", 
			"sp_mk_pillar_second_field", 
			"sp_mk_pillar_thrift"
		]
	}, 
	"mk_pillar_lig": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "lightning", 
		"reach": 70, 
		"gain": 0, 
		"cost": 55, 
		"cd": 0, 
		"stand": 0, 
		"cast": 70, 
		"zone": [
			700, 
			700
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 2850, 
				"lv": 104, 
				"r": 30, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				28500, 
				1045, 
				"%"
			], 
			"bonus": [
				3000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"lightning", 
			"earth", 
			"attack", 
			"duration"
		], 
		"name": "Galvanic Stone Pillar", 
		"desc": "A pillar of rock bursts out under the target: {weaponDamage} weapon damage as lightning within 3 m, and everything there is Stunned. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_pillar_lig", 
		"src": "mk_pillar", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"lightning", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_pillar_linger", 
			"sp_mk_pillar_second_field", 
			"sp_mk_pillar_thrift"
		]
	}, 
	"mk_pillar_col": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 36, 
		"type": "cold", 
		"reach": 70, 
		"gain": 0, 
		"cost": 55, 
		"cd": 0, 
		"stand": 0, 
		"cast": 70, 
		"zone": [
			700, 
			700
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 2850, 
				"lv": 104, 
				"r": 30, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3000
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				28500, 
				1045, 
				"%"
			], 
			"bonus": [
				3000, 
				0, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"cold", 
			"earth", 
			"attack", 
			"duration"
		], 
		"name": "Glacial Stone Pillar", 
		"desc": "A pillar of rock bursts out under the target: {weaponDamage} weapon damage as cold within 3 m, and everything there is Stunned. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_pillar_col", 
		"src": "mk_pillar", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cold", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_pillar_linger", 
			"sp_mk_pillar_second_field", 
			"sp_mk_pillar_thrift"
		]
	}, 
	"mk_mountain_col": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "cold", 
		"reach": 80, 
		"gain": 0, 
		"cost": 70, 
		"cd": 0, 
		"stand": 400, 
		"cast": 80, 
		"zone": [
			1100, 
			1100
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 3990, 
				"lv": 142, 
				"r": 45, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				39900, 
				1425, 
				"%"
			], 
			"bonus": [
				3500, 
				0, 
				"%"
			], 
			"delay": [
				11000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"cold", 
			"earth", 
			"attack", 
			"duration"
		], 
		"name": "Glacial Mountainfall", 
		"desc": "Rip a peak from the earth and bring it down on the target. After {delay} it lands: {weaponDamage} weapon damage as cold within 4.5 m, and everything is Stunned. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_mountain_col", 
		"src": "mk_mountain", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cold", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_mountain_second_field", 
			"sp_mk_mountain_linger", 
			"sp_mk_mountain_ruin"
		]
	}, 
	"mk_mountain_poi": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "poison", 
		"reach": 80, 
		"gain": 0, 
		"cost": 70, 
		"cd": 0, 
		"stand": 400, 
		"cast": 80, 
		"zone": [
			1100, 
			1100
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 3990, 
				"lv": 142, 
				"r": 45, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				39900, 
				1425, 
				"%"
			], 
			"bonus": [
				3500, 
				0, 
				"%"
			], 
			"delay": [
				11000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"poison", 
			"earth", 
			"attack", 
			"duration"
		], 
		"name": "Blighted Mountainfall", 
		"desc": "Rip a peak from the earth and bring it down on the target. After {delay} it lands: {weaponDamage} weapon damage as poison within 4.5 m, and everything is Stunned. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_mountain_poi", 
		"src": "mk_mountain", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"hits", 
			"poison", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_mountain_second_field", 
			"sp_mk_mountain_linger", 
			"sp_mk_mountain_ruin"
		]
	}, 
	"mk_mountain_fir": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 52, 
		"type": "fire", 
		"reach": 80, 
		"gain": 0, 
		"cost": 70, 
		"cd": 0, 
		"stand": 400, 
		"cast": 80, 
		"zone": [
			1100, 
			1100
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 3990, 
				"lv": 142, 
				"r": 45, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"eat": [
					"tremor", 
					3500
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				39900, 
				1425, 
				"%"
			], 
			"bonus": [
				3500, 
				0, 
				"%"
			], 
			"delay": [
				11000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"strong", 
			"quake", 
			"aoe", 
			"fire", 
			"earth", 
			"attack", 
			"duration"
		], 
		"name": "Blazing Mountainfall", 
		"desc": "Rip a peak from the earth and bring it down on the target. After {delay} it lands: {weaponDamage} weapon damage as fire within 4.5 m, and everything is Stunned. Shatters their Trembling: each stack adds {bonus} damage.", 
		"icon": "v_mk_mountain_fir", 
		"src": "mk_mountain", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"eat", 
			"fire", 
			"hits", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_mountain_second_field", 
			"sp_mk_mountain_linger", 
			"sp_mk_mountain_ruin"
		]
	}, 
	"mk_charge_col": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 18, 
		"type": "cold", 
		"reach": 90, 
		"gain": 0, 
		"cost": 0, 
		"cd": 15000, 
		"stand": 300, 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "near", 
				"pm": 1900, 
				"lv": 71, 
				"r": 30, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				19000, 
				712, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"aoe", 
			"cold", 
			"earth", 
			"attack", 
			"melee"
		], 
		"name": "Glacial Avalanche Charge", 
		"desc": "Charge the farthest enemy within 9 m like a landslide, sweeping everything in your path along: {weaponDamage} weapon damage as cold within 3 m where you stop. Everything there is Stunned and gains two stacks of Trembling.", 
		"icon": "v_mk_charge_col", 
		"src": "mk_charge", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_charge_affliction", 
			"sp_mk_charge_wide", 
			"sp_mk_charge_deadly"
		]
	}, 
	"mk_charge_poi": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 18, 
		"type": "poison", 
		"reach": 90, 
		"gain": 0, 
		"cost": 0, 
		"cd": 15000, 
		"stand": 300, 
		"cast": 90, 
		"dash": true, 
		"aim": "far", 
		"hits": [
			{
				"a": "near", 
				"pm": 1900, 
				"lv": 71, 
				"r": 30, 
				"st": [
					[
						"stun", 
						10000, 
						0, 
						1, 
						""
					], 
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				19000, 
				712, 
				"%"
			]
		}, 
		"tags": [
			"special", 
			"aoe", 
			"poison", 
			"earth", 
			"attack", 
			"melee"
		], 
		"name": "Blighted Avalanche Charge", 
		"desc": "Charge the farthest enemy within 9 m like a landslide, sweeping everything in your path along: {weaponDamage} weapon damage as poison within 3 m where you stop. Everything there is Stunned and gains two stacks of Trembling.", 
		"icon": "v_mk_charge_poi", 
		"src": "mk_charge", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_mk_charge_affliction", 
			"sp_mk_charge_wide", 
			"sp_mk_charge_deadly"
		]
	}, 
	"mk_spikes_fir": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 26, 
		"type": "fire", 
		"reach": 80, 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 0, 
		"cast": 80, 
		"zone": [
			3000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 475, 
				"lv": 17, 
				"r": 30, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"zend": [
			{
				"a": "splash", 
				"pm": 1600, 
				"lv": 60, 
				"r": 30, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				4750, 
				171, 
				"%"
			], 
			"damage2": [
				16000, 
				600, 
				"%"
			], 
			"duration": [
				30000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"aoe", 
			"fire", 
			"earth", 
			"attack", 
			"duration"
		], 
		"name": "Blazing Earthspikes", 
		"desc": "Spikes of stone break through the ground at the target for {duration}: every half second {weaponDamage} weapon damage as fire within 3 m and a stack of Trembling. Then the field erupts for {damage2} and Staggers.", 
		"icon": "v_mk_spikes_fir", 
		"src": "mk_spikes", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_spikes_linger", 
			"sp_mk_spikes_second_field", 
			"sp_mk_spikes_deadly"
		]
	}, 
	"mk_spikes_lig": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 26, 
		"type": "lightning", 
		"reach": 80, 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 0, 
		"cast": 80, 
		"zone": [
			3000, 
			500
		], 
		"hits": [
			{
				"a": "splash", 
				"pm": 475, 
				"lv": 17, 
				"r": 30, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"zend": [
			{
				"a": "splash", 
				"pm": 1600, 
				"lv": 60, 
				"r": 30, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				4750, 
				171, 
				"%"
			], 
			"damage2": [
				16000, 
				600, 
				"%"
			], 
			"duration": [
				30000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"aoe", 
			"lightning", 
			"earth", 
			"attack", 
			"duration"
		], 
		"name": "Galvanic Earthspikes", 
		"desc": "Spikes of stone break through the ground at the target for {duration}: every half second {weaponDamage} weapon damage as lightning within 3 m and a stack of Trembling. Then the field erupts for {damage2} and Staggers.", 
		"icon": "v_mk_spikes_lig", 
		"src": "mk_spikes", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"lightning", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"attack", 
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_mk_spikes_linger", 
			"sp_mk_spikes_second_field", 
			"sp_mk_spikes_deadly"
		]
	}, 
	"mk_golem_col": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 34, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			12000, 
			1500
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 950, 
				"lv": 33, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				332, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"earth", 
			"duration"
		], 
		"name": "Glacial Stone Sentinel", 
		"desc": "Raise a sentinel of rock beside you for {duration}. Every 1.5 seconds it slams a random enemy for {weaponDamage} weapon damage as cold and leaves two stacks of Trembling.", 
		"icon": "v_mk_golem_col", 
		"src": "mk_golem", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_mk_golem_enduring", 
			"sp_mk_golem_pack", 
			"sp_mk_golem_ruin"
		]
	}, 
	"mk_golem_poi": {
		"cls": "monk", 
		"kind": "special", 
		"lvl": 34, 
		"type": "poison", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			12000, 
			1500
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 950, 
				"lv": 33, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						2, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				332, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"summon", 
			"earth", 
			"duration"
		], 
		"name": "Blighted Stone Sentinel", 
		"desc": "Raise a sentinel of rock beside you for {duration}. Every 1.5 seconds it slams a random enemy for {weaponDamage} weapon damage as poison and leaves two stacks of Trembling.", 
		"icon": "v_mk_golem_poi", 
		"src": "mk_golem", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_mk_golem_enduring", 
			"sp_mk_golem_pack", 
			"sp_mk_golem_ruin"
		]
	}, 
	"mk_spirits_fir": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "fire", 
		"reach": 990, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2277, 
				"lv": 81, 
				"r": 20, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22770, 
				810, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"earth", 
			"fire"
		], 
		"name": "Blazing Stone Spirit", 
		"desc": "A stone spirit rises, hurls itself at your target and crashes down: {weaponDamage} weapon damage to it and every enemy within 2 m.", 
		"icon": "v_mk_spirits_fir", 
		"src": "mk_spirits", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_mk_spirits_horde", 
			"sp_mk_spirits_feral", 
			"sp_mk_spirits_ruin"
		], 
		"flash": true
	}, 
	"mk_spirits_lig": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "lightning", 
		"reach": 990, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2277, 
				"lv": 81, 
				"r": 20, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22770, 
				810, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"earth", 
			"lightning"
		], 
		"name": "Galvanic Stone Spirit", 
		"desc": "A stone spirit rises, hurls itself at your target and crashes down: {weaponDamage} weapon damage to it and every enemy within 2 m.", 
		"icon": "v_mk_spirits_lig", 
		"src": "mk_spirits", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_mk_spirits_horde", 
			"sp_mk_spirits_feral", 
			"sp_mk_spirits_ruin"
		], 
		"flash": true
	}, 
	"mk_spirits_col": {
		"cls": "monk", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2277, 
				"lv": 81, 
				"r": 20, 
				"st": [
					[
						"tremor", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22770, 
				810, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"earth", 
			"cold"
		], 
		"name": "Glacial Stone Spirit", 
		"desc": "A stone spirit rises, hurls itself at your target and crashes down: {weaponDamage} weapon damage to it and every enemy within 2 m.", 
		"icon": "v_mk_spirits_col", 
		"src": "mk_spirits", 
		"fam": "monk", 
		"wt": [
			"knuckle", 
			"mace"
		], 
		"ft": [
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_mk_spirits_horde", 
			"sp_mk_spirits_feral", 
			"sp_mk_spirits_ruin"
		], 
		"flash": true
	}, 
	"el_erupt_col": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "cold", 
		"reach": 85, 
		"gain": 0, 
		"cost": 60, 
		"cd": 1500, 
		"stand": 300, 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2280, 
				"lv": 76, 
				"r": 25, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22800, 
				766, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"cold", 
			"aoe", 
			"spell"
		], 
		"name": "Glacial Burst", 
		"desc": "The ground under the target bursts open: {weaponDamage} weapon damage as cold within 2.5 m, and everything there is Chilled.", 
		"icon": "v_el_erupt_col", 
		"src": "el_erupt", 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cold", 
			"cost", 
			"damage", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_el_erupt_wide", 
			"sp_el_erupt_twin", 
			"sp_el_erupt_haste"
		]
	}, 
	"el_erupt_poi": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "poison", 
		"reach": 85, 
		"gain": 0, 
		"cost": 60, 
		"cd": 1500, 
		"stand": 300, 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2280, 
				"lv": 76, 
				"r": 25, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22800, 
				766, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"poison", 
			"aoe", 
			"spell"
		], 
		"name": "Blighted Burst", 
		"desc": "The ground under the target bursts open: {weaponDamage} weapon damage as poison within 2.5 m, and everything there is Poisoned.", 
		"icon": "v_el_erupt_poi", 
		"src": "el_erupt", 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cost", 
			"damage", 
			"hits", 
			"poison", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_el_erupt_wide", 
			"sp_el_erupt_twin", 
			"sp_el_erupt_haste"
		]
	}, 
	"el_erupt_lig": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 8, 
		"type": "lightning", 
		"reach": 85, 
		"gain": 0, 
		"cost": 60, 
		"cd": 1500, 
		"stand": 300, 
		"cast": 85, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2280, 
				"lv": 76, 
				"r": 25, 
				"st": [
					[
						"static", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				22800, 
				766, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"lightning", 
			"aoe", 
			"spell"
		], 
		"name": "Galvanic Burst", 
		"desc": "The ground under the target bursts open: {weaponDamage} weapon damage as lightning within 2.5 m, and everything there is Charged.", 
		"icon": "v_el_erupt_lig", 
		"src": "el_erupt", 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"area", 
			"cd", 
			"cost", 
			"damage", 
			"hits", 
			"lightning", 
			"status", 
			"strong"
		], 
		"props": [
			"spell", 
			"aoe"
		], 
		"sups": [
			"sp_el_erupt_wide", 
			"sp_el_erupt_twin", 
			"sp_el_erupt_haste"
		]
	}, 
	"el_flame_col": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 26, 
		"type": "cold", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			12000, 
			1200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 712, 
				"lv": 26, 
				"st": [
					[
						"chill", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7125, 
				261, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"cold", 
			"summon", 
			"duration"
		], 
		"name": "Living Frost", 
		"desc": "A flame spirit dances around you for {duration}. Every 1.2 seconds it lashes a random enemy for {weaponDamage} weapon damage as cold and sets it Chilled.", 
		"icon": "v_el_flame_col", 
		"src": "el_flame", 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cd", 
			"cold", 
			"damage", 
			"hits", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_el_flame_pack", 
			"sp_el_flame_enduring", 
			"sp_el_flame_ruin"
		]
	}, 
	"el_flame_poi": {
		"cls": "elementalist", 
		"kind": "special", 
		"lvl": 26, 
		"type": "poison", 
		"reach": 990, 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"cast": 990, 
		"summon": [
			12000, 
			1200
		], 
		"hits": [
			{
				"a": "rand", 
				"pm": 712, 
				"lv": 26, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				7125, 
				261, 
				"%"
			], 
			"duration": [
				120000, 
				0, 
				"s"
			]
		}, 
		"tags": [
			"special", 
			"poison", 
			"summon", 
			"duration"
		], 
		"name": "Living Blight", 
		"desc": "A flame spirit dances around you for {duration}. Every 1.2 seconds it lashes a random enemy for {weaponDamage} weapon damage as poison and sets it Poisoned.", 
		"icon": "v_el_flame_poi", 
		"src": "el_flame", 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cd", 
			"damage", 
			"hits", 
			"poison", 
			"special", 
			"status", 
			"summon"
		], 
		"props": [
			"duration", 
			"summon"
		], 
		"sups": [
			"sp_el_flame_pack", 
			"sp_el_flame_enduring", 
			"sp_el_flame_ruin"
		]
	}, 
	"el_wisps_poi": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "poison", 
		"reach": 990, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2185, 
				"lv": 76, 
				"r": 25, 
				"st": [
					[
						"poison", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				21850, 
				760, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"poison"
		], 
		"name": "Blighted Aether Ooze", 
		"desc": "An aether ooze springs onto your target and bursts: {weaponDamage} weapon damage to it and every enemy within 2.5 m.", 
		"icon": "v_el_wisps_poi", 
		"src": "el_wisps", 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"poison", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_el_wisps_horde", 
			"sp_el_wisps_pack", 
			"sp_el_wisps_ruin"
		], 
		"flash": true
	}, 
	"el_wisps_fir": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "fire", 
		"reach": 990, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2185, 
				"lv": 76, 
				"r": 25, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				21850, 
				760, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"fire"
		], 
		"name": "Blazing Aether Ooze", 
		"desc": "An aether ooze springs onto your target and bursts: {weaponDamage} weapon damage to it and every enemy within 2.5 m.", 
		"icon": "v_el_wisps_fir", 
		"src": "el_wisps", 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_el_wisps_horde", 
			"sp_el_wisps_pack", 
			"sp_el_wisps_ruin"
		], 
		"flash": true
	}, 
	"el_wisps_phy": {
		"cls": "elementalist", 
		"kind": "strong", 
		"lvl": 10, 
		"type": "physical", 
		"reach": 990, 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 0, 
		"cast": 100, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2185, 
				"lv": 76, 
				"r": 25, 
				"st": [
					[
						"bleed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				21850, 
				760, 
				"%"
			]
		}, 
		"tags": [
			"strong", 
			"summon", 
			"physical"
		], 
		"name": "Iron Aether Ooze", 
		"desc": "An aether ooze springs onto your target and bursts: {weaponDamage} weapon damage to it and every enemy within 2.5 m.", 
		"icon": "v_el_wisps_phy", 
		"src": "el_wisps", 
		"fam": "elementalist", 
		"wt": [
			"staff", 
			"wand"
		], 
		"ft": [
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"status", 
			"strong", 
			"summon"
		], 
		"props": [
			"summon"
		], 
		"sups": [
			"sp_el_wisps_horde", 
			"sp_el_wisps_pack", 
			"sp_el_wisps_ruin"
		], 
		"flash": true
	}, 
	"wb_cleave": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "basic", 
		"lvl": 1, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_cleave", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Ashen Smite", 
		"desc": "Smite the target for {weaponDamage} weapon damage. Every third Smite bursts in dark fire within 2 m for {sweep} and sets it all Burning.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 900, 
				"lv": 32, 
				"when": "else"
			}, 
			{
				"a": "near", 
				"pm": 900, 
				"lv": 32, 
				"r": 20, 
				"type": "fire", 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				], 
				"when": "nth"
			}
		], 
		"nth": 3, 
		"tok": {
			"weaponDamage": [
				9000, 
				320, 
				"%"
			], 
			"sweep": [
				9000, 
				320, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_wb_cleave_twin", 
			"sp_wb_cleave_affliction", 
			"sp_wb_cleave_ruin"
		]
	}, 
	"wb_talon": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "basic", 
		"lvl": 6, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_talon", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Double Blow", 
		"desc": "Two fast blows at the target, each for {weaponDamage} weapon damage.", 
		"cast": 12, 
		"hits": [
			{
				"a": "t", 
				"pm": 600, 
				"lv": 21
			}, 
			{
				"a": "t", 
				"pm": 600, 
				"lv": 21
			}
		], 
		"tok": {
			"weaponDamage": [
				6000, 
				210, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_wb_talon_deadly", 
			"sp_wb_talon_twin", 
			"sp_wb_talon_ruin"
		]
	}, 
	"wb_crack": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "basic", 
		"lvl": 12, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_crack", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Bonebreaker", 
		"desc": "A crushing blow for {weaponDamage} weapon damage that Sunders the target's armor.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 950, 
				"lv": 34, 
				"st": [
					[
						"sunder", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				340, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_wb_crack_twin", 
			"sp_wb_crack_deadly", 
			"sp_wb_crack_ruin"
		]
	}, 
	"wb_swing": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "basic", 
		"lvl": 16, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_swing", 
		"gain": 8, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Censer Swing", 
		"desc": "Swing the burning censer for {weaponDamage} weapon damage to the target and every enemy within 1.5 m. Every fourth swing adds 1 Zeal to your aura.", 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 880, 
				"lv": 31, 
				"r": 15
			}
		], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"glow", 
						1
					]
				], 
				"sel": "ab:wb_swing", 
				"nth": 40000
			}
		], 
		"tok": {
			"weaponDamage": [
				8800, 
				310, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_wb_swing_wide", 
			"sp_wb_swing_twin", 
			"sp_wb_swing_ruin"
		]
	}, 
	"wb_thrust": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "basic", 
		"lvl": 20, 
		"tags": [
			"basic", 
			"fire", 
			"attack", 
			"melee"
		], 
		"type": "fire", 
		"reach": 15, 
		"icon": "S_wb_thrust", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Cinder Toss", 
		"desc": "Hurl a cinder from the censer at the target for {weaponDamage} weapon damage as fire. Enemies right behind it take {pierce}. Each has a {chance} chance to start Burning.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 950, 
				"lv": 34, 
				"st": [
					[
						"burn", 
						3500, 
						0, 
						1, 
						""
					]
				]
			}, 
			{
				"a": "others", 
				"pm": 500, 
				"lv": 18, 
				"r": 20, 
				"st": [
					[
						"burn", 
						3500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9500, 
				340, 
				"%"
			], 
			"pierce": [
				5000, 
				180, 
				"%"
			], 
			"chance": [
				3500, 
				0, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_wb_thrust_affliction", 
			"sp_wb_thrust_twin", 
			"sp_wb_thrust_ruin"
		]
	}, 
	"wb_bite": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "basic", 
		"lvl": 26, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_bite", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Punishing Blow", 
		"desc": "A heavy blow for {weaponDamage} weapon damage. A critical blow adds 1 Zeal to your aura.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 1050, 
				"lv": 38
			}
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"glow", 
						1
					]
				], 
				"sel": "ab:wb_bite", 
				"if": [
					"crit", 
					"main"
				], 
				"icd": 15000
			}
		], 
		"tok": {
			"weaponDamage": [
				10500, 
				380, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_wb_bite_deadly", 
			"sp_wb_bite_twin", 
			"sp_wb_bite_ruin"
		]
	}, 
	"wb_bash": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "basic", 
		"lvl": 34, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee", 
			"guard"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_bash", 
		"gain": 7, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Penitent Bash", 
		"desc": "Ram the target with your shoulder for {weaponDamage} weapon damage and Stagger it. At most once every 6 s it also gives you a barrier of {shield} of Max HP.", 
		"cast": 10, 
		"hits": [
			{
				"a": "t", 
				"pm": 900, 
				"lv": 32, 
				"st": [
					[
						"stagger", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"buff", 
						"wb_bashguard"
					]
				], 
				"sel": "ab:wb_bash", 
				"icd": 60000
			}
		], 
		"tok": {
			"weaponDamage": [
				9000, 
				320, 
				"%"
			], 
			"shield": [
				400, 
				0, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"basic", 
			"buff", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_wb_bash_twin", 
			"sp_wb_bash_scaleskin", 
			"sp_wb_bash_ruin"
		]
	}, 
	"wb_sweep": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "basic", 
		"lvl": 42, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_sweep", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Ash Sweep", 
		"desc": "Sweep through every enemy within 3 m for {weaponDamage} weapon damage, with a {chance} chance to set each one Burning.", 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 800, 
				"lv": 29, 
				"r": 30, 
				"st": [
					[
						"burn", 
						2500, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				8000, 
				290, 
				"%"
			], 
			"chance": [
				2500, 
				0, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"basic", 
			"damage", 
			"gain", 
			"hits", 
			"physical", 
			"status"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_wb_sweep_wide", 
			"sp_wb_sweep_affliction", 
			"sp_wb_sweep_ruin"
		]
	}, 
	"wb_claw": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "basic", 
		"lvl": 54, 
		"tags": [
			"basic", 
			"physical", 
			"attack", 
			"melee"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_claw", 
		"gain": 6, 
		"cost": 0, 
		"cd": 0, 
		"stand": 0, 
		"name": "Flagellate", 
		"desc": "Three lashing blows, each for {weaponDamage} weapon damage. With 5 Zeal the last one bursts in dark fire for {burst} more within 2 m.", 
		"cast": 14, 
		"hits": [
			{
				"a": "t", 
				"pm": 460, 
				"lv": 17
			}, 
			{
				"a": "t", 
				"pm": 460, 
				"lv": 17
			}, 
			{
				"a": "t", 
				"pm": 460, 
				"lv": 17
			}
		], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"dmg", 
						"$burst", 
						"fire", 
						"splash", 
						20
					]
				], 
				"sel": "ab:wb_claw", 
				"if": [
					"h:glow:5"
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				4600, 
				170, 
				"%"
			], 
			"burst": [
				6000, 
				220, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"basic", 
			"damage", 
			"fire", 
			"gain", 
			"hits", 
			"physical"
		], 
		"props": [
			"attack", 
			"melee"
		], 
		"sups": [
			"sp_wb_claw_deadly", 
			"sp_wb_claw_twin", 
			"sp_wb_claw_ruin"
		]
	}, 
	"wb_fang": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "strong", 
		"lvl": 4, 
		"tags": [
			"strong", 
			"physical", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_fang", 
		"gain": 0, 
		"cost": 35, 
		"cd": 0, 
		"stand": 300, 
		"name": "Hammer of Doom", 
		"desc": "Bring the mace down for {weaponDamage} weapon damage to the target and every enemy within 1.5 m. With 5 Zeal it bursts in dark fire for {burst} more within 2.5 m.", 
		"cast": 10, 
		"hits": [
			{
				"a": "splash", 
				"pm": 2300, 
				"lv": 85, 
				"r": 15
			}
		], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"dmg", 
						"$burst", 
						"fire", 
						"splash", 
						25
					]
				], 
				"sel": "ab:wb_fang", 
				"if": [
					"h:glow:5"
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				23000, 
				850, 
				"%"
			], 
			"burst": [
				12000, 
				450, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"physical", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_wb_fang_twin", 
			"sp_wb_fang_glowforged", 
			"sp_wb_fang_ruin"
		]
	}, 
	"wb_phoenix": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "strong", 
		"lvl": 5, 
		"tags": [
			"strong", 
			"fire", 
			"attack", 
			"aoe", 
			"projectile"
		], 
		"type": "fire", 
		"reach": 80, 
		"icon": "S_wb_phoenix", 
		"gain": 0, 
		"cost": 40, 
		"cd": 0, 
		"stand": 0, 
		"name": "Hurled Censer", 
		"desc": "Hurl the burning censer through every enemy within 8 m. It flies back and hits them again: {weaponDamage} weapon damage as fire each time, and they are Burning.", 
		"cast": 60, 
		"hits": [
			{
				"a": "all", 
				"pm": 820, 
				"lv": 30, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}, 
			{
				"a": "all", 
				"pm": 820, 
				"lv": 30
			}
		], 
		"tok": {
			"weaponDamage": [
				8200, 
				300, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"projectile", 
			"aoe"
		], 
		"sups": [
			"sp_wb_phoenix_twin", 
			"sp_wb_phoenix_glowforged", 
			"sp_wb_phoenix_ruin"
		]
	}, 
	"wb_spiral": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "strong", 
		"lvl": 10, 
		"tags": [
			"strong", 
			"physical", 
			"attack", 
			"melee", 
			"aoe", 
			"channel", 
			"duration"
		], 
		"type": "physical", 
		"reach": 30, 
		"icon": "S_wb_spiral", 
		"gain": 0, 
		"cost": 50, 
		"cd": 0, 
		"stand": 0, 
		"name": "Whirling Censer", 
		"desc": "Whirl the censer for {duration}, hitting everything within 3 m for {weaponDamage} weapon damage with every turn.", 
		"cast": 30, 
		"hits": [
			{
				"a": "near", 
				"pm": 750, 
				"lv": 27, 
				"r": 30
			}
		], 
		"chan": [
			2400, 
			400
		], 
		"keep": true, 
		"move": true, 
		"tok": {
			"weaponDamage": [
				7500, 
				270, 
				"%"
			], 
			"duration": [
				24000, 
				0, 
				"s"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"chan", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe", 
			"channel"
		], 
		"sups": [
			"sp_wb_spiral_wide", 
			"sp_wb_spiral_twin", 
			"sp_wb_spiral_ruin"
		]
	}, 
	"wb_wing": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "strong", 
		"lvl": 18, 
		"tags": [
			"strong", 
			"physical", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 70, 
		"icon": "S_wb_wing", 
		"gain": 0, 
		"cost": 50, 
		"cd": 0, 
		"stand": 400, 
		"name": "Doom Leap", 
		"desc": "Leap onto the farthest enemy within 7 m and slam down: {weaponDamage} weapon damage to everything within 3 m, and they are thrown back.", 
		"cast": 70, 
		"hits": [
			{
				"a": "near", 
				"pm": 2000, 
				"lv": 75, 
				"r": 30
			}
		], 
		"dash": true, 
		"aim": "far", 
		"knock": [
			15, 
			0
		], 
		"tok": {
			"weaponDamage": [
				20000, 
				750, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_wb_wing_wide", 
			"sp_wb_wing_glowforged", 
			"sp_wb_wing_ruin"
		]
	}, 
	"wb_sky": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "strong", 
		"lvl": 22, 
		"tags": [
			"strong", 
			"physical", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_sky", 
		"gain": 0, 
		"cost": 45, 
		"cd": 0, 
		"stand": 300, 
		"name": "Grave Arc", 
		"desc": "A wide arc of the mace: {weaponDamage} weapon damage to every enemy within 4 m.", 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 2600, 
				"lv": 95, 
				"r": 40
			}
		], 
		"tok": {
			"weaponDamage": [
				26000, 
				950, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_wb_sky_wide", 
			"sp_wb_sky_deadly", 
			"sp_wb_sky_thrift"
		]
	}, 
	"wb_rift": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "strong", 
		"lvl": 28, 
		"tags": [
			"strong", 
			"fire", 
			"aoe", 
			"duration"
		], 
		"type": "fire", 
		"reach": 80, 
		"icon": "S_wb_rift", 
		"gain": 0, 
		"cost": 55, 
		"cd": 0, 
		"stand": 0, 
		"name": "Cursed Ground", 
		"desc": "Curse the ground under the target. For {duration} it erupts every half second: {weaponDamage} weapon damage as fire within 3 m, and they are Burning.", 
		"cast": 60, 
		"hits": [
			{
				"a": "splash", 
				"pm": 520, 
				"lv": 19, 
				"r": 30, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"zone": [
			3000, 
			500
		], 
		"tok": {
			"weaponDamage": [
				5200, 
				190, 
				"%"
			], 
			"duration": [
				30000, 
				0, 
				"s"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong", 
			"zone"
		], 
		"props": [
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_wb_rift_linger", 
			"sp_wb_rift_second_field", 
			"sp_wb_rift_ruin"
		]
	}, 
	"wb_breath": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "strong", 
		"lvl": 32, 
		"tags": [
			"strong", 
			"fire", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 50, 
		"icon": "S_wb_breath", 
		"gain": 0, 
		"cost": 60, 
		"cd": 0, 
		"stand": 350, 
		"name": "Censer Blaze", 
		"desc": "Swing the censer in a wave of dark fire over everything within 5 m: {weaponDamage} weapon damage as fire, and they are Burning.", 
		"cast": 40, 
		"hits": [
			{
				"a": "near", 
				"pm": 1900, 
				"lv": 70, 
				"r": 50, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				19000, 
				700, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"aoe"
		], 
		"sups": [
			"sp_wb_breath_wide", 
			"sp_wb_breath_affliction", 
			"sp_wb_breath_glowforged"
		]
	}, 
	"wb_charge": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "strong", 
		"lvl": 40, 
		"tags": [
			"strong", 
			"fire", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "fire", 
		"reach": 70, 
		"icon": "S_wb_charge", 
		"gain": 0, 
		"cost": 60, 
		"cd": 0, 
		"stand": 300, 
		"name": "Zealot's Charge", 
		"desc": "Charge through every enemy in your way, up to 7 m: {weaponDamage} weapon damage as fire to each, and they are Burning.", 
		"cast": 60, 
		"hits": [
			{
				"a": "all", 
				"pm": 2100, 
				"lv": 78, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"dash": true, 
		"aim": "far", 
		"tok": {
			"weaponDamage": [
				21000, 
				780, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"fire", 
			"hits", 
			"status", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_wb_charge_twin", 
			"sp_wb_charge_glowforged", 
			"sp_wb_charge_ruin"
		]
	}, 
	"wb_cata": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "strong", 
		"lvl": 48, 
		"tags": [
			"strong", 
			"physical", 
			"fire", 
			"attack", 
			"melee", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 10, 
		"icon": "S_wb_cata", 
		"gain": 0, 
		"cost": 80, 
		"cd": 0, 
		"stand": 450, 
		"name": "Final Verdict", 
		"desc": "Pass the final verdict: {weaponDamage} weapon damage to everything within 4 m. Spends all Zeal: each one adds {bonus} damage.", 
		"cast": 10, 
		"hits": [
			{
				"a": "near", 
				"pm": 4000, 
				"lv": 145, 
				"r": 40
			}
		], 
		"spend": [
			"glow", 
			2000, 
			0
		], 
		"tok": {
			"weaponDamage": [
				40000, 
				1450, 
				"%"
			], 
			"bonus": [
				2000, 
				0, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cost", 
			"damage", 
			"hits", 
			"physical", 
			"spend", 
			"strong"
		], 
		"props": [
			"attack", 
			"melee", 
			"aoe"
		], 
		"sups": [
			"sp_wb_cata_deadly", 
			"sp_wb_cata_wide", 
			"sp_wb_cata_ruin"
		]
	}, 
	"wb_roar": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "special", 
		"lvl": 10, 
		"tags": [
			"special", 
			"shout", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 40, 
		"icon": "S_wb_roar", 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 300, 
		"name": "Doom Toll", 
		"desc": "Ring the toll of doom at everything within 4 m: {weaponDamage} weapon damage, and they are Dazed for a moment.", 
		"cast": 40, 
		"hits": [
			{
				"a": "near", 
				"pm": 900, 
				"lv": 33, 
				"r": 40, 
				"st": [
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"tok": {
			"weaponDamage": [
				9000, 
				330, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"aoe"
		], 
		"sups": [
			"sp_wb_roar_wide", 
			"sp_wb_roar_haste", 
			"sp_wb_roar_affliction"
		]
	}, 
	"wb_ward": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "special", 
		"lvl": 14, 
		"tags": [
			"special", 
			"guard", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_wb_ward", 
		"gain": 0, 
		"cost": 0, 
		"cd": 26000, 
		"stand": 0, 
		"name": "Ward of Ash", 
		"desc": "Used below 50% Life. A shell of ash closes around you and absorbs {shield} of Max HP for {duration}.", 
		"cast": 25, 
		"buffs": [
			"wb_ward"
		], 
		"hp_below": 50, 
		"tok": {
			"shield": [
				2000, 
				60, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"buff", 
			"cd", 
			"physical", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_wb_ward_lasting", 
			"sp_wb_ward_fortify", 
			"sp_wb_ward_renewal"
		]
	}, 
	"wb_brand": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "special", 
		"lvl": 24, 
		"tags": [
			"special", 
			"fire", 
			"aoe", 
			"duration"
		], 
		"type": "fire", 
		"reach": 100, 
		"icon": "S_wb_brand", 
		"gain": 0, 
		"cost": 0, 
		"cd": 18000, 
		"stand": 0, 
		"name": "Brand of Sin", 
		"desc": "Brand the target with the mark of sin. After {delay} it erupts: {weaponDamage} weapon damage as fire within 3.5 m, and everything is Burning.", 
		"cast": 40, 
		"hits": [
			{
				"a": "splash", 
				"pm": 3600, 
				"lv": 110, 
				"r": 35, 
				"st": [
					[
						"burn", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"zone": [
			1500, 
			1500
		], 
		"tok": {
			"weaponDamage": [
				36000, 
				1100, 
				"%"
			], 
			"delay": [
				15000, 
				0, 
				"s"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_wb_brand_second_field", 
			"sp_wb_brand_haste", 
			"sp_wb_brand_deadly"
		]
	}, 
	"wb_ash": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "special", 
		"lvl": 30, 
		"tags": [
			"special", 
			"fire", 
			"aoe", 
			"duration"
		], 
		"type": "fire", 
		"reach": 90, 
		"icon": "S_wb_ash", 
		"gain": 0, 
		"cost": 0, 
		"cd": 24000, 
		"stand": 0, 
		"name": "Ashfall", 
		"desc": "Ash and embers rain over the target for {duration}: every half second {weaponDamage} weapon damage as fire within 3 m, with a {chance} chance to set each enemy Burning.", 
		"cast": 80, 
		"hits": [
			{
				"a": "splash", 
				"pm": 260, 
				"lv": 9, 
				"r": 30, 
				"st": [
					[
						"burn", 
						3000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"zone": [
			5000, 
			500
		], 
		"tok": {
			"weaponDamage": [
				2600, 
				90, 
				"%"
			], 
			"duration": [
				50000, 
				0, 
				"s"
			], 
			"chance": [
				3000, 
				0, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"fire", 
			"hits", 
			"special", 
			"status", 
			"zone"
		], 
		"props": [
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_wb_ash_linger", 
			"sp_wb_ash_second_field", 
			"sp_wb_ash_deadly"
		]
	}, 
	"wb_gale": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "special", 
		"lvl": 38, 
		"tags": [
			"special", 
			"physical", 
			"aoe"
		], 
		"type": "physical", 
		"reach": 80, 
		"icon": "S_wb_gale", 
		"gain": 0, 
		"cost": 0, 
		"cd": 16000, 
		"stand": 0, 
		"name": "Chains of Penance", 
		"desc": "Burning chains lash out and drag every enemy within 8 m to you: {weaponDamage} weapon damage, and they are Dazed.", 
		"cast": 60, 
		"hits": [
			{
				"a": "all", 
				"pm": 1100, 
				"lv": 40, 
				"st": [
					[
						"dazed", 
						10000, 
						0, 
						1, 
						""
					]
				]
			}
		], 
		"pull": true, 
		"tok": {
			"weaponDamage": [
				11000, 
				400, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"status"
		], 
		"props": [
			"aoe"
		], 
		"sups": [
			"sp_wb_gale_haste", 
			"sp_wb_gale_twin", 
			"sp_wb_gale_scaleskin"
		]
	}, 
	"wb_form": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "special", 
		"lvl": 46, 
		"tags": [
			"special", 
			"fire", 
			"aura", 
			"duration"
		], 
		"type": "fire", 
		"reach": 990, 
		"icon": "S_wb_form", 
		"gain": 0, 
		"cost": 0, 
		"cd": 60000, 
		"stand": 0, 
		"name": "Judgment", 
		"desc": "Become Judgment for {duration}: all your equipped auras burn at once at full Zeal, you deal {value} more damage, and every second a ring of dark fire burns everything within 5 m for {breath} weapon damage.", 
		"cast": 60, 
		"buffs": [
			"dragonform"
		], 
		"tok": {
			"duration": [
				80000, 
				0, 
				"s"
			], 
			"value": [
				1500, 
				0, 
				"%"
			], 
			"breath": [
				14000, 
				500, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"buff", 
			"cd", 
			"fire", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_wb_form_lasting", 
			"sp_wb_form_haste", 
			"sp_wb_form_scaleskin"
		]
	}, 
	"wb_bell": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "special", 
		"lvl": 20, 
		"tags": [
			"special", 
			"aoe", 
			"duration"
		], 
		"type": "physical", 
		"reach": 90, 
		"icon": "S_wb_bell", 
		"gain": 0, 
		"cost": 0, 
		"cd": 20000, 
		"stand": 0, 
		"name": "Doom Bell", 
		"desc": "Raise a doom bell over the target for {duration}. Every second it tolls for {weaponDamage} weapon damage within 3.5 m, and a toll that hits gives you 1 Zeal.", 
		"cast": 50, 
		"hits": [
			{
				"a": "splash", 
				"pm": 700, 
				"lv": 26, 
				"r": 35
			}
		], 
		"zone": [
			8000, 
			1000
		], 
		"rules": [
			{
				"on": "hit", 
				"do": [
					[
						"glow", 
						1
					]
				], 
				"sel": "ab:wb_bell", 
				"icd": 9000
			}
		], 
		"tok": {
			"weaponDamage": [
				7000, 
				260, 
				"%"
			], 
			"duration": [
				80000, 
				0, 
				"s"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"area", 
			"cd", 
			"damage", 
			"hits", 
			"physical", 
			"special", 
			"zone"
		], 
		"props": [
			"aoe", 
			"duration"
		], 
		"sups": [
			"sp_wb_bell_linger", 
			"sp_wb_bell_glowforged", 
			"sp_wb_bell_wide"
		]
	}, 
	"wb_vow": {
		"cls": "doomcaller", 
		"fam": "doomcaller", 
		"kind": "special", 
		"lvl": 34, 
		"tags": [
			"special", 
			"aura", 
			"duration"
		], 
		"type": "physical", 
		"reach": 990, 
		"icon": "S_wb_vow", 
		"gain": 0, 
		"cost": 0, 
		"cd": 16000, 
		"stand": 0, 
		"name": "Vow of Ruin", 
		"desc": "Needs 3 Zeal. Your active aura releases all its Zeal at once and stays on. For {duration} you gain {speed} Attack Speed and {value} more damage for each Zeal released.", 
		"cast": 30, 
		"need": [
			"glow", 
			3
		], 
		"rules": [
			{
				"on": "cast", 
				"do": [
					[
						"aura_unleash"
					]
				], 
				"sel": "ab:wb_vow"
			}
		], 
		"tok": {
			"duration": [
				60000, 
				0, 
				"s"
			], 
			"speed": [
				800, 
				0, 
				"%"
			], 
			"value": [
				1000, 
				0, 
				"%"
			]
		}, 
		"wt": [
			"mace"
		], 
		"ft": [
			"buff", 
			"cd", 
			"special"
		], 
		"props": [
			"duration"
		], 
		"sups": [
			"sp_wb_vow_lasting", 
			"sp_wb_vow_haste", 
			"sp_wb_vow_scaleskin"
		]
	}
}
const SUPPORTS: = {
	"sp_r_quarry_haste": {
		"name": "Quarry: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "r_quarry", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_r_quarry_deadly": {
		"name": "Quarry: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "r_quarry", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_r_quarry_ruin": {
		"name": "Quarry: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "r_quarry", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_a_hemo_ruin": {
		"name": "Hemorrhage: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "a_hemo", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_a_hemo_deadly": {
		"name": "Hemorrhage: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "a_hemo", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_a_hemo_thrift": {
		"name": "Hemorrhage: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "a_hemo", 
		"lvl": 48, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_a_dance_lasting": {
		"name": "Blade Dance: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "a_dance", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_a_dance_haste": {
		"name": "Blade Dance: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "a_dance", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_a_dance_renewal": {
		"name": "Blade Dance: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2000, 
				0
			]
		], 
		"for": "a_dance", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_mk_rising_twin": {
		"name": "Rising Fist: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "mk_rising", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_mk_rising_deadly": {
		"name": "Rising Fist: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "mk_rising", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_mk_rising_ruin": {
		"name": "Rising Fist: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "mk_rising", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_mk_pendulum_wide": {
		"name": "Pendulum: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "mk_pendulum", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_mk_pendulum_ruin": {
		"name": "Pendulum: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "mk_pendulum", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_mk_pendulum_thrift": {
		"name": "Pendulum: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "mk_pendulum", 
		"lvl": 48, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_m_surge_wide": {
		"name": "Mana Surge: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "m_surge", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_m_surge_ruin": {
		"name": "Mana Surge: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "m_surge", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_m_surge_deadly": {
		"name": "Mana Surge: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "m_surge", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_m_sling_twin": {
		"name": "Spellsling: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "m_sling", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_m_sling_deadly": {
		"name": "Spellsling: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "m_sling", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_m_sling_ruin": {
		"name": "Spellsling: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "m_sling", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_el_release_wide": {
		"name": "Elemental Release: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "el_release", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_el_release_ruin": {
		"name": "Elemental Release: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "el_release", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_el_release_thrift": {
		"name": "Elemental Release: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "el_release", 
		"lvl": 48, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_el_twin_twin": {
		"name": "Twin Sparks: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "el_twin", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_el_twin_deadly": {
		"name": "Twin Sparks: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "el_twin", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_el_twin_ruin": {
		"name": "Twin Sparks: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "el_twin", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_k_guard_lasting": {
		"name": "Counterguard: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "k_guard", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_k_guard_haste": {
		"name": "Counterguard: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "k_guard", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_k_guard_renewal": {
		"name": "Counterguard: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2000, 
				0
			]
		], 
		"for": "k_guard", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_k_windup_wide": {
		"name": "Wind-Up: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "k_windup", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_k_windup_ruin": {
		"name": "Wind-Up: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "k_windup", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_k_windup_thrift": {
		"name": "Wind-Up: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "k_windup", 
		"lvl": 48, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_k_knell_twin": {
		"name": "Death Knell: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_knell", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_knell_deadly": {
		"name": "Death Knell: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "k_knell", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_k_knell_ruin": {
		"name": "Death Knell: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "k_knell", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_k_skewer_wide": {
		"name": "Skewer: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "k_skewer", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_k_skewer_deadly": {
		"name": "Skewer: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "k_skewer", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_k_skewer_thrift": {
		"name": "Skewer: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "k_skewer", 
		"lvl": 48, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_k_hew_twin": {
		"name": "Hew: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_hew", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_hew_affliction": {
		"name": "Hew: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "k_hew", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_k_hew_ruin": {
		"name": "Hew: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "k_hew", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_k_rivet_affliction": {
		"name": "Rivet: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "k_rivet", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_k_rivet_twin": {
		"name": "Rivet: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_rivet", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_rivet_deadly": {
		"name": "Rivet: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "k_rivet", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_k_arc_twin": {
		"name": "Wide Arc: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_arc", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_arc_wide": {
		"name": "Wide Arc: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "k_arc", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_k_arc_deadly": {
		"name": "Wide Arc: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "k_arc", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_k_kindle_twin": {
		"name": "Kindle: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_kindle", 
		"lvl": 42, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_kindle_affliction": {
		"name": "Kindle: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "k_kindle", 
		"lvl": 42, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_k_kindle_deadly": {
		"name": "Kindle: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "k_kindle", 
		"lvl": 42, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_k_split_wide": {
		"name": "Skullsplitter: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "k_split", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_k_split_twin": {
		"name": "Skullsplitter: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_split", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_split_ruin": {
		"name": "Skullsplitter: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "k_split", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_k_tremor_twin": {
		"name": "Tremor: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_tremor", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_tremor_affliction": {
		"name": "Tremor: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "k_tremor", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_k_tremor_ruin": {
		"name": "Tremor: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "k_tremor", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_k_tempest_long_chan": {
		"name": "Iron Gyre: Long Channel", 
		"desc": "Lasts {chandur} longer and pulses {chanspd} faster.", 
		"mods": [
			[
				"chandur", 
				4000, 
				0
			], 
			[
				"chanspd", 
				2500, 
				0
			]
		], 
		"for": "k_tempest", 
		"lvl": 40, 
		"tok": {
			"chandur": [
				4000, 
				0, 
				"%"
			], 
			"chanspd": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Magic06"
	}, 
	"sp_k_tempest_wide": {
		"name": "Iron Gyre: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "k_tempest", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_k_tempest_ruin": {
		"name": "Iron Gyre: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "k_tempest", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_k_oath_wide": {
		"name": "Oathfire: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "k_oath", 
		"lvl": 48, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_k_oath_twin": {
		"name": "Oathfire: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_oath", 
		"lvl": 48, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_oath_thrift": {
		"name": "Oathfire: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "k_oath", 
		"lvl": 48, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_k_banner_lasting": {
		"name": "War Banner: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "k_banner", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_k_banner_renewal": {
		"name": "War Banner: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2500, 
				0
			]
		], 
		"for": "k_banner", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_k_banner_haste": {
		"name": "War Banner: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "k_banner", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_k_aegis_lasting": {
		"name": "Aegis: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "k_aegis", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_k_aegis_fortify": {
		"name": "Aegis: Fortify", 
		"desc": "Its barrier is {buffpot} stronger.", 
		"mods": [
			[
				"buffpot", 
				5000, 
				0
			]
		], 
		"for": "k_aegis", 
		"lvl": 40, 
		"tok": {
			"buffpot": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "A_Armour02"
	}, 
	"sp_k_aegis_renewal": {
		"name": "Aegis: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2500, 
				0
			]
		], 
		"for": "k_aegis", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_k_leash_twin": {
		"name": "Reeling Chain: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_leash", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_leash_wide": {
		"name": "Reeling Chain: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "k_leash", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_k_leash_haste": {
		"name": "Reeling Chain: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "k_leash", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_k_leap_twin": {
		"name": "Skyfall: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_leap", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_leap_affliction": {
		"name": "Skyfall: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "k_leap", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_k_leap_deadly": {
		"name": "Skyfall: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "k_leap", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_k_stand_lasting": {
		"name": "Last Stand: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "k_stand", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_k_stand_haste": {
		"name": "Last Stand: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "k_stand", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_k_stand_renewal": {
		"name": "Last Stand: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				3000, 
				0
			]
		], 
		"for": "k_stand", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_k_exec_twin": {
		"name": "Headsman: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_exec", 
		"lvl": 46, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_exec_deadly": {
		"name": "Headsman: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "k_exec", 
		"lvl": 46, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_k_exec_haste": {
		"name": "Headsman: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "k_exec", 
		"lvl": 46, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_k_squire_pack": {
		"name": "Spectral Squire: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "k_squire", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_k_squire_horde": {
		"name": "Spectral Squire: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "k_squire", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_k_squire_thrift": {
		"name": "Spectral Squires: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "k_squire", 
		"lvl": 40, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_k_legion_feral": {
		"name": "Phantom Legion: Feral Rhythm", 
		"desc": "Allies act {sumspd} faster.", 
		"mods": [
			[
				"sumspd", 
				4000, 
				0
			]
		], 
		"for": "k_legion", 
		"lvl": 40, 
		"tok": {
			"sumspd": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind03"
	}, 
	"sp_k_legion_enduring": {
		"name": "Phantom Legion: Enduring Bond", 
		"desc": "Allies stay {sumdur} longer.", 
		"mods": [
			[
				"sumdur", 
				6000, 
				0
			]
		], 
		"for": "k_legion", 
		"lvl": 40, 
		"tok": {
			"sumdur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff04"
	}, 
	"sp_k_legion_haste": {
		"name": "Phantom Legion: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "k_legion", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_r_quick_twin": {
		"name": "Quickshot: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_quick", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_r_quick_affliction": {
		"name": "Quickshot: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "r_quick", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_r_quick_ruin": {
		"name": "Quickshot: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "r_quick", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_r_split_arc": {
		"name": "Splinter Shot: Arcing", 
		"desc": "Jumps to {jumps} more enemies.", 
		"mods": [
			[
				"jumps", 
				20000, 
				0
			]
		], 
		"for": "r_split", 
		"lvl": 40, 
		"tok": {
			"jumps": [
				20000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_Thunder04"
	}, 
	"sp_r_split_twin": {
		"name": "Splinter Shot: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_split", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_r_split_deadly": {
		"name": "Splinter Shot: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "r_split", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_r_thorn_affliction": {
		"name": "Thornhead: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "r_thorn", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_r_thorn_twin": {
		"name": "Thornhead: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_thorn", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_r_thorn_ruin": {
		"name": "Thornhead: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "r_thorn", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_r_gale_twin": {
		"name": "Gale Arrow: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_gale", 
		"lvl": 42, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_r_gale_wide": {
		"name": "Gale Arrow: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "r_gale", 
		"lvl": 42, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_r_gale_ruin": {
		"name": "Gale Arrow: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "r_gale", 
		"lvl": 42, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_r_dead_twin": {
		"name": "Deadeye: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_dead", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_r_dead_devour": {
		"name": "Deadeye: Devour", 
		"desc": "Consumed conditions deal {eat} more damage.", 
		"mods": [
			[
				"eat", 
				5000, 
				0
			]
		], 
		"for": "r_dead", 
		"lvl": 40, 
		"tok": {
			"eat": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Shadow06"
	}, 
	"sp_r_dead_deadly": {
		"name": "Deadeye: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "r_dead", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_r_keg_second_field": {
		"name": "Powder Keg: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "r_keg", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_r_keg_linger": {
		"name": "Powder Keg: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "r_keg", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_r_keg_haste": {
		"name": "Powder Keg: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "r_keg", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_r_hail_twin": {
		"name": "Eightfold Volley: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_hail", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_r_hail_thrift": {
		"name": "Eightfold Volley: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "r_hail", 
		"lvl": 40, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_r_hail_ruin": {
		"name": "Eightfold Volley: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "r_hail", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_r_sting_affliction": {
		"name": "Serpent's Kiss: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "r_sting", 
		"lvl": 48, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_r_sting_twin": {
		"name": "Serpent's Kiss: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_sting", 
		"lvl": 48, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_r_sting_deadly": {
		"name": "Serpent's Kiss: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "r_sting", 
		"lvl": 48, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_r_snare_affliction": {
		"name": "Snare: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "r_snare", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_r_snare_twin": {
		"name": "Snare: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_snare", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_r_snare_deadly": {
		"name": "Snare: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "r_snare", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_r_hawk_pack": {
		"name": "Skyhunter: Pack Hunt", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_hawk", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Fang"
	}, 
	"sp_r_hawk_enduring": {
		"name": "Skyhunter: Enduring Bond", 
		"desc": "Allies stay {sumdur} longer.", 
		"mods": [
			[
				"sumdur", 
				6000, 
				0
			]
		], 
		"for": "r_hawk", 
		"lvl": 40, 
		"tok": {
			"sumdur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff04"
	}, 
	"sp_r_hawk_deadly": {
		"name": "Skyhunter: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "r_hawk", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_r_flip_lasting": {
		"name": "Backflip: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "r_flip", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_r_flip_haste": {
		"name": "Backflip: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "r_flip", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_r_flip_renewal": {
		"name": "Backflip: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2000, 
				0
			]
		], 
		"for": "r_flip", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_r_rain_second_field": {
		"name": "Thornfall: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "r_rain", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_r_rain_linger": {
		"name": "Thornfall: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "r_rain", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_r_rain_deadly": {
		"name": "Thornfall: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "r_rain", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_r_decoy_lasting": {
		"name": "Decoy: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "r_decoy", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_r_decoy_renewal": {
		"name": "Decoy: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2500, 
				0
			]
		], 
		"for": "r_decoy", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_r_decoy_haste": {
		"name": "Decoy: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "r_decoy", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_r_kill_affliction": {
		"name": "Killzone: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "r_kill", 
		"lvl": 46, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_r_kill_twin": {
		"name": "Killzone: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_kill", 
		"lvl": 46, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_r_kill_deadly": {
		"name": "Killzone: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "r_kill", 
		"lvl": 46, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_r_ballista_pack": {
		"name": "Ballista: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_ballista", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_r_ballista_feral": {
		"name": "Ballista: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "r_ballista", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_r_ballista_thrift": {
		"name": "Ballista: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "r_ballista", 
		"lvl": 40, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_r_bear_enduring": {
		"name": "Treant Guardian: Enduring Bond", 
		"desc": "Allies stay {sumdur} longer.", 
		"mods": [
			[
				"sumdur", 
				6000, 
				0
			]
		], 
		"for": "r_bear", 
		"lvl": 40, 
		"tok": {
			"sumdur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff04"
	}, 
	"sp_r_bear_pack": {
		"name": "Treant Guardian: Pack Hunt", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "r_bear", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Fang"
	}, 
	"sp_r_bear_deadly": {
		"name": "Treant Guardian: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "r_bear", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_m_cinder_affliction": {
		"name": "Cinder: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "m_cinder", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_m_cinder_twin": {
		"name": "Cinder: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "m_cinder", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_m_cinder_ruin": {
		"name": "Cinder: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "m_cinder", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_m_rime_affliction": {
		"name": "Rimeshard: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "m_rime", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_m_rime_twin": {
		"name": "Rimeshard: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "m_rime", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_m_rime_deadly": {
		"name": "Rimeshard: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "m_rime", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_m_arc_arc": {
		"name": "Arc: Arcing", 
		"desc": "Jumps to {jumps} more enemies.", 
		"mods": [
			[
				"jumps", 
				20000, 
				0
			]
		], 
		"for": "m_arc", 
		"lvl": 40, 
		"tok": {
			"jumps": [
				20000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_Thunder04"
	}, 
	"sp_m_arc_affliction": {
		"name": "Arc: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "m_arc", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_m_arc_ruin": {
		"name": "Arc: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "m_arc", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_m_prism_twin": {
		"name": "Prism Bolt: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "m_prism", 
		"lvl": 42, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_m_prism_surge": {
		"name": "Prism Bolt: Mana Surge", 
		"desc": "Builds {gainpct} more Mana.", 
		"mods": [
			[
				"gainpct", 
				5000, 
				0
			]
		], 
		"for": "m_prism", 
		"lvl": 42, 
		"tok": {
			"gainpct": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue05"
	}, 
	"sp_m_prism_deadly": {
		"name": "Prism Bolt: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "m_prism", 
		"lvl": 42, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_m_pyre_affliction": {
		"name": "Pyre: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "m_pyre", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_m_pyre_wide": {
		"name": "Pyre: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "m_pyre", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_m_pyre_deadly": {
		"name": "Pyre: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "m_pyre", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_m_lance_affliction": {
		"name": "Glacier Lance: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "m_lance", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_m_lance_twin": {
		"name": "Glacier Lance: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "m_lance", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_m_lance_haste": {
		"name": "Glacier Lance: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "m_lance", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_m_clap_wide": {
		"name": "Stormbreak: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "m_clap", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_m_clap_affliction": {
		"name": "Stormbreak: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "m_clap", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_m_clap_thrift": {
		"name": "Stormbreak: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "m_clap", 
		"lvl": 40, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_m_conv_long_chan": {
		"name": "Convergence: Long Channel", 
		"desc": "Lasts {chandur} longer and pulses {chanspd} faster.", 
		"mods": [
			[
				"chandur", 
				4000, 
				0
			], 
			[
				"chanspd", 
				2500, 
				0
			]
		], 
		"for": "m_conv", 
		"lvl": 48, 
		"tok": {
			"chandur": [
				4000, 
				0, 
				"%"
			], 
			"chanspd": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Magic06"
	}, 
	"sp_m_conv_wide": {
		"name": "Convergence: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "m_conv", 
		"lvl": 48, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_m_conv_haste": {
		"name": "Convergence: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "m_conv", 
		"lvl": 48, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_m_ring_linger": {
		"name": "Rime Field: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "m_ring", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_m_ring_second_field": {
		"name": "Rime Field: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "m_ring", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_m_ring_haste": {
		"name": "Rime Field: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "m_ring", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_m_storm_feral": {
		"name": "Stormcell: Feral Rhythm", 
		"desc": "Allies act {sumspd} faster.", 
		"mods": [
			[
				"sumspd", 
				4000, 
				0
			]
		], 
		"for": "m_storm", 
		"lvl": 40, 
		"tok": {
			"sumspd": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind03"
	}, 
	"sp_m_storm_pack": {
		"name": "Stormcell: Pack Hunt", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "m_storm", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Fang"
	}, 
	"sp_m_storm_deadly": {
		"name": "Stormcell: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "m_storm", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_m_blink_wide": {
		"name": "Blink: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "m_blink", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_m_blink_twin": {
		"name": "Blink: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "m_blink", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_m_blink_ruin": {
		"name": "Blink: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "m_blink", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_m_meteor_second_field": {
		"name": "Skybreaker: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "m_meteor", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_m_meteor_linger": {
		"name": "Skybreaker: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "m_meteor", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_m_meteor_deadly": {
		"name": "Skybreaker: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "m_meteor", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_m_ward_lasting": {
		"name": "Spellward: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "m_ward", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_m_ward_fortify": {
		"name": "Spellward: Fortify", 
		"desc": "Its barrier is {buffpot} stronger.", 
		"mods": [
			[
				"buffpot", 
				5000, 
				0
			]
		], 
		"for": "m_ward", 
		"lvl": 40, 
		"tok": {
			"buffpot": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "A_Armour02"
	}, 
	"sp_m_ward_renewal": {
		"name": "Spellward: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2500, 
				0
			]
		], 
		"for": "m_ward", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_m_cata_affliction": {
		"name": "Trinity Tide: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "m_cata", 
		"lvl": 46, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_m_cata_wide": {
		"name": "Trinity Tide: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "m_cata", 
		"lvl": 46, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_m_cata_deadly": {
		"name": "Trinity Tide: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "m_cata", 
		"lvl": 46, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_m_imps_pack": {
		"name": "Ember Imp: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "m_imps", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_m_imps_horde": {
		"name": "Ember Imp: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "m_imps", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_m_imps_deadly": {
		"name": "Ember Imps: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "m_imps", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_m_colossus_enduring": {
		"name": "Ember Colossus: Enduring Bond", 
		"desc": "Allies stay {sumdur} longer.", 
		"mods": [
			[
				"sumdur", 
				6000, 
				0
			]
		], 
		"for": "m_colossus", 
		"lvl": 40, 
		"tok": {
			"sumdur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff04"
	}, 
	"sp_m_colossus_pack": {
		"name": "Ember Colossus: Pack Hunt", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "m_colossus", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Fang"
	}, 
	"sp_m_colossus_haste": {
		"name": "Ember Colossus: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "m_colossus", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_a_fang_twin": {
		"name": "Twin Fang: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_fang", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_a_fang_affliction": {
		"name": "Twin Fang: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "a_fang", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_a_fang_ruin": {
		"name": "Twin Fang: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "a_fang", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_a_open_twin": {
		"name": "Opener: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_open", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_a_open_lasting": {
		"name": "Opener: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "a_open", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_a_open_deadly": {
		"name": "Opener: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "a_open", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_a_venom_affliction": {
		"name": "Venom Fang: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "a_venom", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_a_venom_twin": {
		"name": "Venom Fang: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_venom", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_a_venom_ruin": {
		"name": "Venom Fang: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "a_venom", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_a_flurry_twin": {
		"name": "Shade Flurry: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_flurry", 
		"lvl": 42, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_a_flurry_gather": {
		"name": "Shade Flurry: Gathering", 
		"desc": "Grants {gen} more stack.", 
		"mods": [
			[
				"gen", 
				10000, 
				0
			]
		], 
		"for": "a_flurry", 
		"lvl": 42, 
		"tok": {
			"gen": [
				10000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_Buff03"
	}, 
	"sp_a_flurry_deadly": {
		"name": "Shade Flurry: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "a_flurry", 
		"lvl": 42, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_a_evis_wide": {
		"name": "Eviscerate: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "a_evis", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_a_evis_twin": {
		"name": "Eviscerate: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_evis", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_a_evis_overload": {
		"name": "Eviscerate: Overload", 
		"desc": "{more} more damage, but costs {cost} more Mana.", 
		"mods": [
			[
				"more", 
				5000, 
				0
			], 
			[
				"cost", 
				3000, 
				0
			]
		], 
		"for": "a_evis", 
		"lvl": 40, 
		"tok": {
			"more": [
				5000, 
				0, 
				"%"
			], 
			"cost": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Fire04"
	}, 
	"sp_a_fan_affliction": {
		"name": "Fan of Knives: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "a_fan", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_a_fan_twin": {
		"name": "Fan of Knives: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_fan", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_a_fan_overload": {
		"name": "Fan of Knives: Overload", 
		"desc": "{more} more damage, but costs {cost} more Mana.", 
		"mods": [
			[
				"more", 
				5000, 
				0
			], 
			[
				"cost", 
				3000, 
				0
			]
		], 
		"for": "a_fan", 
		"lvl": 40, 
		"tok": {
			"more": [
				5000, 
				0, 
				"%"
			], 
			"cost": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Fire04"
	}, 
	"sp_a_rupture_twin": {
		"name": "Rupture: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_rupture", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_a_rupture_affliction": {
		"name": "Rupture: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "a_rupture", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_a_rupture_deadly": {
		"name": "Rupture: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "a_rupture", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_a_coup_twin": {
		"name": "Coup de Grace: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_coup", 
		"lvl": 48, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_a_coup_overload": {
		"name": "Coup de Grace: Overload", 
		"desc": "{more} more damage, but costs {cost} more Mana.", 
		"mods": [
			[
				"more", 
				5000, 
				0
			], 
			[
				"cost", 
				3000, 
				0
			]
		], 
		"for": "a_coup", 
		"lvl": 48, 
		"tok": {
			"more": [
				5000, 
				0, 
				"%"
			], 
			"cost": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Fire04"
	}, 
	"sp_a_coup_ruin": {
		"name": "Coup de Grace: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "a_coup", 
		"lvl": 48, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_a_smoke_affliction": {
		"name": "Smoke Bomb: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "a_smoke", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_a_smoke_wide": {
		"name": "Smoke Bomb: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "a_smoke", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_a_smoke_deadly": {
		"name": "Smoke Bomb: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "a_smoke", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_a_step_twin": {
		"name": "Shadowstep: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_step", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_a_step_gather": {
		"name": "Shadowstep: Gathering", 
		"desc": "Grants {gen} more stack.", 
		"mods": [
			[
				"gen", 
				10000, 
				0
			]
		], 
		"for": "a_step", 
		"lvl": 40, 
		"tok": {
			"gen": [
				10000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_Buff03"
	}, 
	"sp_a_step_ruin": {
		"name": "Shadowstep: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "a_step", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_a_cuts_long_chan": {
		"name": "Thousand Cuts: Long Channel", 
		"desc": "Lasts {chandur} longer and pulses {chanspd} faster.", 
		"mods": [
			[
				"chandur", 
				4000, 
				0
			], 
			[
				"chanspd", 
				2500, 
				0
			]
		], 
		"for": "a_cuts", 
		"lvl": 40, 
		"tok": {
			"chandur": [
				4000, 
				0, 
				"%"
			], 
			"chanspd": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Magic06"
	}, 
	"sp_a_cuts_affliction": {
		"name": "Thousand Cuts: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "a_cuts", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_a_cuts_deadly": {
		"name": "Thousand Cuts: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "a_cuts", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_a_echo_lasting": {
		"name": "Umbral Echo: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "a_echo", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_a_echo_renewal": {
		"name": "Umbral Echo: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2500, 
				0
			]
		], 
		"for": "a_echo", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_a_echo_haste": {
		"name": "Umbral Echo: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "a_echo", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_a_slip_lasting": {
		"name": "Riposte: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "a_slip", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_a_slip_renewal": {
		"name": "Riposte: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2000, 
				0
			]
		], 
		"for": "a_slip", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_a_slip_haste": {
		"name": "Riposte: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "a_slip", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_a_reap_lasting": {
		"name": "Reaper's Hour: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "a_reap", 
		"lvl": 46, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_a_reap_haste": {
		"name": "Reaper's Hour: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "a_reap", 
		"lvl": 46, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_a_reap_renewal": {
		"name": "Reaper's Hour: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				3000, 
				0
			]
		], 
		"for": "a_reap", 
		"lvl": 46, 
		"tok": {
			"castheal": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_a_shades_horde": {
		"name": "Shade Blade: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "a_shades", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_a_shades_pack": {
		"name": "Shade Blade: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_shades", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_a_shades_overload": {
		"name": "Shade Blades: Overload", 
		"desc": "{more} more damage, but costs {cost} more Mana.", 
		"mods": [
			[
				"more", 
				5000, 
				0
			], 
			[
				"cost", 
				3000, 
				0
			]
		], 
		"for": "a_shades", 
		"lvl": 40, 
		"tok": {
			"more": [
				5000, 
				0, 
				"%"
			], 
			"cost": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Fire04"
	}, 
	"sp_a_ravens_pack": {
		"name": "Blood Bats: Pack Hunt", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "a_ravens", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Fang"
	}, 
	"sp_a_ravens_feral": {
		"name": "Blood Bats: Feral Rhythm", 
		"desc": "Allies act {sumspd} faster.", 
		"mods": [
			[
				"sumspd", 
				4000, 
				0
			]
		], 
		"for": "a_ravens", 
		"lvl": 40, 
		"tok": {
			"sumspd": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind03"
	}, 
	"sp_a_ravens_deadly": {
		"name": "Blood Bats: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "a_ravens", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_mk_fist_wide": {
		"name": "Stone Fist: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "mk_fist", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_mk_fist_affliction": {
		"name": "Stone Fist: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "mk_fist", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_mk_fist_deadly": {
		"name": "Stone Fist: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "mk_fist", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_mk_stomp_affliction": {
		"name": "Stomp: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "mk_stomp", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_mk_stomp_twin": {
		"name": "Stomp: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "mk_stomp", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_mk_stomp_deadly": {
		"name": "Stomp: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "mk_stomp", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_mk_hurl_wide": {
		"name": "Boulder Toss: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "mk_hurl", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_mk_hurl_twin": {
		"name": "Boulder Toss: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "mk_hurl", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_mk_hurl_ruin": {
		"name": "Boulder Toss: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "mk_hurl", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_mk_break_twin": {
		"name": "Bonebreaker: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "mk_break", 
		"lvl": 42, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_mk_break_affliction": {
		"name": "Bonebreaker: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "mk_break", 
		"lvl": 42, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_mk_break_deadly": {
		"name": "Bonebreaker: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "mk_break", 
		"lvl": 42, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_mk_shatter_affliction": {
		"name": "Earthshatter: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "mk_shatter", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_mk_shatter_twin": {
		"name": "Earthshatter: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "mk_shatter", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_mk_shatter_ruin": {
		"name": "Earthshatter: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "mk_shatter", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_mk_fissure_devour": {
		"name": "Fissure: Devour", 
		"desc": "Consumed conditions deal {eat} more damage.", 
		"mods": [
			[
				"eat", 
				5000, 
				0
			]
		], 
		"for": "mk_fissure", 
		"lvl": 40, 
		"tok": {
			"eat": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Shadow06"
	}, 
	"sp_mk_fissure_wide": {
		"name": "Fissure: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "mk_fissure", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_mk_fissure_deadly": {
		"name": "Fissure: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "mk_fissure", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_mk_pillar_linger": {
		"name": "Stone Pillar: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "mk_pillar", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_mk_pillar_second_field": {
		"name": "Stone Pillar: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "mk_pillar", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_mk_pillar_thrift": {
		"name": "Stone Pillar: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "mk_pillar", 
		"lvl": 40, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_mk_mountain_second_field": {
		"name": "Mountainfall: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "mk_mountain", 
		"lvl": 48, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_mk_mountain_linger": {
		"name": "Mountainfall: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "mk_mountain", 
		"lvl": 48, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_mk_mountain_ruin": {
		"name": "Mountainfall: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "mk_mountain", 
		"lvl": 48, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_mk_skin_lasting": {
		"name": "Granite Skin: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "mk_skin", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_mk_skin_fortify": {
		"name": "Granite Skin: Fortify", 
		"desc": "Its barrier is {buffpot} stronger.", 
		"mods": [
			[
				"buffpot", 
				5000, 
				0
			]
		], 
		"for": "mk_skin", 
		"lvl": 40, 
		"tok": {
			"buffpot": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "A_Armour02"
	}, 
	"sp_mk_skin_renewal": {
		"name": "Granite Skin: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2500, 
				0
			]
		], 
		"for": "mk_skin", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_mk_charge_affliction": {
		"name": "Avalanche Charge: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "mk_charge", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_mk_charge_wide": {
		"name": "Avalanche Charge: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "mk_charge", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_mk_charge_deadly": {
		"name": "Avalanche Charge: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "mk_charge", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_mk_spikes_linger": {
		"name": "Earthspikes: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "mk_spikes", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_mk_spikes_second_field": {
		"name": "Earthspikes: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "mk_spikes", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_mk_spikes_deadly": {
		"name": "Earthspikes: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "mk_spikes", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_mk_golem_enduring": {
		"name": "Stone Sentinel: Enduring Bond", 
		"desc": "Allies stay {sumdur} longer.", 
		"mods": [
			[
				"sumdur", 
				6000, 
				0
			]
		], 
		"for": "mk_golem", 
		"lvl": 40, 
		"tok": {
			"sumdur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff04"
	}, 
	"sp_mk_golem_pack": {
		"name": "Stone Sentinel: Pack Hunt", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "mk_golem", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Fang"
	}, 
	"sp_mk_golem_ruin": {
		"name": "Stone Sentinel: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "mk_golem", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_mk_echo_lasting": {
		"name": "Echoing Earth: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "mk_echo", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_mk_echo_renewal": {
		"name": "Echoing Earth: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2500, 
				0
			]
		], 
		"for": "mk_echo", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_mk_echo_haste": {
		"name": "Echoing Earth: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "mk_echo", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_mk_titan_affliction": {
		"name": "Titan Form: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				3000, 
				0
			]
		], 
		"for": "mk_titan", 
		"lvl": 46, 
		"tok": {
			"castheal": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_mk_titan_lasting": {
		"name": "Titan Form: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "mk_titan", 
		"lvl": 46, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_mk_titan_haste": {
		"name": "Titan Form: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "mk_titan", 
		"lvl": 46, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_mk_spirits_horde": {
		"name": "Stone Spirit: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "mk_spirits", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_mk_spirits_feral": {
		"name": "Stone Spirit: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "mk_spirits", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_mk_spirits_ruin": {
		"name": "Stone Spirits: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "mk_spirits", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_el_spark_twin": {
		"name": "Prism Spark: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "el_spark", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_el_spark_surge": {
		"name": "Prism Spark: Mana Surge", 
		"desc": "Builds {gainpct} more Mana.", 
		"mods": [
			[
				"gainpct", 
				5000, 
				0
			]
		], 
		"for": "el_spark", 
		"lvl": 40, 
		"tok": {
			"gainpct": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue05"
	}, 
	"sp_el_spark_ruin": {
		"name": "Prism Spark: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "el_spark", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_el_frostfire_affliction": {
		"name": "Frostfire Bolt: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "el_frostfire", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_el_frostfire_twin": {
		"name": "Frostfire Bolt: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "el_frostfire", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_el_frostfire_deadly": {
		"name": "Frostfire Bolt: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "el_frostfire", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_el_venomarc_arc": {
		"name": "Venom Arc: Arcing", 
		"desc": "Jumps to {jumps} more enemies.", 
		"mods": [
			[
				"jumps", 
				20000, 
				0
			]
		], 
		"for": "el_venomarc", 
		"lvl": 40, 
		"tok": {
			"jumps": [
				20000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_Thunder04"
	}, 
	"sp_el_venomarc_affliction": {
		"name": "Venom Arc: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "el_venomarc", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_el_venomarc_deadly": {
		"name": "Venom Arc: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "el_venomarc", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_el_orbs_twin": {
		"name": "Orbit of Elements: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "el_orbs", 
		"lvl": 42, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_el_orbs_affliction": {
		"name": "Orbit of Elements: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "el_orbs", 
		"lvl": 42, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_el_orbs_deadly": {
		"name": "Orbit of Elements: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "el_orbs", 
		"lvl": 42, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_el_erupt_wide": {
		"name": "Magma Burst: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "el_erupt", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_el_erupt_twin": {
		"name": "Magma Burst: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "el_erupt", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_el_erupt_haste": {
		"name": "Magma Burst: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "el_erupt", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_el_spire_affliction": {
		"name": "Frost Spire: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "el_spire", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_el_spire_twin": {
		"name": "Frost Spire: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "el_spire", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_el_spire_deadly": {
		"name": "Frost Spire: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "el_spire", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_el_plague_affliction": {
		"name": "Plaguestorm: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "el_plague", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_el_plague_wide": {
		"name": "Plaguestorm: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "el_plague", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_el_plague_ruin": {
		"name": "Plaguestorm: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "el_plague", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_el_conflux_affliction": {
		"name": "Elemental Conflux: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "el_conflux", 
		"lvl": 48, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_el_conflux_twin": {
		"name": "Elemental Conflux: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "el_conflux", 
		"lvl": 48, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_el_conflux_deadly": {
		"name": "Elemental Conflux: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "el_conflux", 
		"lvl": 48, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_el_ring_second_field": {
		"name": "Ring of Seasons: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "el_ring", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_el_ring_linger": {
		"name": "Ring of Seasons: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "el_ring", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_el_ring_ruin": {
		"name": "Ring of Seasons: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "el_ring", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_el_ward_fortify": {
		"name": "Prismatic Ward: Fortify", 
		"desc": "Its barrier is {buffpot} stronger.", 
		"mods": [
			[
				"buffpot", 
				5000, 
				0
			]
		], 
		"for": "el_ward", 
		"lvl": 40, 
		"tok": {
			"buffpot": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "A_Armour02"
	}, 
	"sp_el_ward_lasting": {
		"name": "Prismatic Ward: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "el_ward", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_el_ward_haste": {
		"name": "Prismatic Ward: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "el_ward", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_el_flame_pack": {
		"name": "Living Flame: Pack Hunt", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "el_flame", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Fang"
	}, 
	"sp_el_flame_enduring": {
		"name": "Living Flame: Enduring Bond", 
		"desc": "Allies stay {sumdur} longer.", 
		"mods": [
			[
				"sumdur", 
				6000, 
				0
			]
		], 
		"for": "el_flame", 
		"lvl": 40, 
		"tok": {
			"sumdur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff04"
	}, 
	"sp_el_flame_ruin": {
		"name": "Living Flame: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "el_flame", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_el_shift_lasting": {
		"name": "Elemental Shift: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "el_shift", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_el_shift_renewal": {
		"name": "Elemental Shift: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2500, 
				0
			]
		], 
		"for": "el_shift", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2500, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_el_shift_haste": {
		"name": "Elemental Shift: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "el_shift", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_el_hail_linger": {
		"name": "Thunderhail: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "el_hail", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_el_hail_second_field": {
		"name": "Thunderhail: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "el_hail", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_el_hail_deadly": {
		"name": "Thunderhail: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "el_hail", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_el_avatar_lasting": {
		"name": "Avatar of the Elements: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "el_avatar", 
		"lvl": 46, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_el_avatar_renewal": {
		"name": "Avatar of the Elements: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				3000, 
				0
			]
		], 
		"for": "el_avatar", 
		"lvl": 46, 
		"tok": {
			"castheal": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_el_avatar_haste": {
		"name": "Avatar of the Elements: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "el_avatar", 
		"lvl": 46, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_el_wisps_horde": {
		"name": "Aether Ooze: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "el_wisps", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_el_wisps_pack": {
		"name": "Aether Ooze: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "el_wisps", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_el_wisps_ruin": {
		"name": "Aether Oozes: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "el_wisps", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_cleave_twin": {
		"name": "Ashen Smite: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_cleave", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_cleave_affliction": {
		"name": "Ashen Smite: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "wb_cleave", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_wb_cleave_ruin": {
		"name": "Ashen Smite: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_cleave", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_talon_deadly": {
		"name": "Double Blow: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "wb_talon", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_wb_talon_twin": {
		"name": "Double Blow: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_talon", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_talon_ruin": {
		"name": "Double Blow: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_talon", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_crack_twin": {
		"name": "Bonebreaker: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_crack", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_crack_deadly": {
		"name": "Bonebreaker: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "wb_crack", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_wb_crack_ruin": {
		"name": "Bonebreaker: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_crack", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_swing_wide": {
		"name": "Censer Swing: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "wb_swing", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_wb_swing_twin": {
		"name": "Censer Swing: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_swing", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_swing_ruin": {
		"name": "Censer Swing: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_swing", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_thrust_affliction": {
		"name": "Cinder Toss: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "wb_thrust", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_wb_thrust_twin": {
		"name": "Cinder Toss: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_thrust", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_thrust_ruin": {
		"name": "Cinder Toss: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_thrust", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_bite_deadly": {
		"name": "Punishing Blow: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "wb_bite", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_wb_bite_twin": {
		"name": "Punishing Blow: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_bite", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_bite_ruin": {
		"name": "Punishing Blow: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_bite", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_bash_twin": {
		"name": "Penitent Bash: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_bash", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_bash_scaleskin": {
		"name": "Penitent Bash: Ashen Ward", 
		"desc": "Each use gives you a barrier of {castguard} of Max HP.", 
		"mods": [
			[
				"castguard", 
				500, 
				0
			]
		], 
		"for": "wb_bash", 
		"lvl": 40, 
		"tok": {
			"castguard": [
				500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_wb_sup_scale"
	}, 
	"sp_wb_bash_ruin": {
		"name": "Penitent Bash: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_bash", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_sweep_wide": {
		"name": "Ash Sweep: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "wb_sweep", 
		"lvl": 42, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_wb_sweep_affliction": {
		"name": "Ash Sweep: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "wb_sweep", 
		"lvl": 42, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_wb_sweep_ruin": {
		"name": "Ash Sweep: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_sweep", 
		"lvl": 42, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_claw_deadly": {
		"name": "Flagellate: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "wb_claw", 
		"lvl": 54, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_wb_claw_twin": {
		"name": "Flagellate: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_claw", 
		"lvl": 54, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_claw_ruin": {
		"name": "Flagellate: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_claw", 
		"lvl": 54, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_fang_twin": {
		"name": "Hammer of Doom: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_fang", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_fang_glowforged": {
		"name": "Hammer of Doom: Zealous", 
		"desc": "Each use adds {glowcast} Zeal to your aura.", 
		"mods": [
			[
				"glowcast", 
				10000, 
				0
			]
		], 
		"for": "wb_fang", 
		"lvl": 40, 
		"tok": {
			"glowcast": [
				10000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_wb_sup_glow"
	}, 
	"sp_wb_fang_ruin": {
		"name": "Hammer of Doom: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_fang", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_spiral_wide": {
		"name": "Whirling Censer: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "wb_spiral", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_wb_spiral_twin": {
		"name": "Whirling Censer: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_spiral", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_spiral_ruin": {
		"name": "Whirling Censer: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_spiral", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_wing_wide": {
		"name": "Doom Leap: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "wb_wing", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_wb_wing_glowforged": {
		"name": "Doom Leap: Zealous", 
		"desc": "Each use adds {glowcast} Zeal to your aura.", 
		"mods": [
			[
				"glowcast", 
				10000, 
				0
			]
		], 
		"for": "wb_wing", 
		"lvl": 40, 
		"tok": {
			"glowcast": [
				10000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_wb_sup_glow"
	}, 
	"sp_wb_wing_ruin": {
		"name": "Doom Leap: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_wing", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_sky_wide": {
		"name": "Grave Arc: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "wb_sky", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_wb_sky_deadly": {
		"name": "Grave Arc: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "wb_sky", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_wb_sky_thrift": {
		"name": "Grave Arc: Thrift", 
		"desc": "Costs {cost} less Mana.", 
		"mods": [
			[
				"cost", 
				-4000, 
				0
			]
		], 
		"for": "wb_sky", 
		"lvl": 40, 
		"tok": {
			"cost": [
				-4000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Blue02"
	}, 
	"sp_wb_rift_linger": {
		"name": "Cursed Ground: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "wb_rift", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_wb_rift_second_field": {
		"name": "Cursed Ground: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "wb_rift", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_wb_rift_ruin": {
		"name": "Cursed Ground: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_rift", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_breath_wide": {
		"name": "Censer Blaze: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "wb_breath", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_wb_breath_affliction": {
		"name": "Censer Blaze: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "wb_breath", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_wb_breath_glowforged": {
		"name": "Censer Blaze: Zealous", 
		"desc": "Each use adds {glowcast} Zeal to your aura.", 
		"mods": [
			[
				"glowcast", 
				10000, 
				0
			]
		], 
		"for": "wb_breath", 
		"lvl": 40, 
		"tok": {
			"glowcast": [
				10000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_wb_sup_glow"
	}, 
	"sp_wb_charge_twin": {
		"name": "Zealot's Charge: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_charge", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_charge_glowforged": {
		"name": "Zealot's Charge: Zealous", 
		"desc": "Each use adds {glowcast} Zeal to your aura.", 
		"mods": [
			[
				"glowcast", 
				10000, 
				0
			]
		], 
		"for": "wb_charge", 
		"lvl": 40, 
		"tok": {
			"glowcast": [
				10000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_wb_sup_glow"
	}, 
	"sp_wb_charge_ruin": {
		"name": "Zealot's Charge: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_charge", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_cata_deadly": {
		"name": "Final Verdict: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "wb_cata", 
		"lvl": 48, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_wb_cata_wide": {
		"name": "Final Verdict: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "wb_cata", 
		"lvl": 48, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_wb_cata_ruin": {
		"name": "Final Verdict: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_cata", 
		"lvl": 48, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_roar_wide": {
		"name": "Doom Toll: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "wb_roar", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_wb_roar_haste": {
		"name": "Doom Toll: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "wb_roar", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_wb_roar_affliction": {
		"name": "Doom Toll: Affliction", 
		"desc": "Its conditions are {stchance} more likely.", 
		"mods": [
			[
				"stchance", 
				4000, 
				0
			]
		], 
		"for": "wb_roar", 
		"lvl": 40, 
		"tok": {
			"stchance": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Poison03"
	}, 
	"sp_wb_ward_lasting": {
		"name": "Ward of Ash: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "wb_ward", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_wb_ward_fortify": {
		"name": "Ward of Ash: Fortify", 
		"desc": "Its barrier is {buffpot} stronger.", 
		"mods": [
			[
				"buffpot", 
				5000, 
				0
			]
		], 
		"for": "wb_ward", 
		"lvl": 40, 
		"tok": {
			"buffpot": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "A_Armour02"
	}, 
	"sp_wb_ward_renewal": {
		"name": "Ward of Ash: Renewal", 
		"desc": "Using it heals you for {castheal} of Max HP.", 
		"mods": [
			[
				"castheal", 
				2000, 
				0
			]
		], 
		"for": "wb_ward", 
		"lvl": 40, 
		"tok": {
			"castheal": [
				2000, 
				0, 
				"%"
			]
		}, 
		"icon": "P_Red01"
	}, 
	"sp_wb_brand_second_field": {
		"name": "Brand of Sin: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "wb_brand", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_wb_brand_haste": {
		"name": "Brand of Sin: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "wb_brand", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_wb_brand_deadly": {
		"name": "Brand of Sin: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "wb_brand", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_wb_ash_linger": {
		"name": "Ashfall: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "wb_ash", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_wb_ash_second_field": {
		"name": "Ashfall: Second Field", 
		"desc": "Leaves {zones} more field, but each deals {more} less damage.", 
		"mods": [
			[
				"zones", 
				10000, 
				0
			], 
			[
				"more", 
				-2000, 
				0
			]
		], 
		"for": "wb_ash", 
		"lvl": 40, 
		"tok": {
			"zones": [
				10000, 
				0, 
				"n"
			], 
			"more": [
				-2000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Earth03"
	}, 
	"sp_wb_ash_deadly": {
		"name": "Ashfall: Deadly Aim", 
		"desc": "{crit} Critical Chance and {critdmg} Critical Damage.", 
		"mods": [
			[
				"crit", 
				1000, 
				0
			], 
			[
				"critdmg", 
				4000, 
				0
			]
		], 
		"for": "wb_ash", 
		"lvl": 40, 
		"tok": {
			"crit": [
				1000, 
				0, 
				"%"
			], 
			"critdmg": [
				4000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Eye"
	}, 
	"sp_wb_gale_haste": {
		"name": "Chains of Penance: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "wb_gale", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_wb_gale_twin": {
		"name": "Chains of Penance: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_gale", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_gale_scaleskin": {
		"name": "Chains of Penance: Ashen Ward", 
		"desc": "Each use gives you a barrier of {castguard} of Max HP.", 
		"mods": [
			[
				"castguard", 
				500, 
				0
			]
		], 
		"for": "wb_gale", 
		"lvl": 40, 
		"tok": {
			"castguard": [
				500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_wb_sup_scale"
	}, 
	"sp_wb_form_lasting": {
		"name": "Judgment: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "wb_form", 
		"lvl": 46, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_wb_form_haste": {
		"name": "Judgment: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "wb_form", 
		"lvl": 46, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_wb_form_scaleskin": {
		"name": "Judgment: Ashen Ward", 
		"desc": "Each use gives you a barrier of {castguard} of Max HP.", 
		"mods": [
			[
				"castguard", 
				500, 
				0
			]
		], 
		"for": "wb_form", 
		"lvl": 46, 
		"tok": {
			"castguard": [
				500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_wb_sup_scale"
	}, 
	"sp_wb_phoenix_twin": {
		"name": "Hurled Censer: Twin Strike", 
		"desc": "Each hit has a {twin} chance to strike again at full damage.", 
		"mods": [
			[
				"twin", 
				3000, 
				0
			]
		], 
		"for": "wb_phoenix", 
		"lvl": 40, 
		"tok": {
			"twin": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Sword20"
	}, 
	"sp_wb_phoenix_glowforged": {
		"name": "Hurled Censer: Zealous", 
		"desc": "Each use adds {glowcast} Zeal to your aura.", 
		"mods": [
			[
				"glowcast", 
				10000, 
				0
			]
		], 
		"for": "wb_phoenix", 
		"lvl": 40, 
		"tok": {
			"glowcast": [
				10000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_wb_sup_glow"
	}, 
	"sp_wb_phoenix_ruin": {
		"name": "Hurled Censer: Ruin", 
		"desc": "{more} more damage.", 
		"mods": [
			[
				"more", 
				3500, 
				0
			]
		], 
		"for": "wb_phoenix", 
		"lvl": 40, 
		"tok": {
			"more": [
				3500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Buff01"
	}, 
	"sp_wb_bell_linger": {
		"name": "Doom Bell: Lingering Ground", 
		"desc": "Its field lasts {zonedur} longer.", 
		"mods": [
			[
				"zonedur", 
				6000, 
				0
			]
		], 
		"for": "wb_bell", 
		"lvl": 40, 
		"tok": {
			"zonedur": [
				6000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Water05"
	}, 
	"sp_wb_bell_glowforged": {
		"name": "Doom Bell: Zealous", 
		"desc": "Each use adds {glowcast} Zeal to your aura.", 
		"mods": [
			[
				"glowcast", 
				10000, 
				0
			]
		], 
		"for": "wb_bell", 
		"lvl": 40, 
		"tok": {
			"glowcast": [
				10000, 
				0, 
				"n"
			]
		}, 
		"icon": "S_wb_sup_glow"
	}, 
	"sp_wb_bell_wide": {
		"name": "Doom Bell: Wide Reach", 
		"desc": "Its area is {splash} larger.", 
		"mods": [
			[
				"splash", 
				5000, 
				0
			]
		], 
		"for": "wb_bell", 
		"lvl": 40, 
		"tok": {
			"splash": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind04"
	}, 
	"sp_wb_vow_lasting": {
		"name": "Vow of Ruin: Lasting Effect", 
		"desc": "Its effect on you lasts {buffdur} longer.", 
		"mods": [
			[
				"buffdur", 
				5000, 
				0
			]
		], 
		"for": "wb_vow", 
		"lvl": 40, 
		"tok": {
			"buffdur": [
				5000, 
				0, 
				"%"
			]
		}, 
		"icon": "I_Clock"
	}, 
	"sp_wb_vow_haste": {
		"name": "Vow of Ruin: Quick Recharge", 
		"desc": "Recharges {cd} faster.", 
		"mods": [
			[
				"cd", 
				3000, 
				0
			]
		], 
		"for": "wb_vow", 
		"lvl": 40, 
		"tok": {
			"cd": [
				3000, 
				0, 
				"%"
			]
		}, 
		"icon": "S_Wind06"
	}, 
	"sp_wb_vow_scaleskin": {
		"name": "Vow of Ruin: Ashen Ward", 
		"desc": "Each use gives you a barrier of {castguard} of Max HP.", 
		"mods": [
			[
				"castguard", 
				500, 
				0
			]
		], 
		"for": "wb_vow", 
		"lvl": 40, 
		"tok": {
			"castguard": [
				500, 
				0, 
				"%"
			]
		}, 
		"icon": "S_wb_sup_scale"
	}, 

	"sp_k_hew_ultruin": {"name": "Hew: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "k_hew", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_k_split_ultruin": {"name": "Skullsplitter: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "k_split", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_k_tremor_ultruin": {"name": "Tremor: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "k_tremor", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_k_tempest_ultruin": {"name": "Iron Gyre: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "k_tempest", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_k_windup_ultruin": {"name": "Wind-Up: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "k_windup", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_k_knell_ultruin": {"name": "Death Knell: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "k_knell", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_r_quick_ultruin": {"name": "Quickshot: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "r_quick", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_r_thorn_ultruin": {"name": "Thornhead: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "r_thorn", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_r_gale_ultruin": {"name": "Gale Arrow: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "r_gale", "lvl": 42, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_r_hail_ultruin": {"name": "Eightfold Volley: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "r_hail", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_m_cinder_ultruin": {"name": "Cinder: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "m_cinder", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_m_arc_ultruin": {"name": "Arc: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "m_arc", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_m_blink_ultruin": {"name": "Blink: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "m_blink", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_a_fang_ultruin": {"name": "Twin Fang: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "a_fang", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_a_venom_ultruin": {"name": "Venom Fang: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "a_venom", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_a_coup_ultruin": {"name": "Coup de Grace: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "a_coup", "lvl": 48, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_a_step_ultruin": {"name": "Shadowstep: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "a_step", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_mk_hurl_ultruin": {"name": "Boulder Toss: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "mk_hurl", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_mk_shatter_ultruin": {"name": "Earthshatter: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "mk_shatter", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_mk_mountain_ultruin": {"name": "Mountainfall: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "mk_mountain", "lvl": 48, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_mk_golem_ultruin": {"name": "Stone Sentinel: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "mk_golem", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_mk_spirits_ultruin": {"name": "Stone Spirits: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "mk_spirits", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_el_spark_ultruin": {"name": "Prism Spark: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "el_spark", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_el_plague_ultruin": {"name": "Plaguestorm: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "el_plague", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_el_ring_ultruin": {"name": "Ring of Seasons: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "el_ring", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_el_flame_ultruin": {"name": "Living Flame: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "el_flame", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_el_wisps_ultruin": {"name": "Aether Oozes: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "el_wisps", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_r_quarry_ultruin": {"name": "Quarry: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "r_quarry", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_a_hemo_ultruin": {"name": "Hemorrhage: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "a_hemo", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_mk_rising_ultruin": {"name": "Rising Fist: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "mk_rising", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_mk_pendulum_ultruin": {"name": "Pendulum: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "mk_pendulum", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_m_surge_ultruin": {"name": "Mana Surge: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "m_surge", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_m_sling_ultruin": {"name": "Spellsling: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "m_sling", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_el_release_ultruin": {"name": "Elemental Release: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "el_release", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_el_twin_ultruin": {"name": "Twin Sparks: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "el_twin", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_cleave_ultruin": {"name": "Ashen Smite: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_cleave", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_talon_ultruin": {"name": "Double Blow: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_talon", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_crack_ultruin": {"name": "Bonebreaker: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_crack", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_swing_ultruin": {"name": "Censer Swing: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_swing", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_thrust_ultruin": {"name": "Cinder Toss: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_thrust", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_bite_ultruin": {"name": "Punishing Blow: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_bite", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_bash_ultruin": {"name": "Penitent Bash: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_bash", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_sweep_ultruin": {"name": "Ash Sweep: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_sweep", "lvl": 42, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_claw_ultruin": {"name": "Flagellate: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_claw", "lvl": 54, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_fang_ultruin": {"name": "Hammer of Doom: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_fang", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_spiral_ultruin": {"name": "Whirling Censer: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_spiral", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_wing_ultruin": {"name": "Doom Leap: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_wing", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_rift_ultruin": {"name": "Cursed Ground: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_rift", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_charge_ultruin": {"name": "Zealot's Charge: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_charge", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_cata_ultruin": {"name": "Final Verdict: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_cata", "lvl": 48, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}, 
	"sp_wb_phoenix_ultruin": {"name": "Hurled Censer: Ultimate Ruin", "desc": "{more} more damage.", "mods": [["more", 7000, 0]], "for": "wb_phoenix", "lvl": 40, "tok": {"more": [7000, 0, "%"]}, "icon": "S_Buff01", "ult": true}
}





const EXCLUSIVE: Array[String] = ["doomcaller"]


static func skill_fam(sid: String) -> String:
	if SKILLS.has(sid):
		return str(SKILLS[sid].get("fam", ""))
	if SUPPORTS.has(sid):
		return skill_fam(str(SUPPORTS[sid].get("for", "")))
	return ""


static func cls_ok(sid: String, cls: String) -> bool:
	var fam: String = skill_fam(sid)
	if fam in EXCLUSIVE or cls in EXCLUSIVE:
		return fam == cls
	return true
