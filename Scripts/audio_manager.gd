extends Node

#Play a sound
func _play_sound(stream: AudioStream):
	var audioPlayer = AudioStreamPlayer.new()
	audioPlayer.stream = stream
	add_child(audioPlayer)
	
	audioPlayer.play()
	audioPlayer.finished.connect(remove_node.bind(audioPlayer)) #delete after done playing

func _play_sound_pitch(stream: AudioStream, min_pitch, max_pitch):
	var audioPlayer = AudioStreamPlayer.new()
	audioPlayer.stream = stream
	add_child(audioPlayer)
	
	audioPlayer.pitch_scale = randf_range(min_pitch, max_pitch)
	
	audioPlayer.play()
	audioPlayer.finished.connect(remove_node.bind(audioPlayer)) #delete after done playing
#Seek a sound
func _play_until(stream: AudioStream , volume: float, to_pos: float):
	var audioPlayer = AudioStreamPlayer.new()
	audioPlayer.stream = stream
	audioPlayer.volume_db = volume
	add_child(audioPlayer)
	audioPlayer.play()
	
	var audioStopTimer = Timer.new()
	audioPlayer.add_child(audioStopTimer)
	audioStopTimer.one_shot = true
	audioStopTimer.start(to_pos)
	audioStopTimer.timeout.connect(stop_audio.bind(audioPlayer)) #stop playing after done seeking

func _play_from_until(stream: AudioStream, volume: float, from_pos: float, to_pos: float) -> void:
	var audioPlayer := AudioStreamPlayer.new()
	audioPlayer.stream = stream
	audioPlayer.volume_db = volume
	add_child(audioPlayer)

	# Start playback at from_pos
	audioPlayer.play(from_pos)

	# Timer to stop at to_pos
	var duration = max(to_pos - from_pos, 0.0)
	var audioStopTimer := Timer.new()
	audioStopTimer.one_shot = true
	audioStopTimer.wait_time = duration
	audioPlayer.add_child(audioStopTimer)

	audioStopTimer.timeout.connect(stop_audio.bind(audioPlayer)) #stop playing after done seeking
	
	audioStopTimer.start()

func remove_node(audioPlayer: AudioStreamPlayer): audioPlayer.queue_free()
func stop_audio(audioPlayer: AudioStreamPlayer): 
	print("Audio stopped")
	audioPlayer.stop()
	remove_node(audioPlayer) #delete the audio player
