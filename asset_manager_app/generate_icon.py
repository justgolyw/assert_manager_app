#!/usr/bin/env python3
"""
嘻哈账本图标生成器
使用简单的几何图形创建一个有趣的图标
"""

from PIL import Image, ImageDraw, ImageFont
import os

# 图标尺寸
ICON_SIZE = 512

def create_hiphop_icon():
    """创建嘻哈风格的图标"""

    # 创建白色背景
    img = Image.new('RGBA', (ICON_SIZE, ICON_SIZE), (255, 255, 255, 255))
    draw = ImageDraw.Draw(img)

    # 嘻哈配色
    colors = {
        'red': (255, 107, 107),
        'yellow': (255, 230, 0),
        'black': (0, 0, 0),
        'dark': (40, 40, 40),
        'white': (255, 255, 255)
    }

    # 1. 绘制背景色块
    # 左上角红色
    draw.polygon([
        (0, 0),
        (ICON_SIZE * 0.75, 0),
        (0, ICON_SIZE * 0.75)
    ], fill=colors['red'])

    # 右下角黄色
    draw.polygon([
        (ICON_SIZE, ICON_SIZE),
        (ICON_SIZE * 0.25, ICON_SIZE),
        (ICON_SIZE, ICON_SIZE * 0.25)
    ], fill=colors['yellow'])

    # 2. 绘制中心的钱袋
    center_x, center_y = ICON_SIZE // 2, ICON_SIZE // 2

    # 钱袋主体
    bag_width = 200
    bag_height = 240

    # 钱袋轮廓
    draw.ellipse(
        [center_x - bag_width//2, center_y - bag_height//2,
         center_x + bag_width//2, center_y + bag_height//2],
        fill=colors['dark'],
        outline=colors['white'],
        width=6
    )

    # 钱袋顶部开口
    draw.polygon([
        [center_x - bag_width//4, center_y - bag_height//2],
        [center_x + bag_width//4, center_y - bag_height//2],
        [center_x, center_y - bag_height//3]
    ], fill=colors['dark'])

    # 钱袋上的装饰线（嘻哈风格）
    for i in range(5):
        # 横线
        x1 = center_x - bag_width//2 + 15
        x2 = center_x + bag_width//2 - 15
        y = center_y - bag_height//2 + 40 + i * 40
        draw.line([x1, y, x2, y], fill=colors['yellow'], width=20)

    # 3. 绘制美元符号
    try:
        font = ImageFont.truetype("arial.ttf", 100)
    except:
        font = ImageFont.load_default()

    # 绘制文本
    text = "$"
    draw.text(
        (center_x - 30, center_y - 60),
        text,
        fill=colors['white'],
        font=font,
        anchor="mm"
    )

    # 4. 添加简单的嘻哈装饰元素（条纹）
    stripe_height = 15
    stripe_width = 30
    for i in range(3):
        # 左侧条纹
        draw.rectangle(
            [center_x - bag_width//2 + 10, center_y + bag_height//2 - 20 - i*stripe_height,
             center_x - bag_width//2 + 10 + stripe_width, center_y + bag_height//2 - 5 - i*stripe_height],
            fill=colors['red']
        )
        # 右侧条纹
        draw.rectangle(
            [center_x + bag_width//2 - 10 - stripe_width, center_y + bag_height//2 - 20 - i*stripe_height,
             center_x + bag_width//2 - 10, center_y + bag_height//2 - 5 - i*stripe_height],
            fill=colors['yellow']
        )

    # 5. 保存图标
    output_path = os.path.join(os.path.dirname(__file__), 'assets', 'launcher_icon.png')

    # 确保目录存在
    os.makedirs(os.path.dirname(output_path), exist_ok=True)

    # 保存为 PNG
    img.save(output_path, 'PNG')

    print(f"✅ 图标已生成: {output_path}")
    print(f"📊 尺寸: {ICON_SIZE}x{ICON_SIZE}")
    print(f"🎨 颜色方案: 黑色+红色+黄色嘻哈风格")

if __name__ == "__main__":
    create_hiphop_icon()
