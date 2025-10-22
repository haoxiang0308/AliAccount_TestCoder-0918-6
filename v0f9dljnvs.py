import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate synthetic data for linear regression
np.random.seed(42)
X = np.random.randn(1000, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(1000, 1).astype(np.float32)

# Split data into train and test sets
train_size = int(0.8 * len(X))
X_train, X_test = X[:train_size], X[train_size:]
y_train, y_test = y[:train_size], y[train_size:]

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, 
                    epochs=100, 
                    validation_split=0.2, 
                    verbose=0)

# Evaluate the model
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Make predictions
predictions = model.predict(X_test)

# Print model summary
print("\nModel Summary:")
model.summary()

# Print the learned parameters (should be close to slope=2 and intercept=1)
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Slope (weight): {weights[0][0]:.4f}")
print(f"Intercept (bias): {bias[0]:.4f}")

# Optional: Plot the results
plt.figure(figsize=(12, 4))

plt.subplot(1, 2, 1)
plt.scatter(X_test, y_test, alpha=0.5, label='True values')
plt.scatter(X_test, predictions, alpha=0.5, label='Predictions')
plt.xlabel('X')
plt.ylabel('y')
plt.title('True vs Predicted Values')
plt.legend()

plt.subplot(1, 2, 2)
plt.plot(history.history['loss'], label='Training Loss')
plt.plot(history.history['val_loss'], label='Validation Loss')
plt.title('Model Loss Over Epochs')
plt.xlabel('Epoch')
plt.ylabel('Loss')
plt.legend()

plt.tight_layout()
plt.show()

print("\nLinear regression model successfully created and trained!")