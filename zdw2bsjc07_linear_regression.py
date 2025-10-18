import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])

# Print model summary
print('Model Summary:')
model.summary()

# Train the model
print('
Training the model...')
history = model.fit(X, y, epochs=50, verbose=0)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f'
Learned weight: {weights[0][0]:.3f}')
print(f'Learned bias: {bias[0]:.3f}')

# Make predictions
predictions = model.predict(X[:5])
print(f'
First 5 predictions: {predictions.flatten()}')
print(f'First 5 actual values: {y[:5].flatten()}')
