import json
import os

# Load the root screen data
with open('design/root_screen.json', 'r') as f:
    data = json.load(f)

# Extract all screens
screens = []
children = data['nodes']['0:1']['document']['children']

for child in children:
    if child['type'] == 'FRAME':
        screens.append({
            'name': child['name'],
            'id': child['id'],
            'type': 'FRAME',
            'width': child.get('absoluteBoundingBox', {}).get('width', 0),
            'height': child.get('absoluteBoundingBox', {}).get('height', 0),
        })

# Print summary
print(f"Found {len(screens)} screens:")
for screen in screens:
    print(f"  - {screen['name']} ({screen['width']}x{screen['height']}) - ID: {screen['id']}")

# Save screens configuration
os.makedirs('design/screens', exist_ok=True)
with open('design/screens_config.json', 'w') as f:
    json.dump(screens, f, indent=2)

print("\nScreens configuration saved to design/screens_config.json")
