#!/bin/bash
# ========================================
# Love Album - 一键部署到云服务器脚本
# ========================================

set -e

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo "🌸 ==========================================="
echo "   Love Album - 云端部署助手"
echo "=========================================== $NC"
echo ""

# 参数
SERVER_IP="152.136.20.225"
SERVER_USER="${SERVER_USER:-root}"
PROJECT_DIR="/root/.openclaw/workspace/love-album"
REMOTE_DIR="/var/www/love-album"
PORT=8080

echo -e "${BLUE}📋 部署信息:${NC}"
echo "   服务器：${SERVER_USER}@${SERVER_IP}"
echo "   项目目录：${PROJECT_DIR}"
echo "   远程路径：${REMOTE_DIR}"
echo "   端口：${PORT}"
echo ""

# 检查 SSH 连接（可选）
check_ssh_connection() {
    echo -e "${YELLOW}⏳ 测试 SSH 连接...${NC}"
    
    if command -v ssh &> /dev/null; then
        timeout 5 ssh -o ConnectTimeout=3 -o StrictHostKeyChecking=no "${SERVER_USER}@${SERVER_IP}" "echo 'OK'" 2>/dev/null && {
            echo -e "${GREEN}✅ SSH 连接正常！${NC}"
            return 0
        } || {
            echo -e "${RED}❌ SSH 连接失败${NC}"
            echo ""
            echo "💡 解决方法："
            echo "   方法 1: 使用 SSH 密钥登录"
            echo "      ssh-copy-id ${SERVER_USER}@${SERVER_IP}"
            echo ""
            echo "   方法 2: 第一次手动确认指纹"
            echo "      ssh ${SERVER_USER}@${SERVER_IP}"
            echo "      (输入 yes 接受指纹)"
            echo ""
            echo "   方法 3: 在服务器上直接上传文件"
            exit 1
        }
    else
        echo -e "${RED}❌ 未检测到 ssh 命令，请先安装 openssh-client${NC}"
        echo "   Ubuntu: sudo apt install openssh-client"
        echo "   CentOS: sudo yum install openssh-clients"
        exit 1
    fi
}

