// ============================================================
// Oldskool.OldSkoolScoreBoard: the scoreboard that keeps track of killz and stuff....
// Psychic_313: unchanged
// ============================================================

class OldSkoolScoreBoard expands ScoreBoard;

var string difficulties[4];

// OldUnreal Scaling
var bool bCheckedRegFont;
var float RowHeight;
var localized string SBPrefixA;
var localized string SBCreatures;
var localized string SBKillCount;
var localized string SBBrutes;
var localized string SBGasbags;
var localized string SBKralls;
var localized string SBMercenaries;
var localized string SBBlobs;
var localized string SBSliths;
var localized string SBFlies;
var localized string SBTentacles;
var localized string SBPupae;
var localized string SBMantas;
var localized string SBDevilfishes;
var localized string SBTitans;
var localized string SBSkaarjWarriors;
var localized string SBSkaarjTroopers;
var localized string SBSkaarjLeaders;
var localized string SBNali;
var localized string SBPassives;
var localized string SBTotalKills;
var localized string SBDifficulty;
var localized string SBScore;
var localized string SBMapTitle;
var localized string SBAuthor;
var localized string SBInventoryNotFound;

function ShowScores( canvas Canvas )
{
  local int i, row;
  local color Yellow, Red, White;
  local scorekeeper scoreholder;
  local float TmpX;

  if (!bCheckedRegFont && oldskoolbasehud(OwnerHUD) != None)
  {
    bCheckedRegFont = true;
	if (RegFont == Font'WhiteFont')
	  RegFont = oldskoolbasehud(OwnerHUD).MyFonts.GetMediumFont(Canvas.ClipX);
  }

  scoreholder = scorekeeper(Instigator.FindInventoryType(class 'scorekeeper'));

  if (scoreholder != None)
  {
    White.R = 255;
    White.G = 255;
    White.B = 255;
    White.A = 200;

    Yellow.R = 255;
    Yellow.G = 255;
    Yellow.B = 0;
    Yellow.A = 200;
  
    Red.R = 255;
    Red.G = 20;
    Red.B = 20;
    Red.A = 200;

    // Display the scoreboard.
    Canvas.Font = oldskoolbasehud(OwnerHUD).MyFonts.GetMediumFont(Canvas.ClipX);
    Canvas.StrLen(SBPrefixA, TmpX, RowHeight);
    Canvas.DrawColor = Red;
    
    Canvas.SetPos(0.2 * Canvas.ClipX, 0.1 * Canvas.ClipY );
    Canvas.DrawText(SBCreatures, False);
    Canvas.SetPos(0.6 * Canvas.ClipX, 0.1 * Canvas.ClipY );
    Canvas.DrawText(SBKillCount, False);

    Canvas.DrawColor = White;
    row = 1;

    if (scoreholder.Brutes > 0)
      DrawBodyCount(SBBrutes, scoreholder.Brutes, Canvas, row++);
    if (scoreholder.Gasbags > 0)
      DrawBodyCount(SBGasbags, scoreholder.Gasbags, Canvas, row++);
    if (scoreholder.Krall > 0)
      DrawBodyCount(SBKralls, scoreholder.Krall, Canvas, row++);
    if (scoreholder.Mercs > 0)
      DrawBodyCount(SBMercenaries, scoreholder.Mercs, Canvas, row++);
    if (scoreholder.blobs > 0)
      DrawBodyCount(SBBlobs, scoreholder.blobs, Canvas, row++);
    if (scoreholder.Sliths > 0)
      DrawBodyCount(SBSliths, scoreholder.Sliths, Canvas, row++);
    if (scoreholder.flies > 0)
      DrawBodyCount(SBFlies, scoreholder.flies, Canvas, row++);
     if (scoreholder.tentacles > 0)
      DrawBodyCount(SBTentacles, scoreholder.tentacles, Canvas, row++);
      if (scoreholder.pupae > 0)
      DrawBodyCount(SBPupae, scoreholder.pupae, Canvas, row++);
    if (scoreholder.mantas > 0)
      DrawBodyCount(SBMantas, scoreholder.mantas, Canvas, row++);
    if (scoreholder.fish > 0)
      DrawBodyCount(SBDevilfishes, scoreholder.Fish, Canvas, row++);
     if (scoreholder.Titans > 0)
      DrawBodyCount(SBTitans, scoreholder.Titans, Canvas, row++);
    if (scoreholder.Skaarjw > 0)
      DrawBodyCount(SBSkaarjWarriors, scoreholder.Skaarjw, Canvas, row++);
    if (scoreholder.Skaarjt > 0)
      DrawBodyCount(SBSkaarjTroopers, scoreholder.Skaarjt, Canvas, row++);
    if (scoreholder.hugeguys > 0)
      DrawBodyCount(SBSkaarjLeaders, scoreholder.hugeguys, Canvas, row++);
    if (scoreholder.Nali > 0){
      Canvas.DrawColor = Red;
      DrawBodyCount(SBNali, scoreholder.Nali, Canvas, row++);
      Canvas.DrawColor = White;}
    if (scoreholder.animals > 0){
      Canvas.DrawColor = Red;
      DrawBodyCount(SBPassives, scoreholder.animals, Canvas, row++);
      Canvas.DrawColor = White; }
    row++;
    DrawBodyCount(SBTotalKills, scoreholder.killtotal, Canvas, row++);
    DrawdiffCount(SBDifficulty, difficulties[Level.Game.Difficulty], Canvas, row++);
    DrawBodyCount(SBScore, scoreholder.score, Canvas, row++);
    row++;
    DrawdiffCount(SBMapTitle, level.title, Canvas, row++);              //kinda mirror DM....
    DrawdiffCount(SBAuthor, level.author, Canvas, row++);



  } else {
  
    Canvas.Font = oldskoolbasehud(OwnerHUD).MyFonts.GetMediumFont(Canvas.ClipX);
    Canvas.SetPos(0.2 * Canvas.ClipX, 0.2 * Canvas.ClipY );
    Canvas.DrawText(SBInventoryNotFound, False);
  
  }
}

