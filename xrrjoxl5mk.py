import tensorflow as tf
import numpy as np

# Create simple linear regression model
def create_linear_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), activation='linear', name='linear_layer')
    ])
    
    model.compile(
        optimizer='sgd',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Generate sample data
X = np.random.randn(100, 1).astype(np.float32)
y = 3 * X.flatten() + 7 + np.random.randn(100) * 0.1  # y = 3x + 7 + noise

# Create and train model
model = create_linear_model()
print('Model created successfully')
print(model.summary())

# Train the model
history = model.fit(X, y, epochs=20, verbose=0)
print('Model trained successfully')

# Save the model
model.save('trained_linear_model.h5')
print('Model saved as trained_linear_model.h5')
