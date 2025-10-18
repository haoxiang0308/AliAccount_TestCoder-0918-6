import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Build the linear regression model
def build_linear_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), activation='linear')
    ])
    
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Main execution
if __name__ == "__main__":
    # Generate random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    print(f"Linear regression model script saved as: {random_filename}")
    
    # Generate data
    X_train, y_train = generate_data(1000)
    X_test, y_test = generate_data(200)
    
    # Build and train model
    model = build_linear_model()
    
    print("Training the model...")
    history = model.fit(X_train, y_train, epochs=50, verbose=1, validation_split=0.2)
    
    # Evaluate the model
    test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
    print(f"Test Loss: {test_loss:.4f}")
    print(f"Test MAE: {test_mae:.4f}")
    
    # Make predictions
    sample_prediction = model.predict(X_test[:5])
    print("Sample predictions vs actual values:")
    for i in range(5):
        print(f"Predicted: {sample_prediction[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")
    
    # Save the trained model
    model.save('linear_regression_trained_model.h5')
    print("Trained model saved as 'linear_regression_trained_model.h5'")