class_name Head
extends SnakePart

signal apple_eat
signal collided_with_my_body

@onready var eat_sound: AudioStreamPlayer = $EatSound
@onready var die_sound: AudioStreamPlayer = $DieSound

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Apple"):
		area.call_deferred("queue_free")
		apple_eat.emit()
		eat_sound.play()
	else :
		collided_with_my_body.emit()
		die_sound.play()
