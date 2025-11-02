import random
import string

def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"tf_linear_model_{random_string}.py"

# Create the TensorFlow script content
script_content = '''import tensorflow as tf
import numpy as np

# Sample data for linear regression: y = 2*x
X = np.array([[1.0], [2.0], [3.0], [4.0], [5.0]], dtype=np.float32)
y = np.array([[2.0], [4.0], [6.0], [8.0], [10.0]], dtype=np.float32)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer=tf.keras.optimizers.Adam(learning_rate=0.01), loss='mean_squared_error')

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Print final loss
if 'loss' in history.history:
    print(f"Final loss: {history.history['loss'][-1]:.4f}")
else:
    print("Loss information not available")

# Make a prediction to test the model
test_input = np.array([[6.0]], dtype=np.float32)
prediction = model.predict(test_input)
print(f"Prediction for input 6.0: {prediction[0][0]:.2f}")

# Save the model
model.save('simple_linear_model')
print("Model saved as simple_linear_model")
'''

# Generate a random filename
random_script_name = generate_random_filename()

# Write the script content to the randomly named file
with open(random_script_name, 'w') as f:
    f.write(script_content)

print(f"TensorFlow script saved to {random_script_name}")