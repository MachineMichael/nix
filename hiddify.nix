{ pkgs, ... }: let
	pname = "hiddify";
	version = "4.1.1";

	src = pkgs.fetchurl {
		url = "https://github.com/hiddify/hiddify-app/releases/download/v4.1.1/Hiddify-Linux-x64-AppImage.AppImage";
		hash = "sha256:eb2bb6c08971b98e2d0a01fc5b647e29ba17b1661149cc9f97eda0e77bf5bdc3";
	};
  	appimageContents = pkgs.appimageTools.extract {inherit pname version src;};
in pkgs.appimageTools.wrapType2 {
		inherit pname version src;
		pkgs = pkgs;
		extraInstallCommands = ''
			install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
        		substituteInPlace $out/share/applications/${pname}.desktop \
          		--replace 'Exec=AppRun' 'Exec=${pname}'
        		cp -r ${appimageContents}/usr/share/icons $out/share

        		# unless linked, the binary is placed in $out/bin/cursor-someVersion
        		# ln -s $out/bin/${pname}-${version} $out/bin/${pname}
		'';

		extraBwrapArgs = [
			"--bind-try /etc/nixos/ /etc/nixos/"
		];

		# vscode likes to kill the parent so that the
      		# gui application isn't attached to the terminal session
      		dieWithParent = false;

      		extraPkgs = pkgs: with pkgs; [
        		unzip
        		autoPatchelfHook
        		asar
        		# override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
        		(buildPackages.wrapGAppsHook.override {inherit (buildPackages) makeWrapper;})
      		];
}
