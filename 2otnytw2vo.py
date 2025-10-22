import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(64, activation='relu', input_shape=(10,))  # Input shape of 10, 64 neurons in dense layer
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Display model summary
model.summary()

# Example usage with random data
x_data = np.random.random((50, 10))
y_data = np.random.random((50, 64))

# Fit the model to the data
model.fit(x_data, y_data, epochs=5, verbose=1)

print("Keras model with one dense layer created and trained successfully!")