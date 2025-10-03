# Yelp Recommender System

This project demonstrates a complete end-to-end recommender system workflow:

- **Exploratory Data Analysis (EDA):** Conducted in PySpark on Databricks for handling the large Yelp dataset.  
- **Model Training:** Collaborative filtering using the SVD algorithm to generate personalized business recommendations.  
- **Deployment:** The trained model is served through a **Streamlit app**, containerized with **Docker** for portability and easy deployment.  

The project highlights how large-scale data can be analyzed in a distributed environment, transformed into a machine learning model, and deployed as a user-friendly application.

## Features
- Personalized top-N recommendations for any user ID
- Pre-trained model (`svd_model.pkl`) included for quick testing
- Reproducible training notebook

---

## Dataset
We use the **Yelp Open Dataset**:

👉 Download from: [https://www.yelp.com/dataset](https://www.yelp.com/dataset)

This dataset includes:
- Business details
- Reviews
- Ratings

---

## Training
See [`notebooks/Yelp_data_Analysis_and_Training.ipynb`](notebooks/Yelp_data_Analysis_and_Training.ipynb) for steps to:
- Load Yelp review data
- Train an SVD model with Surprise
- Export the model as `svd_model.pkl`

---

## Running with Docker
```bash
# Build image
docker build -t yelp_recommender .

# Run container
docker run -p 8501:8501 yelp_recommender
