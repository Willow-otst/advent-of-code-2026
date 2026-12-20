#+feature dynamic-literals
package main
// std
import "core:fmt"
import "core:strings"
import "core:slice"
import "core:strconv"

// src
import "utils"

// commands: map[string]proc = make(map[string]proc(){
//     "" = proc(){}
// })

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


main :: proc() {
    content: []u8;   defer delete(content)
    lines: []string; defer delete(lines)
    content, lines = utils.GetFileLines()

    parts: []string = strings.split(lines[0], " "); defer delete(parts)
    for part in parts {
        fmt.println(part)
    }
}
