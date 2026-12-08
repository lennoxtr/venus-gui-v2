import QtQuick
import QtQuick.Controls
import Victron.VenusOS

Popup {
    id: root

    property bool animationEnabled: Global.animationEnabled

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


    readonly property var floatSwitchLocationsScaling: ({
        "com.victronenergy.digitalinput.input_1":   { x: 0.44, y: 0.65}, // Wheelhouse (Low)
        "com.victronenergy.digitalinput.input_2":  { x: 0.2, y: 0.65}, // Engine Bay (High)
        "com.victronenergy.digitalinput.input_3":     { x: 0.12, y: 0.65}, // Engine Bay (Low)
        "com.victronenergy.digitalinput.HQ2546MWNQX_input_1": { x: 0.67, y: 0.65 }, // Server Room (Low)
        "com.victronenergy.digitalinput.HQ2546MWNQX_input_2": { x: 0.7, y: 0.65 }, // Server Room (High)
    })

    readonly property var acknowledgeButtonLocationsScaling: ({
        "com.victronenergy.digitalinput.input_1":   { x: 0.55, y: 0.1}, // Wheelhouse (Low)
        "com.victronenergy.digitalinput.input_2":  { x: 0.28, y: 0.92}, // Engine Bay (High)
        "com.victronenergy.digitalinput.input_3":     { x: 0.2, y: 0.1}, // Engine Bay (Low)
        "com.victronenergy.digitalinput.HQ2546MWNQX_input_1": { x: 0.75, y: 0.92 }, // Server Room (Low)
        "com.victronenergy.digitalinput.HQ2546MWNQX_input_2": { x: 0.8, y: 0.1 }, // Server Room (High)
    })

    background: Rectangle {
        color: "white"
        border.color: "black"
        border.width: 3
        radius: Theme.geometry_toastNotification_radius * 3
        layer.enabled: true
    }

    contentItem: Item {
        Image {
            id: background
            anchors.fill: parent
            source: "qrc:/images/vessel_ga.png"
            fillMode: Image.PreserveAspectCrop
            opacity: 0.5
            mipmap: true
        }
    }

    Repeater {
        model: FloatSwitchModel
 
        delegate: FloatSwitchIcon {
            required property string serviceString
            required property string deviceName
            required property int notificationModelId

            floatswitchserviceString: serviceString
            floatswitchdeviceName: deviceName
            floatswitchnotificationModelId: notificationModelId
            
            fillTarget: background
            imgsource: "qrc:/images/float_switch.png"
            img_width: 0.05 *  root.width
            
            imgCoordsScaling: root.floatSwitchLocationsScaling[serviceString] || ({ x: 0, y: 0 })
            btnCoordsScaling: root.acknowledgeButtonLocationsScaling[serviceString] || ({ x: 0, y: 0 })
        }
    }
}