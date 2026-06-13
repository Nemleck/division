class_name LevelLoader

var figures = []
const PATH = "res://figures"

func load_figures():
	var figures_dir = DirAccess.open(PATH)
	for file in figures_dir.get_directories():
		var sub_dir = DirAccess.open(PATH + "/" + file)
		
		for sub_file in figures_dir.get_files():
			var file_ressource := FileAccess.open(PATH + "/" + file + "/" + sub_file, FileAccess.READ)
			var file_string := file_ressource.get_as_text()
			
			var json = JSON.parse_string(file_string)
			
			print_debug(json)

func setup():
	self.load_figures()
