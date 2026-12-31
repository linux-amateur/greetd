hl.on("hyprland.start", function()
	hl.exec_cmd("quickshell --path /etc/greetd")
end)

hl.config {
	animations = {
		enabled = false
	},
	ecosystem = {
		no_donation_nag = true,
		no_update_news = true,
	},
	general = {
		border_size = 0,
		gaps_in = 0,
		gaps_out = 0,
	},
	input = {
		repeat_delay = 200,
		repeat_rate = 40,
		kb_layout = "fr",
	},
	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
	},
}
