#!/bin/bash
set -euo pipefail

# render-puml.sh - Convert PlantUML to SVG using Docker
# Usage: render-puml.sh <audit-directory>

AUDIT_DIR="${1:-}"

if [[ -z "$AUDIT_DIR" ]]; then
    echo "Usage: $0 <audit-directory>"
    echo "Example: $0 ./audit/my-project"
    exit 1
fi

if [[ ! -d "$AUDIT_DIR" ]]; then
    echo "Error: Directory '$AUDIT_DIR' does not exist"
    exit 1
fi

# Resolve to absolute path
AUDIT_DIR="$(cd "$AUDIT_DIR" && pwd)"
GENERATED_DIR="$AUDIT_DIR/generated"

echo "=== PlantUML Render Script ==="
echo "Source: $AUDIT_DIR"
echo "Output: $GENERATED_DIR"
echo ""

# Create generated directory structure mirroring source
mkdir -p "$GENERATED_DIR"
mkdir -p "$GENERATED_DIR/components"
mkdir -p "$GENERATED_DIR/aspects"
mkdir -p "$GENERATED_DIR/diagrams"

# Check Docker availability
if ! command -v docker &> /dev/null; then
    echo "Error: Docker is not installed or not in PATH"
    exit 1
fi

# Pull PlantUML image if not present
echo "Ensuring PlantUML Docker image is available..."
docker pull plantuml/plantuml:latest 2>/dev/null || true

# Temp directory for processing
TEMP_DIR=$(mktemp -d)
trap "rm -rf $TEMP_DIR" EXIT

# Function to render a single .puml file to SVG
render_puml_file() {
    local puml_file="$1"
    local output_dir="$2"
    local relative_path="${puml_file#$AUDIT_DIR/}"
    local svg_file="$output_dir/${relative_path%.puml}.svg"

    mkdir -p "$(dirname "$svg_file")"

    echo "  Rendering: $relative_path"

    # Run PlantUML in Docker
    if ! docker run --rm \
        -v "$AUDIT_DIR:/data:ro" \
        -v "$TEMP_DIR:/output" \
        plantuml/plantuml \
        -tsvg \
        -o /output \
        "/data/$relative_path" 2>&1; then
        echo "    Warning: Docker command failed or timed out for $relative_path"
    fi

    # Move output to correct location
    local temp_svg="$TEMP_DIR/$(basename "${puml_file%.puml}.svg")"
    if [[ -f "$temp_svg" ]]; then
        mv "$temp_svg" "$svg_file"
        echo "    Done: $svg_file"
    else
        echo "    Warning: No SVG generated for $relative_path"
    fi
}

