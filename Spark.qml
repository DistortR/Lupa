import QtQuick
import Quickshell.Io

Item {
    id: spark
    required property string status
    required property color accent
    required property bool claude

    // Claude's mark keeps its own color. The white Codex mask gets a gradient.
    FileView {
        id: asset
        printErrors: false
        path: "/usr/share/omarchy/shell/plugins/agents/assets/" + (spark.claude ? "claude" : "codex") + ".svg"
        onPathChanged: logo.source = ""
        onLoaded: {
            const fill = '<defs><linearGradient id="ice" x1="0" y1="1" x2="1" y2="0">'
                + '<stop stop-color="#b292ff"/><stop offset=".68" stop-color="#70e6ff"/>'
                + '<stop offset="1" stop-color="white"/></linearGradient></defs>'
            const svg = text().replace('fill="#fff"', 'fill="url(#ice)"').replace('<path', fill+'<path')
            logo.source = "data:image/svg+xml," + encodeURIComponent(svg)
        }
    }
    Item {
        id: motion
        anchors.fill: parent
        opacity: spark.status === "active" ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: 200 } }
        Image {
            id: logo
            anchors.fill: parent
            anchors.margins: spark.claude ? parent.width * 0.03 : 0
            sourceSize: Qt.size(96, 96)
            mipmap: true
            Text {
                visible: logo.status !== Image.Ready
                anchors.centerIn: parent
                text: spark.claude ? "✻" : ">_"
                font.family: "monospace"
                font.bold: true
                font.pixelSize: 17
                color: spark.claude ? "#d97757" : spark.accent
            }
        }
    }
    Text {
        anchors.centerIn: parent
        font.family: "Material Symbols Rounded"
        font.pixelSize: parent.width
        color: spark.accent
        text: fontInfo.family !== font.family ? (spark.status === "done" ? "✓" : spark.status === "ask" ? "?" : "Ⅱ")
            : spark.status === "done" ? "check_circle" : spark.status === "ask" ? "contact_support" : "pause_circle"
        opacity: 1 - motion.opacity
        scale: opacity
    }
}
