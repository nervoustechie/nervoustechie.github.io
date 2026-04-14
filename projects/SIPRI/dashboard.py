import streamlit as st
import numpy as np
import pandas as pd
import plotly.express as px

@st.cache_data
def load_data():
    return {
        "current": pd.read_csv("data/current_long.csv"),
        "constant": pd.read_csv("data/constant_long.csv"),
        "regional": pd.read_csv("data/regional_long.csv"),
        "perc": pd.read_csv("data/perc_long.csv"),
        "pc": pd.read_csv("data/pc_long.csv"),
        "govt": pd.read_csv("data/govt_long.csv"),
    }

data = load_data()

datasets = {
    "current": data["current"],
    "constant": data["constant"],
    "regional": data["regional"],
    "perc": data["perc"],
    "pc": data["pc"],
    "govt": data["govt"]
}

st.title("SIPRI Dashboard")

st.sidebar.header("Filters")

dataset_name = st.sidebar.selectbox(
    "Choose dataset",
    list(datasets.keys())
)

df = datasets[dataset_name]

st.subheader(f"Dataset: {dataset_name}")
st.write("Shape:", df.shape)
st.write("Columns:", list(df.columns))
st.dataframe(df)

if "Country" in df.columns:
    countries = sorted(df["Country"].dropna().unique())
    selected_countries = st.sidebar.multiselect("Country", countries, default=countries[:5])
    df = df[df["Country"].isin(selected_countries)]

if "Year" in df.columns:
    years = sorted(df["Year"].dropna().unique())
    selected_years = st.sidebar.slider("Year range", int(min(years)), int(max(years)), (int(min(years)), int(max(years))))
    df = df[(df["Year"] >= selected_years[0]) & (df["Year"] <= selected_years[1])]

st.dataframe(df)

if {"Year", "Value"}.issubset(df.columns):
    st.line_chart(df.set_index("Year")["Value"])