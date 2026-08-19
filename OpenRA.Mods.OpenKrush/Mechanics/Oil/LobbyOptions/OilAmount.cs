#region Copyright & License Information

/*
 * Copyright 2007-2022 The OpenKrush Developers (see AUTHORS)
 * This file is part of OpenKrush, which is free software. It is made
 * available to you under the terms of the GNU General Public License
 * as published by the Free Software Foundation, either version 3 of
 * the License, or (at your option) any later version. For more
 * information, see COPYING.
 */

#endregion

namespace OpenRA.Mods.OpenKrush.Mechanics.Oil.LobbyOptions;

using JetBrains.Annotations;
using OpenRA.Traits;
using System.Collections.ObjectModel;
using Traits;

[UsedImplicitly(ImplicitUseTargetFlags.WithMembers)]
[Desc("В лобби можно выбрать количество нефти в месторождениях.")]
public class OilAmountInfo : TraitInfo, ILobbyOptions
{
	public const string Id = "OilAmount";

	public readonly int[] OilAmounts = { 25000, 50000, 75000, 100000, -1 };
	public readonly string[] OilAmountNames = { "Скудно", "Нормально", "Много", "Максимум", "Бесконечно" };

	IEnumerable<LobbyOption> ILobbyOptions.LobbyOptions(MapPreview mapPreview)
	{
		var values = new Dictionary<string, string>();

		for (var i = 0; i < this.OilAmountNames.Length; i++)
			values.Add(this.OilAmounts[i].ToString(), this.OilAmountNames[i]);

		var standard = this.OilAmounts[this.OilAmountNames.IndexOf("Нормально")];

		yield return new(
			OilAmountInfo.Id,
			"Количество",
			"Количество нефти в каждом месторождении.",
			true,
			0,
			new ReadOnlyDictionary<string, string>(values),
			standard.ToString(),
			false,
			OilPatchInfo.LobbyOptionsCategory
		);
	}

	public override object Create(ActorInitializer init)
	{
		return new OilAmount(this);
	}
}

public class OilAmount : INotifyCreated
{
	private readonly OilAmountInfo info;
	public int Amount { get; private set; }

	public OilAmount(OilAmountInfo info)
	{
		this.info = info;
	}

	void INotifyCreated.Created(Actor self)
	{
		var standard = this.info.OilAmounts[this.info.OilAmountNames.IndexOf("Нормально")];
		this.Amount = int.Parse(self.World.LobbyInfo.GlobalSettings.OptionOrDefault(OilAmountInfo.Id, standard.ToString()));
	}
}
