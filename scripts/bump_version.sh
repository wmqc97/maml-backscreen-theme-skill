#!/bin/sh
# 用法: bump_version.sh <主题目录> <新版本号>   例: bump_version.sh 智窗mini 2.6
# 覆盖：description.xml 的 version / title / titles，manifest 圆内版本文字，并打印应使用的文件名
D=$1; V=$2
[ -z "$D" ] || [ -z "$V" ] && { echo "用法: bump_version.sh <主题目录> <新版本号>"; exit 1; }
[ -d "$D" ] || { echo "目录不存在: $D"; exit 1; }
set -e
# 1) description.xml：version / title / titles 三处
for f in description.xml; do
  [ -f "$D/$f" ] || continue
  sed -e "s#<version><!\[CDATA\[[0-9.]*\]\]></version>#<version><![CDATA[$V]]></version>#" \
      -e "s#<title><!\[CDATA\[\(.*\) v[0-9.]*\]\]></title>#<title><![CDATA[\1 v$V]]></title>#" \
      -e "s#<title locale=\"zh_CN\"><!\[CDATA\[\(.*\) v[0-9.]*\]\]></title>#<title locale=\"zh_CN\"><![CDATA[\1 v$V]]></title>#" \
      "$D/$f" > /tmp/_bv.xml && cat /tmp/_bv.xml > "$D/$f"
done
# 2) manifest.xml：圆内写死的版本文字 textExp="'v2.5'"
[ -f "$D/manifest.xml" ] && sed -e "s#textExp=\"'v[0-9.]*'\"#textExp=\"'v$V'\"#" "$D/manifest.xml" > /tmp/_bv2.xml && cat /tmp/_bv2.xml > "$D/manifest.xml"
# 3) var_config.xml：若存在 versionText 配置项
[ -f "$D/var_config.xml" ] && sed -e "s#<item>v[0-9.]*</item>#<item>v$V</item>#" "$D/var_config.xml" > /tmp/_bv3.xml && cat /tmp/_bv3.xml > "$D/var_config.xml"
BASE=$(basename "$D"); BASE=${BASE%_v*}
echo "已更新到 v$V"
echo "建议文件名: ${BASE}_v$V.zip"
echo "--- 复核（应全部显示 $V）---"
grep -o 'CDATA\[[0-9.]*\]\|CDATA\[[^]]* v[0-9.]*\]\|textExp=".v[0-9.]*."' "$D/description.xml" "$D/manifest.xml" 2>/dev/null | sed 's/^/  /'
