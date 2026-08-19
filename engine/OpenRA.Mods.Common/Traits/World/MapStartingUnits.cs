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

using System;
using System.Collections.Generic;
using OpenRA.Traits;

namespace OpenRA.Mods.Common.Traits
{
	[TraitLocation(SystemActors.World)]
	[Desc("Используется функцией SpawnStartingUnits. Прикрепите их к объекту мира. Вы можете использовать несколько вариантов, добавив @suffixes.")]
	public class StartingUnitsInfo : TraitInfo<StartingUnits>
	{
		[Desc("Внутренний идентификатор класса.")]
		public readonly string Class = "none";

		[Desc("Доступ к нему осуществляется через пользовательский интерфейс игрока.")]
		public readonly string ClassName = "Unlabeled";

		[Desc("Доступно только при выборе одной из этих фракций." , "Оставьте поле пустым, если нет ограничений.")]
		public readonly HashSet<string> Factions = new HashSet<string>();

		[Desc("В центре внимания — действующее лицо, как правило, передвижная строительная техника.")]
		[ActorReference]
		public readonly string BaseActor = null;

		[Desc("Базовый объект будет появляться с небольшим смещением относительно точки появления.")]
		public readonly CVec BaseActorOffset = CVec.Zero;

		[Desc("Группа подразделений, готовых к обороне или разведке.")]
		[ActorReference]
		public readonly string[] SupportActors = Array.Empty<string>();

		[Desc("Внутренний радиус для создания вспомогательных объектов")]
		public readonly int InnerSupportRadius = 2;

		[Desc("Внешний радиус для создания вспомогательных объектов")]
		public readonly int OuterSupportRadius = 4;

		[Desc("Начальная ориентация BaseActor. Оставьте значение неопределенным для случайной ориентации.")]
		public readonly WAngle? BaseActorFacing = new WAngle(512);

		[Desc("Начальная ориентация SupportActors. Оставьте значение неопределенным для случайной ориентации.")]
		public readonly WAngle? SupportActorsFacing = null;
	}

	public class StartingUnits { }
}
