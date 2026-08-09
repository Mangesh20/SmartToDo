import os
import re

def process_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()

    if 'AppTheme' not in content:
        return

    # Just strip 'const ' before TextStyle, Text, Icon, BorderSide
    content = re.sub(r'\bconst\s+TextStyle\b', 'TextStyle', content)
    content = re.sub(r'\bconst\s+Icon\b', 'Icon', content)
    content = re.sub(r'\bconst\s+Text\b', 'Text', content)
    content = re.sub(r'\bconst\s+BorderSide\b', 'BorderSide', content)
    
    with open(filepath, 'w') as f:
        f.write(content)

for root, dirs, files in os.walk('lib'):
    for f in files:
        if f.endswith('.dart'):
            process_file(os.path.join(root, f))
