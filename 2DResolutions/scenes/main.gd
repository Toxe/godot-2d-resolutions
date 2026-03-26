extends Control

@onready var plane1: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Plane1
@onready var plane2: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Plane2
@onready var helo1: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Helo1
@onready var helo2: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Helo2
@onready var soldier1: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Soldier1
@onready var soldier2: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Soldier2


func _ready() -> void:
    for plane: Sprite2D in [plane1, plane2]:
        var tween := create_tween()
        tween.tween_property(plane, "scale", Vector2(2.0, 2.0), 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.tween_property(plane, "scale", Vector2(0.75, 0.75), 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.set_loops()

    for helo: Sprite2D in [helo1, helo2]:
        var tween := create_tween()
        tween.tween_property(helo, "rotation_degrees", 360, 3).set_trans(Tween.TransitionType.TRANS_LINEAR).from(0)
        tween.set_loops()

    for soldier: Sprite2D in [soldier1, soldier2]:
        var tween := create_tween()
        var offset := Vector2(70, 0)
        if soldier == soldier2:
            offset *= 4
        tween.tween_property(soldier, "offset", offset, 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.tween_property(soldier, "offset", Vector2(0, 0), 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.set_loops()
