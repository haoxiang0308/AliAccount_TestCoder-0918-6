import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a Sequential model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,))
])

# Display model summary
model.summary()

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

print("Model created successfully!")