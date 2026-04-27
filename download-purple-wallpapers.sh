#!/bin/bash
# Download purple/space/cosmic wallpapers from wallhaven API

WALLDIR="$HOME/Pictures/wallpapers"
mkdir -p "$WALLDIR"
cd "$WALLDIR"

API_BASE="https://wallhaven.cc/api/v1/search"

# Search queries for different purple/space themes
declare -A SEARCHES=(
    ["purple_nebula"]="purple+nebula+galaxy"
    ["purple_cosmic"]="purple+cosmic+space+stars"
    ["cyberpunk_neon"]="cyberpunk+neon+purple+night"
    ["synthwave"]="synthwave+vaporwave+purple+sunset"
    ["dark_abstract"]="dark+abstract+purple+gradient"
    ["astronaut"]="astronaut+space+purple+art"
    ["aurora"]="aurora+borealis+purple+night"
    ["fantasy"]="fantasy+magic+purple+portal"
    ["space_stars"]="space+stars+purple+dark"
    ["purple_galaxy"]="purple+galaxy+milkyway"
)

echo "========================================"
echo "Purple/Space Wallpaper Downloader"
echo "========================================"
echo "Target: 50+ new wallpapers"
echo "Destination: $WALLDIR"
echo ""

downloaded=0
max_downloads=60

for category in "${!SEARCHES[@]}"; do
    query="${SEARCHES[$category]}"
    echo "Searching: $category (${query//+/ })"
    
    # Fetch multiple pages for each category
    for page in 1 2; do
        if [ $downloaded -ge $max_downloads ]; then
            break 2
        fi
        
        url="${API_BASE}?q=${query}&atleast=1920x1080&sorting=relevance&page=${page}&purity=100"
        response=$(curl -s "$url" -H "User-Agent: Mozilla/5.0" 2>/dev/null)
        
        if [ -z "$response" ] || [ "$response" = "null" ]; then
            echo "  No response for page $page, skipping..."
            continue
        fi
        
        # Extract and download images
        echo "$response" | jq -r '.data[].path' 2>/dev/null | while read -r img_url; do
            if [ $downloaded -ge $max_downloads ]; then
                break
            fi
            
            if [ -n "$img_url" ]; then
                # Extract ID from URL
                id=$(basename "$img_url" | sed 's/wallhaven-//' | sed 's/\.[^.]*$//')
                ext="${img_url##*.}"
                filename="${category}_${id}.${ext}"
                
                if [ ! -f "$filename" ]; then
                    curl -s -L "$img_url" -o "$filename" -H "User-Agent: Mozilla/5.0" --max-time 30 2>/dev/null
                    
                    # Verify download
                    if [ -s "$filename" ]; then
                        size=$(du -h "$filename" | cut -f1)
                        echo "  ✓ $id ($size)"
                        ((downloaded++))
                    else
                        rm -f "$filename"
                        echo "  ✗ $id (failed)"
                    fi
                    
                    sleep 1.5
                fi
            fi
        done
        
        sleep 3
    done
    
    echo "  Progress: $downloaded wallpapers"
    echo ""
done

echo "========================================"
echo "Download Complete!"
echo "New wallpapers: $downloaded"
echo "Total wallpapers: $(ls -1 "$WALLDIR" 2>/dev/null | wc -l)"
echo "========================================"
