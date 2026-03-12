// ========================================
// Love Album - 我们的时光之旅
// JavaScript 功能脚本
// ========================================

document.addEventListener('DOMContentLoaded', function() {
    // 初始化所有功能
    initMusicPlayer();
    initMessageBoard();
    updateVisitDate();
});

// ========================================
// 🎵 音乐播放器功能
// ========================================
function initMusicPlayer() {
    const playBtn = document.getElementById('playBtn');
    const uploadBtn = document.getElementById('uploadBtn');
    const audioUpload = document.getElementById('audioUpload');
    const progressBar = document.querySelector('.progress-bar');
    
    let audio = new Audio();
    let isPlaying = false;
    let progressInterval;
    
    // 上传音乐文件
    uploadBtn.addEventListener('click', () => {
        audioUpload.click();
    });
    
    audioUpload.addEventListener('change', (e) => {
        const file = e.target.files[0];
        if (file) {
            const url = URL.createObjectURL(file);
            audio.src = url;
            document.querySelector('.current-song').textContent = 
                `🎵 ${file.name}`;
            alert(`已成功加载：${file.name} 🎶`);
        }
    });
    
    // 播放/暂停按钮
    playBtn.addEventListener('click', togglePlay);
    
    function togglePlay() {
        if (!audio.src) {
            alert('请先上传一首音乐哦！🎵\n\n你可以点击"上传音乐"选择你和她喜欢的歌～');
            return;
        }
        
        if (isPlaying) {
            pauseMusic();
        } else {
            playMusic();
        }
    }
    
    function playMusic() {
        audio.play().then(() => {
            isPlaying = true;
            playBtn.textContent = '⏸️';
            startProgressTracker();
        }).catch(error => {
            console.error('播放失败:', error);
            alert('无法播放这个音频文件，请换一个格式支持的哦～ 🎵');
        });
    }
    
    function pauseMusic() {
        audio.pause();
        isPlaying = false;
        playBtn.textContent = '▶️';
        stopProgressTracker();
    }
    
    // 进度条跟踪
    function startProgressTracker() {
        stopProgressTracker();
        progressInterval = setInterval(() => {
            if (audio.duration) {
                const progress = (audio.currentTime / audio.duration) * 100;
                progressBar.style.width = `${progress}%`;
                
                if (audio.ended) {
                    resetPlayer();
                }
            }
        }, 100);
    }
    
    function stopProgressTracker() {
        if (progressInterval) {
            clearInterval(progressInterval);
            progressInterval = null;
        }
    }
    
    function resetPlayer() {
        pauseMusic();
        progressBar.style.width = '0%';
        setTimeout(() => {
            playMusic();
        }, 500);
    }
    
    // 点击进度条跳转
    progressBar.parentElement.addEventListener('click', (e) => {
        if (audio.duration) {
            const rect = e.currentTarget.getBoundingClientRect();
            const pos = (e.clientX - rect.left) / rect.width;
            audio.currentTime = pos * audio.duration;
        }
    });
}

// ========================================
// 💌 留言板功能
// ========================================
function initMessageBoard() {
    const form = document.getElementById('loveForm');
    const messagesList = document.getElementById('messagesList');
    
    // 从 localStorage 加载已有留言
    loadMessages();
    
    // 提交新留言
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        
        const name = document.getElementById('senderName').value.trim();
        const content = document.getElementById('messageContent').value.trim();
        
        if (!name || !content) {
            alert('请填写昵称和内容哦～ 💕');
            return;
        }
        
        saveMessage(name, content);
        addMessageToUI(name, content);
        
        // 清空表单
        form.reset();
        alert('留言成功！她已经看到啦～ 💕');
    });
}

function loadMessages() {
    const savedMessages = localStorage.getItem('loveAlbumMessages');
    if (savedMessages) {
        const messages = JSON.parse(savedMessages);
        displayAllMessages(messages);
    }
}

