// ============================================================
// oldskool.oldskoolconfigclient: actually its only used for DM mutator configuration, but I'm too lazy to rename it.
// First menu code ever written by me.  Not very clean nor optimized, but I really don't feel like fixing it up...
// ============================================================

class OldskoolConfigClient expands UMenuPageWindow;

var UWindowCheckBox item0,
      item1,
      item2,
      item3,
      item4,
      item5,
      item6,
      item7,
      item8,
      item9,
      item10,
    //  item11,
      item13,
      item14,
      item15,
      item16,
      item17,
      item18,
      item21,
      item22,
      item23;
var UWindowComboControl ShieldCombo, redeemcombo, arenacombo, quadshotcombo;
var localized string ConfigDefaultDP;
var localized string ConfigEnforcerToAutomag;
var localized string ConfigUnrealBioRifle;
var localized string ConfigShockRifleToASMD;
var localized string ConfigPulseGunToStinger;
var localized string ConfigRipperToRazorjack;
var localized string ConfigUnrealMinigun;
var localized string ConfigUnrealFlakCannon;
var localized string ConfigRocketLauncherToEightball;
var localized string ConfigUnrealSniperRifle;
var localized string ConfigChainsawToDPP;
/*var localized string ConfigInstagibASMD4;*/
var localized string ConfigRedeemerTo;
var localized string ConfigRedeemerToHelp;
var localized string ConfigRedeemerKeep;
var localized string ConfigRedeemerToASMDWithAmp;
var localized string ConfigRedeemerToSMP;
var localized string ConfigUnrealJumpBoots;
var localized string ConfigUDamageToEnergyAmp;
var localized string ConfigThighPadsToKevlarSuit;
var localized string ConfigUnrealSuperHealth;
var localized string ConfigBodyArmorToAssaultVest;
var localized string ConfigHealthVialToBandages;
/*var localized string ConfigUnrealShieldBelt;
var localized string ConfigShieldToPowerShield;*/
var localized string ConfigShieldBeltTo;
var localized string ConfigShieldBeltToHelp;
var localized string ConfigShieldBeltKeep;
var localized string ConfigShieldBeltToOldSB;
var localized string ConfigShieldBeltToPowerShield;
var localized string ConfigUnrealHealthPack;
var localized string ConfigFullInvisibility;
var localized string ConfigStartWithAutomag;
var localized string ConfigWeaponToQuadshot;
var localized string ConfigWeaponToQuadshotHelp;
var localized string ConfigNothingToQuadshot;
var localized string ConfigHammerToQuadshot;
var localized string ConfigEnforcerToQuadshot;
var localized string ConfigPulseGunToQuadshot;
var localized string ConfigShockRifleToQuadshot;
var localized string ConfigRocketLauncherToQuadshot;
var localized string ConfigFlakCannonToQuadshot;
var localized string ConfigRipperToQuadshot;
var localized string ConfigBioRifleToQuadshot;
var localized string ConfigSniperRifleToQuadshot;
var localized string ConfigMinigunToQuadshot;
var localized string ConfigRedeemerToQuadshot;
var localized string ConfigArena;
var localized string ConfigArenaHelp;
var localized string ConfigArenaNoArena;
var localized string ConfigArenaDispersionPistol;
var localized string ConfigArenaAutomag;
var localized string ConfigArenaStinger;
var localized string ConfigArenaASMD;
var localized string ConfigArenaEightball;
var localized string ConfigArenaFlakCannon;
var localized string ConfigArenaRazorjack;
var localized string ConfigArenaGESBioRifle;
var localized string ConfigArenaSniperRifle;
var localized string ConfigArenaMinigun;
var localized string ConfigArenaQuadshot;
var localized string ConfigArenaSMP;
var localized string ConfigSemiSecretMessage;
var localized string ConfigSemiSecretMessageContent;

