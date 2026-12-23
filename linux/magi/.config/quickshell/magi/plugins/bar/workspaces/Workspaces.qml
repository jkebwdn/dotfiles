
import QtQuick
import Quickshell.Hyprland
import "../../../theme" as MagiTheme
import "WorkspaceModel.js" as WorkspaceModel

Rectangle {
    id: root

    property bool preview: false
    property var outputScreen: null
    readonly property var outputMonitor: !preview && outputScreen ? Hyprland.monitorFor(outputScreen) : null
    readonly property var activeWorkspace: outputMonitor ? outputMonitor.activeWorkspace : null
    // One continuous workspace chip, styled by MAGI's active palette.
    color: MagiTheme.Theme.statusPillBackground
    readonly property color inactiveInk: color.a === 0 || MagiTheme.Theme.barVisual.statusPills.role === "surface"
        ? MagiTheme.Theme.muted
        : MagiTheme.Theme.legibleInk(Qt.tint(MagiTheme.Theme.surface, color), MagiTheme.Theme.muted)
    radius: MagiTheme.Theme.workspacePillRadius

    implicitWidth: workspaceRow.implicitWidth
    implicitHeight: MagiTheme.Theme.barPillHeight


    Row {
        id: workspaceRow

        anchors.centerIn: parent
        spacing: 0

        Repeater {
            model: root.preview ? [{id:1},{id:2},{id:3}] : WorkspaceModel.normalWorkspaces(Hyprland.workspaces.values)

            delegate: Rectangle {
                id: workspace

                required property var modelData

                readonly property bool isActive:
                    root.preview ? modelData.id === 2 : root.activeWorkspace !== null
                    && modelData.id === root.activeWorkspace.id

                implicitWidth: 28
                implicitHeight: MagiTheme.Theme.barPillHeight

                radius: root.radius

                color: isActive
                    ? MagiTheme.Theme.accent
                    : mouseArea.containsMouse
                        ? MagiTheme.Theme.elevated
                        : "transparent"

                Behavior on color {
                    ColorAnimation {
                        duration: 150
                    }
                }

                Text {
                    anchors.centerIn: parent

                    text: workspace.modelData.id

                    color: workspace.isActive
                        ? MagiTheme.Theme.accentText
                        : mouseArea.containsMouse ? MagiTheme.Theme.muted : root.inactiveInk

                    font.family: MagiTheme.Theme.fontFamily
                    font.pixelSize: 12

                    font.weight: workspace.isActive
                        ? Font.ExtraBold
                        : Font.Normal
                }

                MouseArea {
                    id: mouseArea

                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor

                    enabled: !root.preview
                    onClicked: Hyprland.dispatch(
                        'hl.dsp.focus({workspace="' + workspace.modelData.id + '"})'
                    )
                }
            }
        }
    }
}
