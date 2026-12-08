-- Auto-generated Cisco Secure Firewall custom application detector.
-- App: Woori_WON
-- Source process: Android com.wooribank.smart.npib
-- Samples: 81
-- Generated: 2026-12-08T09:59:59+00:00
-- Generator: ngfw-appdetector v1.2.0

require "DetectorCommon"

local DC = DetectorCommon

DetectorPackageInfo = {
    name = "Woori_WON",
    proto = DC.ipproto.tcp,
    client = {
        init = "DetectorInit",
        clean = "DetectorClean",
        minimum_matches = 1
    }
}

gHostPatternList = {
    "nwon.wooribank.com",
    "nimg.wooribank.com",
    "wcdplp.wooribank.com",
    "mapm.wooribank.com",
    "www.wooribank.com",
    "ipcs.wooribank.com",
    "satn.wooribank.com",
    "appsec.wooribank.com",
    "wooribank.com",
}

function DetectorInit(detectorInstance)
    gDetector = detectorInstance
    gAppId = gDetector:open_createApp("Woori_WON")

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
