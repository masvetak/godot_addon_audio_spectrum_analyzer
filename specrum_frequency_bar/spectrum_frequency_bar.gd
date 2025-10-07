@tool class_name SpectrumFrequencyBar extends BoxContainer

const MIN_DB = 60
const ANIMATION_SPEED = 0.1

@export_category("Frequency")
@export var freq_to_hz: float = 60
@export var freq_from_hz: float = 0
@export_category("Bus Effect")
@export var bus_index: int = -1:
	set(new_value):
		bus_index = new_value
		_update_spectrum()
@export var effect_index: int = -1:
	set(new_value):
		effect_index = new_value
		_update_spectrum()
@export_category("Bar")
@export var bar_color: Color = Color.WHITE:
	set(new_value):
		bar_color = new_value
		_ui_update_bar_color()
@export var show_mirror_bar: bool = true:
	set(new_value):
		show_mirror_bar = new_value
		_ui_update_mirror_bar_visibility()

var _spectrum: AudioEffectInstance = null

var _max_value: float = 0.0
var _min_value: float = 0.0

@onready var _progress_bar: ProgressBar = %ProgressBar
@onready var _mirror_progresss_bar: ProgressBar = %MirrorProgressBar

func _ready() -> void:
	_update_spectrum()
	_ui_update()

func _process(_delta: float) -> void:
	if _spectrum == null: return
	
	var magnitude: float = _spectrum.get_magnitude_for_frequency_range(freq_from_hz, freq_to_hz).length()
	var energy: float = clampf((MIN_DB + linear_to_db(magnitude)) / MIN_DB, 0, 1)
	var data = energy * 1536
	
	if data > _max_value: _max_value = data
	else: _max_value = lerp(_max_value, data, ANIMATION_SPEED)
	if data <= 0.0: _min_value = lerp(_min_value, 0.0, ANIMATION_SPEED)
	
	var height = lerp(_min_value, _max_value, ANIMATION_SPEED)
	_progress_bar.value = height
	_mirror_progresss_bar.value = height

func _update_spectrum() -> void:
	if bus_index != -1 and effect_index != -1:
		_spectrum = AudioServer.get_bus_effect_instance(bus_index, effect_index)
	else:
		_spectrum = null

func _ui_update_bar_color() -> void:
	if _progress_bar == null: return
	if _mirror_progresss_bar == null: return
	_progress_bar.modulate = bar_color
	_mirror_progresss_bar.modulate = bar_color

func _ui_update_mirror_bar_visibility() -> void:
	if _mirror_progresss_bar == null: return
	_mirror_progresss_bar.visible = show_mirror_bar

func _ui_update() -> void:
	_ui_update_bar_color()
	_ui_update_mirror_bar_visibility()