function Created()
{
  Super.Created();
  item0 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 10, 210, 1));
  item0.SetText(ConfigDefaultDP);
  item0.SetFont(F_Normal);
  item0.Align = TA_Left;
  item0.bChecked = class'Oldskool.oldskool'.default.bPistol;

  item1 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 25, 210, 1));
  item1.SetText(ConfigEnforcerToAutomag);
  item1.SetFont(F_Normal);
  item1.Align = TA_Left;
  item1.bChecked = class'Oldskool.oldskool'.default.bMag;

  item2 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 40, 210, 1));
  item2.SetText(ConfigUnrealBioRifle);
  item2.SetFont(F_Normal);
  item2.Align = TA_Left;
  item2.bChecked = class'Oldskool.oldskool'.default.bBioRifle;

  item3 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 70, 210, 1));
  item3.SetText(ConfigShockRifleToASMD);
  item3.SetFont(F_Normal);
  item3.Align = TA_Left;
  item3.bChecked = class'Oldskool.oldskool'.default.bASMD;

  item4 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 85, 210, 1));
  item4.SetText(ConfigPulseGunToStinger);
  item4.SetFont(F_Normal);
  item4.Align = TA_Left;
  item4.bChecked = class'Oldskool.oldskool'.default.bStingy;

  item5 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10,100, 210, 1));
  item5.SetText(ConfigRipperToRazorjack);
  item5.SetFont(F_Normal);
  item5.Align = TA_Left;
  item5.bChecked = class'Oldskool.oldskool'.default.bRazor;

  item6 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10,115, 210, 1));
  item6.SetText(ConfigUnrealMinigun);
  item6.SetFont(F_Normal);
  item6.Align = TA_Left;
  item6.bChecked = class'Oldskool.oldskool'.default.bmini;

  item7 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 130, 210, 1));
  item7.SetText(ConfigUnrealFlakCannon);
  item7.SetFont(F_Normal);
  item7.Align = TA_Left;
  item7.bChecked = class'Oldskool.oldskool'.default.bFlak;

  item8 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 145, 210, 1));
  item8.SetText(ConfigRocketLauncherToEightball);
  item8.SetFont(F_Normal);
  item8.Align = TA_Left;
  item8.bChecked = class'Oldskool.oldskool'.default.bEball;

  item9 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 160, 210, 1));
  item9.SetText(ConfigUnrealSniperRifle);
  item9.SetFont(F_Normal);
  item9.Align = TA_Left;
  item9.bChecked = class'Oldskool.oldskool'.default.bRifle;

  item10 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 175, 210, 1));
  item10.SetText(ConfigChainsawToDPP);
  item10.SetFont(F_Normal);
  item10.Align = TA_Left;
  item10.bChecked = class'Oldskool.oldskool'.default.bPower;
  /*
  item11 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 175, 210, 1));
  item11.SetText(ConfigInstagibASMD4);
  item11.SetFont(F_Normal);
  item11.Align = TA_Left;
  item11.bChecked = class'Oldskool.oldskool'.default.bSuperASMD;
    */
  redeemcombo = UWindowcombocontrol(CreateControl(class'UWindowcombocontrol', 10, 190, 210, 1));
  redeemcombo.SetText(ConfigRedeemerTo);
  redeemcombo.SetHelpText(ConfigRedeemerToHelp);
  redeemCombo.SetButtons(False);
  redeemcombo.seteditable(False);
  redeemcombo.SetFont(F_Normal);
  redeemcombo.Align = TA_Left;
  redeemcombo.additem(ConfigRedeemerKeep);
  redeemcombo.additem(ConfigRedeemerToASMDWithAmp);
  redeemcombo.additem(ConfigRedeemerToSMP);
  redeemCombo.SetSelectedIndex(class'Oldskool.oldskool'.default.redeemmode);

  item13 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 205, 210, 1));
  item13.SetText(ConfigUnrealJumpBoots);
  item13.SetFont(F_Normal);
  item13.Align = TA_Left;
  item13.bChecked = class'Oldskool.oldskool'.default.bJump;

item14 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 220, 210, 1));
  item14.SetText(ConfigUDamageToEnergyAmp);
  item14.SetFont(F_Normal);
  item14.Align = TA_Left;
  item14.bChecked = class'Oldskool.oldskool'.default.bdamage;

item15 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 235, 210, 1));
  item15.SetText(ConfigThighPadsToKevlarSuit);
  item15.SetFont(F_Normal);
  item15.Align = TA_Left;
  item15.bChecked = class'Oldskool.oldskool'.default.bpad;

item16 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 250, 210, 1));
  item16.SetText(ConfigUnrealSuperHealth);
  item16.SetFont(F_Normal);
  item16.Align = TA_Left;
  item16.bChecked = class'Oldskool.oldskool'.default.bmegahealth;

item17 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 265, 210, 1));
  item17.SetText(ConfigBodyArmorToAssaultVest);
  item17.SetFont(F_Normal);
  item17.Align = TA_Left;
  item17.bChecked = class'Oldskool.oldskool'.default.barmor;

