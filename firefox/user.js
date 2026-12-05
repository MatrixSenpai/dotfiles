// Phil's Firefox prefs (Glitch, 2026-12-05). Applied on every launch; edit here, then re-run install.sh.
// Source: merged from matrixLin (snap) + Windows (mjp82) profiles, plus declutter. Remove a line to stop forcing that setting.

// --- Session: always restore the last session, no "can't restore your session" page
user_pref("browser.startup.page", 3);
user_pref("browser.sessionstore.resume_from_crash", true);
user_pref("browser.sessionstore.max_resumed_crashes", 100);

// --- No welcome / what's-new / default-browser / reset nags
user_pref("browser.aboutwelcome.enabled", false);
user_pref("browser.startup.homepage_override.mstone", "ignore");
user_pref("startup.homepage_override_nimbus_disable_wnp", true);
user_pref("startup.homepage_welcome_url", "");
user_pref("startup.homepage_welcome_url.additional", "");
user_pref("browser.shell.checkDefaultBrowser", false);
user_pref("browser.disableResetPrompt", true);
user_pref("browser.startup.windowsLaunchOnLogin.disableLaunchOnLoginPrompt", true); // Windows only, harmless elsewhere

// --- New tab: no shortcuts, stories, sponsored stuff or weather (recent activity kept; flip highlights to false for a fully blank page)
user_pref("browser.newtabpage.activity-stream.feeds.topsites", false);
user_pref("browser.newtabpage.activity-stream.feeds.section.topstories", false);
user_pref("browser.newtabpage.activity-stream.feeds.section.highlights", true);
user_pref("browser.newtabpage.activity-stream.showSponsored", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredCheckboxes", false);
user_pref("browser.newtabpage.activity-stream.showWeather", false);
user_pref("extensions.pocket.enabled", false);

// --- No recommendation popups or sponsored URL-bar suggestions
user_pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons", false);
user_pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features", false);
user_pref("browser.urlbar.suggest.quicksuggest.sponsored", false);
user_pref("browser.urlbar.suggest.quicksuggest.nonsponsored", false);

// --- No AI chatbot sidebar / link previews
user_pref("browser.ml.chat.enabled", false);
user_pref("browser.ml.linkPreview.enabled", false);

// --- Telemetry and studies off
user_pref("datareporting.healthreport.uploadEnabled", false);
user_pref("datareporting.policy.dataSubmissionEnabled", false);
user_pref("toolkit.telemetry.enabled", false);
user_pref("app.shield.optoutstudies.enabled", false);
user_pref("app.normandy.enabled", false);

// --- Passwords/autofill handled by Bitwarden
user_pref("signon.rememberSignons", false);
user_pref("extensions.formautofill.addresses.enabled", false);
user_pref("extensions.formautofill.creditCards.enabled", false);

// --- Your other current settings
user_pref("media.videocontrols.picture-in-picture.video-toggle.enabled", false); // no PiP button on videos
user_pref("privacy.clearOnShutdown_v2.formdata", true);
user_pref("browser.theme.toolbar-theme", 0); // dark toolbar
user_pref("sidebar.revamp", true);          // new sidebar
user_pref("sidebar.visibility", "hide-on-close"); // as on Windows
