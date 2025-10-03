# Yelp Recommender System

A simple **movie-style recommender system for Yelp businesses** built using 
[Surprise](https://surprise.readthedocs.io/) (SVD) and deployed with **Streamlit + Docker**.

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