item18 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 280, 210, 1));
  item18.SetText(ConfigHealthVialToBandages);
  item18.SetFont(F_Normal);
  item18.Align = TA_Left;
  item18.bChecked = class'Oldskool.oldskool'.default.bbandaid;

/* old checkbox was here....
item19 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10,310, 210, 1));
  item19.SetText(ConfigUnrealShieldBelt);
  item19.SetFont(F_Normal);
  item19.Align = TA_Left;
  item19.bChecked = class'Oldskool.oldskool'.default.bshield;

item20 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10,325, 210, 1));
  item20.SetText(ConfigShieldToPowerShield);
  item20.SetFont(F_Normal);
  item20.Align = TA_Left;
  item20.bChecked = class'Oldskool.oldskool'.default.bpshield;  */

  ShieldCombo = UWindowComboControl(CreateControl(class'UWindowComboControl', 10, 295, 210, 1));
  ShieldCombo.SetButtons(False);
  ShieldCombo.SetText(ConfigShieldBeltTo);
  ShieldCombo.SetHelpText(ConfigShieldBeltToHelp);
  ShieldCombo.SetFont(F_Normal);
  ShieldCombo.SetEditable(False);
  ShieldCombo.Align = TA_Left;
  ShieldCombo.AddItem(ConfigShieldBeltKeep);
  ShieldCombo.AddItem(ConfigShieldBeltToOldSB);
  ShieldCombo.AddItem(ConfigShieldBeltToPowerShield);
  ShieldCombo.SetSelectedIndex(class'Oldskool.oldskool'.default.shieldmode);

item21 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10,310, 210, 1));
  item21.SetText(ConfigUnrealHealthPack);
  item21.SetFont(F_Normal);
  item21.Align = TA_Left;
  item21.bChecked = class'Oldskool.oldskool'.default.bmed;

item22 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 325, 210, 1));
  item22.SetText(ConfigFullInvisibility);
  item22.SetFont(F_Normal);
  item22.Align = TA_Left;
  item22.bChecked = class'Oldskool.oldskool'.default.binvis;

item23 = UWindowCheckBox(CreateControl(class'UWindowCheckBox', 10, 55, 210, 1));
  item23.SetText(ConfigStartWithAutomag);
  item23.SetFont(F_Normal);
  item23.Align = TA_Left;
  item23.bChecked = class'Oldskool.oldskool'.default.bdefauto;

