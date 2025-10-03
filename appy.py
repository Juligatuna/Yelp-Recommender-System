import streamlit as st
import pickle


with open("svd_model.pkl", "rb") as f:
    model = pickle.load(f)

st.title("Yelp Recommender System")

user_id = st.text_input("Enter User ID:")
item_id = st.text_input("Enter Business ID:")

if st.button("Predict Rating"):
    if user_id and item_id:
        prediction = model.predict(user_id, item_id)
        st.write(f"Predicted rating: {prediction.est:.2f}")
    else:
        st.warning("Please enter both User ID and Business ID.")
