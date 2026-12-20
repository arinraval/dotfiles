import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick
import QtCore
import Qt.labs.folderlistmodel
import qs.src

PanelWindow {
    id: desktop

    // Follow the configured XDG desktop directory, not a hardcoded path.
    readonly property url desktopDirectory: StandardPaths.writableLocation(StandardPaths.DesktopLocation)
    property int iconSize: 48
    property int cellWidth: 108
    property int cellHeight: 104
    property int desktopMargin: 16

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

    // FolderListModel watches for files being added, removed or renamed.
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
    }

    GridView {
        id: grid
        anchors.fill: parent
        anchors.margins: desktop.desktopMargin
        cellWidth: desktop.cellWidth
        cellHeight: desktop.cellHeight
        flow: GridView.FlowTopToBottom
        boundsBehavior: Flickable.StopAtBounds
        clip: true
        currentIndex: -1
        model: desktopFiles

        delegate: Item {
            id: entry

            required property int index
            required property string fileName
            required property string filePath
            required property bool fileIsDir

            width: grid.cellWidth
            height: grid.cellHeight

            property string iconSource: Quickshell.iconPath(
                fileIsDir ? "folder" : "text-x-generic", fileIsDir ? "folder" : "unknown")

            // GIO resolves the file's actual MIME type and icon candidates.
            // Look up each candidate in the current Qt icon theme.
            Process {
                id: iconLookup
                command: ["gio", "info", "-a", "standard::icon", entry.filePath]
                environment: ({ "LC_ALL": "C" })
                running: true

                stdout: StdioCollector {
                    onStreamFinished: {
                        const match = text.match(/^\s*standard::icon:\s*([^\r\n]+)/m)
                        if (!match)
                            return

                        const names = match[1].split(",")
                        for (const name of names) {
                            const path = Quickshell.iconPath(name.trim(), true)
                            if (path) {
                                entry.iconSource = path
                                return
                            }
                        }
                    }
                }
            }

            Rectangle {
                anchors.fill: parent
                anchors.margins: 3
                radius: Theme.radius
                color: grid.currentIndex === entry.index
                    ? Qt.alpha(Theme.accent, 0.24)
                    : mouse.containsMouse ? Theme.highlight : "transparent"
            }

            Column {
                anchors.fill: parent
                anchors.margins: 8
                spacing: 5

                Image {
                    anchors.horizontalCenter: parent.horizontalCenter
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

            MouseArea {
                id: mouse
                anchors.fill: parent
                hoverEnabled: true
                acceptedButtons: Qt.LeftButton
                onClicked: grid.currentIndex = entry.index
                onDoubleClicked: Quickshell.execDetached(["xdg-open", entry.filePath])
            }
        }
    }
}
