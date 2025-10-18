#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/SpringArmComponent.h"
#include "Camera/CameraComponent.h"
#include "Engine/World.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this pawn to call Tick() every frame
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
    
    // Handle movement based on input
    if (APawn* ControlledPawn = GetPawn())
    {
        if (MovementInput.X != 0.0f)
        {
            // Add movement in the forward direction
            ControlledPawn->AddMovementInput(ControlledPawn->GetActorForwardVector(), MovementInput.X);
        }
        
        if (MovementInput.Y != 0.0f)
        {
            // Add movement in the right direction
            ControlledPawn->AddMovementInput(ControlledPawn->GetActorRightVector(), MovementInput.Y);
        }
    }
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (UInputComponent* PlayerInputComponent = Cast<UInputComponent>(InputComponent))
    {
        // Bind movement events
        PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
        PlayerInputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
        PlayerInputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);
        
        // Bind action events
        PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
        PlayerInputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        MovementInput.X = Value;
    }
    else
    {
        MovementInput.X = 0.0f;
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        MovementInput.Y = Value;
    }
    else
    {
        MovementInput.Y = 0.0f;
    }
}

void APlayerInputHandler::LookUp(float Value)
{
    AddControllerPitchInput(Value);
}

void APlayerInputHandler::Turn(float Value)
{
    AddControllerYawInput(Value);
}

void APlayerInputHandler::Jump()
{
    if (APawn* ControlledPawn = GetPawn())
    {
        if (ACharacter* Character = Cast<ACharacter>(ControlledPawn))
        {
            Character->Jump();
        }
    }
}

void APlayerInputHandler::Fire()
{
    // Handle firing logic here
    // This could involve spawning projectiles, playing sound effects, etc.
    UE_LOG(LogTemp, Log, TEXT("Player fired weapon!"));
}