function saveMessage(name, content) {
    const savedMessages = localStorage.getItem('loveAlbumMessages');
    let messages = savedMessages ? JSON.parse(savedMessages) : [];
    
    const newMessage = {
        id: Date.now(),
        name: name,
        content: content,
        date: new Date().toLocaleString('zh-CN', {
            year: 'numeric',
            month: 'long',
            day: 'numeric',
            hour: '2-digit',
            minute: '2-digit'
        })
    };
    
    messages.unshift(newMessage); // 最新留言在最前
    
    localStorage.setItem('loveAlbumMessages', JSON.stringify(messages));
}

function addMessageToUI(name, content) {
    const messagesList = document.getElementById('messagesList');
    
    // 如果有空消息提示，先删除
    const emptyMsg = messagesList.querySelector('.empty-messages');
    if (emptyMsg) {
        emptyMsg.remove();
    }
    
    const messageData = {
        name: name,
        content: content,
        date: new Date().toLocaleString('zh-CN', {
            year: 'numeric',
            month: 'long',
            day: 'numeric',
            hour: '2-digit',
            minute: '2-digit'
        })
    };
    
    createMessageElement(messageData);
}

function displayAllMessages(messages) {
    const messagesList = document.getElementById('messagesList');
    
    if (messages.length === 0) {
        messagesList.innerHTML = '<p class="empty-messages">💌 还没有留言，快来写下第一句心里话吧！</p>';
        return;
    }
    
    messages.forEach(msg => {
        createMessageElement(msg);
    });
}

function createMessageElement(message) {
    const messagesList = document.getElementById('messagesList');
    
    const messageDiv = document.createElement('div');
    messageDiv.className = 'message-item';
    messageDiv.innerHTML = `
        <div class="message-author">👤 ${escapeHtml(message.name)}</div>
        <div class="message-content">${escapeHtml(message.content)}</div>
        <div class="message-date">💕 ${message.date}</div>
    `;
    
    // 插入到最前面
    messagesList.insertBefore(messageDiv, messagesList.firstChild);
}

function escapeHtml(text) {
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

// ========================================
// 📅 更新日期显示
// ========================================
function updateVisitDate() {
    const dateEl = document.getElementById('visitDate');
    const now = new Date();
    
    const options = {
        year: 'numeric',
        month: 'long',
        day: 'numeric',
        weekday: 'long'
    };
    
    dateEl.textContent = `✨ 访问日期：${now.toLocaleDateString('zh-CN', options)} ✨`;
}

// ========================================
// 🎊 额外的小彩蛋
// ========================================

// 控制台彩蛋
console.log('%c💕 欢迎来到你们的爱情相册 💕', 
    'font-size: 20px; font-weight: bold; color: #ff69b4;');
console.log('%c祝你们永远幸福甜蜜！❤️', 
    'font-size: 14px; color: #ffb6c1;');

// 防止右键复制（可选）
// document.addEventListener('contextmenu', (e) => e.preventDefault());

// 双击屏幕撒爱心特效
let heartsCount = 0;
document.addEventListener('dblclick', (e) => {
    heartsCount++;
    createHeartEffect(e.clientX, e.clientY);
    
    if (heartsCount % 10 === 0) {
        console.log(`已经撒了 ${heartsCount} 次爱心！爱意在增长～ 💕`);
    }
});

function createHeartEffect(x, y) {
    const heart = document.createElement('div');
    heart.textContent = '💕';
    heart.style.position = 'fixed';
    heart.style.left = x + 'px';
    heart.style.top = y + 'px';
    heart.style.fontSize = '2rem';
    heart.style.pointerEvents = 'none';
    heart.style.zIndex = '9999';
    heart.style.animation = 'heartFloat 2s ease-out forwards';
    
    document.body.appendChild(heart);
    
    setTimeout(() => heart.remove(), 2000);
}

// 添加心形浮动动画
const style = document.createElement('style');
style.textContent = `
    @keyframes heartFloat {
        0% {
            transform: translate(-50%, -50%) scale(0.5);
            opacity: 1;
        }
        100% {
            transform: translate(-50%, -150%) scale(1.5);
            opacity: 0;
        }
    }
`;
document.head.appendChild(style);
