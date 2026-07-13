extends Label

signal counter_value_updated(value: int)


@export var max_digits: int = 12
var counter_value: int = 0


func _update_display() -> void:
	text = str(counter_value).pad_zeros(max_digits)
	counter_value_updated.emit(counter_value)


func increment_counter(value: int) -> void:
	counter_value += value
	_update_display()


func decrement_counter(value: int) -> void:
	counter_value -= value
	_update_display()