quadshotcombo = UWindowcombocontrol(CreateControl(class'UWindowcombocontrol', 10, 340, 210, 1));
  quadshotcombo.SetText(ConfigWeaponToQuadshot);
  quadshotcombo.SetHelpText(ConfigWeaponToQuadshotHelp);
  quadshotcombo.seteditable(False);
  quadshotcombo.SetFont(F_Normal);
  quadshotcombo.Align = TA_Left;
  quadshotcombo.additem(ConfigNothingToQuadshot);
  quadshotcombo.additem(ConfigHammerToQuadshot);
  quadshotcombo.additem(ConfigEnforcerToQuadshot);
  quadshotcombo.additem(ConfigPulseGunToQuadshot);
  quadshotcombo.additem(ConfigShockRifleToQuadshot);
  quadshotcombo.additem(ConfigRocketLauncherToQuadshot);
  quadshotcombo.additem(ConfigFlakCannonToQuadshot);
  quadshotcombo.additem(ConfigRipperToQuadshot);
  quadshotcombo.additem(ConfigBioRifleToQuadshot);
  quadshotcombo.additem(ConfigSniperRifleToQuadshot);
  quadshotcombo.additem(ConfigMinigunToQuadshot);
  quadshotcombo.additem(ConfigRedeemerToQuadshot);
  quadshotCombo.SetSelectedIndex(class'Oldskool.oldskool'.default.quadmode);

  arenacombo = UWindowcombocontrol(CreateControl(class'UWindowcombocontrol', 10, 355, 210, 1));
  arenacombo.SetText(ConfigArena);
  arenacombo.SetHelpText(ConfigArenaHelp);
  arenacombo.seteditable(False);
  arenacombo.SetFont(F_Normal);
  arenacombo.Align = TA_Left;
  arenacombo.additem(ConfigArenaNoArena);
  arenacombo.additem(ConfigArenaDispersionPistol);
  arenacombo.additem(ConfigArenaAutomag);
  arenacombo.additem(ConfigArenaStinger);
  arenacombo.additem(ConfigArenaASMD);
  arenacombo.additem(ConfigArenaEightball);
  arenacombo.additem(ConfigArenaFlakCannon);
  arenacombo.additem(ConfigArenaRazorjack);
  arenacombo.additem(ConfigArenaGESBioRifle);
  arenacombo.additem(ConfigArenaSniperRifle);
  arenacombo.additem(ConfigArenaMinigun);
  arenacombo.additem(ConfigArenaQuadshot);
  arenacombo.additem(ConfigArenaSMP);
  arenaCombo.SetSelectedIndex(class'Oldskool.oldskool'.default.arenamode);
    DesiredWidth = 220;
  DesiredHeight = 380;
}
function RightClickTab()     // :D
{
MessageBox(ConfigSemiSecretMessage, ConfigSemiSecretMessageContent, MB_OK, MR_OK, MR_OK);    //hey!!!!! don't look at this!!!
}
function Notify(UWindowDialogControl C, byte E)
{
  Super.Notify(C, E);
  switch(E) {
    case DE_Change:
    switch(C) {
      case item0:
        
        class'Oldskool.oldskool'.default.bPistol = item0.bChecked;
        class'Oldskool.oldskool'.static.StaticSaveConfig();

        break;
      case item1:
                
        class'Oldskool.oldskool'.default.bMag = item1.bChecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
       class'olroot.oldskoolweaponprioritylistbox'.default.bnewmag = !item1.bChecked;      //for weapon priorities
       class'olroot.oldskoolweaponprioritylistbox'.static.StaticSaveConfig();

        break;
      case item2:
        
        class'Oldskool.oldskool'.default.bBioRifle = item2.bChecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
      case item3:
        
        class'Oldskool.oldskool'.default.bASMD = item3.bChecked;

        class'Oldskool.oldskool'.static.StaticSaveConfig();

        break;
      case item4:
        
        class'Oldskool.oldskool'.default.bStingy = item4.bChecked;

        class'Oldskool.oldskool'.static.StaticSaveConfig();

        break;
      case item5:
        class'Oldskool.oldskool'.default.bRazor = item5.bChecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
      case item6:
        class'Oldskool.oldskool'.default.bmini = item6.bChecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;

      case item7:
        class'Oldskool.oldskool'.default.bFlak = item7.bChecked;
        class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
      case item8:
        class'Oldskool.oldskool'.default.bEball = item8.bChecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
      case item9:
        class'Oldskool.oldskool'.default.bRifle = item9.bChecked;
        class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
      case item10:
        class'Oldskool.oldskool'.default.bPower=item10.bchecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
  /*    case item11:
        class'Oldskool.oldskool'.default.bSuperASMD = item11.bChecked;
      class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;                                                   */
      case item13:
        class'Oldskool.oldskool'.default.bjump = item13.bChecked;
        class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    case item14:
        class'Oldskool.oldskool'.default.bdamage = item14.bChecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    case item15:
        class'Oldskool.oldskool'.default.bpad = item15.bChecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    case item16:
        class'Oldskool.oldskool'.default.bmegahealth = item16.bChecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    case item17:
        class'Oldskool.oldskool'.default.barmor = item17.bChecked;
        class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    case item18:
        class'Oldskool.oldskool'.default.bbandaid = item18.bChecked;
        class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
   /* case item19:

class'Oldskool.oldskool'.default.bshield = item19.bChecked;
    class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    case item20:
class'Oldskool.oldskool'.default.bpshield = item20.bChecked;
    class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;          */
    case item21:
        class'Oldskool.oldskool'.default.bmed = item21.bChecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
case item22:
        class'Oldskool.oldskool'.default.binvis = item22.bChecked;
       class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    case item23:
        class'Oldskool.oldskool'.default.bdefauto = item23.bChecked;
        class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    case ShieldCombo:
        class'Oldskool.oldskool'.default.shieldmode = shieldcombo.getselectedindex();
        class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    case redeemCombo:
        class'Oldskool.oldskool'.default.redeemmode = redeemcombo.getselectedindex();
        class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    case quadshotCombo:
        class'Oldskool.oldskool'.default.quadmode = quadshotcombo.getselectedindex();
        class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
     case ArenaCombo:
        class'Oldskool.oldskool'.default.arenamode = Arenacombo.getselectedindex();
        class'Oldskool.oldskool'.static.StaticSaveConfig();
        break;
    }
    break;
  }
}

