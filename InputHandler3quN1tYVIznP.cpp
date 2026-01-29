// Fill out your copyright notice in the Description page of Project Settings.

#include "InputHandler.h"
#include "GameFramework/PlayerInput.h"
#include "Kismet/GameplayStatics.h"
#include "Camera/CameraComponent.h"
#include "Components/InputComponent.h"

// Constructor
UInputHandler::UInputHandler()
{
	PrimaryComponentTick.bCanEverTick = true;
}

// BeginPlay - Called when the game starts
void UInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// Get the player controller and setup input bindings
	APlayerController* PlayerController = UGameplayStatics::GetPlayerController(GetWorld(), 0);
	if (PlayerController)
	{
		// Store the player controller for later use
		StoredPlayerController = PlayerController;
		
		UE_LOG(LogTemp, Log, TEXT("InputHandler: Player controller acquired"));
	}
}

// Tick - Called every frame
void UInputHandler::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// Example: Handle continuous input (e.g., movement)
	if (StoredPlayerController)
	{
		// You can add continuous input processing here if needed
		ProcessContinuousInput(DeltaTime);
	}
}

// SetupInputBinding - Called to bind input actions
void UInputHandler::SetupInputBinding(class UInputComponent* PlayerInputComponent)
{
	if (PlayerInputComponent)
	{
		// Bind movement actions
		PlayerInputComponent->BindAxis("MoveForward", this, &UInputHandler::MoveForward);
		PlayerInputComponent->BindAxis("MoveRight", this, &UInputHandler::MoveRight);
		
		// Bind look actions
		PlayerInputComponent->BindAxis("Turn", this, &UInputHandler::Turn);
		PlayerInputComponent->BindAxis("LookUp", this, &UInputHandler::LookUp);
		
		// Bind action buttons
		PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &UInputHandler::OnJumpPressed);
		PlayerInputComponent->BindAction("Jump", IE_Released, this, &UInputHandler::OnJumpReleased);
		PlayerInputComponent->BindAction("Fire", IE_Pressed, this, &UInputHandler::OnFirePressed);
		PlayerInputComponent->BindAction("Fire", IE_Released, this, &UInputHandler::OnFireReleased);
		
		// Bind menu action
		PlayerInputComponent->BindAction("PauseMenu", IE_Pressed, this, &UInputHandler::OnPauseMenuPressed);
		
		UE_LOG(LogTemp, Log, TEXT("InputHandler: Input bindings setup complete"));
	}
}

// Input Event Handlers
void UInputHandler::MoveForward(float Value)
{
	if (StoredPlayerController && Value != 0.0f)
	{
		const FRotator Rotation = StoredPlayerController->GetControlRotation();
		const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::X);
		
		// Apply movement to the pawn
		if (APawn* Pawn = GetOwner<APawn>())
		{
			Pawn->AddMovementInput(Direction, Value);
		}
		
		UE_LOG(LogTemp, Log, TEXT("InputHandler: MoveForward - Value: %f"), Value);
	}
}

void UInputHandler::MoveRight(float Value)
{
	if (StoredPlayerController && Value != 0.0f)
	{
		const FRotator Rotation = StoredPlayerController->GetControlRotation();
		const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::Y);
		
		// Apply movement to the pawn
		if (APawn* Pawn = GetOwner<APawn>())
		{
			Pawn->AddMovementInput(Direction, Value);
		}
		
		UE_LOG(LogTemp, Log, TEXT("InputHandler: MoveRight - Value: %f"), Value);
	}
}

void UInputHandler::Turn(float Value)
{
	if (StoredPlayerController)
	{
		// Add yaw rotation to the player controller
		StoredPlayerController->AddYawInput(Value);
		
		UE_LOG(LogTemp, Log, TEXT("InputHandler: Turn - Value: %f"), Value);
	}
}

