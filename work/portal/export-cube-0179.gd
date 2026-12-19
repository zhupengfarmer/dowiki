extends SceneTree
func _initialize() -> void:
	var result: Dictionary = {"stages":CubeData.ULT_STAGES,"baseStages":CubeData.STAGES,"charms":{"10":2,"20":3,"30":[4,5],"40":4,"50":5,"60":5},"weights":{},"pools":{},"values":{},"costs":{},"upgrade":{"ult_cube":CubeData.ULT_UP_CUBES,"gold":CubeData.ULT_UP_GOLD,"grantedStage":31},"reset":{"min":CubeData.RESET_MIN,"taz":CubeData.RESET_TAZ,"gold":0},"ultimateReset":{"ult_cube":CubeData.ULT_RESET_CUBES,"preserve":30},"ultimateCharmChance":100-CubeData.ULT_PRIMAL_PCT}
	for cls: String in Defs.CLASSES:
		result.pools[cls] = CubeData.stat_pool(cls)
	for stage in range(1,CubeData.ULT_STAGES+1):
		result.weights[str(stage)] = CubeData.tier_weights(stage)
		result.costs[str(stage)] = CubeData.cost(stage)
		var stats: Dictionary = {}
		for pk: String in Defs.ITEM_STATS:
			var tiers: Dictionary = {}
			for tier in 6:
				if int(CubeData.tier_weights(stage)[tier]) == 0: continue
				var band: Array = ForgeData.TIER_BANDS[maxi(1,tier)]
				tiers[str(tier)] = [CubeData.value_of(pk,stage,tier,int(band[0])),CubeData.value_of(pk,stage,tier,int(band[1]))]
			stats[pk] = tiers
		result.values[str(stage)] = stats
	var file = FileAccess.open(OS.get_cmdline_user_args()[0],FileAccess.WRITE)
	file.store_string(JSON.stringify(result))
	quit()