defaultproperties
{
	ConfigDefaultDP="Make Default: Dispersion Pistol"
	ConfigEnforcerToAutomag="Enforcer to Automag"
	ConfigUnrealBioRifle="Use U1 BioRifle"
	ConfigShockRifleToASMD="Shock Rifle to ASMD"
	ConfigPulseGunToStinger="Pulse Gun to Stinger"
	ConfigRipperToRazorjack="Ripper to Razorjack"
	ConfigUnrealMinigun="Use U1 Minigun"
	ConfigUnrealFlakCannon="Use U1 Flak Cannon"
	ConfigRocketLauncherToEightball="Rocket Launcher to Eightball"
	ConfigUnrealSniperRifle="Use U1 Sniper Rifle"
	ConfigChainsawToDPP="Chainsaw to Disperion Power-up"
	/*ConfigInstagibASMD4="Super Shock Rifle to ASMD *4"*/
	ConfigRedeemerTo="Redeemer to:"
	ConfigRedeemerToHelp="Specifies what should replace the Redeemer."
	ConfigRedeemerKeep="Keep it"
	ConfigRedeemerToASMDWithAmp="ASMD with Amplifier"
	ConfigRedeemerToSMP="SMP"
	ConfigUnrealJumpBoots="Use U1 Jump Boots"
	ConfigUDamageToEnergyAmp="Damage Amp. to Energy Amp."
	ConfigThighPadsToKevlarSuit="Thigh Pads to Kevlar Suit"
	ConfigUnrealSuperHealth="Keg O' Health to Super Health"
	ConfigBodyArmorToAssaultVest="Body Armor to Assault Vest"
	ConfigHealthVialToBandages="Health Vials to Bandages"
	/*ConfigUnrealShieldBelt="Use U1 Shield Belt (100)"
	ConfigShieldToPowerShield="Shield Belt to Power Shield (200)"*/
	ConfigShieldBeltTo="Shield Belt to:"
	ConfigShieldBeltToHelp="Specifies what should replace the Shield Belt."
	ConfigShieldBeltKeep="Keep it (150)"
	ConfigShieldBeltToOldSB="U1 Shield Belt (100)"
	ConfigShieldBeltToPowerShield="Power Shield (200)"
	ConfigUnrealHealthPack="Use U1 Health Pack"
	ConfigFullInvisibility="Full Invisibility"
	ConfigStartWithAutomag="Start With Automag"
	ConfigWeaponToQuadshot="Weapon to Quadshot:"
	ConfigWeaponToQuadshotHelp="Specifies what weapon should become the Quadshot.  Note that the Unreal I equivalents will also change with this option..."
	ConfigNothingToQuadshot="Nothing"
	ConfigHammerToQuadshot="Impact Hammer"
	ConfigEnforcerToQuadshot="Enforcer"
	ConfigPulseGunToQuadshot="Pulse Gun"
	ConfigShockRifleToQuadshot="Shock Rifle"
	ConfigRocketLauncherToQuadshot="Rocket Launcher"
	ConfigFlakCannonToQuadshot="Flak Cannon"
	ConfigRipperToQuadshot="Ripper"
	ConfigBioRifleToQuadshot="Bio Rifle"
	ConfigSniperRifleToQuadshot="Sniper Rifle"
	ConfigMinigunToQuadshot="Minigun"
	ConfigRedeemerToQuadshot="Redeemer"
	ConfigArena="Arena:"
	ConfigArenaHelp="Select the weapon you wish to act as an arena.  Select No Arena for OldSkool to use all the above options."
	ConfigArenaNoArena="No Arena"
	ConfigArenaDispersionPistol="Dispersion Pistol"
	ConfigArenaAutomag="Automag"
	ConfigArenaStinger="Stinger"
	ConfigArenaASMD="ASMD"
	ConfigArenaEightball="Eightball"
	ConfigArenaFlakCannon="Flak Cannon"
	ConfigArenaRazorjack="Razorjack"
	ConfigArenaGESBioRifle="GES Bio Rifle"
	ConfigArenaSniperRifle="Sniper Rifle"
	ConfigArenaMinigun="Minigun"
	ConfigArenaQuadshot="QuadShot"
	ConfigArenaSMP="SMP"
	ConfigSemiSecretMessage="Semi-Secret Message"
	ConfigSemiSecretMessageContent="Close, but no cigar. Try again!"
}
