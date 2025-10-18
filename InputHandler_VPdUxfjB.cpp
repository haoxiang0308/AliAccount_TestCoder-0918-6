#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerController.h"
#include "Components/InputComponent.h"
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
	
	// Get reference to player controller
	PlayerControllerRef = Cast<APlayerController>(GetWorld()->GetFirstPlayerController());
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Input functions
void APlayerInputHandler::MoveForward(float Value)
{
	if (PlayerControllerRef && Value != 0.0f)
	{
		APawn* ControlledPawn = PlayerControllerRef->GetPawn();
		if (ControlledPawn)
		{
			// Find forward direction
			const FRotator Rotation = PlayerControllerRef->GetControlRotation();
			const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::X);
			ControlledPawn->AddMovementInput(Direction, Value);
		}
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (PlayerControllerRef && Value != 0.0f)
	{
		APawn* ControlledPawn = PlayerControllerRef->GetPawn();
		if (ControlledPawn)
		{
			// Find right direction
			const FRotator Rotation = PlayerControllerRef->GetControlRotation();
			const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::Y);
			ControlledPawn->AddMovementInput(Direction, Value);
		}
	}
}

void APlayerInputHandler::LookUp(float Value)
{
	if (PlayerControllerRef && Value != 0.0f)
	{
		PlayerControllerRef->AddPitchInput(Value);
	}
}

void APlayerInputHandler::Turn(float Value)
{
	if (PlayerControllerRef && Value != 0.0f)
	{
		PlayerControllerRef->AddYawInput(Value);
	}
}

void APlayerInputHandler::Jump()
{
	if (PlayerControllerRef)
	{
		APawn* ControlledPawn = PlayerControllerRef->GetPawn();
		ACharacter* Character = Cast<ACharacter>(ControlledPawn);
		
		if (Character)
		{
			Character->Jump();
		}
	}
}

// Setup input component
void APlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind movement events
	PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
	PlayerInputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
	PlayerInputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);
	
	// Bind action events
	PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
}