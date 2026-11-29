FROM nodered/node-red:latest

# 預先安裝 Dashboard 前端套件
RUN npm install --unsafe-perm --no-update-notifier --no-fund node-red-dashboard

# 載入後台編輯器帳號密碼設定檔
COPY settings.js /data/settings.js
COPY flows.json /data/flows.json

# Render 預設對外連接埠為 10000
ENV PORT=10000
EXPOSE 10000

CMD ["npm", "start", "--", "--userDir", "/data", "-p", "10000"]
