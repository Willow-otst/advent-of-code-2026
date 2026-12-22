package main
// std
import "core:fmt"
import "core:strings"
import "core:slice"

// src
import "aoc:utils"

Node :: string
Nodes :: map[Node]NData
NData :: struct {
    connections: [dynamic]string,
    marked: bool,
}
NTracker :: struct {
    node: Node,
    depth: int,
}
ResetMarks :: proc(nodes: ^Nodes) {
    for node, &data in nodes {
        data.marked = false
    }
}
GetDistance :: proc(nodes: ^Nodes, a, b: Node) -> int {
    queue: [dynamic]NTracker

    ResetMarks(nodes)
    (&nodes[a]).marked = true
    append(&queue, NTracker{a, 0})

    for len(queue) > 0 {
        tracker: NTracker = pop_front(&queue)
        data: ^NData = &nodes[tracker.node]
        if tracker.node == b {
            return tracker.depth
        }
        for c in data.connections {
            cData: ^NData = &nodes[c]
            if cData.marked { continue }
            cData.marked = true
            append(&queue, NTracker{c, tracker.depth + 1})
        }
    }
    return 0
}

main :: proc() {
    content: []u8;   defer delete(content)
    lines: []string; defer delete(lines)
    content, lines = utils.GetFileLines()

    // part 1
    nodes: Nodes
    // Build Nodes
    for line in lines {
        node: Node
        data: NData
        parts: []string
        parts = strings.split(line, "-")
        node = parts[0]
        parts = strings.split(parts[1], ",")

        data  = nodes[node]
        for part in parts {
            if part not_in nodes {
                nodes[part] = NData{}
            }

            if slice.contains(data.connections[:], part) { continue }
            append(&data.connections, part)
        }

        nodes[node] = data
    }

    // Connect all Nodes
    for nodeA, &dataA in nodes {
        for nodeB, dataB in nodes {
            if nodeA == nodeB { continue }

            if slice.contains(dataB.connections[:], nodeA) &&
                !slice.contains(dataA.connections[:], nodeB) {
                    append(&dataA.connections, nodeB)
                }
        }
        nodes[nodeA] = dataA
    }

    // Corners have at most and at min 2 connections
    // we can find each corner and then get the distance
    // from a corner to a node
    // the center node will be the only one that is the same
    // distance away from all four corners

    // Collect Corners
    corners: [4]Node
    for node, data in nodes {
        // fmt.println(corners, node, data.connections)
        @static i: int = 0
        if len(data.connections) > 2 { continue }
        corners[i] = node
        i += 1
    }

    // Walk Grid from each corner
    GetCenter :: proc(nodes: ^Nodes, corners: [4]Node) -> Node {
        for node, data in nodes {
            distance: int = 0
            for corner in corners {
                newDist: int = GetDistance(nodes, corner, node)
                if distance == 0 {
                    distance = newDist
                }
                if distance != newDist {
                    distance = 0
                    break
                }
            }
            if distance != 0 {
                return node
            }
        }
        return Node{}
    }
    center: Node = GetCenter(&nodes, corners)

    // Get hottest value (the node that all corners found at the same distance)
    fmt.println("a1: ", center)

    // part 2
    // TODO
    // answer2: int
    // fmt.println("a2: ", answer2)
}
