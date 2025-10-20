import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(8, activation='relu', input_shape=(4,))  # 4 input features, 8 neurons in dense layer
])

# Display model architecture
model.summary()

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

print("Keras model with one dense layer created!")
print("Model input shape:", model.input_shape)
print("Model output shape:", model.output_shape)

# You can save the model weights if needed
# model.save_weights('model_weights.h5')