import numpy as np
import matplotlib.pyplot as plt
import random
import string

# Generate sample data for multiple lines
x = np.linspace(0, 10, 100)

y1 = np.sin(x)
y2 = np.cos(x)
y3 = np.tan(x)
y4 = np.exp(-x/5)

# Create the plot with multiple lines
plt.figure(figsize=(10, 6))
plt.plot(x, y1, label='sin(x)', color='blue')
plt.plot(x, y2, label='cos(x)', color='red')
plt.plot(x, y3, label='tan(x)', color='green')
plt.plot(x, y4, label='exp(-x/5)', color='orange')

# Add labels and title
plt.xlabel('X-axis')
plt.ylabel('Y-axis')
plt.title('Multiple Lines Plot')
plt.legend()
plt.grid(True)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_name}.png"

# Save the plot with the random filename
plt.savefig(filename)
print(f"Plot saved as {filename}")

# Optionally, display the plot
# plt.show()