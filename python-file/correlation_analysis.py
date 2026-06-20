import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("../data/correlation_data.csv")

corr = df["weightingms"].corr(df["discountedsellingprice"])

plt.figure(figsize=(10,6))
plt.scatter(df["weightingms"],df["discountedsellingprice"],alpha=0.3)

plt.xscale("log")

plt.title(f"Weight vs Selling Price (Correlation = {corr:.2f})")
plt.xlabel("Weight (grams, log scale)")
plt.ylabel("Selling Price (₹)")
plt.grid(True)

plt.show()

print("Correlation:", round(corr, 3))