# 上传项目文件
upload_project() {
    echo -e "${BLUE}📦 上传项目文件...${NC}"
    
    scp -r "${PROJECT_DIR}"/* "${SERVER_USER}@${SERVER_IP}:${REMOTE_DIR}/" && {
        echo -e "${GREEN}✅ 文件上传成功！${NC}"
    } || {
        echo -e "${RED}❌ 文件上传失败，请检查 SSH 连接${NC}"
        exit 1
    }
}

# 远程执行命令
remote_exec() {
    local cmd="$1"
    ssh -o StrictHostKeyChecking=no "${SERVER_USER}@${SERVER_IP}" "$cmd"
}

# 配置服务器
setup_server() {
    echo -e "${BLUE}⚙️  配置服务器环境...${NC}"
    
    # 创建目录
    remote_exec "mkdir -p ${REMOTE_DIR}"
    
    # 解压并移动文件（如果传的是压缩包）
    if [ -f "/tmp/love-album.tar.gz" ]; then
        remote_exec "cd /tmp && tar -xzf love-album.tar.gz && mv love-album/* ${REMOTE_DIR}/ && rm -rf /tmp/love-album*"
        echo -e "${GREEN}✅ 已解压文件${NC}"
    fi
    
    # 设置权限
    remote_exec "chmod -R 755 ${REMOTE_DIR}"
    
    echo -e "${GREEN}✅ 服务器配置完成！${NC}"
}

# 停止旧服务
stop_old_service() {
    echo -e "${BLUE}🛑 停止旧服务（如果有）...${NC}"
    remote_exec "pkill -f 'python3.*http.server.*${PORT}' || true"
    remote_exec "fuser -k ${PORT}/tcp 2>/dev/null || true"
    sleep 2
    echo -e "${GREEN}✅ 旧服务已停止${NC}"
}

# 启动新服务
start_new_service() {
    echo -e "${BLUE}🚀 启动 HTTP 服务器...${NC}"
    
    # 后台启动 Python HTTP 服务器
    remote_exec "cd ${REMOTE_DIR} && nohup python3 -m http.server ${PORT} --bind 0.0.0.0 > /var/log/love-album.log 2>&1 &"
    
    sleep 2
    
    # 验证服务是否启动
    if remote_exec "curl -s -o /dev/null -w '%{http_code}' http://localhost:${PORT}" | grep -q "200"; then
        echo -e "${GREEN}✅ 服务已成功启动！${NC}"
    else
        echo -e "${RED}❌ 服务启动失败，查看日志:${NC}"
        remote_exec "cat /var/log/love-album.log"
        exit 1
    fi
}

# 开放防火墙端口
open_firewall() {
    echo -e "${BLUE}🔓 开放防火墙端口...${NC}"
    
    # Ubuntu/Debian (ufw)
    if remote_exec "command -v ufw &> /dev/null"; then
        remote_exec "ufw allow ${PORT}/tcp 2>/dev/null || true"
    fi
    
    # CentOS/RHEL (firewalld)
    if remote_exec "command -v firewall-cmd &> /dev/null"; then
        remote_exec "firewall-cmd --permanent --add-port=${PORT}/tcp && firewall-cmd --reload 2>/dev/null || true"
    fi
    
    echo -e "${GREEN}✅ 防火墙端口已开放${NC}"
}

# 显示访问信息
show_info() {
    echo ""
    echo "============================================"
    echo -e "${GREEN}🎉 部署完成！${NC}"
    echo "============================================"
    echo ""
    echo -e "${BLUE}📡 访问地址:${NC}"
    echo ""
    echo "   本机访问：http://localhost:${PORT}"
    echo "   外网访问：http://${SERVER_IP}:${PORT}"
    echo ""
    echo -e "${YELLOW}💕 使用指南:${NC}"
    echo "   1. 打开浏览器访问上面的外网地址"
    echo "   2. 点击右下角 '📁 上传音乐' 选择一首歌"
    echo "   3. 在留言板写下你们的甜蜜话语 💕"
    echo ""
    echo -e "${BLUE}🔧 管理命令:${NC}"
    echo "   停止服务:"
    echo "     ssh ${SERVER_USER}@${SERVER_IP} \"pkill -f 'python3.*http.server'\""
    echo ""
    echo "   重启服务:"
    echo "     ssh ${SERVER_USER}@${SERVER_IP} \"cd ${REMOTE_DIR} && pkill -f 'python3.*http.server'; python3 -m http.server ${PORT} --bind 0.0.0.0 &\""
    echo ""
    echo "   查看日志:"
    echo "     ssh ${SERVER_USER}@${SERVER_IP} \"tail -f /var/log/love-album.log\""
    echo ""
    echo -e "${YELLOW}⚠️  注意事项:${NC}"
    echo "   - 确保服务器的安全组已放行 ${PORT} 端口"
    echo "   - 如果是生产环境，建议配置 Nginx + HTTPS"
    echo ""
    echo "祝你们幸福甜蜜！❤️"
    echo "============================================"
}

# ========================================
# 主流程
# ========================================

main() {
    echo -e "${BLUE}步骤 1/7: 检查环境...${NC}"
    
    # 检查 Python3
    if ! command -v python3 &> /dev/null; then
        echo -e "${RED}❌ 需要安装 Python3${NC}"
        exit 1
    fi
    
    check_ssh_connection
    
    echo -e "${BLUE}步骤 2/7: 压缩项目文件...${NC}"
    cd "${PROJECT_DIR}"
    tar -czf /tmp/love-album.tar.gz . 2>/dev/null || {
        echo -e "${RED}❌ 压缩失败${NC}"
        exit 1
    }
    
    upload_project
    
    echo -e "${BLUE}步骤 3/7: 设置服务器权限...${NC}"
    remote_exec "mkdir -p ${REMOTE_DIR}"
    
    # 重新上传完整内容（覆盖方式）
    scp -r "${PROJECT_DIR}/assets" "${SERVER_USER}@${SERVER_IP}:${REMOTE_DIR}/"
    scp "${PROJECT_DIR}/index.html" "${SERVER_USER}@${SERVER_IP}:${REMOTE_DIR}/"
    scp "${PROJECT_DIR}/README.md" "${SERVER_USER}@${SERVER_IP}:${REMOTE_DIR}/"
    scp "${PROJECT_DIR}/start.sh" "${SERVER_USER}@${SERVER_IP}:${REMOTE_DIR}/"
    
    echo -e "${BLUE}步骤 4/7: 设置权限...${NC}"
    remote_exec "chmod -R 755 ${REMOTE_DIR}"
    
    echo -e "${BLUE}步骤 5/7: 清理旧进程...${NC}"
    stop_old_service
    
    echo -e "${BLUE}步骤 6/7: 启动服务...${NC}"
    start_new_service
    
    echo -e "${BLUE}步骤 7/7: 配置防火墙...${NC}"
    open_firewall
    
    show_info
}

# 运行主流程
main
