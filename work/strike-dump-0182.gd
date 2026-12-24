extends SceneTree
func _initialize():
    var skills={}
    var sups={}
    for id in Defs.ABILITIES:
        var a=Defs.ABILITIES[id]
        if a.kind!="basic" or not SkillData.cls_ok(id,"elementalist"):continue
        if not a.get("wt",[]).any(func(w):return w in ["staff","wand"]):continue
        skills[id]=a
        for sp in SkillData.SUPPORTS:
            if SkillData.SUPPORTS[sp].get("for","")==a.get("src",id):sups[sp]=SkillData.SUPPORTS[sp]
    var data={"skills":skills,"supports":sups,"blessings":BlessData.BLESSINGS,"talents":KitData.TALENTS,"boards":StarData.BOARDS,"sigils":SigilData.SIGILS,"uniques":WikiData.UNIQUES,"kon":KonData.ITEMS,"divine":DivineData.WEAPON}
    var f=FileAccess.open(OS.get_cmdline_user_args()[0],FileAccess.WRITE)
    f.store_string(JSON.stringify(data))
    print("SKILLS ",skills.keys())
    quit()
