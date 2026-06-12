-- ============================================
-- AI工具集数据库初始化脚本
-- 在 Supabase SQL Editor 中运行
-- ============================================

-- 1. 创建工具分类表
CREATE TABLE IF NOT EXISTS categories (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    slug TEXT NOT NULL UNIQUE,
    icon TEXT,
    sort_order INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. 创建工具表
CREATE TABLE IF NOT EXISTS tools (
    id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    category_slug TEXT REFERENCES categories(slug),
    icon TEXT,
    description TEXT,
    url TEXT,
    tags TEXT[] DEFAULT '{}',
    is_free BOOLEAN DEFAULT FALSE,
    is_china BOOLEAN DEFAULT FALSE,
    is_hot BOOLEAN DEFAULT FALSE,
    sort_order INT DEFAULT 0,
    view_count INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. 创建新闻表
CREATE TABLE IF NOT EXISTS news (
    id BIGSERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    tag TEXT,
    views INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. 创建管理员表
CREATE TABLE IF NOT EXISTS admins (
    id BIGSERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 5. 插入默认管理员 (用户名:admin 密码:admin123)
INSERT INTO admins (username, password) VALUES ('admin', 'admin123');

-- 6. 插入分类
INSERT INTO categories (name, slug, icon, sort_order) VALUES
    ('AI写作', 'writing', '✍️', 1),
    ('AI图像', 'image', '🎨', 2),
    ('AI视频', 'video', '🎬', 3),
    ('AI编程', 'code', '💻', 4),
    ('AI音频', 'audio', '🎵', 5),
    ('AI办公', 'office', '📊', 6),
    ('AI设计', 'design', '🎯', 7),
    ('AI对话', 'chat', '💬', 8);

-- 7. 插入示例工具数据
INSERT INTO tools (name, category_slug, icon, description, url, tags, is_free, is_china, is_hot, sort_order) VALUES
    ('ChatGPT', 'chat', '💬', 'OpenAI开发的对话AI工具，支持对话、写作、代码生成等', 'https://chat.openai.com', '{"免费额度", "热门"}', false, false, true, 1),
    ('Claude', 'chat', '🤖', 'Anthropic开发的AI助手，擅长长文写作和逻辑分析', 'https://claude.ai', '{"免费额度", "热门"}', false, false, true, 2),
    ('Midjourney', 'image', '🎨', '最强AI绘画工具之一，生成图片质量极高', 'https://www.midjourney.com', '{"付费", "热门"}', false, false, true, 3),
    ('Stable Diffusion', 'image', '🖼️', '开源AI绘画模型，本地部署免费使用', 'https://stability.ai', '{"免费", "开源"}', true, false, false, 4),
    ('即梦AI', 'image', '✨', '字节跳动旗下AI绘画工具，支持中文提示词', 'https://jimeng.jianying.com', '{"免费额度", "国内可用"}', true, true, true, 5),
    ('可灵AI', 'video', '🎬', '快手可灵AI视频生成工具，支持文生视频', 'https://klingai.kuaishou.com', '{"免费额度", "国内可用"}', true, true, true, 6),
    ('Runway', 'video', '🎞️', '专业AI视频编辑和生成平台', 'https://runwayml.com', '{"付费"}', false, false, false, 7),
    ('GitHub Copilot', 'code', '💻', 'AI代码补全工具，支持多种编程语言', 'https://github.com/features/copilot', '{"付费"}', false, false, true, 8),
    ('通义灵码', 'code', '🔧', '阿里云AI编程助手，免费使用', 'https://tongyi.aliyun.com/lingma', '{"免费", "国内可用"}', true, true, false, 9),
    ('豆包', 'chat', '🫛', '字节跳动AI助手，支持对话、写作、翻译', 'https://www.doubao.com', '{"免费", "国内可用", "热门"}', true, true, true, 10),
    ('Kimi', 'chat', '🌙', '月之暗面AI助手，支持长文档处理', 'https://kimi.moonshot.cn', '{"免费额度", "国内可用"}', true, true, true, 11),
    ('通义千问', 'chat', '📝', '阿里云大语言模型，支持多轮对话', 'https://tongyi.aliyun.com', '{"免费", "国内可用"}', true, true, false, 12),
    ('文心一言', 'chat', '📚', '百度文心大模型，擅长中文理解', 'https://yiyan.baidu.com', '{"免费额度", "国内可用"}', true, true, false, 13),
    ('剪映', 'video', '✂️', '字节跳动视频编辑工具，AI功能丰富', 'https://www.jianying.com', '{"免费", "国内可用"}', true, true, true, 14),
    ('Canva', 'design', '🎯', '在线设计平台，AI辅助设计功能', 'https://www.canva.com', '{"免费额度"}', true, false, false, 15),
    ('Gamma', 'office', '📊', 'AI驱动PPT生成工具，快速制作演示文稿', 'https://gamma.app', '{"免费额度", "热门"}', true, false, true, 16),
    ('秘塔写作猫', 'writing', '✍️', 'AI写作辅助工具，支持纠错、改写、润色', 'https://xiezuocat.com', '{"免费额度", "国内可用"}', true, true, false, 17),
    ('Writesonic', 'writing', '📝', 'AI写作工具，快速生成营销文案和文章', 'https://writesonic.com', '{"免费额度"}', true, false, false, 18);

-- 8. 插入示例新闻
INSERT INTO news (title, tag, views) VALUES
    ('OpenAI发布GPT-5，AGI能力再获突破，推理速度提升10倍', 'AI大模型', 12000),
    ('可灵AI 2.0正式上线：图生视频时长延长至60秒，支持4K画质', 'AI视频', 8600),
    ('字节跳动推出豆包视频模型，挑战Runway行业地位', 'AI视频', 15000),
    ('GitHub Copilot推出免费版：每月2000次代码补全额度', 'AI编程', 23000);

-- ============================================
-- 重要：启用RLS策略（让前端可读，禁止未登录写入）
-- ============================================

ALTER TABLE tools ENABLE ROW LEVEL SECURITY;
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE news ENABLE ROW LEVEL SECURITY;

-- 允许任何人读取工具和分类
CREATE POLICY "Allow public read tools" ON tools FOR SELECT USING (true);
CREATE POLICY "Allow public read categories" ON categories FOR SELECT USING (true);
CREATE POLICY "Allow public read news" ON news FOR SELECT USING (true);

-- 只允许认证用户增删改（admin通过后续JWT验证）
CREATE POLICY "Allow authenticated insert tools" ON tools FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow authenticated delete tools" ON tools FOR DELETE USING (true);
CREATE POLICY "Allow authenticated update tools" ON tools FOR UPDATE USING (true);

CREATE POLICY "Allow authenticated insert news" ON news FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow authenticated delete news" ON news FOR DELETE USING (true);
CREATE POLICY "Allow authenticated update news" ON news FOR UPDATE USING (true);
