-- Auto-generated Cisco Secure Firewall custom application detector.
-- App: Elevenst
-- Source process: Android com.elevenst
-- Samples: 100
-- Generated: 2026-12-08T09:59:53+00:00
-- Generator: ngfw-appdetector v1.2.0

require "DetectorCommon"

local DC = DetectorCommon

DetectorPackageInfo = {
    name = "Elevenst",
    proto = DC.ipproto.tcp,
    client = {
        init = "DetectorInit",
        clean = "DetectorClean",
        minimum_matches = 1
    }
}

gHostPatternList = {
    "c.m.011st.com",
    "cdn.011st.com",
    "apis.11st.co.kr",
    "m.11st.co.kr",
    "cdn-promo.11st.co.kr",
    "static.011st.com",
    "assets.011st.com",
    "action.adoffice.11st.co.kr",
    "promo.11st.co.kr",
    "s.011st.com",
    "plan.11st.co.kr",
    "i.011st.com",
    "011st.com",
    "11st.co.kr",
}

function DetectorInit(detectorInstance)
    gDetector = detectorInstance
    gAppId = gDetector:open_createApp("Elevenst")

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
