extends Control

@onready var plane1: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Plane1
@onready var plane2: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Plane2
@onready var helo1: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Helo1
@onready var helo2: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Helo2
@onready var soldier1: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Soldier1
@onready var soldier2: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Soldier2
@onready var bee_1a_16: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Bee_1A_16
@onready var bee_1a_32: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Bee_1A_32
@onready var bee_1b_16: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Bee_1B_16
@onready var bee_1b_32: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Bee_1B_32
@onready var bee_1c: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport/Bee_1C
@onready var bee_2a_64: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Bee_2A_64
@onready var bee_2a_128: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Bee_2A_128
@onready var bee_2b_64: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Bee_2B_64
@onready var bee_2b_128: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Bee_2B_128
@onready var bee_2c: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport/Bee_2C


func _ready() -> void:
    for sprite: Sprite2D in [plane1, plane2, bee_1a_16, bee_1a_32, bee_2a_64, bee_2a_128]:
        var tween := create_tween()
        var initial_scale := sprite.scale
        tween.tween_property(sprite, "scale", initial_scale * 2.0, 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.tween_property(sprite, "scale", initial_scale * 0.5, 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.set_loops()

    for sprite: Sprite2D in [helo1, helo2, bee_1b_16, bee_1b_32, bee_2b_64, bee_2b_128]:
        var tween := create_tween()
        tween.tween_property(sprite, "rotation_degrees", 360, 3).set_trans(Tween.TransitionType.TRANS_LINEAR).from(0)
        tween.set_loops()

    for sprite: Sprite2D in [soldier1, soldier2, bee_1c, bee_2c]:
        var tween := create_tween()
        var offset := Vector2(70, 0)
        if sprite in [soldier2, bee_2c]:
            offset *= 4
        tween.tween_property(sprite, "offset", offset, 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.tween_property(sprite, "offset", Vector2(0, 0), 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.set_loops()
