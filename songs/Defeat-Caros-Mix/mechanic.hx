// sorry, I don't know how to activate the substate for selecting the misses so you're traped with 5 misses :P
// atte: UnwiFoxy
using StringTools;
var limitMisses:Int = 5;

function lol():Void{
    if (playHUD.scoreTxt.text == null) return;

    playHUD.scoreTxt.text = playHUD.scoreTxt.text.replace(
		Lang.str('misses') + ': ' + songMisses,
		Lang.str('misses') + ': ' + songMisses + ' / ' + limitMisses
	);
}

function onUpdate(_):Void{
    if (songMisses > limitMisses){ 
        health = 0;
        return;
    }
}

function onUpdateScorePost(_):Void{
    lol();
}
