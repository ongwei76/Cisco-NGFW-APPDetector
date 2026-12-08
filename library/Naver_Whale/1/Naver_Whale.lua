-- Auto-generated Cisco Secure Firewall custom application detector.
-- App: Naver_Whale
-- Source process: whale.exe
-- Samples: 106
-- Generated: 2026-12-08T14:22:20+00:00
-- Generator: ngfw-appdetector v1.2.0

require "DetectorCommon"

local DC = DetectorCommon

DetectorPackageInfo = {
    name = "Naver_Whale",
    proto = DC.ipproto.tcp,
    client = {
        init = "DetectorInit",
        clean = "DetectorClean",
        minimum_matches = 1
    }
}

gHostPatternList = {
    "whale-store.pstatic.net",
    "icon.whale.naver.com",
    "store.whale.naver.com",
    "update2.whale.naver.com",
    "shared-whale.pstatic.net",
    "service.whale.naver.com",
    "theme-whale.pstatic.net",
    "whale.naver.com",
}

function DetectorInit(detectorInstance)
    gDetector = detectorInstance
    gAppId = gDetector:open_createApp("Naver_Whale")

    if gDetector.addSSLCertPattern then
        for _, host in ipairs(gHostPatternList) do
            gDetector:addSSLCertPattern(0, gAppId, host)
        end
    end

    if gDetector.addSSLCnamePattern then
        for _, host in ipairs(gHostPatternList) do
            gDetector:addSSLCnamePattern(0, gAppId, host)
        end
    end

    if gDetector.addAppUrl then
        for _, host in ipairs(gHostPatternList) do
            gDetector:addAppUrl(0, 0, 0, gAppId, 0, host, "/", "http:", "", gAppId)
        end
    end

    return gDetector
end

function DetectorClean()
end
