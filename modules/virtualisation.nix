{
  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
  
  ## add user as member
  users.extraGroups.vboxusers.members = [
	"lococo"
  ];
}
