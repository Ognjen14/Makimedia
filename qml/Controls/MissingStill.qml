import QtQuick
import QtQuick.Window
import "../Singletons" as S

Item {
    id: root

    property url backdropSource
    property int labelSize: S.AppTheme.fs13

    readonly property bool hasBackdrop: _backdrop.status === Image.Ready
    readonly property bool roomy: width >= 150

    Image {
        id: _backdrop

        anchors.fill: parent
        source: root.backdropSource
        sourceSize.width: Math.ceil(root.width * Screen.devicePixelRatio)
        sourceSize.height: Math.ceil(root.height * Screen.devicePixelRatio)
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        visible: root.hasBackdrop
    }

    Rectangle {
        anchors.fill: parent
        color: S.AppTheme.background
        opacity: 0.55
        visible: root.hasBackdrop
    }

    Rectangle {
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.margins: S.AppTheme.spacing8
        width: Math.min(_badgeText.implicitWidth + 2 * S.AppTheme.spacing8,
                        parent.width - 2 * S.AppTheme.spacing8)
        height: _badgeText.implicitHeight + S.AppTheme.spacing4
        radius: S.AppTheme.radiusPill
        color: S.AppTheme.background
        opacity: 0.85
        visible: root.hasBackdrop && root.roomy

        Text {
            id: _badgeText

            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: S.AppTheme.spacing8
            anchors.rightMargin: S.AppTheme.spacing8
            anchors.verticalCenter: parent.verticalCenter
            text: qsTr("No episode image")
            color: S.AppTheme.textSecondary
            font.pixelSize: Math.round(root.labelSize * 0.85)
            elide: Text.ElideRight
        }
    }

    Column {
        anchors.centerIn: parent
        width: parent.width - 2 * S.AppTheme.spacing8
        spacing: S.AppTheme.spacing4
        visible: !root.hasBackdrop

        ThemedIcon {
            anchors.horizontalCenter: parent.horizontalCenter
            width: Math.max(18, Math.min(40, Math.round(root.height * 0.2)))
            height: width
            source: S.Icons.noVideo
            tintColor: S.AppTheme.textDisabled
            showPlaceholder: false
        }

        Text {
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            text: qsTr("No artwork")
            color: S.AppTheme.textDisabled
            font.pixelSize: root.labelSize
            elide: Text.ElideRight
            visible: root.roomy
        }
    }
}