void UInputHandler::LookUp(float Value)
{
	if (StoredPlayerController)
	{
		// Add pitch rotation to the player controller
		StoredPlayerController->AddPitchInput(Value);
		
		UE_LOG(LogTemp, Log, TEXT("InputHandler: LookUp - Value: %f"), Value);
	}
}

void UInputHandler::OnJumpPressed()
{
	if (APawn* Pawn = GetOwner<APawn>())
	{
		Pawn->Jump();
		UE_LOG(LogTemp, Log, TEXT("InputHandler: Jump Pressed"));
	}
}

void UInputHandler::OnJumpReleased()
{
	if (APawn* Pawn = GetOwner<APawn>())
	{
		Pawn->StopJumping();
		UE_LOG(LogTemp, Log, TEXT("InputHandler: Jump Released"));
	}
}

void UInputHandler::OnFirePressed()
{
	// Handle fire action - could be shooting, interaction, etc.
	UE_LOG(LogTemp, Log, TEXT("InputHandler: Fire Pressed"));
	
	// Example: Fire a projectile or perform an action
	PerformFireAction();
}

void UInputHandler::OnFireReleased()
{
	// Handle fire released action
	UE_LOG(LogTemp, Log, TEXT("InputHandler: Fire Released"));
}

void UInputHandler::OnPauseMenuPressed()
{
	// Toggle pause menu or open pause screen
	UE_LOG(LogTemp, Log, TEXT("InputHandler: Pause Menu Pressed"));
	
	if (StoredPlayerController)
	{
		// Toggle pause
		StoredPlayerController->bShowMouseCursor = !StoredPlayerController->bShowMouseCursor;
		StoredPlayerController->SetShowMouseCursor(StoredPlayerController->bShowMouseCursor);
		StoredPlayerController->SetInputMode(FInputModeUIOnly());
	}
}

// Custom Input Processing Functions
void UInputHandler::ProcessContinuousInput(float DeltaTime)
{
	// Handle any continuous input processing here
	// This runs every frame and can be used for smooth camera movements, etc.
	
	if (StoredPlayerController && HasMouseMovement())
	{
		ProcessMouseMovement(DeltaTime);
	}
}

bool UInputHandler::HasMouseMovement() const
{
	// Check if mouse is moving
	return StoredPlayerController != nullptr;
}

void UInputHandler::ProcessMouseMovement(float DeltaTime)
{
	// Process smooth mouse movement if needed
	// This is a placeholder for custom mouse processing logic
}

void UInputHandler::PerformFireAction()
{
	// Placeholder for fire action implementation
	// Could be shooting, interacting with objects, etc.
	
	// Example: Spawn a projectile
	if (StoredPlayerController)
	{
		FVector CameraLocation;
		FRotator CameraRotation;
		StoredPlayerController->GetPlayerViewPoint(CameraLocation, CameraRotation);
		
		// Fire direction from camera
		FVector FireDirection = CameraRotation.Vector();
		
		// You can spawn projectiles or trigger effects here
		// SpawnProjectile(CameraLocation, FireDirection);
	}
}

// Utility Functions
FVector UInputHandler::GetPlayerViewPoint() const
{
	if (StoredPlayerController)
	{
		FVector Location;
		FRotator Rotation;
		StoredPlayerController->GetPlayerViewPoint(Location, Rotation);
		return Location;
	}
	return FVector::ZeroVector;
}

FRotator UInputHandler::GetPlayerViewRotation() const
{
	if (StoredPlayerController)
	{
		FVector Location;
		FRotator Rotation;
		StoredPlayerController->GetPlayerViewPoint(Location, Rotation);
		return Rotation;
	}
	return FRotator::ZeroRotator;
}

void UInputHandler::SetMouseSensitivity(float NewSensitivity)
{
	MouseSensitivity = FMath::Clamp(NewSensitivity, 0.1f, 10.0f);
	UE_LOG(LogTemp, Log, TEXT("InputHandler: Mouse sensitivity set to %f"), MouseSensitivity);
}

float UInputHandler::GetMouseSensitivity() const
{
	return MouseSensitivity;
}
