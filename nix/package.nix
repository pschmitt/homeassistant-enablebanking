{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/enablebanking/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "enablebanking";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: Enable Banking";
    homepage = "https://github.com/pschmitt/homeassistant-enablebanking";
    changelog = "https://github.com/pschmitt/homeassistant-enablebanking/releases";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
}
