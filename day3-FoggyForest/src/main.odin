package main

import "core:fmt"
import "core:strings"
import "core:slice"
import rl "vendor:raylib"

import "aoc:utils"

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
    // part 2
    // a square has 4 corners abcd
    // the distance from a to b is the same as bc, cd, da
    // this means that given points ab we can find a point c and -c

    // side AB = b - a
    // this describes the ditstance and slope of one edge
    // we know for a square that the distance is preserved between points

    // we can rotate this edge to find 2 canditates for c
    // c1 = (-ABy ABx) -> counter clockwise / left rotation
    // c2 = (ABy -ABx) -> clockwise / right rotation

    // c1 and c2 are 90 degree turns from ab the same distance away
    // for this solution we only need to find c2, the clockwise rotation
    // this is because we will search from the top-left to bottom-right
    // of the inpue
    // a will be the top left cornner of our square
    // b will be the top right corner
    // c(2) will be the bottom right
    // and we can use bc to find d, the bottom left using the same clockwise search
    // because the points share the same distance and have
    // rotated in the same direction 90 degrees, we can assume da is also valid

    // for each line for each char that matches -> build an ordered arr of points
    // for each point asign a
    // for each point right(x) of a, assign b
    // find (d)istance ab
    // project c using ab
    // project d using bc
    // if all points exists in the arr, we count it


    answer2: int = 0
    // Build array of points
    trees: [dynamic]rl.Vector2; defer delete(trees)
    for line, y in lines {
        for char, x in line {
            if char != '#' { continue }
            append(&trees, {f32(x), f32(y)})
        }
    }

    // search squares
    for treeA, i in trees {
        for treeB in trees[i+1:] {
            if treeB.x <= treeA.x { continue }
            edgeA, edgeB, treeC, treeD: rl.Vector2

            edgeA = treeB - treeA
            treeC = treeB + {edgeA.y, -edgeA.x}

            if !slice.contains(trees[:], treeC) { continue }

            edgeB = treeC - treeB
            treeD = treeC + {edgeB.y, -edgeB.x}
            if !slice.contains(trees[:], treeD) { continue }

            answer2 += 1
        }
    }


    fmt.println("Answer2: ", answer2)
}
