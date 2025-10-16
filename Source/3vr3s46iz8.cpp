// Fill out your copyright notice in the Description page of Project Settings.

#include "3vr3s46iz8.h"
#include "Engine/World.h"

A3vr3s46iz8::A3vr3s46iz8()
{
// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
 PrimaryActorTick.bCanEverTick = true;
}

void A3vr3s46iz8::BeginPlay()
{
Super::BeginPlay();

}

void A3vr3s46iz8::Tick(float DeltaTime)
{
Super::Tick(DeltaTime);

}

void A3vr3s46iz8::SetupInputComponent()
{
Super::SetupInputComponent();

// Bind movement events
if (InputComponent)
{
// Axis mappings
InputComponent->BindAxis("MoveForward", this, &A3vr3s46iz8::MoveForward);
InputComponent->BindAxis("MoveRight", this, &A3vr3s46iz8::MoveRight);
InputComponent->BindAxis("LookUp", this, &A3vr3s46iz8::LookUp);
InputComponent->BindAxis("Turn", this, &A3vr3s46iz8::Turn);

// Action mappings
InputComponent->BindAction("Jump", IE_Pressed, this, &A3vr3s46iz8::Jump);
InputComponent->BindAction("Fire", IE_Pressed, this, &A3vr3s46iz8::Fire);
}
}

void A3vr3s46iz8::MoveForward(float Value)
{
if (Value != 0.0f)
{
// Add movement in the forward direction
AddMovementInput(GetActorForwardVector(), Value);
}
}

void A3vr3s46iz8::MoveRight(float Value)
{
if (Value != 0.0f)
{
// Add movement in the right direction
AddMovementInput(GetActorRightVector(), Value);
}
}

void A3vr3s46iz8::LookUp(float Value)
{
if (Value != 0.0f)
{
// Add look up/down input
AddControllerPitchInput(Value);
}
}

void A3vr3s46iz8::Turn(float Value)
{
if (Value != 0.0f)
{
// Add turn left/right input
AddControllerYawInput(Value);
}
}

void A3vr3s46iz8::Jump()
{
// Handle jump action
ACharacter* Character = Cast<ACharacter>(GetPawn());
if (Character)
{
Character->Jump();
}
}

void A3vr3s46iz8::Fire()
{
// Handle fire action
// Add your firing logic here
}
