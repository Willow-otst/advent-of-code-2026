package main

import "core:fmt"
import "core:os"
import "core:mem"
import "core:strings"
import "core:slice"
import "core:strconv"
import "core:unicode/utf8"

@(rodata)
WAYPOINTS: string = "roygbv"

walkPoints :: proc(points: string) -> int {
    traveled: int = 0 // head, starts 0
    for point in points {
        // if point is the same as where we are in waypoints:
        // add waypoints len to simulate a full rotation
        if point == rune(WAYPOINTS[traveled % len(WAYPOINTS)]) {
            traveled += len(WAYPOINTS)
            continue
        }
        // otherwise walk waypoints adding 1 for each step
        for point != rune(WAYPOINTS[traveled % len(WAYPOINTS)]) {
            traveled += 1
        }
    }
    return traveled
}

main :: proc() {
    // Read Input File
    if len(os.args) < 2 {
        fmt.println("Usage: program <input_file> <line number>: 0")
        return
    }

    path: string = os.args[1]
    contents: []u8
    os_err: os.Error
    contents, os_err = os.read_entire_file(path, context.allocator)
    if os_err != nil {
        fmt.println("Error reading file:", os_err)
        return
    }
    defer delete(contents)

    // convert to lines
    lines: []string
    alloc_err: mem.Allocator_Error
    lines, alloc_err = strings.split_lines(string(contents))
    if alloc_err != nil {
        fmt.println("Error splitting lines:", alloc_err)
        return
    }
    defer delete(lines)

    // collect option line number for testing
    lineNum: int = strconv.parse_int(slice.get(os.args, 2) or_else "0") or_else 0
    lineNum = clamp(lineNum, 0, len(lines) - 1)

    targetLine: string = lines[lineNum]
    // Puzzle solve
    // fmt.println(lines)

    fmt.println("answer1: ", walkPoints(targetLine))

    // Part 2
    chars: []rune = utf8.string_to_runes(targetLine);
    defer delete(chars)

    slice.sort_by(chars, proc(a, b: rune) -> bool {
        findIndex: proc(text: string, target: rune) -> int = proc(text: string, target: rune) -> int {
            rune_pos: int = 0
            for r in text {
                if r == target {
                    return rune_pos
                }
                rune_pos += 1
            }
            return -1
        }

        // find first occurence of char in waypoints
        indexA: int = findIndex(WAYPOINTS, a)
        indexB: int = findIndex(WAYPOINTS, b)

        // sort by modulus value (index) ofset by -1
        // so waypoints becomes oygbvr
        // where o is valued lowest and r is valued highest
        // then sort high to low
        // ergo rybryb becomes rrbbyy
        return (indexA + len(WAYPOINTS) - 1) % len(WAYPOINTS) > (indexB + len(WAYPOINTS) - 1) % len(WAYPOINTS)
    })

    targetLine = utf8.runes_to_string(chars)
    fmt.println("answer2: ", walkPoints(targetLine))
}
