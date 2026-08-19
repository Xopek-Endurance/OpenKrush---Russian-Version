#region Copyright & License Information
/*
 * Copyright 2007-2022 The OpenRA Developers (see AUTHORS)
 * This file is part of OpenRA, which is free software. It is made
 * available to you under the terms of the GNU General Public License
 * as published by the Free Software Foundation, either version 3 of
 * the License, or (at your option) any later version. For more
 * information, see COPYING.
 */
#endregion

using OpenRA.Traits;

namespace OpenRA.Mods.Common.Traits
{
	[Desc("Определяет видеоролики, которые можно воспроизводить в ходе миссий.")]
	[TraitLocation(SystemActors.World)]
	public class MissionDataInfo : TraitInfo<MissionData>
	{
		[Desc("Текст брифинга отображается в браузере заданий.")]
		public readonly string Briefing;

		[Desc("Игра запускается кнопкой «Справочная информация» в браузере заданий.")]
		public readonly string BackgroundVideo;

		[Desc("Запускается кнопкой «Брифинг» в браузере миссий.")]
		public readonly string BriefingVideo;

		[Desc("Воспроизводится автоматически перед началом миссии.")]
		public readonly string StartVideo;

		[Desc("Игра запускается автоматически после победы игрока в миссии.")]
		public readonly string WinVideo;

		[Desc("Игра запускается автоматически, когда игрок проигрывает миссию.")]
		public readonly string LossVideo;
	}

	public class MissionData { }
}
