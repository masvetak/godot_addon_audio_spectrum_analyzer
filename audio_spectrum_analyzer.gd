@tool class_name AudioSpectrumAnalyzer extends Control

const SPECTRUM_FREQUENCY_BAR_SCENE = preload("specrum_frequency_bar/spectrum_frequency_bar.tscn")

@export var vu_count: int = 16:
	set(new_value):
		vu_count = new_value
		_ui_update_init()
@export var max_frequency: float = 11050.0:
	set(new_value):
		max_frequency = new_value
		_ui_update_init()
@export_category("EffectBus")
@export var bus_name: String = "Record"
@export var effect_index: int = 1

@export var run_in_editor: bool = false:
	set(new_value):
		run_in_editor = new_value
		if _audio_stream_player == null: return
		_audio_stream_player.playing = run_in_editor

var _main_container: BoxContainer = null
var _audio_stream_micophone: AudioStreamMicrophone = null
var _audio_stream_player: AudioStreamPlayer = null

var _bus_index: int = -1

func _ready():
	_bus_index = AudioServer.get_bus_index(bus_name)
	
	_audio_stream_micophone = AudioStreamMicrophone.new()
	
	_main_container = HBoxContainer.new()
	_main_container.size_flags_horizontal = Control.SIZE_FILL
	_main_container.size_flags_vertical = Control.SIZE_FILL
	_main_container.set("theme_override_constants/separation", 2)
	self.add_child(_main_container)
	
	_audio_stream_player = AudioStreamPlayer.new()
	_audio_stream_player.stream = _audio_stream_micophone
	_audio_stream_player.autoplay = true
	_audio_stream_player.bus = bus_name
	self.add_child(_audio_stream_player)
	
	_ui_update_init()

func _ui_update_init() -> void:
	if _main_container == null: return
	var spectrum_frequency_bars: Array = _main_container.get_children()
	for spectrum_frequency_bar in spectrum_frequency_bars:
		_main_container.remove_child(spectrum_frequency_bar)
		spectrum_frequency_bar.queue_free()
	
	var prev_hz = 0
	for idx in range(1, vu_count + 1):
		var hz = idx * (max_frequency / vu_count)
		var spectrum_frequency_bar: SpectrumFrequencyBar = SPECTRUM_FREQUENCY_BAR_SCENE.instantiate()
		spectrum_frequency_bar.freq_from_hz = prev_hz
		spectrum_frequency_bar.freq_to_hz = hz
		spectrum_frequency_bar.bus_index = _bus_index
		spectrum_frequency_bar.effect_index = effect_index
		spectrum_frequency_bar.bar_color = Color.from_hsv(float(vu_count * 0.6 + idx * 0.5) / vu_count, 0.5, 0.6)
		_main_container.add_child(spectrum_frequency_bar)
		prev_hz = hz
