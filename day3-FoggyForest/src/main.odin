package main

import "core:fmt"
import "core:strings"
import "core:slice"
import rl "vendor:raylib"

import "utils"

PushRolling :: proc(arr: ^[dynamic; $N]rl.Vector2, item: rl.Vector2) {
    if (len(arr) == cap(arr)) {
        pop_front(arr)
    }
    append(arr, item)
}
PushSecond :: proc(arr: ^[dynamic; $N]rl.Vector2, item: rl.Vector2) {
    if (len(arr) == cap(arr)) {
        pop(arr)
    }
    append(arr, item)
}

main :: proc() {
    content: []u8;   defer delete(content)
    lines: []string; defer delete(lines)
    content, lines = utils.GetFileLines()

    gridSize: f32 = f32(len(lines[0]))

    answer1: int = 0
    p1, p2, p3, p4: rl.Vector2 // coners of a square

    for line, yIdx in lines {
        for char1, x1Idx in line {
            if char1 != '#' { continue }
            p1 = {f32(x1Idx), f32(yIdx)} // top left
            for char2, offset in line[x1Idx+1:] {
                if char2 != '#' { continue }
                x2Idx: int = x1Idx + 1 + offset
                p2 = {f32(x2Idx), f32(yIdx)} // top right

                if p2.x <= p1.x { continue }

                distance: f32 = rl.Vector2Distance(p1, p2)

                p3 = p1 + {0, distance} // bottom left
                p4 = p2 + {0, distance} // bottom right

                if p3.x >= gridSize || p3.y >= gridSize || p4.x >= gridSize || p4.y >= gridSize {
                    continue
                }

                if lines[int(p3.y)][int(p3.x)] == '#' && lines[int(p4.y)][int(p4.x)] == '#' {
                    answer1 += 1
                }
            }
        }
    }

    fmt.println("Answer1: ", answer1)
}
