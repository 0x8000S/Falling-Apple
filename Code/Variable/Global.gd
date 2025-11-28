extends Node


enum Apples {
	FallApples,
	GoldenApples,
	TntApples
}

var ApplesPath: Dictionary[Apples, PackedScene] = {
	Apples.FallApples: preload("uid://ch6ox5ubwpphm"),
	Apples.GoldenApples: preload("uid://bnlvsgkvecpw0"),
	Apples.TntApples: preload("uid://3pjn8og7a0mb")
}

var ApplePoints = 8
var AppleAccelerationFactor = 0
var GoldenAppleWeight = 5
var hasGoldenAppleTrust = false
var AppleCount := 0
var GoldenAppleCount := 0
var UseCard := 0
var HoneyCount := 14

var slime_shoes : int = 0
var discount_ticket : int = 0
var tnt_counter : int = 0
var chorus_charge : int = 0
func Rest():
	ApplePoints = 8
	AppleAccelerationFactor = 0
	GoldenAppleWeight = 5
	hasGoldenAppleTrust = false
	AppleCount = 0
	GoldenAppleCount = 0
	UseCard = 0
	HoneyCount = 0

	slime_shoes = 0
	discount_ticket = 0
	tnt_counter = 0
	chorus_charge = 0

enum Effect {
	Width,
	GoldenSpeed,
	GoldenAppleWeightAdd,
	SlimeShoes,
	SnowFieldTime,
	GoldenAppleTrust,
	Healing
}

enum Components {
	HPManager,
	CardManager,
	MessageManager,
	BuffManager
}

enum CardState {
	GenerateCards,
	ShopCards,
	ShopItems
}

var EffectCharacterReferenceTable: Dictionary[Effect, String] = {
	Effect.SnowFieldTime: "雪球减速场",
	Effect.GoldenAppleTrust: "金苹果信托"
}

var EffectTimes: Dictionary[Effect, float] = {
	Effect.SnowFieldTime: 2.0,
	Effect.GoldenAppleTrust: 25.0
}


var EffectIcons:Dictionary[Effect, String] = {
	Effect.Width: "res://Assets/Card/Width.png",
	Effect.GoldenAppleWeightAdd: "res://Assets/Card/GoldenAppleUP.png",
	Effect.GoldenSpeed: "res://Assets/Card/Slow.png",
	Effect.SnowFieldTime: "res://Assets/Card/SnowFieldTime.png",
	Effect.SlimeShoes: "res://Assets/Card/SlimeShoes.png",
	Effect.GoldenAppleTrust: "res://Assets/Card/GoldenAppleTrust.png"
}

var BoomSound = [
	preload("res://Sound/BOOM1.ogg"),
	preload("res://Sound/BOOM2.ogg"),
	preload("res://Sound/BOOM3.ogg"),
	preload("res://Sound/BOOM4.ogg")
]
