extends SceneTree
const ROOT="E:/codex/workspace/地下城"
func _init() -> void:
	var args=OS.get_cmdline_user_args()
	var source=ROOT+"/outputs/武僧全系统-hurl-2707-verified-state.json" if args.is_empty() else args[0]
	var saved: Dictionary=JSON.parse_string(FileAccess.get_file_as_string(source))
	var a=Sim.new(Sim._ints(saved.state))
	var b=Sim.new(Sim._ints(JSON.parse_string(JSON.stringify(a.save_state()))))
	var start=a.state_hash()
	var exact_initial=start==b.state_hash()
	var matches=0
	for i in 3000:
		a.step()
		b.step()
		if a.state_hash()!=b.state_hash():
			break
		matches+=1
	var report={"source":source,"initial_equal":exact_initial,"matched_ticks":matches,"seconds":float(matches)/10,"end_hash":a.state_hash(),"expected":3000,"ok":exact_initial and matches==3000,"scope":"serialize/reload deterministic core continuation, no controller decisions or resource injection"}
	var f=FileAccess.open(ROOT+"/outputs/武僧续跑验证.json",FileAccess.WRITE)
	f.store_string(JSON.stringify(report,"\t"))
	f.close()
	print(JSON.stringify(report))
	quit(0 if report.ok else 2)
