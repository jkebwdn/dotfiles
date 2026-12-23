import QtQuick
import Quickshell
import "../../.config/quickshell/magi/modules" as Modules
import "../../.config/quickshell/magi/components/bar" as Bar
import "../../.config/quickshell/magi/services" as Services
ShellRoot {
    id: test
    property int step: 0
    property int failures: 0
    property var originalWifi: null
    QtObject { id: connectedHeadphones; property string name: "AirPods"; property bool batteryAvailable: false; property real battery: 0 }
    QtObject { id: secured; property bool connected: false; property bool known: false; property int security: 999; property string name: "Test"; property real signalStrength: .5; signal connectionFailed(int reason) }
    function check(ok, label) { if (!ok) { failures++; console.error("FAIL: " + label) } }
    Modules.ModuleRegistry { id: registry; barWindow: null; sharedSurface: surface }
    Bar.SharedStatusSurface {
        id: surface
        combined: true
        modules: Object.values(registry.modules)
        requestedModule: registry.modules[Services.MenuController.activeMenu] || null
        statusContent: Component { Item { implicitWidth: 120; implicitHeight: 28 } }
    }
    Timer {
        // The two opening animations can finish on different frames. Wait for
        // the actual Control Centre before navigating away, with a hard limit.
        property double openDeadline: 0
        interval: test.step === 1 ? 25 : 500
        running: true
        repeat: true
        onTriggered: {
            if (test.step === 1) {
                const ready = surface.interactive && surface.displayedModule === registry.modules.controlcentre
                if (!ready && Date.now() < openDeadline) return
                test.check(ready && Date.now() <= openDeadline, "Control Centre interactive within 2 seconds")
            }
            switch (test.step++) {
            case 0:
                test.originalWifi = registry.modules.wifi
                test.check(!registry.modules.bluetooth.barVisible, "Bluetooth off hides compact indicator")
                Services.Bluetooth.available = true
                Services.Bluetooth.enabled = true
                test.check(!registry.modules.bluetooth.barVisible, "Bluetooth enabled without connection stays hidden")
                Services.Bluetooth.primaryDevice = connectedHeadphones
                Services.Bluetooth.connectedCount = 1
                test.check(Object.keys(registry.modules).length === 4, "all independent modules exist")
                test.check(registry.modules.bluetooth.pill === null, "no hidden Bluetooth pill")
                test.check(registry.modules.bluetooth.collapsedWidth === 30
                    && registry.modules.bluetooth.barVisible
                    && registry.modules.bluetooth.icon === "bluetooth-connected",
                    "connected Bluetooth remains compact and icon-only")
                test.check(registry.modules.bluetooth.connectedName === "AirPods",
                    "connected-device name remains available to detail view")
                openDeadline = Date.now() + 2000
                Services.MenuController.open("controlcentre")
                break
            case 1:
                test.check(surface.phase === 3, "CC opens without bar delegates")
                Services.Bluetooth.connectedCount = 0
                Services.Bluetooth.primaryDevice = null
                test.check(!registry.modules.bluetooth.barVisible, "last disconnect hides compact indicator")
                Services.MenuController.navigate("bluetooth")
                break
            case 2:
                test.check(surface.phase === 3 && surface.displayedModule === registry.modules.bluetooth,
                    "hidden Bluetooth detail navigation")
                Services.MenuController.navigate("wifi")
                break
            case 3:
                test.check(surface.phase === 3 && registry.modules.wifi === test.originalWifi,
                    "Wi-Fi session identity survives navigation")
                // Exercise the preserved secured-network handoff against a stub backend/window.
                registry.modules.wifi.selectNetwork(secured)
                break
            case 4:
                test.check(registry.modules.wifi.selectedNetwork !== null && surface.phase === 3,
                    "inline password preserves open surface")
                test.check(registry.interactionBusy, "authentication blocks destructive placement")
                registry.modules.wifi.cancelPassword()
                break
            case 5:
                test.check(surface.phase === 3 && surface.displayedModule === test.originalWifi,
                    "cancel restores same browser session")
                Services.MenuController.close()
                break
            case 6:
                test.check(surface.phase === 0 && registry.modules.bluetooth.pill === null, "clean close without hidden pills")
                console.log("RESULT: " + test.failures + " failures; module ownership/inline authentication")
                Qt.quit()
            }
        }
    }
}
