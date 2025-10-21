#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerInput.h"
#include "Components/InputComponent.h"
#include "Engine/World.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this controller to tick every frame
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (InputComponent)
    {
        // Bind axis mappings
        InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
        InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
        InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

        // Bind action mappings
        InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
        InputComponent->BindAction("Shoot", IE_Pressed, this, &APlayerInputHandler::Shoot);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        MoveForwardValue = Value;

        APawn* ControlledPawn = GetPawn();
        if (ControlledPawn != nullptr)
        {
            // Forward/backward movement along the character's forward axis
            ControlledPawn->AddMovementInput(ControlledPawn->GetActorForwardVector(), Value);
        }
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        MoveRightValue = Value;

        APawn* ControlledPawn = GetPawn();
        if (ControlledPawn != nullptr)
        {
            // Right/left movement along the character's right axis
            ControlledPawn->AddMovementInput(ControlledPawn->GetActorRightVector(), Value);
        }
    }
}

void APlayerInputHandler::LookUp(float Value)
{
    if (Value != 0.0f)
    {
        AddPitchInput(Value);
    }
}

void APlayerInputHandler::Turn(float Value)
{
    if (Value != 0.0f)
    {
        AddYawInput(Value);
    }
}

void APlayerInputHandler::Jump()
{
    APawn* ControlledPawn = GetPawn();
    if (ControlledPawn && ControlledPawn->IsA<ACharacter>())
    {
        ACharacter* Character = Cast<ACharacter>(ControlledPawn);
        if (Character)
        {
            Character->Jump();
        }
    }
}

void APlayerInputHandler::Shoot()
{
    // Implement shooting logic here
    // This could involve spawning projectiles, playing sounds, etc.
    
    // Example: Print to console that shooting occurred
    if (GEngine)
    {
        GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Red, TEXT("Player is shooting!"));
    }
}