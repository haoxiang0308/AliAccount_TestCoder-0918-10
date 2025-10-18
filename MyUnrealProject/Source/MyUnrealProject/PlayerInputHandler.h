#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "PlayerInputHandler.generated.h"

UCLASS()
class MYUNREALPROJECT_API APlayerInputHandler : public AActor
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

	// Input handling functions
	UFUNCTION(BlueprintCallable, Category = "Input")
	void MoveForward(float Value);

	UFUNCTION(BlueprintCallable, Category = "Input")
	void MoveRight(float Value);

	UFUNCTION(BlueprintCallable, Category = "Input")
	void LookUp(float Value);

	UFUNCTION(BlueprintCallable, Category = "Input")
	void Turn(float Value);

	UFUNCTION(BlueprintCallable, Category = "Input")
	void Jump();

	UFUNCTION(BlueprintCallable, Category = "Input")
	void Fire();

private:
	// Movement components
	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Components")
	class UInputComponent* InputComponent;

	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Components")
	class USceneComponent* RootComponent;
};