#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Engine/World.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
	// Get reference to character movement component if this is a character-based controller
	if (GetPawn() != nullptr)
	{
		MovementComponent = GetPawn()->FindComponentByClass<UCharacterMovementComponent>();
	}
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void APlayerInputHandler::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Check if input component is valid
	if (UInputComponent* PlayerInputComponent = Cast<UInputComponent>(InputComponent))
	{
		// Set up movement bindings
		PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
		PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);

		// Set up look bindings
		PlayerInputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
		PlayerInputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

		// Set up action bindings
		PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
		PlayerInputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
	}
}

// Movement functions
void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f && GetPawn() != nullptr)
	{
		// Add movement in the forward direction relative to the player
		GetPawn()->AddMovementInput(GetPawn()->GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f && GetPawn() != nullptr)
	{
		// Add movement in the right direction relative to the player
		GetPawn()->AddMovementInput(GetPawn()->GetActorRightVector(), Value);
	}
}

// Look functions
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

// Action functions
void APlayerInputHandler::Jump()
{
	if (GetPawn() != nullptr && MovementComponent != nullptr)
	{
		MovementComponent->Jump();
	}
}

void APlayerInputHandler::Fire()
{
	// Add firing logic here
	// This could involve spawning projectiles, playing sounds, etc.
	UE_LOG(LogTemp, Log, TEXT("Fire button pressed!"));
}