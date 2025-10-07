@tool extends EditorPlugin

const AUDIO_SPECTRUM_ANALYZER_TYPE = "AudioSpectrumAnalyzer"
const AUDIO_SPECTRUM_ANALYZER_BASE = "Control"
const AUDIO_SPECTRUM_ANALYZER_SCRIPT = preload("audio_spectrum_analyzer.gd")
const AUDIO_SPECTRUM_ANALYZER_ICON = preload("icon.png")

# ------------------------------------------------------------------------------
# Build-in methods
# ------------------------------------------------------------------------------

func _enter_tree() -> void:
	self.add_custom_type(AUDIO_SPECTRUM_ANALYZER_TYPE, AUDIO_SPECTRUM_ANALYZER_BASE, AUDIO_SPECTRUM_ANALYZER_SCRIPT, AUDIO_SPECTRUM_ANALYZER_ICON)

func _exit_tree() -> void:
	self.remove_custom_type(AUDIO_SPECTRUM_ANALYZER_TYPE)
