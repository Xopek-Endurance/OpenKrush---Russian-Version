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

using System.Collections.Generic;
using OpenRA.Traits;

namespace OpenRA.Mods.Common.Traits
{
	[Desc("Управляет сложностью карты, уровнем технологий и параметрами лобби для короткой игры.")]
	[TraitLocation(SystemActors.World)]
	public class ScriptLobbyDropdownInfo : TraitInfo, ILobbyOptions
	{
		[FieldLoader.Require]
		[Desc("Внутренний номер для этой настройки.")]
		public readonly string ID = null;

		[FieldLoader.Require]
		[Desc("Описательная метка для этой настройки.")]
		public readonly string Label = null;

		[Desc("Подсказка для этой настройки.")]
		public readonly string Description = null;

		[FieldLoader.Require]
		[Desc("Ключ параметра по умолчанию в списке `Значения`.")]
		public readonly string Default = null;

		[FieldLoader.Require]
		[Desc("Уровни сложности, поддерживаемые картой.")]
		public readonly Dictionary<string, string> Values = null;

		[Desc("Предотвратите изменение значения параметра по умолчанию.")]
		public readonly bool Locked = false;

		[Desc("Отображать ли эту опцию в лобби.")]
		public readonly bool Visible = true;

		[Desc("Порядок отображения опции в лобби.")]
		public readonly int DisplayOrder = 0;

		[Desc("Категория параметров, в которой следует отобразить параметр в лобби.")]
		public readonly string Category = null;

		IEnumerable<LobbyOption> ILobbyOptions.LobbyOptions(MapPreview map)
		{
			yield return new LobbyOption(ID, Label, Description, Visible, DisplayOrder,
				Values, Default, Locked, Category);
		}

		public override object Create(ActorInitializer init) { return new ScriptLobbyDropdown(this); }
	}

	public class ScriptLobbyDropdown : INotifyCreated
	{
		public readonly ScriptLobbyDropdownInfo Info;

		public string Value { get; private set; }

		public ScriptLobbyDropdown(ScriptLobbyDropdownInfo info)
		{
			Info = info;
		}

		void INotifyCreated.Created(Actor self)
		{
			Value = self.World.LobbyInfo.GlobalSettings.OptionOrDefault(Info.ID, Info.Default);
		}
	}
}
