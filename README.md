# Taiwan Social Housing Map

A spatial analysis and visualization project for social housing across Taiwan's six special municipalities, integrating data from both central and local government sources.

## Data Overview

Category | Count | Description
--- | --- | ---
Central Government Housing | 225 | National Urban Renewal and Housing Corporation
Local Government Housing | 147 | Six special municipalities
National Land Reserves | 153 | Ministry of Finance designated parcels

## Getting Started

This project requires a free Mapbox account to render the map. Follow the steps below to get started.

### Step 1 — Get a Mapbox Token

Mapbox is a free map rendering service. You need to create an account and generate a token before using this project.

1. Go to https://mapbox.com and click Sign up to create a free account
2. After signing in, click your account name in the top right corner and select Tokens
3. Click Create a token
4. Enter any name for the token, for example social-housing-map
5. Scroll down to Token restrictions and enter http://localhost:8080 in the URL field
6. Click Add URL, then click Create token
7. Copy the token that appears. It begins with pk.eyJ1...

### Step 2 — Download the Project

Click the green Code button at the top of this page, then select Download ZIP. Extract the ZIP file to any folder on your computer.

### Step 3 — Start the Application

Double-click the file named 啟動地圖.bat in the project folder. This will automatically start a local server and open the map in your browser.

Alternatively, open a terminal in the web folder and run:
python -m http.server 8080
Then open http://localhost:8080 in your browser.

### Step 4 — Open in Browser

After starting the server, open your browser and go to:
http://localhost:8080

A token input screen will appear. Paste your Mapbox token and click Enter. The token will be saved in your browser and you will not be asked again on future visits.

To reset or change the token, click Reset Token in the top right corner of the map.

## Data Sources

- National Urban Renewal and Housing Corporation: https://sh.hurc.org.tw
- Taipei City: https://rent.thurc.org.taipei
- New Taipei City: https://www.nthurc.org.tw
- Taoyuan City: https://housing.tycg.gov.tw/portal/
- Taichung City: https://17zu.taichung.gov.tw
- Tainan City: https://rent.tainan.gov.tw
- Kaohsiung City: https://khouse.kcg.gov.tw
- Ministry of Finance National Property Administration (February 2026 inventory)

## Project Structure

```
social-housing-map/
├── data/
│   ├── all_housing.csv        Social housing cases (372 records)
│   └── land_reserve.csv       National land reserves (153 records)
├── web/
│   ├── index.html             Interactive map
│   └── analysis.html          Data analysis dashboard
├── scripts/                   Data scraping and processing scripts
├── docs/
│   └── data_dictionary.md     Field definitions and data schema
├── .env.example               Environment variable template
└── README.md
```

## Tech Stack

Layer | Technology
--- | ---
Map Rendering | Mapbox GL JS v3
Data Visualization | Chart.js, D3.js
Data Collection | Python, requests, Playwright
Geocoding | Google Geocoding API
Deployment | GitHub Pages

## Troubleshooting

The map renders blank or fails to load
Make sure the token you entered is valid and was created with http://localhost:8080 as an allowed URL.

County boundaries or the analysis chart fail to load
Housing and land reserve data are embedded directly in the page, so they display even if you open the HTML file directly. However, opening the file directly (file://) can cause the county boundary GeoJSON fetch, the Overpass API request, and the saved Mapbox token in localStorage to behave inconsistently in some browsers. Access the page through the local server at http://localhost:8080 to avoid this.

Is Mapbox free
Yes. The free tier includes 50,000 map loads per month, which is more than enough for personal and academic use.

## License

Data sourced from Taiwan government open data platforms. For academic research purposes only.

---

Data last updated: July 2026

---

# 台灣社會住宅地圖

台灣六都社會住宅空間分析與視覺化專案，整合中央與地方興辦資料，提供互動式地圖與數據分析。

## 資料概覽

類別 | 筆數 | 說明
--- | --- | ---
中央興辦社宅 | 225 | 國家住都中心興辦
地方自辦社宅 | 147 | 六都各自辦理
國有保留地 | 153 | 財政部指定供社宅用途

## 開始使用

本專案需要免費的 Mapbox 帳號才能渲染地圖，請依照以下步驟操作。

### 第一步：申請 Mapbox Token

Mapbox 是免費的地圖渲染服務，使用前需要註冊帳號並產生 Token。

1. 前往 https://mapbox.com，點選 Sign up 註冊免費帳號
2. 登入後點選右上角帳號名稱，選擇 Tokens
3. 點選 Create a token
4. 在 Name 欄位填入任意名稱，例如 social-housing-map
5. 往下找到 Token restrictions，在 URL 欄位填入 http://localhost:8080
6. 點選 Add URL，再點選 Create token
7. 複製產生的 Token，格式為 pk.eyJ1...

### 第二步：下載專案

點選此頁面上方綠色的 Code 按鈕，選擇 Download ZIP，將下載的壓縮檔解壓縮到電腦任意位置。

### 第三步：啟動應用程式

雙擊專案資料夾中的「啟動地圖.bat」檔案，會自動啟動伺服器並開啟瀏覽器。

或者手動在 web 資料夾開啟終端機執行：
python -m http.server 8080
然後在瀏覽器前往 http://localhost:8080。

### 第四步：開啟瀏覽器

伺服器啟動後，開啟瀏覽器前往：
http://localhost:8080

畫面會出現 Token 輸入框，貼上你的 Mapbox Token 並點選 Enter。Token 會儲存在瀏覽器中，之後開啟不會再詢問。

若需要更換 Token，點選地圖右上角的 Reset Token 按鈕。

## 資料來源

- 國家住都中心：https://sh.hurc.org.tw
- 台北市安心樂租網：https://rent.thurc.org.taipei
- 新北市住都中心：https://www.nthurc.org.tw
- 桃園市住宅服務資訊網：https://housing.tycg.gov.tw/portal/
- 台中市共好社宅：https://17zu.taichung.gov.tw
- 台南住宅網：https://rent.tainan.gov.tw
- 高雄市社宅：https://khouse.kcg.gov.tw
- 財政部國有財產署（115年2月清冊）

## 專案結構

```
social-housing-map/
├── data/
│   ├── all_housing.csv        社宅資料（372筆）
│   └── land_reserve.csv       國有保留地（153筆）
├── web/
│   ├── index.html             互動地圖
│   └── analysis.html          數據分析報告
├── scripts/                   資料爬取與處理腳本
├── docs/
│   └── data_dictionary.md     資料欄位說明
├── .env.example               環境變數範本
└── README.md
```

## 技術架構

層級 | 技術
--- | ---
地圖渲染 | Mapbox GL JS v3
資料視覺化 | Chart.js、D3.js
資料爬取 | Python、requests、Playwright
座標轉換 | Google Geocoding API
部署 | GitHub Pages

## 常見問題

地圖顯示空白或載入失敗
確認輸入的 Token 是否正確，以及 Token restrictions 是否已加入 http://localhost:8080。

縣市邊界或分析圖表無法載入
社宅與保留地資料已直接內嵌在頁面中，即使直接雙擊 HTML 檔案也能顯示。但用 file:// 直接開啟時，縣市邊界 GeoJSON 的 fetch、Overpass API 請求、以及儲存在 localStorage 的 Mapbox Token，在部分瀏覽器下可能運作不穩定。建議透過本地伺服器開啟（http://localhost:8080）以避免此問題。

Mapbox 需要付費嗎
免費方案每月提供 50,000 次地圖載入，個人學術使用完全免費。

## 授權

本專案資料來源為台灣政府開放資料平台，僅供學術研究使用。

---

資料更新日期：2026年7月
