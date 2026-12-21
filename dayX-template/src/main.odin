package main
// std
import "core:fmt"
import "core:strings"
import "core:slice"

// src
import "aoc:utils"

main :: proc() {
    content: []u8;   defer delete(content)
    lines: []string; defer delete(lines)
    content, lines = utils.GetFileLines()

    // part 1
    // TODO

    // nswer1: int
    // fmt.println("a1: ", answer1)

    // part 2
    // TODO

    // answer2: int
    // fmt.println("a2: ", answer2)
}
