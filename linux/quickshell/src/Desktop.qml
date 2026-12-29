import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick
import QtCore
import Qt.labs.folderlistmodel
import qs.src

PanelWindow {
    id: desktop

    readonly property url desktopDirectory:
        StandardPaths.writableLocation(StandardPaths.DesktopLocation)

    property int iconSize: Theme.desktopIconSize
    property int cellWidth: Theme.desktopCellWidth
    property int cellHeight: Theme.desktopCellHeight
    property int desktopMargin: Theme.desktopMargin

    readonly property int rows: Math.max(1,
        Math.floor(viewport.height / cellHeight))

    readonly property int columns: Math.max(
        1,
        Math.floor(viewport.width / cellWidth),
        Math.ceil(desktopFiles.count / rows)
    )

    property var layoutPositions: ({})
    property string selectedPath: ""
    property bool stateReady: false
    property bool canSave: false

    // Window configuration
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    color: "transparent"
    exclusiveZone: 0

    WlrLayershell.layer: WlrLayer.Bottom
    WlrLayershell.namespace: "desktop-icons"
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

    // Persistent icon positions
    FileView {
        id: positionFile

        path: Quickshell.statePath("desktop-positions.json")

        preload: true
        printErrors: false

        onLoaded: {
            desktop.stateReady = true
            desktop.canSave = true
            desktop.scheduleLayout()
        }

        onLoadFailed: error => {
            desktop.stateReady = true
            desktop.canSave = error === FileViewError.FileNotFound

            if (!desktop.canSave)
                console.warn("Could not load desktop positions:", error)

            desktop.scheduleLayout()
        }

        onAdapterUpdated: {
            if (desktop.canSave)
                writeAdapter()
        }

        onSaveFailed: error =>
            console.warn("Could not save desktop positions:", error)

        JsonAdapter {
            id: positionState

            property var positions: ({})
        }
    }

    // Open the physical path rather than the symbolic link
   function openEntry(path) {
    Quickshell.execDetached([
        "sh", "-c",
        `
        target=$(realpath -e -- "$1") || exit 1

        case "$target" in
            *.desktop)
                gio launch "$target"
                ;;
            *)
                xdg-open "$target"
                ;;
        esac
        `,
        "desktop-open", path
    ])
}

    function scheduleLayout() {
        Qt.callLater(desktop.rebuildLayout)
    }

    // Assign saved positions and place new files in free cells
    function rebuildLayout() {
        if (!desktop.stateReady ||
            desktopFiles.status !== FolderListModel.Ready)
            return

        const result = {}
        const occupied = {}
        const paths = []
        const previous = desktop.layoutPositions
        const saved = positionState.positions || {}

        for (let i = 0; i < desktopFiles.count; ++i)
            paths.push(desktopFiles.get(i, "filePath"))

        for (const path of paths) {
            const position = saved[path] || previous[path]

            if (!Array.isArray(position) || position.length !== 2)
                continue

            const col = position[0]
            const row = position[1]

            if (!Number.isInteger(col) ||
                !Number.isInteger(row) ||
                col < 0 || col >= desktop.columns ||
                row < 0 || row >= desktop.rows)
                continue

            const slot = col * desktop.rows + row

            if (!occupied[slot]) {
                result[path] = [col, row]
                occupied[slot] = true
            }
        }

        let slot = 0

        for (const path of paths) {
            if (result[path] !== undefined)
                continue

            while (occupied[slot])
                ++slot

            result[path] = [
                Math.floor(slot / desktop.rows),
                slot % desktop.rows
            ]

            occupied[slot] = true
        }

        desktop.layoutPositions = result
    }

    // Snap an entry to the grid and swap occupied cells
    function placeEntry(path, x, y) {
        const current = desktop.layoutPositions[path]

        if (!current)
            return

        const col = Math.max(0, Math.min(
            desktop.columns - 1,
            Math.round(x / desktop.cellWidth)
        ))

        const row = Math.max(0, Math.min(
            desktop.rows - 1,
            Math.round(y / desktop.cellHeight)
        ))

        if (col === current[0] && row === current[1])
            return

        const updated = Object.assign({}, desktop.layoutPositions)

        for (const other in updated) {
            if (other !== path &&
                updated[other][0] === col &&
                updated[other][1] === row) {

                updated[other] = current
                break
            }
        }

        updated[path] = [col, row]

        desktop.layoutPositions = updated
        positionState.positions = updated
    }

    onRowsChanged: scheduleLayout()
    onColumnsChanged: scheduleLayout()

    Component.onCompleted: scheduleLayout()

    // XDG desktop directory contents
    FolderListModel {
        id: desktopFiles

        folder: desktop.desktopDirectory

        showFiles: true
        showDirs: true
        showHidden: false
        showDotAndDotDot: false
        showDirsFirst: true

        sortField: FolderListModel.Name
        sortCaseSensitive: false

        onCountChanged: desktop.scheduleLayout()
        onStatusChanged: desktop.scheduleLayout()
    }

    // Desktop workspace
    Flickable {
        id: viewport

        anchors.fill: parent
        anchors.margins: desktop.desktopMargin

        contentWidth: Math.max(
            width,
            desktop.columns * desktop.cellWidth
        )

        contentHeight: height

        flickableDirection: Flickable.HorizontalFlick
        boundsBehavior: Flickable.StopAtBounds

        clip: true

        Item {
            id: board

            width: viewport.contentWidth
            height: viewport.contentHeight

            // Deselect when clicking empty space
            MouseArea {
                anchors.fill: parent

                onClicked: desktop.selectedPath = ""
            }

            Repeater {
                model: desktopFiles

                delegate: Item {
                    id: entry

                    required property string fileName
                    required property string filePath
                    required property bool fileIsDir

                    readonly property var position:
                        desktop.layoutPositions[filePath]

                    property point dragOffset: Qt.point(0, 0)
                    property bool dragging: false

                    width: desktop.cellWidth
                    height: desktop.cellHeight

                    visible: position !== undefined

                    x: Math.max(0, Math.min(
                        board.width - width,
                        (position ? position[0] * width : 0)
                            + dragOffset.x
                    ))

                    y: Math.max(0, Math.min(
                        board.height - height,
                        (position ? position[1] * height : 0)
                            + dragOffset.y
                    ))

                    z: dragging ? 10 : 1
                    opacity: dragging ? 0.85 : 1

                    onFilePathChanged: desktop.scheduleLayout()

                    Component.onCompleted: desktop.scheduleLayout()

                    // Default icons
                    property string resolvedPath: ""
                    property string resolvedIcon: ""

                    property string iconSource:
                        resolvedIcon || Quickshell.iconPath(
                            fileIsDir ? "folder" : "text-x-generic",
                            fileIsDir ? "folder" : "unknown"
                        )

                    // Resolve symbolic links
                    Process {
                        id: resolveTarget

                        command: [
                            "realpath", "-e", "--", entry.filePath
                        ]

                        running: true

                        stdout: StdioCollector {
                            onStreamFinished: {
                                const target = text.trim()

                                if (!target)
                                    return

                                entry.resolvedPath = target

                                if (target.endsWith(".desktop")) {
                                    const filename = target.split("/").pop()

                                    const app =
                                        DesktopEntries.byId(filename)
                                        || DesktopEntries.byId(
                                            filename.slice(0, -8)
                                        )

                                    if (app?.icon) {
                                        const icon = app.icon

                                        entry.resolvedIcon = icon.startsWith("/")
                                            ? "file://" + icon
                                            : Quickshell.iconPath(icon, true)
                                    }
                                }

                                if (!entry.resolvedIcon)
                                    lookupTargetIcon.running = true
                            }
                        }
                    }

                    // Resolve ordinary files and directories
                    Process {
                        id: lookupTargetIcon

                        command: [
                            "gio", "info", "-a",
                            "standard::icon", entry.resolvedPath
                        ]

                        environment: ({ "LC_ALL": "C" })

                        stdout: StdioCollector {
                            onStreamFinished: {
                                const match = text.match(
                                    /^\s*standard::icon:\s*([^\r\n]+)/m
                                )

                                if (!match)
                                    return

                                for (const name of match[1].split(",")) {
                                    const icon = Quickshell.iconPath(
                                        name.trim(), true
                                    )

                                    if (icon) {
                                        entry.resolvedIcon = icon
                                        return
                                    }
                                }
                            }
                        }
                    }

                    // Selection and hover highlight
                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: 3

                        radius: Theme.radius

                        color: desktop.selectedPath === entry.filePath
                            ? Theme.desktopSelectionColor
                            : mouse.containsMouse
                                ? Theme.highlight
                                : "transparent"
                    }

                    // Icon and filename
                    Column {
                        anchors.fill: parent
                        anchors.margins: 8

                        spacing: 5

                        Image {
                            anchors.horizontalCenter:
                                parent.horizontalCenter

                            width: desktop.iconSize
                            height: desktop.iconSize

                            source: entry.iconSource

                            sourceSize.width: desktop.iconSize
                            sourceSize.height: desktop.iconSize

                            fillMode: Image.PreserveAspectFit
                            asynchronous: true
                        }

                        Text {
                            width: parent.width

                            text: entry.fileName

                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.fontSize

                            color: Theme.foreground

                            horizontalAlignment: Text.AlignHCenter

                            wrapMode: Text.WrapAnywhere
                            maximumLineCount: 2
                            elide: Text.ElideRight

                            style: Text.Outline
                            styleColor: "#90000000"
                        }
                    }

                    // Selection, dragging and opening
                    MouseArea {
                        id: mouse

                        anchors.fill: parent

                        hoverEnabled: true
                        acceptedButtons: Qt.LeftButton
                        preventStealing: true

                        cursorShape: entry.dragging
                            ? Qt.ClosedHandCursor
                            : Qt.PointingHandCursor

                        property point pressPoint: Qt.point(0, 0)

                        onPressed: event => {
                            desktop.selectedPath = entry.filePath

                            pressPoint = mapToItem(
                                board, event.x, event.y
                            )

                            entry.dragOffset = Qt.point(0, 0)
                            entry.dragging = false
                        }

                        onPositionChanged: event => {
                            if (!pressed)
                                return

                            const point = mapToItem(
                                board, event.x, event.y
                            )

                            const dx = point.x - pressPoint.x
                            const dy = point.y - pressPoint.y

                            // Six-pixel drag threshold
                            if (!entry.dragging &&
                                dx * dx + dy * dy < 36)
                                return

                            entry.dragging = true
                            entry.dragOffset = Qt.point(dx, dy)
                        }

                        onReleased: event => {
                            if (entry.dragging)
                                desktop.placeEntry(
                                    entry.filePath,
                                    entry.x,
                                    entry.y
                                )

                            entry.dragOffset = Qt.point(0, 0)
                            entry.dragging = false
                        }

                        onCanceled: {
                            entry.dragOffset = Qt.point(0, 0)
                            entry.dragging = false
                        }

                        onDoubleClicked: event => {
                            if (!entry.dragging)
                                desktop.openEntry(entry.filePath)
                        }
                    }
                }
            }
        }
    }
}