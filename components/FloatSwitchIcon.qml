import QtQuick
import QtQuick.Controls
import Victron.VenusOS

Item {
    id: root

    required property string serviceString
    required property string deviceName
    required property int notificationModelId

    required property Image fillTarget
    required property string imgsource
    required property var imgCoordsScaling
    required property var btnCoordsScaling
    required property real imgWidth
    
    anchors.fill: fillTarget

    readonly property real imgLeft: (fillTarget.width  - fillTarget.paintedWidth)  / 2
    readonly property real imgTop:  (fillTarget.height - fillTarget.paintedHeight) / 2

    Rectangle {
        id: buttonConnector

        // Circle center
        readonly property real cx: floatSwitchImage.x + floatSwitchImage.width / 2
        readonly property real cy: floatSwitchImage.y + floatSwitchImage.height / 2
        readonly property real centerOfButton_y: floatSwitchButton.y + floatSwitchButton.height / 2

        width: 5
        x: cx  - width / 2
        y: Math.min(cy, centerOfButton_y)
        height: Math.abs(centerOfButton_y - cy)
        color: Theme.color_critical_background
        antialiasing: true
    }

    Image {
        id: floatSwitchImage
        source: root.imgsource
        width: root.imgWidth
        height: width
        fillMode: Image.PreserveAspectFit
        x: root.imgLeft + root.imgCoordsScaling.x * root.fillTarget.paintedWidth  - width  / 2
        y: root.imgTop  + root.imgCoordsScaling.y * root.fillTarget.paintedHeight - height / 2
        mipmap: true

        MouseArea {
            anchors.fill: parent

            onClicked: {
                console.log("Float Switch ", root.deviceName, " Clicked")
                console.log("Service Name ", root.serviceString, " Clicked")
            }
        }

        Rectangle {
            id: pulse
            z: -2                                   
            anchors.centerIn: parent
            width: circle.width                    
            height: width
            radius: width / 2
            color: "transparent"
            border.color: Theme.color_critical_background
            border.width: 3
            antialiasing: true

            ParallelAnimation {
                running: pulse.visible
                loops: Animation.Infinite

                NumberAnimation {
                    target: pulse; property: "scale"
                    from: 1.0; to: 1.8
                    duration: 800
                    easing.type: Easing.OutCubic
                }
                NumberAnimation {
                    target: pulse; property: "opacity"
                    from: 0.9; to: 0.0
                    duration: 800
                    easing.type: Easing.OutCubic
                }
            }
        }


        Rectangle {
            id: circle
            anchors.centerIn: parent
            width: root.imgWidth * 1.45
            height: width
            radius: width / 2
            color: "white"
            z: -1

            border.color: "red"
            border.width: 3
        }
    }

    Button {
        id: floatSwitchButton

        width: implicitWidth
        height: implicitHeight
        radius: Theme.geometry_toastNotification_radius * 2
                
        //leftInset: Theme.geometry_statusBar_spacing / 2
		//rightInset: Theme.geometry_statusBar_spacing / 2
		topInset: Theme.geometry_statusBar_spacing
		bottomInset: Theme.geometry_statusBar_spacing

	    leftPadding: Theme.geometry_silenceAlarmButton_horizontalPadding
	    //rightPadding: Theme.geometry_silenceAlarmButton_horizontalPadding
	    defaultBackgroundHeight: Theme.geometry_notificationsPage_snoozeButton_height
	            
        flat: false
	    backgroundColor: Theme.color_critical_background
	    borderWidth: 0
	    icon.source: "qrc:/images/icon_alarm_snooze_24.svg"

        x: root.imgLeft + root.btnCoordsScaling.x * root.fillTarget.paintedWidth  - width  / 2
        y: root.imgTop  + root.btnCoordsScaling.y * root.fillTarget.paintedHeight - height / 2
	            
        text: root.deviceName

	    // ensure highlight border can be seen against critical backgroundColor
	    KeyNavigationHighlight.margins: -(4 * Theme.geometry_button_border_width)
        onClicked: {
            console.log("Acknowledged ", root.deviceName)
            console.log("Service: ", root.serviceString)
        }
    }
}