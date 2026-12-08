import QtQuick
import QtQuick.Controls
import Victron.VenusOS

Popup {
    id: root

    readonly property real sideSpace: Theme.geometry_page_content_horizontalMargin
    readonly property real topSpace: Theme.geometry_statusBar_height
    readonly property real bottomSpace: Theme.geometry_toastNotification_highlightWidth
                                        + 4 * Theme.geometry_toastNotification_verticalMargin

    x: sideSpace
    y: topSpace
    width: parent ? parent.width - 2 * sideSpace : 0
    height: parent ? parent.height - topSpace - bottomSpace : 0

    modal: false
    closePolicy: Popup.NoAutoClose


    readonly property var locations: ({
        "com.victronenergy.digitalinput.input_1": { icon: Qt.point(0.67, 0.65), button: Qt.point(0.75, 0.92) },
        "com.victronenergy.digitalinput.input_2": { icon: Qt.point(0.44, 0.65), button: Qt.point(0.55, 0.10) },
        "com.victronenergy.digitalinput.input_3": { icon: Qt.point(0.20, 0.63), button: Qt.point(0.28, 0.92) },
        "com.victronenergy.digitalinput.input_4": { icon: Qt.point(0.12, 0.65), button: Qt.point(0.20, 0.10) }
    })

    background: Rectangle {
        color: "white"
        border.color: "black"
        border.width: 3
        radius: Theme.geometry_toastNotification_radius * 3
    }

    contentItem: Item {
        Image {
            id: vesselImage
            anchors.fill: parent
            source: "qrc:/images/vessel_ga.png"
            fillMode: Image.PreserveAspectFit
            opacity: 0.5
            mipmap: true
        }
    }

    Repeater {
        model: FloatSwitchModel
 
        delegate: FloatSwitchIcon {

            readonly property var loc: root.locations[serviceString]
            visible: loc !== undefined
            fillTarget: vesselImage

            imgCoordsScaling: loc ? loc.icon : Qt.point(0, 0)
            btnCoordsScaling: loc ? loc.button : Qt.point(0, 0)

            imgWidth: 0.05 * vesselImage.paintedWidth
            imgsource: "qrc:/images/float_switch.png"

        }
    }
}