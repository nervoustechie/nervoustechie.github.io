from prophet import Prophet
import numpy as np
import pandas as pd
from statsmodels.tsa.arima.model import ARIMA
from pmdarima import auto_arima
import plotly.express as px
import matplotlib.pyplot as plt
import seaborn as sns

"""
Estructuralmente, yo escribiría estas funciones:
	•	load_data()
	•	prepare_series(df, level, selection)
	•	plot_historical(series_df)
	•	run_arima(series_df, horizon)
	•	run_prophet(series_df, horizon)
	•	plot_forecast(history_df, forecast_df)
"""

def plot_historical(series_df):
    plt.plot(series_df)
    plt.xlabel("Time")
    plt.ylabel("Whatever")
    plt.grid()
    plt.show()

def plot_forecast(history_df, forecast_df):
    pass

def load_data():
    pass

def run_prophet(series_df, horizon):
    forecast = Prophet()

def run_arima(series_df, horizon):
    forecast = ARIMA()

def prepare_series(df, level, selection):
    pass

