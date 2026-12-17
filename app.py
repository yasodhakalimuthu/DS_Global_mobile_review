
import streamlit as st
import pandas as pd
from sqlalchemy import create_engine

st.set_page_config(
    page_title="Sales Intelligence Hub",
    layout="wide"
)

st.title("Sales Intelligence Hub")
st.subheader("Branch-Based Sales Management System")

st.write("Welcome to Sales Intelligence Hub!")

try:
    engine = create_engine(
        "mysql+pymysql://root:root123@localhost:3306/salesmanagement"
    )

    st.success("Database Connected Successfully!")

    query = "SELECT * FROM customer_sales"

    df = pd.read_sql(query, engine)

    st.subheader("Customer Sales Details")

    st.write("Total Records:", len(df))

    st.dataframe(df, use_container_width=True)

except Exception as e:
    st.error("Database Connection Failed")
    st.code(str(e))
