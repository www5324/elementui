
# 第一阶段：Vue2 项目构建
FROM node:14.21.3-bullseye AS build

WORKDIR /app

# 复制依赖配置
COPY package.json package-lock.json ./

# 安装项目依赖
RUN npm ci

# 复制项目源码
COPY . .

# 执行生产环境打包
RUN npm run build

# 第二阶段：Nginx 部署
FROM nginx:alpine

# 复制打包文件
COPY --from=build /app/dist /usr/share/nginx/html

# 暴露 80 端口
EXPOSE 80

# 启动 Nginx
CMD ["nginx", "-g", "daemon off;"]
