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
using System.Linq;
using OpenRA.Traits;

namespace OpenRA.Mods.Common.Traits
{
	[TraitLocation(SystemActors.World)]
	[Desc("Управляет скоростью игры, уровнем технологий и параметрами лобби для короткой игры.")]
	public class MapOptionsInfo : TraitInfo, ILobbyOptions, IRulesetLoaded
	{
		[Desc("Описательная метка для флажка короткой игры в лобби.")]
		public readonly string ShortGameCheckboxLabel = "Короткая Игра";

		[Desc("Описание всплывающей подсказки для флажка короткой игры в лобби.")]
		public readonly string ShortGameCheckboxDescription = "Игроки терпят поражение, когда их базы уничтожены";

		[Desc("Значение по умолчанию для флажка короткой игры в лобби.")]
		public readonly bool ShortGameCheckboxEnabled = true;

		[Desc("Предотвращает изменение состояния «короткая игра включена» в лобби.")]
		public readonly bool ShortGameCheckboxLocked = false;

		[Desc("Отображать ли флажок короткой игры в лобби.")]
		public readonly bool ShortGameCheckboxVisible = true;

		[Desc("Порядок отображения флажка «Короткая игра» в лобби.")]
		public readonly int ShortGameCheckboxDisplayOrder = 0;

		[Desc("Категория параметров, в которой отображается флажок «Короткая игра» в лобби.")]
		public readonly string ShortGameCheckboxCategory = null;

		[Desc("Описательная метка для опции уровня технологий в лобби.")]
		public readonly string TechLevelDropdownLabel = "Уровень технологий";

		[Desc("Описание всплывающей подсказки для опции уровня технологий в лобби.")]
		public readonly string TechLevelDropdownDescription = "Единицы и способности, которые могут использовать игроки";

		[Desc("Уровень технологии по умолчанию")]
		public readonly string TechLevel = "unrestricted";

		[Desc("Предотвратить изменение уровня технологий в лобби.")]
		public readonly bool TechLevelDropdownLocked = false;

		[Desc("Отображать опцию уровня технологий в лобби.")]
		public readonly bool TechLevelDropdownVisible = true;

		[Desc("Порядок отображения опции уровня технологий в лобби.")]
		public readonly int TechLevelDropdownDisplayOrder = 0;

		[Desc("Категория параметров, в которой будет отображаться опция «Уровень технологий» в лобби.")]
		public readonly string TechLevelDropdownCategory = null;

		[Desc("Описание всплывающей подсказки для опции скорости игры в лобби.")]
		public readonly string GameSpeedDropdownLabel = "Скорость";

		[Desc("Описание параметра скорости игры в лобби.")]
        public readonly string GameSpeedDropdownDescription = "Скорость, с которой проходит время";

		[Desc("Скорость игры по умолчанию (оставьте пустым, чтобы использовать значение по умолчанию, определенное в mod.yaml.")]
		public readonly string GameSpeed = null;

		[Desc("Предотвратить изменение скорости игры в лобби.")]
		public readonly bool GameSpeedDropdownLocked = false;

		[Desc("Отображать параметр скорости игры в лобби.")]
		public readonly bool GameSpeedDropdownVisible = true;

		[Desc("Порядок отображения параметра скорости игры в лобби.")]
		public readonly int GameSpeedDropdownDisplayOrder = 0;

		[Desc("Категория параметров, в которой отображается опция 'Скорость игры'> в лобби.")]
		public readonly string GameSpeedDropdownCategory = null;

		IEnumerable<LobbyOption> ILobbyOptions.LobbyOptions(MapPreview map)
		{
			yield return new LobbyBooleanOption("shortgame", ShortGameCheckboxLabel, ShortGameCheckboxDescription,
				ShortGameCheckboxVisible, ShortGameCheckboxDisplayOrder, ShortGameCheckboxEnabled, ShortGameCheckboxLocked, ShortGameCheckboxCategory);

			var techLevels = map.PlayerActorInfo.TraitInfos<ProvidesTechPrerequisiteInfo>()
				.ToDictionary(t => t.Id, t => t.Name);

			if (techLevels.Count > 0)
				yield return new LobbyOption("techlevel", TechLevelDropdownLabel, TechLevelDropdownDescription,	TechLevelDropdownVisible, TechLevelDropdownDisplayOrder,
					techLevels, TechLevel, TechLevelDropdownLocked, TechLevelDropdownCategory);

			var gameSpeeds = Game.ModData.Manifest.Get<GameSpeeds>();
			var speeds = gameSpeeds.Speeds.ToDictionary(s => s.Key, s => Game.ModData.Translation.GetString(s.Value.Name));

			// NOTE: This is just exposing the UI, the backend logic for this option is hardcoded in World
			yield return new LobbyOption("gamespeed", GameSpeedDropdownLabel, GameSpeedDropdownDescription, GameSpeedDropdownVisible, GameSpeedDropdownDisplayOrder,
				speeds, GameSpeed ?? gameSpeeds.DefaultSpeed, GameSpeedDropdownLocked, GameSpeedDropdownCategory);
		}

		void IRulesetLoaded<ActorInfo>.RulesetLoaded(Ruleset rules, ActorInfo info)
		{
			var gameSpeeds = Game.ModData.Manifest.Get<GameSpeeds>().Speeds;
			if (GameSpeed != null && !gameSpeeds.ContainsKey(GameSpeed))
				throw new YamlException($"Invalid default game speed '{GameSpeed}'.");
		}

		public override object Create(ActorInitializer init) { return new MapOptions(this); }
	}

	public class MapOptions : INotifyCreated
	{
		readonly MapOptionsInfo info;

		public bool ShortGame { get; private set; }
		public string TechLevel { get; private set; }

		public MapOptions(MapOptionsInfo info)
		{
			this.info = info;
		}

		void INotifyCreated.Created(Actor self)
		{
			ShortGame = self.World.LobbyInfo.GlobalSettings
				.OptionOrDefault("shortgame", info.ShortGameCheckboxEnabled);

			TechLevel = self.World.LobbyInfo.GlobalSettings
				.OptionOrDefault("techlevel", info.TechLevel);
		}
	}
}
