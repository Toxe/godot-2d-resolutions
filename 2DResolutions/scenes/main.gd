extends Control

@onready var sub_viewport_container1: SubViewportContainer = $HBoxContainer/SubViewportContainer1
@onready var sub_viewport1: SubViewport = $HBoxContainer/SubViewportContainer1/SubViewport1
@onready var sub_viewport2: SubViewport = $HBoxContainer/SubViewportContainer2/SubViewport2
@onready var viewport_size_label1: Label = $CanvasLayer/ViewportSizeLabel1
@onready var viewport_size_label2: Label = $CanvasLayer/ViewportSizeLabel2

@onready var plane1: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport1/Plane1
@onready var plane2: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport2/Plane2
@onready var helo1: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport1/Helo1
@onready var helo2: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport2/Helo2
@onready var soldier1: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport1/Soldier1
@onready var soldier2: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport2/Soldier2
@onready var bee_1a_16: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport1/Bee_1A_16
@onready var bee_1a_32: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport1/Bee_1A_32
@onready var bee_1b_16: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport1/Bee_1B_16
@onready var bee_1b_32: Sprite2D = $HBoxContainer/SubViewportContainer1/SubViewport1/Bee_1B_32
@onready var bee_2a_64: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport2/Bee_2A_64
@onready var bee_2a_128: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport2/Bee_2A_128
@onready var bee_2b_64: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport2/Bee_2B_64
@onready var bee_2b_128: Sprite2D = $HBoxContainer/SubViewportContainer2/SubViewport2/Bee_2B_128
@onready var line1: Line2D = $HBoxContainer/SubViewportContainer1/SubViewport1/Line1
@onready var line2: Line2D = $HBoxContainer/SubViewportContainer2/SubViewport2/Line2
@onready var lamp1: Label = $HBoxContainer/SubViewportContainer1/SubViewport1/Lamp1
@onready var lamp2: Label = $HBoxContainer/SubViewportContainer2/SubViewport2/Lamp2


func _ready() -> void:
    for sprite: Sprite2D in [plane1, plane2, bee_1a_16, bee_1a_32, bee_2a_64, bee_2a_128]:
        var tween := create_tween()
        var initial_scale := sprite.scale
        tween.tween_property(sprite, "scale", initial_scale * 2.0, 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.tween_property(sprite, "scale", initial_scale * 0.5, 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.set_loops()

    for node: Node2D in [helo1, helo2, bee_1b_16, bee_1b_32, bee_2b_64, bee_2b_128]:
        var tween := create_tween()
        tween.tween_property(node, "rotation_degrees", 360, 3).set_trans(Tween.TransitionType.TRANS_LINEAR).from(0)
        tween.set_loops()

    for node: Node2D in [line1, line2]:
        var tween := create_tween()
        tween.tween_property(node, "rotation_degrees", -90, 3).set_trans(Tween.TransitionType.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT).from(90)
        tween.tween_property(node, "rotation_degrees", 90, 3).set_trans(Tween.TransitionType.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
        tween.set_loops()

    for sprite: Sprite2D in [soldier1, soldier2]:
        var initial_position := sprite.position
        var mult := 4.0 if sprite == soldier2 else 1.0

        var subtween := create_tween()
        subtween.tween_property(sprite, "position:y", initial_position.y - 20 * mult, 1.5).set_trans(Tween.TransitionType.TRANS_BOUNCE).set_ease(Tween.EASE_IN)
        subtween.tween_property(sprite, "position:y", initial_position.y, 0.5).set_trans(Tween.TransitionType.TRANS_SINE).set_ease(Tween.EASE_IN)
        subtween.pause()

        var tween := create_tween()
        tween.tween_property(sprite, "flip_h", false, 0)
        tween.tween_property(sprite, "position:x", initial_position.x + 100 * mult / 6, 0.5).set_trans(Tween.TransitionType.TRANS_SINE).set_ease(Tween.EASE_IN)
        tween.tween_property(sprite, "position:x", initial_position.x + 100 * mult, 2.5).set_trans(Tween.TransitionType.TRANS_SINE).set_ease(Tween.EASE_OUT)
        tween.parallel().tween_subtween(subtween)
        tween.tween_property(sprite, "flip_h", true, 0)
        tween.tween_property(sprite, "position:x", initial_position.x + 100 * mult - 100 * mult / 6, 0.5).set_trans(Tween.TransitionType.TRANS_SINE).set_ease(Tween.EASE_IN)
        tween.tween_property(sprite, "position:x", initial_position.x, 2.5).set_trans(Tween.TransitionType.TRANS_SINE).set_ease(Tween.EASE_OUT)
        tween.parallel().tween_subtween(subtween)
        tween.set_loops()


    for lamp: Control in [lamp1, lamp2]:
        var initial_position := lamp.position
        var mult := 4.0 if lamp == lamp2 else 1.0

        var tween := create_tween()
        tween.tween_property(lamp, "position", initial_position + Vector2(12, -12) * mult, 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.tween_property(lamp, "position", initial_position, 3).set_trans(Tween.TransitionType.TRANS_SINE)
        tween.set_loops()


func _process(_delta: float) -> void:
    viewport_size_label1.text = "Viewport: %d×%d (stretch ×%d)" % [sub_viewport1.size.x, sub_viewport1.size.y, sub_viewport_container1.stretch_shrink]
    viewport_size_label2.text = "Viewport: %d×%d" % [sub_viewport2.size.x, sub_viewport2.size.y]


func _on_fullscreen_button_pressed() -> void:
    if DisplayServer.window_get_mode() != DisplayServer.WindowMode.WINDOW_MODE_WINDOWED:
        DisplayServer.window_set_mode(DisplayServer.WindowMode.WINDOW_MODE_WINDOWED)
    else:
        DisplayServer.window_set_mode(DisplayServer.WindowMode.WINDOW_MODE_FULLSCREEN)


func _on_snap_check_button_1_toggled(toggled_on: bool) -> void:
    sub_viewport1.snap_2d_transforms_to_pixel = toggled_on
    sub_viewport2.snap_2d_transforms_to_pixel = toggled_on


func _on_snap_check_button_2_toggled(toggled_on: bool) -> void:
    sub_viewport1.snap_2d_vertices_to_pixel = toggled_on
    sub_viewport2.snap_2d_vertices_to_pixel = toggled_on
