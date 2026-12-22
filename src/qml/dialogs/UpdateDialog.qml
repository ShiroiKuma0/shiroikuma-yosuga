import QtQuick
import QtQuick.Dialogs
import QtQuick.Controls
import Ripose.Memento

Dialog {
    id: root
    parent: Overlay.overlay
    anchors.centerIn: parent
    modal: true
    standardButtons: Dialog.Ok

    /* Fork: a pinned version is long; the dialog grows with its text, up to
     * the window's width, and the text wraps beyond that */
    width: Math.min(
        parent ? parent.width - 40 : 600,
        Math.max(implicitWidth, messageMetrics.implicitWidth + leftPadding + rightPadding)
    )

    Label {
        id: messageLabel
        width: root.availableWidth
        textFormat: Text.RichText
        wrapMode: Text.Wrap
        onLinkActivated: (link) => Qt.openUrlExternally(link)
    }

    /* The unwrapped width of the message */
    Label {
        id: messageMetrics
        visible: false
        textFormat: Text.RichText
        text: messageLabel.text
    }

    /**
     * Fork: splits a fork version into what it is ordered by.
     * Forms: <upstream>+<N> (2.0.2+043) and
     * <upstream>+<date>.<HH-MM>.g<sha>+<N> (2.1.0+2026-11-21.06-29.g27b786b7+000).
     * @param version The version or release tag.
     * @return {upstream: [numbers], pin: "<date>.<HH-MM>" or "", counter: number}
     */
    function parseVersion(version) {
        const parts = String(version).replace(/^v/, "").split("+");
        const upstream = parts[0].split(".").map((n) => parseInt(n, 10) || 0);
        let pin = "";
        let counter = 0;
        if (parts.length >= 3)
        {
            pin = parts[1].replace(/\.g[0-9a-f]+$/, "");
            counter = parseInt(parts[2], 10) || 0;
        }
        else if (parts.length === 2)
        {
            counter = parseInt(parts[1], 10) || 0;
        }
        return {upstream: upstream, pin: pin, counter: counter};
    }

    /**
     * Fork: orders two fork versions: by upstream version, then by the date
     * of the pinned upstream commit, then by the build counter.
     * @return A negative number if a is older than b, 0 if they are the
     *         same, a positive number if a is newer.
     */
    function compareVersions(a, b) {
        const va = parseVersion(a);
        const vb = parseVersion(b);
        const n = Math.max(va.upstream.length, vb.upstream.length);
        for (let i = 0; i < n; ++i)
        {
            const d = (va.upstream[i] || 0) - (vb.upstream[i] || 0);
            if (d !== 0)
            {
                return d;
            }
        }
        if (va.pin !== vb.pin)
        {
            return va.pin < vb.pin ? -1 : 1;
        }
        return va.counter - vb.counter;
    }

    /**
     * Check for updates and open the dialog if there is one available.
     * @param silentFailure true to show error states or up to date, false
     * otherwise.
     */
    function check(silentFailure) {
        const MEMENTO_GITHUB_API_URL = "https://api.github.com/repos/ShiroiKuma0/shiroikuma-yosuga/releases/latest";
        const MEMENTO_GITHUB_URL = "https://github.com/ShiroiKuma0/shiroikuma-yosuga/releases/latest";
        const FAILURE_TITLE = qsTr("Update Check Failed");
        const FAILURE_MESSAGE = qsTr(
            "<p>The GitHub API did not return a valid reply.</p>" +
            "<p>Check for updates manually <a href=\"%1\">here</a>."
        ).arg(MEMENTO_GITHUB_URL);

        let xhr = new XMLHttpRequest();
        xhr.onreadystatechange = function () {
            if (xhr.readyState !== XMLHttpRequest.DONE)
            {
                return;
            }

            if (xhr.status !== 200)
            {
                root.title = FAILURE_TITLE;
                messageLabel.text = FAILURE_MESSAGE;
                if (!silentFailure)
                {
                    root.open();
                }
                return;
            }

            let response = JSON.parse(xhr.responseText);
            if (!response || !response.hasOwnProperty("tag_name"))
            {
                root.title = FAILURE_TITLE;
                messageLabel.text = FAILURE_MESSAGE;
                if (!silentFailure)
                {
                    root.open();
                }
                return;
            }

            // Fork: only a release that is really newer than the running build
            // is offered (an installed build may be ahead of the latest release).
            let running = Features.version;
            if (Features.buildNumber.length > 0)
            {
                running += "+" + Features.buildNumber;
            }
            if (root.compareVersions(response.tag_name, running) <= 0)
            {
                root.title = qsTr("Update to Date");
                messageLabel.text = qsTr("<p>You're on the latest version.</p>");
                if (!silentFailure)
                {
                    root.open();
                }
                return;
            }

            root.title = qsTr("New Version Available")
            messageLabel.text = qsTr(
                "<p>Version <a href=\"%1\">%2</a> is available.</p>"
            ).arg(MEMENTO_GITHUB_URL).arg(response.tag_name);
            root.open();
        };

        xhr.open("GET", MEMENTO_GITHUB_API_URL);
        xhr.send();
    }
}
