
package hxvlc.impl;

#if cpp
import cpp.RawPointer;

import haxe.Int64;

import hxvlc.impl.externs.LibVLC;

/** Represents a implementation or wrapper for the native LibVLC media player instance */
class MediaPlayer extends Finalizeable
{
	public var media(get, set):Null<Media>;

	public var isPlaying(get, never):Bool;

	public var length(get, never):Int64;

	public var time(get, set):Int64;

	public var position(get, set):Single;

	public var rate(get, set):Single;

	public var isSeekable(get, never):Bool;

	public var videoTrackCount(get, never):Int;

	public var videoTrack(get, set):Int;

	public var audioTrackCount(get, never):Int;

	public var audioTrack(get, set):Int;

	public var spuTrackCount(get, never):Int;

	public var spuTrack(get, set):Int;

	@:noCompletion
	public var nativeMediaPlayer:Null<RawPointer<LibVLC_Media_Player_T>>;

	public function new(instance:Instance):Void
	{
		super();

		if (instance.nativeInstance != null)
			nativeMediaPlayer = LibVLC.media_player_new(instance.nativeInstance);
	}

	public function play():Bool
	{
		return nativeMediaPlayer != null && LibVLC.media_player_play(nativeMediaPlayer) == 0;
	}

	public function stop():Void
	{
		if (nativeMediaPlayer != null)
			LibVLC.media_player_stop(nativeMediaPlayer);
	}

	public function pause():Void
	{
		if (nativeMediaPlayer != null)
			LibVLC.media_player_set_pause(nativeMediaPlayer, 1);
	}

	public function resume():Void
	{
		if (nativeMediaPlayer != null)
			LibVLC.media_player_set_pause(nativeMediaPlayer, 0);
	}

	public function togglePaused():Void
	{
		if (nativeMediaPlayer != null)
			LibVLC.media_player_pause(nativeMediaPlayer);
	}

	public function addSlave(type:Int, url:String, select:Bool):Bool
	{
		return nativeMediaPlayer != null
			&& LibVLC.media_player_add_slave(nativeMediaPlayer, type, url, select) == 0;
	}

	public function getVideoDescription():Array<TrackDescription>
	{
		final description:Array<TrackDescription> = [];

		if (nativeMediaPlayer != null)
		{
			final rawDescription:RawPointer<LibVLC_Track_Description_T> =
				LibVLC.video_get_track_description(nativeMediaPlayer);

			if (rawDescription != null)
			{
				var nextDescription:RawPointer<LibVLC_Track_Description_T> = rawDescription;

				while (nextDescription != null)
				{
					description.push(TrackDescription.fromTrackDescription(nextDescription[0]));
					nextDescription = nextDescription[0].p_next;
				}

				LibVLC.track_description_list_release(rawDescription);
			}
		}

		return description;
	}

	public function getAudioDescription():Array<TrackDescription>
	{
		final description:Array<TrackDescription> = [];

		if (nativeMediaPlayer != null)
		{
			final rawDescription:RawPointer<LibVLC_Track_Description_T> =
				LibVLC.audio_get_track_description(nativeMediaPlayer);

			if (rawDescription != null)
			{
				var nextDescription:RawPointer<LibVLC_Track_Description_T> = rawDescription;

				while (nextDescription != null)
				{
					description.push(TrackDescription.fromTrackDescription(nextDescription[0]));
					nextDescription = nextDescription[0].p_next;
				}

				LibVLC.track_description_list_release(rawDescription);
			}
		}

		return description;
	}

	public function getSpuDescription():Array<TrackDescription>
	{
		final description:Array<TrackDescription> = [];

		if (nativeMediaPlayer != null)
		{
			final rawDescription:RawPointer<LibVLC_Track_Description_T> =
				LibVLC.video_get_spu_description(nativeMediaPlayer);

			if (rawDescription != null)
			{
				var nextDescription:RawPointer<LibVLC_Track_Description_T> = rawDescription;

				while (nextDescription != null)
				{
					description.push(TrackDescription.fromTrackDescription(nextDescription[0]));
					nextDescription = nextDescription[0].p_next;
				}

				LibVLC.track_description_list_release(rawDescription);
			}
		}

		return description;
	}

	public override function destroy():Void
	{
		if (nativeMediaPlayer != null)
		{
			LibVLC.media_player_release(nativeMediaPlayer);
			nativeMediaPlayer = null;
		}
	}

