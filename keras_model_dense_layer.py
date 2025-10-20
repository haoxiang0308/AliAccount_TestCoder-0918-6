import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # 5 input features, 10 neurons in dense layer
])

# Display model architecture
model.summary()

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Save the model architecture (not weights, just the structure)
model.save('simple_dense_model.h5')

print("Keras model with one dense layer created and saved!")
print("Model input shape:", model.input_shape)
print("Model output shape:", model.output_shape)