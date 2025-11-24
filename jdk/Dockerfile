# 1. 指定基础镜像为官方的 openjdk:22
FROM openjdk:22

# 2. 在容器内部创建一个目录来存放你的 jar 文件（可选，但推荐，使目录结构更清晰）
WORKDIR /app

# 3. 将宿主机当前目录下的 forward.jar 文件复制到容器的 /app 目录下
#    如果你希望 jar 包放在 /bin 目录，可以改成：COPY forward.jar /bin/forward.jar
COPY forward.jar /app/forward.jar

# 4. (可选) 暴露 jar 包运行时需要监听的端口
#    你的原始命令中映射了 8000 端口，所以这里可以声明一下，增加镜像的可读性
EXPOSE 8000

# 5. 定义容器启动时要执行的命令
#    这个命令会在容器启动时自动运行
CMD ["java", "-jar", "/app/forward.jar"]