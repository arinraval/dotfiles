import QtQuick

import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import Quickshell.Hyprland

import qs.src

PanelWindow {
    id: root

    // Only keep numbered workspaces that exist in Hyprland.
    readonly property var workspaces: visible
        ? Hyprland.workspaces.values.filter(workspace => workspace.id > 0)
        : []

    property var iconOverrides: ({})
    property int selectedWorkspaceId: -1

    readonly property int columns: Math.max(1, Math.min(3, workspaces.length))
    readonly property int gap: Theme.spacing * 2
    readonly property int padding: Theme.popupPadding
    readonly property int cardWidth: Math.max(64, Math.min(340,
        Math.floor((width - padding * 4 - gap * (columns - 1)) / columns)))
    readonly property int cardHeight: Math.round(cardWidth * 0.72)
    readonly property int selectedIndex: workspaces.findIndex(
        workspace => workspace.id === selectedWorkspaceId
    )

    visible: false
    color: "transparent"
    focusable: true
    exclusionMode: ExclusionMode.Ignore

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "quickshell-overview"

    function openOverview() {
        if (visible)
            return

        selectedWorkspaceId = Hyprland.focusedWorkspace?.id ?? -1
        visible = true

        Qt.callLater(() => {
            if (!root.visible)
                return

            if (root.selectedIndex < 0 && root.workspaces.length > 0)
                root.selectedWorkspaceId = root.workspaces[0].id

            keyboardArea.forceActiveFocus()
            root.revealSelection()
        })
    }

    function closeOverview() {
        visible = false
        selectedWorkspaceId = -1
    }

    function toggleOverview() {
        if (visible)
            closeOverview()
        else
            openOverview()
    }

    function revealSelection() {
        if (selectedIndex >= 0)
            workspaceGrid.positionViewAtIndex(selectedIndex, GridView.Contain)
    }

    function selectOffset(offset) {
        if (workspaces.length === 0)
            return

        const index = selectedIndex < 0 ? 0
            : Math.max(0, Math.min(workspaces.length - 1, selectedIndex + offset))

        selectedWorkspaceId = workspaces[index].id
        revealSelection()
    }

    function activateWorkspace(workspaceId) {
        if (!Number.isInteger(workspaceId) || workspaceId < 1)
            return

        closeOverview()

        // This repository uses the Hyprland Lua dispatch API.
        Qt.callLater(() => {
            Hyprland.dispatch('hl.dsp.focus({ workspace = "' + workspaceId + '" })')
        })
    }

    function activateSelection() {
        if (selectedIndex >= 0)
            activateWorkspace(selectedWorkspaceId)
    }

    function waylandWindow(window) {
        // Workspace models may expose either Hyprland or Wayland handles.
        return window ? (window.wayland !== undefined ? window.wayland : window) : null
    }

    function applicationIcon(window) {
        if (!window)
            return Quickshell.iconPath("application-default-icon")

        const appId = window.appId || ""
        const entry = appId
            ? DesktopEntries.byId(appId) || DesktopEntries.heuristicLookup(appId)
            : null

        return Quickshell.iconPath(
            iconOverrides[entry?.id] || iconOverrides[appId]
            || entry?.icon || appId || "application-default-icon",
            "application-default-icon"
        )
    }

    onWorkspacesChanged: {
        if (visible && selectedIndex < 0 && workspaces.length > 0)
            selectedWorkspaceId = workspaces[0].id
    }

    HyprlandFocusGrab {
        windows: [root]
        active: root.backingWindowVisible
        onCleared: root.closeOverview()
    }

    GlobalShortcut {
        name: "overview"
        description: "Toggle workspace overview"
        onPressed: root.toggleOverview()
    }

    IpcHandler {
        target: "overview"

        function toggle(): void { root.toggleOverview() }
        function open(): void { root.openOverview() }
        function close(): void { root.closeOverview() }
    }

    Item {
        id: keyboardArea

        anchors.fill: parent
        focus: true

        Keys.onPressed: event => {
            let handled = true

            switch (event.key) {
            case Qt.Key_Escape:
                root.closeOverview()
                break
            case Qt.Key_Left:
            case Qt.Key_H:
                root.selectOffset(-1)
                break
            case Qt.Key_Right:
            case Qt.Key_L:
                root.selectOffset(1)
                break
            case Qt.Key_Up:
            case Qt.Key_K:
                root.selectOffset(-root.columns)
                break
            case Qt.Key_Down:
            case Qt.Key_J:
                root.selectOffset(root.columns)
                break
            case Qt.Key_Return:
            case Qt.Key_Enter:
                root.activateSelection()
                break
            default:
                handled = false
            }

            // Match Super + 1–9, 0, without requiring the modifier here.
            if (!handled && event.key >= Qt.Key_0 && event.key <= Qt.Key_9) {
                const digit = event.key - Qt.Key_0
                root.activateWorkspace(digit === 0 ? 10 : digit)
                handled = true
            }

            event.accepted = handled
        }

        // Click outside the overview to dismiss.
        Rectangle {
            anchors.fill: parent
            color: Qt.alpha(Theme.background, 0.76)

            MouseArea {
                anchors.fill: parent
                onClicked: root.closeOverview()
            }
        }

        Rectangle {
            id: panel

            anchors.centerIn: parent

            width: Math.min(parent.width - root.padding * 2,
                root.columns * (root.cardWidth + root.gap) - root.gap
                + root.padding * 2)

            height: Math.min(parent.height - root.padding * 2,
                heading.implicitHeight + root.gap + Math.max(root.cardHeight, workspaceGrid.contentHeight)
                + root.padding * 2)

            color: Theme.popupBackground
            radius: Theme.popupRadius
            border.color: Theme.borderColor
            border.width: Theme.borderWidth

            // Do not let clicks in the panel dismiss through to the backdrop.
            MouseArea {
                anchors.fill: parent
            }

            Column {
                anchors.fill: parent
                anchors.margins: root.padding
                spacing: root.gap

                Text {
                    id: heading

                    width: parent.width
                    text: "Workspaces"
                    color: Theme.foreground
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeLarge
                    font.bold: true
                }

                GridView {
                    id: workspaceGrid

                    // Include the trailing cell gap so the last column fits.
                    width: parent.width + root.gap
                    height: Math.max(0, parent.height - heading.implicitHeight - parent.spacing)
                    cellWidth: root.cardWidth + root.gap
                    cellHeight: root.cardHeight + root.gap

                    model: root.workspaces
                    currentIndex: root.selectedIndex

                    clip: true
                    boundsBehavior: Flickable.StopAtBounds

                    delegate: Item {
                        id: cell

                        required property var modelData

                        width: workspaceGrid.cellWidth
                        height: workspaceGrid.cellHeight

                        readonly property var workspace: modelData
                        readonly property var windows: workspace.toplevels.values
                        readonly property int previewCount: Math.min(windows.length, 6)
                        readonly property bool selected: workspace.id === root.selectedWorkspaceId

                        Rectangle {
                            id: card

                            width: root.cardWidth
                            height: root.cardHeight

                            color: cell.selected ? Theme.surface : Theme.background
                            radius: Theme.radiusLarge
                            border.color: cell.selected || cell.workspace.active
                                ? Theme.accent : Theme.borderColor
                            border.width: cell.selected ? 2 : Theme.borderWidth

                            Behavior on color {
                                ColorAnimation { duration: Theme.animationFast }
                            }

                            Column {
                                anchors.fill: parent
                                anchors.margins: Theme.padding
                                spacing: Theme.spacing

                                Row {
                                    id: labelRow

                                    width: parent.width
                                    spacing: Theme.spacing

                                    Text {
                                        text: "Workspace " + cell.workspace.id
                                        color: cell.workspace.active
                                            ? Theme.accent : Theme.foreground
                                        font.family: Theme.fontFamily
                                        font.pixelSize: Theme.fontSize
                                        font.bold: true
                                    }

                                    Text {
                                        text: cell.windows.length + (cell.windows.length === 1
                                            ? " window" : " windows")
                                        color: Theme.muted
                                        font.family: Theme.fontFamily
                                        font.pixelSize: Theme.fontSizeSmall
                                    }
                                }

                                Item {
                                    id: previews

                                    width: parent.width
                                    height: Math.max(0, parent.height - labelRow.height - parent.spacing)

                                    Text {
                                        anchors.centerIn: parent
                                        visible: cell.previewCount === 0
                                        text: "Empty workspace"
                                        font.family: Theme.fontFamily
                                        font.pixelSize: Theme.fontSizeSmall
                                        color: Theme.muted
                                    }

                                    Grid {
                                        anchors.fill: parent
                                        columns: cell.previewCount <= 1 ? 1
                                            : cell.previewCount <= 4 ? 2 : 3
                                        rows: Math.max(1, Math.ceil(cell.previewCount / columns))
                                        spacing: Theme.spacing

                                        Repeater {
                                            model: cell.windows.slice(0, 6)

                                            delegate: Rectangle {
                                                id: thumbnail

                                                required property var modelData
                                                readonly property var window: root.waylandWindow(modelData)

                                                width: Math.max(0, (previews.width
                                                    - (parent.columns - 1) * parent.spacing)
                                                    / parent.columns)
                                                height: Math.max(0, (previews.height
                                                    - (parent.rows - 1) * parent.spacing)
                                                    / parent.rows)

                                                radius: Theme.radiusSmall
                                                color: Theme.surface
                                                clip: true

                                                // One frame per window while the overview is open.
                                                ScreencopyView {
                                                    id: capture

                                                    captureSource: root.visible ? thumbnail.window : null
                                                    live: false
                                                    paintCursor: false

                                                    anchors.centerIn: parent
                                                    readonly property real ratio: hasContent
                                                        && sourceSize.height > 0
                                                        ? sourceSize.width / sourceSize.height : 1

                                                    width: Math.min(parent.width, parent.height * ratio)
                                                    height: width / ratio
                                                    visible: hasContent
                                                }

                                                // Fallback when hidden-workspace capture is unsupported.
                                                IconImage {
                                                    anchors.centerIn: parent
                                                    width: Math.min(Theme.switcherIconSize,
                                                        parent.width / 2, parent.height / 2)
                                                    height: width
                                                    source: root.applicationIcon(thumbnail.window)
                                                    visible: !capture.hasContent
                                                    mipmap: true
                                                }

                                                Rectangle {
                                                    anchors {
                                                        bottom: parent.bottom
                                                        left: parent.left
                                                        right: parent.right
                                                    }

                                                    height: Math.min(parent.height, 22)
                                                    color: Qt.alpha(Theme.background, 0.85)

                                                    Text {
                                                        anchors.fill: parent
                                                        anchors.leftMargin: Theme.spacing
                                                        anchors.rightMargin: Theme.spacing

                                                        text: thumbnail.window?.title
                                                            || thumbnail.modelData?.title
                                                            || thumbnail.window?.appId || ""
                                                        textFormat: Text.PlainText
                                                        elide: Text.ElideRight
                                                        verticalAlignment: Text.AlignVCenter
                                                        color: Theme.foreground
                                                        font.family: Theme.fontFamily
                                                        font.pixelSize: Theme.fontSizeTiny
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor

                                onEntered: root.selectedWorkspaceId = cell.workspace.id
                                onClicked: root.activateWorkspace(cell.workspace.id)
                            }
                        }
                    }
                }
            }
        }
    }
}
