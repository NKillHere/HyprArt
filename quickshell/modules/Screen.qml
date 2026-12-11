import QtQuick
import QtQuick.Layouts
import Quickshell

// Will need testing on multiple aspect ratios (4:3, 3:2, 1:1, 16:9, 21:9 and the clusterfuck that is the other ultrawide aspect ratios)
Singleton{
    // Height
    function hScale(screen){ 
        return screen ? (screen.height / 1080) : 1.0;
    }
    function height(screen, base = 32){
        return Math.round(base * hScale(screen))
    }
    // Width
    function wScale(screen){
        return screen ? (screen.width / 1920) : 1.0;
    }
    function width(screen, base = 256){
        return Math.round(base * wScale(screen))
    }
}