	@:noCompletion
	private function get_media():Null<Media>
	{
		if (nativeMediaPlayer != null)
		{
			final nativeMedia:RawPointer<LibVLC_Media_T> =
				LibVLC.media_player_get_media(nativeMediaPlayer);

			if (nativeMedia != null)
			{
				final media:Media = new Media(false);
				media.nativeMedia = nativeMedia;
				return media;
			}
		}

		return null;
	}

	@:noCompletion
	private function set_media(value:Null<Media>):Null<Media>
	{
		if (nativeMediaPlayer != null && value != null && value.nativeMedia != null)
			LibVLC.media_player_set_media(nativeMediaPlayer, value.nativeMedia);

		return value;
	}

	@:noCompletion
	private function get_isPlaying():Bool
	{
		return nativeMediaPlayer != null
			&& LibVLC.media_player_is_playing(nativeMediaPlayer) != 0;
	}

	@:noCompletion
	private function get_length():Int64
	{
		return nativeMediaPlayer != null
			? cast LibVLC.media_player_get_length(nativeMediaPlayer)
			: -1;
	}

	@:noCompletion
	private function get_time():Int64
	{
		return nativeMediaPlayer != null
			? cast LibVLC.media_player_get_time(nativeMediaPlayer)
			: -1;
	}

	@:noCompletion
	private function set_time(value:Int64):Int64
	{
		if (nativeMediaPlayer != null)
			LibVLC.media_player_set_time(nativeMediaPlayer, cast value);

		return value;
	}

	@:noCompletion
	private function get_position():Single
	{
		return nativeMediaPlayer != null
			? LibVLC.media_player_get_position(nativeMediaPlayer)
			: -1.0;
	}

	@:noCompletion
	private function set_position(value:Single):Single
	{
		if (nativeMediaPlayer != null)
			LibVLC.media_player_set_position(nativeMediaPlayer, value);

		return value;
	}

	@:noCompletion
	private function get_rate():Single
	{
		return nativeMediaPlayer != null
			? LibVLC.media_player_get_rate(nativeMediaPlayer)
			: 1;
	}

	@:noCompletion
	private function set_rate(value:Single):Single
	{
		if (nativeMediaPlayer != null)
			LibVLC.media_player_set_rate(nativeMediaPlayer, value);

		return value;
	}

	@:noCompletion
	private function get_isSeekable():Bool
	{
		return nativeMediaPlayer != null
			&& LibVLC.media_player_is_seekable(nativeMediaPlayer) != 0;
	}

	@:noCompletion
	private function get_videoTrackCount():Int
	{
		return nativeMediaPlayer != null
			? LibVLC.video_get_track_count(nativeMediaPlayer)
			: -1;
	}

	@:noCompletion
	private function get_videoTrack():Int
	{
		return nativeMediaPlayer != null
			? LibVLC.video_get_track(nativeMediaPlayer)
			: -1;
	}

	@:noCompletion
	private function set_videoTrack(value:Int):Int
	{
		if (nativeMediaPlayer != null)
			LibVLC.video_set_track(nativeMediaPlayer, value);

		return value;
	}

	@:noCompletion
	private function get_audioTrackCount():Int
	{
		return nativeMediaPlayer != null
			? LibVLC.audio_get_track_count(nativeMediaPlayer)
			: -1;
	}

	@:noCompletion
	private function get_audioTrack():Int
	{
		return nativeMediaPlayer != null
			? LibVLC.audio_get_track(nativeMediaPlayer)
			: -1;
	}

	@:noCompletion
	private function set_audioTrack(value:Int):Int
	{
		if (nativeMediaPlayer != null)
			LibVLC.audio_set_track(nativeMediaPlayer, value);

		return value;
	}

	@:noCompletion
	private function get_spuTrackCount():Int
	{
		return nativeMediaPlayer != null
			? LibVLC.video_get_spu_count(nativeMediaPlayer)
			: -1;
	}

	@:noCompletion
	private function get_spuTrack():Int
	{
		return nativeMediaPlayer != null
			? LibVLC.video_get_spu(nativeMediaPlayer)
			: -1;
	}

	@:noCompletion
	private function set_spuTrack(value:Int):Int
	{
		if (nativeMediaPlayer != null)
			LibVLC.video_set_spu(nativeMediaPlayer, value);

		return value;
	}
}
#end
