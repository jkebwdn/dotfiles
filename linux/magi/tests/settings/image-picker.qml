import QtQuick
import QtQuick.Window
import QtTest
import "../../.config/quickshell/magi/components/bar" as Bar
import Quickshell
import "../../.config/quickshell/magi/components/settings" as UI
import "../../.config/quickshell/magi/services" as Services
ShellRoot {
    FloatingWindow { id: window; visible: true; implicitWidth: 900; implicitHeight: 800
        Bar.CustomImage { id: savedImage }
        Loader { id: page; anchors.fill: parent; sourceComponent: decorationOptions }
    }
    Component { id: decorationOptions; UI.DecorationSettings { expanded: true } }
    Component { id: barOptions; UI.CustomImageSettings {} }
    Component { id: makeHost; Window { visible: true; width: 900; height: 800 } }
    Timer { id: finish; interval: 100; onTriggered: Qt.quit() }
    TestCase {
        name: "SettingsImagePicker"
        when: Services.Settings.ready
        function choose() {
            const button = findChild(page.item, "chooseDecorationImage")
            verify(button !== null)
            mouseClick(button)
            tryCompare(UI.SettingsImagePicker.dialog, "visible", true)
            compare(UI.SettingsImagePicker.dialog.currentFolder, Qt.resolvedUrl("."))
            wait(100)
            compare(UI.SettingsImagePicker.dialog.parentWindow, page.item.Window.window)
            verify(UI.SettingsImagePicker.dialog.parentWindow !== null)
        }
        function selectFile(file, afterAccept) {
            const picker = UI.SettingsImagePicker
            const list = findChild(picker.dialog.parentWindow.contentItem, "fileDialogListView")
            verify(list !== null)
            let index = -1
            tryVerify(() => {
                for (let i=0; i<list.count; ++i) if (list.model.get(i, "fileName") === file) { index=i; return true }
                return false
            })
            list.positionViewAtIndex(index, ListView.Center)
            wait(50)
            mouseDoubleClickSequence(list.itemAtIndex(index))
            if (afterAccept) afterAccept()
            tryCompare(picker.dialog, "visible", false)
        }
        function test_lifecycle() {
            const picker = UI.SettingsImagePicker
            try {
            if (Quickshell.env("MAGI_PICKER_COLD") === "1") {
                tryVerify(() => savedImage.barVisible)
                compare(savedImage.presenter.frameCount, 2)
                verify(savedImage.presenter.playing)
                verify(Services.Settings.data.controlCentre.decoration.asset.id.endsWith(".gif"))
                console.log("Picker cold start PASS")
                finish.start()
                return
            }
            picker.lastFolder = Qt.resolvedUrl(".")
            const original = JSON.stringify(Services.Settings.data)
            choose()
            const retained = picker.dialog
            picker.dialog.reject()
            tryCompare(picker, "busy", false)
            choose()
            compare(picker.dialog, retained)
            picker.dialog.reject()
            tryCompare(picker, "busy", false)
            compare(JSON.stringify(Services.Settings.data), original)
            for (const file of ["alpha.png", "alpha.gif"]) {
                choose()
                selectFile(file)
                page.active = false // Dialog/import owner outlives its caller.
                tryCompare(picker, "requestId", 0)
                tryVerify(() => !!Services.Settings.data.controlCentre.decoration.asset)
                verify(Services.Settings.data.controlCentre.decoration.asset.id.endsWith(file.slice(-4)))
                compare(picker.errors.decoration, "")
                page.active = true
                tryVerify(() => page.item !== null)
            }
            const accepted = JSON.stringify(Services.Settings.data.controlCentre.decoration)
            for (const file of ["unsupported.txt", "missing.png"]) {
                choose(); picker.dialog.close()
                // FileDialog filters/missing-path guards normally prevent acceptance;
                // also verify importer failure cannot corrupt an existing selection.
                picker.importSelected(Qt.resolvedUrl(file))
                tryCompare(picker, "requestId", 0)
                verify(picker.errors.decoration.length > 0)
                compare(JSON.stringify(Services.Settings.data.controlCentre.decoration), accepted)
            }
            choose(); picker.dialog.reject()
            page.sourceComponent = barOptions
            tryVerify(() => !!findChild(page.item, "chooseBarImage"))
            mouseClick(findChild(page.item, "chooseBarImage"))
            tryCompare(picker.dialog, "visible", true)
            selectFile("alpha.gif")
            tryCompare(picker, "requestId", 0)
            tryVerify(() => !!Services.Settings.data.bar.modules.customImage.asset)
            verify(Services.Settings.data.bar.modules.customImage.asset.id.startsWith("bar-image:"))
            page.sourceComponent = decorationOptions
            Services.SettingsWindowState.shown = true
            choose(); Services.SettingsWindowState.shown = false
            tryCompare(picker.dialog, "visible", false)
            verify(window.visible) // Shared host remains mapped after leaving Settings.
            choose(); window.visible = false
            tryVerify(() => !picker.dialog || !picker.dialog.visible)
            // The retained Hub can acquire a different underlying QQuickWindow.
            // Exercise real window destruction even where hiding only unmaps it.
            for (const kind of ["bar", "decoration", "bar"]) {
                const host = makeHost.createObject(null)
                picker.choose(kind, host)
                tryCompare(picker.dialog, "visible", true)
                compare(picker.dialog.parentWindow, host)
                compare(picker.dialog.currentFolder, Qt.resolvedUrl("."))
                if (kind === "decoration") picker.dialog.reject()
                else selectFile("alpha.gif", () => {
                    verify(picker.requestId > 0)
                    const acceptedId = picker.requestId
                    picker.complete(acceptedId + 1, null, "unrelated")
                    picker.choose("decoration", host)
                    compare(picker.requestId, acceptedId)
                    compare(picker.kind, "bar")
                })
                host.destroy()
                tryCompare(picker, "dialog", null)
                tryCompare(picker, "busy", false)
                compare(picker.errors[kind], "")
            }
            const abandoned = makeHost.createObject(null)
            picker.choose("bar", abandoned)
            tryCompare(picker.dialog, "visible", true)
            abandoned.destroy()
            tryCompare(picker, "dialog", null)
            compare(picker.requestId, 0)
            window.visible = true
            tryVerify(() => !!page.item.Window.window)
            choose()
            picker.dialog.reject()
            tryCompare(Services.Settings, "saveState", "saved")
            console.log("Settings image picker PASS")
            finish.start()
            } catch (e) { console.error("FAIL: " + e + " " + e.stack); throw e }
        }
    }
}
