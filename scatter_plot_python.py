import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate some sample data
np.random.seed(42)
x = np.random.randn(100)
y = 2*x + np.random.randn(100) * 0.5  # y is related to x with some noise

# Create a random filename
random_name = "scatter_plot_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".png"

# Create the scatter plot
plt.figure(figsize=(10, 6))
plt.scatter(x, y, alpha=0.7, color='blue')
plt.plot(np.unique(x), np.poly1d(np.polyfit(x, y, 1))(np.unique(x)), color='red')  # Trend line
plt.title('Scatter Plot Example')
plt.xlabel('X values')
plt.ylabel('Y values')
plt.grid(True, alpha=0.3)

# Save the plot with the random filename
plt.savefig(random_name)
plt.close()

print(f"Scatter plot saved as: {random_name}")