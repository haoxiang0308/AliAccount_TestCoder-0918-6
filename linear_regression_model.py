import tensorflow as tf
import numpy as np
import random
import string

# Generate a random filename
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"linear_model_{random_string}.py"

# Create sample data for linear regression
X = np.array([[1.0], [2.0], [3.0], [4.0], [5.0]], dtype=np.float32)
y = np.array([[2.0], [4.0], [6.0], [8.0], [10.0]], dtype=np.float32)  # y = 2*x

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model - using a simpler approach
model.compile(optimizer=tf.keras.optimizers.Adam(learning_rate=0.01), loss='mean_squared_error')

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Print final loss
if 'loss' in history.history:
    print(f"Final loss: {history.history['loss'][-1]:.4f}")
else:
    print("Loss information not available")

# Generate a random filename for the script
random_script_name = generate_random_filename()
print(f"Random script name generated: {random_script_name}")

# Create the script content that would recreate this model
script_content = '''import tensorflow as tf
import numpy as np

# Sample data
X = np.array([[1.0], [2.0], [3.0], [4.0], [5.0]], dtype=np.float32)
y = np.array([[2.0], [4.0], [6.0], [8.0], [10.0]], dtype=np.float32)  # y = 2*x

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

# Save the model
model.save('simple_linear_model')
print("Model saved as simple_linear_model")
'''

# Write the script content to the randomly named file
with open(random_script_name, 'w') as f:
    f.write(script_content)

print(f"TensorFlow script saved to {random_script_name}")