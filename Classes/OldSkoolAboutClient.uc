// ============================================================
//oldskool.oldskoolaboutclient:  About this mod!
//The main oldskool package.
//Holds the mutators, singleplayer game, windows, Unreal I models and mappacks.
// ============================================================

class OldSkoolAboutClient expands UMenuPageWindow;
var localized string AboutLine1;
var localized string AboutLine2;
var localized string AboutLine3;
var localized string AboutLine4;
var localized string AboutLine5;
var localized string AboutLine6;
var localized string AboutLine7;
var localized string AboutLine8;
var localized string AboutLine9;
var localized string AboutLine10;
var localized string AboutLine11;
var localized string AboutLine12;
var localized string AboutLine13;
var localized string AboutLine14;
var localized string AboutLine15;
var localized string AboutLine16;
var localized string AboutLine17;
var localized string AboutLine18;
var localized string AboutLine19;
var localized string AboutLine20;
var localized string AboutLine21;
var localized string AboutLine22;
var localized string AboutLine23;
var localized string AboutLine24;
var localized string AboutLine25;
var localized string AboutLine25b;

//write text:
function WriteText(canvas C, string text, out float Y, optional string TestTEx){
  local float W, H;
  if (testtex=="")
    testtex=text;
  TextSize(C, TestTex, W, H);
  Y+=H;
  ClipText(C, (WinWidth - W)/2, Y, text, true);
}
function Paint(Canvas C, float X, float Y)
{
  Super.Paint(C,X,Y);
  //Set black:
  c.drawcolor.R=0;
  c.drawcolor.G=0;
  c.drawcolor.B=0;
  C.Font=root.fonts[F_Bold];
  Y=5;
  WriteText(C, AboutLine1, Y);
  Y+=8;
  WriteText(C, AboutLine2, Y);
  Y+=5;
  WriteText(C, AboutLine3, Y);
  Y+=5;
  C.Font=root.fonts[F_Normal];
  WriteText(C, AboutLine4, Y);
  y+=5;
  WriteText(C, AboutLine5, Y);
  WriteText(C, AboutLine6, Y);
  WriteText(C, AboutLine7, Y,"HTTP://www.unreality.dk/usaar33");
  y+=5;
  WriteText(C, AboutLine8, Y);
  y+=5;
  WriteText(C, AboutLine9, Y);
  WriteText(C, AboutLine10, Y);
  y+=5;
  WriteText(C, AboutLine11, Y);
  WriteText(C, AboutLine12, Y);
  y+=5;
  WriteText(C, AboutLine13, Y);
  y+=5;
  WriteText(C, AboutLine14, Y);
  y+=5;
  WriteText(C, AboutLine15, Y);
  y+=5;
  WriteText(C, AboutLine16, Y);
  WriteText(C, AboutLine17, Y);
  y+=5;
  WriteText(C, AboutLine18, Y);
  WriteText(C, AboutLine19, Y);
  y+=5;
  WriteText(C, AboutLine20, Y);
  WriteText(C, AboutLine21, Y);
  y+=5;
  WriteText(C, AboutLine22, Y);
  WriteText(C, AboutLine23, Y);
  y+=5;
  WriteText(C, AboutLine24, Y);
  WriteText(C, AboutLine25, Y, AboutLine25b);
  c.drawcolor.R=255;  //reset
  c.drawcolor.G=255;
  c.drawcolor.B=255;
  DesiredWidth = 220;
  DesiredHeight = Y+13;
}

defaultproperties
{
  AboutLine1="OldSkool Amp'd 2.40"
  AboutLine2="By UsAaR33"
  AboutLine3="and much code and skins by Psychic_313"
  AboutLine4="Special Thanks to:"
  AboutLine5="Preacher: Hosting my WebSite"
  AboutLine6="The Renegade Master: Creating my WebSite:"
  AboutLine7="&H&T&T&P&:&/&/&w&w&w&.&u&n&r&e&a&l&i&t&y&.&d&k&/&u&s&a&a&r&3&3"
  AboutLine8="The Real CTF team: Many Skins"
  AboutLine9="Nemo_NX: Consistant"
  AboutLine10="support thoughout this project"
  AboutLine11="Antonio \"NetDevil\" Cordero:"
  AboutLine12="UTPT for mesh extraction"
  AboutLine13="Bane: Akimbo automag code"
  AboutLine14="Hellscrag: Music Description"
  AboutLine15="DrSin: Hosting Forums"
  AboutLine16="Mongo: Ever wonder why he is on"
  AboutLine17="almost every mod's credits list?"
  AboutLine18="EzKeel and Cerr:"
  AboutLine19="Support and testing for Legacy"
  AboutLine20="DavidM: \"Where are the scripts?"
  AboutLine21="Give me the scripts, dammit!\""
  AboutLine22="All of my beta testers, and anyone"
  AboutLine23="else who somehow contributed to OSA."
  AboutLine24="Epic Megagames and Digital Extremes:"
  AboutLine25="without &t&h&e&m &y&o&u wouldn't have UT :0"
  AboutLine25b="without them you wouldn't have UT :0"
}
