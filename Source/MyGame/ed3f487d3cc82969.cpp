// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/Controller.h"
#include "GameFramework/PlayerController.h"
#include "Engine/World.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
	// Cache reference to the possessed character
	ACharacter* Character = Cast<ACharacter>(GetWorld()->GetFirstPlayerController()->GetPawn());
	if (Character)
	{
		CachedBaseCharacter = Character;
	}
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Move forward input function
void APlayerInputHandler::MoveForward(float Value)
{
	if (CachedBaseCharacter)
	{
		// Find the forward direction vector of the character
		const FRotator Rotation = CachedBaseCharacter->GetController()->GetControlRotation();
		const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::X);
		CachedBaseCharacter->AddMovementInput(Direction, Value);
	}
}

// Move right input function
void APlayerInputHandler::MoveRight(float Value)
{
	if (CachedBaseCharacter)
	{
		// Find the right direction vector of the character
		const FRotator Rotation = CachedBaseCharacter->GetController()->GetControlRotation();
		const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::Y);
		CachedBaseCharacter->AddMovementInput(Direction, Value);
	}
}

// Look up input function
void APlayerInputHandler::LookUp(float Value)
{
	if (CachedBaseCharacter && CachedBaseCharacter->GetController())
	{
		CachedBaseCharacter->GetController()->AddPitchInput(Value);
	}
}

// Turn input function
void APlayerInputHandler::Turn(float Value)
{
	if (CachedBaseCharacter && CachedBaseCharacter->GetController())
	{
		CachedBaseCharacter->GetController()->AddYawInput(Value);
	}
}

// Jump input function
void APlayerInputHandler::Jump()
{
	if (CachedBaseCharacter)
	{
		ACharacter* Character = Cast<ACharacter>(CachedBaseCharacter);
		if (Character)
		{
			Character->Jump();
		}
	}
}

// Function to bind input actions
void APlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind action mappings
	if (UInputComponent* InputComponent = Cast<UInputComponent>(PlayerInputComponent))
	{
		// Axis mappings
		InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
		InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
		InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

		// Action mappings
		InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
	}
}