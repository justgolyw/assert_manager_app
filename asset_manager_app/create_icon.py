"""
创建嘻哈账本图标的脚本
使用 Python 的 PIL 库生成一个简单的图标
"""

from PIL import Image, ImageDraw, ImageFont
import os

# 图标尺寸
SIZE = 512

# 创建白色背景
img = Image.new('RGBA', (SIZE, SIZE), (255, 255, 255, 255))
draw = ImageDraw.Draw(img)

# 定义嘻哈风格的颜色
primary_color = (255, 107, 107)  # 红色
secondary_color = (255, 230, 0)   # 黄色
text_color = (0, 0, 0)             # 黑色

# 绘制嘻哈风格的背景装饰
# 左上角三角形
draw.polygon([(0, 0), (SIZE//3, 0), (0, SIZE//3)], fill=primary_color)

# 右下角三角形
draw.polygon([(SIZE, SIZE), (2*SIZE//3, SIZE), (SIZE, 2*SIZE//3)], fill=secondary_color)

# 绘制中心的钱袋图案
center_x, center_y = SIZE // 2, SIZE // 2
bag_width = 180
bag_height = 220

# 绘制钱袋形状
draw.ellipse(
    [center_x - bag_width//2, center_y - bag_height//2,
     center_x + bag_width//2, center_y + bag_height//2],
    fill=primary_color,
    outline=text_color,
    width=5
)

# 绘制钱袋的顶部开口
draw.polygon(
    [center_x - bag_width//4, center_y - bag_height//2,
     center_x + bag_width//4, center_y - bag_height//2,
     center_x, center_y - bag_height//3],
    fill=primary_color
)

# 绘制钱袋上的条纹
stripe_width = 20
for i in range(0, bag_height - 40, 40):
    draw.line(
        [(center_x - bag_width//2 + 5, center_y - bag_height//2 + 20 + i),
         (center_x + bag_width//2 - 5, center_y - bag_height//2 + 20 + i)],
        fill=secondary_color,
        width=stripe_width
    )

# 绘制钱袋上的线条
line_width = 5
for i in range(0, bag_width - 20, 20):
    draw.line(
        [(center_x - bag_width//2 + 10 + i, center_y - 10),
         (center_x - bag_width//2 + 10 + i, center_y + bag_height//2 - 10)],
        fill=text_color,
        width=line_width
    )

# 绘制美元符号
try:
    # 尝试使用系统字体
    font_size = 120
    font = ImageFont.truetype("arial.ttf", font_size)
except:
    # 如果找不到字体，使用默认字体
    font = ImageFont.load_default()

# 计算美元符号的位置
text = "$"
# 获取文本边界框
text_bbox = draw.textbbox((0, 0), text, font=font)
text_width = text_bbox[2] - text_bbox[0]
text_height = text_bbox[3] - text_bbox[1]

# 绘制美元符号
draw.text(
    (center_x - text_width // 2, center_y - text_height // 2),
    text,
    fill=text_color,
    font=font
)

# 保存图标
output_path = os.path.join(os.path.dirname(__file__), 'assets', 'launcher_icon.png')
os.makedirs(os.path.dirname(output_path), exist_ok=True)
img.save(output_path, 'PNG')

print(f"图标已生成: {output_path}")
print(f"图标尺寸: {SIZE}x{SIZE}")
