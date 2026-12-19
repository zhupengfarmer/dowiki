extends SceneTree
func _initialize() -> void:
	var result: Dictionary = {"stages":30,"charms":{"10":2,"20":3,"30":[4,5]},"weights":{},"pools":{},"values":{}}
	for cls: String in Defs.CLASSES:
		result.pools[cls] = CubeData.stat_pool(cls)
	for stage in range(1,31):
		result.weights[str(stage)] = CubeData.tier_weights(stage)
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