# Function to extract and render plantuml fenced blocks from markdown
process_markdown_file() {
    local md_file="$1"
    local output_dir="$2"
    local relative_path="${md_file#$AUDIT_DIR/}"
    local output_file="$output_dir/$relative_path"

    mkdir -p "$(dirname "$output_file")"

    echo "  Processing: $relative_path"

    local block_num=0
    local in_plantuml_block=false
    local plantuml_content=""
    local output_content=""

    while IFS= read -r line || [[ -n "$line" ]]; do
        if [[ "$line" =~ ^\`\`\`plantuml ]]; then
            in_plantuml_block=true
            plantuml_content=""
            continue
        elif [[ "$in_plantuml_block" == true && "$line" =~ ^\`\`\` ]]; then
            in_plantuml_block=false
            block_num=$((block_num + 1))

            # Write plantuml to temp file
            local temp_puml="$TEMP_DIR/block_${block_num}.puml"
            echo "$plantuml_content" > "$temp_puml"

            # Render to SVG
            docker run --rm \
                -v "$TEMP_DIR:/data" \
                plantuml/plantuml \
                -tsvg \
                "/data/block_${block_num}.puml" 2>/dev/null || true

            local temp_svg="$TEMP_DIR/block_${block_num}.svg"
            if [[ -f "$temp_svg" ]]; then
                # Generate relative path for SVG
                local svg_name="$(basename "${relative_path%.md}")-diagram-${block_num}.svg"
                local svg_dest="$output_dir/diagrams/$svg_name"
                mkdir -p "$(dirname "$svg_dest")"
                mv "$temp_svg" "$svg_dest"

                # Calculate relative path from markdown to SVG
                local md_dir="$(dirname "$relative_path")"
                local rel_svg_path=""
                if [[ "$md_dir" == "." ]]; then
                    rel_svg_path="diagrams/$svg_name"
                else
                    # Count directory depth
                    local depth=$(echo "$md_dir" | tr '/' '\n' | wc -l)
                    local up=""
                    for ((i=0; i<depth; i++)); do
                        up="../$up"
                    done
                    rel_svg_path="${up}diagrams/$svg_name"
                fi

                output_content+="[![Diagram ${block_num}]($rel_svg_path)]($rel_svg_path)"$'\n'
            else
                # Keep original if render failed
                output_content+='```plantuml'$'\n'
                output_content+="$plantuml_content"
                output_content+='```'$'\n'
            fi
            continue
        elif [[ "$in_plantuml_block" == true ]]; then
            plantuml_content+="$line"$'\n'
            continue
        fi

        # Handle image references to .puml files: ![Alt](path/to/file.puml)
        # Use variable to avoid bash regex parsing issues with parentheses
        local puml_img_pattern='!\[([^]]*)\]\(([^)]+\.puml)\)'
        if [[ "$line" =~ $puml_img_pattern ]]; then
            local alt="${BASH_REMATCH[1]}"
            local puml_path="${BASH_REMATCH[2]}"

            # Resolve puml path relative to markdown file
            local md_dir="$(dirname "$md_file")"
            local full_puml_path="$md_dir/$puml_path"

            if [[ -f "$full_puml_path" ]]; then
                # Generate SVG path, wrapped in link for click-to-open
                local svg_path="${puml_path%.puml}.svg"
                output_content+="[![$alt]($svg_path)]($svg_path)"$'\n'
            else
                output_content+="$line"$'\n'
            fi
        else
            # Handle regular links to .puml files: [text](path/to/file.puml)
            # Convert to image references with SVG
            local puml_link_pattern='\[([^]]*)\]\(([^)]+\.puml)\)'
            local processed_line="$line"
            while [[ "$processed_line" =~ $puml_link_pattern ]]; do
                local link_text="${BASH_REMATCH[1]}"
                local puml_path="${BASH_REMATCH[2]}"

                # Resolve puml path relative to markdown file
                local md_dir="$(dirname "$md_file")"
                local full_puml_path="$md_dir/$puml_path"

                if [[ -f "$full_puml_path" ]]; then
                    # Generate SVG path and replace link with clickable image
                    local svg_path="${puml_path%.puml}.svg"
                    processed_line="${processed_line/\[$link_text\]($puml_path)/[![$link_text]($svg_path)]($svg_path)}"
                else
                    # File doesn't exist, break to avoid infinite loop
                    break
                fi
            done
            output_content+="$processed_line"$'\n'
        fi
    done < "$md_file"

    # Write processed markdown
    echo -n "$output_content" > "$output_file"
}

# Step 1: Render all standalone .puml files
echo "Step 1: Rendering standalone .puml files..."
puml_count=0
while IFS= read -r -d '' puml_file; do
    render_puml_file "$puml_file" "$GENERATED_DIR"
    puml_count=$((puml_count + 1))
done < <(find "$AUDIT_DIR" -name "*.puml" -not -path "$GENERATED_DIR/*" -print0 2>/dev/null)
echo "  Rendered $puml_count .puml files"
echo ""

# Step 2: Process markdown files
echo "Step 2: Processing markdown files..."
md_count=0
while IFS= read -r -d '' md_file; do
    process_markdown_file "$md_file" "$GENERATED_DIR"
    md_count=$((md_count + 1))
done < <(find "$AUDIT_DIR" -name "*.md" -not -path "$GENERATED_DIR/*" -print0 2>/dev/null)
echo "  Processed $md_count .md files"
echo ""

# Step 3: Copy state.json if it exists
if [[ -f "$AUDIT_DIR/state.json" ]]; then
    cp "$AUDIT_DIR/state.json" "$GENERATED_DIR/state.json"
fi

# Step 4: Render markdown to HTML using Pandoc
echo "Step 4: Rendering markdown to HTML..."
echo "Ensuring Pandoc Docker image is available..."
docker pull pandoc/core:latest 2>/dev/null || true

# Copy stylesheet
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "$SCRIPT_DIR/audit-style.css" "$GENERATED_DIR/style.css"

html_count=0
while IFS= read -r -d '' md_file; do
    relative_path="${md_file#$GENERATED_DIR/}"
    html_relative="${relative_path%.md}.html"

    # Calculate relative path to style.css from this file's location
    md_dir="$(dirname "$relative_path")"
    css_path="style.css"
    if [[ "$md_dir" != "." ]]; then
        depth=$(echo "$md_dir" | tr '/' '\n' | wc -l | tr -d ' ')
        css_path=""
        for ((i=0; i<depth; i++)); do
            css_path="../$css_path"
        done
        css_path="${css_path}style.css"
    fi

    echo "  Rendering: $relative_path -> $html_relative"

    if docker run --rm \
        -v "$GENERATED_DIR:/data" \
        pandoc/core \
        "/data/$relative_path" \
        -o "/data/$html_relative" \
        --standalone \
        --css "$css_path" \
        --metadata title="Code Audit" 2>&1; then
        html_count=$((html_count + 1))
    else
        echo "    Warning: Failed to render $relative_path"
    fi
done < <(find "$GENERATED_DIR" -name "*.md" -print0 2>/dev/null)
echo "  Rendered $html_count HTML files"
echo ""

echo "=== Complete ==="
echo "Generated files are in: $GENERATED_DIR"
echo ""
echo "To view the audit:"
echo "  open $GENERATED_DIR/index.html"