function DrawBodyCount(string thingy, int amount, canvas Canvas, int row)
{
  Canvas.SetPos(0.2 * Canvas.ClipX, 0.1 * Canvas.ClipY + (RowHeight + 2) * row );
  Canvas.DrawText(thingy, False);
  Canvas.SetPos(0.6 * Canvas.ClipX, 0.1 * Canvas.ClipY + (RowHeight + 2) * row );
  Canvas.DrawText(amount, False);
}
function DrawdiffCount(string thingy, string amount, canvas Canvas, int row)           //just for the difficulties...
{
  Canvas.SetPos(0.2 * Canvas.ClipX, 0.1 * Canvas.ClipY + (RowHeight + 2) * row );
  Canvas.DrawText(thingy, False);
  Canvas.SetPos(0.6 * Canvas.ClipX, 0.1 * Canvas.ClipY + (RowHeight + 2) * row );
  Canvas.DrawText(amount, False);
}

defaultproperties
{
    Difficulties(0)="Easy"
    Difficulties(1)="Medium"
    Difficulties(2)="Hard"
    Difficulties(3)="Unreal"
	SBPrefixA="A"
	SBCreatures="Creatures"
	SBKillCount="Kill Count"
	SBBrutes="Brutes"
	SBGasbags="Gasbags"
	SBKralls="Kralls"
	SBMercenaries="Mercenaries"
	SBBlobs="Blobs"
	SBSliths="Sliths"
	SBFlies="Flies"
	SBTentacles="Tentacles"
	SBPupae="Pupae"
	SBMantas="Mantas"
	SBDevilfishes="Devilfishes"
	SBTitans="Titans"
	SBSkaarjWarriors="Skaarj Warriors"
	SBSkaarjTroopers="Skaarj Troopers"
	SBSkaarjLeaders="Skaarj Leaders"
	SBNali="Nali"
	SBPassives="Harmless Critters"
	SBTotalKills="Total Kills"
	SBDifficulty="Difficulty"
	SBScore="Score"
	SBMapTitle="Map Title"
	SBAuthor="Author"
	SBInventoryNotFound="Score Keeper inventory not found!!! Please stop ]-[4xx1ng the code!"
}
