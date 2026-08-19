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

using OpenRA.Mods.Common.Effects;
using OpenRA.Primitives;
using OpenRA.Traits;

namespace OpenRA.Mods.Common.Traits
{
	public enum ActorFlashType { Overlay, Tint }

	[TraitLocation(SystemActors.World)]
	[Desc("Оказывает эффект в целевых точках заказа.")]
	public class OrderEffectsInfo : TraitInfo
	{
		[Desc("Изображение для использования.")]
		[FieldLoader.Require]
		public readonly string TerrainFlashImage = null;

		[Desc("Последоветльность для использования.")]
		[FieldLoader.Require]
		public readonly string TerrainFlashSequence = null;

		[Desc("Палитра для использования.")]
		public readonly string TerrainFlashPalette = null;

		[Desc("Тип эффекта, применяемого к целевым (замороженным) объектам. Принимает значения Overlay и Tint.")]
		public readonly ActorFlashType ActorFlashType = ActorFlashType.Overlay;

		[Desc("Цвет наложения, отображаемый при ActorFlashType равный Overlay.")]
		public readonly Color ActorFlashOverlayColor = Color.White;

		[Desc("Прозрачность наложения, отображаемая при ActorFlashType равный Overlay.")]
		public readonly float ActorFlashOverlayAlpha = 0.5f;

		[Desc("Оттенок, применяемый при ActorFlashType равный Tint.")]
		public readonly float3 ActorFlashTint = new float3(1.4f, 1.4f, 1.4f);

		[Desc("Количество раз для мигания (замороженных) объектов.")]
		public readonly int ActorFlashCount = 2;

		[Desc("Количество тактов между миганиями (замороженных) объектов.")]
		public readonly int ActorFlashInterval = 2;

		public override object Create(ActorInitializer init)
		{
			return new OrderEffects(this);
		}
	}

	public class OrderEffects : INotifyOrderIssued
	{
		readonly OrderEffectsInfo info;

		public OrderEffects(OrderEffectsInfo info)
		{
			this.info = info;
		}

		bool INotifyOrderIssued.OrderIssued(World world, Target target)
		{
			switch (target.Type)
			{
				case TargetType.Actor:
				{
					if (info.ActorFlashType == ActorFlashType.Overlay)
						world.AddFrameEndTask(w => w.Add(new FlashTarget(
							target.Actor, info.ActorFlashOverlayColor, info.ActorFlashOverlayAlpha,
							info.ActorFlashCount, info.ActorFlashInterval)));
					else
						world.AddFrameEndTask(w => w.Add(new FlashTarget(
							target.Actor, info.ActorFlashTint,
							info.ActorFlashCount, info.ActorFlashInterval)));

					return true;
				}

				case TargetType.FrozenActor:
				{
					if (info.ActorFlashType == ActorFlashType.Overlay)
						target.FrozenActor.Flash(info.ActorFlashOverlayColor, info.ActorFlashOverlayAlpha);
					else
						target.FrozenActor.Flash(info.ActorFlashTint);

					return true;
				}

				case TargetType.Terrain:
				{
					world.AddFrameEndTask(w => w.Add(new SpriteAnnotation(target.CenterPosition, world, info.TerrainFlashImage, info.TerrainFlashSequence, info.TerrainFlashPalette)));
					return true;
				}

				default:
					return false;
			}
		}
	}
}
