{ stdenvNoCC, src }:
# Installs the complete Fluent KDE theme: every colour variant in the
# normal/round/solid flavours (Plasma theme, look-and-feel, Aurorae, colour
# schemes, Kvantum, plasmoids, layout templates), plus SDDM theme and wallpapers.
stdenvNoCC.mkDerivation {
  pname = "fluent-kde";
  version = "git";
  inherit src;
  dontBuild = true;
  installPhase = ''
    runHook preInstall
    export HOME=$TMPDIR/home
    mkdir -p $HOME $out/share
    cp -r --no-preserve=mode $src $TMPDIR/src && chmod -R u+w $TMPDIR/src && cd $TMPDIR/src
    # install.sh writes into $HOME/.local/share and $HOME/.config/Kvantum
    for flags in "" "--round" "--solid" "--round --solid"; do
      bash ./install.sh $flags -t all
    done
    cp -r $HOME/.local/share/. $out/share/
    mkdir -p $out/share/Kvantum
    cp -r $HOME/.config/Kvantum/. $out/share/Kvantum/
    mkdir -p $out/share/sddm/themes
    cp -r sddm/* $out/share/sddm/themes/
    runHook postInstall
  '';
}
