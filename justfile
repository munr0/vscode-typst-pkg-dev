set dotenv-load

vsix := "typst-pkg-dev.vsix"
demo_profile := "Typst Dev Demo"

icon:
    magick -background none -density 384 icon.svg -resize 256x256 -depth 8 -strip icon.png

package: icon
    npx @vscode/vsce package -o {{vsix}}

[default]
demo: package
    code --profile "{{demo_profile}}"
    code --profile "{{demo_profile}}" --install-extension {{vsix}} --force
    @echo 'Delete the "{{demo_profile}}" profile afterwards with "Profiles: Delete Profile"'

publish: package
    # ovsx reads OVSX_PAT from .env (tokens: https://open-vsx.org/user-settings/tokens)
    npx ovsx publish {{vsix}}
    @echo "Now upload {{vsix}} at https://marketplace.visualstudio.com/manage"
