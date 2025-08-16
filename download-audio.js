#!/usr/bin/env node

const fs = require('fs');
const https = require('https');
const http = require('http');
const path = require('path');
const { URL } = require('url');

// 读取JSON文件并下载音频
async function downloadAudioFromJson(jsonFilePath) {
    try {
        // 读取JSON文件
        const jsonData = JSON.parse(fs.readFileSync(jsonFilePath, 'utf8'));

        // 提取音频URL
        const audioUrl = jsonData.output?.audio?.url;
        if (!audioUrl) {
            console.error('未找到音频URL');
            return;
        }

        console.log('音频URL:', audioUrl);
        console.log('过期时间:', new Date(jsonData.output.audio.expires_at * 1000));

        // 生成输出文件名
        const timestamp = Date.now();
        const outputPath = path.join(__dirname, 'local-files/generated-audio', `${timestamp}_downloaded.wav`);

        // 下载文件
        await downloadFile(audioUrl, outputPath);
        console.log('音频文件已保存到:', outputPath);

    } catch (error) {
        console.error('处理失败:', error.message);
    }
}

// 下载文件函数
function downloadFile(url, outputPath) {
    return new Promise((resolve, reject) => {
        const parsedUrl = new URL(url);
        const client = parsedUrl.protocol === 'https:' ? https : http;

        const request = client.get(url, (response) => {
            if (response.statusCode !== 200) {
                reject(new Error(`HTTP ${response.statusCode}: ${response.statusMessage}`));
                return;
            }

            const writeStream = fs.createWriteStream(outputPath);
            response.pipe(writeStream);

            writeStream.on('finish', () => {
                writeStream.close();
                resolve();
            });

            writeStream.on('error', reject);
        });

        request.on('error', reject);
    });
}

// 使用示例
if (process.argv.length < 3) {
    console.log('用法: node download-audio.js <json文件路径>');
    console.log('示例: node download-audio.js ./local-files/generated-audio/1755359491673_generated_speech.json');
} else {
    const jsonFile = process.argv[2];
    downloadAudioFromJson(jsonFile);
}
