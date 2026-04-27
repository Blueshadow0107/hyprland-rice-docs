#!/bin/bash
# Download dark blue/ocean themed wallpapers from wallhaven API

WALLDIR="$HOME/Pictures/wallpapers"
mkdir -p "$WALLDIR"
cd "$WALLDIR"

API_BASE="https://wallhaven.cc/api/v1/search"

# Search queries for dark blue/ocean themes
declare -A SEARCHES=(
    ["dark_blue_ocean"]="dark+blue+ocean+water"
    ["deep_ocean"]="deep+ocean+underwater+dark"
    ["blue_abstract"]="dark+blue+abstract+gradient"
    ["ocean_night"]="ocean+night+moon+water"
    ["blue_waves"]="blue+waves+water+dark"
    ["underwater"]="underwater+blue+deep+dark"
    ["blue_cyberpunk"]="blue+cyberpunk+neon+dark"
    ["blue_space"]="blue+space+nebula+dark"
    ["blue_fantasy"]="blue+fantasy+magic+dark"
    ["night_beach"]="night+beach+ocean+blue"
)

echo "========================================"
echo "Dark Blue/Ocean Wallpaper Downloader"
echo "========================================"
echo "Target: 30+ new wallpapers"
echo "Destination: $WALLDIR"
echo ""

downloaded=0
max_downloads=35

for category in "${!SEARCHES[@]}"; do
    query="${SEARCHES[$category]}"
    echo "Searching: $category (${query//+/ })"
    
    # Fetch 2 pages per category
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
        while IFS= read -r img_url; do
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
                        size=$(du -h "$filename" 2>/dev/null | cut -f1)
                        echo "  ✓ $id ($size)"
                        ((downloaded++))
                    else
                        rm -f "$filename"
                        echo "  ✗ $id (failed)"
                    fi
                    
                    sleep 1.5
                fi
            fi
        done < <(echo "$response" | jq -r '.data[].path' 2>/dev/null)
        
        sleep 3
    done
    
    echo "  Progress: $downloaded wallpapers"
    echo ""
done

echo "========================================"
echo "Download Complete!"
echo "New blue/ocean wallpapers: $downloaded"
echo "Total wallpapers in folder: $(ls -1 "$WALLDIR" 2>/dev/null | wc -l)"
echo "========================================"
