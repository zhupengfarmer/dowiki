extends SceneTree
const ROOT="E:/codex/workspace/地下城"
func _init() -> void:
	var args=OS.get_cmdline_user_args()
	var saved: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(args[0]))
	var sim=Sim.new(Sim._ints(saved.state))
	var report={"before":sim.state_hash(),"initial_stats":sim.hs.duplicate(true),"events":{},"max_hit":0}
	report.goto_error=sim.apply_intent({"a":"goto","zone":10,"depth":7,"diff":2})
	for i in 3000:
		var evs=sim.step()
		for e in evs:
			report.events[e.e]=int(report.events.get(e.e,0))+1
			if e.e in ["eatk","hdot"]:
				report.max_hit=maxi(report.max_hit,int(e.get("d",0)))
	report.after=sim.state_hash()
	report.final_stats=sim.hs.duplicate(true)
	report.state=sim.save_state()
	report.ticks=3000
	var f=FileAccess.open(ROOT+"/work/logs/speed-final-probe-"+str(args[1])+".json",FileAccess.WRITE)
	f.store_string(JSON.stringify(report,"\t"))
	f.close()
	print("FINAL PROBE ",args[1]," ",report.before," -> ",report.after," goto=",report.goto_error)
	quit()
