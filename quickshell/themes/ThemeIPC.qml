import Quickshell.Io

IpcHandler {
    target: "theme"

    function togglePopup(): void {
        themePicker.openPicker()
    }

    function closePopup(): void {
        themePicker.close()
    }

    function next(): void {
        Theme.nextTheme()

        themeNotification.show(
            Theme.themeName,
            Theme.themeFamily
        )
    }

    function previous(): void {
        Theme.previousTheme()

        themeNotification.show(
            Theme.themeName,
            Theme.themeFamily
        )
    }

    function toggle(): void {
        Theme.toggleDarkLight()

        themeNotification.show(
            Theme.themeName,
            Theme.themeFamily
        )
    }

    function set(index: int): void {
        Theme.setTheme(index)

        themeNotification.show(
            Theme.themeName,
            Theme.themeFamily
        )
    }

    function get(): int {
        return Theme.currentTheme
    }
}