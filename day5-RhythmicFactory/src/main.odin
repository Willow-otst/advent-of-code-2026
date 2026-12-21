#+feature dynamic-literals
package main
// std
import "core:fmt"
import "core:strings"
import "core:slice"
import "core:strconv"
import "core:math"

// src
import "aoc:utils"

CmdAppend :: proc(current, val: int) -> int {
    return (current * 10) + val if current != 0 else val
}
CmdMult :: proc(current, val: int) -> int {
    return current * val
}
CmdDiv :: proc(current, val: int) -> int {
    return clamp((current / val), 0, max(int))
}
CmdMove :: proc(current, from, to: int) -> int {
    buf_line, buf_from, buf_to: [32]u8
    line, partFrom, partTo: string

    line     = strconv.write_int(buf_line[:], i64(current), 10)
    partFrom = strconv.write_int(buf_from[:], i64(from), 10)
    partTo   = strconv.write_int(buf_to[:],   i64(to), 10)

    line, _ = strings.replace_all(line, partFrom, partTo); defer delete(line)

    result: int
    result, _ = strconv.parse_int(line, 10)
    return result
}
CmdOct :: proc(current: int) -> int {
    value: int = current
    oct: int = 0
    place: int = 1
    for value != 0 {
        remainder: int = value % 8
        oct += remainder * place
        value /= 8
        place *= 10
    }
    return oct
}
CmdBksp :: proc(current: int) -> int {
    return clamp(current / 10, 0, max(int))
}

// commands: map[string]proc = make(map[string]proc(){
//     "" = proc(){}
// })

Clean :: proc(str: string) -> string {
    result: string = str
    result = strings.trim(str, "[")
    result = strings.trim(result, "]")
    return result
}
Dispatch :: proc(current: int, instruction: string) -> int {
    cmd: string = Clean(instruction)
    if cmd == "bksp"{
        return CmdBksp(current)
    } else if cmd == "oct" {
        return CmdOct(current)
    } else if cmd[0] == '*' {
        n: int
        n, _ = strconv.parse_int(cmd[1:], 10)
        return CmdMult(current, n)
    } else if cmd[0] == '/' {
        n: int
        n, _ = strconv.parse_int(cmd[1:], 10)
        return CmdDiv(current, n)
    }
    parts: []string = strings.split(cmd, "->"); defer delete(parts)
    if len(parts) > 1 {
        a, b: int
        a, _ = strconv.parse_int(parts[0], 10)
        b, _ = strconv.parse_int(parts[1], 10)
        return CmdMove(current, a, b)
    } else {
        n: int
        n, _ = strconv.parse_int(cmd, 10)
        return CmdAppend(current, n)
    }
    assert(false, "Unreachable")
    return 0
}


main :: proc() {
    content: []u8;   defer delete(content)
    lines: []string; defer delete(lines)
    content, lines = utils.GetFileLines()

    nums: [dynamic]int; defer delete(nums)
    parts: []string = strings.split(lines[0], " "); defer delete(parts)
    for partA in parts {
        for partB in parts {
            for partC in parts {
                current: int = 0
                current = Dispatch(current, partA)
                append(&nums, current)
                current = Dispatch(current, partB)
                append(&nums, current)
                current = Dispatch(current, partC)
                append(&nums, current)
            }
        }
    }

    slice.sort(nums[:])
    unique: []int = slice.unique(nums[:])
    answer1: int = math.sum(unique)
    fmt.println("a1: ", answer1)

    // part 2
    // find all possable in 0000 (0) to 9999

    queue, visited: [dynamic]int
    append(&queue, 0)
    append(&visited, 0)
    for len(queue) > 0 {
        current: int = pop(&queue)
        for part in parts {
            next: int = Dispatch(current, part)
            if next > 9999 || slice.contains(visited[:], next) { continue }
            append(&queue, next)
            append(&visited, next)
        }
    }
    // slice.sort(visited[:])
    // fmt.println(visited)
    answer2: int = math.sum(visited[:])
    fmt.println("a2: ", answer2)
}
