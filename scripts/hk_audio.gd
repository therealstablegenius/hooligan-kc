extends Node
## Runtime narration: device-installed speech voices, never a promised recorded cast.
signal caption_changed(text: String)
signal settings_changed

const STORY: Array[String] = [
	"Three friends. One long night. Every choice leaves a mark.",
	"The skyline is a promise. Keep moving, and trust the next light.",
	"Home is where the truth catches up with you. Listen before you speak.",
	"Behind the neon, old memories are still waiting.",
	"When the block goes dark, find the light you can bring back.",
	"The city has a rhythm. Follow the lights and finish the course.",
	"Some memories only make sense when you hear them in the right order.",
	"You're a crew, not three shadows. Nobody gets left behind.",
	"The night is testing your resolve. Keep your crew's future in sight.",
	"Every reflection offers a different answer. Choose what matters.",
	"The river keeps its own time. Take the crossing one step at a time.",
	"The foundry is a place of echoes. Find your friends and bring them home.",
	"Tomorrow begins with one decision. What will this night mean?"
]

var narration_on: bool = true
var sound_on: bool = true
var volume: float = 0.7
var caption: String = ""
var last_spoken: String = ""
var _caption_left: float = 0.0
var _utterance_id: int = 0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func has_device_voice() -> bool:
	return DisplayServer.get_name() != "headless" and not DisplayServer.tts_get_voices_for_language("en").is_empty()

func stop_voice() -> void:
	if DisplayServer.get_name() != "headless":
		DisplayServer.tts_stop()

func reset_scene() -> void:
	stop_voice()
	last_spoken = ""
	_caption_left = 0.0
	caption = ""
	caption_changed.emit(caption)

func set_narration(enabled: bool) -> void:
	narration_on = enabled
	if not enabled:
		stop_voice()
	settings_changed.emit()

func set_sound(enabled: bool) -> void:
	sound_on = enabled
	if not enabled:
		stop_voice()
	settings_changed.emit()

func set_volume(value: float) -> void:
	volume = clampf(value, 0.0, 1.0)
	if volume == 0.0:
		stop_voice()
	settings_changed.emit()

func begin_level(index: int) -> void:
	last_spoken = ""
	var profile: Dictionary = HkGameState.current_level()
	say(STORY[clampi(index, 0, STORY.size() - 1)] + " " + String(profile["brief"]))

func say(text: String, force: bool = false) -> void:
	if text.is_empty():
		return
	if text == last_spoken and not force:
		return
	last_spoken = text
	caption = text
	_caption_left = maxf(5.0, float(text.split(" ").size()) * 0.47 + 1.5)
	caption_changed.emit(caption)
	if not narration_on or not sound_on or volume <= 0.0 or not has_device_voice():
		return
	var voices := DisplayServer.tts_get_voices_for_language("en")
	if voices.is_empty():
		return
	_utterance_id += 1
	DisplayServer.tts_speak(text, voices[0], int(volume * 100.0), 1.0, 0.95, _utterance_id, true)

func replay() -> void:
	if not last_spoken.is_empty():
		say(last_spoken, true)

func _process(delta: float) -> void:
	if _caption_left <= 0.0:
		return
	_caption_left -= delta
	if _caption_left <= 0.0:
		caption = ""
		caption_changed.emit(caption)
