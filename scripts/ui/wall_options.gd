extends HBoxContainer

# The export popup and both preference builders share the same defaults and ranges.
const MODES = ["auto", "fixed", "off"]
const LABELS = ["Automatic", "Fixed count", "No circle optimization"]
const ENABLE = "Optimize wall segments"
const CURVES = "Optimize ellipses and curves"
const POLYGONS = "Derive polygons from map objects"
const MODE = "Circle segments"
const NUMBERS = {
	"circle_min": ["Minimum segments", 12, 12, 256, 1],
	"circle_max": ["Maximum segments", 64, 12, 256, 1],
	"circle_error": ["Circle accuracy (export px)", 1, 0.1, 32, 0.1],
	"circle_count": ["Fixed segments", 16, 12, 256, 1],
	"curve_error": ["Curve accuracy (export px)", 1, 0.1, 32, 0.1],
	"curve_min": ["Preferred minimum length (px)", 0, 0, 128, 1],
	"polygon_error": ["Guide tolerance (map px)", 0.05, 0.001, 2, 0.001]
}
var enabled = CheckBox.new()
var expand = Button.new()
var menu = PopupPanel.new()
var mode = OptionButton.new()
var curves = CheckBox.new()
var polygons = CheckBox.new()
var numbers = {}

static func build_preferences(builder):
	builder.check_box("optimize_walls", true, ENABLE)
	var label = Label.new()
	label.text = MODE
	builder.add_node(label)
	var choices = []
	for i in range(MODES.size()):
		choices.append({"label": LABELS[i], "meta": MODES[i]})
	builder.option_button("circle_mode", 0, choices)
	for key in NUMBERS:
		if key == "curve_error":
			builder.check_box("optimize_curves", true, CURVES)
		if key == "polygon_error":
			builder.check_box("derive_polygons", true, POLYGONS)
		var field = NUMBERS[key]
		var caption = Label.new()
		caption.text = field[0]
		builder.add_node(caption)
		builder.spin_box(key, field[1]).with("min_value", field[2]).with("max_value", field[3]).with("step", field[4])

func _init():
	enabled.text = ENABLE
	enabled.pressed = true
	enabled.size_flags_horizontal = SIZE_EXPAND_FILL
	add_child(enabled)
	expand.text = "Options..."
	add_child(expand)
	add_child(menu)
	var content = VBoxContainer.new()
	menu.add_child(content)
	for item in LABELS:
		mode.add_item(item)
	_row(content, MODE, mode)
	for key in NUMBERS:
		if key == "curve_error":
			curves.text = CURVES
			curves.pressed = true
			content.add_child(curves)
		if key == "polygon_error":
			polygons.text = POLYGONS
			polygons.pressed = true
			content.add_child(polygons)
		var field = NUMBERS[key]
		var spin = SpinBox.new()
		spin.min_value = field[2]
		spin.max_value = field[3]
		spin.step = field[4]
		spin.value = field[1]
		spin.rect_min_size.x = 110
		numbers[key] = spin
		_row(content, field[0], spin)
	enabled.connect("toggled", self, "_refresh")
	mode.connect("item_selected", self, "_refresh")
	curves.connect("toggled", self, "_refresh")
	polygons.connect("toggled", self, "_refresh")
	expand.connect("pressed", self, "_open")
	numbers.circle_min.connect("value_changed", self, "_minimum")
	_refresh(null)

func _row(content, caption, control):
	var row = HBoxContainer.new()
	content.add_child(row)
	var label = Label.new()
	label.text = caption
	label.size_flags_horizontal = SIZE_EXPAND_FILL
	row.add_child(label)
	row.add_child(control)

func _minimum(value):
	numbers.circle_max.min_value = value

func _refresh(_value):
	expand.disabled = not enabled.pressed
	for key in ["circle_min", "circle_max", "circle_error"]:
		numbers[key].editable = mode.selected == 0
	numbers.circle_count.editable = mode.selected == 1
	numbers.curve_error.editable = curves.pressed
	numbers.curve_min.editable = curves.pressed
	numbers.polygon_error.editable = polygons.pressed

func _open():
	menu.rect_size = Vector2.ZERO
	menu.rect_global_position = rect_global_position + Vector2(0, rect_size.y)
	menu.popup()

func defaults_changed(_value, prefs):
	enabled.pressed = prefs.optimize_walls
	curves.pressed = prefs.optimize_curves
	polygons.pressed = prefs.derive_polygons
	mode.select(max(0, MODES.find(prefs.circle_mode)))
	for key in numbers:
		numbers[key].value = prefs.get(key)
	_refresh(null)

func bind(prefs):
	defaults_changed(null, prefs)
	for key in NUMBERS.keys() + ["optimize_walls", "circle_mode", "derive_polygons", "optimize_curves"]:
		prefs.get("_" + key).connect("updated", self, "defaults_changed", [prefs])

func settings():
	var result = {"enabled": enabled.pressed, "circle_mode": MODES[mode.selected], "derive_polygons": polygons.pressed, "optimize_curves": curves.pressed}
	for key in numbers:
		result[key] = numbers[key].value
	return result
