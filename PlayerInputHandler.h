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
	void MoveForward(float Value);
	void MoveRight(float Value);
	void LookUp(float Value);
	void Turn(float Value);

	// Jump function
	void Jump();

	// Input mapping functions
	void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;

private:
	// Reference to the player controller
	class APlayerController* PlayerControllerRef;
};