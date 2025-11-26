function emulator-run
    set avd (emulator -list-avds | fzf --prompt="Select AVD: ")
    if test -n "$avd"
        echo "Starting emulator: $avd"
        emulator -avd "$avd"
    end
end