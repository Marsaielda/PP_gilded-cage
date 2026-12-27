extends AudioStreamPlayer

const background_music = preload("res://Assets/Music/GildedCage.wav")
const credits_music = preload("res://Assets/Music/GildedCageCredits.wav")

func play_music(music: AudioStream):
	if stream == music:
		return
		
	stream = music
	play()
	
func play_credits():
	$AnimationPlayer.play("RESET")
	play_music(credits_music)
	
func play_background():
	play_music(background_music)
	
func fade_to_silence():
	$AnimationPlayer.play("fade_to_silence")
	
