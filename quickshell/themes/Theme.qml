pragma Singleton

import QtQuick

QtObject {
    id: theme

    /*
     * Theme index
     *
     * 0  = Tokyo Night - Night
     * 1  = Tokyo Night - Storm
     * 2  = Tokyo Night - Moon
     * 3  = Tokyo Night - Light
     * 4  = Catppuccin - Mocha
     * 5  = Catppuccin - Macchiato
     * 6  = Catppuccin - Frappe
     * 7  = Catppuccin - Latte
     * 8  = Zen - Dark
     * 9  = Zen - Light
     * 10 = Arc - Dark
     * 11 = Arc - Light
     * 12 = Beared - Arc
     * 13 = Beared - Surprising Eggplant
     * 14 = Beared - Oceanic
     * 15 = Beared - Solarized Dark
     * 16 = Beared - Coffee
     * 17 = Beared - Monokai Stone
     * 18 = Beared - Vivid Black
     * 19 = HyprArt - Black'n'White
     * 20 = HyprArt - Red'n'Black
     */

    property int currentTheme: 19

    readonly property var themes: [
        {
            name: "Night",
            family: "Tokyo Night",
            bgBase: "#1a1b26",
            bgSurface: "#24283b",
            bgHover: "#1e2235",
            bgSelected: "#283457",
            bgBorder: "#32364a",
            textPrimary: "#c0caf5",
            textSecondary: "#a9b1d6",
            textMuted: "#565f89",
            accentPrimary: "#7aa2f7",
            accentCyan: "#7dcfff",
            accentGreen: "#9ece6a",
            accentOrange: "#ff9e64",
            accentRed: "#f7768e"
        },
        {
            name: "Storm",
            family: "Tokyo Night",
            bgBase: "#24283b",
            bgSurface: "#292e42",
            bgHover: "#272c3f",
            bgSelected: "#2e3c64",
            bgBorder: "#3b4261",
            textPrimary: "#c0caf5",
            textSecondary: "#a9b1d6",
            textMuted: "#565f89",
            accentPrimary: "#7aa2f7",
            accentCyan: "#7dcfff",
            accentGreen: "#9ece6a",
            accentOrange: "#ff9e64",
            accentRed: "#f7768e"
        },
        {
            name: "Moon",
            family: "Tokyo Night",
            bgBase: "#222436",
            bgSurface: "#2f334d",
            bgHover: "#2a2e48",
            bgSelected: "#2d3f76",
            bgBorder: "#3b4261",
            textPrimary: "#c8d3f5",
            textSecondary: "#828bb8",
            textMuted: "#636da6",
            accentPrimary: "#82aaff",
            accentCyan: "#86e1fc",
            accentGreen: "#c3e88d",
            accentOrange: "#ff966c",
            accentRed: "#ff757f"
        },
        {
            name: "Light",
            family: "Tokyo Night",
            bgBase: "#e1e2e7",
            bgSurface: "#d0d5e3",
            bgHover: "#c4c8da",
            bgSelected: "#b6bfe2",
            bgBorder: "#b4b5b9",
            textPrimary: "#3760bf",
            textSecondary: "#6172b0",
            textMuted: "#848cb5",
            accentPrimary: "#2e7de9",
            accentCyan: "#007197",
            accentGreen: "#587539",
            accentOrange: "#b15c00",
            accentRed: "#f52a65"
        },
        {
            name: "Mocha",
            family: "Catppuccin",
            bgBase: "#181825",
            bgSurface: "#1e1e2e",
            bgHover: "#272839",
            bgSelected: "#45475a",
            bgBorder: "#585b70",
            textPrimary: "#cdd6f4",
            textSecondary: "#bac2de",
            textMuted: "#a6adc8",
            accentPrimary: "#cba6f7",
            accentCyan: "#74c7ec",
            accentGreen: "#a6e3a1",
            accentOrange: "#fab387",
            accentRed: "#f38ba8"
        },
        {
            name: "Macchiato",
            family: "Catppuccin",
            bgBase: "#1e2030",
            bgSurface: "#24273a",
            bgHover: "#2d3145",
            bgSelected: "#494d64",
            bgBorder: "#5b6078",
            textPrimary: "#cad3f5",
            textSecondary: "#b8c0e0",
            textMuted: "#a5adcb",
            accentPrimary: "#c6a0f6",
            accentCyan: "#7dc4e4",
            accentGreen: "#a6da95",
            accentOrange: "#f5a97f",
            accentRed: "#ed8796"
        },
        {
            name: "Frappe",
            family: "Catppuccin",
            bgBase: "#292c3c",
            bgSurface: "#303446",
            bgHover: "#3b3f52",
            bgSelected: "#494e63",
            bgBorder: "#232634",
            textPrimary: "#c6d0f5",
            textSecondary: "#b5bfe2",
            textMuted: "#a5adce",
            accentPrimary: "#b790d2",
            accentCyan: "#85c1dc",
            accentGreen: "#a6d189",
            accentOrange: "#ef9f76",
            accentRed: "#e78284"
        },
        {
            name: "Latte",
            family: "Catppuccin",
            bgBase: "#eff1f5",
            bgSurface: "#ccd0da",
            bgHover: "#dce0e8",
            bgSelected: "#bcc0cc",
            bgBorder: "#acb0be",
            textPrimary: "#4c4f69",
            textSecondary: "#5c5f77",
            textMuted: "#6c6f85",
            accentPrimary: "#8839ef",
            accentCyan: "#209fb5",
            accentGreen: "#40a02b",
            accentOrange: "#fe640b",
            accentRed: "#d20f39"
        },
        {
            name: "Dark",
            family: "Zen",
            bgBase: "#191B22",
            bgSurface: "#282A33",
            bgHover: "#2E3039",
            bgSelected: "#363842",
            bgBorder: "#3E4050",
            textPrimary: "#D4D5DB",
            textSecondary: "#9B9CA6",
            textMuted: "#5C5D6B",
            accentPrimary: "#5B9EF4",
            accentCyan: "#65C3D8",
            accentGreen: "#7EC87E",
            accentOrange: "#E0A060",
            accentRed: "#E05858"
        },
        {
            name: "Light",
            family: "Zen",
            bgBase: "#EAEBEF",
            bgSurface: "#DBDCE2",
            bgHover: "#D2D3DA",
            bgSelected: "#C5C6D0",
            bgBorder: "#B8B9C2",
            textPrimary: "#282A33",
            textSecondary: "#505260",
            textMuted: "#7E8090",
            accentPrimary: "#2870D8",
            accentCyan: "#0E88A0",
            accentGreen: "#3A7840",
            accentOrange: "#B87020",
            accentRed: "#D42040"
        },
        {
            name: "Dark",
            family: "Arc",
            bgBase: "#1C1B2E",
            bgSurface: "#282740",
            bgHover: "#232238",
            bgSelected: "#363454",
            bgBorder: "#413F60",
            textPrimary: "#E2DDEF",
            textSecondary: "#AEA8C4",
            textMuted: "#6E6890",
            accentPrimary: "#9580FF",
            accentCyan: "#80D8FF",
            accentGreen: "#6FDDA8",
            accentOrange: "#FFB066",
            accentRed: "#FF6E7A"
        },
        {
            name: "Light",
            family: "Arc",
            bgBase: "#F4F0F8",
            bgSurface: "#E8E2F0",
            bgHover: "#DDD6EA",
            bgSelected: "#D0C8E0",
            bgBorder: "#C5BCCF",
            textPrimary: "#2A2440",
            textSecondary: "#504868",
            textMuted: "#8078A0",
            accentPrimary: "#6E50D0",
            accentCyan: "#1090C0",
            accentGreen: "#389060",
            accentOrange: "#D07020",
            accentRed: "#D02050"
        },
        {
            name: "Arc",
            family: "Beared",
            bgBase: "#1c2433",
            bgSurface: "#181f2c",
            bgHover: "#242f42",
            bgSelected: "#283449",
            bgBorder: "#11161f",
            textPrimary: "#d0d7e4",
            textSecondary: "#afbbd2",
            textMuted: "#4a5e84",
            accentPrimary: "#69C3FF",
            accentCyan: "#22ECDB",
            accentGreen: "#3CEC85",
            accentOrange: "#FF955C",
            accentRed: "#E35535"
        },
        {
            name: "Surprising Eggplant",
            family: "Beared",
            bgBase: "#1d1426",
            bgSurface: "#17101f",
            bgHover: "#331c31",
            bgSelected: "#3e2036",
            bgBorder: "#0e0912",
            textPrimary: "#d0c1de",
            textSecondary: "#b6a0cc",
            textMuted: "#5d4179",
            accentPrimary: "#00B3BD",
            accentCyan: "#d24e4e",
            accentGreen: "#a9dc76",
            accentOrange: "#FF955C",
            accentRed: "#C13838"
        },
        {
            name: "Oceanic",
            family: "Beared",
            bgBase: "#1a2b34",
            bgSurface: "#16252d",
            bgHover: "#233b47",
            bgSelected: "#284350",
            bgBorder: "#101a20",
            textPrimary: "#cddde6",
            textSecondary: "#acc6d4",
            textMuted: "#467188",
            accentPrimary: "#5fb2df",
            accentCyan: "#59c6c8",
            accentGreen: "#97c892",
            accentOrange: "#DC8255",
            accentRed: "#B4552D"
        },
        {
            name: "Solarized Dark",
            family: "Beared",
            bgBase: "#132c34",
            bgSurface: "#10252c",
            bgHover: "#193a45",
            bgSelected: "#1c424d",
            bgBorder: "#0b191e",
            textPrimary: "#c3e0e9",
            textSecondary: "#9eccdb",
            textMuted: "#367b90",
            accentPrimary: "#4db0f7",
            accentCyan: "#26bbae",
            accentGreen: "#a5b82e",
            accentOrange: "#e8913b",
            accentRed: "#f45645"
        },
        {
            name: "Coffee",
            family: "Beared",
            bgBase: "#292423",
            bgSurface: "#231f1e",
            bgHover: "#3e3331",
            bgSelected: "#493b37",
            bgBorder: "#181615",
            textPrimary: "#ceb5b0",
            textSecondary: "#beaba7",
            textMuted: "#564642",
            accentPrimary: "#6EDDD6",
            accentCyan: "#3ceaa8",
            accentGreen: "#9DCC57",
            accentOrange: "#ffa777",
            accentRed: "#f24343"
        },
        {
            name: "Monokai Stone",
            family: "Beared",
            bgBase: "#2A2D33",
            bgSurface: "#25282d",
            bgHover: "#353840",
            bgSelected: "#3a3d46",
            bgBorder: "#1c1e22",
            textPrimary: "#dee0e4",
            textSecondary: "#c3c6cc",
            textMuted: "#656b78",
            accentPrimary: "#78dce8",
            accentCyan: "#78e8c6",
            accentGreen: "#a9dc76",
            accentOrange: "#fc9867",
            accentRed: "#fc6a67"
        },
        {
            name: "Vivid Black",
            family: "Beared",
            bgBase: "#141417",
            bgSurface: "#0f0f11",
            bgHover: "#1f1f23",
            bgSelected: "#242429",
            bgBorder: "#060607",
            textPrimary: "#c5c5cb",
            textSecondary: "#aaaab3",
            textMuted: "#50505a",
            accentPrimary: "#28A9FF",
            accentCyan: "#14E5D4",
            accentGreen: "#42DD76",
            accentOrange: "#FF7135",
            accentRed: "#D62C2C"
        },
        {
            name: "Black'n'White",
            family: "HyprArt",
            bgBase: "#c90a0a0a",
            bgSurface: "#c90a0a0a",
            bgHover: "#d12b2b2b",
            bgBorder: "#ffffff",
            textPrimary: "#ffffff",
            textSecondary: "#d8d8d8",
            textMuted: "#4e4e4e",
            accentPrimary: "#ffffff"
        },
        {
            name: "Red'n'Black",
            family: "HyprArt",
            bgBase: "#c90a0a0a",
            bgSurface: "#c90a0a0a",
            bgHover: "#d12b2b2b",
            bgBorder: "#f62b5a",
            textPrimary: "#d8d8d8",
            textSecondary: "#f62b5a",
            textMuted: "#4e4e4e",
            accentPrimary: "#f62b5a"
        }
    ]

    readonly property var active: themes[currentTheme]

    readonly property string themeName: active.name
    readonly property string themeFamily: active.family

    readonly property color bgBase: active.bgBase
    readonly property color bgSurface: active.bgSurface
    readonly property color bgHover: active.bgHover
    readonly property color bgSelected: active.bgSelected
    readonly property color bgBorder: active.bgBorder

    readonly property color textPrimary: active.textPrimary
    readonly property color textSecondary: active.textSecondary
    readonly property color textMuted: active.textMuted

    readonly property color accentPrimary: active.accentPrimary
    readonly property color accentCyan: active.accentCyan
    readonly property color accentGreen: active.accentGreen
    readonly property color accentOrange: active.accentOrange
    readonly property color accentRed: active.accentRed

    function setTheme(index) {
        if (index >= 0 && index < themes.length)
            currentTheme = index
    }

    function nextTheme() {
        currentTheme = (currentTheme + 1) % themes.length
    }

    function previousTheme() {
        currentTheme = (currentTheme - 1 + themes.length) % themes.length
    }

    function toggleDarkLight() {
        // Tokyo Night
        if (currentTheme >= 0 && currentTheme <= 3) {
            currentTheme = currentTheme === 3 ? 0 : 3
            return
        }

        // Catppuccin
        if (currentTheme >= 4 && currentTheme <= 7) {
            currentTheme = currentTheme === 7 ? 4 : 7
            return
        }

        // Zen
        if (currentTheme >= 8 && currentTheme <= 9) {
            currentTheme = currentTheme === 9 ? 8 : 9
            return
        }

        // Arc
        if (currentTheme >= 10 && currentTheme <= 11) {
            currentTheme = currentTheme === 11 ? 10 : 11
            return
        }

        // Beared themes have no light equivalent.
        nextTheme()
    }
}