pragma Singleton
import QtQuick

// Quickshell 0.3.2 coalesces overlapping requests. Only its initial
// enumeration can create missing entries. QML refreshes update known ones.
QtObject {
    property var focusedMonitor: null
    property QtObject workspaces: QtObject { property var values: [] }
    property string pending: ""
    property string dispatched: ""
    function monitorFor(screen) { return screen.monitor }
    function dispatch(command) { dispatched = command }
    function refreshWorkspaces() { if (!pending) pending = "update" }
    function statusReceived() { if (!pending) pending = "enumerate" }
    function respond(inventory) {
        const known = workspaces.values
        workspaces.values = inventory.filter(w => pending === "enumerate" || known.includes(w))
        pending = ""
    }
}
