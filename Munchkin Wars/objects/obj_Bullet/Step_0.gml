if target_color == "Blue" {
    target = instance_nearest(x, y, obj_P1_Troops)

    if target == noone {
        instance_destroy()
    }
    else {
        direction = point_direction(x, y, target.x, target.y)
        image_angle = direction - 90
        speed = 3 * (image_index + 1)

        var hit = instance_place(x, y, obj_P1_Troops)
        if hit == noone and point_distance(x, y, target.x, target.y) <= speed {
            hit = target
        }
        if hit != noone {
            instance_destroy(hit)
            instance_destroy()
        }
    }
}

if target_color == "Red" {
    target = instance_nearest(x, y, obj_P2_Troops)

    if target == noone {
        instance_destroy()
    }
    else {
        direction = point_direction(x, y, target.x, target.y)
        image_angle = direction - 90
        speed = 3 * (image_index + 1)

        hit = instance_place(x, y, obj_P2_Troops)
        if hit == noone and point_distance(x, y, target.x, target.y) <= speed {
            hit = target
        }
        if hit != noone {
            instance_destroy(hit)
            instance_destroy()
        }
    }
}
