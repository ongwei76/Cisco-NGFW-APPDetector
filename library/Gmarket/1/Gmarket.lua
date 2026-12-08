-- Auto-generated Cisco Secure Firewall custom application detector.
-- App: Gmarket
-- Source process: Android com.ebay.kr.gmarket
-- Samples: 60
-- Generated: 2026-12-08T09:59:54+00:00
-- Generator: ngfw-appdetector v1.2.0

require "DetectorCommon"

local DC = DetectorCommon

DetectorPackageInfo = {
    name = "Gmarket",
    proto = DC.ipproto.tcp,
    client = {
        init = "DetectorInit",
        clean = "DetectorClean",
        minimum_matches = 1
    }
}

gHostPatternList = {
    "ats.gmarket.co.kr",
    "pics.gmarket.co.kr",
    "montelena-rcv.gmarket.co.kr",
    "stargate.gmarket.co.kr",
    "image.gmarket.co.kr",
    "gdimg.gmarket.co.kr",
    "utsgw.gmarket.co.kr",
    "ad-img.gmarket.com",
    "shutterman.gmarket.com",
    "event.gmarket.co.kr",
    "m.gmarket.co.kr",
    "pds.gmarket.co.kr",
    "trust.gmarket.co.kr",
    "spacegate.gmarket.co.kr",
    "h-ut.gmarket.co.kr",
    "gmarket.co.kr",
    "gmarket.com",
}

function DetectorInit(detectorInstance)
    gDetector = detectorInstance
    gAppId = gDetector:open_createApp("Gmarket")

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
