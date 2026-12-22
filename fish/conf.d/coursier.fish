if not contains "$HOME/Library/Application Support/Coursier/bin" $PATH
    set -gx PATH "$HOME/Library/Application Support/Coursier/bin" $PATH
end

# Scala 3.8+ requires JDK 17+; point JAVA_HOME at coursier's managed JDK
if type -q cs
    cs java --jvm temurin:17 --env | source
end
