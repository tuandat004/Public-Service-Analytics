"""
dashboard/app.py — Public Service Analytics Web Dashboard
Framework: Streamlit
Chạy: streamlit run dashboard/app.py
"""

import streamlit as st
import pandas as pd
import plotly.express as px
import plotly.graph_objects as go
from pathlib import Path

# ── Page config ────────────────────────────────────────────────────────────
st.set_page_config(
    page_title="Public Service Analytics",
    page_icon="🏛️",
    layout="wide",
    initial_sidebar_state="expanded",
)

# ── Custom CSS ─────────────────────────────────────────────────────────────
st.markdown("""
<style>
    .metric-card {
        background: linear-gradient(135deg, #1e3a5f 0%, #2d6a9f 100%);
        border-radius: 12px;
        padding: 20px;
        color: white;
        text-align: center;
    }
    .metric-value { font-size: 2.5rem; font-weight: bold; }
    .metric-label { font-size: 0.9rem; opacity: 0.8; }
    [data-testid="stSidebar"] { background-color: #0f2744; }
</style>
""", unsafe_allow_html=True)

# ── Load data ──────────────────────────────────────────────────────────────
BASE_DIR = Path(__file__).parent.parent

@st.cache_data
def load_data():
    """Load processed features dataset."""
    fp = BASE_DIR / "data" / "processed" / "features.csv"
    if fp.exists():
        return pd.read_csv(fp, encoding="utf-8-sig", parse_dates=["ngay_tiep_nhan"])
    # Demo data if processed file doesn't exist yet
    import numpy as np
    rng = np.random.default_rng(42)
    n = 1000
    don_vi_list = ["Phòng A", "Phòng B", "Phòng C", "Phòng D", "Phòng E"]
    dv_list = ["Cấp phép xây dựng", "Đăng ký hộ khẩu", "Khai sinh", "Khai tử", "CMND"]
    return pd.DataFrame({
        "ma_ho_so": [f"HS-{i:05d}" for i in range(n)],
        "don_vi": rng.choice(don_vi_list, n),
        "ten_dich_vu": rng.choice(dv_list, n),
        "ngay_tiep_nhan": pd.date_range("2025-01-01", periods=n, freq="8H"),
        "trang_thai": rng.choice(["Đúng hạn", "Trễ hạn", "Đang xử lý"], n, p=[0.75, 0.15, 0.10]),
        "thoi_gian_xu_ly": rng.integers(1, 30, n),
        "dung_han": rng.choice([0, 1], n, p=[0.25, 0.75]),
    })

df = load_data()

# ── Sidebar filters ────────────────────────────────────────────────────────
st.sidebar.image("https://via.placeholder.com/200x60/0f2744/ffffff?text=Analytics", width=200)
st.sidebar.title("🔍 Bộ lọc")

years = sorted(df["ngay_tiep_nhan"].dt.year.unique())
sel_year = st.sidebar.selectbox("Năm", options=["Tất cả"] + [str(y) for y in years])

don_vi_list = ["Tất cả"] + sorted(df["don_vi"].unique().tolist())
sel_don_vi = st.sidebar.selectbox("Đơn vị", options=don_vi_list)

# Apply filters
df_f = df.copy()
if sel_year != "Tất cả":
    df_f = df_f[df_f["ngay_tiep_nhan"].dt.year == int(sel_year)]
if sel_don_vi != "Tất cả":
    df_f = df_f[df_f["don_vi"] == sel_don_vi]

# ── Main header ────────────────────────────────────────────────────────────
st.title("🏛️ Public Service Analytics Dashboard")
st.caption(f"Hiển thị **{len(df_f):,}** hồ sơ | Lọc: Năm={sel_year} | Đơn vị={sel_don_vi}")
st.divider()

# ── KPI Cards ──────────────────────────────────────────────────────────────
completed = df_f[df_f["trang_thai"] != "Đang xử lý"]
tong = len(df_f)
dung_han = (df_f["trang_thai"] == "Đúng hạn").sum()
tre_han = (df_f["trang_thai"] == "Trễ hạn").sum()
ty_le = dung_han / max(len(completed), 1) * 100
tg_tb = df_f["thoi_gian_xu_ly"].mean()

col1, col2, col3, col4 = st.columns(4)
with col1:
    st.metric("📋 Tổng hồ sơ", f"{tong:,}")
with col2:
    st.metric("✅ Đúng hạn", f"{dung_han:,}", f"{ty_le:.1f}%")
with col3:
    st.metric("❌ Trễ hạn", f"{tre_han:,}", f"{(tre_han/max(len(completed),1)*100):.1f}%", delta_color="inverse")
with col4:
    st.metric("⏱️ TG xử lý TB", f"{tg_tb:.1f} ngày")

st.divider()

# ── Charts ─────────────────────────────────────────────────────────────────
col_left, col_right = st.columns(2)

with col_left:
    st.subheader("📊 Tỷ lệ đúng hạn theo đơn vị")
    by_dv = (
        df_f[df_f["trang_thai"] != "Đang xử lý"]
        .groupby("don_vi")
        .apply(lambda x: (x["trang_thai"] == "Đúng hạn").mean() * 100)
        .reset_index(name="ty_le_dung_han")
        .sort_values("ty_le_dung_han")
    )
    fig1 = px.bar(
        by_dv, x="ty_le_dung_han", y="don_vi", orientation="h",
        color="ty_le_dung_han",
        color_continuous_scale=["#e74c3c", "#f39c12", "#2ecc71"],
        labels={"ty_le_dung_han": "Tỷ lệ đúng hạn (%)", "don_vi": "Đơn vị"},
    )
    fig1.update_layout(showlegend=False, coloraxis_showscale=False, height=350)
    st.plotly_chart(fig1, use_container_width=True)

with col_right:
    st.subheader("📈 Xu hướng hồ sơ theo tháng")
    monthly = (
        df_f.groupby(df_f["ngay_tiep_nhan"].dt.to_period("M"))
        .agg(so_ho_so=("ma_ho_so", "count"))
        .reset_index()
    )
    monthly["ngay_tiep_nhan"] = monthly["ngay_tiep_nhan"].astype(str)
    fig2 = px.line(
        monthly, x="ngay_tiep_nhan", y="so_ho_so", markers=True,
        labels={"ngay_tiep_nhan": "Tháng", "so_ho_so": "Số hồ sơ"},
        color_discrete_sequence=["#3498db"],
    )
    fig2.update_layout(height=350)
    st.plotly_chart(fig2, use_container_width=True)

# ── Distribution ───────────────────────────────────────────────────────────
st.subheader("🥧 Phân bố trạng thái hồ sơ")
status_counts = df_f["trang_thai"].value_counts().reset_index()
fig3 = px.pie(
    status_counts, names="trang_thai", values="count",
    color_discrete_sequence=["#2ecc71", "#e74c3c", "#f39c12"],
    hole=0.4,
)
fig3.update_layout(height=350)
st.plotly_chart(fig3, use_container_width=True)

# ── Data Table ─────────────────────────────────────────────────────────────
with st.expander("📄 Xem dữ liệu chi tiết"):
    st.dataframe(df_f.head(100), use_container_width=True)

st.caption("Built with ❤️ by tuandat004 | Public Service Analytics")
