// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler.h"
#include "Components/InputComponent.h"
#include "Components/SceneComponent.h"
#include "Engine/World.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Create the root component
	RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("RootComponent"));

	// Create the input component
	InputComponent = CreateDefaultSubobject<UInputComponent>(TEXT("InputComponent"));
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Input handling implementations
void APlayerInputHandler::MoveForward(float Value)
{
	// Handle forward/backward movement input
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	// Handle right/left movement input
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void APlayerInputHandler::LookUp(float Value)
{
	// Handle look up/down input
	if (Value != 0.0f)
	{
		// Add look up/down input to the controller
		if (GetController())
		{
			GetController()->AddPitchInput(Value);
		}
	}
}

void APlayerInputHandler::Turn(float Value)
{
	// Handle turn left/right input
	if (Value != 0.0f)
	{
		// Add turn input to the controller
		if (GetController())
		{
			GetController()->AddYawInput(Value);
		}
	}
}

void APlayerInputHandler::Jump()
{
	// Handle jump input
	// This would typically trigger a jump in a character
	if (ACharacter* Character = Cast<ACharacter>(GetOwner()))
	{
		Character->Jump();
	}
}

void APlayerInputHandler::Fire()
{
	// Handle fire input
	// This would typically trigger a weapon fire
	// For now, just log that fire was called
	UE_LOG(LogTemp, Warning, TEXT("Fire input received"));
}