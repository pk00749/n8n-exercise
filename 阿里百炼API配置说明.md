# 阿里百炼API配置说明

## 工作流说明

我已经为您更新了工作流，主要改进包括：

1. **工作流程**：
   - 用户输入文字 → 阿里百炼文本生成 → 阿里百炼语音合成 → 保存语音文件到本地 → 返回完成响应

2. **主要修改**：
   - 使用正确的阿里百炼语音合成API端点
   - 改进了文本模型的配置，使用qwen-plus模型
   - 语音文件保存到 `./local-files/generated-audio/` 目录
   - 使用中文语音模型 `sambert-zhichu-v1` 和 `zhixiaoxia` 音色

## 阿里百炼API凭据配置步骤

### 1. 获取API Key

1. 登录阿里云控制台：https://dashscope.console.aliyun.com/
2. 进入"百炼"产品页面
3. 在左侧菜单找到"API-KEY管理"
4. 创建新的API Key或使用现有的API Key
5. 复制您的API Key

### 2. 在n8n中配置Bearer Token认证

1. 在n8n界面中，点击右上角的"Credentials"（凭据）
2. 点击"+ New"创建新凭据
3. 选择"Bearer Auth"类型
4. 配置如下：
   - **Name**: `阿里百炼API凭据`
   - **Token**: 粘贴您的阿里百炼API Key

### 3. 工作流中的凭据引用

工作流中的两个HTTP Request节点都需要配置相同的Bearer Auth凭据：
- **阿里百炼文本生成**节点
- **阿里百炼语音合成**节点

### 4. API端点说明

- **文本生成API**: `https://dashscope.aliyuncs.com/compatible-mode/v1/chat/completions`
- **语音合成API**: `https://dashscope.aliyuncs.com/api/v1/services/aigc/text-to-speech/speech-synthesis`

### 5. 支持的模型

**文本生成模型**：
- qwen-plus
- qwen-turbo
- qwen-max

**语音合成模型**：
- sambert-zhichu-v1 (中文)
- sambert-zhiru-v1 (中文)

**可用音色**：
- zhixiaoxia (女声)
- zhichu (男声)
- zhiru (女声)

## 使用说明

1. 启动工作流后，通过Chat触发器发送文本消息
2. 系统会自动：
   - 调用文本生成模型生成回复
   - 将回复文本转换为语音
   - 保存语音文件到本地 `local-files/generated-audio/` 目录
   - 返回处理结果

## 注意事项

1. 确保阿里云账户有足够的余额和API调用额度
2. 语音文件会自动保存为MP3格式
3. 文件名包含时间戳，避免重复
4. 确保n8n有写入本地文件的权限

## 故障排除

如果遇到以下错误：
- **401 Unauthorized**: 检查API Key是否正确
- **403 Forbidden**: 检查账户余额和API权限
- **404 Not Found**: 检查API端点URL是否正确
- **文件保存失败**: 检查目录权限和磁盘空间
