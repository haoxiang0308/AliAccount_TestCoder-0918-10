#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "PlayerInputHandler.generated.h"

UCLASS()
class APlayerInputHandler : public AActor
{
	GENERATED_BODY()

public:
	// Sets default values for this actor's properties
	APlayerInputHandler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	// Input functions
	UFUNCTION(BlueprintCallable, Category = "Input")
	void MoveForward(float Value);

	UFUNCTION(BlueprintCallable, Category = "Input")
	void MoveRight(float Value);

	UFUNCTION(BlueprintCallable, Category = "Input")
	void LookUp(float Value);

	UFUNCTION(BlueprintCallable, Category = "Input")
	void Turn(float Value);

	// Jump function
	UFUNCTION(BlueprintCallable, Category = "Input")
	void Jump();

	// Function to bind input to actions
	void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;

private:
	// Movement vector
	FVector MovementInput;

	// Rotation values
	float YawInput;
	float PitchInput;
};